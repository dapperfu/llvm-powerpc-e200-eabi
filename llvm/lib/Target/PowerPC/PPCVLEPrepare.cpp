//===-- PPCVLEPrepare.cpp - Prepare Book E instructions for VLE -----------===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//
//
// Code generation for the Variable-Length Encoding (VLE) selects Book E
// instructions, and PPCVLEConversion rewrites them as VLE instructions after
// register allocation. Some Book E instructions have no VLE equivalent that
// takes the same operands, and rewriting them after register allocation would
// need a scratch register or an extra copy. This pass, which runs on SSA form
// just before register allocation, rewrites those (VLE Programming
// Environments Manual, Rev. 0, "VLEPEM" below, ch. 3):
//  - Compares whose immediate has no SCI8 encoding: e_cmp16i and e_cmpl16i
//    hold a 16-bit immediate but always set CR0, so the result is copied out
//    of CR0.
//  - addic, addic., subfic and twi whose immediate has no SCI8 encoding:
//    VLE has only the SCI8 forms (or, for twi, no form), so the immediate is
//    loaded into a register for addc, addc., subfc or tw.
//  - addis, mulli, ori, oris, andi. and andis. whose immediate has no SCI8
//    encoding, or is a symbol: VLE has the two-operand forms e_add2is,
//    e_mull2i, e_or2i, e_or2is, e_and2i. and e_and2is., which update their
//    register. Tying the operands here lets the register allocator avoid the
//    copy.
//  - ori and addi of a lis that together build a constant in the 20-bit
//    signed range of e_li: one e_li replaces the pair, and the lis goes once
//    nothing else uses it.
//
//===----------------------------------------------------------------------===//

#include "MCTargetDesc/PPCMCTargetDesc.h"
#include "PPC.h"
#include "PPCInstrInfo.h"
#include "PPCSubtarget.h"
#include "llvm/ADT/Statistic.h"
#include "llvm/CodeGen/MachineFunctionPass.h"
#include "llvm/CodeGen/MachineInstrBuilder.h"
#include "llvm/CodeGen/MachineRegisterInfo.h"
#include "llvm/Support/CommandLine.h"
#include "llvm/Support/MathExtras.h"

using namespace llvm;

#define DEBUG_TYPE "ppc-vle-prepare"

STATISTIC(NumRewritten, "Number of Book E instructions rewritten for VLE");
STATISTIC(NumLoadImm20, "Number of lis pairs replaced by e_li");

static cl::opt<bool>
    EnableVLELoadImm20("ppc-vle-li20", cl::Hidden, cl::init(true),
                       cl::desc("Build 20-bit constants with one e_li"));

namespace {

class PPCVLEPrepare : public MachineFunctionPass {
public:
  static char ID;

  // Defines PPCVLE Prepare for the e200 target.
  PPCVLEPrepare() : MachineFunctionPass(ID) {}

  bool runOnMachineFunction(MachineFunction &MF) override;

  // Returns the pass name for the e200 code generator.
  StringRef getPassName() const override { return "PowerPC VLE Preparation"; }

  // Returns the analysis usage for the e200 code generator.
  void getAnalysisUsage(AnalysisUsage &AU) const override {
    AU.setPreservesCFG();
    MachineFunctionPass::getAnalysisUsage(AU);
  }

  // Returns the required properties for the e200 code generator.
  MachineFunctionProperties getRequiredProperties() const override {
    return MachineFunctionProperties().setIsSSA();
  }

private:
  const PPCInstrInfo *TII = nullptr;
  MachineRegisterInfo *MRI = nullptr;

  bool rewrite(MachineInstr &MI);
  Register loadImm(MachineInstr &MI, int64_t Imm);
  bool rewriteCompare(MachineInstr &MI, unsigned CR0Opc, bool Signed);
  bool rewriteWithRegister(MachineInstr &MI, unsigned RegOpc);
  bool rewriteTied(MachineInstr &MI, unsigned TiedOpc, unsigned Shift,
                   bool Signed);
  bool rewriteLoadImm20(MachineInstr &MI);
};

} // end anonymous namespace

char PPCVLEPrepare::ID = 0;

