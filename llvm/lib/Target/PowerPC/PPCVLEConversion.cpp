//===-- PPCVLEConversion.cpp - Convert Book E instructions to VLE ---------===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//
//
// Code generation for the Variable-Length Encoding (VLE) works on Book E
// instructions until this pass, which runs after register allocation and the
// other late passes, just before branch selection. The pass rewrites each
// Book E instruction that VLE does not keep into VLE instructions (VLE
// Programming Environments Manual, Rev. 0, "VLEPEM" below):
//  - When the VLE instruction has the same operation and operands (D-form
//    loads and stores, rotates, CR logical instructions, branches), only the
//    opcode changes.
//  - When the VLE immediate field holds only part of the Book E immediate,
//    the pass expands the instruction into VLE instructions that need no
//    scratch register, such as two SCI8 e_ori.
// Most instructions with primary opcode 31 keep their encoding in VLE
// (VLEPEM 2.2.1) and are left alone. An instruction this pass cannot convert,
// and whose encoding VLE does not keep, is a diagnostic error. A Book E
// opcode left in a VLE function is illegal on a VLE-only core (ESR[VLEMI]).
//
//===----------------------------------------------------------------------===//

#include "MCTargetDesc/PPCMCTargetDesc.h"
#include "MCTargetDesc/PPCPredicates.h"
#include "PPC.h"
#include "PPCInstrInfo.h"
#include "PPCSubtarget.h"
#include "llvm/ADT/BitVector.h"
#include "llvm/ADT/Statistic.h"
#include "llvm/CodeGen/MachineFunctionPass.h"
#include "llvm/CodeGen/MachineInstrBuilder.h"
#include "llvm/IR/DiagnosticInfo.h"
#include "llvm/MC/MCCodeEmitter.h"
#include "llvm/MC/MCContext.h"
#include "llvm/MC/MCInst.h"
#include "llvm/MC/MCInstrInfo.h"
#include "llvm/MC/MCRegister.h"
#include "llvm/MC/MCSubtargetInfo.h"
#include "llvm/Support/Debug.h"
#include "llvm/Support/MathExtras.h"

using namespace llvm;

#define DEBUG_TYPE "ppc-vle-conversion"

STATISTIC(NumConverted, "Number of Book E instructions converted to VLE");
STATISTIC(NumExpanded, "Number of Book E instructions expanded into two");

namespace {

class PPCVLEConversion : public MachineFunctionPass {
public:
  static char ID;

  // Defines PPCVLE Conversion for the e200 target.
  PPCVLEConversion() : MachineFunctionPass(ID) {}

  bool runOnMachineFunction(MachineFunction &MF) override;

  // Returns the pass name for the e200 code generator.
  StringRef getPassName() const override { return "PowerPC VLE Conversion"; }

  // Returns the analysis usage for the e200 code generator.
  void getAnalysisUsage(AnalysisUsage &AU) const override {
    AU.setPreservesCFG();
    MachineFunctionPass::getAnalysisUsage(AU);
  }

  // Returns the required properties for the e200 code generator.
  MachineFunctionProperties getRequiredProperties() const override {
    return MachineFunctionProperties().setNoVRegs();
  }

private:
  const PPCInstrInfo *TII = nullptr;

  bool convert(MachineInstr &MI);
  bool convertUpdateForm(MachineInstr &MI, unsigned NewOpc);
  bool convertLogicalImm(MachineInstr &MI, unsigned SCI8Opc, unsigned TiedOpc,
                         unsigned Shift, bool CanSplit);
  bool convertCompareImm(MachineInstr &MI, unsigned SCI8Opc, unsigned CR0Opc,
                         bool Signed);
  bool encodingKeptByVLE(const MachineInstr &MI, const MCInstrInfo &MCII,
                         MCCodeEmitter &Emitter,
                         const MCSubtargetInfo &STI) const;

  // Defines build Before for the e200 target.
  MachineInstrBuilder buildBefore(MachineInstr &MI, unsigned Opc) {
    return BuildMI(*MI.getParent(), MI, MI.getDebugLoc(), TII->get(Opc))
        .setMIFlags(MI.getFlags());
  }
  // Defines build Copy for the e200 target.
  void buildCopy(MachineInstr &MI, Register Dst, Register Src) {
    buildBefore(MI, PPC::OR)
        .addReg(Dst, RegState::Define)
        .addReg(Src)
        .addReg(Src);
  }
};

} // end anonymous namespace

char PPCVLEConversion::ID = 0;

/// Registers the VLE conversion pass with the LLVM pass registry under the
/// name ppc-vle-conversion, so tools such as llc can name it. It does not
/// change which instructions are generated.
///
/// Requirements:
///   N/A - Internal LLVM implementation detail.
///   Does not independently define processor behavior. The SRS057 and SRS073
///   links are on PPCVLEConversion::convert, not on this registration.
///
/// References:
///   NXP/Freescale:
///     VLEPEM Rev. 0, 07/2007 (Freescale Semiconductor).
///     e200_references/instructions/Variable-Length Encoding Programming
///     Environments Manual [VLEPEM].pdf Section 2.2.1 Overview, printed p. 2-3,
///     PDF p. 23. Closest section.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Programming%20Environments%20Manual%20%5BVLEPEM%5D.pdf#page=23
///   STMicroelectronics:
///     UM0438 Rev 1, July 2007 (STMicroelectronics).
///     e200_references/instructions/Variable-Length Encoding Extension
///     Programming Interface Manual [UM0438].pdf Section 3 Instruction set,
///     printed p. 20, PDF p. 20. Closest section.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Extension%20Programming%20Interface%20Manual%20%5BUM0438%5D.pdf#page=20
///     Both pages describe how VLE relates to Book E instructions, which this
///     pass converts. Neither page defines LLVM pass registration.
///
/// Applicability:
///   LLVM PowerPC back end, all subtargets. Registration does not depend on
///   the selected e200 core.
///
/// Errata:
///   N/A
///
/// Reference Assessment:
///   N/A
///   LLVM pass-manager detail; no manufacturer defines it.
///
/// Verification:
///   Comment-only check; no test names this registration.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Configuration management of an LLVM implementation detail.
///   Review: Independent review not performed.
INITIALIZE_PASS(PPCVLEConversion, DEBUG_TYPE, "PowerPC VLE Conversion", false,
                false)

/// Creates the VLE conversion pass. PPCPassConfig::addPreEmitPass2 adds it
/// after atomic pseudo expansion and before VLE size reduction and branch
/// selection; the pass changes nothing unless the subtarget has VLE.
///
/// Requirements:
///   N/A - Internal LLVM implementation detail.
///   Does not independently define processor behavior. The SRS057 and SRS073
///   links are on PPCVLEConversion::convert, not on this factory.
///
/// References:
///   NXP/Freescale:
///     VLEPEM Rev. 0, 07/2007 (Freescale Semiconductor).
///     e200_references/instructions/Variable-Length Encoding Programming
///     Environments Manual [VLEPEM].pdf Section 2.2.1 Overview, printed p. 2-3,
///     PDF p. 23. Closest section.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Programming%20Environments%20Manual%20%5BVLEPEM%5D.pdf#page=23
///   STMicroelectronics:
///     UM0438 Rev 1, July 2007 (STMicroelectronics).
///     e200_references/instructions/Variable-Length Encoding Extension
///     Programming Interface Manual [UM0438].pdf Section 3 Instruction set,
///     printed p. 20, PDF p. 20. Closest section.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Extension%20Programming%20Interface%20Manual%20%5BUM0438%5D.pdf#page=20
///     Both pages describe how VLE relates to Book E instructions, which this
///     pass converts. Neither page defines an LLVM pass factory.
///
/// Applicability:
///   LLVM PowerPC back end, all subtargets. runOnMachineFunction returns
///   without change when the subtarget has no VLE.
///
/// Errata:
///   N/A
///
/// Reference Assessment:
///   N/A
///   LLVM pass-manager detail; no manufacturer defines it.
///
/// Verification:
///   Comment-only check; no test names this factory directly.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Configuration management of an LLVM implementation detail.
///   Review: Independent review not performed.
// Defines create PPCVLE Conversion Pass for the e200 target.
FunctionPass *llvm::createPPCVLEConversionPass() {
  return new PPCVLEConversion();
}

