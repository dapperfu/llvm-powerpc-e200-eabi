//===-- PPCInstrVLE.td - PowerPC VLE instructions ----------*- tablegen -*-===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//
//
// Records the e200 behavior covered by PPCInstrVLE.
// [Req: SRS019]
// [Req: SRS020]
// [Req: SRS027]
// [Req: SRS028]
// [Req: SRS030]
// This file describes the PowerPC Variable-Length Encoding (VLE) instructions
// defined by the Freescale "Variable-Length Encoding (VLE) Programming
// Environments Manual" (VLEPEM), Rev. 0, 07/2007.
//
// Formats and field names follow VLEPEM Appendix A, opcodes follow VLEPEM
// Table B-3, and each instruction follows its page in VLEPEM chapter 3. As in
// the rest of the PowerPC backend, bit 0 is the most significant bit of the
// instruction.
//
//===----------------------------------------------------------------------===//

//===----------------------------------------------------------------------===//
// Branch operands
//===----------------------------------------------------------------------===//

// BD8, BD15 and BD24 (VLEPEM Table 3-2, Table A-1): signed branch
// displacements in halfwords, relative to the branch instruction.
// Defines the VLE VLEBr instruction.
// [Req: SRS027]
class VLEBrTargetAsmOperand<int width> : AsmOperandClass {
  let Name = "VLEBr" # width;
  let PredicateMethod = "isVLEBranchTarget<" # width # ">";
  let RenderMethod = "addVLEBranchTargetOperands";
}
// Defines the P P C V L E Br8 Asm Operand definition used by the e200 PowerPC target.
// [Req: SRS027]
def PPCVLEBr8AsmOperand : VLEBrTargetAsmOperand<8>;
// Defines the P P C V L E Br15 Asm Operand definition used by the e200 PowerPC target.
// [Req: SRS027]
def PPCVLEBr15AsmOperand : VLEBrTargetAsmOperand<15>;
// Defines the P P C V L E Br24 Asm Operand definition used by the e200 PowerPC target.
// [Req: SRS027]
def PPCVLEBr24AsmOperand : VLEBrTargetAsmOperand<24>;

// Defines the VLE printVLEBranchOperand instruction.
// [Req: SRS027]
class VLEBrTarget<int width, string fixup> : Operand<OtherVT> {
  let PrintMethod = "printVLEBranchOperand";
  let EncoderMethod = "getVLEBranchEncoding<" # fixup # ">";
  let DecoderMethod = "decodeVLEBranchTarget<" # width # ">";
  let ParserMatchClass = !cast<AsmOperandClass>("PPCVLEBr" # width #
                                                "AsmOperand");
  let OperandType = "OPERAND_PCREL";
}
// vlebrtarget8 is an assembler operand.
// It describes an operand field or a memory operand for the assembler.
// It does not define an instruction opcode.
//
// Requirements:
//   N/A - Internal LLVM implementation detail.
//
// References:
//   None.
//
// Applicability:
//   Internal operand description.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   N/A
//
// Verification:
//   The definition was read. No architectural page is claimed. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE PPC instruction.
// It describes an operand field or a memory operand for the assembler.
def vlebrtarget8 : VLEBrTarget<8, "PPC::fixup_ppc_vle_rel8">;
// vlebrtarget15 is an assembler operand.
// It describes an operand field or a memory operand for the assembler.
// It does not define an instruction opcode.
//
// Requirements:
//   N/A - Internal LLVM implementation detail.
//
// References:
//   None.
//
// Applicability:
//   Internal operand description.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   N/A
//
// Verification:
//   The definition was read. No architectural page is claimed. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE PPC instruction.
// It describes an operand field or a memory operand for the assembler.
def vlebrtarget15 : VLEBrTarget<15, "PPC::fixup_ppc_vle_rel15">;
// vlebrtarget24 is an assembler operand.
// It describes an operand field or a memory operand for the assembler.
// It does not define an instruction opcode.
//
// Requirements:
//   N/A - Internal LLVM implementation detail.
//
// References:
//   None.
//
// Applicability:
//   Internal operand description.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   N/A
//
// Verification:
//   The definition was read. No architectural page is claimed. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE PPC instruction.
// It describes an operand field or a memory operand for the assembler.
def vlebrtarget24 : VLEBrTarget<24, "PPC::fixup_ppc_vle_rel24">;

// vlepred is an assembler operand.
// It describes an operand field or a memory operand for the assembler.
// It does not define an instruction opcode.
//
// Requirements:
//   N/A - Internal LLVM implementation detail.
//
// References:
//   None.
//
// Applicability:
//   Internal operand description.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   N/A
//
// Verification:
//   The definition was read. No architectural page is claimed. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// A branch predicate: the PPC::Predicate code (see PPCPredicates.h) and one of
// CR0-CR3.
// Defines the VLE printPredicateOperand instruction.
// [Req: SRS027]
def vlepred : Operand<OtherVT> {
  let PrintMethod = "printPredicateOperand";
  let MIOperandInfo = (ops i32imm:$bibo, vlecrrc:$reg);
}

//===----------------------------------------------------------------------===//
// 16-bit formats
//===----------------------------------------------------------------------===//

// Base class for the 16-bit formats. VLE instructions are 2 or 4 bytes long
// and halfword aligned (VLEPEM A.1).
// Defines the V L E I16 class used by the e200 PowerPC target.
// [Req: SRS019]
// [Req: SRS028]
class VLEI16<dag OOL, dag IOL, string asmstr, InstrItinClass itin>
    : Instruction {
  field bits<16> Inst;
  field bits<16> SoftFail = 0;
  let Size = 2;

  bit PPC64 = 0;
  let Namespace = "PPC";
  let DecoderNamespace = "VLE";
  let OutOperandList = OOL;
  let InOperandList = IOL;
  let AsmString = asmstr;
  let Itinerary = itin;
  let Predicates = [HasVLE];

  // TSFlags use the layout of class I (PPCInstrFormats.td) and PPCII.
  bits<1> PPC970_First = 0;
  bits<1> PPC970_Single = 0;
  bits<1> PPC970_Cracked = 0;
  bits<3> PPC970_Unit = 0;
  bits<1> XFormMemOp = 0;
  bits<1> Prefixed = 0;
  bits<1> SExt32To64 = 0;
  bits<1> ZExt32To64 = 0;
  bits<1> MemriOp = 0;
  bits<1> VLE = 1;
  let TSFlags{0} = PPC970_First;
  let TSFlags{1} = PPC970_Single;
  let TSFlags{2} = PPC970_Cracked;
  let TSFlags{5...3} = PPC970_Unit;
  let TSFlags{6} = XFormMemOp;
  let TSFlags{7} = Prefixed;
  let TSFlags{8} = SExt32To64;
  let TSFlags{9} = ZExt32To64;
  let TSFlags{10} = MemriOp;
  let TSFlags{11} = VLE;

  // Fields used for relation models.
  string BaseName = "";
  bit Interpretation64Bit = 0;
}

// C form (VLEPEM A.3, Figure A-2): a 16-bit opcode, or a 15-bit opcode and LK.
class VLEForm_C<bits<16> opcode, string asmstr, InstrItinClass itin>
    : VLEI16<(outs), (ins), asmstr, itin> {
  let Inst{0...15} = opcode;
}

// R form (VLEPEM A.7, Figure A-6): OPCD 0:5, XO 6:11, RX 12:15.
class VLEForm_R<bits<12> opcode, dag OOL, dag IOL, string asmstr,
                InstrItinClass itin>
    : VLEI16<OOL, IOL, asmstr, itin> {
  bits<4> RX;

  let Inst{0...11} = opcode;
  let Inst{12...15} = RX;
}

// R form with RX as both source and destination.
class VLEForm_R_tied<bits<12> opcode, string asmstr, InstrItinClass itin>
    : VLEForm_R<opcode, (outs vlegprc:$RX), (ins vlegprc:$RXi), asmstr, itin>,
      RegConstraint<"$RXi = $RX">;

// RR form (VLEPEM A.8, Figure A-7): OPCD 0:5, XO 6:7 (or XO 6 and Rc 7),
// RY or ARY 8:11, RX or ARX 12:15.
class VLEForm_RR<bits<8> opcode, dag OOL, dag IOL, string asmstr,
                 InstrItinClass itin>
    : VLEI16<OOL, IOL, asmstr, itin> {
  bits<4> RX;
  bits<4> RY;

  let Inst{0...7} = opcode;
  let Inst{8...11} = RY;
  let Inst{12...15} = RX;
}

// RR form with RX as both source and destination: GPR(RX) <- GPR(RX) op
// GPR(RY).
// Defines the V L E Form_ R R_tied class used by the e200 PowerPC target.
// [Req: SRS027]
class VLEForm_RR_tied<bits<8> opcode, string asmstr, InstrItinClass itin>
    : VLEForm_RR<opcode, (outs vlegprc:$RX), (ins vlegprc:$RXi, vlegprc:$RY),
                 asmstr, itin>,
      RegConstraint<"$RXi = $RX">;

// RR-form compares set CR0 (VLEPEM 2.3.1.1.1).
class VLEForm_RR_cmp<bits<8> opcode, string asmstr>
    : VLEForm_RR<opcode, (outs), (ins vlegprc:$RX, vlegprc:$RY), asmstr,
                 IIC_IntCompare> {
  let Defs = [CR0];
}

//===----------------------------------------------------------------------===//
// 16-bit control instructions (C form)
//===----------------------------------------------------------------------===//

let hasSideEffects = 1 in {
// SE_ILLEGAL is the 16-bit VLE C-form instruction se_illegal.
// VLEPEM Table B-3 lists C 0000 as se_illegal.
// The definition places that word in bits 0 through 15. The LK variants are not this row.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Table B-3
//     PDF p. 141
//     C 0000 se_illegal Illegal
//
// Applicability:
//   VLE 16-bit C form. Core availability is not restated on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-3 on PDF p. 141 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_illegal instruction.
// [Req: SRS019]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 141, Table B-3]
def SE_ILLEGAL : VLEForm_C<0x0000, "se_illegal", IIC_BrB>;
// SE_ISYNC is the 16-bit VLE C-form instruction se_isync.
// VLEPEM Table B-3 lists C 0001 as se_isync.
// The definition places that word in bits 0 through 15. The LK variants are not this row.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Table B-3
//     PDF p. 141
//     C 0001 se_isync Instruction Synchronize
//
// Applicability:
//   VLE 16-bit C form. Core availability is not restated on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-3 on PDF p. 141 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_isync instruction.
// [Req: SRS019]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 141, Table B-3]
def SE_ISYNC : VLEForm_C<0x0001, "se_isync", IIC_SprISYNC>;
// SE_SC is the 16-bit VLE C-form instruction se_sc.
// VLEPEM Table B-3 lists C 0002 as se_sc.
// The definition places that word in bits 0 through 15. The LK variants are not this row.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Table B-3
//     PDF p. 141
//     C 0002 se_sc System Call
//
// Applicability:
//   VLE 16-bit C form. Core availability is not restated on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-3 on PDF p. 141 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_sc instruction.
// [Req: SRS019]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 141, Table B-3]
def SE_SC : VLEForm_C<0x0002, "se_sc", IIC_SprSC>;

// SE_RFI is the 16-bit VLE C-form instruction se_rfi.
// VLEPEM Table B-3 lists C 0008 as se_rfi.
// The definition places that word in bits 0 through 15. The LK variants are not this row.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Table B-3
//     PDF p. 141
//     C 0008 se_rfi Return from Interrupt
//
// Applicability:
//   VLE 16-bit C form. Core availability is not restated on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-3 on PDF p. 141 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_rfi instruction.
// [Req: SRS019]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 141, Table B-3]
def SE_RFI : VLEForm_C<0x0008, "se_rfi", IIC_SprRFI>;
// SE_RFCI is the 16-bit VLE C-form instruction se_rfci.
// VLEPEM Table B-3 lists C 0009 as se_rfci.
// The definition places that word in bits 0 through 15. The LK variants are not this row.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Table B-3
//     PDF p. 141
//     C 0009 se_rfci Return From Critical Interrupt
//
// Applicability:
//   VLE 16-bit C form. Core availability is not restated on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-3 on PDF p. 141 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_rfci instruction.
// [Req: SRS019]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 141, Table B-3]
def SE_RFCI : VLEForm_C<0x0009, "se_rfci", IIC_SprRFI>;
// SE_RFDI is the 16-bit VLE C-form instruction se_rfdi.
// VLEPEM Table B-3 lists C 000A as se_rfdi.
// The definition places that word in bits 0 through 15. The LK variants are not this row.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Table B-3
//     PDF p. 141
//     C 000A se_rfdi Return From Debug Interrupt
//
// Applicability:
//   VLE 16-bit C form. Core availability is not restated on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-3 on PDF p. 141 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_rfdi instruction.
// [Req: SRS019]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 141, Table B-3]
def SE_RFDI : VLEForm_C<0x000A, "se_rfdi", IIC_SprRFI>;
// SE_RFMCI is the 16-bit VLE C-form instruction se_rfmci.
// VLEPEM Table B-3 lists C 000B as se_rfmci.
// The definition places that word in bits 0 through 15. The LK variants are not this row.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Table B-3
//     PDF p. 141
//     C 000B se_rfmci Return From Machine Check Interrupt
//
// Applicability:
//   VLE 16-bit C form. Core availability is not restated on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-3 on PDF p. 141 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_rfmci instruction.
// [Req: SRS019]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 141, Table B-3]
def SE_RFMCI : VLEForm_C<0x000B, "se_rfmci", IIC_SprRFI>;
}

// se_blr[l], se_bctr[l] (VLEPEM ch. 3; Table B-3: 0004, 0006). The LK bit is
// bit 15; with LK = 1, CIA + 2 is placed into the LR (VLEPEM 2.1.2).
let isBranch = 1, isIndirectBranch = 1, isTerminator = 1, isBarrier = 1,
    hasSideEffects = 0 in {
// se_blr is the 16-bit C-form word 0x0004.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-56 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
let isReturn = 1, Uses = [LR, RM] in
// SE_BLR is the 16-bit VLE C-form instruction se_blr.
// VLEPEM Table B-3 lists C 0004 as se_blr.
// The definition places that word in bits 0 through 15. The LK variants are not this row.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Table B-3
//     PDF p. 141
//     C 0004 se_blr Branch To Link Register
//
// Applicability:
//   VLE 16-bit C form. Core availability is not restated on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-3 on PDF p. 141 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_blr instruction.
// [Req: SRS019]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 141, Table B-3]
def SE_BLR : VLEForm_C<0x0004, "se_blr", IIC_BrB>;
// se_bctr is the 16-bit C-form word 0x0006.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-56 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
let Uses = [CTR] in
// SE_BCTR is the 16-bit VLE C-form instruction se_bctr.
// VLEPEM Table B-3 lists C 0006 as se_bctr.
// The definition places that word in bits 0 through 15. The LK variants are not this row.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Table B-3
//     PDF p. 141
//     C 0006 se_bctr Branch To Count Register
//
// Applicability:
//   VLE 16-bit C form. Core availability is not restated on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-3 on PDF p. 141 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_bctr instruction.
// [Req: SRS019]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 141, Table B-3]
def SE_BCTR : VLEForm_C<0x0006, "se_bctr", IIC_BrB>;
}
let isCall = 1, hasSideEffects = 0, Defs = [LR] in {
// se_blrl is se_blr with LK (bit 15) set, so it is the C-form word 0x0005.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-56 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
let Uses = [LR, RM] in
// SE_BLRL is the VLE instruction se_blrl.
// PDF p. 49 shows bits 0 through 14 as 000000000000010 and bit 15 as LK. LK = 1 is the word 0x0005.
// The definition uses that encoding. Operand fields other than the record or link bit are not in this sentence.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction diagram
//     PDF p. 49
//     se_blrl
//
// Applicability:
//   VLE instruction se_blrl. Core availability is not on this page.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The diagram on PDF p. 49 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_blrl instruction.
// [Req: SRS019]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 49, instruction diagram]
def SE_BLRL : VLEForm_C<0x0005, "se_blrl", IIC_BrB>;
// se_bctrl is se_bctr with LK (bit 15) set, so it is the C-form word 0x0007.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-56 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
let Uses = [CTR, RM] in
// SE_BCTRL is the VLE instruction se_bctrl.
// PDF p. 47 shows bits 0 through 14 as 000000000000011 and bit 15 as LK. LK = 1 is the word 0x0007.
// The definition uses that encoding. Operand fields other than the record or link bit are not in this sentence.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction diagram
//     PDF p. 47
//     se_bctrl
//
// Applicability:
//   VLE instruction se_bctrl. Core availability is not on this page.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The diagram on PDF p. 47 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_bctrl instruction.
// [Req: SRS019]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 47, instruction diagram]
def SE_BCTRL : VLEForm_C<0x0007, "se_bctrl", IIC_BrB>;
}

//===----------------------------------------------------------------------===//
// 16-bit monadic instructions (R form)
//===----------------------------------------------------------------------===//

let hasSideEffects = 0 in {
// SE_NOT is the VLE instruction se_not.
// VLEPEM lists it as R_tied with opcode column 0x0020.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 134
//     se_not 0x0020
//
// Applicability:
//   VLE short form R_tied. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 134 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_not instruction.
// SE_NOT is the VLE instruction se_not.
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 134, Table B-2]
def SE_NOT : VLEForm_R_tied<0x002, "se_not $RX", IIC_IntSimple>;
// SE_NEG is the VLE instruction se_neg.
// VLEPEM lists it as R_tied with opcode column 0x0030.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 134
//     se_neg 0x0030
//
// Applicability:
//   VLE short form R_tied. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 134 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_neg instruction.
// SE_NEG is the VLE instruction se_neg.
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 134, Table B-2]
def SE_NEG : VLEForm_R_tied<0x003, "se_neg $RX", IIC_IntSimple>;

// SE_EXTZB is the VLE instruction se_extzb.
// VLEPEM lists it as R_tied with opcode column 0x00C0.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 133
//     se_extzb 0x00C0
//
// Applicability:
//   VLE short form R_tied. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 133 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_extzb instruction.
// SE_EXTZB is the VLE instruction se_extzb.
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 133, Table B-2]
def SE_EXTZB : VLEForm_R_tied<0x00C, "se_extzb $RX", IIC_IntSimple>;
// SE_EXTSB is the VLE instruction se_extsb.
// VLEPEM lists it as R_tied with opcode column 0x00D0.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 133
//     se_extsb 0x00D0
//
// Applicability:
//   VLE short form R_tied. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 133 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_extsb instruction.
// SE_EXTSB is the VLE instruction se_extsb.
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 133, Table B-2]
def SE_EXTSB : VLEForm_R_tied<0x00D, "se_extsb $RX", IIC_IntSimple>;
// SE_EXTZH is the VLE instruction se_extzh.
// VLEPEM lists it as R_tied with opcode column 0x00E0.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 133
//     se_extzh 0x00E0
//
// Applicability:
//   VLE short form R_tied. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 133 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_extzh instruction.
// SE_EXTZH is the VLE instruction se_extzh.
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 133, Table B-2]
def SE_EXTZH : VLEForm_R_tied<0x00E, "se_extzh $RX", IIC_IntSimple>;
// SE_EXTSH is the VLE instruction se_extsh.
// VLEPEM lists it as R_tied with opcode column 0x00F0.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 133
//     se_extsh 0x00F0
//
// Applicability:
//   VLE short form R_tied. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 133 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_extsh instruction.
// SE_EXTSH is the VLE instruction se_extsh.
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 133, Table B-2]
def SE_EXTSH : VLEForm_R_tied<0x00F, "se_extsh $RX", IIC_IntSimple>;

// se_mflr, se_mtlr, se_mfctr, se_mtctr (VLEPEM ch. 3; Table B-3: 0080-00B0).
// se_mflr is the R form 0x0080 with RX in bits 12:15.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-56 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
let Uses = [LR] in
// SE_MFLR is the VLE instruction se_mflr.
// VLEPEM lists it as R with opcode column 0x0080.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 134
//     se_mflr 0x0080
//
// Applicability:
//   VLE short form R. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 134 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_mflr instruction.
// [Req: SRS019]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 134, Table B-2]
def SE_MFLR : VLEForm_R<0x008, (outs vlegprc:$RX), (ins), "se_mflr $RX",
                        IIC_SprMFSPR>;