/// Registers the pass with LLVM under the name ppc-vle-prepare, so tests and
/// llc -run-pass can run it by itself. The pass only reads and rewrites
/// machine instructions; it is not an analysis.
///
/// Requirements:
///   N/A - Internal LLVM implementation detail.
///   Pass registration does not define processor behavior.
///
/// References:
///   NXP/Freescale:
///     instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
///     Rev. 0, 07/2007
///     Section 3.1, p. 3-1
///     PDF p. 33, Table 3-1 Non-VLE Instructions Listed by Mnemonic
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Programming%20Environments%20Manual%20%5BVLEPEM%5D.pdf#page=33
///     This page lists the Book E instructions VLE keeps. It does not define
///     LLVM pass registration.
///
///   STMicroelectronics:
///     cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf
///     Rev 2, Nov 2013
///     Section 5.13 (Table 112 follows Table 111), p. 142
///     PDF p. 141, Table 112 Full instruction listing
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/cores/e200z3%20PowerPC%20Core%20Reference%20Manual%20%5BUM0434%5D.pdf#page=141
///     This page starts the e200z3 instruction list, VLE included. It does
///     not define LLVM pass registration.
///
/// Applicability:
///   LLVM PowerPC back end, all subtargets. The pass does work only when the
///   subtarget has VLE (see runOnMachineFunction).
///
/// Errata:
///   N/A - Pass registration has no hardware behavior.
///
/// Reference Assessment:
///   N/A - Neither manufacturer defines LLVM pass registration.
///
/// Verification:
///   llvm/test/CodeGen/PowerPC/vle/vle-prepare.mir runs the pass by this name
///   (-run-pass=ppc-vle-prepare). This commit ran the comment-only check.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Configuration management of an LLVM implementation detail.
///   Review: Independent review not performed.
INITIALIZE_PASS(PPCVLEPrepare, DEBUG_TYPE, "PowerPC VLE Preparation", false,
                false)

// Defines create PPCVLE Prepare Pass for the e200 target.
FunctionPass *llvm::createPPCVLEPreparePass() { return new PPCVLEPrepare(); }

/// Returns true if a 32-bit value fits the VLE SCI8 immediate. SCI8 is one
/// 8-bit byte placed at byte 0, 1, 2 or 3, with every other bit equal to the
/// F bit. The test uses the same encoder as the assembler.
///
/// Requirements:
///   MISSING - No UID is allocated to this helper. The file register lists
///   SRS059 for this file; SCI8 range checks need a derived requirement.
///
/// References:
///   NXP/Freescale:
///     instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
///     Rev. 0, 07/2007
///     Section 3.2, p. 3-5
///     PDF p. 37, Table 3-2, F, SCL, UI8 (SCI8 format) row
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Programming%20Environments%20Manual%20%5BVLEPEM%5D.pdf#page=37
///
///   STMicroelectronics:
///     cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf
///     Rev 2, Nov 2013
///     Section 5.13, p. 153
///     PDF p. 152, Table 112 rows e_cmpi, e_cmpli, e_mulli
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/cores/e200z3%20PowerPC%20Core%20Reference%20Manual%20%5BUM0434%5D.pdf#page=152
///     This page lists the SCI8 instructions by name only. No ST document in
///     e200_references defines the SCI8 format.
///
/// Applicability:
///   VLE, all e200 cores with the VLE APU. Book E code does not use SCI8.
///
/// Errata:
///   NOT_ASSESSED
///
/// Reference Assessment:
///   SINGLE_NXP - Only VLEPEM defines SCI8. The value test itself is in
///   PPC::encodeVLESCI8, which this helper calls.
///
/// Verification:
///   llvm/test/CodeGen/PowerPC/vle/vle-prepare.mir: immediates with an SCI8
///   encoding are left unchanged. This commit ran the comment-only check.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Architectural specification traceability; instruction
///   encoding range selection.
///   Review: Independent review not performed.
// Reports whether is SCI 8 holds for the e200 target.
static bool isSCI8(uint32_t Value) {
  return PPC::encodeVLESCI8(Value).has_value();
}