/// Returns the VLE opcode that takes the same operands as the Book E opcode
/// \p Opc, or 0 if there is none. Only the opcode changes: D-form loads and
/// stores, rotates, CR logical instructions, branches, isync, and mftb (read
/// with mfspr, because VLEPEM Table 3-1 lists mfspr and not mftb).
///
/// Requirements:
///   MISSING - No requirement names this helper. It supports SRS061 (loads
///   and stores), SRS063 (branches) and SRS073 (only available instructions)
///   through PPCVLEConversion::convert; it carries no Implements link.
///
/// References:
///   NXP/Freescale:
///     VLEPEM Rev. 0, 07/2007 (Freescale Semiconductor).
///     e200_references/instructions/Variable-Length Encoding Programming
///     Environments Manual [VLEPEM].pdf 2.2.1 Overview, printed p. 2-3, PDF p.
///     23: same semantics; most opcode 31 instructions keep their encoding.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Programming%20Environments%20Manual%20%5BVLEPEM%5D.pdf#page=23
///     Table 3-1 Non-VLE Instructions, printed p. 3-3, PDF p. 35: mfspr is
///     listed; mftb appears nowhere in VLEPEM.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Programming%20Environments%20Manual%20%5BVLEPEM%5D.pdf#page=35
///     Table 3-2 D field (16-bit signed), printed p. 3-5, PDF p. 37.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Programming%20Environments%20Manual%20%5BVLEPEM%5D.pdf#page=37
///     e_lbz D form, printed p. 3-39, PDF p. 71.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Programming%20Environments%20Manual%20%5BVLEPEM%5D.pdf#page=71
///     e_lwz D form, printed p. 3-44, PDF p. 76.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Programming%20Environments%20Manual%20%5BVLEPEM%5D.pdf#page=76
///     e_rlwimi, printed p. 3-61, PDF p. 93.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Programming%20Environments%20Manual%20%5BVLEPEM%5D.pdf#page=93
///     e_rlwinm, printed p. 3-62, PDF p. 94.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Programming%20Environments%20Manual%20%5BVLEPEM%5D.pdf#page=94
///     e_crand, e_crandc, e_creqv (crbD,crbA,crbB), printed p. 3-29, PDF p. 61.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Programming%20Environments%20Manual%20%5BVLEPEM%5D.pdf#page=61
///     e_mcrf crD,crS, printed p. 3-45, PDF p. 77.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Programming%20Environments%20Manual%20%5BVLEPEM%5D.pdf#page=77
///     e_b, e_bl BD24, printed p. 3-12, PDF p. 44.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Programming%20Environments%20Manual%20%5BVLEPEM%5D.pdf#page=44
///     se_bctr, se_bctrl, printed p. 3-15, PDF p. 47.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Programming%20Environments%20Manual%20%5BVLEPEM%5D.pdf#page=47
///     se_blr, se_blrl, printed p. 3-17, PDF p. 49.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Programming%20Environments%20Manual%20%5BVLEPEM%5D.pdf#page=49
///     2.5.1: se_isync has the semantics of isync, printed p. 2-10, PDF p. 30.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Programming%20Environments%20Manual%20%5BVLEPEM%5D.pdf#page=30
///   STMicroelectronics:
///     UM0438 Rev 1, July 2007 (STMicroelectronics).
///     e200_references/instructions/Variable-Length Encoding Extension
///     Programming Interface Manual [UM0438].pdf Section 3 Instruction set,
///     printed p. 20, PDF p. 20: same semantics as Book E; opcode 31
///     instructions encoded identically.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Extension%20Programming%20Interface%20Manual%20%5BUM0438%5D.pdf#page=20
///     Section 3, printed p. 21, PDF p. 21: e_ prefix where the encoding
///     differs; e_stw example.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Extension%20Programming%20Interface%20Manual%20%5BUM0438%5D.pdf#page=21
///     A.4 Table 13 Branch instructions (e_b, e_bl, se_blr, se_bctr),
///     printed p. 25, PDF p. 25.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Extension%20Programming%20Interface%20Manual%20%5BUM0438%5D.pdf#page=25
///     UM0438 Section 3 defers each instruction definition to the EREF; no
///     STMicroelectronics PDF in the submodule gives the e_lbz..e_stw, e_rlw*,
///     e_cr* or se_isync pages. The MFTB row cites Power ISA 2.07B Book III-E
///     Table 134 in the source; that IBM page was not opened in this session.
///
/// Applicability:
///   VLE code on every VLE subtarget (e200z0..e200z7 VLE models). The SPE rows
///   (SPELWZ, SPESTW) apply where SPE or EFPU2 places single-precision values
///   in GPRs. Not used when the subtarget has no VLE.
///
/// Errata:
///   NOT_ASSESSED
///
/// Reference Assessment:
///   DUAL_PARTIAL
///   VLEPEM supports every row; UM0438 supports the e_ naming, the shared
///   semantics and the branch rows only. Same-lineage publications.
///
/// Verification:
///   Comment-only check. Verification gap: no test was run in this session.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Architectural specification traceability; instruction selection.
///   Review: Independent review not performed.
// Returns the vle opcode same operands for the e200 code generator.
static unsigned getVLEOpcodeSameOperands(unsigned Opc) {
  switch (Opc) {
  default:
    return 0;
  // D-form loads and stores (VLEPEM 2.4.1; e_lbz, e_lha, e_lhz, e_lwz, e_stb,
  // e_sth and e_stw keep the D-form layout). The SPE variants load and store
  // single-precision values in GPRs.
  case PPC::LBZ:
    return PPC::E_LBZ;
  case PPC::LHA:
    return PPC::E_LHA;
  case PPC::LHZ:
    return PPC::E_LHZ;
  case PPC::LWZ:
  case PPC::SPELWZ:
    return PPC::E_LWZ;
  case PPC::STB:
    return PPC::E_STB;
  case PPC::STH:
    return PPC::E_STH;
  case PPC::STW:
  case PPC::SPESTW:
    return PPC::E_STW;
  // Rotates (e_rlwinm, e_rlwimi: M form with the Book E fields).
  case PPC::RLWINM:
    return PPC::E_RLWINM;
  case PPC::RLWIMI:
    return PPC::E_RLWIMI;
  // CR logical instructions (e_cr*, e_mcrf: XL form, any CR bit or field).
  case PPC::CRAND:
    return PPC::E_CRAND;
  case PPC::CRANDC:
    return PPC::E_CRANDC;
  case PPC::CREQV:
    return PPC::E_CREQV;
  case PPC::CRNAND:
    return PPC::E_CRNAND;
  case PPC::CRNOR:
    return PPC::E_CRNOR;
  case PPC::CROR:
    return PPC::E_CROR;
  case PPC::CRORC:
    return PPC::E_CRORC;
  case PPC::CRXOR:
    return PPC::E_CRXOR;
  case PPC::MCRF:
    return PPC::E_MCRF;
  // Unconditional branches and calls (e_b, e_bl: BD24) and branches to LR and
  // CTR (se_blr[l], se_bctr[l]; VLEPEM 2.3.2).
  case PPC::B:
  case PPC::TAILB:
    return PPC::E_B;
  case PPC::BL:
  case PPC::BL_RM:
    return PPC::E_BL;
  case PPC::BLR:
    return PPC::SE_BLR;
  case PPC::BLRL:
    return PPC::SE_BLRL;
  case PPC::BCTR:
  case PPC::TAILBCTR:
    return PPC::SE_BCTR;
  case PPC::BCTRL:
  case PPC::BCTRL_RM:
    return PPC::SE_BCTRL;
  // se_isync has the semantics of isync (VLEPEM 2.5.1).
  case PPC::ISYNC:
    return PPC::SE_ISYNC;
  // VLE has no mftb; the time base is read with mfspr (Power ISA 2.07B, Book
  // III-E, Table 134).
  case PPC::MFTB:
    return PPC::MFSPR;
  }
}