// se_mtlr is the R form 0x0090 with RX in bits 12:15.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-56 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
let Defs = [LR] in
// SE_MTLR is the VLE instruction se_mtlr.
// VLEPEM lists it as R with opcode column 0x0090.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 134
//     se_mtlr 0x0090
//
// Applicability:
//   VLE short form R. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 134 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_mtlr instruction.
// [Req: SRS019]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 134, Table B-2]
def SE_MTLR : VLEForm_R<0x009, (outs), (ins vlegprc:$RX), "se_mtlr $RX",
                        IIC_SprMTSPR>;
// se_mfctr is the R form 0x00A0 with RX in bits 12:15.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-56 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
let Uses = [CTR] in
// SE_MFCTR is the VLE instruction se_mfctr.
// VLEPEM lists it as R with opcode column 0x00A0.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 134
//     se_mfctr 0x00A0
//
// Applicability:
//   VLE short form R. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 134 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_mfctr instruction.
// [Req: SRS019]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 134, Table B-2]
def SE_MFCTR : VLEForm_R<0x00A, (outs vlegprc:$RX), (ins), "se_mfctr $RX",
                         IIC_SprMFSPR>;
// se_mtctr is the R form 0x00B0 with RX in bits 12:15.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-56 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
let Defs = [CTR] in
// SE_MTCTR is the VLE instruction se_mtctr.
// VLEPEM lists it as R with opcode column 0x00B0.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 134
//     se_mtctr 0x00B0
//
// Applicability:
//   VLE short form R. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 134 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_mtctr instruction.
// [Req: SRS019]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 134, Table B-2]
def SE_MTCTR : VLEForm_R<0x00B, (outs), (ins vlegprc:$RX), "se_mtctr $RX",
                         IIC_SprMTSPR>;
}

//===----------------------------------------------------------------------===//
// 16-bit dyadic instructions (RR form)
//===----------------------------------------------------------------------===//

let hasSideEffects = 0 in {
// SE_MR is the VLE instruction se_mr.
// VLEPEM lists it as RR with opcode column 0x0100.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 134
//     se_mr 0x0100
//
// Applicability:
//   VLE short form RR. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 134 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_mr instruction.
// [Req: SRS019]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 134, Table B-2]
def SE_MR : VLEForm_RR<0x01, (outs vlegprc:$RX), (ins vlegprc:$RY),
                       "se_mr $RX, $RY", IIC_IntSimple>;
// SE_MTAR is the VLE instruction se_mtar.
// VLEPEM lists it as RR with opcode column 0x0200.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 134
//     se_mtar 0x0200
//
// Applicability:
//   VLE short form RR. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 134 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_mtar instruction.
// [Req: SRS019]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 134, Table B-2]
def SE_MTAR : VLEForm_RR<0x02, (outs vlealtgprc:$RX), (ins vlegprc:$RY),
                         "se_mtar $RX, $RY", IIC_IntSimple>;
// SE_MFAR is the VLE instruction se_mfar.
// VLEPEM lists it as RR with opcode column 0x0300.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 134
//     se_mfar 0x0300
//
// Applicability:
//   VLE short form RR. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 134 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_mfar instruction.
// [Req: SRS019]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 134, Table B-2]
def SE_MFAR : VLEForm_RR<0x03, (outs vlegprc:$RX), (ins vlealtgprc:$RY),
                         "se_mfar $RX, $RY", IIC_IntSimple>;

// SE_ADD is the VLE instruction se_add.
// VLEPEM lists it as RR_tied with opcode column 0x0400.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 133
//     se_add 0x0400
//
// Applicability:
//   VLE short form RR_tied. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 133 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_add instruction.
// [Req: SRS019]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 133, Table B-2]
def SE_ADD : VLEForm_RR_tied<0x04, "se_add $RX, $RY", IIC_IntSimple>;
// SE_MULLW is the VLE instruction se_mullw.
// VLEPEM lists it as RR_tied with opcode column 0x0500.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 134
//     se_mullw 0x0500
//
// Applicability:
//   VLE short form RR_tied. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 134 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_mullw instruction.
// [Req: SRS019]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 134, Table B-2]
def SE_MULLW : VLEForm_RR_tied<0x05, "se_mullw $RX, $RY", IIC_IntMulHW>;
// SE_SUB is the VLE instruction se_sub.
// VLEPEM lists it as RR_tied with opcode column 0x0600.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 134
//     se_sub 0x0600
//
// Applicability:
//   VLE short form RR_tied. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 134 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_sub instruction.
// [Req: SRS019]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 134, Table B-2]
def SE_SUB : VLEForm_RR_tied<0x06, "se_sub $RX, $RY", IIC_IntGeneral>;
// SE_SUBF is the VLE instruction se_subf.
// VLEPEM lists it as RR_tied with opcode column 0x0700.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 134
//     se_subf 0x0700
//
// Applicability:
//   VLE short form RR_tied. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 134 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_subf instruction.
// [Req: SRS019]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 134, Table B-2]
def SE_SUBF : VLEForm_RR_tied<0x07, "se_subf $RX, $RY", IIC_IntGeneral>;

// SE_CMP is the VLE instruction se_cmp.
// VLEPEM lists it as RR_cmp with opcode column 0x0C00.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 133
//     se_cmp 0x0C00
//
// Applicability:
//   VLE short form RR_cmp. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 133 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_cmp instruction.
// [Req: SRS019]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 133, Table B-2]
def SE_CMP : VLEForm_RR_cmp<0x0C, "se_cmp $RX, $RY">;
// SE_CMPL is the VLE instruction se_cmpl.
// VLEPEM lists it as RR_cmp with opcode column 0x0D00.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 133
//     se_cmpl 0x0D00
//
// Applicability:
//   VLE short form RR_cmp. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 133 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_cmpl instruction.
// [Req: SRS019]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 133, Table B-2]
def SE_CMPL : VLEForm_RR_cmp<0x0D, "se_cmpl $RX, $RY">;
// SE_CMPH is the VLE instruction se_cmph.
// VLEPEM lists it as RR_cmp with opcode column 0x0E00.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 133
//     se_cmph 0x0E00
//
// Applicability:
//   VLE short form RR_cmp. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 133 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_cmph instruction.
// [Req: SRS019]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 133, Table B-2]
def SE_CMPH : VLEForm_RR_cmp<0x0E, "se_cmph $RX, $RY">;
// SE_CMPHL is the VLE instruction se_cmphl.
// VLEPEM lists it as RR_cmp with opcode column 0x0F00.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 133
//     se_cmphl 0x0F00
//
// Applicability:
//   VLE short form RR_cmp. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 133 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_cmphl instruction.
// [Req: SRS019]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 133, Table B-2]
def SE_CMPHL : VLEForm_RR_cmp<0x0F, "se_cmphl $RX, $RY">;

// SE_SRW is the VLE instruction se_srw.
// VLEPEM lists it as RR_tied with opcode column 0x4000.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 134
//     se_srw 0x4000
//
// Applicability:
//   VLE short form RR_tied. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 134 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_srw instruction.
// [Req: SRS019]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 134, Table B-2]
def SE_SRW : VLEForm_RR_tied<0x40, "se_srw $RX, $RY", IIC_IntGeneral>;
// se_sraw is the RR form 0x4100 with RY in bits 8:11 and RX in bits 12:15.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-57 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
let Defs = [CARRY] in
// SE_SRAW is the VLE instruction se_sraw.
// VLEPEM lists it as RR_tied with opcode column 0x4100.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 134
//     se_sraw 0x4100
//
// Applicability:
//   VLE short form RR_tied. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 134 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_sraw instruction.
// [Req: SRS019]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 134, Table B-2]
def SE_SRAW : VLEForm_RR_tied<0x41, "se_sraw $RX, $RY", IIC_IntShift>;
// SE_SLW is the VLE instruction se_slw.
// VLEPEM lists it as RR_tied with opcode column 0x4200.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 134
//     se_slw 0x4200
//
// Applicability:
//   VLE short form RR_tied. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 134 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_slw instruction.
// [Req: SRS019]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 134, Table B-2]
def SE_SLW : VLEForm_RR_tied<0x42, "se_slw $RX, $RY", IIC_IntGeneral>;

// SE_OR is the VLE instruction se_or.
// VLEPEM lists it as RR_tied with opcode column 0x4400.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 134
//     se_or 0x4400
//
// Applicability:
//   VLE short form RR_tied. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 134 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_or instruction.
// [Req: SRS019]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 134, Table B-2]
def SE_OR : VLEForm_RR_tied<0x44, "se_or $RX, $RY", IIC_IntSimple>;
// SE_ANDC is the VLE instruction se_andc.
// VLEPEM lists it as RR_tied with opcode column 0x4500.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 133
//     se_andc 0x4500
//
// Applicability:
//   VLE short form RR_tied. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 133 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_andc instruction.
// [Req: SRS019]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 133, Table B-2]
def SE_ANDC : VLEForm_RR_tied<0x45, "se_andc $RX, $RY", IIC_IntGeneral>;
// SE_AND is the VLE instruction se_and.
// VLEPEM lists it as RR_tied with opcode column 0x4600.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 133
//     se_and 0x4600
//
// Applicability:
//   VLE short form RR_tied. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 133 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_and instruction.
// [Req: SRS019]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 133, Table B-2]
def SE_AND : VLEForm_RR_tied<0x46, "se_and $RX, $RY", IIC_IntGeneral>;
// se_and. is se_and with Rc (bit 7) set, so it is the RR form 0x4700.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-55 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
let Defs = [CR0] in
// SE_AND_rec is the VLE instruction se_and..
// PDF p. 42 shows bits 0 through 6 as 0100011 and bit 7 as Rc. Rc = 1 is opcode 0x47.
// The definition uses that encoding. Operand fields other than the record or link bit are not in this sentence.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction diagram
//     PDF p. 42
//     se_and.
//
// Applicability:
//   VLE instruction se_and.. Core availability is not on this page.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The diagram on PDF p. 42 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_and. instruction.
// [Req: SRS019]
// [Req: SRS028]
def SE_AND_rec : VLEForm_RR_tied<0x47, "se_and. $RX, $RY", IIC_IntGeneral>;
}

// BD8 form (VLEPEM A.2.2, Figure A-1) for se_bc: OPCD 0:4, BO16 5, BI16 6:7,
// BD8 8:15.
// Defines the V L E Form_ B D8_bc class used by the e200 PowerPC target.
// [Req: SRS027]
class VLEForm_BD8_bc<dag OOL, dag IOL, string asmstr>
    : VLEI16<OOL, IOL, asmstr, IIC_BrB> {
  bits<1> BO16;
  bits<2> BI16;
  bits<8> BD8;

  let Inst{0...4} = 0b11100;
  let Inst{5} = BO16;
  let Inst{6...7} = BI16;
  let Inst{8...15} = BD8;
}

// BD8 form for se_b[l]: OPCD 0:5, XO 6, LK 7, BD8 8:15.
class VLEForm_BD8_b<bit lk, dag OOL, dag IOL, string asmstr>
    : VLEI16<OOL, IOL, asmstr, IIC_BrB> {
  bits<8> BD8;

  let Inst{0...6} = 0b1110100;
  let Inst{7} = lk;
  let Inst{8...15} = BD8;
}

//===----------------------------------------------------------------------===//
// 16-bit immediate operands
//===----------------------------------------------------------------------===//

// OIM5 (VLEPEM Table 3-2): an immediate in the range 1-32, encoded as 0-31.
// Defines the VLE isVLEOImm5 instruction.
// [Req: SRS027]
def PPCVLEOImm5AsmOperand : ImmediateAsmOperand<"isVLEOImm5">;
// vleoimm5 is an assembler operand.
// It describes an operand field or a memory operand for the assembler.
// It does not define an instruction opcode.
//
// Requirements:
//   N/A - Internal LLVM implementation detail.
//
// References:
//   None.
//
// Applicability:
//   Internal operand description.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   N/A
//
// Verification:
//   The definition was read. No architectural page is claimed. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE printUImmOperand instruction.
// [Req: SRS027]
def vleoimm5 : Operand<i32> {
  let PrintMethod = "printUImmOperand<6>";
  let EncoderMethod = "getVLEOImm5Encoding";
  let DecoderMethod = "decodeVLEOImm5Operand";
  let ParserMatchClass = PPCVLEOImm5AsmOperand;
  let OperandType = "OPERAND_IMMEDIATE";
}