/// Return true if operand \p OpNo of \p MI is an immediate that, sign- or
/// zero-extended from 16 bits and shifted left by \p Shift, has no SCI8
/// encoding. Such an instruction needs a 16-bit immediate form (SI or UI) or a
/// register, so this pass rewrites it; a symbol operand returns false.
///
/// Requirements:
///   MISSING - No UID is allocated to this helper. The file register lists
///   SRS059 for this file; SCI8 range checks need a derived requirement.
///
/// References:
///   NXP/Freescale:
///     instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
///     Rev. 0, 07/2007
///     Section 3.2, p. 3-5
///     PDF p. 37, Table 3-2, SCI8, SI (D, I16A format) and UI (I16A, I16L
///     format) rows
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Programming%20Environments%20Manual%20%5BVLEPEM%5D.pdf#page=37
///
///   STMicroelectronics:
///     cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf
///     Rev 2, Nov 2013
///     Section 5.13, p. 153
///     PDF p. 152, Table 112 rows e_cmp16i, e_cmpi, e_mull2i, e_mulli,
///     e_or2i, e_or2is
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/cores/e200z3%20PowerPC%20Core%20Reference%20Manual%20%5BUM0434%5D.pdf#page=152
///     This page shows that both the SCI8 and the 16-bit immediate forms
///     exist. It gives no immediate ranges.
///
/// Applicability:
///   VLE APU, all e200 cores that implement VLE.
///
/// Errata:
///   NOT_ASSESSED
///
/// Reference Assessment:
///   SINGLE_NXP - Only VLEPEM gives the SCI8, SI and UI ranges.
///
/// Verification:
///   llvm/test/CodeGen/PowerPC/vle/vle-prepare.mir: compares, register_forms
///   and tied_forms check an SCI8 value left alone and a wider value
///   rewritten. This commit ran the comment-only check.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Architectural specification traceability; instruction
///   encoding range selection.
///   Review: Independent review not performed.
// Defines needs Wide Imm for the e200 target.
static bool needsWideImm(const MachineInstr &MI, unsigned OpNo, unsigned Shift,
                         bool Signed) {
  const MachineOperand &MO = MI.getOperand(OpNo);
  if (!MO.isImm())
    return false;
  int64_t Imm = Signed ? SignExtend64<16>(MO.getImm()) : MO.getImm() & 0xFFFF;
  return !isSCI8(static_cast<uint32_t>(Imm << Shift));
}

/// Loads a 16-bit signed constant into a new virtual register just before
/// \p MI and returns that register. It emits Book E li (addi from zero);
/// PPCVLEConversion later turns it into se_li or e_li.
///
/// Requirements:
///   MISSING - No UID is allocated to this helper. SRS059 (constant
///   materialisation) is the closest; the helper feeds addc, subfc and tw.
///
/// References:
///   NXP/Freescale:
///     instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
///     Rev. 0, 07/2007
///     Chapter 3 instruction pages, _lix, p. 3-42
///     PDF p. 74, e_li rD,LI20 and se_li rX,UI7
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Programming%20Environments%20Manual%20%5BVLEPEM%5D.pdf#page=74
///
///   STMicroelectronics:
///     cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf
///     Rev 2, Nov 2013
///     Section 8.7, p. 223
///     PDF p. 222, Table 158 row e_li, e_lis, se_li ("The UISA defines li as
///     a simplified mnemonic for addi")
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/cores/e200z3%20PowerPC%20Core%20Reference%20Manual%20%5BUM0434%5D.pdf#page=222
///
/// Applicability:
///   VLE APU, all e200 cores that implement VLE. The value is always in the
///   16-bit signed range, which e_li covers.
///
/// Errata:
///   NOT_ASSESSED
///
/// Reference Assessment:
///   IMPLEMENTATION_DERIVED - Both pages show that VLE loads small constants
///   with e_li or se_li and that li is addi. Creating a virtual register is an
///   LLVM detail.
///
/// Verification:
///   llvm/test/CodeGen/PowerPC/vle/vle-prepare.mir, register_forms (LI before
///   ADDC, ADDC_rec, SUBFC and TW). This commit ran the comment-only check.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Architectural specification traceability; register
///   allocation input (virtual register creation).
///   Review: Independent review not performed.
// Defines load Imm for the e200 target.
Register PPCVLEPrepare::loadImm(MachineInstr &MI, int64_t Imm) {
  Register Reg = MRI->createVirtualRegister(&PPC::GPRCRegClass);
  BuildMI(*MI.getParent(), MI, MI.getDebugLoc(), TII->get(PPC::LI), Reg)
      .addImm(Imm);
  return Reg;
}