/// Returns true if \p Reg is a CR field that the BF32 and BI32 fields can
/// name (CR0-CR3, the VLECRRC register class). Compares and conditional
/// branches on CR4-CR7 are left unconverted, and the asm printer rejects them.
///
/// Requirements:
///   MISSING - No requirement names this helper. It supports SRS062
///   (comparison) and SRS063 (branches on any CR bit VLE can test) through
///   PPCVLEConversion::convert and convertCompareImm; no Implements link.
///
/// References:
///   NXP/Freescale:
///     VLEPEM Rev. 0, 07/2007 (Freescale Semiconductor).
///     e200_references/instructions/Variable-Length Encoding Programming
///     Environments Manual [VLEPEM].pdf 2.3.1.1 Condition Register, printed p.
///     2-5, PDF p. 25: some compares and all branches are limited to CR0-CR3.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Programming%20Environments%20Manual%20%5BVLEPEM%5D.pdf#page=25
///     2.3.2 Branch Instructions, printed p. 2-7, PDF p. 27: BI32 may name
///     CR[32-47] (CR0-CR3); BI16 only CR[32-35].
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Programming%20Environments%20Manual%20%5BVLEPEM%5D.pdf#page=27
///     e_cmpi, printed p. 3-21, PDF p. 53: only CR0-CR3 for crD32.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Programming%20Environments%20Manual%20%5BVLEPEM%5D.pdf#page=53
///     Table A-1 Instruction Fields, printed p. A-2, PDF p. 110: BF32 is
///     bits 9:10, BI32 bits 12:15.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Programming%20Environments%20Manual%20%5BVLEPEM%5D.pdf#page=110
///   STMicroelectronics:
///     UM0438 Rev 1, July 2007 (STMicroelectronics).
///     e200_references/instructions/Variable-Length Encoding Extension
///     Programming Interface Manual [UM0438].pdf Section 3 Instruction set,
///     printed p. 20, PDF p. 20: 32-bit VLE instructions are limited to
///     addressing CR0-CR3.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Extension%20Programming%20Interface%20Manual%20%5BUM0438%5D.pdf#page=20
///     A.4 Branch simplified mnemonics, printed p. 26, PDF p. 26: BI32 values
///     0-15 are valid; BI32 tests CR0-CR3, BI16 only CR0.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Extension%20Programming%20Interface%20Manual%20%5BUM0438%5D.pdf#page=26
///
/// Applicability:
///   VLE code on every VLE subtarget. Applies to the 32-bit forms only; the
///   16-bit forms (BI16, se_cmp*) reach CR0 alone, which is a subset.
///
/// Errata:
///   NOT_ASSESSED
///
/// Reference Assessment:
///   DUAL_MATCH
///   VLEPEM and UM0438 both limit the 32-bit BF32/BI32 fields to CR0-CR3.
///   Same-lineage publications; dual publication, not independent.
///
/// Verification:
///   Comment-only check. Verification gap: no test was run in this session.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Architectural specification traceability; register operand
///   range. Review: Independent review not performed.
// Reports whether is VLECR Field holds for the e200 target.
static bool isVLECRField(Register Reg) {
  return PPC::VLECRRCRegClass.contains(Reg);
}

/// Returns true if \p Reg is a CR bit that the BI32 field of e_bc can name:
/// one of the 16 bits of CR0-CR3 (the VLECRBITRC register class). Branches
/// on bits of CR4-CR7 are left unconverted, and the asm printer rejects them.
///
/// Requirements:
///   MISSING - No requirement names this helper. It supports SRS063
///   (conditional branches on any CR bit VLE branch instructions can test)
///   through PPCVLEConversion::convert; no Implements link.
///
/// References:
///   NXP/Freescale:
///     VLEPEM Rev. 0, 07/2007 (Freescale Semiconductor).
///     e200_references/instructions/Variable-Length Encoding Programming
///     Environments Manual [VLEPEM].pdf 2.3.1.1 Condition Register, printed p.
///     2-5, PDF p. 25: some compares and all branches are limited to CR0-CR3.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Programming%20Environments%20Manual%20%5BVLEPEM%5D.pdf#page=25
///     2.3.2 Branch Instructions, printed p. 2-7, PDF p. 27: BI32 may name
///     CR[32-47] (CR0-CR3); BI16 only CR[32-35].
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Programming%20Environments%20Manual%20%5BVLEPEM%5D.pdf#page=27
///     e_cmpi, printed p. 3-21, PDF p. 53: only CR0-CR3 for crD32.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Programming%20Environments%20Manual%20%5BVLEPEM%5D.pdf#page=53
///     Table A-1 Instruction Fields, printed p. A-2, PDF p. 110: BF32 is
///     bits 9:10, BI32 bits 12:15.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Programming%20Environments%20Manual%20%5BVLEPEM%5D.pdf#page=110
///   STMicroelectronics:
///     UM0438 Rev 1, July 2007 (STMicroelectronics).
///     e200_references/instructions/Variable-Length Encoding Extension
///     Programming Interface Manual [UM0438].pdf Section 3 Instruction set,
///     printed p. 20, PDF p. 20: 32-bit VLE instructions are limited to
///     addressing CR0-CR3.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Extension%20Programming%20Interface%20Manual%20%5BUM0438%5D.pdf#page=20
///     A.4 Branch simplified mnemonics, printed p. 26, PDF p. 26: BI32 values
///     0-15 are valid; BI32 tests CR0-CR3, BI16 only CR0.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Extension%20Programming%20Interface%20Manual%20%5BUM0438%5D.pdf#page=26
///
/// Applicability:
///   VLE code on every VLE subtarget. Applies to the 32-bit forms only; the
///   16-bit forms (BI16, se_cmp*) reach CR0 alone, which is a subset.
///
/// Errata:
///   NOT_ASSESSED
///
/// Reference Assessment:
///   DUAL_MATCH
///   VLEPEM and UM0438 both limit the 32-bit BF32/BI32 fields to CR0-CR3.
///   Same-lineage publications; dual publication, not independent.
///
/// Verification:
///   Comment-only check. Verification gap: no test was run in this session.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Architectural specification traceability; register operand
///   range. Review: Independent review not performed.
// Reports whether is VLECR Bit holds for the e200 target.
static bool isVLECRBit(Register Reg) {
  return PPC::VLECRBITRCRegClass.contains(Reg);
}