// SD4 (VLEPEM Table 3-2): a 4-bit unsigned displacement, scaled by the size of
// the access (byte, halfword or word) and added to GPR(RX). RX = 0 is not a
// special case (VLEPEM Table 2-1).
// Defines the VLE PPC instruction.
// [Req: SRS027]
class VLEDispSD4<string name, int shift> : Operand<iPTR> {
  let ParserMatchClass = !cast<AsmOperandClass>("PPC" # name # "Operand");
  let EncoderMethod = "getVLEDispSD4Encoding<" # shift # ">";
  let DecoderMethod = "decodeVLEDispSD4Operand<" # shift # ">";
}
// PPCDispSD4BOperand is an assembler operand.
// It describes an operand field or a memory operand for the assembler.
// It does not define an instruction opcode.
//
// Requirements:
//   N/A - Internal LLVM implementation detail.
//
// References:
//   None.
//
// Applicability:
//   Internal operand description.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   N/A
//
// Verification:
//   The definition was read. No architectural page is claimed. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE DispSD4B instruction.
// [Req: SRS027]
def PPCDispSD4BOperand : AsmOperandClass {
  let Name = "DispSD4B"; let PredicateMethod = "isUImm<4>";
  let RenderMethod = "addImmOperands";
}
// PPCDispSD4HOperand is an assembler operand.
// It describes an operand field or a memory operand for the assembler.
// It does not define an instruction opcode.
//
// Requirements:
//   N/A - Internal LLVM implementation detail.
//
// References:
//   None.
//
// Applicability:
//   Internal operand description.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   N/A
//
// Verification:
//   The definition was read. No architectural page is claimed. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE DispSD4H instruction.
// [Req: SRS027]
def PPCDispSD4HOperand : AsmOperandClass {
  let Name = "DispSD4H"; let PredicateMethod = "isU5ImmX2";
  let RenderMethod = "addImmOperands";
}
// PPCDispSD4WOperand is an assembler operand.
// It describes an operand field or a memory operand for the assembler.
// It does not define an instruction opcode.
//
// Requirements:
//   N/A - Internal LLVM implementation detail.
//
// References:
//   None.
//
// Applicability:
//   Internal operand description.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   N/A
//
// Verification:
//   The definition was read. No architectural page is claimed. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE DispSD4W instruction.
// [Req: SRS027]
def PPCDispSD4WOperand : AsmOperandClass {
  let Name = "DispSD4W"; let PredicateMethod = "isU6ImmX4";
  let RenderMethod = "addImmOperands";
}
// dispSD4B is an assembler operand.
// It describes an operand field or a memory operand for the assembler.
// It does not define an instruction opcode.
//
// Requirements:
//   N/A - Internal LLVM implementation detail.
//
// References:
//   None.
//
// Applicability:
//   Internal operand description.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   N/A
//
// Verification:
//   The definition was read. No architectural page is claimed. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE DispSD4B instruction.
// [Req: SRS027]
def dispSD4B : VLEDispSD4<"DispSD4B", 0>;
// dispSD4H is an assembler operand.
// It describes an operand field or a memory operand for the assembler.
// It does not define an instruction opcode.
//
// Requirements:
//   N/A - Internal LLVM implementation detail.
//
// References:
//   None.
//
// Applicability:
//   Internal operand description.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   N/A
//
// Verification:
//   The definition was read. No architectural page is claimed. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE DispSD4H instruction.
// [Req: SRS027]
def dispSD4H : VLEDispSD4<"DispSD4H", 1>;
// dispSD4W is an assembler operand.
// It describes an operand field or a memory operand for the assembler.
// It does not define an instruction opcode.
//
// Requirements:
//   N/A - Internal LLVM implementation detail.
//
// References:
//   None.
//
// Applicability:
//   Internal operand description.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   N/A
//
// Verification:
//   The definition was read. No architectural page is claimed. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE DispSD4W instruction.
// [Req: SRS027]
def dispSD4W : VLEDispSD4<"DispSD4W", 2>;

// Defines the VLE printMemRegImm instruction.
// [Req: SRS027]
class VLEMemSD4<Operand disp> : Operand<iPTR> {
  let PrintMethod = "printMemRegImm";
  let MIOperandInfo = (ops disp:$imm, vlegprc:$reg);
  let OperandType = "OPERAND_MEMORY";
}
// vlememsd4b is an assembler operand.
// It describes an operand field or a memory operand for the assembler.
// It does not define an instruction opcode.
//
// Requirements:
//   N/A - Internal LLVM implementation detail.
//
// References:
//   None.
//
// Applicability:
//   Internal operand description.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   N/A
//
// Verification:
//   The definition was read. No architectural page is claimed. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// It describes an operand field or a memory operand for the assembler.
// [Req: SRS027]
def vlememsd4b : VLEMemSD4<dispSD4B>;
// vlememsd4h is an assembler operand.
// It describes an operand field or a memory operand for the assembler.
// It does not define an instruction opcode.
//
// Requirements:
//   N/A - Internal LLVM implementation detail.
//
// References:
//   None.
//
// Applicability:
//   Internal operand description.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   N/A
//
// Verification:
//   The definition was read. No architectural page is claimed. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// It describes an operand field or a memory operand for the assembler.
// [Req: SRS027]
def vlememsd4h : VLEMemSD4<dispSD4H>;
// vlememsd4w is an assembler operand.
// It describes an operand field or a memory operand for the assembler.
// It does not define an instruction opcode.
//
// Requirements:
//   N/A - Internal LLVM implementation detail.
//
// References:
//   None.
//
// Applicability:
//   Internal operand description.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   N/A
//
// Verification:
//   The definition was read. No architectural page is claimed. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// It describes an operand field or a memory operand for the assembler.
// [Req: SRS027]
def vlememsd4w : VLEMemSD4<dispSD4W>;

//===----------------------------------------------------------------------===//
// 16-bit immediate formats
//===----------------------------------------------------------------------===//

// IM5 form (VLEPEM A.4, Figure A-3): OPCD 0:5, XO 6, UI5 7:11, RX 12:15.
class VLEForm_IM5<bits<7> opcode, dag OOL, dag IOL, string asmstr,
                  InstrItinClass itin>
    : VLEI16<OOL, IOL, asmstr, itin> {
  bits<5> UI5;
  bits<4> RX;

  let Inst{0...6} = opcode;
  let Inst{7...11} = UI5;
  let Inst{12...15} = RX;
}

// IM5 form with RX as both source and destination.
class VLEForm_IM5_tied<bits<7> opcode, string asmstr, InstrItinClass itin>
    : VLEForm_IM5<opcode, (outs vlegprc:$RX), (ins vlegprc:$RXi, u5imm:$UI5),
                  asmstr, itin>,
      RegConstraint<"$RXi = $RX">;

// OIM5 form (VLEPEM A.5, Figure A-4): OPCD 0:5, XO or Rc 6, OIM5 7:11,
// RX 12:15.
// Defines the V L E Form_ O I M5 class used by the e200 PowerPC target.
// [Req: SRS027]
class VLEForm_OIM5<bits<7> opcode, dag OOL, dag IOL, string asmstr,
                   InstrItinClass itin>
    : VLEI16<OOL, IOL, asmstr, itin> {
  bits<5> OIM5;
  bits<4> RX;

  let Inst{0...6} = opcode;
  let Inst{7...11} = OIM5;
  let Inst{12...15} = RX;
}

// Defines the V L E Form_ O I M5_tied class used by the e200 PowerPC target.
// [Req: SRS027]
class VLEForm_OIM5_tied<bits<7> opcode, string asmstr, InstrItinClass itin>
    : VLEForm_OIM5<opcode, (outs vlegprc:$RX),
                   (ins vlegprc:$RXi, vleoimm5:$OIM5), asmstr, itin>,
      RegConstraint<"$RXi = $RX">;

// IM7 form (VLEPEM A.6, Figure A-5; Table A-1): OPCD 0:4, UI7 5:11, RX 12:15.
class VLEForm_IM7<bits<5> opcode, dag OOL, dag IOL, string asmstr,
                  InstrItinClass itin>
    : VLEI16<OOL, IOL, asmstr, itin> {
  bits<7> UI7;
  bits<4> RX;

  let Inst{0...4} = opcode;
  let Inst{5...11} = UI7;
  let Inst{12...15} = RX;
}

// SD4 form (VLEPEM A.9, Figure A-8): OPCD 0:3, SD4 4:7, RZ 8:11, RX 12:15.
class VLEForm_SD4<bits<4> opcode, dag OOL, dag IOL, string asmstr,
                  InstrItinClass itin>
    : VLEI16<OOL, IOL, asmstr, itin> {
  bits<4> SD4;
  bits<4> RZ;
  bits<4> RX;

  let Inst{0...3} = opcode;
  let Inst{4...7} = SD4;
  let Inst{8...11} = RZ;
  let Inst{12...15} = RX;
}

// Defines the V L E Form_ S D4_load class used by the e200 PowerPC target.
// [Req: SRS027]
class VLEForm_SD4_load<bits<4> opcode, Operand mem, string asmstr,
                       InstrItinClass itin>
    : VLEForm_SD4<opcode, (outs vlegprc:$RZ), (ins (mem $SD4, $RX):$addr),
                  asmstr, itin>, MemriOp {
  let mayLoad = 1;
}

// Defines the V L E Form_ S D4_store class used by the e200 PowerPC target.
// [Req: SRS027]
class VLEForm_SD4_store<bits<4> opcode, Operand mem, string asmstr,
                        InstrItinClass itin>
    : VLEForm_SD4<opcode, (outs), (ins vlegprc:$RZ, (mem $SD4, $RX):$addr),
                  asmstr, itin>, MemriOp {
  let mayStore = 1;
}

//===----------------------------------------------------------------------===//
// 16-bit register and immediate instructions (OIM5, IM5 and IM7 forms)
//===----------------------------------------------------------------------===//

let hasSideEffects = 0 in {
// SE_ADDI is the VLE instruction se_addi.
// VLEPEM lists it as OIM5_tied with opcode column 0x2000.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 133
//     se_addi 0x2000
//
// Applicability:
//   VLE short form OIM5_tied. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 133 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_addi instruction.
// [Req: SRS019]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 133, Table B-2]
def SE_ADDI : VLEForm_OIM5_tied<0x10, "se_addi $RX, $OIM5", IIC_IntSimple>;
// se_cmpli is the OIM5 form 0x2200 with OIM5 in bits 7:11 and RX in bits 12:15.
// OIM5 holds the immediate minus one, so it covers 1 to 32.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-56 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
let Defs = [CR0] in
// SE_CMPLI is the VLE instruction se_cmpli.
// VLEPEM lists it as OIM5 with opcode column 0x2200.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 133
//     se_cmpli 0x2200
//
// Applicability:
//   VLE short form OIM5. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 133 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_cmpli instruction.
// [Req: SRS019]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 133, Table B-2]
def SE_CMPLI : VLEForm_OIM5<0x11, (outs), (ins vlegprc:$RX, vleoimm5:$OIM5),
                            "se_cmpli $RX, $OIM5", IIC_IntCompare>;
// SE_SUBI is the VLE instruction se_subi.
// VLEPEM lists it as OIM5_tied with opcode column 0x2400.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 135
//     se_subi 0x2400
//
// Applicability:
//   VLE short form OIM5_tied. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 135 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_subi instruction.
// [Req: SRS019]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 135, Table B-2]
def SE_SUBI : VLEForm_OIM5_tied<0x12, "se_subi $RX, $OIM5", IIC_IntGeneral>;
// se_subi. is se_subi with Rc (bit 6) set, so it is the OIM5 form 0x2600. OIM5
// holds the immediate minus one.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-57 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
let Defs = [CR0] in
// SE_SUBI_rec is the VLE instruction se_subi..
// PDF p. 106 shows bits 0 through 5 as 001001 and bit 6 as Rc. Rc = 1 is opcode 0x13.
// The definition uses that encoding. Operand fields other than the record or link bit are not in this sentence.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction diagram
//     PDF p. 106
//     se_subi.
//
// Applicability:
//   VLE instruction se_subi.. Core availability is not on this page.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The diagram on PDF p. 106 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_subi. instruction.
// [Req: SRS019]
// [Req: SRS028]
def SE_SUBI_rec : VLEForm_OIM5_tied<0x13, "se_subi. $RX, $OIM5",
                                    IIC_IntGeneral>;

// se_cmpi, se_bmaski, se_andi (VLEPEM ch. 3; Table B-3: 2A00, 2C00, 2E00).
// se_cmpi is the IM5 form 0x2A00 with UI5 in bits 7:11 and RX in bits 12:15.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-56 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
let Defs = [CR0] in
// SE_CMPI is the VLE instruction se_cmpi.
// VLEPEM lists it as IM5 with opcode column 0x2A00.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 133
//     se_cmpi 0x2A00
//
// Applicability:
//   VLE short form IM5. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 133 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_cmpi instruction.
// [Req: SRS019]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 133, Table B-2]
def SE_CMPI : VLEForm_IM5<0x15, (outs), (ins vlegprc:$RX, u5imm:$UI5),
                          "se_cmpi $RX, $UI5", IIC_IntCompare>;
// SE_BMASKI is the VLE instruction se_bmaski.
// VLEPEM lists it as IM5 with opcode column 0x2C00.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 133
//     se_bmaski 0x2C00
//
// Applicability:
//   VLE short form IM5. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 133 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_bmaski instruction.
// [Req: SRS019]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 133, Table B-2]
def SE_BMASKI : VLEForm_IM5<0x16, (outs vlegprc:$RX), (ins u5imm:$UI5),
                            "se_bmaski $RX, $UI5", IIC_IntSimple>;
// SE_ANDI is the VLE instruction se_andi.
// VLEPEM lists it as IM5_tied with opcode column 0x2E00.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 133
//     se_andi 0x2E00
//
// Applicability:
//   VLE short form IM5_tied. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 133 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_andi instruction.
// [Req: SRS019]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 133, Table B-2]
def SE_ANDI : VLEForm_IM5_tied<0x17, "se_andi $RX, $UI5", IIC_IntSimple>;

// SE_BCLRI is the VLE instruction se_bclri.
// VLEPEM lists it as IM5_tied with opcode column 0x6000.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 133
//     se_bclri 0x6000
//
// Applicability:
//   VLE short form IM5_tied. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 133 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_bclri instruction.
// [Req: SRS019]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 133, Table B-2]
def SE_BCLRI : VLEForm_IM5_tied<0x30, "se_bclri $RX, $UI5", IIC_IntSimple>;
// SE_BGENI is the VLE instruction se_bgeni.
// VLEPEM lists it as IM5 with opcode column 0x6200.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 133
//     se_bgeni 0x6200
//
// Applicability:
//   VLE short form IM5. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 133 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_bgeni instruction.
// [Req: SRS019]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 133, Table B-2]
def SE_BGENI : VLEForm_IM5<0x31, (outs vlegprc:$RX), (ins u5imm:$UI5),
                           "se_bgeni $RX, $UI5", IIC_IntSimple>;
// SE_BSETI is the VLE instruction se_bseti.
// VLEPEM lists it as IM5_tied with opcode column 0x6400.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 133
//     se_bseti 0x6400
//
// Applicability:
//   VLE short form IM5_tied. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 133 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_bseti instruction.
// [Req: SRS019]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 133, Table B-2]
def SE_BSETI : VLEForm_IM5_tied<0x32, "se_bseti $RX, $UI5", IIC_IntSimple>;
// se_btsti is the IM5 form 0x6600 with UI5 in bits 7:11 and RX in bits 12:15.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-56 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
let Defs = [CR0] in
// SE_BTSTI is the VLE instruction se_btsti.
// VLEPEM lists it as IM5 with opcode column 0x6600.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 133
//     se_btsti 0x6600
//
// Applicability:
//   VLE short form IM5. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 133 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_btsti instruction.
// [Req: SRS019]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 133, Table B-2]
def SE_BTSTI : VLEForm_IM5<0x33, (outs), (ins vlegprc:$RX, u5imm:$UI5),
                           "se_btsti $RX, $UI5", IIC_IntCompare>;

// SE_SRWI is the VLE instruction se_srwi.
// VLEPEM lists it as IM5_tied with opcode column 0x6800.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 134
//     se_srwi 0x6800
//
// Applicability:
//   VLE short form IM5_tied. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 134 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_srwi instruction.
// [Req: SRS019]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 134, Table B-2]
def SE_SRWI : VLEForm_IM5_tied<0x34, "se_srwi $RX, $UI5", IIC_IntSimple>;
// se_srawi is the IM5 form 0x6A00 with UI5 in bits 7:11 and RX in bits 12:15.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-57 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
let Defs = [CARRY] in
// SE_SRAWI is the VLE instruction se_srawi.
// VLEPEM lists it as IM5_tied with opcode column 0x6A00.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 134
//     se_srawi 0x6A00
//
// Applicability:
//   VLE short form IM5_tied. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 134 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_srawi instruction.
// [Req: SRS019]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 134, Table B-2]
def SE_SRAWI : VLEForm_IM5_tied<0x35, "se_srawi $RX, $UI5", IIC_IntShift>;
// SE_SLWI is the VLE instruction se_slwi.
// VLEPEM lists it as IM5_tied with opcode column 0x6C00.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 134
//     se_slwi 0x6C00
//
// Applicability:
//   VLE short form IM5_tied. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 134 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_slwi instruction.
// [Req: SRS019]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 134, Table B-2]
def SE_SLWI : VLEForm_IM5_tied<0x36, "se_slwi $RX, $UI5", IIC_IntSimple>;

// se_li is the IM7 form 0x4800 with UI7 in bits 5:11 and RX in bits 12:15.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-56 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
let isReMaterializable = 1, isAsCheapAsAMove = 1, isMoveImm = 1 in
// SE_LI is the VLE instruction se_li.
// VLEPEM lists it as IM7 with opcode column 0x4800.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 134
//     se_li 0x4800
//
// Applicability:
//   VLE short form IM7. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 134 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_li instruction.
// [Req: SRS019]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 134, Table B-2]
def SE_LI : VLEForm_IM7<0x09, (outs vlegprc:$RX), (ins u7imm:$UI7),
                        "se_li $RX, $UI7", IIC_IntSimple>;
}

//===----------------------------------------------------------------------===//
// 16-bit loads and stores (SD4 form)
//===----------------------------------------------------------------------===//

// se_lbz, se_stb, se_lhz, se_sth, se_lwz, se_stw (VLEPEM ch. 3; Table B-3:
// 8000-D000).
let hasSideEffects = 0 in {
// SE_LBZ is the VLE instruction se_lbz.
// VLEPEM lists it as SD4_load with opcode column 0x8000.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 134
//     se_lbz 0x8000
//
// Applicability:
//   VLE short form SD4_load. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 134 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_lbz instruction.
// [Req: SRS019]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 134, Table B-2]
def SE_LBZ : VLEForm_SD4_load<0x8, vlememsd4b, "se_lbz $RZ, $addr",
                              IIC_LdStLoad>;
// SE_STB is the VLE instruction se_stb.
// VLEPEM lists it as SD4_store with opcode column 0x9000.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 134
//     se_stb 0x9000
//
// Applicability:
//   VLE short form SD4_store. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 134 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_stb instruction.
// [Req: SRS019]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 134, Table B-2]
def SE_STB : VLEForm_SD4_store<0x9, vlememsd4b, "se_stb $RZ, $addr",
                               IIC_LdStStore>;
// SE_LHZ is the VLE instruction se_lhz.
// VLEPEM lists it as SD4_load with opcode column 0xA000.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 134
//     se_lhz 0xA000
//
// Applicability:
//   VLE short form SD4_load. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 134 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_lhz instruction.
// [Req: SRS019]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 134, Table B-2]
def SE_LHZ : VLEForm_SD4_load<0xA, vlememsd4h, "se_lhz $RZ, $addr",
                              IIC_LdStLoad>;
// SE_STH is the VLE instruction se_sth.
// VLEPEM lists it as SD4_store with opcode column 0xB000.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 134
//     se_sth 0xB000
//
// Applicability:
//   VLE short form SD4_store. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 134 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_sth instruction.
// [Req: SRS019]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 134, Table B-2]
def SE_STH : VLEForm_SD4_store<0xB, vlememsd4h, "se_sth $RZ, $addr",
                               IIC_LdStStore>;
// SE_LWZ is the VLE instruction se_lwz.
// VLEPEM lists it as SD4_load with opcode column 0xC000.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 134
//     se_lwz 0xC000
//
// Applicability:
//   VLE short form SD4_load. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 134 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_lwz instruction.
// [Req: SRS019]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 134, Table B-2]
def SE_LWZ : VLEForm_SD4_load<0xC, vlememsd4w, "se_lwz $RZ, $addr",
                              IIC_LdStLoad>;
// SE_STW is the VLE instruction se_stw.
// VLEPEM lists it as SD4_store with opcode column 0xD000.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 134
//     se_stw 0xD000
//
// Applicability:
//   VLE short form SD4_store. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 134 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_stw instruction.
// [Req: SRS019]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 134, Table B-2]
def SE_STW : VLEForm_SD4_store<0xD, vlememsd4w, "se_stw $RZ, $addr",
                               IIC_LdStStore>;
}

//===----------------------------------------------------------------------===//
// 32-bit operands
//===----------------------------------------------------------------------===//

// SCI8 (VLEPEM Table 3-2, Table A-1): an 8-bit value UI8 shifted left by 0, 8,
// 16 or 24 bits (SCL), with the remaining bits filled with F. The assembler
// takes the 32-bit value and picks F, SCL and UI8 (VLEPEM A.2.1 note).
// Defines the VLE isVLESCI8 instruction.
// [Req: SRS027]
def PPCVLESCI8AsmOperand : ImmediateAsmOperand<"isVLESCI8">;
// vlesci8 is an assembler operand.
// It describes an operand field or a memory operand for the assembler.
// It does not define an instruction opcode.
//
// Requirements:
//   N/A - Internal LLVM implementation detail.
//
// References:
//   None.
//
// Applicability:
//   Internal operand description.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   N/A
//
// Verification:
//   The definition was read. No architectural page is claimed. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE printVLESCI8Operand instruction.
// [Req: SRS027]
def vlesci8 : Operand<i32> {
  let PrintMethod = "printVLESCI8Operand";
  let EncoderMethod = "getVLESCI8Encoding";
  let DecoderMethod = "decodeVLESCI8Operand";
  let ParserMatchClass = PPCVLESCI8AsmOperand;
  let OperandType = "OPERAND_IMMEDIATE";
}

// PPCDispD8Operand is an assembler operand.
// It describes an operand field or a memory operand for the assembler.
// It does not define an instruction opcode.
//
// Requirements:
//   N/A - Internal LLVM implementation detail.
//
// References:
//   None.
//
// Applicability:
//   Internal operand description.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   N/A
//
// Verification:
//   The definition was read. No architectural page is claimed. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// D8 (VLEPEM Table 3-2): an 8-bit signed displacement added to GPR(RA), or to
// 0 if RA = 0.
// Defines the VLE DispD8 instruction.
// [Req: SRS027]
def PPCDispD8Operand : AsmOperandClass {
  let Name = "DispD8"; let PredicateMethod = "isSImm<8>";
  let RenderMethod = "addImmOperands";
}
// dispD8 is an assembler operand.
// It describes an operand field or a memory operand for the assembler.
// It does not define an instruction opcode.
//
// Requirements:
//   N/A - Internal LLVM implementation detail.
//
// References:
//   None.
//
// Applicability:
//   Internal operand description.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   N/A
//
// Verification:
//   The definition was read. No architectural page is claimed. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// It describes an operand field or a memory operand for the assembler.
// [Req: SRS027]
def dispD8 : Operand<iPTR> {
  let ParserMatchClass = PPCDispD8Operand;
  let DecoderMethod = "decodeSImmOperand<8>";
}
// vlememd8 is an assembler operand.
// It describes an operand field or a memory operand for the assembler.
// It does not define an instruction opcode.
//
// Requirements:
//   N/A - Internal LLVM implementation detail.
//
// References:
//   None.
//
// Applicability:
//   Internal operand description.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   N/A
//
// Verification:
//   The definition was read. No architectural page is claimed. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE printMemRegImm instruction.
// [Req: SRS027]
def vlememd8 : Operand<iPTR> {
  let PrintMethod = "printMemRegImm";
  let MIOperandInfo = (ops dispD8:$imm, ptr_rc_nor0:$reg);
  let OperandType = "OPERAND_MEMORY";
}

// vles16imm16d is an assembler operand.
// It describes an operand field or a memory operand for the assembler.
// It does not define an instruction opcode.
//
// Requirements:
//   N/A - Internal LLVM implementation detail.
//
// References:
//   None.
//
// Applicability:
//   Internal operand description.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   N/A
//
// Verification:
//   The definition was read. No architectural page is claimed. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// 16-bit immediates of the I16A and I16L forms. Their relocations use the
// split16d and split16a fields (VLEPIM Rev. 1, Figure 2-2 and Table 2-4).
// Defines the VLE S16Imm instruction.
// [Req: SRS019]
// [Req: SRS028]
def vles16imm16d : ImmediateRelocOp<i32, "S16Imm", 16,
                                    "PPC::fixup_ppc_vle_split16d">;
// vleu16imm16d is an assembler operand.
// It describes an operand field or a memory operand for the assembler.
// It does not define an instruction opcode.
//
// Requirements:
//   N/A - Internal LLVM implementation detail.
//
// References:
//   None.
//
// Applicability:
//   Internal operand description.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   N/A
//
// Verification:
//   The definition was read. No architectural page is claimed. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE U16Imm instruction.
def vleu16imm16d : UImmediateRelocOp<i32, "U16Imm", 16,
                                     "PPC::fixup_ppc_vle_split16d">;
// vleu16imm16a is an assembler operand.
// It describes an operand field or a memory operand for the assembler.
// It does not define an instruction opcode.
//
// Requirements:
//   N/A - Internal LLVM implementation detail.
//
// References:
//   None.
//
// Applicability:
//   Internal operand description.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   N/A
//
// Verification:
//   The definition was read. No architectural page is claimed. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE U16Imm instruction.
def vleu16imm16a : UImmediateRelocOp<i32, "U16Imm", 16,
                                     "PPC::fixup_ppc_vle_split16a">;

// vleadd16iimm is an assembler operand.
// It describes an operand field or a memory operand for the assembler.
// It does not define an instruction opcode.
//
// Requirements:
//   N/A - Internal LLVM implementation detail.
//
// References:
//   None.
//
// Applicability:
//   Internal operand description.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   N/A
//
// Verification:
//   The definition was read. No architectural page is claimed. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// The SI operand of e_add16i, which also takes the VLE small-data relocations
// (VLEPIM Rev. 1, Table 2-5).
// Defines the VLE printS16ImmOperand instruction.
// [Req: SRS027]
def vleadd16iimm : Operand<i32> {
  let PrintMethod = "printS16ImmOperand";
  let EncoderMethod = "getVLEAdd16IImmEncoding";
  let DecoderMethod = "decodeSImmOperand<16>";
  let ParserMatchClass = S16Imm;
  let OperandType = "OPERAND_IMMEDIATE";
}

// LI20 (VLEPEM Table 3-2): a 20-bit signed immediate for e_li.
// Defines the VLE isSImm instruction.
// [Req: SRS027]
def PPCVLES20ImmAsmOperand : ImmediateAsmOperand<"isSImm<20>">;
// vles20imm is an assembler operand.
// It describes an operand field or a memory operand for the assembler.
// It does not define an instruction opcode.
//
// Requirements:
//   N/A - Internal LLVM implementation detail.
//
// References:
//   None.
//
// Applicability:
//   Internal operand description.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   N/A
//
// Verification:
//   The definition was read. No architectural page is claimed. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE printSImmOperand instruction.
// [Req: SRS027]
def vles20imm : Operand<i32> {
  let PrintMethod = "printSImmOperand<20>";
  let DecoderMethod = "decodeSImmOperand<20>";
  let ParserMatchClass = PPCVLES20ImmAsmOperand;
  let OperandType = "OPERAND_IMMEDIATE";
}

//===----------------------------------------------------------------------===//
// 32-bit formats
//===----------------------------------------------------------------------===//

// I16A form (VLEPEM A.13, Figure A-12): OPCD 0:5, SI or UI bits 0:4 in 6:10,
// RA 11:15, XO 16:20, SI or UI bits 5:15 in 21:31.
class VLEForm_I16A<bits<5> xo, dag OOL, dag IOL, string asmstr,
                   InstrItinClass itin>
    : I<28, OOL, IOL, asmstr, itin> {
  bits<5> RA;
  bits<16> IMM;

  let Inst{6...10} = IMM{15...11};
  let Inst{11...15} = RA;
  let Inst{16...20} = xo;
  let Inst{21...31} = IMM{10...0};
}

// I16L form (VLEPEM A.14, Figure A-13): OPCD 0:5, RD 6:10, UI bits 0:4 in
// 11:15, XO 16:20, UI bits 5:15 in 21:31.
class VLEForm_I16L<bits<5> xo, dag OOL, dag IOL, string asmstr,
                   InstrItinClass itin>
    : I<28, OOL, IOL, asmstr, itin> {
  bits<5> RT;
  bits<16> IMM;

  let Inst{6...10} = RT;
  let Inst{11...15} = IMM{15...11};
  let Inst{16...20} = xo;
  let Inst{21...31} = IMM{10...0};
}

// LI20 form (VLEPEM A.17, Figure A-16; VLEPIM Rev. 1, Table 2-2 split20):
// OPCD 0:5, RD 6:10, LI20 bits 4:8 in 11:15, XO 16, LI20 bits 0:3 in 17:20,
// LI20 bits 9:19 in 21:31.
class VLEForm_LI20<dag OOL, dag IOL, string asmstr, InstrItinClass itin>
    : I<28, OOL, IOL, asmstr, itin> {
  bits<5> RT;
  bits<20> LI20;

  let Inst{6...10} = RT;
  let Inst{11...15} = LI20{15...11};
  let Inst{16} = 0;
  let Inst{17...20} = LI20{19...16};
  let Inst{21...31} = LI20{10...0};
}

// D8 form (VLEPEM A.12, Figure A-11): OPCD 0:5, RD or RS 6:10, RA 11:15,
// XO 16:23, D8 24:31.
// Defines the V L E Form_ D8 class used by the e200 PowerPC target.
// [Req: SRS027]
class VLEForm_D8<bits<8> xo, dag OOL, dag IOL, string asmstr,
                 InstrItinClass itin>
    : I<6, OOL, IOL, asmstr, itin>, MemriOp {
  bits<5> RST;
  bits<5> RA;
  bits<8> D8;

  let Inst{6...10} = RST;
  let Inst{11...15} = RA;
  let Inst{16...23} = xo;
  let Inst{24...31} = D8;
}

// SCI8 form (VLEPEM A.16, Figure A-15): OPCD 0:5, RD or RS 6:10, RA 11:15,
// XO 16:19, Rc 20, F 21, SCL 22:23, UI8 24:31. xo covers bits 16:20.
class VLEForm_SCI8<bits<5> xo, dag OOL, dag IOL, string asmstr,
                   InstrItinClass itin>
    : I<6, OOL, IOL, asmstr, itin> {
  bits<5> RST;
  bits<5> RA;
  bits<11> SCI8;

  let Inst{6...10} = RST;
  let Inst{11...15} = RA;
  let Inst{16...20} = xo;
  let Inst{21...31} = SCI8;
}

// SCI8-form compares (Figure A-15): bits 6:8 select signed (000) or unsigned
// (001) and BF32 9:10 names CR0-CR3.
class VLEForm_SCI8_cmp<bits<3> cmpxo, string asmstr>
    : I<6, (outs vlecrrc:$BF), (ins gprc:$RA, vlesci8:$SCI8), asmstr,
        IIC_IntCompare> {
  bits<2> BF;
  bits<5> RA;
  bits<11> SCI8;

  let Inst{6...8} = cmpxo;
  let Inst{9...10} = BF;
  let Inst{11...15} = RA;
  let Inst{16...20} = 0b10101;
  let Inst{21...31} = SCI8;
}

// M form (VLEPEM A.15, Figure A-14): OPCD 0:5, RS 6:10, RA 11:15, SH 16:20,
// MB 21:25, ME 26:30, XO 31.
class VLEForm_M<bit xo, dag OOL, dag IOL, string asmstr, InstrItinClass itin>
    : I<29, OOL, IOL, asmstr, itin> {
  bits<5> RS;
  bits<5> RA;
  bits<5> SH;
  bits<5> MB;
  bits<5> ME;

  let Inst{6...10} = RS;
  let Inst{11...15} = RA;
  let Inst{16...20} = SH;
  let Inst{21...25} = MB;
  let Inst{26...30} = ME;
  let Inst{31} = xo;
}

// BD24 form (VLEPEM A.11, Figure A-10): OPCD 0:5, 0 (bit 6), BD24 7:30,
// LK 31.
// Defines the V L E Form_ B D24 class used by the e200 PowerPC target.
// [Req: SRS027]
class VLEForm_BD24<bit lk, dag OOL, dag IOL, string asmstr>
    : I<30, OOL, IOL, asmstr, IIC_BrB> {
  bits<24> BD24;

  let Inst{6} = 0;
  let Inst{7...30} = BD24;
  let Inst{31} = lk;
}

// BD15 form (VLEPEM A.10, Figure A-9): OPCD 0:9, BO32 10:11, BI32 12:15,
// BD15 16:30, LK 31.
// Defines the V L E Form_ B D15 class used by the e200 PowerPC target.
// [Req: SRS027]
class VLEForm_BD15<bit lk, dag OOL, dag IOL, string asmstr>
    : I<30, OOL, IOL, asmstr, IIC_BrB> {
  bits<2> BO32;
  bits<4> BI32;
  bits<15> BD15;

  let Inst{6...9} = 0b1000;
  let Inst{10...11} = BO32;
  let Inst{12...15} = BI32;
  let Inst{16...30} = BD15;
  let Inst{31} = lk;
}

// BD15 form taking a branch predicate. A PPC::Predicate code holds the BO
// field of Book E bc (bit 3 set for "branch if true") and the bit within the
// CR field; BO32 is 0b0x (VLEPEM Table 2-5).
class VLEForm_BD15_pred<bit lk, dag OOL, dag IOL, string asmstr>
    : I<30, OOL, IOL, asmstr, IIC_BrB> {
  bits<7> BIBO;
  bits<3> CR;
  bits<15> BD15;

  let Inst{6...9} = 0b1000;
  let Inst{10} = 0;
  let Inst{11} = BIBO{3};
  let Inst{12...13} = CR{1...0};
  let Inst{14...15} = BIBO{6...5};
  let Inst{16...30} = BD15;
  let Inst{31} = lk;
}

let DecoderNamespace = "VLE", Predicates = [HasVLE], VLE = 1 in {

//===----------------------------------------------------------------------===//
// 32-bit branches (BD24 and BD15 forms)
//===----------------------------------------------------------------------===//

// e_b[l], e_bc[l] (VLEPEM ch. 3; Table B-3: 78000000, 7A000000). BO32 2 and 3
// decrement the CTR (VLEPEM Table 2-5). With LK = 1, CIA + 4 is placed into
// the LR (VLEPEM 2.1.2).
let isBranch = 1, isTerminator = 1, hasSideEffects = 0 in {
// e_b is the BD24 form 0x78000000: BD24 is bits 7:30 and LK is bit 31 (0 here).
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-51 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
let isBarrier = 1 in
// E_B is the 32-bit VLE instruction e_b.
// VLEPEM lists opcode column 0x78000000 for e_b.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 117
//     e_b 0x78000000
//
// Applicability:
//   VLE 32-bit form. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 117 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE e_b instruction.
// [Req: SRS020]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 117, Table B-2]
def E_B : VLEForm_BD24<0, (outs), (ins vlebrtarget24:$BD24), "e_b $BD24">;
// e_bc is the BD15 form 0x7A000000 with BO32 in bits 10:11, BI32 in bits 12:15,
// BD15 in bits 16:30 and LK in bit 31 (0 here).
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-51 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
let Defs = [CTR], Uses = [CTR] in
// E_BC is the 32-bit VLE instruction e_bc.
// VLEPEM lists opcode column 0x7A000000 for e_bc.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 117
//     e_bc 0x7A000000
//
// Applicability:
//   VLE 32-bit form. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 117 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE e_bc instruction.
// [Req: SRS020]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 117, Table B-2]
def E_BC : VLEForm_BD15<0, (outs),
                        (ins u2imm:$BO32, vlecrbitrc:$BI32,
                             vlebrtarget15:$BD15),
                        "e_bc $BO32, $BI32, $BD15">;
// E_BCC is e_bc (0x7A000000) written from a branch predicate. BO32 is 0b0x and
// the predicate and CR field give BI32, so it tests one bit of CR0-CR3.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-51 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
let isCodeGenOnly = 1 in
// E_BCC is an LLVM selection construct.
// Compiler predicate form of e_bc. It is not a separate opcode.
// No architectural opcode is claimed for this definition.
//
// Requirements:
//   N/A - Internal LLVM implementation detail.
//
// References:
//   None.
//
// Applicability:
//   Internal to instruction selection.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   N/A
//
// Verification:
//   The definition was read. No architectural page is claimed. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE e_b instruction.
// [Req: SRS020]
// [Req: SRS028]
def E_BCC : VLEForm_BD15_pred<0, (outs),
                              (ins (vlepred $BIBO, $CR):$cond,
                                   vlebrtarget15:$BD15),
                              "e_b${cond:cc} ${cond:reg}, $BD15">;
}
// As CTRL_DEP: e_bcc that is not a terminator, for the control dependency of
// CFENCE_VLE. As for CTRL_DEP, hasSideEffects keeps it ordered before the
// isync and keeps it from being a trivially dead instruction.
// E_CTRL_DEP is e_bc (0x7A000000) written from a branch predicate. BO32 is 0b0x
// and the predicate and CR field give BI32, so it tests one bit of CR0-CR3.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-51 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
let isBranch = 1, hasSideEffects = 1, isCodeGenOnly = 1 in
// E_CTRL_DEP is an LLVM selection construct.
// Compiler control-dependency form of e_bc. It is not a separate opcode.
// No architectural opcode is claimed for this definition.
//
// Requirements:
//   N/A - Internal LLVM implementation detail.
//
// References:
//   None.
//
// Applicability:
//   Internal to instruction selection.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   N/A
//
// Verification:
//   The definition was read. No architectural page is claimed. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE e_b instruction.
// [Req: SRS020]
// [Req: SRS028]
def E_CTRL_DEP : VLEForm_BD15_pred<0, (outs),
                                   (ins (vlepred $BIBO, $CR):$cond,
                                        vlebrtarget15:$BD15),
                                   "e_b${cond:cc} ${cond:reg}, $BD15">;
let isCall = 1, hasSideEffects = 0, Defs = [LR], Uses = [RM] in {
// E_BL is the VLE instruction e_bl.
// PDF p. 44 shows e_bl as BD24 with LK = 1 and bits 0:6 as 0111100.
// VLEForm_BD24 with lk = 1 uses those bits. The branch displacement is not a fixed opcode bit.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//   e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//   VLEPEM, Rev. 0, 07/2007
//   Instruction diagram
//   PDF p. 44
//   e_bl LK = 1
//
// Applicability:
//   VLE BD24 form. Core availability is not on this page.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The diagram on PDF p. 44 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// e_bl is the BD24 form 0x78000001: BD24 is bits 7:30 and LK is bit 31 (1
// here).
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-51 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
// Defines the VLE e_bl instruction.
// [Req: SRS020]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 44, Table 3-13]
def E_BL : VLEForm_BD24<1, (outs), (ins vlebrtarget24:$BD24), "e_bl $BD24">;
// e_bcl is the BD15 form 0x7A000001 with BO32 in bits 10:11, BI32 in bits
// 12:15, BD15 in bits 16:30 and LK in bit 31 (1 here).
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-51 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
let Defs = [LR, CTR], Uses = [CTR, RM] in
// E_BCL is the VLE instruction e_bcl.
// PDF p. 45 shows e_bcl as BD15 with LK = 1 and bits 0:9 as 0111101000.
// VLEForm_BD15 with lk = 1 uses those bits. BO32, BI32, and BD15 are operand fields.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//   e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//   VLEPEM, Rev. 0, 07/2007
//   Instruction diagram
//   PDF p. 45
//   e_bcl LK = 1
//
// Applicability:
//   VLE BD15 form. Core availability is not on this page.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The diagram on PDF p. 45 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE e_bcl instruction.
// [Req: SRS020]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 45, instruction diagram]
def E_BCL : VLEForm_BD15<1, (outs),
                         (ins u2imm:$BO32, vlecrbitrc:$BI32,
                              vlebrtarget15:$BD15),
                         "e_bcl $BO32, $BI32, $BD15">;
// E_BCCL is e_bcl (0x7A000001) written from a branch predicate. BO32 is 0b0x
// and the predicate and CR field give BI32, so it tests one bit of CR0-CR3.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-51 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
let isCodeGenOnly = 1 in
// E_BCCL is an LLVM selection construct.
// Compiler predicate form of e_bcl. It is not a separate opcode.
// No architectural opcode is claimed for this definition.
//
// Requirements:
//   N/A - Internal LLVM implementation detail.
//
// References:
//   None.
//
// Applicability:
//   Internal to instruction selection.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   N/A
//
// Verification:
//   The definition was read. No architectural page is claimed. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE e_b instruction.
// [Req: SRS020]
// [Req: SRS028]
def E_BCCL : VLEForm_BD15_pred<1, (outs),
                               (ins (vlepred $BIBO, $CR):$cond,
                                    vlebrtarget15:$BD15),
                               "e_b${cond:cc}l ${cond:reg}, $BD15">;
}

//===----------------------------------------------------------------------===//
// 32-bit loads and stores (D and D8 forms)
//===----------------------------------------------------------------------===//

let hasSideEffects = 0 in {
// e_lbz, e_stb, e_lha, e_lwz, e_stw, e_lhz, e_sth (VLEPEM ch. 3; Table B-3:
// 30000000-5C000000). The D form has the Book E D-form layout.
let mayLoad = 1 in {
// E_LBZ is the 32-bit VLE instruction e_lbz.
// VLEPEM lists opcode column 0x30000000 for e_lbz.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 117
//     e_lbz 0x30000000
//
// Applicability:
//   VLE 32-bit form. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 117 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// e_lbz is the D form with primary opcode 12 (0x30000000).
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-52 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
// Defines the VLE e_lbz instruction.
// [Req: SRS020]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 117, Table 3-13]
def E_LBZ : DForm_1<12, (outs gprc:$RST), (ins (memri $D, $RA):$addr),
                    "e_lbz $RST, $addr", IIC_LdStLoad, []>;
// E_LHA is the 32-bit VLE instruction e_lha.
// VLEPEM lists opcode column 0x38000000 for e_lha.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 117
//     e_lha 0x38000000
//
// Applicability:
//   VLE 32-bit form. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 117 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// e_lha is the D form with primary opcode 14 (0x38000000).
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-52 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
// Defines the VLE e_lha instruction.
// [Req: SRS020]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 117, Table 3-13]
def E_LHA : DForm_1<14, (outs gprc:$RST), (ins (memri $D, $RA):$addr),
                    "e_lha $RST, $addr", IIC_LdStLHA, []>;
// E_LWZ is the 32-bit VLE instruction e_lwz.
// VLEPEM lists opcode column 0x50000000 for e_lwz.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 117
//     e_lwz 0x50000000
//
// Applicability:
//   VLE 32-bit form. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 117 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// e_lwz is the D form with primary opcode 20 (0x50000000).
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-52 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
// Defines the VLE e_lwz instruction.
// [Req: SRS020]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 117, Table 3-13]
def E_LWZ : DForm_1<20, (outs gprc:$RST), (ins (memri $D, $RA):$addr),
                    "e_lwz $RST, $addr", IIC_LdStLoad, []>;
// E_LHZ is the 32-bit VLE instruction e_lhz.
// VLEPEM lists opcode column 0x58000000 for e_lhz.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 117
//     e_lhz 0x58000000
//
// Applicability:
//   VLE 32-bit form. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 117 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// e_lhz is the D form with primary opcode 22 (0x58000000).
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-52 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
// Defines the VLE e_lhz instruction.
// [Req: SRS020]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 117, Table 3-13]
def E_LHZ : DForm_1<22, (outs gprc:$RST), (ins (memri $D, $RA):$addr),
                    "e_lhz $RST, $addr", IIC_LdStLoad, []>;
}
let mayStore = 1 in {
// E_STB is the 32-bit VLE instruction e_stb.
// VLEPEM lists opcode column 0x34000000 for e_stb.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 118
//     e_stb 0x34000000
//
// Applicability:
//   VLE 32-bit form. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 118 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// e_stb is the D form with primary opcode 13 (0x34000000).
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-53 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
// Defines the VLE e_stb instruction.
// [Req: SRS020]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 118, Table 3-13]
def E_STB : DForm_1<13, (outs), (ins gprc:$RST, (memri $D, $RA):$addr),
                    "e_stb $RST, $addr", IIC_LdStStore, []>;
// E_STW is the 32-bit VLE instruction e_stw.
// VLEPEM lists opcode column 0x54000000 for e_stw.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 118
//     e_stw 0x54000000
//
// Applicability:
//   VLE 32-bit form. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 118 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// e_stw is the D form with primary opcode 21 (0x54000000).
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-53 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
// Defines the VLE e_stw instruction.
// [Req: SRS020]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 118, Table 3-13]
def E_STW : DForm_1<21, (outs), (ins gprc:$RST, (memri $D, $RA):$addr),
                    "e_stw $RST, $addr", IIC_LdStStore, []>;
// E_STH is the 32-bit VLE instruction e_sth.
// VLEPEM lists opcode column 0x5C000000 for e_sth.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 118
//     e_sth 0x5C000000
//
// Applicability:
//   VLE 32-bit form. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 118 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// e_sth is the D form with primary opcode 23 (0x5C000000).
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-53 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
// Defines the VLE e_sth instruction.
// [Req: SRS020]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 118, Table 3-13]
def E_STH : DForm_1<23, (outs), (ins gprc:$RST, (memri $D, $RA):$addr),
                    "e_sth $RST, $addr", IIC_LdStStore, []>;
}

// e_lbzu, e_lhzu, e_lwzu, e_lhau, e_stbu, e_sthu, e_stwu (VLEPEM ch. 3;
// Table B-3: 18000000-18000600). rA = 0 or rA = rD are invalid forms
// (VLEPEM 2.4.1).
let mayLoad = 1 in {
// E_LBZU is the 32-bit VLE instruction e_lbzu.
// VLEPEM lists opcode column 0x18000000 for e_lbzu.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 117
//     e_lbzu 0x18000000
//
// Applicability:
//   VLE 32-bit form. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 117 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// e_lbzu is the D8 form 0x18010000 with XO 0x00 in bits 16:23 and D8 in bits
// 24:31.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-52 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
// Defines the VLE e_lbzu instruction.
// [Req: SRS020]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 117, Table 3-13]
def E_LBZU : VLEForm_D8<0x00, (outs gprc:$RST, ptr_rc_nor0:$ea_result),
                        (ins (vlememd8 $D8, $RA):$addr), "e_lbzu $RST, $addr",
                        IIC_LdStLoadUpd>, RegConstraint<"$RA = $ea_result">;
// E_LHZU is the 32-bit VLE instruction e_lhzu.
// VLEPEM lists opcode column 0x18000100 for e_lhzu.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 117
//     e_lhzu 0x18000100
//
// Applicability:
//   VLE 32-bit form. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 117 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// e_lhzu is the D8 form 0x18010100 with XO 0x01 in bits 16:23 and D8 in bits
// 24:31.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-52 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
// Defines the VLE e_lhzu instruction.
// [Req: SRS020]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 117, Table 3-13]
def E_LHZU : VLEForm_D8<0x01, (outs gprc:$RST, ptr_rc_nor0:$ea_result),
                        (ins (vlememd8 $D8, $RA):$addr), "e_lhzu $RST, $addr",
                        IIC_LdStLoadUpd>, RegConstraint<"$RA = $ea_result">;
// E_LWZU is the 32-bit VLE instruction e_lwzu.
// VLEPEM lists opcode column 0x18000200 for e_lwzu.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 117
//     e_lwzu 0x18000200
//
// Applicability:
//   VLE 32-bit form. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 117 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// e_lwzu is the D8 form 0x18010200 with XO 0x02 in bits 16:23 and D8 in bits
// 24:31.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-52 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
// Defines the VLE e_lwzu instruction.
// [Req: SRS020]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 117, Table 3-13]
def E_LWZU : VLEForm_D8<0x02, (outs gprc:$RST, ptr_rc_nor0:$ea_result),
                        (ins (vlememd8 $D8, $RA):$addr), "e_lwzu $RST, $addr",
                        IIC_LdStLoadUpd>, RegConstraint<"$RA = $ea_result">;
// E_LHAU is the 32-bit VLE instruction e_lhau.
// VLEPEM lists opcode column 0x18000300 for e_lhau.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 117
//     e_lhau 0x18000300
//
// Applicability:
//   VLE 32-bit form. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 117 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// e_lhau is the D8 form 0x18010300 with XO 0x03 in bits 16:23 and D8 in bits
// 24:31.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-52 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
// Defines the VLE e_lhau instruction.
// [Req: SRS020]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 117, Table 3-13]
def E_LHAU : VLEForm_D8<0x03, (outs gprc:$RST, ptr_rc_nor0:$ea_result),
                        (ins (vlememd8 $D8, $RA):$addr), "e_lhau $RST, $addr",
                        IIC_LdStLHAU>, RegConstraint<"$RA = $ea_result">;
}
let mayStore = 1 in {
// E_STBU is the 32-bit VLE instruction e_stbu.
// VLEPEM lists opcode column 0x18000400 for e_stbu.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 118
//     e_stbu 0x18000400
//
// Applicability:
//   VLE 32-bit form. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 118 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// e_stbu is the D8 form 0x18010400 with XO 0x04 in bits 16:23 and D8 in bits
// 24:31.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-53 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
// Defines the VLE e_stbu instruction.
// [Req: SRS020]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 118, Table 3-13]
def E_STBU : VLEForm_D8<0x04, (outs ptr_rc_nor0:$ea_res),
                        (ins gprc:$RST, (vlememd8 $D8, $RA):$addr),
                        "e_stbu $RST, $addr", IIC_LdStSTU>,
             RegConstraint<"$RA = $ea_res">;
// E_STHU is the 32-bit VLE instruction e_sthu.
// VLEPEM lists opcode column 0x18000500 for e_sthu.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 118
//     e_sthu 0x18000500
//
// Applicability:
//   VLE 32-bit form. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 118 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// e_sthu is the D8 form 0x18010500 with XO 0x05 in bits 16:23 and D8 in bits
// 24:31.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-53 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
// Defines the VLE e_sthu instruction.
// [Req: SRS020]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 118, Table 3-13]
def E_STHU : VLEForm_D8<0x05, (outs ptr_rc_nor0:$ea_res),
                        (ins gprc:$RST, (vlememd8 $D8, $RA):$addr),
                        "e_sthu $RST, $addr", IIC_LdStSTU>,
             RegConstraint<"$RA = $ea_res">;
// E_STWU is the 32-bit VLE instruction e_stwu.
// VLEPEM lists opcode column 0x18000600 for e_stwu.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 118
//     e_stwu 0x18000600
//
// Applicability:
//   VLE 32-bit form. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 118 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// e_stwu is the D8 form 0x18010600 with XO 0x06 in bits 16:23 and D8 in bits
// 24:31.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-53 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
// Defines the VLE e_stwu instruction.
// [Req: SRS020]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 118, Table 3-13]
def E_STWU : VLEForm_D8<0x06, (outs ptr_rc_nor0:$ea_res),
                        (ins gprc:$RST, (vlememd8 $D8, $RA):$addr),
                        "e_stwu $RST, $addr", IIC_LdStSTU>,
             RegConstraint<"$RA = $ea_res">;
}

// e_lmw, e_stmw (VLEPEM ch. 3; Table B-3: 18000800, 18000900) load or store
// GPR(rD) through GPR(31).
// e_lmw is the D8 form 0x18000800 with XO 0x08 in bits 16:23 and D8 in bits
// 24:31.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-52 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
let mayLoad = 1 in
// E_LMW is the 32-bit VLE instruction e_lmw.
// VLEPEM lists opcode column 0x18000800 for e_lmw.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 117
//     e_lmw 0x18000800
//
// Applicability:
//   VLE 32-bit form. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 117 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE e_lmw instruction.
// [Req: SRS020]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 117, Table B-2]
def E_LMW : VLEForm_D8<0x08, (outs gprc:$RST), (ins (vlememd8 $D8, $RA):$addr),
                       "e_lmw $RST, $addr", IIC_LdStLMW>;
// e_stmw is the D8 form 0x18000900 with XO 0x09 in bits 16:23 and D8 in bits
// 24:31.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-53 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
let mayStore = 1 in
// E_STMW is the 32-bit VLE instruction e_stmw.
// VLEPEM lists opcode column 0x18000900 for e_stmw.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 118
//     e_stmw 0x18000900
//
// Applicability:
//   VLE 32-bit form. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 118 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE e_stmw instruction.
// [Req: SRS020]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 118, Table B-2]
def E_STMW : VLEForm_D8<0x09, (outs),
                        (ins gprc:$RST, (vlememd8 $D8, $RA):$addr),
                        "e_stmw $RST, $addr", IIC_LdStLMW>;
}

//===----------------------------------------------------------------------===//
// 32-bit arithmetic and logical instructions (D and SCI8 forms)
//===----------------------------------------------------------------------===//

let hasSideEffects = 0 in {
// E_ADD16I is the 32-bit VLE instruction e_add16i.
// VLEPEM lists opcode column 0x1C000000 for e_add16i.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 116
//     e_add16i 0x1C000000
//
// Applicability:
//   VLE 32-bit form. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 116 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// e_add16i is the D form with primary opcode 7 (0x1C000000).
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-51 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
// Defines the VLE e_add16i instruction.
// [Req: SRS020]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 116, Table 3-13]
def E_ADD16I : DForm_2<7, (outs gprc:$RST), (ins gprc:$RA, vleadd16iimm:$D),
                       "e_add16i $RST, $RA, $D", IIC_IntSimple, []>;

// E_ADDI is the 32-bit VLE instruction e_addi.
// VLEPEM lists opcode column 0x18008000 for e_addi.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 116
//     e_addi 0x18008000
//
// Applicability:
//   VLE 32-bit form. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 116 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// e_addi[.], e_addic[.], e_mulli, e_subfic[.] (VLEPEM ch. 3; Table B-3:
// 18008000-1800B000). e_addic[.] and e_subfic[.] set CA (VLEPEM 2.4.4).
// e_addi is the SCI8 form 0x18008000: XO is bits 16:19, Rc is bit 20, and F,
// SCL and UI8 are bits 21:31.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-51 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
// Defines the VLE e_addi instruction.
// [Req: SRS020]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 116, Table B-3]
def E_ADDI : VLEForm_SCI8<0x10, (outs gprc:$RST),
                          (ins gprc:$RA, vlesci8:$SCI8),
                          "e_addi $RST, $RA, $SCI8", IIC_IntSimple>;
// e_addi. is e_addi with Rc (bit 20) set, so it is the SCI8 form 0x18008800.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-51 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
let Defs = [CR0] in
// E_ADDI_rec is the record form of e_addi.
// PDF p. 116 prints 0x18008000 for e_addi and marks the mnemonic with a record-form bracket.
// This definition sets the record bit. The opened cell does not print that bit as 1.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//   e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//   VLEPEM, Rev. 0, 07/2007
//   Instruction set table
//   PDF p. 116
//   e_addi record form
//
// Applicability:
//   VLE record form of an instruction whose Rc=0 word is already checked.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_PARTIAL
//
// Verification:
//   The opcode column on PDF p. 116 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE e_addi. instruction.
// [Req: SRS020]
// [Req: SRS028]
def E_ADDI_rec : VLEForm_SCI8<0x11, (outs gprc:$RST),
                              (ins gprc:$RA, vlesci8:$SCI8),
                              "e_addi. $RST, $RA, $SCI8", IIC_IntGeneral>;
// e_addic is the SCI8 form 0x18009000: XO is bits 16:19, Rc is bit 20, and F,
// SCL and UI8 are bits 21:31.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-51 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
let Defs = [CARRY] in
// E_ADDIC is the 32-bit VLE instruction e_addic.
// VLEPEM lists opcode column 0x18009000 for e_addic.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 116
//     e_addic 0x18009000
//
// Applicability:
//   VLE 32-bit form. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 116 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE e_addic instruction.
// [Req: SRS020]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 116, Table B-2]
def E_ADDIC : VLEForm_SCI8<0x12, (outs gprc:$RST),
                           (ins gprc:$RA, vlesci8:$SCI8),
                           "e_addic $RST, $RA, $SCI8", IIC_IntGeneral>;
// e_addic. is e_addic with Rc (bit 20) set, so it is the SCI8 form 0x18009800.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-51 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
let Defs = [CARRY, CR0] in
// E_ADDIC_rec is the record form of e_addic.
// PDF p. 116 prints 0x18009000 for e_addic and marks the mnemonic with a record-form bracket.
// This definition sets the record bit. The opened cell does not print that bit as 1.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//   e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//   VLEPEM, Rev. 0, 07/2007
//   Instruction set table
//   PDF p. 116
//   e_addic record form
//
// Applicability:
//   VLE record form of an instruction whose Rc=0 word is already checked.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_PARTIAL
//
// Verification:
//   The opcode column on PDF p. 116 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE e_addic. instruction.
// [Req: SRS020]
// [Req: SRS028]
def E_ADDIC_rec : VLEForm_SCI8<0x13, (outs gprc:$RST),
                               (ins gprc:$RA, vlesci8:$SCI8),
                               "e_addic. $RST, $RA, $SCI8", IIC_IntGeneral>;
// E_MULLI is the 32-bit VLE instruction e_mulli.
// VLEPEM lists opcode column 0x1800A000 for e_mulli.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 118
//     e_mulli 0x1800A000
//
// Applicability:
//   VLE 32-bit form. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 118 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// e_mulli is the SCI8 form 0x1800A000: XO is bits 16:19, Rc is bit 20, and F,
// SCL and UI8 are bits 21:31.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-52 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
// Defines the VLE e_mulli instruction.
// [Req: SRS020]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 118, Table 3-13]
def E_MULLI : VLEForm_SCI8<0x14, (outs gprc:$RST),
                           (ins gprc:$RA, vlesci8:$SCI8),
                           "e_mulli $RST, $RA, $SCI8", IIC_IntMulLI>;
// e_subfic is the SCI8 form 0x1800B000: XO is bits 16:19, Rc is bit 20, and F,
// SCL and UI8 are bits 21:31.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-53 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
let Defs = [CARRY] in
// E_SUBFIC is the 32-bit VLE instruction e_subfic.
// VLEPEM lists opcode column 0x1800B000 for e_subfic.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 118
//     e_subfic 0x1800B000
//
// Applicability:
//   VLE 32-bit form. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 118 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE e_subfic instruction.
// [Req: SRS020]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 118, Table B-2]
def E_SUBFIC : VLEForm_SCI8<0x16, (outs gprc:$RST),
                            (ins gprc:$RA, vlesci8:$SCI8),
                            "e_subfic $RST, $RA, $SCI8", IIC_IntGeneral>;
// e_subfic. is e_subfic with Rc (bit 20) set, so it is the SCI8 form
// 0x1800B800.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-53 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
let Defs = [CARRY, CR0] in
// E_SUBFIC_rec is the record form of e_subfic.
// PDF p. 118 prints 0x1800B000 for e_subfic and marks the mnemonic with a record-form bracket.
// This definition sets the record bit. The opened cell does not print that bit as 1.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//   e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//   VLEPEM, Rev. 0, 07/2007
//   Instruction set table
//   PDF p. 118
//   e_subfic record form
//
// Applicability:
//   VLE record form of an instruction whose Rc=0 word is already checked.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_PARTIAL
//
// Verification:
//   The opcode column on PDF p. 118 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE e_subfic. instruction.
// [Req: SRS020]
// [Req: SRS028]
def E_SUBFIC_rec : VLEForm_SCI8<0x17, (outs gprc:$RST),
                                (ins gprc:$RA, vlesci8:$SCI8),
                                "e_subfic. $RST, $RA, $SCI8", IIC_IntGeneral>;

// E_ANDI is the 32-bit VLE instruction e_andi.
// VLEPEM lists opcode column 0x1800C000 for e_andi.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 117
//     e_andi 0x1800C000
//
// Applicability:
//   VLE 32-bit form. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 117 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// e_andi[.], e_ori[.], e_xori[.] (VLEPEM ch. 3; Table B-3: 1800C000-1800E000).
// The logical forms read RS (bits 6:10) and write RA (bits 11:15).
// e_andi is the SCI8 form 0x1800C000: XO is bits 16:19, Rc is bit 20, and F,
// SCL and UI8 are bits 21:31.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-51 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
// Defines the VLE e_andi instruction.
// [Req: SRS020]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 117, Table B-3]
def E_ANDI : VLEForm_SCI8<0x18, (outs gprc:$RA),
                          (ins gprc:$RST, vlesci8:$SCI8),
                          "e_andi $RA, $RST, $SCI8", IIC_IntGeneral>;
// e_andi. is e_andi with Rc (bit 20) set, so it is the SCI8 form 0x1800C800.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-51 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
let Defs = [CR0] in
// E_ANDI_rec is the record form of e_andi.
// PDF p. 117 prints 0x1800C000 for e_andi and marks the mnemonic with a record-form bracket.
// This definition sets the record bit. The opened cell does not print that bit as 1.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//   e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//   VLEPEM, Rev. 0, 07/2007
//   Instruction set table
//   PDF p. 117
//   e_andi record form
//
// Applicability:
//   VLE record form of an instruction whose Rc=0 word is already checked.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_PARTIAL
//
// Verification:
//   The opcode column on PDF p. 117 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE e_andi. instruction.
// [Req: SRS020]
// [Req: SRS028]
def E_ANDI_rec : VLEForm_SCI8<0x19, (outs gprc:$RA),
                              (ins gprc:$RST, vlesci8:$SCI8),
                              "e_andi. $RA, $RST, $SCI8", IIC_IntGeneral>;
// E_ORI is the 32-bit VLE instruction e_ori.
// VLEPEM lists opcode column 0x1800D000 for e_ori.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 118
//     e_ori 0x1800D000
//
// Applicability:
//   VLE 32-bit form. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 118 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// e_ori is the SCI8 form 0x1800D000: XO is bits 16:19, Rc is bit 20, and F, SCL
// and UI8 are bits 21:31.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-52 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
// Defines the VLE e_ori instruction.
// [Req: SRS020]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 118, Table 3-13]
def E_ORI : VLEForm_SCI8<0x1A, (outs gprc:$RA), (ins gprc:$RST, vlesci8:$SCI8),
                         "e_ori $RA, $RST, $SCI8", IIC_IntSimple>;
// e_ori. is e_ori with Rc (bit 20) set, so it is the SCI8 form 0x1800D800.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-52 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
let Defs = [CR0] in
// E_ORI_rec is the record form of e_ori.
// PDF p. 118 prints 0x1800D000 for e_ori and marks the mnemonic with a record-form bracket.
// This definition sets the record bit. The opened cell does not print that bit as 1.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//   e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//   VLEPEM, Rev. 0, 07/2007
//   Instruction set table
//   PDF p. 118
//   e_ori record form
//
// Applicability:
//   VLE record form of an instruction whose Rc=0 word is already checked.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_PARTIAL
//
// Verification:
//   The opcode column on PDF p. 118 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE e_ori. instruction.
// [Req: SRS020]
// [Req: SRS028]
def E_ORI_rec : VLEForm_SCI8<0x1B, (outs gprc:$RA),
                             (ins gprc:$RST, vlesci8:$SCI8),
                             "e_ori. $RA, $RST, $SCI8", IIC_IntGeneral>;
// E_XORI is the 32-bit VLE instruction e_xori.
// VLEPEM lists opcode column 0x1800E000 for e_xori.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 118
//     e_xori 0x1800E000
//
// Applicability:
//   VLE 32-bit form. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 118 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// e_xori is the SCI8 form 0x1800E000: XO is bits 16:19, Rc is bit 20, and F,
// SCL and UI8 are bits 21:31.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-53 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
// Defines the VLE e_xori instruction.
// [Req: SRS020]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 118, Table 3-13]
def E_XORI : VLEForm_SCI8<0x1C, (outs gprc:$RA),
                          (ins gprc:$RST, vlesci8:$SCI8),
                          "e_xori $RA, $RST, $SCI8", IIC_IntSimple>;
// e_xori. is e_xori with Rc (bit 20) set, so it is the SCI8 form 0x1800E800.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-53 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
let Defs = [CR0] in
// E_XORI_rec is the record form of e_xori.
// PDF p. 118 prints 0x1800E000 for e_xori and marks the mnemonic with a record-form bracket.
// This definition sets the record bit. The opened cell does not print that bit as 1.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//   e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//   VLEPEM, Rev. 0, 07/2007
//   Instruction set table
//   PDF p. 118
//   e_xori record form
//
// Applicability:
//   VLE record form of an instruction whose Rc=0 word is already checked.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_PARTIAL
//
// Verification:
//   The opcode column on PDF p. 118 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE e_xori. instruction.
// [Req: SRS020]
// [Req: SRS028]
def E_XORI_rec : VLEForm_SCI8<0x1D, (outs gprc:$RA),
                              (ins gprc:$RST, vlesci8:$SCI8),
                              "e_xori. $RA, $RST, $SCI8", IIC_IntGeneral>;
}

//===----------------------------------------------------------------------===//
// 32-bit compares (SCI8 and X forms)
//===----------------------------------------------------------------------===//

let hasSideEffects = 0 in {
// E_CMPI is the 32-bit VLE instruction e_cmpi.
// VLEPEM lists opcode column 0x1800A800 for e_cmpi.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 117
//     e_cmpi 0x1800A800
//
// Applicability:
//   VLE 32-bit form. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 117 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// e_cmpi, e_cmpli (VLEPEM ch. 3; Table B-3: 1800A800, 1880A800) set one of
// CR0-CR3 (VLEPEM 2.3.1.1.1).
// e_cmpi is the SCI8 form 0x1800A800 with 0b000 in bits 6:8 and BF32 in bits
// 9:10, so it can set only CR0-CR3.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-52 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
// Defines the VLE e_cmpi instruction.
// [Req: SRS020]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 117, Table B-3]
def E_CMPI : VLEForm_SCI8_cmp<0b000, "e_cmpi $BF, $RA, $SCI8">;
// E_CMPLI is the 32-bit VLE instruction e_cmpli.
// VLEPEM lists opcode column 0x1880A800 for e_cmpli.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 117
//     e_cmpli 0x1880A800
//
// Applicability:
//   VLE 32-bit form. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 117 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// e_cmpli is the SCI8 form 0x1880A800 with 0b001 in bits 6:8 and BF32 in bits
// 9:10, so it can set only CR0-CR3.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-52 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
// Defines the VLE e_cmpli instruction.
// [Req: SRS020]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 117, Table 3-13]
def E_CMPLI : VLEForm_SCI8_cmp<0b001, "e_cmpli $BF, $RA, $SCI8">;

// E_CMPH is the 32-bit VLE instruction e_cmph.
// VLEPEM lists opcode column 0x7C00001C for e_cmph.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 117
//     e_cmph 0x7C00001C
//
// Applicability:
//   VLE 32-bit form. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 117 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// e_cmph, e_cmphl (VLEPEM ch. 3; Table B-3: 7C00001C, 7C00005C) compare the
// low-order halfwords and set any CR field.
// e_cmph is the X form 0x7C00001C: primary opcode 31, extended opcode 14.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-51 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
// Defines the VLE e_cmph instruction.
// [Req: SRS020]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 117, Table B-3]
def E_CMPH : XForm_16_ext<31, 14, (outs crrc:$BF), (ins gprc:$RA, gprc:$RB),
                          "e_cmph $BF, $RA, $RB", IIC_IntCompare>;
// E_CMPHL is the 32-bit VLE instruction e_cmphl.
// VLEPEM lists opcode column 0x7C00005C for e_cmphl.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 117
//     e_cmphl 0x7C00005C
//
// Applicability:
//   VLE 32-bit form. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 117 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// e_cmphl is the X form 0x7C00005C: primary opcode 31, extended opcode 46.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-51 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
// Defines the VLE e_cmphl instruction.
// [Req: SRS020]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 117, Table 3-13]
def E_CMPHL : XForm_16_ext<31, 46, (outs crrc:$BF), (ins gprc:$RA, gprc:$RB),
                           "e_cmphl $BF, $RA, $RB", IIC_IntCompare>;
}

//===----------------------------------------------------------------------===//
// 32-bit rotates and shifts (M and X forms)
//===----------------------------------------------------------------------===//

let hasSideEffects = 0 in {
// E_RLWIMI is the 32-bit VLE instruction e_rlwimi.
// VLEPEM lists opcode column 0x74000000 for e_rlwimi.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 118
//     e_rlwimi 0x74000000
//
// Applicability:
//   VLE 32-bit form. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 118 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// e_rlwimi, e_rlwinm (VLEPEM ch. 3; Table B-3: 74000000, 74000001).
// e_rlwimi is the M form 0x74000000 with SH, MB and ME in bits 16:30. Bit 31 is
// 0 for e_rlwimi and 1 for e_rlwinm.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-53 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
// Defines the VLE e_rlwimi instruction.
// [Req: SRS020]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 118, Table B-3]
def E_RLWIMI : VLEForm_M<0, (outs gprc:$RA),
                         (ins gprc:$RAi, gprc:$RS, u5imm:$SH, u5imm:$MB,
                              u5imm:$ME),
                         "e_rlwimi $RA, $RS, $SH, $MB, $ME", IIC_IntRotate>,
               RegConstraint<"$RAi = $RA">;
// E_RLWINM is the 32-bit VLE instruction e_rlwinm.
// VLEPEM lists opcode column 0x74000001 for e_rlwinm.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 118
//     e_rlwinm 0x74000001
//
// Applicability:
//   VLE 32-bit form. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 118 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// e_rlwinm is the M form 0x74000001 with SH, MB and ME in bits 16:30. Bit 31 is
// 0 for e_rlwimi and 1 for e_rlwinm.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-53 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
// Defines the VLE e_rlwinm instruction.
// [Req: SRS020]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 118, Table 3-13]
def E_RLWINM : VLEForm_M<1, (outs gprc:$RA),
                         (ins gprc:$RS, u5imm:$SH, u5imm:$MB, u5imm:$ME),
                         "e_rlwinm $RA, $RS, $SH, $MB, $ME", IIC_IntGeneral>;

// E_SLWI is the 32-bit VLE instruction e_slwi.
// VLEPEM lists opcode column 0x7C000070 for e_slwi.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 118
//     e_slwi 0x7C000070
//
// Applicability:
//   VLE 32-bit form. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 118 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// e_slwi[.], e_rlw[.], e_rlwi[.], e_srwi[.] (VLEPEM ch. 3; Table B-3:
// 7C000070, 7C000230, 7C000270, 7C000470).
// e_slwi is the X form 0x7C000070: primary opcode 31, extended opcode 56.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-53 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
// Defines the VLE e_slwi instruction.
// [Req: SRS020]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 118, Table B-3]
def E_SLWI : XForm_10<31, 56, (outs gprc:$RA), (ins gprc:$RST, u5imm:$RB),
                      "e_slwi $RA, $RST, $RB", IIC_IntShift, []>;
// E_RLW is the 32-bit VLE instruction e_rlw.
// VLEPEM lists opcode column 0x7C000230 for e_rlw.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 118
//     e_rlw 0x7C000230
//
// Applicability:
//   VLE 32-bit form. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 118 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// e_rlw is the X form 0x7C000230: primary opcode 31, extended opcode 280.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-52 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
// Defines the VLE e_rlw instruction.
// [Req: SRS020]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 118, Table 3-13]
def E_RLW : XForm_6<31, 280, (outs gprc:$RA), (ins gprc:$RST, gprc:$RB),
                    "e_rlw $RA, $RST, $RB", IIC_IntRotate, []>;
// E_RLWI is the 32-bit VLE instruction e_rlwi.
// VLEPEM lists opcode column 0x7C000270 for e_rlwi.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 118
//     e_rlwi 0x7C000270
//
// Applicability:
//   VLE 32-bit form. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 118 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// e_rlwi is the X form 0x7C000270: primary opcode 31, extended opcode 312.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-52 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
// Defines the VLE e_rlwi instruction.
// [Req: SRS020]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 118, Table 3-13]
def E_RLWI : XForm_10<31, 312, (outs gprc:$RA), (ins gprc:$RST, u5imm:$RB),
                      "e_rlwi $RA, $RST, $RB", IIC_IntRotate, []>;
// E_SRWI is the 32-bit VLE instruction e_srwi.
// VLEPEM lists opcode column 0x7C000470 for e_srwi.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 118
//     e_srwi 0x7C000470
//
// Applicability:
//   VLE 32-bit form. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 118 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// e_srwi is the X form 0x7C000470: primary opcode 31, extended opcode 568.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-53 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
// Defines the VLE e_srwi instruction.
// [Req: SRS020]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 118, Table 3-13]
def E_SRWI : XForm_10<31, 568, (outs gprc:$RA), (ins gprc:$RST, u5imm:$RB),
                      "e_srwi $RA, $RST, $RB", IIC_IntShift, []>;
let Defs = [CR0] in {
// E_SLWI_rec is the record form of e_slwi.
// PDF p. 118 prints 0x7C000070 for e_slwi and marks the mnemonic with a record-form bracket.
// This definition sets the record bit. The opened cell does not print that bit as 1.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//   e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//   VLEPEM, Rev. 0, 07/2007
//   Instruction set table
//   PDF p. 118
//   e_slwi record form
//
// Applicability:
//   VLE record form of an instruction whose Rc=0 word is already checked.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_PARTIAL
//
// Verification:
//   The opcode column on PDF p. 118 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// e_slwi. is e_slwi with Rc (bit 31) set, so it is the X form 0x7C000071.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-53 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
// Defines the VLE e_slwi. instruction.
// E_SLWI_rec is the record form of e_slwi.
def E_SLWI_rec : XForm_10<31, 56, (outs gprc:$RA), (ins gprc:$RST, u5imm:$RB),
                          "e_slwi. $RA, $RST, $RB", IIC_IntShift, []>,
                 isRecordForm;
// E_RLW_rec is the record form of e_rlw.
// PDF p. 118 prints 0x7C000230 for e_rlw and marks the mnemonic with a record-form bracket.
// This definition sets the record bit. The opened cell does not print that bit as 1.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//   e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//   VLEPEM, Rev. 0, 07/2007
//   Instruction set table
//   PDF p. 118
//   e_rlw record form
//
// Applicability:
//   VLE record form of an instruction whose Rc=0 word is already checked.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_PARTIAL
//
// Verification:
//   The opcode column on PDF p. 118 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// e_rlw. is e_rlw with Rc (bit 31) set, so it is the X form 0x7C000231.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-52 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
// Defines the VLE e_rlw. instruction.
// E_RLW_rec is the record form of e_rlw.
def E_RLW_rec : XForm_6<31, 280, (outs gprc:$RA), (ins gprc:$RST, gprc:$RB),
                        "e_rlw. $RA, $RST, $RB", IIC_IntRotate, []>,
                isRecordForm;
// E_RLWI_rec is the record form of e_rlwi.
// PDF p. 118 prints 0x7C000270 for e_rlwi and marks the mnemonic with a record-form bracket.
// This definition sets the record bit. The opened cell does not print that bit as 1.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//   e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//   VLEPEM, Rev. 0, 07/2007
//   Instruction set table
//   PDF p. 118
//   e_rlwi record form
//
// Applicability:
//   VLE record form of an instruction whose Rc=0 word is already checked.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_PARTIAL
//
// Verification:
//   The opcode column on PDF p. 118 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// e_rlwi. is e_rlwi with Rc (bit 31) set, so it is the X form 0x7C000271.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-52 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
// Defines the VLE e_rlwi. instruction.
// E_RLWI_rec is the record form of e_rlwi.
def E_RLWI_rec : XForm_10<31, 312, (outs gprc:$RA), (ins gprc:$RST, u5imm:$RB),
                          "e_rlwi. $RA, $RST, $RB", IIC_IntRotate, []>,
                 isRecordForm;
// E_SRWI_rec is the record form of e_srwi.
// PDF p. 118 prints 0x7C000470 for e_srwi and marks the mnemonic with a record-form bracket.
// This definition sets the record bit. The opened cell does not print that bit as 1.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//   e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//   VLEPEM, Rev. 0, 07/2007
//   Instruction set table
//   PDF p. 118
//   e_srwi record form
//
// Applicability:
//   VLE record form of an instruction whose Rc=0 word is already checked.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_PARTIAL
//
// Verification:
//   The opcode column on PDF p. 118 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// e_srwi. is e_srwi with Rc (bit 31) set, so it is the X form 0x7C000471.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-53 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
// Defines the VLE e_srwi. instruction.
// E_SRWI_rec is the record form of e_srwi.
def E_SRWI_rec : XForm_10<31, 568, (outs gprc:$RA), (ins gprc:$RST, u5imm:$RB),
                          "e_srwi. $RA, $RST, $RB", IIC_IntShift, []>,
                 isRecordForm;
}
}

//===----------------------------------------------------------------------===//
// 32-bit condition register instructions (XL form)
//===----------------------------------------------------------------------===//

let hasSideEffects = 0 in {
// E_MCRF is the 32-bit VLE instruction e_mcrf.
// VLEPEM lists opcode column 0x7C000020 for e_mcrf.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 117
//     e_mcrf 0x7C000020
//
// Applicability:
//   VLE 32-bit form. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 117 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// e_mcrf is the XL form 0x7C000020: primary opcode 31, extended opcode 16.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-52 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
// Defines the VLE e_mcrf instruction.
// [Req: SRS020]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 117, Table 3-13]
def E_MCRF : XLForm_3<31, 16, (outs crrc:$BF), (ins crrc:$BFA),
                      "e_mcrf $BF, $BFA", IIC_BrMCR>;

// e_crnor, e_crandc, e_crxor, e_crnand, e_crand, e_creqv, e_crorc, e_cror
// (VLEPEM ch. 3; Table B-3: 7C000042-7C000382). They name any CR bit.
multiclass VLECRLogical<bits<10> xo, string mnemonic> {
  // Defines the N A M E definition used by the e200 PowerPC target.
  def NAME : XLForm_1<31, xo, (outs crbitrc:$CRD),
                      (ins crbitrc:$CRA, crbitrc:$CRB),
                      mnemonic # " $CRD, $CRA, $CRB", IIC_BrCR, []>;
}
// E_CRNOR is the VLE instruction e_crnor.
// VLEPEM lists opcode column 0x7C000042 for e_crnor.
// XLForm_1 puts extended opcode 33 in bits 21:30 and zero in bit 31.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//   e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//   VLEPEM, Rev. 0, 07/2007
//   Instruction set table
//   PDF p. 117
//   e_crnor 0x7C000042
//
// Applicability:
//   VLE XL form. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 117 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// e_crnor is the XL form 0x7C000042: primary opcode 31, extended opcode 33.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-52 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
// Defines the VLE e_crnor instruction.
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 117, Table 3-13]
defm E_CRNOR : VLECRLogical<33, "e_crnor">;
// E_CRANDC is the VLE instruction e_crandc.
// VLEPEM lists opcode column 0x7C000102 for e_crandc.
// XLForm_1 puts extended opcode 129 in bits 21:30 and zero in bit 31.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//   e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//   VLEPEM, Rev. 0, 07/2007
//   Instruction set table
//   PDF p. 117
//   e_crandc 0x7C000102
//
// Applicability:
//   VLE XL form. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 117 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// e_crandc is the XL form 0x7C000102: primary opcode 31, extended opcode 129.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-52 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
// Defines the VLE e_crandc instruction.
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 117, Table 3-13]
defm E_CRANDC : VLECRLogical<129, "e_crandc">;
// E_CRXOR is the VLE instruction e_crxor.
// VLEPEM lists opcode column 0x7C000182 for e_crxor.
// XLForm_1 puts extended opcode 193 in bits 21:30 and zero in bit 31.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//   e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//   VLEPEM, Rev. 0, 07/2007
//   Instruction set table
//   PDF p. 117
//   e_crxor 0x7C000182
//
// Applicability:
//   VLE XL form. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 117 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// e_crxor is the XL form 0x7C000182: primary opcode 31, extended opcode 193.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-52 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
// Defines the VLE e_crxor instruction.
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 117, Table 3-13]
defm E_CRXOR : VLECRLogical<193, "e_crxor">;
// E_CRNAND is the VLE instruction e_crnand.
// VLEPEM lists opcode column 0x7C0001C2 for e_crnand.
// XLForm_1 puts extended opcode 225 in bits 21:30 and zero in bit 31.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//   e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//   VLEPEM, Rev. 0, 07/2007
//   Instruction set table
//   PDF p. 117
//   e_crnand 0x7C0001C2
//
// Applicability:
//   VLE XL form. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 117 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// e_crnand is the XL form 0x7C0001C2: primary opcode 31, extended opcode 225.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-52 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
// Defines the VLE e_crnand instruction.
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 117, Table 3-13]
defm E_CRNAND : VLECRLogical<225, "e_crnand">;
// E_CRAND is the VLE instruction e_crand.
// VLEPEM lists opcode column 0x7C000202 for e_crand.
// XLForm_1 puts extended opcode 257 in bits 21:30 and zero in bit 31.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//   e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//   VLEPEM, Rev. 0, 07/2007
//   Instruction set table
//   PDF p. 117
//   e_crand 0x7C000202
//
// Applicability:
//   VLE XL form. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 117 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// e_crand is the XL form 0x7C000202: primary opcode 31, extended opcode 257.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-52 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
// Defines the VLE e_crand instruction.
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 117, Table 3-13]
defm E_CRAND : VLECRLogical<257, "e_crand">;
// E_CREQV is the VLE instruction e_creqv.
// VLEPEM lists opcode column 0x7C000242 for e_creqv.
// XLForm_1 puts extended opcode 289 in bits 21:30 and zero in bit 31.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//   e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//   VLEPEM, Rev. 0, 07/2007
//   Instruction set table
//   PDF p. 117
//   e_creqv 0x7C000242
//
// Applicability:
//   VLE XL form. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 117 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// e_creqv is the XL form 0x7C000242: primary opcode 31, extended opcode 289.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-52 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
// Defines the VLE e_creqv instruction.
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 117, Table 3-13]
defm E_CREQV : VLECRLogical<289, "e_creqv">;
// E_CRORC is the VLE instruction e_crorc.
// VLEPEM lists opcode column 0x7C000342 for e_crorc.
// XLForm_1 puts extended opcode 417 in bits 21:30 and zero in bit 31.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//   e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//   VLEPEM, Rev. 0, 07/2007
//   Instruction set table
//   PDF p. 117
//   e_crorc 0x7C000342
//
// Applicability:
//   VLE XL form. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 117 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// e_crorc is the XL form 0x7C000342: primary opcode 31, extended opcode 417.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-52 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
// Defines the VLE e_crorc instruction.
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 117, Table 3-13]
defm E_CRORC : VLECRLogical<417, "e_crorc">;
// E_CROR is the VLE instruction e_cror.
// VLEPEM lists opcode column 0x7C000382 for e_cror.
// XLForm_1 puts extended opcode 449 in bits 21:30 and zero in bit 31.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//   e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//   VLEPEM, Rev. 0, 07/2007
//   Instruction set table
//   PDF p. 117
//   e_cror 0x7C000382
//
// Applicability:
//   VLE XL form. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 117 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// e_cror is the XL form 0x7C000382: primary opcode 31, extended opcode 449.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-52 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
// Defines the VLE e_cror instruction.
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 117, Table 3-13]
defm E_CROR : VLECRLogical<449, "e_cror">;
}

