//===-- PPCMCTargetDesc.cpp - PowerPC Target Descriptions -----------------===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//
//
// This file provides PowerPC specific target descriptions.
//
//===----------------------------------------------------------------------===//

#include "MCTargetDesc/PPCMCTargetDesc.h"
#include "MCTargetDesc/PPCInstPrinter.h"
#include "MCTargetDesc/PPCMCAsmInfo.h"
#include "PPCELFStreamer.h"
#include "PPCMCAsmInfo.h"
#include "PPCMCOptions.h"
#include "PPCTargetStreamer.h"
#include "PPCXCOFFStreamer.h"
#include "TargetInfo/PowerPCTargetInfo.h"
#include "llvm/ADT/STLExtras.h"
#include "llvm/ADT/SmallPtrSet.h"
#include "llvm/ADT/StringRef.h"
#include "llvm/BinaryFormat/ELF.h"
#include "llvm/MC/MCAsmBackend.h"
#include "llvm/MC/MCAssembler.h"
#include "llvm/MC/MCCodeEmitter.h"
#include "llvm/MC/MCContext.h"
#include "llvm/MC/MCDwarf.h"
#include "llvm/MC/MCELFObjectWriter.h"
#include "llvm/MC/MCELFStreamer.h"
#include "llvm/MC/MCExpr.h"
#include "llvm/MC/MCFixup.h"
#include "llvm/MC/MCInst.h"
#include "llvm/MC/MCInstrAnalysis.h"
#include "llvm/MC/MCInstrInfo.h"
#include "llvm/MC/MCRegisterInfo.h"
#include "llvm/MC/MCSectionXCOFF.h"
#include "llvm/MC/MCStreamer.h"
#include "llvm/MC/MCSubtargetInfo.h"
#include "llvm/MC/MCSymbol.h"
#include "llvm/MC/MCSymbolELF.h"
#include "llvm/MC/MCSymbolXCOFF.h"
#include "llvm/MC/MCXCOFFObjectWriter.h"
#include "llvm/MC/TargetRegistry.h"
#include "llvm/Option/LibraryOptions.h"
#include "llvm/Support/Casting.h"
#include "llvm/Support/Compiler.h"
#include "llvm/Support/Endian.h"
#include "llvm/Support/ErrorHandling.h"
#include "llvm/Support/FormattedStream.h"
#include "llvm/Support/raw_ostream.h"
#include "llvm/TargetParser/PPCTargetParser.h"
#include "llvm/TargetParser/Triple.h"
#include <bitset>
#include <cstdlib>
#include <optional>

using namespace llvm;

#define GET_INSTRINFO_MC_DESC
#define ENABLE_INSTR_PREDICATE_VERIFIER
#include "PPCGenInstrInfo.inc"

#define GET_SUBTARGETINFO_MC_DESC
#include "PPCGenSubtargetInfo.inc"

#define GET_REGINFO_MC_DESC
#include "PPCGenRegisterInfo.inc"

#define OPTIONS_STRUCT_DEFS
#include "PPCMCOptions.inc"

/// stripRegisterPrefix - This method strips the character prefix from a
/// register name so that only the number is left.  Used by for linux asm.
const char *PPC::stripRegisterPrefix(const char *RegName) {
  switch (RegName[0]) {
    case 'a':
      if (RegName[1] == 'c' && RegName[2] == 'c')
        return RegName + 3;
      break;
    case 'f':
      if (RegName[1] == 'p')
        return RegName + 2;
      [[fallthrough]];
    case 'r':
    case 'v':
      if (RegName[1] == 's') {
        if (RegName[2] == 'p')
          return RegName + 3;
        return RegName + 2;
      }
      return RegName + 1;
    case 'c':
      if (RegName[1] == 'r')
        return RegName + 2;
      break;
    case 'w':
      // For wacc and wacc_hi
      if (RegName[1] == 'a' && RegName[2] == 'c' && RegName[3] == 'c') {
        if (RegName[4] == '_')
          return RegName + 7;
        else
          return RegName + 4;
      }
      break;
    case 'd':
      // For dmr, dmrp, dmrrow, dmrrowp
      if (RegName[1] == 'm' && RegName[2] == 'r') {
        if (RegName[3] == 'r' && RegName[4] == 'o' && RegName[5] == 'w' &&
            RegName[6] == 'p')
          return RegName + 7;
        else if (RegName[3] == 'r' && RegName[4] == 'o' && RegName[5] == 'w')
          return RegName + 6;
        else if (RegName[3] == 'p')
          return RegName + 4;
        else
          return RegName + 3;
      }
      break;
  }

  return RegName;
}

/// getRegNumForOperand - some operands use different numbering schemes
/// for the same registers. For example, a VSX instruction may have any of
/// vs0-vs63 allocated whereas an Altivec instruction could only have
/// vs32-vs63 allocated (numbered as v0-v31). This function returns the actual
/// register number needed for the opcode/operand number combination.
/// The operand number argument will be useful when we need to extend this
/// to instructions that use both Altivec and VSX numbering (for different
/// operands).
// SCI8: UI8 is shifted left by 8 * SCL bits and every other bit of the 32-bit
// value is F (VLEPEM Table 3-2). As GNU as does, take the smallest SCL that
// works.
// Defines encode VLESCI 8 for the e200 target.
std::optional<unsigned> PPC::encodeVLESCI8(uint32_t Value) {
  for (unsigned SCL = 0; SCL < 4; ++SCL) {
    unsigned Shift = 8 * SCL;
    uint32_t ByteMask = UINT32_C(0xFF) << Shift;
    uint32_t Rest = Value & ~ByteMask;
    unsigned UI8 = (Value >> Shift) & 0xFF;
    if (Rest == 0)
      return SCL << 8 | UI8;
    if (Rest == ~ByteMask)
      return 1 << 10 | SCL << 8 | UI8;
  }
  return std::nullopt;
}