/// Returns true if the 32-bit value \p Value fits the VLE SCI8 immediate:
/// one byte UI8 at byte position SCL (0-3), with every other bit equal to
/// the fill bit F. It asks PPC::encodeVLESCI8, which the assembler also uses.
///
/// Requirements:
///   MISSING - No requirement names this helper. It supports SRS057
///   (arithmetic and logic with immediate operands) and SRS059 (constant
///   materialisation) through the convert* functions; no Implements link.
///
/// References:
///   NXP/Freescale:
///     VLEPEM Rev. 0, 07/2007 (Freescale Semiconductor).
///     e200_references/instructions/Variable-Length Encoding Programming
///     Environments Manual [VLEPEM].pdf Table 3-2 F, SCL, UI8 (SCI8 format),
///     printed p. 3-5, PDF p. 37: imm_value from F, SCL and UI8 for SCL = 0..3.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Programming%20Environments%20Manual%20%5BVLEPEM%5D.pdf#page=37
///     A.16 SCI8 Form, Figure A-15, printed p. A-6, PDF p. 114.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Programming%20Environments%20Manual%20%5BVLEPEM%5D.pdf#page=114
///   STMicroelectronics:
///     UM0438 Rev 1, July 2007 (STMicroelectronics).
///     e200_references/instructions/Variable-Length Encoding Extension
///     Programming Interface Manual [UM0438].pdf Section 3 Instruction set,
///     printed p. 20, PDF p. 20. Closest section: VLE instructions support
///     reduced immediate fields. The page does not define the SCI8 format.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Extension%20Programming%20Interface%20Manual%20%5BUM0438%5D.pdf#page=20
///     UM0438 defers instruction formats to the EREF; no STMicroelectronics
///     PDF in the submodule defines SCI8.
///
/// Applicability:
///   VLE code on every VLE subtarget: e_addi, e_addic, e_subfic, e_mulli,
///   e_andi., e_ori, e_xori, e_cmpi, e_cmpli.
///
/// Errata:
///   NOT_ASSESSED
///
/// Reference Assessment:
///   SINGLE_NXP
///   Only VLEPEM defines SCI8. encodeVLESCI8 tries SCL 0..3 with F = 0 and
///   F = 1, which reproduces every value of the Table 3-2 formula.
///
/// Verification:
///   Comment-only check. Verification gap: no test was run in this session.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Architectural specification traceability; immediate encoding
///   range. Review: Independent review not performed.
// Reports whether is SCI 8 holds for the e200 target.
static bool isSCI8(uint32_t Value) {
  return PPC::encodeVLESCI8(Value).has_value();
}

/// Converts a Book E load or store with update to the VLE D8 update form when
/// the displacement fits 8 signed bits. A wider displacement on a base other
/// than r1 becomes the D-form access and then e_add16i. A wider immediate on
/// r1 becomes e_li of that displacement into a dead volatile GPR and then the
/// indexed update VLE keeps (stwux and the other *ux forms). Those two steps
/// are one update instruction, so the word at r1 stays the back chain. A load
/// whose destination is r1 is left unconverted: the indexed form is invalid
/// when rA = rD.
///
/// Requirements:
///   MISSING - No requirement names this helper. It supports SRS061 (loads
///   and stores with the update addressing forms) through
///   PPCVLEConversion::convert; no Implements link.
///
/// References:
///   NXP/Freescale:
///     VLEPEM Rev. 0, 07/2007 (Freescale Semiconductor).
///     e200_references/instructions/Variable-Length Encoding Programming
///     Environments Manual [VLEPEM].pdf 2.4.1 Integer Load Instructions,
///     printed p. 2-8, PDF p. 28: update form is invalid if rA = 0 or rA = rD,
///     as in the UISA.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Programming%20Environments%20Manual%20%5BVLEPEM%5D.pdf#page=28
///     Table 3-2 D and D8 fields, printed p. 3-5, PDF p. 37: D8 is an 8-bit
///     signed displacement, D a 16-bit signed displacement.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Programming%20Environments%20Manual%20%5BVLEPEM%5D.pdf#page=37
///     e_lbz/e_lbzu, printed p. 3-39, PDF p. 71.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Programming%20Environments%20Manual%20%5BVLEPEM%5D.pdf#page=71
///     e_lwz/e_lwzu, printed p. 3-44, PDF p. 76: e_lwzu places EA in rA.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Programming%20Environments%20Manual%20%5BVLEPEM%5D.pdf#page=76
///     e_add16i rD,rA,SI, printed p. 3-7, PDF p. 39: GPR(RA) + EXTS(SI).
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Programming%20Environments%20Manual%20%5BVLEPEM%5D.pdf#page=39
///     e_stwu rS,D8(rA), printed p. 3-70, PDF p. 102: D8-mode. Invalid if
///     rA = 0. The page does not make rS = rA invalid.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Programming%20Environments%20Manual%20%5BVLEPEM%5D.pdf#page=102
///     e_li rD,LI20, printed p. 3-42, PDF p. 74: LI20 sign-extended to 32 bits.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Programming%20Environments%20Manual%20%5BVLEPEM%5D.pdf#page=74
///     Table B-2, PDF p. 136: stwux is X-form 7C00016E, category B (Book E
///     encoding kept by VLE). Table 3-1, PDF p. 36, lists the same mnemonic
///     as a non-VLE instruction with that encoding.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Programming%20Environments%20Manual%20%5BVLEPEM%5D.pdf#page=136
///     Table B-3, PDF p. 159: e_stwu is D8 opcode 18000600.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Programming%20Environments%20Manual%20%5BVLEPEM%5D.pdf#page=159
///   Power ISA 2.07 B:
///     e200_references/instructions/Power ISA Version 2.07 B.pdf
///     Book I, PDF p. 87: stwu is D-form opcode 37, stwux is X-form XO 183.
///     Both are invalid only if RA = 0.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Power%20ISA%20Version%202.07%20B.pdf#page=87
///     VLE e_stwu, PDF p. 1322: D8-form, invalid only if RA = 0.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Power%20ISA%20Version%202.07%20B.pdf#page=1322
///   EREF 2.0:
///     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for
///     Freescale Power Architecture Processors [EREFRM].pdf stwux, PDF p. 614:
///     EA = (rA) + (rB), the word is (rS), rA is set to EA. Invalid if rA = 0.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/EREF%202.0%20Programmer%27s%20Reference%20Manual%20for%20Freescale%20Power%20Architecture%20Processors%20%5BEREFRM%5D.pdf#page=614
///   Power Architecture 32-bit ABI Supplement 1.0:
///     e200_references/abi/Power Architecture 32-bit Application Binary
///     Interface Supplement 1.0 Embedded.pdf PDF p. 34 and PDF p. 64: the word
///     at r1 is the back chain, and the stack pointer is updated atomically.
///     The example is stwu 1,-32(1).
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/abi/Power%20Architecture%2032-bit%20Application%20Binary%20Interface%20Supplement%201.0%20Embedded.pdf#page=34
///   STMicroelectronics:
///     UM0438 Rev 1, July 2007 (STMicroelectronics).
///     e200_references/instructions/Variable-Length Encoding Extension
///     Programming Interface Manual [UM0438].pdf Section 3 Instruction set,
///     printed p. 20, PDF p. 20. Closest section: VLE supports reduced
///     displacements. The page does not define D8.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Extension%20Programming%20Interface%20Manual%20%5BUM0438%5D.pdf#page=20
///     UM0438 defers instruction formats to the EREF; no STMicroelectronics
///     PDF in the submodule defines D8 or the e_*u update forms. RM0004
///     (and the ST copy of that manual) defines e_stwu as D8, invalid if
///     rA = 0 (PDF p. 652, PDF p. 775), and defines stwux.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Programmer%27s%20Reference%20Manual%20for%20Book%20E%20Processors%20%5BRM0004%5D.pdf#page=652
///
/// Applicability:
///   VLE code on every VLE subtarget: lbzu, lhzu, lhau, lwzu, stbu, sthu, stwu.
///   The indexed r1 form is stwux, sthux, stbux, lwzux, lhzux, lhaux, lbzux.
///
/// Errata:
///   NONE_IDENTIFIED
///   e200z6RMAD PDF p. 16 and e200z6RMAD1 PDF p. 17 list e_stwu as a 32-bit
///   VLE opcode. e200z6RMAD PDF p. 21 lists stwux as Book E. Neither changes
///   the D8 width or the rA = 0 invalid form. The e200z3 column that says
///   "VLE (16-bit opcodes)" for e_stwu (e200z3coreRM PDF p. 181, UM0434 PDF
///   p. 153) is the same list, relabeled 32-bit by that errata.
///
/// Reference Assessment:
///   MULTI_VERIFIED
///   VLEPEM, Power ISA 2.07 B, EREF, and RM0004 agree: e_stwu is D8, stwux is
///   the wide store-with-update, and a store-with-update is invalid only if
///   rA = 0. The ABI supplement requires the r1 update to be one instruction.
///
/// Verification:
///   vle-conversion.mir expects e_li and stwux for stwu r1, -1040(r1).
///   prologue-stwu.ll and ppc-vle-stwu.c check the object bytes.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Architectural specification traceability; instruction selection.
///   Review: Independent review not performed.
// A dead volatile GPR for the indexed r1 update. r0 first, then the other
// non-reserved volatile GPRs. r1, r2, r13, the base, and the data register
// are not candidates. LQR_Unknown is not dead.
// Reference: plans/double-reference/files/vle-stwu-reference-sweep.md
static Register findDeadVolatileGPR(MachineInstr &MI, Register Data,
                                    Register Base) {
  MachineBasicBlock &MBB = *MI.getParent();
  const MachineFunction &MF = *MBB.getParent();
  const TargetRegisterInfo *TRI = MF.getSubtarget().getRegisterInfo();
  const BitVector Reserved = TRI->getReservedRegs(MF);
  const unsigned Neighborhood = MBB.size();
  static const MCPhysReg Candidates[] = {PPC::R0, PPC::R12, PPC::R11, PPC::R3,
                                         PPC::R4, PPC::R5,  PPC::R6,  PPC::R7,
                                         PPC::R8, PPC::R9,  PPC::R10};
  const MachineBasicBlock::const_iterator At(MI);
  for (MCPhysReg Reg : Candidates) {
    if (Reg == Data || Reg == Base || Reserved.test(Reg))
      continue;
    if (MBB.computeRegisterLiveness(TRI, Reg, At, Neighborhood) ==
        MachineBasicBlock::LQR_Dead)
      return Reg;
  }
  return Register();
}