//===----------------------------------------------------------------------===//
// 32-bit immediate instructions (I16A, I16L and LI20 forms)
//===----------------------------------------------------------------------===//

let hasSideEffects = 0 in {
// e_add2i., e_add2is, e_cmp16i, e_mull2i, e_cmpl16i, e_cmph16i, e_cmphl16i
// (VLEPEM ch. 3; Table B-3: 70008800-7000B800). The two-operand forms
// update RA; the compares set CR0.
// e_add2i. is the I16A form 0x70008800 with XO 0x11 in bits 16:20. The 16-bit
// immediate is split: bits 0:4 in 6:10 and bits 5:15 in 21:31.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-51 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
let Defs = [CR0] in
// E_ADD2I_rec is the 32-bit VLE instruction e_add2i..
// VLEPEM lists opcode column 0x70008800 for e_add2i..
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 116
//     e_add2i. 0x70008800
//
// Applicability:
//   VLE 32-bit form. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 116 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE e_add2i. instruction.
// [Req: SRS020]
// [Req: SRS028]
def E_ADD2I_rec : VLEForm_I16A<0x11, (outs gprc:$RA),
                               (ins gprc:$RAi, vles16imm16d:$IMM),
                               "e_add2i. $RA, $IMM", IIC_IntGeneral>,
                  RegConstraint<"$RAi = $RA">;
// E_ADD2IS is the 32-bit VLE instruction e_add2is.
// VLEPEM lists opcode column 0x70009000 for e_add2is.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 116
//     e_add2is 0x70009000
//
// Applicability:
//   VLE 32-bit form. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 116 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// e_add2is is the I16A form 0x70009000 with XO 0x12 in bits 16:20. The 16-bit
// immediate is split: bits 0:4 in 6:10 and bits 5:15 in 21:31.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-51 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
// Defines the VLE e_add2is instruction.
// [Req: SRS020]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 116, Table 3-13]
def E_ADD2IS : VLEForm_I16A<0x12, (outs gprc:$RA),
                            (ins gprc:$RAi, vles16imm16d:$IMM),
                            "e_add2is $RA, $IMM", IIC_IntSimple>,
               RegConstraint<"$RAi = $RA">;
// e_cmp16i is the I16A form 0x70009800 with XO 0x13 in bits 16:20. The 16-bit
// immediate is split: bits 0:4 in 6:10 and bits 5:15 in 21:31.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-51 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
let Defs = [CR0] in
// E_CMP16I is the 32-bit VLE instruction e_cmp16i.
// VLEPEM lists opcode column 0x70009800 for e_cmp16i.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 117
//     e_cmp16i 0x70009800
//
// Applicability:
//   VLE 32-bit form. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 117 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE e_cmp16i instruction.
// [Req: SRS020]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 117, Table B-2]
def E_CMP16I : VLEForm_I16A<0x13, (outs), (ins gprc:$RA, vles16imm16d:$IMM),
                            "e_cmp16i $RA, $IMM", IIC_IntCompare>;
// E_MULL2I is the 32-bit VLE instruction e_mull2i.
// VLEPEM lists opcode column 0x7000A000 for e_mull2i.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 118
//     e_mull2i 0x7000A000
//
// Applicability:
//   VLE 32-bit form. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 118 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// e_mull2i is the I16A form 0x7000A000 with XO 0x14 in bits 16:20. The 16-bit
// immediate is split: bits 0:4 in 6:10 and bits 5:15 in 21:31.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-52 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
// Defines the VLE e_mull2i instruction.
// [Req: SRS020]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 118, Table 3-13]
def E_MULL2I : VLEForm_I16A<0x14, (outs gprc:$RA),
                            (ins gprc:$RAi, vles16imm16d:$IMM),
                            "e_mull2i $RA, $IMM", IIC_IntMulLI>,
               RegConstraint<"$RAi = $RA">;
let Defs = [CR0] in {
// E_CMPL16I is the 32-bit VLE instruction e_cmpl16i.
// VLEPEM lists opcode column 0x7000A800 for e_cmpl16i.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 117
//     e_cmpl16i 0x7000A800
//
// Applicability:
//   VLE 32-bit form. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 117 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// e_cmpl16i is the I16A form 0x7000A800 with XO 0x15 in bits 16:20. The 16-bit
// immediate is split: bits 0:4 in 6:10 and bits 5:15 in 21:31.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-52 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
// Defines the VLE e_cmpl16i instruction.
// [Req: SRS020]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 117, Table 3-13]
def E_CMPL16I : VLEForm_I16A<0x15, (outs), (ins gprc:$RA, vleu16imm16d:$IMM),
                             "e_cmpl16i $RA, $IMM", IIC_IntCompare>;
// E_CMPH16I is the 32-bit VLE instruction e_cmph16i.
// VLEPEM lists opcode column 0x7000B000 for e_cmph16i.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 117
//     e_cmph16i 0x7000B000
//
// Applicability:
//   VLE 32-bit form. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 117 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// e_cmph16i is the I16A form 0x7000B000 with XO 0x16 in bits 16:20. The 16-bit
// immediate is split: bits 0:4 in 6:10 and bits 5:15 in 21:31.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-51 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
// Defines the VLE e_cmph16i instruction.
// [Req: SRS020]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 117, Table 3-13]
def E_CMPH16I : VLEForm_I16A<0x16, (outs), (ins gprc:$RA, vles16imm16d:$IMM),
                             "e_cmph16i $RA, $IMM", IIC_IntCompare>;
// E_CMPHL16I is the 32-bit VLE instruction e_cmphl16i.
// VLEPEM lists opcode column 0x7000B800 for e_cmphl16i.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 117
//     e_cmphl16i 0x7000B800
//
// Applicability:
//   VLE 32-bit form. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 117 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// e_cmphl16i is the I16A form 0x7000B800 with XO 0x17 in bits 16:20. The 16-bit
// immediate is split: bits 0:4 in 6:10 and bits 5:15 in 21:31.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-51 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
// Defines the VLE e_cmphl16i instruction.
// [Req: SRS020]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 117, Table 3-13]
def E_CMPHL16I : VLEForm_I16A<0x17, (outs),
                              (ins gprc:$RA, vleu16imm16d:$IMM),
                              "e_cmphl16i $RA, $IMM", IIC_IntCompare>;
}

// E_OR2I is the 32-bit VLE instruction e_or2i.
// VLEPEM lists opcode column 0x7000C000 for e_or2i.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 118
//     e_or2i 0x7000C000
//
// Applicability:
//   VLE 32-bit form. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 118 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// e_or2i, e_and2i., e_or2is, e_lis, e_and2is. (VLEPEM ch. 3; Table B-3:
// 7000C000-7000E800).
// e_or2i is the I16L form 0x7000C000 with XO 0x18 in bits 16:20 and RD in bits
// 6:10. UI bits 0:4 go in 11:15 and bits 5:15 in 21:31.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-52 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
// Defines the VLE e_or2i instruction.
// [Req: SRS020]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 118, Table B-3]
def E_OR2I : VLEForm_I16L<0x18, (outs gprc:$RT),
                          (ins gprc:$RTi, vleu16imm16a:$IMM),
                          "e_or2i $RT, $IMM", IIC_IntSimple>,
             RegConstraint<"$RTi = $RT">;
// e_and2i. is the I16L form 0x7000C800 with XO 0x19 in bits 16:20 and RD in
// bits 6:10. UI bits 0:4 go in 11:15 and bits 5:15 in 21:31.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-51 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
let Defs = [CR0] in
// E_AND2I_rec is the 32-bit VLE instruction e_and2i..
// VLEPEM lists opcode column 0x7000C800 for e_and2i..
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 116
//     e_and2i. 0x7000C800
//
// Applicability:
//   VLE 32-bit form. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 116 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE e_and2i. instruction.
// [Req: SRS020]
// [Req: SRS028]
def E_AND2I_rec : VLEForm_I16L<0x19, (outs gprc:$RT),
                               (ins gprc:$RTi, vleu16imm16a:$IMM),
                               "e_and2i. $RT, $IMM", IIC_IntGeneral>,
                  RegConstraint<"$RTi = $RT">;
// E_OR2IS is the 32-bit VLE instruction e_or2is.
// VLEPEM lists opcode column 0x7000D000 for e_or2is.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 118
//     e_or2is 0x7000D000
//
// Applicability:
//   VLE 32-bit form. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 118 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// e_or2is is the I16L form 0x7000D000 with XO 0x1A in bits 16:20 and RD in bits
// 6:10. UI bits 0:4 go in 11:15 and bits 5:15 in 21:31.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-52 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
// Defines the VLE e_or2is instruction.
// [Req: SRS020]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 118, Table 3-13]
def E_OR2IS : VLEForm_I16L<0x1A, (outs gprc:$RT),
                           (ins gprc:$RTi, vleu16imm16a:$IMM),
                           "e_or2is $RT, $IMM", IIC_IntSimple>,
              RegConstraint<"$RTi = $RT">;
// e_lis is the I16L form 0x7000E000 with XO 0x1C in bits 16:20 and RD in bits
// 6:10. UI bits 0:4 go in 11:15 and bits 5:15 in 21:31.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-52 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
let isReMaterializable = 1, isAsCheapAsAMove = 1, isMoveImm = 1 in
// E_LIS is the 32-bit VLE instruction e_lis.
// VLEPEM lists opcode column 0x7000E000 for e_lis.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 117
//     e_lis 0x7000E000
//
// Applicability:
//   VLE 32-bit form. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 117 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE e_lis instruction.
// [Req: SRS020]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 117, Table B-2]
def E_LIS : VLEForm_I16L<0x1C, (outs gprc:$RT), (ins vleu16imm16a:$IMM),
                         "e_lis $RT, $IMM", IIC_IntSimple>;
// e_and2is. is the I16L form 0x7000E800 with XO 0x1D in bits 16:20 and RD in
// bits 6:10. UI bits 0:4 go in 11:15 and bits 5:15 in 21:31.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-51 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
let Defs = [CR0] in
// E_AND2IS_rec is the 32-bit VLE instruction e_and2is..
// VLEPEM lists opcode column 0x7000E800 for e_and2is..
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 117
//     e_and2is. 0x7000E800
//
// Applicability:
//   VLE 32-bit form. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 117 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE e_and2is. instruction.
// [Req: SRS020]
// [Req: SRS028]
def E_AND2IS_rec : VLEForm_I16L<0x1D, (outs gprc:$RT),
                                (ins gprc:$RTi, vleu16imm16a:$IMM),
                                "e_and2is. $RT, $IMM", IIC_IntGeneral>,
                   RegConstraint<"$RTi = $RT">;

// e_li is the LI20 form 0x70000000 with bit 16 clear. LI20 is split: bits 4:8
// in 11:15, bits 0:3 in 17:20 and bits 9:19 in 21:31.
// Reference Part Number: e200z3coreRM
// Reference Location: Table 3-13, page 3-52 (e200z3 instruction list)
// Reference Revision: Rev. 2, 06/2008
// FIXME: Authoritative core reference required.
let isReMaterializable = 1, isAsCheapAsAMove = 1, isMoveImm = 1 in
// E_LI is the 32-bit VLE instruction e_li.
// VLEPEM lists opcode column 0x70000000 for e_li.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 117
//     e_li 0x70000000
//
// Applicability:
//   VLE 32-bit form. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 117 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE e_li instruction.
// [Req: SRS020]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 117, Table B-2]
def E_LI : VLEForm_LI20<(outs gprc:$RT), (ins vles20imm:$LI20),
                        "e_li $RT, $LI20", IIC_IntSimple>;
}