// Records the e200 behavior covered by PPCMCTargetDesc.
// [Req: SRS021]

// Records the e200 behavior covered by PPCMCTargetDesc.
// [Req: SRS021]
bool PPC::isVLESharedInstr(uint32_t Insn) {
  struct SharedInstr {
    uint32_t Opcode;
    uint32_t Mask;
  };
  static constexpr SharedInstr SharedInstrs[] = {
#define PPC_VLE_SHARED(Form, Opcode, Mask, Mnemonic) {Opcode, Mask},
#include "PPCVLESharedInstrs.def"
  };
  return llvm::any_of(SharedInstrs, [Insn](const SharedInstr &I) {
    return (Insn & I.Mask) == I.Opcode;
  });
}

// Records the e200 behavior covered by PPCMCTargetDesc.
// [Req: SRS035]

// Records the e200 behavior covered by PPCMCTargetDesc.
// [Req: SRS035]
bool PPC::isAvailableInVLE(const MCInst &Inst, const MCInstrInfo &MCII,
                           MCCodeEmitter &Emitter,
                           const MCSubtargetInfo &STI) {
  const MCInstrDesc &Desc = MCII.get(Inst.getOpcode());
  if (Desc.TSFlags & PPCII::VLE)
    return true;
  // Pseudo-instructions and zero-size instructions emit no code of their
  // own: the asm parser expands pseudos and checks the result, and the ones
  // codegen emits print as comments.
  if (Desc.isPseudo() || Desc.getSize() == 0)
    return true;
  if (Desc.getSize() != 4)
    return false;

  SmallVector<char, 4> Code;
  SmallVector<MCFixup, 4> Fixups;
  Emitter.encodeInstruction(Inst, Code, Fixups, STI);
  uint32_t Insn = support::endian::read32(
      Code.data(), STI.getTargetTriple().isLittleEndian()
                       ? llvm::endianness::little
                       : llvm::endianness::big);
  return isVLESharedInstr(Insn);
}

// Decodes vlesci 8 for the e200 target.
uint32_t PPC::decodeVLESCI8(unsigned Field) {
  bool F = (Field >> 10) & 1;
  unsigned Shift = 8 * ((Field >> 8) & 3);
  uint32_t ByteMask = UINT32_C(0xFF) << Shift;
  uint32_t Value = (Field & 0xFF) << Shift;
  return F ? Value | ~ByteMask : Value;
}

MCRegister PPC::getRegNumForOperand(const MCInstrDesc &Desc, MCRegister Reg,
                                    unsigned OpNo) {
  int16_t regClass = Desc.operands()[OpNo].RegClass;
  switch (regClass) {
    // We store F0-F31, VF0-VF31 in MCOperand and it should be F0-F31,
    // VSX32-VSX63 during encoding/disassembling
    case PPC::VSSRCRegClassID:
    case PPC::VSFRCRegClassID:
      if (PPC::isVFRegister(Reg))
	return PPC::VSX32 + (Reg - PPC::VF0);
      break;
    // We store VSL0-VSL31, V0-V31 in MCOperand and it should be VSL0-VSL31,
    // VSX32-VSX63 during encoding/disassembling
    case PPC::VSRCRegClassID:
      if (PPC::isVRRegister(Reg))
	return PPC::VSX32 + (Reg - PPC::V0);
      break;
    // Other RegClass doesn't need mapping
    default:
      break;
  }
  return Reg;
}

PPCTargetStreamer::PPCTargetStreamer(MCStreamer &S) : MCTargetStreamer(S) {}

// Pin the vtable to this file.
PPCTargetStreamer::~PPCTargetStreamer() = default;

static MCInstrInfo *createPPCMCInstrInfo() {
  MCInstrInfo *X = new MCInstrInfo();
  InitPPCMCInstrInfo(X);
  return X;
}

// Implements: SRS018
// Implements: IRS037
unsigned PPC::getDwarfFlavour(const Triple &TT) {
  if (TT.isPPC64())
    return 0;
  // The embedded ABI numbers debug registers as its Table 3-34 says.
  if (TT.getEnvironment() == Triple::EABI ||
      TT.getEnvironment() == Triple::EABIHF)
    return 2;
  return 1;
}

static MCRegisterInfo *createPPCMCRegisterInfo(const Triple &TT) {
  bool isPPC64 = TT.isPPC64();
  unsigned EHFlavour = isPPC64 ? 0 : 1;
  unsigned RA = isPPC64 ? PPC::LR8 : PPC::LR;

  MCRegisterInfo *X = new MCRegisterInfo();
  InitPPCMCRegisterInfo(X, RA, PPC::getDwarfFlavour(TT), EHFlavour);
  return X;
}