// Defines convert Update Form for the e200 target.
bool PPCVLEConversion::convertUpdateForm(MachineInstr &MI, unsigned NewOpc) {
  // Loads: RT, EA, D, RA. Stores: EA, RS, D, RA.
  const MachineOperand &Disp = MI.getOperand(2);
  Register Base = MI.getOperand(3).getReg();
  if (Disp.isImm() && isInt<8>(Disp.getImm())) {
    MI.setDesc(TII->get(NewOpc));
    return true;
  }

  unsigned DFormOpc;
  unsigned IndexedOpc;
  bool IsLoad = MI.mayLoad();
  switch (NewOpc) {
  default:
    llvm_unreachable("Unexpected update form");
  case PPC::E_LBZU:
    DFormOpc = PPC::E_LBZ;
    IndexedOpc = PPC::LBZUX;
    break;
  case PPC::E_LHZU:
    DFormOpc = PPC::E_LHZ;
    IndexedOpc = PPC::LHZUX;
    break;
  case PPC::E_LHAU:
    DFormOpc = PPC::E_LHA;
    IndexedOpc = PPC::LHAUX;
    break;
  case PPC::E_LWZU:
    DFormOpc = PPC::E_LWZ;
    IndexedOpc = PPC::LWZUX;
    break;
  case PPC::E_STBU:
    DFormOpc = PPC::E_STB;
    IndexedOpc = PPC::STBUX;
    break;
  case PPC::E_STHU:
    DFormOpc = PPC::E_STH;
    IndexedOpc = PPC::STHUX;
    break;
  case PPC::E_STWU:
    DFormOpc = PPC::E_STW;
    IndexedOpc = PPC::STWUX;
    break;
  }
  Register Data = MI.getOperand(IsLoad ? 0 : 1).getReg();
  // One indexed update keeps the back chain. Splitting r1 into a store and
  // an add leaves a window where r1 does not point at that word.
  if (Base == PPC::R1) {
    if (!Disp.isImm() || !isInt<20>(Disp.getImm()))
      return false;
    // Indexed load-with-update is invalid when rA = rD.
    if (IsLoad && Data == Base)
      return false;
    Register Scratch = findDeadVolatileGPR(MI, Data, Base);
    if (!Scratch)
      return false;
    buildBefore(MI, PPC::E_LI)
        .addReg(Scratch, RegState::Define)
        .addImm(Disp.getImm());
    MachineInstrBuilder Indexed = buildBefore(MI, IndexedOpc);
    if (IsLoad)
      Indexed.addReg(Data, RegState::Define).addReg(Base, RegState::Define);
    else
      Indexed.addReg(Base, RegState::Define).addReg(Data);
    Indexed.addReg(Base).addReg(Scratch, RegState::Kill).cloneMemRefs(MI);
    MI.eraseFromParent();
    ++NumExpanded;
    return true;
  }

  buildBefore(MI, DFormOpc)
      .addReg(Data, getDefRegState(IsLoad))
      .add(Disp)
      .addReg(Base)
      .cloneMemRefs(MI);
  buildBefore(MI, PPC::E_ADD16I)
      .addReg(Base, RegState::Define)
      .addReg(Base)
      .add(Disp);
  MI.eraseFromParent();
  ++NumExpanded;
  return true;
}

// ori, oris, xori, xoris, andi. and andis. take a 16-bit unsigned immediate
// shifted left by \p Shift. VLE has the SCI8 forms e_ori, e_xori and e_andi.,
// and two-operand forms e_or2i, e_or2is, e_and2i. and e_and2is., which update
// their register (VLEPEM ch. 3). In order of preference:
//  1. The SCI8 form, when the immediate has an SCI8 encoding.
//  2. The two-operand form \p TiedOpc when source and result are the same
//     register. xor has none.
//  3. For or and xor (\p CanSplit), two SCI8 forms, one per immediate byte.
//  4. The two-operand form after a copy.
// Defines convert Logical Imm for the e200 target.
bool PPCVLEConversion::convertLogicalImm(MachineInstr &MI, unsigned SCI8Opc,
                                         unsigned TiedOpc, unsigned Shift,
                                         bool CanSplit) {
  Register Dst = MI.getOperand(0).getReg();
  Register Src = MI.getOperand(1).getReg();
  const MachineOperand &ImmOp = MI.getOperand(2);

  if (ImmOp.isImm()) {
    uint32_t Imm = static_cast<uint32_t>(ImmOp.getImm() & 0xFFFF);
    uint32_t Value = Imm << Shift;
    if (isSCI8(Value)) {
      buildBefore(MI, SCI8Opc)
          .addReg(Dst, RegState::Define)
          .addReg(Src)
          .addImm(Value);
      MI.eraseFromParent();
      return true;
    }
    if (CanSplit && !(TiedOpc && Dst == Src)) {
      buildBefore(MI, SCI8Opc)
          .addReg(Dst, RegState::Define)
          .addReg(Src)
          .addImm((Imm & 0xFF00) << Shift);
      buildBefore(MI, SCI8Opc)
          .addReg(Dst, RegState::Define)
          .addReg(Dst)
          .addImm((Imm & 0x00FF) << Shift);
      MI.eraseFromParent();
      ++NumExpanded;
      return true;
    }
  }
  if (!TiedOpc)
    return false;

  if (Dst != Src) {
    buildCopy(MI, Dst, Src);
    ++NumExpanded;
  }
  MachineInstrBuilder MIB =
      buildBefore(MI, TiedOpc).addReg(Dst, RegState::Define).addReg(Dst);
  if (ImmOp.isImm())
    MIB.addImm(ImmOp.getImm() & 0xFFFF);
  else
    MIB.add(ImmOp);
  MI.eraseFromParent();
  return true;
}