/// cmpwi and cmplwi: e_cmpi and e_cmpli take an SCI8 immediate and set any of
/// CR0-CR3; e_cmp16i and e_cmpl16i take a 16-bit immediate and set CR0. When
/// the immediate has no SCI8 encoding, this emits the 16-bit form and copies
/// CR0 to the compare's original result register.
///
/// Requirements:
///   MISSING - No UID is allocated to this function. SRS062 (comparison and
///   selection) is the closest existing requirement and is not allocated to
///   this file in reqs/trace/file_register.tsv.
///
/// References:
///   NXP/Freescale:
///     instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
///     Rev. 0, 07/2007
///     Chapter 3 instruction pages, _cmp, p. 3-21
///     PDF p. 53, e_cmp16i rA,SI (CR0 only) and e_cmpi crD32,rA,SCI8 (CR0-CR3)
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Programming%20Environments%20Manual%20%5BVLEPEM%5D.pdf#page=53
///     Chapter 3 instruction pages, _cmpl_, p. 3-27
///     PDF p. 59, e_cmpl16i rA,UI (CR0 only) and e_cmpli crD32,rA,SCI8
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Programming%20Environments%20Manual%20%5BVLEPEM%5D.pdf#page=59
///
///   STMicroelectronics:
///     instructions/Variable-Length Encoding Extension Programming Interface Manual [UM0438].pdf
///     Rev 1, July 2007
///     Section A.6, p. 36
///     PDF p. 36, Table 27 Word compare simplified mnemonics (e_cmpwi cr0 is
///     e_cmp16i, e_cmpwi crD is e_cmpi; e_cmplwi likewise)
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Extension%20Programming%20Interface%20Manual%20%5BUM0438%5D.pdf#page=36
///
/// Applicability:
///   VLE APU, all e200 cores that implement VLE. 32-bit word compares only.
///
/// Errata:
///   NOT_ASSESSED
///
/// Reference Assessment:
///   DUAL_PARTIAL - Both manuals map the CR0 compare to e_cmp16i/e_cmpl16i
///   and other CR fields to e_cmpi/e_cmpli. Only VLEPEM gives the SCI8 and
///   16-bit ranges and the CR0-CR3 limit. UM0438 is ST's edition of the
///   Freescale VLE PIM (common lineage, not independent). VLEPEM pseudocode
///   typo on p. 3-27: DRD-PPCVLEPREPARE-CPP-002.
///
/// Verification:
///   llvm/test/CodeGen/PowerPC/vle/vle-prepare.mir, compares (CMPWI -1 kept;
///   CMPWI 1000 becomes E_CMP16I and a COPY of CR0). This commit ran the
///   comment-only check.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Architectural specification traceability; instruction
///   selection of compare forms.
///   Review: Independent review not performed.
// Defines rewrite Compare for the e200 target.
bool PPCVLEPrepare::rewriteCompare(MachineInstr &MI, unsigned CR0Opc,
                                   bool Signed) {
  if (!needsWideImm(MI, 2, 0, Signed))
    return false;
  Register CR = MI.getOperand(0).getReg();
  int64_t Imm = MI.getOperand(2).getImm();
  MachineBasicBlock &MBB = *MI.getParent();
  const DebugLoc &DL = MI.getDebugLoc();
  BuildMI(MBB, MI, DL, TII->get(CR0Opc))
      .add(MI.getOperand(1))
      .addImm(Signed ? SignExtend64<16>(Imm) : Imm & 0xFFFF);
  BuildMI(MBB, MI, DL, TII->get(TargetOpcode::COPY), CR).addReg(PPC::CR0);
  MI.eraseFromParent();
  return true;
}