// The name mpc5748g is rejected because it does not name one core.
// Section 58.1 says this device uses two e200z4204n3 cores and one
// e200z210n3 core. That page does not print the orderable mpc5748g,
// and this comment leaves the comparisons unchanged.
//
// Requirements:
//   SRS207, IRS054.
//
// References:
//   NXP:
//     chips/MPC5748G Reference Manual [MPC5748GRM].pdf
//     Document: MPC5748GRM
//     Revision: Rev. 7.1
//     Date: 01/2019
//     Section: 58.1 Overview of the e200z210n3 and e200z4204n3 cores
//     Page: 2867
//     PDF Page: 2867
//     This device uses two e200z4204n3 cores and one e200z210n3
//     core. The cover lists MPC5747C, MPC5748C, MPC5746G, MPC5747G,
//     and MPC5748G.
//
// Applicability:
//   Chip: MPC5748G
//   Silicon: unavailable
//   Core: two e200z4204n3 and one e200z210n3
//   Restrictions: The body page says this device and does not repeat
//   the orderable. The same function also rejects sister-part and
//   family spellings. Those comparisons are unchanged.
//
// Errata:
//   UNAVAILABLE. No MPC5748G mask-set errata file was opened for
//   this comment.
//
// Reference Assessment:
//   SINGLE_PARTIAL
//
// Verification:
//   clang/test/Driver/ppc-mpc5748g.c checks that -mcpu=mpc5748g is
//   rejected. This commit did not run that test.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Device-to-core configuration traceability.
//   Review: AI-assisted reference check only. Independent human
//   review is outstanding.
// The generic e200z4 model stays the e200z4 reference-manual core
// and is not in this list.
// [Req: SRS207]
// [Req: SRS209]
// [Req: IRS054]

// Reports whether is Rejected E 200 Name holds for the e200 target.
// [Req: SRS207]
// [Req: SRS209]
// [Req: IRS054]
static bool isRejectedE200Name(StringRef CPU) {
  return CPU == "e200z2" || CPU == "e200z420" || CPU == "e200z210" ||
         CPU == "e200Z4" || CPU == "e200Z2" || CPU == "mpc5748g" ||
         CPU == "MPC5748G" || CPU == "mpc5746g" || CPU == "MPC5746G" ||
         CPU == "mpc5747g" || CPU == "MPC5747G" || CPU == "mpc5747c" ||
         CPU == "MPC5747C" || CPU == "mpc5748c" || CPU == "MPC5748C" ||
         CPU == "hsm" || CPU == "HSM" ||
         CPU == "lockstep" || CPU == "lock-step";
}

static MCSubtargetInfo *createPPCMCSubtargetInfo(const Triple &TT,
                                                 StringRef CPU, StringRef FS) {
  // Records the e200 behavior covered by PPCMCTargetDesc.
  // [Req: SRS217]
  // [Req: IRS058]
  // [Req: IRS059]

  // Encoding is Y. Original publisher: Freescale Semiconductor.
  // [Req: SRS217]
  // [Req: IRS058]
  // [Req: IRS059]
  if (const PPC::E200AmbiguousCPU *Ambiguous = PPC::ambiguousE200CPU(CPU)) {
    errs() << "error: CPU '" << CPU << "' is ambiguous\n"
           << "note: " << Ambiguous->What << "\n"
           << "note: " << Ambiguous->Variants << "\n";
    exit(1);
  }
  if (isRejectedE200Name(CPU)) {
    // exit rather than abort: the tools must fail before they open an output
    // file, and a test treats a signal as a crash.
    errs() << "error: '" << CPU
           << "' is not a processor: use e200z4204n3 or e200z210n3 "
              "for the MPC5748G\n";
    exit(1);
  }
  // The name mpc5566 selects the compiler model e200z6vle. Table 1-1
  // prints the MPC5566 core as e200z6 and variable-length encoding as
  // present. The manual does not print the spelling e200z6vle, and
  // this comment leaves the call unchanged.
  //
  // Requirements:
  //   MISSING - Derived device-specific requirement requires formal
  //   allocation.
  //
  // References:
  //   NXP:
  //     chips/MPC5566 Microcontroller Reference Manual [MPC5566RM].pdf
  //     Document: MPC5566RM
  //     Revision: Rev. 2, inside the Rev. 2.1, 05/2012 set
  //     Date: 05/2012
  //     Section: 1.4 MPC5500 Family Comparison, Table 1-1
  //     Page: 1-11
  //     PDF Page: 68
  //     The MPC5566 PowerPC core is e200z6 and Variable Length
  //     Encoding is Y. Original publisher: Freescale Semiconductor.
  //     chips/MPC5566 Rev 0 Chip Errata [MPC5566_REV0].pdf
  //     Document: MPC5566_REV0
  //     Revision: Rev. 30 APR 2013
  //     Date: 30 April 2013
  //     Section: e1581 and e2044
  //     Page: 22 and 21
  //     PDF Page: 22 and 21
  //     e1581 says variable-length encoding was added to the e200z6
  //     core. e2044 says the core was renamed from e500z6 to e200z6.
  //     The report applies to mask REV0.
  //
  // Applicability:
  //   Chip: MPC5566
  //   Silicon: mask REV0 for the errata. The cited manual page does
  //   not name a mask.
  //   Core: e200z6 with variable-length encoding. Compiler spelling
  //   e200z6vle.
  //   Restrictions: Table 1-1 does not print e200z6vle.
  //
  // Errata:
  //   APPLICABLE. Mask REV0 items e1581 and e2044 are information
  //   notes about this core name and variable-length encoding.
  //
  // Reference Assessment:
  //   SINGLE_VERIFIED
  //
  // Verification:
  //   clang/test/Driver/ppc-mpc5566-cpu.c checks -mcpu=mpc5566. This
  //   commit did not run that test.
  //
  // Functional Safety:
  //   Objective: ASIL-D / SIL 4 tool qualification support.
  //   Evidence: Device-to-core configuration traceability.
  //   Review: AI-assisted reference check only. Independent human
  //   review is outstanding.

  // The name mpc5674f selects the compiler model e200z760. Chapter 1
  // calls the MPC5674F core an e200z7, and Table 1-1 prints that
  // column as z7 with variable-length encoding. Chapter 12 titles the
  // same core e200z7 and cites the e200z760n3 reference manual, and
  // this comment leaves the call unchanged.
  //
  // Requirements:
  //   MISSING - Derived device-specific requirement requires formal
  //   allocation.
  //
  // References:
  //   NXP:
  //     chips/MPC5674F Microcontroller Reference Manual Rev 7
  //     [MPC5674FRM].pdf
  //     Document: MPC5674FRM
  //     Revision: Rev. 7
  //     Date: Feb 2015
  //     Section: 1.1.1, Table 1-1
  //     Page: 1-1
  //     PDF Page: 48
  //     The e200z7 core of the MPC5674F. The MPC5674F column is core
  //     z7 and VLE Yes. Original publisher: Freescale Semiconductor.
  //     Section: Chapter 12, Core (e200z7) Overview
  //     Page: 12-16
  //     PDF Page: 413
  //     One cache entry is described by reference to the e200z760n3
  //     reference manual. Page 12-18, PDF page 415, cites that same
  //     manual for the guarded attribute.
  //
  // Applicability:
  //   Chip: MPC5674F
  //   Silicon: unavailable
  //   Core: e200z7 in the device manual. Compiler spelling e200z760.
  //   Restrictions: The device manual does not print e200z760 as the
  //   core name. The call is unchanged.
  //
  // Errata:
  //   UNAVAILABLE. No MPC5674F mask-set errata file is in
  //   e200_references/chips/.
  //
  // Reference Assessment:
  //   SINGLE_PARTIAL
  //
  // Verification:
  //   clang/test/Driver/ppc-mpc5566-cpu.c checks -mcpu=mpc5674f. This
  //   commit did not run that test.
  //
  // Functional Safety:
  //   Objective: ASIL-D / SIL 4 tool qualification support.
  //   Evidence: Device-to-core configuration traceability.
  //   Review: AI-assisted reference check only. Independent human
  //   review is outstanding.

  // The cover spelling is the one e200z760 model.
  // A family prefix such as e200z7 does not select one core.
  // [Req: SRS213]
  // [Req: IRS057]

  // Adds the e200 behavior in createPPCMCSubtargetInfo.
  // [Req: SRS213]
  // [Req: IRS057]
  CPU = PPC::exactE200z760Spelling(PPC::normalizeCPUName(CPU));

  // Set some default feature to MC layer.
  std::string FullFS = std::string(FS);

  if (TT.isOSAIX()) {
    if (!FullFS.empty())
      FullFS = "+aix," + FullFS;
    else
      FullFS = "+aix";
  }

  return createPPCMCSubtargetInfoImpl(TT, CPU, /*TuneCPU*/ CPU, FullFS);
}