// cmpwi and cmplwi become e_cmpi and e_cmpli, whose SCI8 immediate reaches
// CR0-CR3, or e_cmp16i and e_cmpl16i, whose 16-bit immediate reaches only CR0
// (VLEPEM ch. 3).
// Defines convert Compare Imm for the e200 target.
bool PPCVLEConversion::convertCompareImm(MachineInstr &MI, unsigned SCI8Opc,
                                         unsigned CR0Opc, bool Signed) {
  Register CR = MI.getOperand(0).getReg();
  Register Src = MI.getOperand(1).getReg();
  const MachineOperand &ImmOp = MI.getOperand(2);
  if (!ImmOp.isImm() || !isVLECRField(CR))
    return false;

  int64_t Imm = ImmOp.getImm();
  uint32_t Value = Signed ? static_cast<uint32_t>(SignExtend64<16>(Imm))
                          : static_cast<uint32_t>(Imm & 0xFFFF);
  if (isSCI8(Value)) {
    buildBefore(MI, SCI8Opc)
        .addReg(CR, RegState::Define)
        .addReg(Src)
        .addImm(Signed ? SignExtend64<32>(Value) : Value);
  } else if (CR == PPC::CR0) {
    buildBefore(MI, CR0Opc)
        .addReg(Src)
        .addImm(Signed ? SignExtend64<16>(Imm) : Imm & 0xFFFF);
  } else {
    return false;
  }
  MI.eraseFromParent();
  return true;
}

// Records the e200 behavior covered by PPCVLEConversion.
// [Req: SRS057]
// [Req: SRS073]