/// addic, addic. and subfic: when the immediate has no SCI8 encoding, load it
/// into a register and use addc, addc. or subfc, which VLE keeps (VLEPEM
/// 2.4.4). VLE has e_addic[.] and e_subfic[.] only with SCI8 immediates.
///
/// Requirements:
///   MISSING - No UID is allocated to this function. SRS057 (integer
///   arithmetic) and SRS073 (only available instructions are emitted) are
///   the closest and are not allocated to this file.
///
/// References:
///   NXP/Freescale:
///     instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
///     Rev. 0, 07/2007
///     Section 2.4.4, p. 2-9
///     PDF p. 29, addc[.] and subfc[.] available in VLE mode; e_addic[.] and
///     e_subfic[.] set CA
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Programming%20Environments%20Manual%20%5BVLEPEM%5D.pdf#page=29
///     Chapter 3 instruction pages, _addicx, p. 3-9, PDF p. 41, e_addic[.]
///     rD,rA,SCI8; _subficx, p. 3-73, PDF p. 105, e_subfic[.] rD,rA,SCI8
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Programming%20Environments%20Manual%20%5BVLEPEM%5D.pdf#page=41
///
///   STMicroelectronics:
///     cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf
///     Rev 2, Nov 2013
///     Section 8.7, p. 226
///     PDF p. 225, Table 158 rows subfc, subfic/e_subfic[.], tw, twi
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/cores/e200z3%20PowerPC%20Core%20Reference%20Manual%20%5BUM0434%5D.pdf#page=225
///     Section 5.13, p. 152, PDF p. 151, Table 112 rows e_addic, e_addic.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/cores/e200z3%20PowerPC%20Core%20Reference%20Manual%20%5BUM0434%5D.pdf#page=151
///
/// Applicability:
///   VLE APU, all e200 cores that implement VLE. The carry (XER[CA]) result
///   is the same for the immediate and register forms.
///
/// Errata:
///   NOT_ASSESSED
///
/// Reference Assessment:
///   DUAL_PARTIAL - Both manuals list e_addic[.] and e_subfic[.] and keep the
///   Book E register forms. Only VLEPEM says the VLE forms take SCI8
///   immediates and that addc and subfc are available in VLE mode. UM0434
///   Table 112 length labels: DRD-PPCVLEPREPARE-CPP-001.
///
/// Verification:
///   llvm/test/CodeGen/PowerPC/vle/vle-prepare.mir, register_forms (ADDIC
///   100 kept; ADDIC 1000, ADDIC_rec -1000 and SUBFIC 4660 rewritten). This
///   commit ran the comment-only check.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Architectural specification traceability; negative feature
///   handling (16-bit immediate forms VLE lacks).
///   Review: Independent review not performed.
// Defines rewrite With Register for the e200 target.
bool PPCVLEPrepare::rewriteWithRegister(MachineInstr &MI, unsigned RegOpc) {
  unsigned ImmOpNo = 2;
  if (!needsWideImm(MI, ImmOpNo, 0, /*Signed=*/true))
    return false;
  Register Imm = loadImm(MI, SignExtend64<16>(MI.getOperand(ImmOpNo).getImm()));
  MachineInstrBuilder MIB =
      BuildMI(*MI.getParent(), MI, MI.getDebugLoc(), TII->get(RegOpc));
  for (unsigned I = 0; I < ImmOpNo; ++I)
    MIB.add(MI.getOperand(I));
  MIB.addReg(Imm);
  MI.eraseFromParent();
  return true;
}