static MCAsmInfo *createPPCMCAsmInfo(const MCRegisterInfo &MRI,
                                     const Triple &TheTriple,
                                     const MCTargetOptions &Options) {
  bool isPPC64 = TheTriple.isPPC64();

  MCAsmInfo *MAI;
  if (TheTriple.isOSBinFormatXCOFF())
    MAI = new PPCXCOFFMCAsmInfo(isPPC64, TheTriple, Options);
  else
    MAI = new PPCELFMCAsmInfo(isPPC64, TheTriple, Options);

  // Initial state of the frame pointer is R1.
  unsigned Reg = isPPC64 ? PPC::X1 : PPC::R1;
  MCCFIInstruction Inst =
      MCCFIInstruction::cfiDefCfa(nullptr, MRI.getDwarfRegNum(Reg, true), 0);
  MAI->addInitialFrameState(Inst);

  return MAI;
}

namespace {

class PPCTargetAsmStreamer : public PPCTargetStreamer {
  formatted_raw_ostream &OS;

public:
  PPCTargetAsmStreamer(MCStreamer &S, formatted_raw_ostream &OS)
      : PPCTargetStreamer(S), OS(OS) {}

  void emitTCEntry(const MCSymbol &S, PPCMCExpr::Specifier Kind) override {
    if (getContext().isXCOFF()) {
      MCSymbolXCOFF *TCSym =
          static_cast<const MCSectionXCOFF *>(Streamer.getCurrentSectionOnly())
              ->getQualNameSymbol();
      // On AIX, we have TLS variable offsets (symbol@({gd|ie|le|ld}) depending
      // on the TLS access method (or model). For the general-dynamic access
      // method, we also have region handle (symbol@m) for each variable. For
      // local-dynamic, there is a module handle (_$TLSML[TC]@ml) for all
      // variables. Finally for local-exec and initial-exec, we have a thread
      // pointer, in r13 for 64-bit mode and returned by .__get_tpointer for
      // 32-bit mode.
      if (Kind == PPC::S_AIX_TLSGD || Kind == PPC::S_AIX_TLSGDM ||
          Kind == PPC::S_AIX_TLSIE || Kind == PPC::S_AIX_TLSLE ||
          Kind == PPC::S_AIX_TLSLD || Kind == PPC::S_AIX_TLSML)
        OS << "\t.tc " << TCSym->getName() << "," << S.getName() << "@"
           << getContext().getAsmInfo().getSpecifierName(Kind) << '\n';
      else
        OS << "\t.tc " << TCSym->getName() << "," << S.getName() << '\n';

      if (TCSym->hasRename())
        Streamer.emitXCOFFRenameDirective(TCSym, TCSym->getSymbolTableName());
      return;
    }

    OS << "\t.tc " << S.getName() << "[TC]," << S.getName() << '\n';
  }

  void emitMachine(StringRef CPU) override {
    const Triple &TT = Streamer.getContext().getTargetTriple();
    if (TT.isOSBinFormatXCOFF())
      OS << "\t.machine\t" << '\"' << CPU << '\"' << '\n';
    else
      OS << "\t.machine " << CPU << '\n';
  }

