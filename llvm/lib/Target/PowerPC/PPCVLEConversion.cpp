//===-- PPCVLEConversion.cpp - Rewrite Book E MIR as VLE ---------*- C++ -*-===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//
//
// Frame lowering still emits Book E stores, immediates, and branches. This
// pass runs immediately before branch selection and rewrites the ones VLE
// can encode. A shared Book E word, such as mflr or stwux, stays. Anything
// else that this pass cannot replace fails the compilation.
//
//===----------------------------------------------------------------------===//

#include "PPC.h"
#include "PPCInstrInfo.h"
#include "PPCSubtarget.h"
#include "MCTargetDesc/PPCMCCodeEmitter.h"
#include "MCTargetDesc/PPCMCTargetDesc.h"
#include "MCTargetDesc/PPCPredicates.h"

#include "llvm/ADT/SmallVector.h"
#include "llvm/CodeGen/LiveRegUnits.h"
#include "llvm/CodeGen/MachineFunctionPass.h"
#include "llvm/CodeGen/MachineInstrBuilder.h"
#include "llvm/IR/DiagnosticInfo.h"
#include "llvm/MC/MCInst.h"
#include "llvm/Support/MathExtras.h"

#include <optional>

using namespace llvm;

#define DEBUG_TYPE "ppc-vle-conversion"

namespace {

/*
 * Purpose: Report whether a 32-bit value has an SCI8 encoding.
 * Rationale: e_ori, e_cmpi, and e_cmpli take SCI8. A value that does not fit uses the 16-bit form instead.
 * Assumptions: SCI8 is one byte at a byte position, with every other bit equal to 0 or to 1.
 * Constraints: The test does not produce the encoded SCL and UI8 fields. The encoder does that.
 * Reference: Req: SRS061, SRS073, plans/20261216_224711_vle-r1-store-update.md
 * Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, section 1.3
 */
bool isSCI8(uint32_t Bits) {
  for (unsigned Scale = 0; Scale < 4; ++Scale) {
    unsigned Shift = Scale * 8;
    uint32_t Byte = 0xFFu << Shift;
    uint32_t Rest = Bits & ~Byte;
    if (Rest == 0 || Rest == ~Byte)
      return true;
  }
  return false;
}

/*
 * Purpose: Map a CR field register onto the two-bit BF32 field.
 * Rationale: e_cmpi and e_bc can name only CR0 through CR3.
 * Assumptions: The register is a physical CR field, not a virtual register.
 * Constraints: CR4 through CR7 return 4 so the caller rejects them.
 * Reference: Req: SRS061, SRS073, plans/20261216_224711_vle-r1-store-update.md
 * Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, section 2.3.2
 */
unsigned crField(Register CR) {
  if (CR == PPC::CR0)
    return 0;
  if (CR == PPC::CR1)
    return 1;
  if (CR == PPC::CR2)
    return 2;
  if (CR == PPC::CR3)
    return 3;
  return 4;
}

/*
 * Purpose: Hold the target objects the conversion needs for one function.
 * Rationale: Encoding a shared word and building a replacement both need the same instruction info and context.
 * Assumptions: The function's subtarget has VLE. The emitter uses that function's MCContext.
 * Constraints: The emitter is not copied.
 * Reference: Req: SRS061, SRS073, plans/20261216_224711_vle-r1-store-update.md
 * Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, Table B-3
 */
struct Conv {
  MachineFunction &MF;
  const PPCSubtarget &STI;
  const PPCInstrInfo &TII;
  MachineRegisterInfo &MRI;
  PPCMCCodeEmitter Emitter;