//===----------------------------------------------------------------------===//
// e200z4 and e200z7 additions
//===----------------------------------------------------------------------===//

// Volatile Context Save/Restore (e200z4 RM 3.15, Table 3-4; e200z7 RM 3.14):
// D8 form with bits 6:10 selecting the register set and XO 0x10 (load) or
// 0x11 (store). The GPR form transfers r0 and r3-r12, the SPR form CR, LR,
// CTR and XER, and the others the save/restore register pairs.
class VLEForm_D8_volatile<bits<5> set, bits<8> xo, dag OOL, dag IOL,
                          string asmstr>
    : I<6, OOL, IOL, asmstr, IIC_LdStLMW>, MemriOp {
  bits<5> RA;
  bits<8> D8;

  let Inst{6...10} = set;
  let Inst{11...15} = RA;
  let Inst{16...23} = xo;
  let Inst{24...31} = D8;
}

// Defines the V L E Volatile Context class used by the e200 PowerPC target.
multiclass VLEVolatileContext<bits<5> set, string regs> {
  let mayLoad = 1 in
  // Defines the VLE e_lmv instruction.
  // [Req: SRS020]
  // [Req: SRS028]
  def E_LMV # NAME : VLEForm_D8_volatile<set, 0x10, (outs),
                                          (ins (vlememd8 $D8, $RA):$addr),
                                          "e_lmv" # regs # "w $addr">;
  let mayStore = 1 in
  // Defines the VLE e_stmv instruction.
  // [Req: SRS020]
  // [Req: SRS028]
  def E_STMV # NAME : VLEForm_D8_volatile<set, 0x11, (outs),
                                           (ins (vlememd8 $D8, $RA):$addr),
                                           "e_stmv" # regs # "w $addr">;
}