  void emitAbiVersion(int AbiVersion) override {
    OS << "\t.abiversion " << AbiVersion << '\n';
  }

  void emitLocalEntry(MCSymbolELF *S, const MCExpr *LocalOffset) override {
    const MCAsmInfo &MAI = Streamer.getContext().getAsmInfo();

    OS << "\t.localentry\t";
    S->print(OS, MAI);
    OS << ", ";
    MAI.printExpr(OS, *LocalOffset);
    OS << '\n';
  }
};

class PPCTargetELFStreamer : public PPCTargetStreamer {
public:
  // Implements: SRS044
  // Implements: IRS020
  PPCTargetELFStreamer(MCStreamer &S, const Triple &TT)
      : PPCTargetStreamer(S) {
    // An object for a 32-bit embedded ABI target carries EF_PPC_EMB.
    if (!TT.isPPC64() && (TT.getEnvironment() == Triple::EABI ||
                          TT.getEnvironment() == Triple::EABIHF)) {
      ELFObjectWriter &W = getStreamer().getWriter();
      W.setELFHeaderEFlags(W.getELFHeaderEFlags() | ELF::EF_PPC_EMB);
    }
  }

  MCELFStreamer &getStreamer() {
    return static_cast<MCELFStreamer &>(Streamer);
  }

  void emitTCEntry(const MCSymbol &S, PPCMCExpr::Specifier Kind) override {
    // Creates a R_PPC64_TOC relocation
    Streamer.emitValueToAlignment(Align(8));
    Streamer.emitSymbolValue(&S, 8);
  }

  void emitMachine(StringRef CPU) override {
    // FIXME: Is there anything to do in here or does this directive only
    // limit the parser?
  }

  void emitAbiVersion(int AbiVersion) override {
    ELFObjectWriter &W = getStreamer().getWriter();
    unsigned Flags = W.getELFHeaderEFlags();
    Flags &= ~ELF::EF_PPC64_ABI;
    Flags |= (AbiVersion & ELF::EF_PPC64_ABI);
    W.setELFHeaderEFlags(Flags);
  }

  void emitLocalEntry(MCSymbolELF *S, const MCExpr *LocalOffset) override {

    // encodePPC64LocalEntryOffset will report an error if it cannot
    // encode LocalOffset.
    unsigned Encoded = encodePPC64LocalEntryOffset(LocalOffset);

    unsigned Other = S->getOther();
    Other &= ~ELF::STO_PPC64_LOCAL_MASK;
    Other |= Encoded;
    S->setOther(Other);

    // For GAS compatibility, unless we already saw a .abiversion directive,
    // set e_flags to indicate ELFv2 ABI.
    ELFObjectWriter &W = getStreamer().getWriter();
    unsigned Flags = W.getELFHeaderEFlags();
    if ((Flags & ELF::EF_PPC64_ABI) == 0)
      W.setELFHeaderEFlags(Flags | 2);
  }

  void emitAssignment(MCSymbol *S, const MCExpr *Value) override {
    auto *Symbol = static_cast<MCSymbolELF *>(S);

    // When encoding an assignment to set symbol A to symbol B, also copy
    // the st_other bits encoding the local entry point offset.
    if (copyLocalEntry(Symbol, Value))
      UpdateOther.insert(Symbol);
    else
      UpdateOther.erase(Symbol);
  }

  void finish() override {
    for (auto *Sym : UpdateOther)
      if (Sym->isVariable())
        copyLocalEntry(Sym, Sym->getVariableValue());

    // Clear the set of symbols that needs to be updated so the streamer can
    // be reused without issues.
    UpdateOther.clear();

    // The object writer does not record an MPC5748G processor name.
    // The MPC5748GRM cover names the MPC5748G family. The opened
    // reference manual and data sheet do not specify an object-file
    // processor name. The writer call stays as written.
    //
    // Requirements:
    //   MISSING - Derived device-specific requirement requires formal
    //   allocation.
    //
    // References:
    //   NXP:
    //     chips/MPC5748G Reference Manual [MPC5748GRM].pdf
    //     Document: MPC5748G Reference Manual
    //     Revision: Rev. 7.1
    //     Date: 01/2019
    //     Section: cover
    //     Page: cover, unnumbered
    //     PDF Page: 1
    //     The cover supports MPC5747C, MPC5748C, MPC5746G,
    //     MPC5747G, and MPC5748G. A text search of this manual
    //     and of the MPC5748G data sheet, Rev. 6, 11/2018, found
    //     no object-file processor-name requirement.
    //
    // Applicability:
    //   Chip: MPC5748G
    //   Silicon: unavailable
    //   Core: unavailable on the cover
    //   Restrictions: The writer call stays as written.
    //
    // Errata:
    //   UNAVAILABLE. No mask-set errata file was opened.
    //
    // Reference Assessment:
    //   SINGLE_PARTIAL
    //
    // Verification:
    //   The writer call was not changed. This commit did not run a test.
    //
    // Functional Safety:
    //   Objective: ASIL-D / SIL 4 tool qualification support.
    //   Evidence: Device-to-core configuration traceability.
    //   Review: AI-assisted reference check only. Independent human
    //   review is outstanding.
    // Records the e200 behavior covered by PPCMCTargetDesc.
    // [Req: SRS223]

    // Adds the e200 behavior in finish.
    // [Req: SRS223]
    static_cast<PPCELFStreamer &>(Streamer).emitAPUInfo();
  }

private:
  SmallPtrSet<MCSymbolELF *, 32> UpdateOther;