  Conv(MachineFunction &Fn)
      : MF(Fn), STI(Fn.getSubtarget<PPCSubtarget>()),
        TII(*STI.getInstrInfo()), MRI(Fn.getRegInfo()),
        Emitter(TII, Fn.getContext()) {}
};

/*
 * Purpose: Change the opcode when the explicit operands already match.
 * Rationale: setDesc keeps the operands, including a call's register mask, and avoids rebuilding a tied store.
 * Assumptions: A trailing explicit operand is a register mask. Any other extra operand means the shapes differ.
 * Constraints: Implicit operands stay on the instruction. The caller rejects a shape that does not match.
 * Reference: Req: SRS061, SRS073, plans/20261216_224711_vle-r1-store-update.md
 * Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, section 1.3
 */
bool adoptOpcode(MachineInstr &MI, const PPCInstrInfo &TII, unsigned NewOpc) {
  const MCInstrDesc &D = TII.get(NewOpc);
  unsigned Need = D.getNumOperands();
  unsigned Have = MI.getNumExplicitOperands();
  if (Have < Need)
    return false;
  for (unsigned I = Need; I < Have; ++I)
    if (!MI.getOperand(I).isRegMask())
      return false;
  MI.setDesc(D);
  return true;
}

/*
 * Purpose: Recognize a Book E encoding that VLE keeps.
 * Rationale: mflr, mr, cmpw, add, and stwux use primary opcode 31 and must not fail the compilation.
 * Assumptions: Every explicit operand is a register or an immediate. A symbol is not a shared fixed word.
 * Constraints: The encoded size is four bytes. The shared table supplies the opcode and the mask.
 * Reference: Req: SRS073, plans/20261216_224711_vle-r1-store-update.md
 * Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, Table B-3
 */
std::optional<uint32_t> encodeWord(const Conv &C, const MachineInstr &MI) {
  MCInst Inst;
  Inst.setOpcode(MI.getOpcode());
  for (const MachineOperand &MO : MI.explicit_operands()) {
    if (MO.isReg())
      Inst.addOperand(MCOperand::createReg(MO.getReg()));
    else if (MO.isImm())
      Inst.addOperand(MCOperand::createImm(MO.getImm()));
    else
      return std::nullopt;
  }
  SmallVector<char, 4> Bytes;
  SmallVector<MCFixup, 4> Fixups;
  C.Emitter.encodeInstruction(Inst, Bytes, Fixups, C.STI);
  if (Bytes.size() != 4)
    return std::nullopt;
  uint32_t Word = 0;
  if (C.STI.isLittleEndian()) {
    for (unsigned I = 0; I < 4; ++I)
      Word |= static_cast<uint32_t>(static_cast<uint8_t>(Bytes[I])) << (8 * I);
  } else {
    for (unsigned I = 0; I < 4; ++I)
      Word = (Word << 8) | static_cast<uint8_t>(Bytes[I]);
  }
  return Word;
}

/*
 * Purpose: Recognize a Book E encoding that VLE keeps.
 * Rationale: mflr, mr, cmpw, add, and stwux use primary opcode 31 and must not fail the compilation.
 * Assumptions: Every explicit operand is a register or an immediate. A symbol is not a shared fixed word.
 * Constraints: The encoded size is four bytes. The shared table supplies the opcode and the mask.
 * Reference: Req: SRS073, plans/20261216_224711_vle-r1-store-update.md
 * Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, Table B-3
 */
bool isSharedEncoding(const Conv &C, const MachineInstr &MI) {
  std::optional<uint32_t> Word = encodeWord(C, MI);
  return Word && PPC::isVLESharedInstr(*Word);
}

/*
 * Purpose: Keep a classic floating-point encoding on a core that has that FPU.
 * Rationale: VLE does not re-encode the classic floating-point category. A core that implements it executes the Book E word.
 * Assumptions: Primary opcodes 48 through 55 are the floating-point loads and stores. Primary opcodes 59 and 63 are the arithmetic forms.
 * Constraints: A core without the classic FPU does not keep these words. Embedded floating-point uses primary opcode 4 and the shared table.
 * Reference: Req: SRS073, plans/20261216_224711_vle-r1-store-update.md
 * Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, section 2.6
 */
bool isClassicFPUEncoding(const Conv &C, const MachineInstr &MI) {
  if (!C.STI.hasFPU())
    return false;
  std::optional<uint32_t> Word = encodeWord(C, MI);
  if (!Word)
    return false;
  unsigned Primary = *Word >> 26;
  return (Primary >= 48 && Primary <= 55) || Primary == 59 || Primary == 63;
}

/*
 * Purpose: Choose a GPR that can hold an update displacement.
 * Rationale: The indexed update needs the offset in a register, and that register must not be live across the update.
 * Assumptions: The scan sees registers live after the instruction. Callee-saved registers are live out of a return block.
 * Constraints: The order is r12, then r11, then r0. A register that is an operand or reserved is rejected.
 * Reference: Req: SRS061, SRS073, plans/20261216_224711_vle-r1-store-update.md
 * Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, Table 3-1
 */
Register findScratch(const Conv &C, MachineInstr &MI) {
  const TargetRegisterInfo &TRI = *C.STI.getRegisterInfo();
  LiveRegUnits Live(TRI);
  Live.addLiveOuts(*MI.getParent());
  for (auto It = MI.getParent()->rbegin(); It != MI.getParent()->rend(); ++It) {
    if (&*It == &MI)
      break;
    Live.stepBackward(*It);
  }
  static const MCRegister Prefs[] = {PPC::R12, PPC::R11, PPC::R0};
  for (MCRegister Pref : Prefs) {
    if (C.MRI.isReserved(Pref) || !Live.available(Pref))
      continue;
    bool Used = false;
    for (const MachineOperand &MO : MI.operands()) {
      if (MO.isReg() && MO.getReg() == Pref)
        Used = true;
    }
    if (!Used)
      return Pref;
  }
  return Register();
}

/*
 * Purpose: Write a displacement into a scratch register with VLE immediates.
 * Rationale: e_stwu cannot hold the offset. The register is written before r1 changes.
 * Assumptions: The scratch is dead. A signed 20-bit value fits e_li. A wider 32-bit value fits e_lis and e_or2i.
 * Constraints: r1 is not a destination. The low half is omitted when it is zero. A value outside 32 bits is rejected.
 * Reference: Req: SRS061, SRS073, plans/20261216_224711_vle-r1-store-update.md
 * Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, Table 2-1
 */
bool materializeDisp(const Conv &C, MachineInstr &MI, Register Scratch,
                     int64_t Disp) {
  MachineBasicBlock &MBB = *MI.getParent();
  DebugLoc DL = MI.getDebugLoc();
  if (isInt<20>(Disp)) {
    BuildMI(MBB, MI, DL, C.TII.get(PPC::E_LI), Scratch).addImm(Disp);
    return true;
  }
  if (!isInt<32>(Disp))
    return false;
  int32_t Bits = static_cast<int32_t>(Disp);
  uint16_t Hi = static_cast<uint16_t>(Bits >> 16);
  uint16_t Lo = static_cast<uint16_t>(Bits);
  BuildMI(MBB, MI, DL, C.TII.get(PPC::E_LIS), Scratch).addImm(Hi);
  if (Lo) {
    BuildMI(MBB, MI, DL, C.TII.get(PPC::E_OR2I), Scratch)
        .addImm(Lo)
        .addReg(Scratch, RegState::Implicit);
  }
  return true;
}

/*
 * Purpose: Replace one Book E update with a VLE update that keeps the base and the stored word consistent.
 * Rationale: An r1 update that does not fit in eight bits becomes one indexed update. Splitting r1 would expose a broken back chain.
 * Assumptions: The updated base is tied to the address register. The displacement is an immediate.
 * Constraints: A non-r1 update inside 16 bits becomes the plain e_ form plus e_add16i. Outside that, or for r1, the indexed form is used. No dead scratch fails the update.
 * Reference: Req: SRS061, SRS073, plans/20261216_224711_vle-r1-store-update.md
 * Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, section 1.3, Table 3-1, Table B-3
 */
bool convertUpdate(const Conv &C, MachineInstr &MI, unsigned D8, unsigned Indexed,
                   unsigned Plain, bool IsLoad) {
  const MachineOperand &DispOp = MI.getOperand(2);
  if (!DispOp.isImm())
    return false;
  int64_t Disp = DispOp.getImm();
  Register Updated = IsLoad ? MI.getOperand(1).getReg() : MI.getOperand(0).getReg();
  Register Base = MI.getOperand(3).getReg();
  if (Updated != Base)
    return false;
  if (isInt<8>(Disp))
    return adoptOpcode(MI, C.TII, D8);

  MachineBasicBlock &MBB = *MI.getParent();
  DebugLoc DL = MI.getDebugLoc();
  if (Base == PPC::R1 || !isInt<16>(Disp)) {
    Register Scratch = findScratch(C, MI);
    if (!Scratch || !materializeDisp(C, MI, Scratch, Disp))
      return false;
    if (IsLoad) {
      BuildMI(MBB, MI, DL, C.TII.get(Indexed))
          .addReg(MI.getOperand(0).getReg(), RegState::Define)
          .addReg(Updated, RegState::Define)
          .addReg(Base)
          .addReg(Scratch, RegState::Kill);
    } else {
      BuildMI(MBB, MI, DL, C.TII.get(Indexed), Updated)
          .addReg(MI.getOperand(1).getReg(),
                  getKillRegState(MI.getOperand(1).isKill()))
          .addReg(Base)
          .addReg(Scratch, RegState::Kill);
    }
    MI.eraseFromParent();
    return true;
  }

  if (IsLoad) {
    BuildMI(MBB, MI, DL, C.TII.get(Plain), MI.getOperand(0).getReg())
        .addImm(Disp)
        .addReg(Base);
  } else {
    BuildMI(MBB, MI, DL, C.TII.get(Plain))
        .addReg(MI.getOperand(1).getReg(),
                getKillRegState(MI.getOperand(1).isKill()))
        .addImm(Disp)
        .addReg(Base);
  }
  BuildMI(MBB, MI, DL, C.TII.get(PPC::E_ADD16I), Updated)
      .addReg(Base)
      .addImm(Disp);
  MI.eraseFromParent();
  return true;
}

/*
 * Purpose: Replace ORI or ORIS with e_ori or the tied e_or2i form.
 * Rationale: The 16-bit OR is not a VLE opcode. SCI8 covers a one-byte immediate, and e_or2i covers the rest when the register is updated in place.
 * Assumptions: The immediate is the 16-bit half. ORIS shifts that half by 16.
 * Constraints: A different destination is copied with or, which VLE keeps, and then updated. A non-immediate operand is rejected.
 * Reference: Req: SRS061, SRS073, plans/20261216_224711_vle-r1-store-update.md
 * Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, section 1.3
 */
bool convertOri(const Conv &C, MachineInstr &MI, bool High) {
  if (!MI.getOperand(2).isImm())
    return false;
  Register Dst = MI.getOperand(0).getReg();
  Register Src = MI.getOperand(1).getReg();
  uint32_t Half = static_cast<uint32_t>(MI.getOperand(2).getImm()) & 0xFFFF;
  uint32_t Value = High ? Half << 16 : Half;
  MachineBasicBlock &MBB = *MI.getParent();
  DebugLoc DL = MI.getDebugLoc();
  if (isSCI8(Value)) {
    BuildMI(MBB, MI, DL, C.TII.get(PPC::E_ORI), Dst)
        .addReg(Src, getKillRegState(MI.getOperand(1).isKill()))
        .addImm(Value);
    MI.eraseFromParent();
    return true;
  }
  if (Dst != Src) {
    BuildMI(MBB, MI, DL, C.TII.get(PPC::OR), Dst)
        .addReg(Src, getKillRegState(MI.getOperand(1).isKill()))
        .addReg(Src);
  }
  unsigned Tied = High ? PPC::E_OR2IS : PPC::E_OR2I;
  BuildMI(MBB, MI, DL, C.TII.get(Tied), Dst)
      .addImm(Half)
      .addReg(Dst, RegState::Implicit);
  MI.eraseFromParent();
  return true;
}

/*
 * Purpose: Replace cmpwi or cmplwi with a VLE compare.
 * Rationale: Book E cmpwi is not a VLE encoding. SCI8 reaches CR0 through CR3, and the 16-bit form reaches CR0.
 * Assumptions: The immediate fits in 16 bits. The first operand is the CR field the compare defines.
 * Constraints: CR4 through CR7 are rejected. A non-SCI8 immediate on CR1 through CR3 is rejected.
 * Reference: Req: SRS061, SRS073, plans/20261216_224711_vle-r1-store-update.md
 * Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, section 2.3.1.1
 */
bool convertCompare(const Conv &C, MachineInstr &MI, bool Signed) {
  if (!MI.getOperand(2).isImm())
    return false;
  Register CR = MI.getOperand(0).getReg();
  unsigned Field = crField(CR);
  if (Field > 3)
    return false;
  int64_t Imm = MI.getOperand(2).getImm();
  uint32_t Bits = Signed ? static_cast<uint32_t>(SignExtend64<16>(Imm))
                         : static_cast<uint32_t>(Imm & 0xFFFF);
  Register Src = MI.getOperand(1).getReg();
  MachineBasicBlock &MBB = *MI.getParent();
  DebugLoc DL = MI.getDebugLoc();
  RegState DefFlags = RegState::ImplicitDefine;
  if (MI.getOperand(0).isDead())
    DefFlags |= RegState::Dead;
  if (isSCI8(Bits)) {
    unsigned Opc = Signed ? PPC::E_CMPI : PPC::E_CMPLI;
    BuildMI(MBB, MI, DL, C.TII.get(Opc))
        .addImm(Field)
        .addReg(Src, getKillRegState(MI.getOperand(1).isKill()))
        .addImm(Bits)
        .addReg(CR, DefFlags);
  } else if (Field == 0) {
    unsigned Opc = Signed ? PPC::E_CMP16I : PPC::E_CMPL16I;
    int64_t FieldImm = Signed ? SignExtend64<16>(Imm) : static_cast<int64_t>(Imm & 0xFFFF);
    BuildMI(MBB, MI, DL, C.TII.get(Opc))
        .addReg(Src, getKillRegState(MI.getOperand(1).isKill()))
        .addImm(FieldImm)
        .addReg(CR, DefFlags);
  } else {
    return false;
  }
  MI.eraseFromParent();
  return true;
}

/*
 * Purpose: Replace a Book E branch with the VLE branch that has the same target.
 * Rationale: Book E b, bl, blr, and bctr are not VLE encodings. The VLE forms already exist.
 * Assumptions: A numeric displacement counts words in Book E. A symbol stays a symbol so E_BL's fixup applies.
 * Constraints: The numeric displacement is doubled so it counts halfwords. A shape that does not match is rejected.
 * Reference: Req: SRS061, SRS073, plans/20261216_224711_vle-r1-store-update.md
 * Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, section 2.3.2
 */
bool convertBranch(const Conv &C, MachineInstr &MI, unsigned NewOpc, bool Scale) {
  if (Scale && MI.getNumExplicitOperands() > 0 && MI.getOperand(0).isImm())
    MI.getOperand(0).setImm(MI.getOperand(0).getImm() * 2);
  return adoptOpcode(MI, C.TII, NewOpc);
}

/*
 * Purpose: Replace BCC with e_bc on CR0 through CR3.
 * Rationale: Branch selection would otherwise emit Book E bc after this pass has finished.
 * Assumptions: The predicate is a CR true or false test. Hints are not encoded in VLE.
 * Constraints: The bit field is four bits. A word displacement is doubled. CR4 through CR7 are rejected.
 * Reference: Req: SRS061, SRS073, plans/20261216_224711_vle-r1-store-update.md
 * Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, section 2.3.2, Table 2-5
 */
bool convertCondBranch(const Conv &C, MachineInstr &MI, unsigned NewOpc) {
  unsigned Field = crField(MI.getOperand(1).getReg());
  if (Field > 3 || !MI.getOperand(0).isImm())
    return false;
  auto Pred = static_cast<PPC::Predicate>(MI.getOperand(0).getImm());
  unsigned Cond = PPC::getPredicateCondition(Pred);
  unsigned Bit = Cond >> 5;
  unsigned BO = Cond & 0x1F;
  if (Bit > 3 || (BO != 12 && BO != 4))
    return false;
  MachineOperand Target = MI.getOperand(2);
  if (Target.isImm())
    Target.setImm(Target.getImm() * 2);
  BuildMI(*MI.getParent(), MI, MI.getDebugLoc(), C.TII.get(NewOpc))
      .addImm(BO == 12 ? 1 : 0)
      .addImm(Field * 4 + Bit)
      .add(Target);
  MI.eraseFromParent();
  return true;
}

/*
 * Purpose: Replace a CR-bit branch with e_bc.
 * Rationale: Instruction selection emits bc and bcn directly. e_bc names the bit with a four-bit field.
 * Assumptions: The register encoding of a CR bit is its bit number. CR0 is 0 through 3 and CR3 is 12 through 15.
 * Constraints: Bits of CR4 through CR7 do not fit. A word displacement is doubled so it counts halfwords.
 * Reference: Req: SRS063, SRS073, plans/20261216_224711_vle-r1-store-update.md
 * Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, section 2.3.2, Table 2-5
 */
bool convertBitBranch(const Conv &C, MachineInstr &MI, unsigned BO32) {
  Register Bit = MI.getOperand(0).getReg();
  unsigned Enc = C.STI.getRegisterInfo()->getEncodingValue(Bit);
  if (Enc > 15)
    return false;
  MachineOperand Target = MI.getOperand(1);
  if (Target.isImm())
    Target.setImm(Target.getImm() * 2);
  BuildMI(*MI.getParent(), MI, MI.getDebugLoc(), C.TII.get(PPC::E_BC))
      .addImm(BO32)
      .addImm(Enc)
      .add(Target);
  MI.eraseFromParent();
  return true;
}

/*
 * Purpose: Copy a GPR with the shared or instruction.
 * Rationale: e_and2i., e_add2is, and e_mull2i update one register. A different destination is copied first.
 * Assumptions: or with both sources equal to the source register is mr. VLE keeps that encoding.
 * Constraints: The copy is inserted before the instruction being replaced.
 * Reference: Req: SRS057, SRS073, plans/20261216_224711_vle-r1-store-update.md
 * Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, section 2.4.7
 */
void copyReg(const Conv &C, MachineInstr &MI, Register Dst, Register Src,
             bool Kill) {
  BuildMI(*MI.getParent(), MI, MI.getDebugLoc(), C.TII.get(PPC::OR), Dst)
      .addReg(Src, getKillRegState(Kill))
      .addReg(Src);
}

/*
 * Purpose: Replace andi., andis., xori, or xoris with a VLE immediate.
 * Rationale: Those Book E immediates are not VLE encodings. SCI8 covers one byte, and e_and2i. covers the rest of an and that updates its register.
 * Assumptions: The immediate is a 16-bit half. A shifted form places that half in the high 16 bits. xor has no in-place 16-bit form.
 * Constraints: A non-SCI8 xor becomes two SCI8 xors, one per byte. An and that is not SCI8 is copied when the destination differs and then updated in place. The record forms define CR0.
 * Reference: Req: SRS057, SRS073, plans/20261216_224711_vle-r1-store-update.md
 * Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, section 2.4.7
 */
bool convertLogicalImm(const Conv &C, MachineInstr &MI, unsigned SCI8Opc,
                       unsigned TiedOpc, unsigned Shift, bool CanSplit,
                       bool Records) {
  if (!MI.getOperand(2).isImm())
    return false;
  Register Dst = MI.getOperand(0).getReg();
  Register Src = MI.getOperand(1).getReg();
  uint32_t Half = static_cast<uint32_t>(MI.getOperand(2).getImm()) & 0xFFFF;
  uint32_t Value = Half << Shift;
  MachineBasicBlock &MBB = *MI.getParent();
  DebugLoc DL = MI.getDebugLoc();
  RegState Kill = getKillRegState(MI.getOperand(1).isKill());
  RegState CRFlags = RegState::ImplicitDefine;
  if (Records &&
      MI.registerDefIsDead(PPC::CR0, C.STI.getRegisterInfo()))
    CRFlags |= RegState::Dead;
  auto addCR = [&](MachineInstrBuilder B) {
    if (Records)
      B.addReg(PPC::CR0, CRFlags);
  };
  if (isSCI8(Value)) {
    MachineInstrBuilder B = BuildMI(MBB, MI, DL, C.TII.get(SCI8Opc), Dst)
                                .addReg(Src, Kill)
                                .addImm(Value);
    addCR(B);
    MI.eraseFromParent();
    return true;
  }
  if (CanSplit && !(TiedOpc && Dst == Src)) {
    MachineInstrBuilder Hi =
        BuildMI(MBB, MI, DL, C.TII.get(SCI8Opc), Dst)
            .addReg(Src, Kill)
            .addImm((Half & 0xFF00) << Shift);
    addCR(Hi);
    MachineInstrBuilder Lo =
        BuildMI(MBB, MI, DL, C.TII.get(SCI8Opc), Dst)
            .addReg(Dst)
            .addImm((Half & 0x00FF) << Shift);
    addCR(Lo);
    MI.eraseFromParent();
    return true;
  }
  if (!TiedOpc)
    return false;
  if (Dst != Src)
    copyReg(C, MI, Dst, Src, MI.getOperand(1).isKill());
  MachineInstrBuilder B =
      BuildMI(MBB, MI, DL, C.TII.get(TiedOpc), Dst).addImm(Half);
  B.addReg(Dst, RegState::Implicit);
  addCR(B);
  MI.eraseFromParent();
  return true;
}

/*
 * Purpose: Replace addis with e_lis, e_addi, or e_add2is.
 * Rationale: addis is not a VLE encoding. A zero source is a load-immediate, SCI8 adds the shifted value, and any other half updates the register.
 * Assumptions: The immediate is the signed 16-bit half. e_add2is adds that half in the high 16 bits of its register.
 * Constraints: A different destination is copied before e_add2is. r0 as a source means the literal zero, as addi does.
 * Reference: Req: SRS057, SRS073, plans/20261216_224711_vle-r1-store-update.md
 * Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, section 2.4.4, Table 2-1
 */
bool convertAddis(const Conv &C, MachineInstr &MI) {
  if (!MI.getOperand(2).isImm())
    return false;
  Register Dst = MI.getOperand(0).getReg();
  Register Src = MI.getOperand(1).getReg();
  int64_t Half = SignExtend64<16>(MI.getOperand(2).getImm());
  uint32_t Shifted = static_cast<uint32_t>(Half) << 16;
  MachineBasicBlock &MBB = *MI.getParent();
  DebugLoc DL = MI.getDebugLoc();
  if (Src == PPC::ZERO || Src == PPC::R0) {
    BuildMI(MBB, MI, DL, C.TII.get(PPC::E_LIS), Dst)
        .addImm(static_cast<uint16_t>(Half));
  } else if (isSCI8(Shifted)) {
    BuildMI(MBB, MI, DL, C.TII.get(PPC::E_ADDI), Dst)
        .addReg(Src, getKillRegState(MI.getOperand(1).isKill()))
        .addImm(SignExtend64<32>(Shifted));
  } else {
    if (Dst != Src)
      copyReg(C, MI, Dst, Src, MI.getOperand(1).isKill());
    BuildMI(MBB, MI, DL, C.TII.get(PPC::E_ADD2IS), Dst)
        .addImm(Half)
        .addReg(Dst, RegState::Implicit);
  }
  MI.eraseFromParent();
  return true;
}

/*
 * Purpose: Replace mulli with e_mulli or e_mull2i.
 * Rationale: mulli is not a VLE encoding. SCI8 multiplies from a second register, and the 16-bit form updates its register.
 * Assumptions: The immediate fits in signed 16 bits.
 * Constraints: A different destination is copied before e_mull2i.
 * Reference: Req: SRS057, SRS073, plans/20261216_224711_vle-r1-store-update.md
 * Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, section 2.4.4
 */
bool convertMulli(const Conv &C, MachineInstr &MI) {
  if (!MI.getOperand(2).isImm())
    return false;
  Register Dst = MI.getOperand(0).getReg();
  Register Src = MI.getOperand(1).getReg();
  int64_t Imm = SignExtend64<16>(MI.getOperand(2).getImm());
  MachineBasicBlock &MBB = *MI.getParent();
  DebugLoc DL = MI.getDebugLoc();
  if (isSCI8(static_cast<uint32_t>(Imm))) {
    BuildMI(MBB, MI, DL, C.TII.get(PPC::E_MULLI), Dst)
        .addReg(Src, getKillRegState(MI.getOperand(1).isKill()))
        .addImm(Imm);
  } else {
    if (Dst != Src)
      copyReg(C, MI, Dst, Src, MI.getOperand(1).isKill());
    BuildMI(MBB, MI, DL, C.TII.get(PPC::E_MULL2I), Dst)
        .addImm(Imm)
        .addReg(Dst, RegState::Implicit);
  }
  MI.eraseFromParent();
  return true;
}

/*
 * Purpose: Replace a recording rotate with e_rlwinm or e_rlwimi and a compare of the result with zero.
 * Rationale: The VLE rotates do not record into CR0. e_cmpi of zero sets the same LT, GT, and EQ bits.
 * Assumptions: The compare uses CR0. The tied source of rlwimi equals the destination.
 * Constraints: A tied source that differs from the destination is rejected. CR0 is an implicit definition.
 * Reference: Req: SRS057, SRS073, plans/20261216_224711_vle-r1-store-update.md
 * Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, section 2.4.4
 */
bool convertRecordRotate(const Conv &C, MachineInstr &MI, bool Insert) {
  Register Dst = MI.getOperand(0).getReg();
  unsigned RSIndex = Insert ? 2 : 1;
  if (Insert && Dst != MI.getOperand(1).getReg())
    return false;
  for (unsigned I = RSIndex + 1; I < MI.getNumExplicitOperands(); ++I)
    if (!MI.getOperand(I).isImm())
      return false;
  MachineBasicBlock &MBB = *MI.getParent();
  DebugLoc DL = MI.getDebugLoc();
  unsigned Opc = Insert ? PPC::E_RLWIMI : PPC::E_RLWINM;
  MachineInstrBuilder Rot =
      BuildMI(MBB, MI, DL, C.TII.get(Opc), Dst)
          .addReg(MI.getOperand(RSIndex).getReg(),
                  getKillRegState(MI.getOperand(RSIndex).isKill()));
  for (unsigned I = RSIndex + 1; I < MI.getNumExplicitOperands(); ++I)
    Rot.addImm(MI.getOperand(I).getImm());
  if (Insert)
    Rot.addReg(Dst, RegState::Implicit);
  RegState CRFlags = RegState::ImplicitDefine;
  if (MI.registerDefIsDead(PPC::CR0, C.STI.getRegisterInfo()))
    CRFlags |= RegState::Dead;
  BuildMI(MBB, MI, DL, C.TII.get(PPC::E_CMPI))
      .addImm(0)
      .addReg(Dst)
      .addImm(0)
      .addReg(PPC::CR0, CRFlags);
  MI.eraseFromParent();
  return true;
}

/*
 * Purpose: Replace one Book E instruction with a VLE encoding.
 * Rationale: An instruction that is neither a VLE opcode nor a shared word has to be replaced or the compilation fails.
 * Assumptions: Update forms define the base. The plain D-form loads and stores have the same operand list as their e_ forms.
 * Constraints: LMW and STMW are replaced only when the displacement fits in eight bits. An unhandled opcode returns false.
 * Reference: Req: SRS061, SRS073, plans/20261216_224711_vle-r1-store-update.md
 * Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, section 1.3, Table 2-1, Table 3-1, Table B-3
 */
bool convert(const Conv &C, MachineInstr &MI) {
  switch (MI.getOpcode()) {
  case PPC::LBZU:
    return convertUpdate(C, MI, PPC::E_LBZU, PPC::LBZUX, PPC::E_LBZ, true);
  case PPC::LHZU:
    return convertUpdate(C, MI, PPC::E_LHZU, PPC::LHZUX, PPC::E_LHZ, true);
  case PPC::LHAU:
    return convertUpdate(C, MI, PPC::E_LHAU, PPC::LHAUX, PPC::E_LHA, true);
  case PPC::LWZU:
    return convertUpdate(C, MI, PPC::E_LWZU, PPC::LWZUX, PPC::E_LWZ, true);
  case PPC::STBU:
    return convertUpdate(C, MI, PPC::E_STBU, PPC::STBUX, PPC::E_STB, false);
  case PPC::STHU:
    return convertUpdate(C, MI, PPC::E_STHU, PPC::STHUX, PPC::E_STH, false);
  case PPC::STWU:
    return convertUpdate(C, MI, PPC::E_STWU, PPC::STWUX, PPC::E_STW, false);
  case PPC::LBZ:
    return adoptOpcode(MI, C.TII, PPC::E_LBZ);
  case PPC::LHA:
    return adoptOpcode(MI, C.TII, PPC::E_LHA);
  case PPC::LHZ:
    return adoptOpcode(MI, C.TII, PPC::E_LHZ);
  case PPC::LWZ:
    return adoptOpcode(MI, C.TII, PPC::E_LWZ);
  case PPC::STB:
    return adoptOpcode(MI, C.TII, PPC::E_STB);
  case PPC::STH:
    return adoptOpcode(MI, C.TII, PPC::E_STH);
  case PPC::STW:
  case PPC::SPESTW:
    return adoptOpcode(MI, C.TII, PPC::E_STW);
  case PPC::SPELWZ:
    return adoptOpcode(MI, C.TII, PPC::E_LWZ);
  case PPC::LMW:
  case PPC::STMW: {
    const MachineOperand &Disp = MI.getOperand(1);
    if (!Disp.isImm() || !isInt<8>(Disp.getImm()))
      return false;
    return adoptOpcode(MI, C.TII,
                       MI.getOpcode() == PPC::LMW ? PPC::E_LMW : PPC::E_STMW);
  }
  case PPC::ADDI:
    if (!MI.getOperand(2).isImm() || !isInt<16>(MI.getOperand(2).getImm()))
      return false;
    if (MI.getOperand(1).getReg() == PPC::ZERO ||
        MI.getOperand(1).getReg() == PPC::R0) {
      BuildMI(*MI.getParent(), MI, MI.getDebugLoc(), C.TII.get(PPC::E_LI),
              MI.getOperand(0).getReg())
          .addImm(MI.getOperand(2).getImm());
      MI.eraseFromParent();
      return true;
    }
    return adoptOpcode(MI, C.TII, PPC::E_ADD16I);
  case PPC::ADDIS:
    return convertAddis(C, MI);
  case PPC::MULLI:
    return convertMulli(C, MI);
  case PPC::LI:
    if (!MI.getOperand(1).isImm() || !isInt<20>(MI.getOperand(1).getImm()))
      return false;
    return adoptOpcode(MI, C.TII, PPC::E_LI);
  case PPC::LIS:
    if (MI.getOperand(1).isImm())
      MI.getOperand(1).setImm(
          static_cast<uint16_t>(MI.getOperand(1).getImm()));
    return adoptOpcode(MI, C.TII, PPC::E_LIS);
  case PPC::ORI:
    return convertOri(C, MI, false);
  case PPC::ORIS:
    return convertOri(C, MI, true);
  case PPC::XORI:
    return convertLogicalImm(C, MI, PPC::E_XORI, 0, 0, true, false);
  case PPC::XORIS:
    return convertLogicalImm(C, MI, PPC::E_XORI, 0, 16, true, false);
  case PPC::ANDI_rec:
    return convertLogicalImm(C, MI, PPC::E_ANDI_rec, PPC::E_AND2I_rec, 0, false,
                             true);
  case PPC::ANDIS_rec:
    return convertLogicalImm(C, MI, PPC::E_ANDI_rec, PPC::E_AND2IS_rec, 16,
                             false, true);
  case PPC::RLWINM:
    return adoptOpcode(MI, C.TII, PPC::E_RLWINM);
  case PPC::RLWINM_rec:
    return convertRecordRotate(C, MI, false);
  case PPC::RLWIMI: {
    if (MI.getOperand(0).getReg() != MI.getOperand(1).getReg())
      return false;
    if (!MI.getOperand(3).isImm() || !MI.getOperand(4).isImm() ||
        !MI.getOperand(5).isImm())
      return false;
    BuildMI(*MI.getParent(), MI, MI.getDebugLoc(), C.TII.get(PPC::E_RLWIMI),
            MI.getOperand(0).getReg())
        .addReg(MI.getOperand(2).getReg(),
                getKillRegState(MI.getOperand(2).isKill()))
        .addImm(MI.getOperand(3).getImm())
        .addImm(MI.getOperand(4).getImm())
        .addImm(MI.getOperand(5).getImm())
        .addReg(MI.getOperand(0).getReg(), RegState::Implicit);
    MI.eraseFromParent();
    return true;
  }
  case PPC::RLWIMI_rec:
    return convertRecordRotate(C, MI, true);
  case PPC::CMPWI:
    return convertCompare(C, MI, true);
  case PPC::CMPLWI:
    return convertCompare(C, MI, false);
  case PPC::B:
    return convertBranch(C, MI, PPC::E_B, true);
  case PPC::BL:
    return convertBranch(C, MI, PPC::E_BL, true);
  case PPC::BLR:
    return convertBranch(C, MI, PPC::SE_BLR, false);
  case PPC::BLRL:
    return convertBranch(C, MI, PPC::SE_BLRL, false);
  case PPC::BCTR:
    return convertBranch(C, MI, PPC::SE_BCTR, false);
  case PPC::BCTRL:
  case PPC::BCTRL_RM:
    return convertBranch(C, MI, PPC::SE_BCTRL, false);
  case PPC::TAILB:
    return convertBranch(C, MI, PPC::E_B, true);
  case PPC::BL_RM:
    return convertBranch(C, MI, PPC::E_BL, true);
  case PPC::BC:
    return convertBitBranch(C, MI, 1);
  case PPC::BCn:
    return convertBitBranch(C, MI, 0);
  case PPC::BCC:
    return convertCondBranch(C, MI, PPC::E_BC);
  case PPC::CTRL_DEP:
    return convertCondBranch(C, MI, PPC::E_CTRL_DEP);
  case PPC::ISYNC:
    return adoptOpcode(MI, C.TII, PPC::SE_ISYNC);
  case PPC::NOP:
    BuildMI(*MI.getParent(), MI, MI.getDebugLoc(), C.TII.get(PPC::E_ORI),
            PPC::R0)
        .addReg(PPC::R0)
        .addImm(0);
    MI.eraseFromParent();
    return true;
  case PPC::CRAND:
    return adoptOpcode(MI, C.TII, PPC::E_CRAND);
  case PPC::CRANDC:
    return adoptOpcode(MI, C.TII, PPC::E_CRANDC);
  case PPC::CREQV:
    return adoptOpcode(MI, C.TII, PPC::E_CREQV);
  case PPC::CRNAND:
    return adoptOpcode(MI, C.TII, PPC::E_CRNAND);
  case PPC::CRNOR:
    return adoptOpcode(MI, C.TII, PPC::E_CRNOR);
  case PPC::CROR:
    return adoptOpcode(MI, C.TII, PPC::E_CROR);
  case PPC::CRORC:
    return adoptOpcode(MI, C.TII, PPC::E_CRORC);
  case PPC::CRXOR:
    return adoptOpcode(MI, C.TII, PPC::E_CRXOR);
  case PPC::MCRF:
    return adoptOpcode(MI, C.TII, PPC::E_MCRF);
  default:
    return false;
  }
}

/*
 * Purpose: Rewrite a VLE function so every instruction is a VLE opcode or a shared Book E word.
 * Rationale: Frame lowering emits Book E stwu for a frame that fits in 16 bits, and that encoding is illegal in a VLE section.
 * Assumptions: The pass runs after register allocation and before branch selection. Pseudos, meta instructions, and inline asm are left alone.
 * Constraints: The first instruction that cannot be replaced produces DiagnosticInfoUnsupported and stops the function. The opcode name is in the message.
 * Reference: Req: SRS061, SRS073, plans/20261216_224711_vle-r1-store-update.md
 * Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, section 1.3, Table 2-1, Table 3-1, Table B-3
 */
bool convertFunction(MachineFunction &MF) {
  const PPCSubtarget &STI = MF.getSubtarget<PPCSubtarget>();
  if (!STI.hasVLE())
    return false;
  Conv C(MF);
  bool Changed = false;
  for (MachineBasicBlock &MBB : MF) {
    for (MachineBasicBlock::iterator I = MBB.begin(), E = MBB.end(); I != E;) {
      MachineInstr &MI = *I++;
      if (MI.isMetaInstruction() || MI.isInlineAsm() || MI.isPseudo())
        continue;
      if (MI.getDesc().TSFlags & PPCII::VLE)
        continue;
      if (isSharedEncoding(C, MI) || isClassicFPUEncoding(C, MI))
        continue;
      if (!convert(C, MI)) {
        std::string Msg =
            (C.TII.getName(MI.getOpcode()) + " has no VLE encoding").str();
        const Twine MsgTwine(Msg);
        MF.getFunction().getContext().diagnose(DiagnosticInfoUnsupported(
            MF.getFunction(), MsgTwine, DiagnosticLocation(MI.getDebugLoc())));
        return true;
      }
      Changed = true;
    }
  }
  return Changed;
}

class PPCVLEConversionLegacy : public MachineFunctionPass {
public:
  static char ID;