let Predicates = [HasVLE, HasVolatileContext], hasSideEffects = 1 in {
// GPRW is the volatile-context load and store pair.
// The opened diagram uses 000110 00000 and extended opcode 0x10 for the load, 0x11 for the store.
// The multiclass uses that set field, extended opcode 0x10 for the load, and 0x11 for the store.
//
// Requirements:
//   SRS023
//
// References:
//   Freescale:
//   e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
//   e200z4RM, Rev. 0, 10/2009
//   Section 3.15
//   PDF p. 108
//   GPRW bit string
//
// Applicability:
//   Volatile context save and restore. The manual supports e200z446n3.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The diagram on PDF p. 108 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE gpr instruction.
// [Reference: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf, p. 108, Section 3.15]
defm GPRW : VLEVolatileContext<0, "gpr">;
// SPRW is the volatile-context load and store pair.
// The opened diagram uses 000110 00001 and extended opcode 0x10 for the load, 0x11 for the store.
// The multiclass uses that set field, extended opcode 0x10 for the load, and 0x11 for the store.
//
// Requirements:
//   SRS023
//
// References:
//   Freescale:
//   e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
//   e200z4RM, Rev. 0, 10/2009
//   Section 3.15
//   PDF p. 110
//   SPRW bit string
//
// Applicability:
//   Volatile context save and restore. The manual supports e200z446n3.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The diagram on PDF p. 110 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE spr instruction.
// [Reference: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf, p. 110, Section 3.15]
defm SPRW : VLEVolatileContext<1, "spr">;
// SRRW is the volatile-context load and store pair.
// The opened diagram uses 000110 00100 and extended opcode 0x10 for the load, 0x11 for the store.
// The multiclass uses that set field, extended opcode 0x10 for the load, and 0x11 for the store.
//
// Requirements:
//   SRS023
//
// References:
//   Freescale:
//   e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
//   e200z4RM, Rev. 0, 10/2009
//   Section 3.15
//   PDF p. 111
//   SRRW bit string
//
// Applicability:
//   Volatile context save and restore. The manual supports e200z446n3.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The diagram on PDF p. 111 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE srr instruction.
// [Reference: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf, p. 111, Section 3.15]
defm SRRW : VLEVolatileContext<4, "srr">;
// CSRRW is the volatile-context load and store pair.
// The opened diagram uses 000110 00101 and extended opcode 0x10 on PDF p. 112, and 0x11 on PDF p. 113.
// The multiclass uses that set field, extended opcode 0x10 for the load, and 0x11 for the store.
//
// Requirements:
//   SRS023
//
// References:
//   Freescale:
//   e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
//   e200z4RM, Rev. 0, 10/2009
//   Section 3.15
//   PDF p. 112
//   CSRRW bit string
//
// Applicability:
//   Volatile context save and restore. The manual supports e200z446n3.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The diagram on PDF p. 112 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE csrr instruction.
// [Reference: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf, p. 112, Section 3.15]
defm CSRRW : VLEVolatileContext<5, "csrr">;
// DSRRW is the volatile-context load and store pair.
// The opened diagram uses 000110 00110 and extended opcode 0x10 on PDF p. 113, and 0x11 on PDF p. 114.
// The multiclass uses that set field, extended opcode 0x10 for the load, and 0x11 for the store.
//
// Requirements:
//   SRS023
//
// References:
//   Freescale:
//   e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
//   e200z4RM, Rev. 0, 10/2009
//   Section 3.15
//   PDF p. 113
//   DSRRW bit string
//
// Applicability:
//   Volatile context save and restore. The manual supports e200z446n3.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The diagram on PDF p. 113 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE dsrr instruction.
// [Reference: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf, p. 113, Section 3.15]
defm DSRRW : VLEVolatileContext<6, "dsrr">;
// MCSRRW is the volatile-context MCSRR load and store pair.
// PDF p. 114 shows e_lmvmcsrrw as 000110 00111 with extended opcode 0x10.
// PDF p. 115 describes e_stmvmcsrrw. The extracted text does not include that store bit string.
//
// Requirements:
//   SRS023
//
// References:
//   Freescale:
//   e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
//   e200z4RM, Rev. 0, 10/2009
//   Section 3.15
//   PDF p. 114
//   e_lmvmcsrrw bit string
//
// Applicability:
//   Volatile context save and restore. The manual supports e200z446n3.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_PARTIAL
//
// Verification:
//   PDF p. 114 and PDF p. 115 were read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE mcsrr instruction.
// [Reference: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf, p. 114, Section 3.15]
defm MCSRRW : VLEVolatileContext<7, "mcsrr">;
}