  bool copyLocalEntry(MCSymbolELF *D, const MCExpr *S) {
    auto *Ref = dyn_cast<const MCSymbolRefExpr>(S);
    if (!Ref)
      return false;
    auto &RhsSym = static_cast<const MCSymbolELF &>(Ref->getSymbol());
    unsigned Other = D->getOther();
    Other &= ~ELF::STO_PPC64_LOCAL_MASK;
    Other |= RhsSym.getOther() & ELF::STO_PPC64_LOCAL_MASK;
    D->setOther(Other);
    return true;
  }

  unsigned encodePPC64LocalEntryOffset(const MCExpr *LocalOffset) {
    MCAssembler &MCA = getStreamer().getAssembler();
    int64_t Offset;
    if (!LocalOffset->evaluateAsAbsolute(Offset, MCA))
      MCA.getContext().reportError(LocalOffset->getLoc(),
                                   ".localentry expression must be absolute");

    switch (Offset) {
    default:
      MCA.getContext().reportError(
          LocalOffset->getLoc(), ".localentry expression must be a power of 2");
      return 0;
    case 0:
      return 0;
    case 1:
      return 1 << ELF::STO_PPC64_LOCAL_BIT;
    case 4:
    case 8:
    case 16:
    case 32:
    case 64:
      return Log2_32(Offset) << ELF::STO_PPC64_LOCAL_BIT;
    }
  }
};

class PPCTargetMachOStreamer : public PPCTargetStreamer {
public:
  PPCTargetMachOStreamer(MCStreamer &S) : PPCTargetStreamer(S) {}

  void emitTCEntry(const MCSymbol &S, PPCMCExpr::Specifier Kind) override {
    llvm_unreachable("Unknown pseudo-op: .tc");
  }

  void emitMachine(StringRef CPU) override {
    // FIXME: We should update the CPUType, CPUSubType in the Object file if
    // the new values are different from the defaults.
  }

  void emitAbiVersion(int AbiVersion) override {
    llvm_unreachable("Unknown pseudo-op: .abiversion");
  }

  void emitLocalEntry(MCSymbolELF *S, const MCExpr *LocalOffset) override {
    llvm_unreachable("Unknown pseudo-op: .localentry");
  }
};

class PPCTargetXCOFFStreamer : public PPCTargetStreamer {
public:
  PPCTargetXCOFFStreamer(MCStreamer &S) : PPCTargetStreamer(S) {}

  void emitTCEntry(const MCSymbol &S, PPCMCExpr::Specifier Kind) override {
    const MCAsmInfo &MAI = Streamer.getContext().getAsmInfo();
    const unsigned PointerSize = MAI.getCodePointerSize();
    Streamer.emitValueToAlignment(Align(PointerSize));
    Streamer.emitValue(MCSymbolRefExpr::create(&S, Kind, Streamer.getContext()),
                       PointerSize);
  }

  void emitMachine(StringRef CPU) override {
    static_cast<XCOFFObjectWriter &>(Streamer.getAssemblerPtr()->getWriter())
        .setCPU(CPU);
  }

  void emitAbiVersion(int AbiVersion) override {
    llvm_unreachable("ABI-version pseudo-ops are invalid for XCOFF.");
  }

  void emitLocalEntry(MCSymbolELF *S, const MCExpr *LocalOffset) override {
    llvm_unreachable("Local-entry pseudo-ops are invalid for XCOFF.");
  }
};

} // end anonymous namespace

static MCTargetStreamer *createAsmTargetStreamer(MCStreamer &S,
                                                 formatted_raw_ostream &OS,
                                                 MCInstPrinter *InstPrint) {
  return new PPCTargetAsmStreamer(S, OS);
}

static MCTargetStreamer *createNullTargetStreamer(MCStreamer &S) {
  return new PPCTargetStreamer(S);
}

static MCTargetStreamer *
createObjectTargetStreamer(MCStreamer &S, const MCSubtargetInfo &STI) {
  const Triple &TT = STI.getTargetTriple();
  if (TT.isOSBinFormatELF())
    return new PPCTargetELFStreamer(S, TT);
  if (TT.isOSBinFormatXCOFF())
    return new PPCTargetXCOFFStreamer(S);
  return new PPCTargetMachOStreamer(S);
}

static MCInstPrinter *createPPCMCInstPrinter(const Triple &T,
                                             unsigned SyntaxVariant,
                                             const MCAsmInfo &MAI,
                                             const MCInstrInfo &MII,
                                             const MCRegisterInfo &MRI) {
  return new PPCInstPrinter(MAI, MII, MRI, T);
}

namespace {

class PPCMCInstrAnalysis : public MCInstrAnalysis {
  // 32-bit code builds an absolute address in two instructions: a high half
  // (lis, addis, oris, e_lis, e_add2is, e_or2is) and a low half that is added
  // or ORed in, or used as a displacement:
  //   e_lis r3, sym@ha  /  e_add16i r3, r3, sym@l
  //   lis r3, sym@ha    /  lwz r4, sym@l(r3)
  // GPRState holds the values built that way, so that the low half can be
  // evaluated to the address. Small constants (li, e_li) are not tracked.
  uint32_t GPRState[32] = {};
  std::bitset<32> GPRValid;

  // Reports whether is GPR holds for the e200 target.
  static bool isGPR(MCRegister Reg) {
    return Reg.id() >= PPC::R0 && Reg.id() <= PPC::R31;
  }

  // Defines set GPR State for the e200 target.
  void setGPRState(MCRegister Reg, std::optional<uint32_t> Value) {
    if (!isGPR(Reg))
      return;
    unsigned Index = Reg.id() - PPC::R0;
    GPRValid[Index] = Value.has_value();
    if (Value)
      GPRState[Index] = *Value;
  }