// Records the e200 behavior covered by PPCVLEConversion.
// [Req: SRS057]
// [Req: SRS073]
bool PPCVLEConversion::convert(MachineInstr &MI) {
  unsigned Opc = MI.getOpcode();
  if (unsigned NewOpc = getVLEOpcodeSameOperands(Opc)) {
    MI.setDesc(TII->get(NewOpc));
    return true;
  }

  switch (Opc) {
  default:
    return false;

  // Update forms (D8; VLEPEM 2.4.1).
  case PPC::LBZU:
    return convertUpdateForm(MI, PPC::E_LBZU);
  case PPC::LHZU:
    return convertUpdateForm(MI, PPC::E_LHZU);
  case PPC::LHAU:
    return convertUpdateForm(MI, PPC::E_LHAU);
  case PPC::LWZU:
    return convertUpdateForm(MI, PPC::E_LWZU);
  case PPC::STBU:
    return convertUpdateForm(MI, PPC::E_STBU);
  case PPC::STHU:
    return convertUpdateForm(MI, PPC::E_STHU);
  case PPC::STWU:
    return convertUpdateForm(MI, PPC::E_STWU);

  // Load and store multiple (e_lmw, e_stmw: D8).
  case PPC::LMW:
  case PPC::STMW: {
    const MachineOperand &Disp = MI.getOperand(1);
    if (!Disp.isImm() || !isInt<8>(Disp.getImm()))
      return false;
    MI.setDesc(TII->get(Opc == PPC::LMW ? PPC::E_LMW : PPC::E_STMW));
    return true;
  }

  // li: e_li has a 20-bit signed immediate (LI20). The relocations of
  // e_li's split field are not defined for symbols with @l, so li of a
  // symbol becomes e_li 0 and an e_add16i, whose D field takes them
  // (VLEPIM Rev. 1, Table 2-4).
  case PPC::LI: {
    if (MI.getOperand(1).isImm()) {
      MI.setDesc(TII->get(PPC::E_LI));
      return true;
    }
    Register Dst = MI.getOperand(0).getReg();
    buildBefore(MI, PPC::E_LI).addReg(Dst, RegState::Define).addImm(0);
    buildBefore(MI, PPC::E_ADD16I)
        .addReg(Dst, RegState::Define)
        .addReg(Dst)
        .add(MI.getOperand(1));
    MI.eraseFromParent();
    ++NumExpanded;
    return true;
  }

  // lis: e_lis has the 16-bit immediate of the I16L form.
  case PPC::LIS: {
    MachineOperand &ImmOp = MI.getOperand(1);
    if (ImmOp.isImm())
      ImmOp.setImm(ImmOp.getImm() & 0xFFFF);
    MI.setDesc(TII->get(PPC::E_LIS));
    return true;
  }

  // addi: e_add16i (D form, 16-bit signed immediate). Unlike addi, e_add16i
  // reads GPR0 when RA = 0, so addi from the literal zero becomes e_li.
  case PPC::ADDI:
  case PPC::LA:
    if (MI.getOperand(1).getReg() == PPC::ZERO) {
      // Small data: e_add16i rD, 0, sym@sda21 takes R_PPC_VLE_SDA21, whose
      // RA field the linker sets to r13, r2 or, for .PPC.EMB.sdata0, makes
      // the instruction e_li (VLEPIM Rev. 1, Table 2-4).
      if (MI.getOperand(2).getTargetFlags() == PPCII::MO_SDA21) {
        buildBefore(MI, PPC::E_ADD16I)
            .add(MI.getOperand(0))
            .addReg(PPC::R0, RegState::Undef)
            .add(MI.getOperand(2));
        MI.eraseFromParent();
        return true;
      }
      if (!MI.getOperand(2).isImm())
        return false;
      buildBefore(MI, PPC::E_LI)
          .add(MI.getOperand(0))
          .addImm(MI.getOperand(2).getImm());
      MI.eraseFromParent();
      return true;
    }
    MI.setDesc(TII->get(PPC::E_ADD16I));
    return true;

  // addis: e_addi when the shifted immediate has an SCI8 encoding; otherwise
  // e_add2is, which adds to its register. From the literal zero, e_lis.
  case PPC::ADDIS: {
    Register Dst = MI.getOperand(0).getReg();
    Register Src = MI.getOperand(1).getReg();
    MachineOperand ImmOp = MI.getOperand(2);
    if (ImmOp.isImm())
      ImmOp.setImm(SignExtend64<16>(ImmOp.getImm()));
    if (Src == PPC::ZERO) {
      if (ImmOp.isImm())
        ImmOp.setImm(ImmOp.getImm() & 0xFFFF);
      buildBefore(MI, PPC::E_LIS).addReg(Dst, RegState::Define).add(ImmOp);
    } else if (ImmOp.isImm() &&
               isSCI8(static_cast<uint32_t>(ImmOp.getImm() << 16))) {
      buildBefore(MI, PPC::E_ADDI)
          .addReg(Dst, RegState::Define)
          .addReg(Src)
          .addImm(SignExtend64<32>(ImmOp.getImm() << 16));
    } else {
      if (Dst != Src) {
        buildCopy(MI, Dst, Src);
        ++NumExpanded;
      }
      buildBefore(MI, PPC::E_ADD2IS)
          .addReg(Dst, RegState::Define)
          .addReg(Dst)
          .add(ImmOp);
    }
    MI.eraseFromParent();
    return true;
  }

  // addic[.] and subfic: only the SCI8 forms e_addic[.] and e_subfic exist.
  case PPC::ADDIC:
  case PPC::ADDIC_rec:
  case PPC::SUBFIC: {
    const MachineOperand &ImmOp = MI.getOperand(2);
    if (!ImmOp.isImm() ||
        !isSCI8(static_cast<uint32_t>(SignExtend64<16>(ImmOp.getImm()))))
      return false;
    MI.getOperand(2).setImm(SignExtend64<16>(ImmOp.getImm()));
    MI.setDesc(TII->get(Opc == PPC::ADDIC       ? PPC::E_ADDIC
                        : Opc == PPC::ADDIC_rec ? PPC::E_ADDIC_rec
                                                : PPC::E_SUBFIC));
    return true;
  }

  // mulli: e_mulli (SCI8) or e_mull2i (16-bit signed, updates its register).
  case PPC::MULLI: {
    Register Dst = MI.getOperand(0).getReg();
    Register Src = MI.getOperand(1).getReg();
    const MachineOperand &ImmOp = MI.getOperand(2);
    if (!ImmOp.isImm())
      return false;
    int64_t Imm = SignExtend64<16>(ImmOp.getImm());
    if (isSCI8(static_cast<uint32_t>(Imm))) {
      buildBefore(MI, PPC::E_MULLI)
          .addReg(Dst, RegState::Define)
          .addReg(Src)
          .addImm(Imm);
    } else {
      if (Dst != Src) {
        buildCopy(MI, Dst, Src);
        ++NumExpanded;
      }
      buildBefore(MI, PPC::E_MULL2I)
          .addReg(Dst, RegState::Define)
          .addReg(Dst)
          .addImm(Imm);
    }
    MI.eraseFromParent();
    return true;
  }

  case PPC::ORI:
    return convertLogicalImm(MI, PPC::E_ORI, PPC::E_OR2I, 0, true);
  case PPC::ORIS:
    return convertLogicalImm(MI, PPC::E_ORI, PPC::E_OR2IS, 16, true);
  case PPC::XORI:
    return convertLogicalImm(MI, PPC::E_XORI, 0, 0, true);
  case PPC::XORIS:
    return convertLogicalImm(MI, PPC::E_XORI, 0, 16, true);
  case PPC::ANDI_rec:
    return convertLogicalImm(MI, PPC::E_ANDI_rec, PPC::E_AND2I_rec, 0, false);
  case PPC::ANDIS_rec:
    return convertLogicalImm(MI, PPC::E_ANDI_rec, PPC::E_AND2IS_rec, 16, false);

  // nop is ori 0,0,0; the VLE no-op e_nop is e_ori 0,0,0 (VLEPIM Rev. 1,
  // Table A-23).
  case PPC::NOP:
    buildBefore(MI, PPC::E_ORI)
        .addReg(PPC::R0, RegState::Define)
        .addReg(PPC::R0)
        .addImm(0);
    MI.eraseFromParent();
    return true;

  case PPC::CMPWI:
    return convertCompareImm(MI, PPC::E_CMPI, PPC::E_CMP16I, /*Signed=*/true);
  case PPC::CMPLWI:
    return convertCompareImm(MI, PPC::E_CMPLI, PPC::E_CMPL16I,
                             /*Signed=*/false);

  // rlwinm.: e_rlwinm has no record form. e_cmpi CR0 with 0 sets CR0 as the
  // record form does: LT, GT and EQ from the signed result, SO from XER.
  case PPC::RLWINM_rec: {
    Register Dst = MI.getOperand(0).getReg();
    buildBefore(MI, PPC::E_RLWINM)
        .addReg(Dst, RegState::Define)
        .add(MI.getOperand(1))
        .add(MI.getOperand(2))
        .add(MI.getOperand(3))
        .add(MI.getOperand(4));
    buildBefore(MI, PPC::E_CMPI)
        .addReg(PPC::CR0, RegState::Define)
        .addReg(Dst)
        .addImm(0);
    MI.eraseFromParent();
    ++NumExpanded;
    return true;
  }

  // rlwimi.: e_rlwimi and a compare of the result with 0, as for rlwinm.
  case PPC::RLWIMI_rec: {
    Register Dst = MI.getOperand(0).getReg();
    buildBefore(MI, PPC::E_RLWIMI)
        .addReg(Dst, RegState::Define)
        .add(MI.getOperand(1))
        .add(MI.getOperand(2))
        .add(MI.getOperand(3))
        .add(MI.getOperand(4))
        .add(MI.getOperand(5));
    buildBefore(MI, PPC::E_CMPI)
        .addReg(PPC::CR0, RegState::Define)
        .addReg(Dst)
        .addImm(0);
    MI.eraseFromParent();
    ++NumExpanded;
    return true;
  }

  // rlwnm[.]: e_rlw rotates by a register without a mask, so apply the mask
  // with e_rlwinm. For the record form, compare the result with 0.
  case PPC::RLWNM_rec: {
    Register Dst = MI.getOperand(0).getReg();
    buildBefore(MI, PPC::E_RLW)
        .addReg(Dst, RegState::Define)
        .add(MI.getOperand(1))
        .add(MI.getOperand(2));
    buildBefore(MI, PPC::E_RLWINM)
        .addReg(Dst, RegState::Define)
        .addReg(Dst)
        .addImm(0)
        .add(MI.getOperand(3))
        .add(MI.getOperand(4));
    buildBefore(MI, PPC::E_CMPI)
        .addReg(PPC::CR0, RegState::Define)
        .addReg(Dst)
        .addImm(0);
    MI.eraseFromParent();
    ++NumExpanded;
    return true;
  }
  case PPC::RLWNM: {
    Register Dst = MI.getOperand(0).getReg();
    int64_t MB = MI.getOperand(3).getImm();
    int64_t ME = MI.getOperand(4).getImm();
    buildBefore(MI, PPC::E_RLW)
        .addReg(Dst, RegState::Define)
        .add(MI.getOperand(1))
        .add(MI.getOperand(2));
    if (MB != 0 || ME != 31) {
      buildBefore(MI, PPC::E_RLWINM)
          .addReg(Dst, RegState::Define)
          .addReg(Dst)
          .addImm(0)
          .addImm(MB)
          .addImm(ME);
      ++NumExpanded;
    }
    MI.eraseFromParent();
    return true;
  }

  // CR bit set, clear and not, and the CR6 (bit 6) set and clear used for
  // variadic calls, as e_creqv, e_crxor and e_crnor.
  case PPC::CRSET:
  case PPC::CRUNSET:
  case PPC::CR6SET:
  case PPC::CR6UNSET: {
    bool IsSet = Opc == PPC::CRSET || Opc == PPC::CR6SET;
    Register Bit = (Opc == PPC::CRSET || Opc == PPC::CRUNSET)
                       ? MI.getOperand(0).getReg()
                       : Register(PPC::CR1EQ);
    buildBefore(MI, IsSet ? PPC::E_CREQV : PPC::E_CRXOR)
        .addReg(Bit, RegState::Define)
        .addReg(Bit, RegState::Undef)
        .addReg(Bit, RegState::Undef);
    MI.eraseFromParent();
    return true;
  }
  case PPC::CRNOT:
    buildBefore(MI, PPC::E_CRNOR)
        .add(MI.getOperand(0))
        .add(MI.getOperand(1))
        .add(MI.getOperand(1));
    MI.eraseFromParent();
    return true;

  // Conditional branches: e_bc with BI32 in CR0-CR3 and BO32 false, true or
  // a CTR test without a condition (VLEPEM 2.3.2, Table 2-5). There are no
  // branch hints. An immediate target counts words in Book E and halfwords
  // in VLE.
  case PPC::BCC: {
    Register CR = MI.getOperand(1).getReg();
    if (!isVLECRField(CR))
      return false;
    auto Pred = static_cast<PPC::Predicate>(MI.getOperand(0).getImm());
    MachineOperand Target = MI.getOperand(2);
    if (Target.isImm())
      Target.setImm(Target.getImm() * 2);
    buildBefore(MI, PPC::E_BCC)
        .addImm(PPC::getPredicate(PPC::getPredicateCondition(Pred),
                                  PPC::BR_NO_HINT))
        .addReg(CR)
        .add(Target);
    MI.eraseFromParent();
    return true;
  }
  // CTRL_DEP is a BCC that is not a terminator.
  case PPC::CTRL_DEP: {
    Register CR = MI.getOperand(1).getReg();
    if (!isVLECRField(CR) || !MI.getOperand(2).isImm())
      return false;
    auto Pred = static_cast<PPC::Predicate>(MI.getOperand(0).getImm());
    buildBefore(MI, PPC::E_CTRL_DEP)
        .addImm(PPC::getPredicate(PPC::getPredicateCondition(Pred),
                                  PPC::BR_NO_HINT))
        .addReg(CR)
        .addImm(MI.getOperand(2).getImm() * 2);
    MI.eraseFromParent();
    return true;
  }
  // bcl 20,31 (branch always and link) is e_bl.
  case PPC::BCLalways: {
    MachineOperand Target = MI.getOperand(0);
    if (Target.isImm())
      Target.setImm(Target.getImm() * 2);
    buildBefore(MI, PPC::E_BL).add(Target);
    MI.eraseFromParent();
    return true;
  }
  case PPC::BC:
  case PPC::BCn: {
    Register Bit = MI.getOperand(0).getReg();
    if (!isVLECRBit(Bit))
      return false;
    MachineOperand Target = MI.getOperand(1);
    if (Target.isImm())
      Target.setImm(Target.getImm() * 2);
    // e_bc reads and writes CTR only with the BO32 decrement encodings, so
    // leave out the implicit CTR operands of its description.
    MachineFunction &MF = *MI.getMF();
    MachineInstr *NewMI = MF.CreateMachineInstr(
        TII->get(PPC::E_BC), MI.getDebugLoc(), /*NoImplicit=*/true);
    MI.getParent()->insert(MI, NewMI);
    MachineInstrBuilder(MF, NewMI)
        .addImm(Opc == PPC::BC ? 1 : 0)
        .addReg(Bit)
        .add(Target);
    MI.eraseFromParent();
    return true;
  }
  case PPC::BDNZ:
  case PPC::BDZ: {
    MachineOperand Target = MI.getOperand(0);
    if (Target.isImm())
      Target.setImm(Target.getImm() * 2);
    buildBefore(MI, PPC::E_BC)
        .addImm(Opc == PPC::BDNZ ? 2 : 3)
        .addReg(PPC::CR0LT, RegState::Undef)
        .add(Target);
    MI.eraseFromParent();
    return true;
  }
  }
}