// e_dnh (e200z4 RM 3.11.1; e200z7 RM 3.10.1): Debug Notify Halt in VLE pages.
let Predicates = [HasVLE, HasDNH], hasSideEffects = 1 in
// E_DNH is the VLE instruction e_dnh.
// PDF p. 101 says e_dnh halts when EDBCR[DNH_EN] is set and otherwise raises an illegal-instruction exception.
// The extracted page does not show the opcode word. The definition's extended opcode 97 was not confirmed from it.
//
// Requirements:
//   SRS023
//
// References:
//   Freescale:
//   e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
//   e200z4RM, Rev. 0, 10/2009
//   Section 3.11.1
//   PDF p. 101
//   e_dnh behavior
//
// Applicability:
//   VLE debug notify halt. The manual supports e200z446n3.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_PARTIAL
//
// Verification:
//   PDF p. 101 was read. The opcode word was not on the extracted text. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE e_dnh instruction.
// E_DNH is the VLE instruction e_dnh.
// [Reference: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf, p. 101, Section 3.11.1]
def E_DNH : XFXForm_DUI<31, 97, (outs), (ins u5imm:$DUI, u10imm:$DUIS),
                        "e_dnh $DUI, $DUIS", IIC_BrB>;

// e_sc ELEV (Power ISA 2.07B Book VLE 4.3, ESC form): primary opcode 31,
// ELEV in bits 16:20 and extended opcode 36. ELEV values above 1 are
// reserved and bits 16:19 are treated as reserved, so ELEV is bit 20; without
// Embedded.Hypervisor the instruction behaves as if ELEV = 0.
let Predicates = [HasVLE, HasVLESC], hasSideEffects = 1 in
// E_SC is the VLE instruction e_sc.
// The VLEPEM opcode tables that were opened do not list e_sc.
// The definition fixes primary opcode 31 and extended opcode 36. Those bits were not read from a controlled page in this pass.
//
// Requirements:
//   SRS005
//
// References:
//   None.
//
// Applicability:
//   VLE system call. An encoding page was not opened.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SOURCE_MISSING
//
// Verification:
//   The opcode tables that were opened do not list this word. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE e_sc instruction.
// E_SC is the VLE instruction e_sc.
def E_SC : I<31, (outs), (ins u1imm:$ELEV), "e_sc $ELEV", IIC_SprSC> {
  bits<1> ELEV;
  let Inst{6...19} = 0;
  let Inst{20} = ELEV;
  let Inst{21...30} = 36;
  let Inst{31} = 0;
}

} // DecoderNamespace = "VLE", Predicates = [HasVLE], VLE = 1

// se_dnh (e200z4 RM 3.11.1; e200z7 RM 3.10.1).
let Predicates = [HasVLE, HasDNH], hasSideEffects = 1 in
// SE_DNH is the VLE instruction se_dnh.
// e200z4RM section 3.11.1 names se_dnh and says it halts when EDBCR[DNH_EN] is set.
// The opened pages do not show the 16-bit word. The definition's 0x000F was not confirmed from them.
//
// Requirements:
//   SRS023
//
// References:
//   Freescale:
//     e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
//     e200z4RM, Rev. 0, 10/2009
//     Section 3.11.1
//     PDF p. 102
//     se_dnh behavior
//
// Applicability:
//   VLE 16-bit C form. The manual supports e200z446n3.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_PARTIAL
//
// Verification:
//   PDF p. 102 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Instruction behavior traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_dnh instruction.
// [Req: SRS019]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf, p. 102, section 3.11.1]
def SE_DNH : VLEForm_C<0x000F, "se_dnh", IIC_BrB>;

//===----------------------------------------------------------------------===//
// 16-bit branches (BD8 form)
//===----------------------------------------------------------------------===//

// se_b[l], se_bc (VLEPEM ch. 3; Table B-3: E800, E000). se_bc tests a bit of
// CR0. With LK = 1, CIA + 2 is placed into the LR (VLEPEM 2.1.2).
let isBranch = 1, isTerminator = 1, hasSideEffects = 0 in {
let isBarrier = 1 in
// SE_B is the VLE instruction se_b.
// VLEPEM lists it as BD8_b with opcode column 0xE800.
// That column uses zeros in the operand fields. The definition uses the same opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction set table
//     PDF p. 133
//     se_b 0xE800
//
// Applicability:
//   VLE short form BD8_b. Core availability is not on this table row.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode column on PDF p. 133 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_b instruction.
// [Req: SRS019]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 133, Table B-2]
def SE_B : VLEForm_BD8_b<0, (outs), (ins vlebrtarget8:$BD8), "se_b $BD8">;
// SE_BC is the VLE instruction se_bc.
// PDF p. 45 shows bits 0 through 4 as 11100, then BO16, BI16, and BD8. The class fixes those opcode bits.
// The definition uses that encoding. Operand fields other than the record or link bit are not in this sentence.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction diagram
//     PDF p. 45
//     se_bc
//
// Applicability:
//   VLE instruction se_bc. Core availability is not on this page.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The diagram on PDF p. 45 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_bc instruction.
// [Req: SRS019]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 45, instruction diagram]
def SE_BC : VLEForm_BD8_bc<(outs),
                           (ins u1imm:$BO16, vlecr0bitrc:$BI16,
                                vlebrtarget8:$BD8),
                           "se_bc $BO16, $BI16, $BD8">;
}
let isCall = 1, hasSideEffects = 0, Defs = [LR], Uses = [RM] in
// SE_BL is the VLE instruction se_bl.
// PDF p. 44 shows bits 0 through 6 as 1110100 and bit 7 as LK. LK = 1 with BD8 = 0 is the word 0xE900.
// The definition uses that encoding. Operand fields other than the record or link bit are not in this sentence.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     VLEPEM, Rev. 0, 07/2007
//     Instruction diagram
//     PDF p. 44
//     se_bl
//
// Applicability:
//   VLE instruction se_bl. Core availability is not on this page.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The diagram on PDF p. 44 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE se_bl instruction.
// [Req: SRS019]
// [Req: SRS028]
// [Req: SRS030]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 44, instruction diagram]
def SE_BL : VLEForm_BD8_b<1, (outs), (ins vlebrtarget8:$BD8), "se_bl $BD8">;

// Assembler-only twins of se_b, se_bc and se_bl for a branch written without
// a size (b, bl, and the CR0 forms of beq and the other conditional
// mnemonics). They encode as se_b, se_bc and se_bl; the assembler backend
// relaxes them to e_b, e_bc and e_bl when the target is outside the BD8 range
// or not resolved at assembly time. The code generator never selects them.
// Implements: SRS039
let isCodeGenOnly = 1 in {
let isBranch = 1, isTerminator = 1, hasSideEffects = 0 in {
let isBarrier = 1 in
def SE_B_RELAX : VLEForm_BD8_b<0, (outs), (ins vlebrtarget8:$BD8),
                               "se_b $BD8">;
def SE_BC_RELAX : VLEForm_BD8_bc<(outs),
                                 (ins u1imm:$BO16, vlecr0bitrc:$BI16,
                                      vlebrtarget8:$BD8),
                                 "se_bc $BO16, $BI16, $BD8">;
}
let isCall = 1, hasSideEffects = 0, Defs = [LR], Uses = [RM] in
def SE_BL_RELAX : VLEForm_BD8_b<1, (outs), (ins vlebrtarget8:$BD8),
                                "se_bl $BD8">;
}