  // Returns the gpr state for the e200 code generator.
  std::optional<uint32_t> getGPRState(MCRegister Reg) const {
    if (!isGPR(Reg) || !GPRValid[Reg.id() - PPC::R0])
      return std::nullopt;
    return GPRState[Reg.id() - PPC::R0];
  }

  // Reports whether is PPC 32 holds for the e200 target.
  static bool isPPC32(const MCSubtargetInfo *STI) {
    return STI && STI->getTargetTriple().isPPC32();
  }

  struct AddressStep {
    MCRegister Def;
    uint32_t Value;
    // The instruction adds or ORs a low half (or a small offset) into a
    // tracked value, so its result is worth printing.
    bool IsLowHalf;
  };

  // The value that an address-building instruction writes, if it is a high
  // half or its source register is tracked. The operand orders are those of
  // the MCInst, with tied sources (e_add2is, e_or2i, se_addi) present.
  // Defines evaluate Address Step for the e200 target.
  std::optional<AddressStep> evaluateAddressStep(const MCInst &Inst) const {
    auto Op = [&](unsigned I) -> const MCOperand & {
      return Inst.getOperand(I);
    };
    auto Combine = [&](unsigned Src, bool IsLowHalf,
                       auto Fn) -> std::optional<AddressStep> {
      if (!Op(0).isReg() || !Op(Src).isReg() || !Op(Src + 1).isImm())
        return std::nullopt;
      std::optional<uint32_t> V = getGPRState(Op(Src).getReg());
      if (!V)
        return std::nullopt;
      return AddressStep{Op(0).getReg(),
                         Fn(*V, static_cast<uint32_t>(Op(Src + 1).getImm())),
                         IsLowHalf};
    };
    auto Add = [](uint32_t A, uint32_t B) { return A + B; };
    auto Or = [](uint32_t A, uint32_t B) { return A | B; };
    auto AddHi = [](uint32_t A, uint32_t B) { return A + (B << 16); };
    auto OrHi = [](uint32_t A, uint32_t B) { return A | (B << 16); };

    switch (Inst.getOpcode()) {
    default:
      return std::nullopt;
    // lis rD, SI; e_lis rD, UI (VLEPEM ch. 3).
    case PPC::LIS:
    case PPC::E_LIS:
      if (!Op(0).isReg() || !Op(1).isImm())
        return std::nullopt;
      return AddressStep{Op(0).getReg(),
                         static_cast<uint32_t>(Op(1).getImm()) << 16, false};
    // addis rD, rA, SI with rA = 0 is lis.
    case PPC::ADDIS:
      if (Op(1).isReg() && Op(1).getReg() == PPC::ZERO && Op(2).isImm())
        return AddressStep{Op(0).getReg(),
                           static_cast<uint32_t>(Op(2).getImm()) << 16, false};
      return Combine(1, false, AddHi);
    case PPC::ORIS:
      return Combine(1, false, OrHi);
    // e_add2is rA, SI and e_or2is rD, UI update their register.
    case PPC::E_ADD2IS:
      return Combine(1, false, AddHi);
    case PPC::E_OR2IS:
      return Combine(1, false, OrHi);
    // addi rD, rA, SI; e_add16i rD, rA, SI; e_addi rD, rA, SCI8.
    case PPC::ADDI:
    case PPC::E_ADD16I:
    case PPC::E_ADDI:
      return Combine(1, true, Add);
    // ori rA, rS, UI; e_ori rA, rS, SCI8; e_or2i rD, UI.
    case PPC::ORI:
    case PPC::E_ORI:
    case PPC::E_OR2I:
      return Combine(1, true, Or);
    // se_addi rX, OIMM and se_subi rX, OIMM.
    case PPC::SE_ADDI:
      return Combine(1, true, Add);
    case PPC::SE_SUBI:
      return Combine(1, true, [](uint32_t A, uint32_t B) { return A - B; });
    // Register copies: se_mr, se_mtar, se_mfar, and mr (or rA, rS, rS).
    case PPC::SE_MR:
    case PPC::SE_MTAR:
    case PPC::SE_MFAR:
      if (std::optional<uint32_t> V = getGPRState(Op(1).getReg()))
        return AddressStep{Op(0).getReg(), *V, false};
      return std::nullopt;
    case PPC::OR:
      if (Op(1).getReg() != Op(2).getReg())
        return std::nullopt;
      if (std::optional<uint32_t> V = getGPRState(Op(1).getReg()))
        return AddressStep{Op(0).getReg(), *V, false};
      return std::nullopt;
    }
  }

public:
  explicit PPCMCInstrAnalysis(const MCInstrInfo *Info)
      : MCInstrAnalysis(Info) {}

  // Defines reset State for the e200 target.
  void resetState() override { GPRValid.reset(); }

  // Defines update State for the e200 target.
  void updateState(const MCInst &Inst, const MCSubtargetInfo *STI,
                   uint64_t Addr) override {
    if (!isPPC32(STI))
      return;
    // The next instruction may be a branch target reached with other values,
    // and a callee may change any volatile register.
    if (isTerminator(Inst) || isCall(Inst)) {
      resetState();
      return;
    }
    if (std::optional<AddressStep> Step = evaluateAddressStep(Inst)) {
      setGPRState(Step->Def, Step->Value);
      return;
    }

    const MCInstrDesc &Desc = Info->get(Inst.getOpcode());
    for (unsigned I = 0, E = Desc.getNumDefs(); I != E; ++I)
      if (Inst.getOperand(I).isReg())
        setGPRState(Inst.getOperand(I).getReg(), std::nullopt);
    for (MCPhysReg Reg : Desc.implicit_defs())
      setGPRState(Reg, std::nullopt);

    switch (Inst.getOpcode()) {
    // lmw and e_lmw load rD through r31.
    case PPC::LMW:
    case PPC::E_LMW:
      if (isGPR(Inst.getOperand(0).getReg()))
        for (unsigned Reg = Inst.getOperand(0).getReg().id(); Reg <= PPC::R31;
             ++Reg)
          setGPRState(Reg, std::nullopt);
      break;
    // e_lmvgprw loads r0 and r3-r12 (e200z4 RM 3.15, Table 3-4).
    case PPC::E_LMVGPRW:
      setGPRState(PPC::R0, std::nullopt);
      for (unsigned Reg = PPC::R3; Reg <= PPC::R12; ++Reg)
        setGPRState(Reg, std::nullopt);
      break;
    }
  }