/// addis, mulli, ori, oris, andi. and andis.: the two-operand VLE forms update
/// their register, so tie the source to the result. Runs when the immediate
/// has no SCI8 encoding or is a symbol; the register allocator can then avoid
/// a copy.
///
/// Requirements:
///   MISSING - No UID is allocated to this function. SRS057 (integer
///   arithmetic and logic) is the closest and is not allocated to this file.
///
/// References:
///   NXP/Freescale:
///     instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
///     Rev. 0, 07/2007
///     Chapter 3 instruction pages, _addix, p. 3-7
///     PDF p. 39, e_add2is rA,SI: GPR(rA) + (SI || 16 zeros) into GPR(rA)
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Programming%20Environments%20Manual%20%5BVLEPEM%5D.pdf#page=39
///     Also _andx p. 3-10 (PDF p. 42, e_and2i., e_and2is. rD,UI), _mullix
///     p. 3-53 (PDF p. 85, e_mull2i rA,SI), _orx p. 3-57 (PDF p. 89, e_or2i,
///     e_or2is rD,UI).
///
///   STMicroelectronics:
///     cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf
///     Rev 2, Nov 2013
///     Section 5.13, p. 152
///     PDF p. 151, Table 112 rows e_add2is "Add (2 operand) Immediate
///     Shifted", e_and2i., e_and2is.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/cores/e200z3%20PowerPC%20Core%20Reference%20Manual%20%5BUM0434%5D.pdf#page=151
///     Also p. 153, PDF p. 152, rows e_mull2i, e_or2i, e_or2is.
///
/// Applicability:
///   VLE APU, all e200 cores that implement VLE. e_add2is and e_mull2i take
///   a signed SI; e_or2i, e_or2is, e_and2i. and e_and2is. take an unsigned
///   UI, matching the Signed argument used by rewrite().
///
/// Errata:
///   NOT_ASSESSED
///
/// Reference Assessment:
///   DUAL_PARTIAL - Both manuals name the two-operand forms. Only VLEPEM
///   gives their operands, immediate extension and that the result replaces
///   the source register. VLEPEM p. 3-7 pseudocode reads GPR(RD) for
///   e_add2is: DRD-PPCVLEPREPARE-CPP-002. UM0434 length labels:
///   DRD-PPCVLEPREPARE-CPP-001.
///
/// Verification:
///   llvm/test/CodeGen/PowerPC/vle/vle-prepare.mir, tied_forms. This commit
///   ran the comment-only check.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Architectural specification traceability; register
///   allocation constraints (tied operands).
///   Review: Independent review not performed.
// Defines rewrite Tied for the e200 target.
bool PPCVLEPrepare::rewriteTied(MachineInstr &MI, unsigned TiedOpc,
                                unsigned Shift, bool Signed) {
  const MachineOperand &ImmOp = MI.getOperand(2);
  if (ImmOp.isImm() && !needsWideImm(MI, 2, Shift, Signed))
    return false;
  // The two-address pass needs a virtual register as the tied source.
  MachineBasicBlock &MBB = *MI.getParent();
  const DebugLoc &DL = MI.getDebugLoc();
  MachineOperand Src = MI.getOperand(1);
  if (Src.getReg().isPhysical()) {
    Register Copy = MRI->createVirtualRegister(&PPC::GPRCRegClass);
    BuildMI(MBB, MI, DL, TII->get(TargetOpcode::COPY), Copy).add(Src);
    Src = MachineOperand::CreateReg(Copy, /*isDef=*/false);
  } else {
    MRI->constrainRegClass(Src.getReg(), &PPC::GPRCRegClass);
  }
  MachineInstrBuilder MIB =
      BuildMI(MBB, MI, DL, TII->get(TiedOpc)).add(MI.getOperand(0)).add(Src);
  if (ImmOp.isImm())
    MIB.addImm(Signed ? SignExtend64<16>(ImmOp.getImm())
                      : ImmOp.getImm() & 0xFFFF);
  else
    MIB.add(ImmOp);
  MI.eraseFromParent();
  return true;
}

// ori and addi of a lis: e_li holds a 20-bit signed immediate (VLEPEM ch. 3,
// e_li, LI20), so one instruction builds the constants from -524288 to 524287
// that otherwise take lis and ori.
// [Req: SRS059]

// Defines rewrite Load Imm 20 for the e200 target.
// [Req: SRS059]
bool PPCVLEPrepare::rewriteLoadImm20(MachineInstr &MI) {
  if (!EnableVLELoadImm20)
    return false;
  const MachineOperand &Src = MI.getOperand(1);
  const MachineOperand &ImmOp = MI.getOperand(2);
  if (!Src.isReg() || !Src.getReg().isVirtual() || !ImmOp.isImm())
    return false;
  MachineInstr *Hi = MRI->getUniqueVRegDef(Src.getReg());
  if (!Hi || Hi->getOpcode() != PPC::LIS || !Hi->getOperand(1).isImm())
    return false;
  uint32_t Value = uint32_t(Hi->getOperand(1).getImm()) << 16;
  if (MI.getOpcode() == PPC::ORI)
    Value |= ImmOp.getImm() & 0xFFFF;
  else
    Value += uint32_t(SignExtend64<16>(ImmOp.getImm()));
  int64_t Imm = int32_t(Value);
  if (!isInt<20>(Imm))
    return false;
  // Within 16 bits, li (e_li, or se_li later) does it.
  BuildMI(*MI.getParent(), MI, MI.getDebugLoc(),
          TII->get(isInt<16>(Imm) ? PPC::LI : PPC::E_LI),
          MI.getOperand(0).getReg())
      .addImm(Imm);
  MI.eraseFromParent();
  Register HiReg = Hi->getOperand(0).getReg();
  if (MRI->use_nodbg_empty(HiReg)) {
    MRI->markUsesInDebugValueAsUndef(HiReg);
    Hi->eraseFromParent();
  } else {
    MRI->clearKillFlags(HiReg);
  }
  ++NumLoadImm20;
  return true;
}