//===----------------------------------------------------------------------===//
// Records the e200 behavior covered by PPCInstrVLE.
// [Req: SRS025]
// Simplified branch mnemonics (VLEPIM Rev. 1, Appendix A.4 and A.5)
//===----------------------------------------------------------------------===//

let Predicates = [HasVLE] in {
// e_b<cond>[l] [crS,] target and se_b<cond> target (VLEPIM Tables A-13 to
// A-15). crS defaults to CR0 and must be CR0 for the 16-bit form. The printer
// writes these forms itself, so the aliases are parse-only.
// Defines the V L E Branch Mnemonic class used by the e200 PowerPC target.
// [Req: SRS019]
// [Req: SRS028]
multiclass VLEBranchMnemonic<string cond, int bibo, bit bo16, Register cr0bit> {
  // Defines the VLE e_b instruction.
  def : InstAlias<"e_b" # cond # " $cc, $dst",
                  (E_BCC (vlepred bibo, vlecrrc:$cc), vlebrtarget15:$dst), 0>;
  // Defines the VLE e_b instruction.
  def : InstAlias<"e_b" # cond # " $dst",
                  (E_BCC (vlepred bibo, CR0), vlebrtarget15:$dst), 0>;
  // Defines the VLE e_b instruction.
  def : InstAlias<"e_b" # cond # "l $cc, $dst",
                  (E_BCCL (vlepred bibo, vlecrrc:$cc), vlebrtarget15:$dst), 0>;
  // Defines the VLE e_b instruction.
  def : InstAlias<"e_b" # cond # "l $dst",
                  (E_BCCL (vlepred bibo, CR0), vlebrtarget15:$dst), 0>;
  // Defines the VLE se_b instruction.
  def : InstAlias<"se_b" # cond # " $dst",
                  (SE_BC bo16, cr0bit, vlebrtarget8:$dst), 0>;
}
// Defines the VLE lt instruction.
defm : VLEBranchMnemonic<"lt", 12, 1, CR0LT>;
// Defines the VLE le instruction.
defm : VLEBranchMnemonic<"le", 36, 0, CR0GT>;
// Defines the VLE eq instruction.
defm : VLEBranchMnemonic<"eq", 76, 1, CR0EQ>;
// Defines the VLE ge instruction.
defm : VLEBranchMnemonic<"ge", 4, 0, CR0LT>;
// Defines the VLE gt instruction.
defm : VLEBranchMnemonic<"gt", 44, 1, CR0GT>;
// Defines the VLE nl instruction.
defm : VLEBranchMnemonic<"nl", 4, 0, CR0LT>;
// Defines the VLE ne instruction. se_bne is se_bc 0, 2 (VLEPIM Table A-15).
// Implements: SRS290
defm : VLEBranchMnemonic<"ne", 68, 0, CR0EQ>;
// Defines the VLE ng instruction.
defm : VLEBranchMnemonic<"ng", 36, 0, CR0GT>;
// Defines the VLE so instruction.
defm : VLEBranchMnemonic<"so", 108, 1, CR0UN>;
// Defines the VLE ns instruction.
defm : VLEBranchMnemonic<"ns", 100, 0, CR0UN>;
// Defines the VLE un instruction.
defm : VLEBranchMnemonic<"un", 108, 1, CR0UN>;
// Defines the VLE nu instruction.
defm : VLEBranchMnemonic<"nu", 100, 0, CR0UN>;

// e_bdnz[l], e_bdz[l] (VLEPIM Table A-23): BO32 2 and 3 with no CR bit.
// Defines the VLE e_bdnz instruction.
def : InstAlias<"e_bdnz $dst", (E_BC 2, CR0LT, vlebrtarget15:$dst), 0>;
// Defines the VLE e_bdnzl instruction.
def : InstAlias<"e_bdnzl $dst", (E_BCL 2, CR0LT, vlebrtarget15:$dst), 0>;
// Defines the VLE e_bdz instruction.
def : InstAlias<"e_bdz $dst", (E_BC 3, CR0LT, vlebrtarget15:$dst), 0>;
// Defines the VLE e_bdzl instruction.
def : InstAlias<"e_bdzl $dst", (E_BCL 3, CR0LT, vlebrtarget15:$dst), 0>;

// e_bt[l], e_bf[l], se_bt, se_bf (VLEPIM Table A-23).
// Defines the VLE e_bt instruction.
def : InstAlias<"e_bt $bi, $dst",
                (E_BC 1, vlecrbitrc:$bi, vlebrtarget15:$dst), 0>;
// Defines the VLE e_bf instruction.
def : InstAlias<"e_bf $bi, $dst",
                (E_BC 0, vlecrbitrc:$bi, vlebrtarget15:$dst), 0>;
// Defines the VLE e_btl instruction.
def : InstAlias<"e_btl $bi, $dst",
                (E_BCL 1, vlecrbitrc:$bi, vlebrtarget15:$dst), 0>;
// Defines the VLE e_bfl instruction.
def : InstAlias<"e_bfl $bi, $dst",
                (E_BCL 0, vlecrbitrc:$bi, vlebrtarget15:$dst), 0>;
// Defines the VLE se_bt instruction.
def : InstAlias<"se_bt $bi, $dst",
                (SE_BC 1, vlecr0bitrc:$bi, vlebrtarget8:$dst), 0>;
// Defines the VLE se_bf instruction.
def : InstAlias<"se_bf $bi, $dst",
                (SE_BC 0, vlecr0bitrc:$bi, vlebrtarget8:$dst), 0>;

// se_nop and e_nop (VLEPIM Rev. 1, A.9.1 and Table A-23). In VLE code nop is
// se_nop, as with GNU as -mvle.
// Defines the VLE se_nop instruction.
def : InstAlias<"se_nop", (SE_OR R0, R0)>;
// Defines the VLE e_nop instruction.
def : InstAlias<"e_nop", (E_ORI R0, R0, 0)>;

// e_sc with no operand is e_sc 0 (Power ISA 2.07B Book VLE 4.3, Programming
// Note), as sc is sc 0.
let Predicates = [HasVLE, HasVLESC] in
// Defines the VLE e_sc instruction.
def : InstAlias<"e_sc", (E_SC 0)>;
// Defines the VLE nop instruction.
def : InstAlias<"nop", (SE_OR R0, R0), 0>;

// VLE code reads the time base with mfspr: VLEPEM Table B-3 has no mftb, and
// mftb and mftbu are extended mnemonics for mfspr 268 and 269 (Power ISA
// 2.07B, Table 134; e200z4 RM, Table 2-15).
// Defines the VLE mftb instruction.
// 2.07B, Table 134; e200z4 RM, Table 2-15).
def : InstAlias<"mftb $Rx", (MFSPR gprc:$Rx, 268), 0>;
// Defines the VLE mftbl instruction.
def : InstAlias<"mftbl $Rx", (MFSPR gprc:$Rx, 268), 0>;
// Defines the VLE mftbu instruction.
def : InstAlias<"mftbu $Rx", (MFSPR gprc:$Rx, 269), 0>;
} // Predicates = [HasVLE]

//===----------------------------------------------------------------------===//
// Other simplified mnemonics (VLEPIM Rev. 1, Appendix A and Table A-23)
//===----------------------------------------------------------------------===//

// Assembler pseudos whose operands the asm parser computes before emitting
// the real instruction (PPCAsmParser::processInstruction).
// Defines the V L E Asm Pseudo class used by the e200 PowerPC target.
// [Req: SRS025]
class VLEAsmPseudo<string asm, dag iops> : PPCAsmPseudo<asm, iops> {
  let Predicates = [HasVLE];
}

// E_ROTRWI is an assembler pseudo.
// The assembler parser expands it before emitting a real instruction.
// The simplified-mnemonic table named in the nearby comment was not opened for this definition.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   None.
//
// Applicability:
//   Assembler syntax. The emitted opcode is the instruction it expands to.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   IMPLEMENTATION_DERIVED
//
// Verification:
//   The definition was read. The cited simplified-mnemonic page was not opened. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Rotate and shift (VLEPIM A.3, Table A-23).
// Defines the VLE e_rotrwi instruction.
// [Req: SRS025]
def E_ROTRWI : VLEAsmPseudo<"e_rotrwi $rA, $rS, $n",
                            (ins gprc:$rA, gprc:$rS, u5imm:$n)>;
// E_CLRRWI is an assembler pseudo.
// The assembler parser expands it before emitting a real instruction.
// The simplified-mnemonic table named in the nearby comment was not opened for this definition.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   None.
//
// Applicability:
//   Assembler syntax. The emitted opcode is the instruction it expands to.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   IMPLEMENTATION_DERIVED
//
// Verification:
//   The definition was read. The cited simplified-mnemonic page was not opened. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE e_clrrwi instruction.
// [Req: SRS025]
def E_CLRRWI : VLEAsmPseudo<"e_clrrwi $rA, $rS, $n",
                            (ins gprc:$rA, gprc:$rS, u5imm:$n)>;
// E_EXTLWI is an assembler pseudo.
// The assembler parser expands it before emitting a real instruction.
// The simplified-mnemonic table named in the nearby comment was not opened for this definition.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   None.
//
// Applicability:
//   Assembler syntax. The emitted opcode is the instruction it expands to.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   IMPLEMENTATION_DERIVED
//
// Verification:
//   The definition was read. The cited simplified-mnemonic page was not opened. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE e_extlwi instruction.
// [Req: SRS025]
def E_EXTLWI : VLEAsmPseudo<"e_extlwi $rA, $rS, $n, $b",
                            (ins gprc:$rA, gprc:$rS, u5imm:$n, u5imm:$b)>;
// E_EXTRWI is an assembler pseudo.
// The assembler parser expands it before emitting a real instruction.
// The simplified-mnemonic table named in the nearby comment was not opened for this definition.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   None.
//
// Applicability:
//   Assembler syntax. The emitted opcode is the instruction it expands to.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   IMPLEMENTATION_DERIVED
//
// Verification:
//   The definition was read. The cited simplified-mnemonic page was not opened. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE e_extrwi instruction.
// [Req: SRS025]
def E_EXTRWI : VLEAsmPseudo<"e_extrwi $rA, $rS, $n, $b",
                            (ins gprc:$rA, gprc:$rS, u5imm:$n, u5imm:$b)>;
// E_INSLWI is an assembler pseudo.
// The assembler parser expands it before emitting a real instruction.
// The simplified-mnemonic table named in the nearby comment was not opened for this definition.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   None.
//
// Applicability:
//   Assembler syntax. The emitted opcode is the instruction it expands to.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   IMPLEMENTATION_DERIVED
//
// Verification:
//   The definition was read. The cited simplified-mnemonic page was not opened. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE e_inslwi instruction.
// [Req: SRS025]
def E_INSLWI : VLEAsmPseudo<"e_inslwi $rA, $rS, $n, $b",
                            (ins gprc:$rA, gprc:$rS, u5imm:$n, u5imm:$b)>;
// E_INSRWI is an assembler pseudo.
// The assembler parser expands it before emitting a real instruction.
// The simplified-mnemonic table named in the nearby comment was not opened for this definition.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   None.
//
// Applicability:
//   Assembler syntax. The emitted opcode is the instruction it expands to.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   IMPLEMENTATION_DERIVED
//
// Verification:
//   The definition was read. The cited simplified-mnemonic page was not opened. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE e_insrwi instruction.
// [Req: SRS025]
def E_INSRWI : VLEAsmPseudo<"e_insrwi $rA, $rS, $n, $b",
                            (ins gprc:$rA, gprc:$rS, u5imm:$n, u5imm:$b)>;
// E_CLRLSLWI is an assembler pseudo.
// The assembler parser expands it before emitting a real instruction.
// The simplified-mnemonic table named in the nearby comment was not opened for this definition.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   None.
//
// Applicability:
//   Assembler syntax. The emitted opcode is the instruction it expands to.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   IMPLEMENTATION_DERIVED
//
// Verification:
//   The definition was read. The cited simplified-mnemonic page was not opened. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE e_clrlslwi instruction.
// [Req: SRS025]
def E_CLRLSLWI : VLEAsmPseudo<"e_clrlslwi $rA, $rS, $b, $n",
                              (ins gprc:$rA, gprc:$rS, u5imm:$b, u5imm:$n)>;

// E_SUB16I is an assembler pseudo.
// The assembler parser expands it before emitting a real instruction.
// The simplified-mnemonic table named in the nearby comment was not opened for this definition.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   None.
//
// Applicability:
//   Assembler syntax. The emitted opcode is the instruction it expands to.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   IMPLEMENTATION_DERIVED
//
// Verification:
//   The definition was read. The cited simplified-mnemonic page was not opened. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Subtract immediate (VLEPIM A.2.1, Table A-1): the add immediate forms with
// the value negated.
// Defines the VLE e_sub16i instruction.
// [Req: SRS025]
def E_SUB16I : VLEAsmPseudo<"e_sub16i $rD, $rA, $imm",
                            (ins gprc:$rD, gprc:$rA, s16imm:$imm)>;
// E_SUB2I_rec is an assembler pseudo.
// The assembler parser expands it before emitting a real instruction.
// The simplified-mnemonic table named in the nearby comment was not opened for this definition.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   None.
//
// Applicability:
//   Assembler syntax. The emitted opcode is the instruction it expands to.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   IMPLEMENTATION_DERIVED
//
// Verification:
//   The definition was read. The cited simplified-mnemonic page was not opened. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE e_sub2i. instruction.
// [Req: SRS025]
def E_SUB2I_rec : VLEAsmPseudo<"e_sub2i. $rA, $imm",
                               (ins gprc:$rA, s16imm:$imm)>;
// E_SUB2IS is an assembler pseudo.
// The assembler parser expands it before emitting a real instruction.
// The simplified-mnemonic table named in the nearby comment was not opened for this definition.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   None.
//
// Applicability:
//   Assembler syntax. The emitted opcode is the instruction it expands to.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   IMPLEMENTATION_DERIVED
//
// Verification:
//   The definition was read. The cited simplified-mnemonic page was not opened. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE e_sub2is instruction.
// [Req: SRS025]
def E_SUB2IS : VLEAsmPseudo<"e_sub2is $rA, $imm", (ins gprc:$rA, s16imm:$imm)>;
// E_SUBI is an assembler pseudo.
// The assembler parser expands it before emitting a real instruction.
// The simplified-mnemonic table named in the nearby comment was not opened for this definition.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   None.
//
// Applicability:
//   Assembler syntax. The emitted opcode is the instruction it expands to.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   IMPLEMENTATION_DERIVED
//
// Verification:
//   The definition was read. The cited simplified-mnemonic page was not opened. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE e_subi instruction.
// [Req: SRS025]
def E_SUBI : VLEAsmPseudo<"e_subi $rD, $rA, $imm",
                          (ins gprc:$rD, gprc:$rA, s32imm:$imm)>;
// E_SUBIC is an assembler pseudo.
// The assembler parser expands it before emitting a real instruction.
// The simplified-mnemonic table named in the nearby comment was not opened for this definition.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   None.
//
// Applicability:
//   Assembler syntax. The emitted opcode is the instruction it expands to.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   IMPLEMENTATION_DERIVED
//
// Verification:
//   The definition was read. The cited simplified-mnemonic page was not opened. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE e_subic instruction.
// [Req: SRS025]
def E_SUBIC : VLEAsmPseudo<"e_subic $rD, $rA, $imm",
                           (ins gprc:$rD, gprc:$rA, s32imm:$imm)>;
// E_SUBIC_rec is an assembler pseudo.
// The assembler parser expands it before emitting a real instruction.
// The simplified-mnemonic table named in the nearby comment was not opened for this definition.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   None.
//
// Applicability:
//   Assembler syntax. The emitted opcode is the instruction it expands to.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   IMPLEMENTATION_DERIVED
//
// Verification:
//   The definition was read. The cited simplified-mnemonic page was not opened. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE e_subic. instruction.
// [Req: SRS025]
def E_SUBIC_rec : VLEAsmPseudo<"e_subic. $rD, $rA, $imm",
                               (ins gprc:$rD, gprc:$rA, s32imm:$imm)>;

// E_CMPWI is an assembler pseudo.
// The assembler parser expands it before emitting a real instruction.
// The simplified-mnemonic table named in the nearby comment was not opened for this definition.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   None.
//
// Applicability:
//   Assembler syntax. The emitted opcode is the instruction it expands to.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   IMPLEMENTATION_DERIVED
//
// Verification:
//   The definition was read. The cited simplified-mnemonic page was not opened. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Compare word (VLEPIM A.6, Table A-18): CR0 uses the 16-bit immediate forms
// and the other fields the SCI8 forms.
// Defines the VLE e_cmpwi instruction.
// [Req: SRS025]
def E_CMPWI : VLEAsmPseudo<"e_cmpwi $cr, $rA, $imm",
                           (ins vlecrrc:$cr, gprc:$rA, s32imm:$imm)>;
// E_CMPLWI is an assembler pseudo.
// The assembler parser expands it before emitting a real instruction.
// The simplified-mnemonic table named in the nearby comment was not opened for this definition.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   None.
//
// Applicability:
//   Assembler syntax. The emitted opcode is the instruction it expands to.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   IMPLEMENTATION_DERIVED
//
// Verification:
//   The definition was read. The cited simplified-mnemonic page was not opened. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the VLE e_cmplwi instruction.
// [Req: SRS025]
def E_CMPLWI : VLEAsmPseudo<"e_cmplwi $cr, $rA, $imm",
                            (ins vlecrrc:$cr, gprc:$rA, s32imm:$imm)>;

// E_LA is an assembler pseudo.
// The assembler parser expands it before emitting a real instruction.
// The simplified-mnemonic table named in the nearby comment was not opened for this definition.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   None.
//
// Applicability:
//   Assembler syntax. The emitted opcode is the instruction it expands to.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   IMPLEMENTATION_DERIVED
//
// Verification:
//   The definition was read. The cited simplified-mnemonic page was not opened. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Load address (VLEPIM A.9.2): e_la rD,d(rA) is e_add16i rD,rA,d.
// Defines the VLE e_la instruction.
// [Req: SRS025]
def E_LA : VLEAsmPseudo<"e_la $rD, $addr",
                        (ins gprc:$rD, (memri $d, $rA):$addr)> {
  let TSFlags{10} = 1; // MemriOp: the operand is written d(rA).
}

let Predicates = [HasVLE] in {
// Defines the VLE e_rotlwi instruction.
def : InstAlias<"e_rotlwi $rA, $rS, $n",
                (E_RLWINM gprc:$rA, gprc:$rS, u5imm:$n, 0, 31), 0>;
// Defines the VLE e_clrlwi instruction.
def : InstAlias<"e_clrlwi $rA, $rS, $n",
                (E_RLWINM gprc:$rA, gprc:$rS, 0, u5imm:$n, 31), 0>;
// Defines the VLE e_cmpwi instruction.
def : InstAlias<"e_cmpwi $rA, $imm",
                (E_CMP16I gprc:$rA, vles16imm16d:$imm), 0>;
// Defines the VLE e_cmplwi instruction.
def : InstAlias<"e_cmplwi $rA, $imm",
                (E_CMPL16I gprc:$rA, vleu16imm16d:$imm), 0>;
}

//===----------------------------------------------------------------------===//
// Code generation pseudos
//===----------------------------------------------------------------------===//

// The fence after an acquire load, as CFENCE: compare the loaded value with
// itself, branch on the result to the next instruction, then isync. VLE branch
// conditionals test only CR0-CR3 (VLEPEM 2.3.2), so this one uses CR0 where
// CFENCE uses CR7.
let Defs = [CR0], Itinerary = IIC_LdStSync in
// CFENCE_VLE is an LLVM selection construct.
// Compiler fence expanded after register allocation. It is not a VLE opcode.
// No architectural opcode is claimed for this definition.
//
// Requirements:
//   N/A - Internal LLVM implementation detail.
//
// References:
//   None.
//
// Applicability:
//   Internal to instruction selection.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   N/A
//
// Verification:
//   The definition was read. No architectural page is claimed. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// CFENCE_VLE is an LLVM selection construct.
def CFENCE_VLE : PPCPostRAExpPseudo<(outs), (ins gprc:$cr)>;