  // Returns the address that a low-half instruction completes, or the
  // effective address of a D, D8 or SD4 form access whose base register holds
  // a tracked value. llvm-objdump prints it with the symbol it falls in.
  std::optional<uint64_t>
  evaluateMemoryOperandAddress(const MCInst &Inst, const MCSubtargetInfo *STI,
                               uint64_t Addr, uint64_t Size) const override {
    if (!isPPC32(STI))
      return std::nullopt;
    if (std::optional<AddressStep> Step = evaluateAddressStep(Inst))
      return Step->IsLowHalf ? std::optional<uint64_t>(Step->Value)
                             : std::nullopt;

    // memri, vlememd8 and vlememsd4 are (displacement, base register) pairs.
    // The disassembler keeps the D form's 16-bit field as decoded, unsigned
    // (dispRI has no decoder method), and the printer sign-extends it; D8 is
    // already signed and SD4 is small and positive. All three fit in 16 bits.
    const MCInstrDesc &Desc = Info->get(Inst.getOpcode());
    ArrayRef<MCOperandInfo> Ops = Desc.operands();
    for (unsigned I = 0, E = std::min<unsigned>(Ops.size(),
                                                Inst.getNumOperands());
         I + 1 < E; ++I) {
      if (Ops[I].OperandType != MCOI::OPERAND_MEMORY)
        continue;
      const MCOperand &Disp = Inst.getOperand(I);
      const MCOperand &Base = Inst.getOperand(I + 1);
      if (!Disp.isImm() || !Base.isReg())
        return std::nullopt;
      if (std::optional<uint32_t> V = getGPRState(Base.getReg()))
        return static_cast<uint32_t>(*V + SignExtend64<16>(Disp.getImm()));
      return std::nullopt;
    }
    return std::nullopt;
  }

  bool evaluateBranch(const MCInst &Inst, uint64_t Addr, uint64_t Size,
                      uint64_t &Target) const override {
    unsigned NumOps = Inst.getNumOperands();
    if (NumOps == 0 ||
        Info->get(Inst.getOpcode()).operands()[NumOps - 1].OperandType !=
            MCOI::OPERAND_PCREL)
      return false;
    // Adds the e200 behavior in evaluateBranch.
    // VLE branch displacements count halfwords (VLEPEM Table 3-2); the others
    // count words.
    uint64_t Scale =
        Info->get(Inst.getOpcode()).TSFlags & PPCII::VLE ? 2 : Size;
    Target = Addr + Inst.getOperand(NumOps - 1).getImm() * Scale;
    return true;
  }
};

} // end anonymous namespace

static MCInstrAnalysis *createPPCMCInstrAnalysis(const MCInstrInfo *Info) {
  return new PPCMCInstrAnalysis(Info);
}

extern "C" LLVM_ABI LLVM_EXTERNAL_VISIBILITY void
LLVMInitializePowerPCTargetMC() {
  static opt::RegisterLibraryOptions<PPCMCOptions> O;
  for (Target *T : {&getThePPC32Target(), &getThePPC32LETarget(),
                    &getThePPC64Target(), &getThePPC64LETarget()}) {
    // Register the MC asm info.
    RegisterMCAsmInfoFn C(*T, createPPCMCAsmInfo);

    // Register the MC instruction info.
    TargetRegistry::RegisterMCInstrInfo(*T, createPPCMCInstrInfo);

    // Register the MC register info.
    TargetRegistry::RegisterMCRegInfo(*T, createPPCMCRegisterInfo);

    // Register the MC subtarget info.
    TargetRegistry::RegisterMCSubtargetInfo(*T, createPPCMCSubtargetInfo);

    // Register the MC instruction analyzer.
    TargetRegistry::RegisterMCInstrAnalysis(*T, createPPCMCInstrAnalysis);

    // Register the MC Code Emitter
    TargetRegistry::RegisterMCCodeEmitter(*T, createPPCMCCodeEmitter);

    // Register the asm backend.
    TargetRegistry::RegisterMCAsmBackend(*T, createPPCAsmBackend);

    // Register the elf streamer.
    TargetRegistry::RegisterELFStreamer(*T, createPPCELFStreamer);

    // Register the XCOFF streamer.
    TargetRegistry::RegisterXCOFFStreamer(*T, createPPCXCOFFStreamer);

    // Register the object target streamer.
    TargetRegistry::RegisterObjectTargetStreamer(*T,
                                                 createObjectTargetStreamer);

    // Register the asm target streamer.
    TargetRegistry::RegisterAsmTargetStreamer(*T, createAsmTargetStreamer);

    // Register the null target streamer.
    TargetRegistry::RegisterNullTargetStreamer(*T, createNullTargetStreamer);

    // Register the MCInstPrinter.
    TargetRegistry::RegisterMCInstPrinter(*T, createPPCMCInstPrinter);
  }
}