// Defines rewrite for the e200 target.
bool PPCVLEPrepare::rewrite(MachineInstr &MI) {
  switch (MI.getOpcode()) {
  default:
    return false;
  case PPC::CMPWI:
    return rewriteCompare(MI, PPC::E_CMP16I, /*Signed=*/true);
  case PPC::CMPLWI:
    return rewriteCompare(MI, PPC::E_CMPL16I, /*Signed=*/false);
  case PPC::ADDIC:
    return rewriteWithRegister(MI, PPC::ADDC);
  case PPC::ADDIC_rec:
    return rewriteWithRegister(MI, PPC::ADDC_rec);
  case PPC::SUBFIC:
    return rewriteWithRegister(MI, PPC::SUBFC);
  case PPC::TWI: {
    // twi TO, RA, SI has no VLE form at all.
    Register Imm = loadImm(MI, SignExtend64<16>(MI.getOperand(2).getImm()));
    BuildMI(*MI.getParent(), MI, MI.getDebugLoc(), TII->get(PPC::TW))
        .add(MI.getOperand(0))
        .add(MI.getOperand(1))
        .addReg(Imm);
    MI.eraseFromParent();
    return true;
  }
  case PPC::ADDIS:
    // addis from the literal zero (lis) becomes e_lis later.
    if (MI.getOperand(1).getReg() == PPC::ZERO)
      return false;
    return rewriteTied(MI, PPC::E_ADD2IS, 16, /*Signed=*/true);
  case PPC::MULLI:
    return rewriteTied(MI, PPC::E_MULL2I, 0, /*Signed=*/true);
  case PPC::ADDI:
    return rewriteLoadImm20(MI);
  case PPC::ORI:
    return rewriteLoadImm20(MI) ||
           rewriteTied(MI, PPC::E_OR2I, 0, /*Signed=*/false);
  case PPC::ORIS:
    return rewriteTied(MI, PPC::E_OR2IS, 16, /*Signed=*/false);
  case PPC::ANDI_rec:
    return rewriteTied(MI, PPC::E_AND2I_rec, 0, /*Signed=*/false);
  case PPC::ANDIS_rec:
    return rewriteTied(MI, PPC::E_AND2IS_rec, 16, /*Signed=*/false);
  }
}

// PPCVLEPrepare::runOnMachineFunction is a code-generation pass entry.
// PPCVLEPrepare rewrites instructions before VLE conversion.
// The opcodes it selects are documented on the instruction definitions. This function adds no opcode.
//
// Requirements:
//   N/A - Internal LLVM implementation detail.
//
// References:
//   None.
//
// Applicability:
//   Internal to VLE code generation.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   N/A
//
// Verification:
//   The function was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Pass classification.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Runs run On Machine Function for the e200 code generator.
bool PPCVLEPrepare::runOnMachineFunction(MachineFunction &MF) {
  const PPCSubtarget &Subtarget = MF.getSubtarget<PPCSubtarget>();
  // Not skippable: PPCVLEConversion relies on it.
  if (!Subtarget.hasVLE())
    return false;
  TII = Subtarget.getInstrInfo();
  MRI = &MF.getRegInfo();

  bool Changed = false;
  for (MachineBasicBlock &MBB : MF)
    for (MachineInstr &MI : make_early_inc_range(MBB))
      if (rewrite(MI)) {
        Changed = true;
        ++NumRewritten;
      }
  return Changed;
}