// PPCVLEConversion::runOnMachineFunction is a code-generation pass entry.
// PPCVLEConversion selects VLE forms of instructions that are already defined.
// The opcodes it selects are documented on the instruction definitions. This
// function adds no opcode.
//
// Requirements:
//   N/A - Internal LLVM implementation detail.
//
// References:
//   VLEPEM 2.2.1, PDF p. 23: most primary-opcode-31 instructions keep their
//   encoding. Other Book E encodings are not VLE instructions. ESR[VLEMI]
//   is set when executing an illegal instruction from VLE storage.
//   https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Programming%20Environments%20Manual%20%5BVLEPEM%5D.pdf#page=23
//
// Applicability:
//   Internal to VLE code generation.
//
// Errata:
//   NONE_IDENTIFIED
//
// Reference Assessment:
//   SINGLE_NXP
//   VLEPEM 2.2.1 is the statement that opcode 31 stays and other Book E
//   encodings do not.
//
// Verification:
//   vle-conversion-fail.mir expects a diagnostic for an instruction the
//   pass cannot convert. Shared opcode-31 instructions in vle-conversion.mir
//   stay.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Pass classification.
//   Review: AI-assisted reference check only. Independent review outstanding.
// True when the instruction's encoding is one VLE keeps: a VLE opcode, a
// pseudo, or a Book E opcode 31 form in VLEPEM Table B-3. Anything else that
// convert() did not rewrite must not be emitted.
//
// A size other than one instruction word never reaches the object as that
// opcode. Size 0 prints as a comment (TCRETURNdi). PseudoEIEIO is 12 bytes
// and the asm printer lowers it to two e_ori and eieio, checking each one.
// Those descriptions are not MCID::Pseudo, and their operands are not all
// registers or immediates, so they cannot be re-encoded here.
bool PPCVLEConversion::encodingKeptByVLE(const MachineInstr &MI,
                                         const MCInstrInfo &MCII,
                                         MCCodeEmitter &Emitter,
                                         const MCSubtargetInfo &STI) const {
  const MCInstrDesc &Desc = MCII.get(MI.getOpcode());
  if (Desc.isPseudo() || (Desc.getSize() != 2 && Desc.getSize() != 4))
    return true;
  MCInst Inst;
  Inst.setOpcode(MI.getOpcode());
  for (const MachineOperand &MO : MI.explicit_operands()) {
    if (MO.isReg())
      Inst.addOperand(MCOperand::createReg(MO.getReg()));
    else if (MO.isImm())
      Inst.addOperand(MCOperand::createImm(MO.getImm()));
    else
      return false;
  }
  if (Inst.getNumOperands() != Desc.getNumOperands())
    return false;
  return PPC::isAvailableInVLE(Inst, MCII, Emitter, STI);
}

// Runs run On Machine Function for the e200 code generator.
bool PPCVLEConversion::runOnMachineFunction(MachineFunction &MF) {
  const PPCSubtarget &Subtarget = MF.getSubtarget<PPCSubtarget>();
  // Not skippable: Book E instructions are not valid in VLE code.
  if (!Subtarget.hasVLE())
    return false;
  TII = Subtarget.getInstrInfo();

  const TargetMachine &TM = MF.getTarget();
  MCContext Ctx(TM.getTargetTriple(), TM.getMCAsmInfo(), TM.getMCRegisterInfo(),
                Subtarget);
  std::unique_ptr<MCCodeEmitter> Emitter(
      createPPCMCCodeEmitter(*TM.getMCInstrInfo(), Ctx));
  const MCInstrInfo &MCII = *TM.getMCInstrInfo();

  bool Changed = false;
  for (MachineBasicBlock &MBB : MF) {
    for (MachineInstr &MI : make_early_inc_range(MBB)) {
      if (MI.isMetaInstruction() || MI.isInlineAsm() || MI.isPseudo())
        continue;
      if (TII->get(MI.getOpcode()).TSFlags & PPCII::VLE)
        continue;
      LLVM_DEBUG(dbgs() << "VLE conversion: " << MI);
      if (convert(MI)) {
        Changed = true;
        ++NumConverted;
        continue;
      }
      if (encodingKeptByVLE(MI, MCII, *Emitter, Subtarget))
        continue;
      const Function &F = MF.getFunction();
      F.getContext().diagnose(DiagnosticInfoUnsupported(
          F, "instruction " + Twine(TII->getName(MI.getOpcode())) +
                 " in function " + MF.getName() + " has no VLE encoding"));
    }
  }
  return Changed;
}