  PPCVLEConversionLegacy() : MachineFunctionPass(ID) {
    initializePPCVLEConversionLegacyPass(*PassRegistry::getPassRegistry());
  }

  bool runOnMachineFunction(MachineFunction &MF) override {
    return convertFunction(MF);
  }
};

char PPCVLEConversionLegacy::ID = 0;

} // namespace

INITIALIZE_PASS(PPCVLEConversionLegacy, DEBUG_TYPE, "PowerPC VLE conversion",
                false, false)

/*
 * Purpose: Construct the legacy VLE conversion pass.
 * Rationale: llc selects passes by name, and this name is ppc-vle-conversion.
 * Assumptions: The pass registry is initialized from the constructor.
 * Constraints: The pass is the legacy wrapper. Clang uses PPCVLEConversionPass.
 * Reference: Req: SRS061, SRS073, plans/20261216_224711_vle-r1-store-update.md
 * Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, section 1.3
 */
FunctionPass *llvm::createPPCVLEConversionLegacyPass() {
  return new PPCVLEConversionLegacy();
}

/*
 * Purpose: Run VLE conversion in the new pass manager.
 * Rationale: Clang uses this pipeline, so a legacy-only pass would leave Book E stwu in the object.
 * Assumptions: convertFunction is the only implementation. A function without VLE is unchanged.
 * Constraints: A failed conversion has already reported DiagnosticInfoUnsupported.
 * Reference: Req: SRS061, SRS073, plans/20261216_224711_vle-r1-store-update.md
 * Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, section 1.3
 */
PreservedAnalyses
PPCVLEConversionPass::run(MachineFunction &MF,
                          MachineFunctionAnalysisManager &) {
  if (!convertFunction(MF))
    return PreservedAnalyses::all();
  return getMachineFunctionPassPreservedAnalyses();
}
