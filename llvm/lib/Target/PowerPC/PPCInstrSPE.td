//=======-- PPCInstrSPE.td - The PowerPC SPE Extension -*- tablegen -*-=======//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//
//
// This file describes the Signal Processing Engine extension to
// the PowerPC instruction set.
//
//===----------------------------------------------------------------------===//

class EFXForm_1<bits<11> xo, dag OOL, dag IOL, string asmstr,
               InstrItinClass itin, list<dag> pattern> :
               I<4, OOL, IOL, asmstr, itin> {
  bits<5> RT;
  bits<5> RA;
  bits<5> RB;

  let Pattern = pattern;

  let Inst{6...10}  = RT;
  let Inst{11...15} = RA;
  let Inst{16...20} = RB;
  let Inst{21...31} = xo;
}

class EFXForm_2<bits<11> xo, dag OOL, dag IOL, string asmstr,
               InstrItinClass itin, list<dag> pattern> :
               EFXForm_1<xo, OOL, IOL, asmstr, itin, pattern> {
  let RB = 0;
}

class EFXForm_2a<bits<11> xo, dag OOL, dag IOL, string asmstr,
               InstrItinClass itin, list<dag> pattern> :
               EFXForm_1<xo, OOL, IOL, asmstr, itin, pattern> {
  let RA = 0;
}

class EFXForm_3<bits<11> xo, dag OOL, dag IOL, string asmstr,
              InstrItinClass itin> :
              I<4, OOL, IOL, asmstr, itin> {
  bits<3> crD;
  bits<5> RA;
  bits<5> RB;

  let Inst{6...8}  = crD;
  let Inst{9...10}  = 0;
  let Inst{11...15} = RA;
  let Inst{16...20} = RB;
  let Inst{21...31} = xo;
}

class EVXForm_1<bits<11> xo, dag OOL, dag IOL, string asmstr,
               InstrItinClass itin, list<dag> pattern> :
               I<4, OOL, IOL, asmstr, itin> {
  bits<5> RT;
  bits<5> RA;
  bits<5> RB;

  let Pattern = pattern;

  let Inst{6...10}  = RT;
  let Inst{11...15} = RA;
  let Inst{16...20} = RB;
  let Inst{21...31} = xo;
}

class EVXForm_2<bits<11> xo, dag OOL, dag IOL, string asmstr,
               InstrItinClass itin, list<dag> pattern> :
               EVXForm_1<xo, OOL, IOL, asmstr, itin, pattern> {
  let RB = 0;
}

class EVXForm_2a<bits<11> xo, dag OOL, dag IOL, string asmstr,
               InstrItinClass itin, list<dag> pattern> :
               EVXForm_1<xo, OOL, IOL, asmstr, itin, pattern> {
  let RA = 0;
}

class EVXForm_3<bits<11> xo, dag OOL, dag IOL, string asmstr,
              InstrItinClass itin, list<dag> pattern> :
              I<4, OOL, IOL, asmstr, itin> {
  bits<3> crD;
  bits<5> RA;
  bits<5> RB;

  let Pattern = pattern;

  let Inst{6...8}  = crD;
  let Inst{9...10}  = 0;
  let Inst{11...15} = RA;
  let Inst{16...20} = RB;
  let Inst{21...31} = xo;
}

class EVXForm_4<bits<8> xo, dag OOL, dag IOL, string asmstr,
               InstrItinClass itin, list<dag> pattern> :
               I<4, OOL, IOL, asmstr, itin> {
  bits<3> crD;
  bits<5> RA;
  bits<5> RB;
  bits<5> RT;

  let Pattern = pattern;

  let Inst{6...10}  = RT;
  let Inst{11...15} = RA;
  let Inst{16...20} = RB;
  let Inst{21...28} = xo;
  let Inst{29...31} = crD;
}

class EVXForm_D<bits<11> xo, dag OOL, dag IOL, string asmstr,
               InstrItinClass itin, list<dag> pattern> :
               I<4, OOL, IOL, asmstr, itin>, MemriOp {
  bits<5> RT;
  bits<5> RA;
  bits<5> D;

  let Pattern = pattern;

  let Inst{6...10}  = RT;
  let Inst{11...15} = RA;
  let Inst{16...20} = D;
  let Inst{21...31} = xo;
}

let DecoderNamespace = "SPE", Predicates = [HasSPE] in {

// brinc is primary opcode 4 with extended opcode 0x20F in bits 21-31. e200z4RM
// lists it with the SPE APU integer simple instructions, not with the EFPU
// opcodes. e200z759n3CRM Table 6-8 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.1, Table 7-11, page 7-207
// Reference Revision: Rev. 0, 10/2009
let Predicates = [HasSPE, HasSPEVector] in
// BRINC is the SPE instruction brinc.
// SPEPEM Table B-1 lists extended opcode 527 for brinc.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 319
//     brinc extended opcode 527
//
// Applicability:
//   SPE or embedded floating-point instruction brinc.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 319 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// BRINC is the SPE instruction brinc.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 319, Table B-1]
def BRINC          : EVXForm_1<527, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
                               "brinc $RT, $RA, $RB", IIC_IntSimple, []>;

// Double-precision floating point: SPE.Embedded Float Scalar Double, absent
// from the single-precision units (FeatureSPFP).
let Predicates = [HasSPE, HasSPEFloatDouble] in {
// EFDABS is the SPE instruction efdabs.
// SPEPEM Table B-1 lists extended opcode 740 for efdabs.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 319
//     efdabs extended opcode 740
//
// Applicability:
//   SPE or embedded floating-point instruction efdabs.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 319 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// efdabs is primary opcode 4 with extended opcode 0x2E4 in bits 21-31. e200z4
// reserves 0x2E0-0x2FF (bits 21-28 0b010111xx) for EFP double precision and
// does not implement it.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6, Table 6-15, page 6-114
// Reference Revision: Rev. 0, 10/2009
// FIXME: Authoritative core reference required.
// EFDABS is the SPE instruction efdabs.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 319, Table B-1]
def EFDABS         : EFXForm_2<740, (outs sperc:$RT), (ins sperc:$RA),
                                "efdabs $RT, $RA", IIC_FPDGeneral,
                                [(set f64:$RT, (fabs f64:$RA))]>;

// EFDADD is the SPE instruction efdadd.
// SPEPEM Table B-1 lists extended opcode 736 for efdadd.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 319
//     efdadd extended opcode 736
//
// Applicability:
//   SPE or embedded floating-point instruction efdadd.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 319 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// efdadd is primary opcode 4 with extended opcode 0x2E0 in bits 21-31. e200z4
// reserves 0x2E0-0x2FF (bits 21-28 0b010111xx) for EFP double precision and
// does not implement it.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6, Table 6-15, page 6-114
// Reference Revision: Rev. 0, 10/2009
// FIXME: Authoritative core reference required.
// EFDADD is the SPE instruction efdadd.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 319, Table B-1]
def EFDADD         : EFXForm_1<736, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                                "efdadd $RT, $RA, $RB", IIC_FPAddSub,
                                [(set f64:$RT, (any_fadd f64:$RA, f64:$RB))]>;

// EFDCFS is the SPE instruction efdcfs.
// SPEPEM Table B-1 lists extended opcode 751 for efdcfs.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 319
//     efdcfs extended opcode 751
//
// Applicability:
//   SPE or embedded floating-point instruction efdcfs.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 319 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// efdcfs is primary opcode 4 with extended opcode 0x2EF in bits 21-31. e200z4
// reserves 0x2E0-0x2FF (bits 21-28 0b010111xx) for EFP double precision and
// does not implement it.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6, Table 6-15, page 6-114
// Reference Revision: Rev. 0, 10/2009
// FIXME: Authoritative core reference required.
// EFDCFS is the SPE instruction efdcfs.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 319, Table B-1]
def EFDCFS         : EFXForm_2a<751, (outs sperc:$RT), (ins spe4rc:$RB),
                                "efdcfs $RT, $RB", IIC_FPDGeneral,
                                [(set f64:$RT, (any_fpextend f32:$RB))]>;

// EFDCFSF is the SPE instruction efdcfsf.
// SPEPEM Table B-1 lists extended opcode 755 for efdcfsf.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 319
//     efdcfsf extended opcode 755
//
// Applicability:
//   SPE or embedded floating-point instruction efdcfsf.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 319 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// efdcfsf is primary opcode 4 with extended opcode 0x2F3 in bits 21-31. e200z4
// reserves 0x2E0-0x2FF (bits 21-28 0b010111xx) for EFP double precision and
// does not implement it.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6, Table 6-15, page 6-114
// Reference Revision: Rev. 0, 10/2009
// FIXME: Authoritative core reference required.
// EFDCFSF is the SPE instruction efdcfsf.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 319, Table B-1]
def EFDCFSF        : EFXForm_2a<755, (outs sperc:$RT), (ins spe4rc:$RB),
                                "efdcfsf $RT, $RB", IIC_FPDGeneral, []>;

// EFDCFSI is the SPE instruction efdcfsi.
// SPEPEM Table B-1 lists extended opcode 753 for efdcfsi.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 319
//     efdcfsi extended opcode 753
//
// Applicability:
//   SPE or embedded floating-point instruction efdcfsi.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 319 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// efdcfsi is primary opcode 4 with extended opcode 0x2F1 in bits 21-31. e200z4
// reserves 0x2E0-0x2FF (bits 21-28 0b010111xx) for EFP double precision and
// does not implement it.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6, Table 6-15, page 6-114
// Reference Revision: Rev. 0, 10/2009
// FIXME: Authoritative core reference required.
// EFDCFSI is the SPE instruction efdcfsi.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 319, Table B-1]
def EFDCFSI        : EFXForm_2a<753, (outs sperc:$RT), (ins gprc:$RB),
                                "efdcfsi $RT, $RB", IIC_FPDGeneral,
                                [(set f64:$RT, (any_sint_to_fp i32:$RB))]>;

// EFDCFSID is the SPE instruction efdcfsid.
// PDF p. 84 shows efdcfsid with the 11-bit extended opcode 739.
// The definition uses that extended opcode. Operand fields are not fixed opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Instruction diagram
//     PDF p. 84
//     efdcfsid extended opcode 739
//
// Applicability:
//   SPE instruction efdcfsid.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The diagram on PDF p. 84 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// efdcfsid is primary opcode 4 with extended opcode 0x2E3 in bits 21-31. e200z4
// reserves 0x2E0-0x2FF (bits 21-28 0b010111xx) for EFP double precision and
// does not implement it.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6, Table 6-15, page 6-114
// Reference Revision: Rev. 0, 10/2009
// FIXME: Authoritative core reference required.
// EFDCFSID is the SPE instruction efdcfsid.
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 84, Table 6-15]
def EFDCFSID       : EFXForm_2a<739, (outs sperc:$RT), (ins gprc:$RB),
                                "efdcfsid $RT, $RB", IIC_FPDGeneral,
                                []>;

// EFDCFUF is the SPE instruction efdcfuf.
// SPEPEM Table B-1 lists extended opcode 754 for efdcfuf.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 319
//     efdcfuf extended opcode 754
//
// Applicability:
//   SPE or embedded floating-point instruction efdcfuf.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 319 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// efdcfuf is primary opcode 4 with extended opcode 0x2F2 in bits 21-31. e200z4
// reserves 0x2E0-0x2FF (bits 21-28 0b010111xx) for EFP double precision and
// does not implement it.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6, Table 6-15, page 6-114
// Reference Revision: Rev. 0, 10/2009
// FIXME: Authoritative core reference required.
// EFDCFUF is the SPE instruction efdcfuf.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 319, Table B-1]
def EFDCFUF        : EFXForm_2a<754, (outs sperc:$RT), (ins spe4rc:$RB),
                                "efdcfuf $RT, $RB", IIC_FPDGeneral, []>;

// EFDCFUI is the SPE instruction efdcfui.
// SPEPEM Table B-1 lists extended opcode 752 for efdcfui.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 319
//     efdcfui extended opcode 752
//
// Applicability:
//   SPE or embedded floating-point instruction efdcfui.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 319 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// efdcfui is primary opcode 4 with extended opcode 0x2F0 in bits 21-31. e200z4
// reserves 0x2E0-0x2FF (bits 21-28 0b010111xx) for EFP double precision and
// does not implement it.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6, Table 6-15, page 6-114
// Reference Revision: Rev. 0, 10/2009
// FIXME: Authoritative core reference required.
// EFDCFUI is the SPE instruction efdcfui.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 319, Table B-1]
def EFDCFUI        : EFXForm_2a<752, (outs sperc:$RT), (ins gprc:$RB),
                                "efdcfui $RT, $RB", IIC_FPDGeneral,
                                [(set f64:$RT, (any_uint_to_fp i32:$RB))]>;

// EFDCFUID is the SPE instruction efdcfuid.
// PDF p. 87 shows efdcfuid with the 11-bit extended opcode 738.
// The definition uses that extended opcode. Operand fields are not fixed opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Instruction diagram
//     PDF p. 87
//     efdcfuid extended opcode 738
//
// Applicability:
//   SPE instruction efdcfuid.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The diagram on PDF p. 87 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// efdcfuid is primary opcode 4 with extended opcode 0x2E2 in bits 21-31. e200z4
// reserves 0x2E0-0x2FF (bits 21-28 0b010111xx) for EFP double precision and
// does not implement it.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6, Table 6-15, page 6-114
// Reference Revision: Rev. 0, 10/2009
// FIXME: Authoritative core reference required.
// EFDCFUID is the SPE instruction efdcfuid.
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 87, Table 6-15]
def EFDCFUID       : EFXForm_2a<738, (outs sperc:$RT), (ins gprc:$RB),
                                "efdcfuid $RT, $RB", IIC_FPDGeneral,
                                []>;

let isCompare = 1 in {
// EFDCMPEQ is the SPE instruction efdcmpeq.
// SPEPEM Table B-1 lists extended opcode 750 for efdcmpeq.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 319
//     efdcmpeq extended opcode 750
//
// Applicability:
//   SPE or embedded floating-point instruction efdcmpeq.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 319 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// efdcmpeq is primary opcode 4 with extended opcode 0x2EE in bits 21-31. e200z4
// reserves 0x2E0-0x2FF (bits 21-28 0b010111xx) for EFP double precision and
// does not implement it.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6, Table 6-15, page 6-114
// Reference Revision: Rev. 0, 10/2009
// FIXME: Authoritative core reference required.
// EFDCMPEQ is the SPE instruction efdcmpeq.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 319, Table B-1]
def EFDCMPEQ       : EFXForm_3<750, (outs crrc:$crD), (ins sperc:$RA, sperc:$RB),
                               "efdcmpeq $crD, $RA, $RB", IIC_FPDGeneral>;
// EFDCMPGT is the SPE instruction efdcmpgt.
// SPEPEM Table B-1 lists extended opcode 748 for efdcmpgt.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 319
//     efdcmpgt extended opcode 748
//
// Applicability:
//   SPE or embedded floating-point instruction efdcmpgt.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 319 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// efdcmpgt is primary opcode 4 with extended opcode 0x2EC in bits 21-31. e200z4
// reserves 0x2E0-0x2FF (bits 21-28 0b010111xx) for EFP double precision and
// does not implement it.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6, Table 6-15, page 6-114
// Reference Revision: Rev. 0, 10/2009
// FIXME: Authoritative core reference required.
// EFDCMPGT is the SPE instruction efdcmpgt.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 319, Table B-1]
def EFDCMPGT       : EFXForm_3<748, (outs crrc:$crD), (ins sperc:$RA, sperc:$RB),
                               "efdcmpgt $crD, $RA, $RB", IIC_FPDGeneral>;
// EFDCMPLT is the SPE instruction efdcmplt.
// SPEPEM Table B-1 lists extended opcode 749 for efdcmplt.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 319
//     efdcmplt extended opcode 749
//
// Applicability:
//   SPE or embedded floating-point instruction efdcmplt.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 319 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// efdcmplt is primary opcode 4 with extended opcode 0x2ED in bits 21-31. e200z4
// reserves 0x2E0-0x2FF (bits 21-28 0b010111xx) for EFP double precision and
// does not implement it.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6, Table 6-15, page 6-114
// Reference Revision: Rev. 0, 10/2009
// FIXME: Authoritative core reference required.
def EFDCMPLT       : EFXForm_3<749, (outs crrc:$crD), (ins sperc:$RA, sperc:$RB),
                               "efdcmplt $crD, $RA, $RB", IIC_FPDGeneral>;
}

// EFDCTSF is the SPE instruction efdctsf.
// SPEPEM Table B-1 lists extended opcode 759 for efdctsf.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 319
//     efdctsf extended opcode 759
//
// Applicability:
//   SPE or embedded floating-point instruction efdctsf.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 319 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// efdctsf is primary opcode 4 with extended opcode 0x2F7 in bits 21-31. e200z4
// reserves 0x2E0-0x2FF (bits 21-28 0b010111xx) for EFP double precision and
// does not implement it.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6, Table 6-15, page 6-114
// Reference Revision: Rev. 0, 10/2009
// FIXME: Authoritative core reference required.
// EFDCTSF is the SPE instruction efdctsf.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 319, Table B-1]
def EFDCTSF        : EFXForm_2a<759, (outs sperc:$RT), (ins spe4rc:$RB),
                                "efdctsf $RT, $RB", IIC_FPDGeneral, []>;

// EFDCTSI is the SPE instruction efdctsi.
// SPEPEM Table B-1 lists extended opcode 757 for efdctsi.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 319
//     efdctsi extended opcode 757
//
// Applicability:
//   SPE or embedded floating-point instruction efdctsi.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 319 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// efdctsi is primary opcode 4 with extended opcode 0x2F5 in bits 21-31. e200z4
// reserves 0x2E0-0x2FF (bits 21-28 0b010111xx) for EFP double precision and
// does not implement it.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6, Table 6-15, page 6-114
// Reference Revision: Rev. 0, 10/2009
// FIXME: Authoritative core reference required.
// EFDCTSI is the SPE instruction efdctsi.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 319, Table B-1]
def EFDCTSI        : EFXForm_2a<757, (outs gprc:$RT), (ins sperc:$RB),
                                "efdctsi $RT, $RB", IIC_FPDGeneral,
                                []>;

// EFDCTSIDZ is the SPE instruction efdctsidz.
// PDF p. 93 shows efdctsidz with the 11-bit extended opcode 747.
// The definition uses that extended opcode. Operand fields are not fixed opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Instruction diagram
//     PDF p. 93
//     efdctsidz extended opcode 747
//
// Applicability:
//   SPE instruction efdctsidz.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The diagram on PDF p. 93 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// efdctsidz is primary opcode 4 with extended opcode 0x2EB in bits 21-31.
// e200z4 reserves 0x2E0-0x2FF (bits 21-28 0b010111xx) for EFP double precision
// and does not implement it.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6, Table 6-15, page 6-114
// Reference Revision: Rev. 0, 10/2009
// FIXME: Authoritative core reference required.
// EFDCTSIDZ is the SPE instruction efdctsidz.
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 93, Table 6-15]
def EFDCTSIDZ      : EFXForm_2a<747, (outs gprc:$RT), (ins sperc:$RB),
                                "efdctsidz $RT, $RB", IIC_FPDGeneral,
                                []>;

// EFDCTSIZ is the SPE instruction efdctsiz.
// SPEPEM Table B-1 lists extended opcode 762 for efdctsiz.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 319
//     efdctsiz extended opcode 762
//
// Applicability:
//   SPE or embedded floating-point instruction efdctsiz.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 319 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// efdctsiz is primary opcode 4 with extended opcode 0x2FA in bits 21-31. e200z4
// reserves 0x2E0-0x2FF (bits 21-28 0b010111xx) for EFP double precision and
// does not implement it.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6, Table 6-15, page 6-114
// Reference Revision: Rev. 0, 10/2009
// FIXME: Authoritative core reference required.
// EFDCTSIZ is the SPE instruction efdctsiz.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 319, Table B-1]
def EFDCTSIZ       : EFXForm_2a<762, (outs gprc:$RT), (ins sperc:$RB),
                                "efdctsiz $RT, $RB", IIC_FPDGeneral,
                                [(set i32:$RT, (any_fp_to_sint f64:$RB))]>;

// EFDCTUF is the SPE instruction efdctuf.
// SPEPEM Table B-1 lists extended opcode 758 for efdctuf.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 320
//     efdctuf extended opcode 758
//
// Applicability:
//   SPE or embedded floating-point instruction efdctuf.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 320 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// efdctuf is primary opcode 4 with extended opcode 0x2F6 in bits 21-31. e200z4
// reserves 0x2E0-0x2FF (bits 21-28 0b010111xx) for EFP double precision and
// does not implement it.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6, Table 6-15, page 6-114
// Reference Revision: Rev. 0, 10/2009
// FIXME: Authoritative core reference required.
// EFDCTUF is the SPE instruction efdctuf.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 320, Table B-1]
def EFDCTUF        : EFXForm_2a<758, (outs sperc:$RT), (ins spe4rc:$RB),
                                "efdctuf $RT, $RB", IIC_FPDGeneral, []>;

// EFDCTUI is the SPE instruction efdctui.
// SPEPEM Table B-1 lists extended opcode 756 for efdctui.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 320
//     efdctui extended opcode 756
//
// Applicability:
//   SPE or embedded floating-point instruction efdctui.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 320 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// efdctui is primary opcode 4 with extended opcode 0x2F4 in bits 21-31. e200z4
// reserves 0x2E0-0x2FF (bits 21-28 0b010111xx) for EFP double precision and
// does not implement it.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6, Table 6-15, page 6-114
// Reference Revision: Rev. 0, 10/2009
// FIXME: Authoritative core reference required.
// EFDCTUI is the SPE instruction efdctui.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 320, Table B-1]
def EFDCTUI        : EFXForm_2a<756, (outs gprc:$RT), (ins sperc:$RB),
                                "efdctui $RT, $RB", IIC_FPDGeneral,
                                []>;

// EFDCTUIDZ is the SPE instruction efdctuidz.
// PDF p. 97 shows efdctuidz with the 11-bit extended opcode 746.
// The definition uses that extended opcode. Operand fields are not fixed opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Instruction diagram
//     PDF p. 97
//     efdctuidz extended opcode 746
//
// Applicability:
//   SPE instruction efdctuidz.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The diagram on PDF p. 97 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// efdctuidz is primary opcode 4 with extended opcode 0x2EA in bits 21-31.
// e200z4 reserves 0x2E0-0x2FF (bits 21-28 0b010111xx) for EFP double precision
// and does not implement it.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6, Table 6-15, page 6-114
// Reference Revision: Rev. 0, 10/2009
// FIXME: Authoritative core reference required.
// EFDCTUIDZ is the SPE instruction efdctuidz.
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 97, Table 6-15]
def EFDCTUIDZ      : EFXForm_2a<746, (outs gprc:$RT), (ins sperc:$RB),
                                "efdctuidz $RT, $RB", IIC_FPDGeneral,
                                []>;

// EFDCTUIZ is the SPE instruction efdctuiz.
// SPEPEM Table B-1 lists extended opcode 760 for efdctuiz.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 320
//     efdctuiz extended opcode 760
//
// Applicability:
//   SPE or embedded floating-point instruction efdctuiz.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 320 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// efdctuiz is primary opcode 4 with extended opcode 0x2F8 in bits 21-31. e200z4
// reserves 0x2E0-0x2FF (bits 21-28 0b010111xx) for EFP double precision and
// does not implement it.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6, Table 6-15, page 6-114
// Reference Revision: Rev. 0, 10/2009
// FIXME: Authoritative core reference required.
// EFDCTUIZ is the SPE instruction efdctuiz.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 320, Table B-1]
def EFDCTUIZ       : EFXForm_2a<760, (outs gprc:$RT), (ins sperc:$RB),
                                "efdctuiz $RT, $RB", IIC_FPDGeneral,
                                [(set i32:$RT, (any_fp_to_uint f64:$RB))]>;

// EFDDIV is the SPE instruction efddiv.
// SPEPEM Table B-1 lists extended opcode 745 for efddiv.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 320
//     efddiv extended opcode 745
//
// Applicability:
//   SPE or embedded floating-point instruction efddiv.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 320 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// efddiv is primary opcode 4 with extended opcode 0x2E9 in bits 21-31. e200z4
// reserves 0x2E0-0x2FF (bits 21-28 0b010111xx) for EFP double precision and
// does not implement it.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6, Table 6-15, page 6-114
// Reference Revision: Rev. 0, 10/2009
// FIXME: Authoritative core reference required.
// EFDDIV is the SPE instruction efddiv.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 320, Table B-1]
def EFDDIV         : EFXForm_1<745, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "efddiv $RT, $RA, $RB", IIC_FPDivD,
                               [(set f64:$RT, (any_fdiv f64:$RA, f64:$RB))]>;

// EFDMUL is the SPE instruction efdmul.
// SPEPEM Table B-1 lists extended opcode 744 for efdmul.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 320
//     efdmul extended opcode 744
//
// Applicability:
//   SPE or embedded floating-point instruction efdmul.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 320 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// efdmul is primary opcode 4 with extended opcode 0x2E8 in bits 21-31. e200z4
// reserves 0x2E0-0x2FF (bits 21-28 0b010111xx) for EFP double precision and
// does not implement it.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6, Table 6-15, page 6-114
// Reference Revision: Rev. 0, 10/2009
// FIXME: Authoritative core reference required.
// EFDMUL is the SPE instruction efdmul.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 320, Table B-1]
def EFDMUL         : EFXForm_1<744, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "efdmul $RT, $RA, $RB", IIC_FPDGeneral,
                               [(set f64:$RT, (any_fmul f64:$RA, f64:$RB))]>;

// EFDNABS is the SPE instruction efdnabs.
// SPEPEM Table B-1 lists extended opcode 741 for efdnabs.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 320
//     efdnabs extended opcode 741
//
// Applicability:
//   SPE or embedded floating-point instruction efdnabs.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 320 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// efdnabs is primary opcode 4 with extended opcode 0x2E5 in bits 21-31. e200z4
// reserves 0x2E0-0x2FF (bits 21-28 0b010111xx) for EFP double precision and
// does not implement it.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6, Table 6-15, page 6-114
// Reference Revision: Rev. 0, 10/2009
// FIXME: Authoritative core reference required.
// EFDNABS is the SPE instruction efdnabs.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 320, Table B-1]
def EFDNABS        : EFXForm_2<741, (outs sperc:$RT), (ins sperc:$RA),
                               "efdnabs $RT, $RA", IIC_FPDGeneral,
                               [(set f64:$RT, (fneg (fabs f64:$RA)))]>;

// EFDNEG is the SPE instruction efdneg.
// SPEPEM Table B-1 lists extended opcode 742 for efdneg.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 320
//     efdneg extended opcode 742
//
// Applicability:
//   SPE or embedded floating-point instruction efdneg.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 320 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// efdneg is primary opcode 4 with extended opcode 0x2E6 in bits 21-31. e200z4
// reserves 0x2E0-0x2FF (bits 21-28 0b010111xx) for EFP double precision and
// does not implement it.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6, Table 6-15, page 6-114
// Reference Revision: Rev. 0, 10/2009
// FIXME: Authoritative core reference required.
// EFDNEG is the SPE instruction efdneg.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 320, Table B-1]
def EFDNEG         : EFXForm_2<742, (outs sperc:$RT), (ins sperc:$RA),
                               "efdneg $RT, $RA", IIC_FPDGeneral,
                               [(set f64:$RT, (fneg f64:$RA))]>;

// EFDSUB is the SPE instruction efdsub.
// SPEPEM Table B-1 lists extended opcode 737 for efdsub.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 320
//     efdsub extended opcode 737
//
// Applicability:
//   SPE or embedded floating-point instruction efdsub.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 320 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// efdsub is primary opcode 4 with extended opcode 0x2E1 in bits 21-31. e200z4
// reserves 0x2E0-0x2FF (bits 21-28 0b010111xx) for EFP double precision and
// does not implement it.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6, Table 6-15, page 6-114
// Reference Revision: Rev. 0, 10/2009
// FIXME: Authoritative core reference required.
// EFDSUB is the SPE instruction efdsub.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 320, Table B-1]
def EFDSUB         : EFXForm_1<737, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "efdsub $RT, $RA, $RB", IIC_FPDGeneral,
                               [(set f64:$RT, (any_fsub f64:$RA, f64:$RB))]>;

let isCompare = 1 in {
// EFDTSTEQ is the SPE instruction efdtsteq.
// SPEPEM Table B-1 lists extended opcode 766 for efdtsteq.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 320
//     efdtsteq extended opcode 766
//
// Applicability:
//   SPE or embedded floating-point instruction efdtsteq.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 320 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// efdtsteq is primary opcode 4 with extended opcode 0x2FE in bits 21-31. e200z4
// reserves 0x2E0-0x2FF (bits 21-28 0b010111xx) for EFP double precision and
// does not implement it.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6, Table 6-15, page 6-114
// Reference Revision: Rev. 0, 10/2009
// FIXME: Authoritative core reference required.
// EFDTSTEQ is the SPE instruction efdtsteq.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 320, Table B-1]
def EFDTSTEQ       : EFXForm_3<766, (outs crrc:$crD), (ins sperc:$RA, sperc:$RB),
                               "efdtsteq $crD, $RA, $RB", IIC_FPDGeneral>;
// EFDTSTGT is the SPE instruction efdtstgt.
// SPEPEM Table B-1 lists extended opcode 764 for efdtstgt.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 320
//     efdtstgt extended opcode 764
//
// Applicability:
//   SPE or embedded floating-point instruction efdtstgt.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 320 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// efdtstgt is primary opcode 4 with extended opcode 0x2FC in bits 21-31. e200z4
// reserves 0x2E0-0x2FF (bits 21-28 0b010111xx) for EFP double precision and
// does not implement it.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6, Table 6-15, page 6-114
// Reference Revision: Rev. 0, 10/2009
// FIXME: Authoritative core reference required.
// EFDTSTGT is the SPE instruction efdtstgt.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 320, Table B-1]
def EFDTSTGT       : EFXForm_3<764, (outs crrc:$crD), (ins sperc:$RA, sperc:$RB),
                               "efdtstgt $crD, $RA, $RB", IIC_FPDGeneral>;
// EFDTSTLT is the SPE instruction efdtstlt.
// SPEPEM Table B-1 lists extended opcode 765 for efdtstlt.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 320
//     efdtstlt extended opcode 765
//
// Applicability:
//   SPE or embedded floating-point instruction efdtstlt.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 320 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// efdtstlt is primary opcode 4 with extended opcode 0x2FD in bits 21-31. e200z4
// reserves 0x2E0-0x2FF (bits 21-28 0b010111xx) for EFP double precision and
// does not implement it.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6, Table 6-15, page 6-114
// Reference Revision: Rev. 0, 10/2009
// FIXME: Authoritative core reference required.
def EFDTSTLT       : EFXForm_3<765, (outs crrc:$crD), (ins sperc:$RA, sperc:$RB),
                               "efdtstlt $crD, $RA, $RB", IIC_FPDGeneral>;
}
} // Predicates = [HasSPE, HasSPEFloatDouble]

// EFSABS is the SPE instruction efsabs.
// SPEPEM Table B-1 lists extended opcode 708 for efsabs.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 320
//     efsabs extended opcode 708
//
// Applicability:
//   SPE or embedded floating-point instruction efsabs.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 320 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Single-precision floating point
// efsabs is primary opcode 4 with extended opcode 0x2C4 in bits 21-31. Bits
// 16-20 must be 0. e200z759n3CRM Table 5-17 and e200z760RM Table 5-17 give the
// same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.2, Table 6-17, page 6-116
// Reference Revision: Rev. 0, 10/2009
// EFSABS is the SPE instruction efsabs.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 320, Table B-1]
def EFSABS         : EFXForm_2<708, (outs spe4rc:$RT), (ins spe4rc:$RA),
                                "efsabs $RT, $RA", IIC_FPSGeneral,
                                [(set f32:$RT, (fabs f32:$RA))]>;

// EFSADD is the SPE instruction efsadd.
// SPEPEM Table B-1 lists extended opcode 704 for efsadd.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 320
//     efsadd extended opcode 704
//
// Applicability:
//   SPE or embedded floating-point instruction efsadd.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 320 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// efsadd is primary opcode 4 with extended opcode 0x2C0 in bits 21-31.
// e200z759n3CRM Table 5-17 and e200z760RM Table 5-17 give the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.2, Table 6-17, page 6-116
// Reference Revision: Rev. 0, 10/2009
// EFSADD is the SPE instruction efsadd.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 320, Table B-1]
def EFSADD         : EFXForm_1<704, (outs spe4rc:$RT), (ins spe4rc:$RA, spe4rc:$RB),
                                "efsadd $RT, $RA, $RB", IIC_FPAddSub,
                                [(set f32:$RT, (any_fadd f32:$RA, f32:$RB))]>;

// efscfd is primary opcode 4 with extended opcode 0x2CF in bits 21-31. Bits
// 11-15 must be 0. e200z4RM marks it "optional, not implemented". e200z759n3CRM
// Table 5-17 and e200z760RM Table 5-17 give the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.2, Table 6-17, page 6-117
// Reference Revision: Rev. 0, 10/2009
let Predicates = [HasSPE, HasSPEFloatDouble] in
// EFSCFD is the SPE instruction efscfd.
// SPEPEM Table B-1 lists extended opcode 719 for efscfd.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 320
//     efscfd extended opcode 719
//
// Applicability:
//   SPE or embedded floating-point instruction efscfd.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 320 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EFSCFD is the SPE instruction efscfd.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 320, Table B-1]
def EFSCFD         : EFXForm_2a<719, (outs spe4rc:$RT), (ins sperc:$RB),
                                "efscfd $RT, $RB", IIC_FPSGeneral,
                                [(set f32:$RT, (any_fpround f64:$RB))]>;

// EFSCFSF is the SPE instruction efscfsf.
// SPEPEM Table B-1 lists extended opcode 723 for efscfsf.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 320
//     efscfsf extended opcode 723
//
// Applicability:
//   SPE or embedded floating-point instruction efscfsf.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 320 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// efscfsf is primary opcode 4 with extended opcode 0x2D3 in bits 21-31. Bits
// 11-15 must be 0. e200z759n3CRM Table 5-17 and e200z760RM Table 5-17 give the
// same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.2, Table 6-17, page 6-117
// Reference Revision: Rev. 0, 10/2009
// EFSCFSF is the SPE instruction efscfsf.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 320, Table B-1]
def EFSCFSF        : EFXForm_2a<723, (outs spe4rc:$RT), (ins spe4rc:$RB),
                                "efscfsf $RT, $RB", IIC_FPSGeneral, []>;

// EFSCFSI is the SPE instruction efscfsi.
// SPEPEM Table B-1 lists extended opcode 721 for efscfsi.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 320
//     efscfsi extended opcode 721
//
// Applicability:
//   SPE or embedded floating-point instruction efscfsi.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 320 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// efscfsi is primary opcode 4 with extended opcode 0x2D1 in bits 21-31. Bits
// 11-15 must be 0. e200z759n3CRM Table 5-17 and e200z760RM Table 5-17 give the
// same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.2, Table 6-17, page 6-117
// Reference Revision: Rev. 0, 10/2009
// EFSCFSI is the SPE instruction efscfsi.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 320, Table B-1]
def EFSCFSI        : EFXForm_2a<721, (outs spe4rc:$RT), (ins gprc:$RB),
                                "efscfsi $RT, $RB", IIC_FPSGeneral,
                                [(set f32:$RT, (any_sint_to_fp i32:$RB))]>;

// EFSCFUF is the SPE instruction efscfuf.
// SPEPEM Table B-1 lists extended opcode 722 for efscfuf.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 320
//     efscfuf extended opcode 722
//
// Applicability:
//   SPE or embedded floating-point instruction efscfuf.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 320 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// efscfuf is primary opcode 4 with extended opcode 0x2D2 in bits 21-31. Bits
// 11-15 must be 0. e200z759n3CRM Table 5-17 and e200z760RM Table 5-17 give the
// same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.2, Table 6-17, page 6-117
// Reference Revision: Rev. 0, 10/2009
// EFSCFUF is the SPE instruction efscfuf.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 320, Table B-1]
def EFSCFUF        : EFXForm_2a<722, (outs spe4rc:$RT), (ins spe4rc:$RB),
                                "efscfuf $RT, $RB", IIC_FPSGeneral, []>;

// EFSCFUI is the SPE instruction efscfui.
// SPEPEM Table B-1 lists extended opcode 720 for efscfui.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 320
//     efscfui extended opcode 720
//
// Applicability:
//   SPE or embedded floating-point instruction efscfui.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 320 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// efscfui is primary opcode 4 with extended opcode 0x2D0 in bits 21-31. Bits
// 11-15 must be 0. e200z759n3CRM Table 5-17 and e200z760RM Table 5-17 give the
// same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.2, Table 6-17, page 6-117
// Reference Revision: Rev. 0, 10/2009
// EFSCFUI is the SPE instruction efscfui.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 320, Table B-1]
def EFSCFUI        : EFXForm_2a<720, (outs spe4rc:$RT), (ins gprc:$RB),
                                "efscfui $RT, $RB", IIC_FPSGeneral,
                                [(set f32:$RT, (any_uint_to_fp i32:$RB))]>;

let isCompare = 1 in {
// EFSCMPEQ is the SPE instruction efscmpeq.
// SPEPEM Table B-1 lists extended opcode 718 for efscmpeq.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 320
//     efscmpeq extended opcode 718
//
// Applicability:
//   SPE or embedded floating-point instruction efscmpeq.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 320 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// efscmpeq is primary opcode 4 with extended opcode 0x2CE in bits 21-31. crfD
// is in bits 6-8 and bits 9-10 are 0. e200z759n3CRM Table 5-17 and e200z760RM
// Table 5-17 give the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.2, Table 6-17, page 6-116
// Reference Revision: Rev. 0, 10/2009
// EFSCMPEQ is the SPE instruction efscmpeq.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 320, Table B-1]
def EFSCMPEQ       : EFXForm_3<718, (outs crrc:$crD), (ins spe4rc:$RA, spe4rc:$RB),
                               "efscmpeq $crD, $RA, $RB", IIC_FPCompare>;
// EFSCMPGT is the SPE instruction efscmpgt.
// SPEPEM Table B-1 lists extended opcode 716 for efscmpgt.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 320
//     efscmpgt extended opcode 716
//
// Applicability:
//   SPE or embedded floating-point instruction efscmpgt.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 320 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// efscmpgt is primary opcode 4 with extended opcode 0x2CC in bits 21-31. crfD
// is in bits 6-8 and bits 9-10 are 0. e200z759n3CRM Table 5-17 and e200z760RM
// Table 5-17 give the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.2, Table 6-17, page 6-116
// Reference Revision: Rev. 0, 10/2009
// EFSCMPGT is the SPE instruction efscmpgt.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 320, Table B-1]
def EFSCMPGT       : EFXForm_3<716, (outs crrc:$crD), (ins spe4rc:$RA, spe4rc:$RB),
                               "efscmpgt $crD, $RA, $RB", IIC_FPCompare>;
// EFSCMPLT is the SPE instruction efscmplt.
// SPEPEM Table B-1 lists extended opcode 717 for efscmplt.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 320
//     efscmplt extended opcode 717
//
// Applicability:
//   SPE or embedded floating-point instruction efscmplt.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 320 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// efscmplt is primary opcode 4 with extended opcode 0x2CD in bits 21-31. crfD
// is in bits 6-8 and bits 9-10 are 0. e200z759n3CRM Table 5-17 and e200z760RM
// Table 5-17 give the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.2, Table 6-17, page 6-116
// Reference Revision: Rev. 0, 10/2009
def EFSCMPLT       : EFXForm_3<717, (outs crrc:$crD), (ins spe4rc:$RA, spe4rc:$RB),
                               "efscmplt $crD, $RA, $RB", IIC_FPCompare>;
}

// EFSCTSF is the SPE instruction efsctsf.
// SPEPEM Table B-1 lists extended opcode 727 for efsctsf.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 320
//     efsctsf extended opcode 727
//
// Applicability:
//   SPE or embedded floating-point instruction efsctsf.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 320 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// efsctsf is primary opcode 4 with extended opcode 0x2D7 in bits 21-31. Bits
// 11-15 must be 0. e200z759n3CRM Table 5-17 and e200z760RM Table 5-17 give the
// same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.2, Table 6-17, page 6-117
// Reference Revision: Rev. 0, 10/2009
// EFSCTSF is the SPE instruction efsctsf.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 320, Table B-1]
def EFSCTSF        : EFXForm_2a<727, (outs spe4rc:$RT), (ins spe4rc:$RB),
                                "efsctsf $RT, $RB", IIC_FPSGeneral, []>;

// EFSCTSI is the SPE instruction efsctsi.
// SPEPEM Table B-1 lists extended opcode 725 for efsctsi.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 320
//     efsctsi extended opcode 725
//
// Applicability:
//   SPE or embedded floating-point instruction efsctsi.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 320 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// efsctsi is primary opcode 4 with extended opcode 0x2D5 in bits 21-31. Bits
// 11-15 must be 0. e200z759n3CRM Table 5-17 and e200z760RM Table 5-17 give the
// same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.2, Table 6-17, page 6-117
// Reference Revision: Rev. 0, 10/2009
// EFSCTSI is the SPE instruction efsctsi.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 320, Table B-1]
def EFSCTSI        : EFXForm_2a<725, (outs gprc:$RT), (ins spe4rc:$RB),
                                "efsctsi $RT, $RB", IIC_FPSGeneral,
                                []>;

// EFSCTSIZ is the SPE instruction efsctsiz.
// SPEPEM Table B-1 lists extended opcode 730 for efsctsiz.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 320
//     efsctsiz extended opcode 730
//
// Applicability:
//   SPE or embedded floating-point instruction efsctsiz.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 320 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// efsctsiz is primary opcode 4 with extended opcode 0x2DA in bits 21-31. Bits
// 11-15 must be 0. e200z759n3CRM Table 5-17 and e200z760RM Table 5-17 give the
// same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.2, Table 6-17, page 6-117
// Reference Revision: Rev. 0, 10/2009
// EFSCTSIZ is the SPE instruction efsctsiz.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 320, Table B-1]
// Converts with rounding toward zero.
// Implements: SRS082
def EFSCTSIZ       : EFXForm_2a<730, (outs gprc:$RT), (ins spe4rc:$RB),
                                "efsctsiz $RT, $RB", IIC_FPSGeneral,
                                [(set i32:$RT, (any_fp_to_sint f32:$RB))]>;

// EFSCTUF is the SPE instruction efsctuf.
// SPEPEM Table B-1 lists extended opcode 726 for efsctuf.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 320
//     efsctuf extended opcode 726
//
// Applicability:
//   SPE or embedded floating-point instruction efsctuf.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 320 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// efsctuf is primary opcode 4 with extended opcode 0x2D6 in bits 21-31. Bits
// 11-15 must be 0. e200z759n3CRM Table 5-17 and e200z760RM Table 5-17 give the
// same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.2, Table 6-17, page 6-117
// Reference Revision: Rev. 0, 10/2009
// EFSCTUF is the SPE instruction efsctuf.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 320, Table B-1]
def EFSCTUF        : EFXForm_2a<726, (outs sperc:$RT), (ins spe4rc:$RB),
                                "efsctuf $RT, $RB", IIC_FPSGeneral, []>;

// EFSCTUI is the SPE instruction efsctui.
// SPEPEM Table B-1 lists extended opcode 724 for efsctui.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 320
//     efsctui extended opcode 724
//
// Applicability:
//   SPE or embedded floating-point instruction efsctui.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 320 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// efsctui is primary opcode 4 with extended opcode 0x2D4 in bits 21-31. Bits
// 11-15 must be 0. e200z759n3CRM Table 5-17 and e200z760RM Table 5-17 give the
// same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.2, Table 6-17, page 6-117
// Reference Revision: Rev. 0, 10/2009
// EFSCTUI is the SPE instruction efsctui.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 320, Table B-1]
def EFSCTUI        : EFXForm_2a<724, (outs gprc:$RT), (ins spe4rc:$RB),
                                "efsctui $RT, $RB", IIC_FPSGeneral,
                                []>;

// EFSCTUIZ is the SPE instruction efsctuiz.
// SPEPEM Table B-1 lists extended opcode 728 for efsctuiz.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 320
//     efsctuiz extended opcode 728
//
// Applicability:
//   SPE or embedded floating-point instruction efsctuiz.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 320 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// efsctuiz is primary opcode 4 with extended opcode 0x2D8 in bits 21-31. Bits
// 11-15 must be 0. e200z759n3CRM Table 5-17 and e200z760RM Table 5-17 give the
// same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.2, Table 6-17, page 6-117
// Reference Revision: Rev. 0, 10/2009
// EFSCTUIZ is the SPE instruction efsctuiz.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 320, Table B-1]
// Converts with rounding toward zero.
// Implements: SRS082
def EFSCTUIZ       : EFXForm_2a<728, (outs gprc:$RT), (ins spe4rc:$RB),
                                "efsctuiz $RT, $RB", IIC_FPSGeneral,
                                [(set i32:$RT, (any_fp_to_uint f32:$RB))]>;

// EFSDIV is the SPE instruction efsdiv.
// SPEPEM Table B-1 lists extended opcode 713 for efsdiv.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 320
//     efsdiv extended opcode 713
//
// Applicability:
//   SPE or embedded floating-point instruction efsdiv.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 320 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// efsdiv is primary opcode 4 with extended opcode 0x2C9 in bits 21-31.
// e200z759n3CRM Table 5-17 and e200z760RM Table 5-17 give the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.2, Table 6-17, page 6-116
// Reference Revision: Rev. 0, 10/2009
// EFSDIV is the SPE instruction efsdiv.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 320, Table B-1]
def EFSDIV         : EFXForm_1<713, (outs spe4rc:$RT), (ins spe4rc:$RA, spe4rc:$RB),
                               "efsdiv $RT, $RA, $RB", IIC_FPDivD,
                               [(set f32:$RT, (any_fdiv f32:$RA, f32:$RB))]>;

// EFSMUL is the SPE instruction efsmul.
// SPEPEM Table B-1 lists extended opcode 712 for efsmul.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 320
//     efsmul extended opcode 712
//
// Applicability:
//   SPE or embedded floating-point instruction efsmul.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 320 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// efsmul is primary opcode 4 with extended opcode 0x2C8 in bits 21-31.
// e200z759n3CRM Table 5-17 and e200z760RM Table 5-17 give the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.2, Table 6-17, page 6-116
// Reference Revision: Rev. 0, 10/2009
// EFSMUL is the SPE instruction efsmul.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 320, Table B-1]
def EFSMUL         : EFXForm_1<712, (outs spe4rc:$RT), (ins spe4rc:$RA, spe4rc:$RB),
                               "efsmul $RT, $RA, $RB", IIC_FPGeneral,
                               [(set f32:$RT, (any_fmul f32:$RA, f32:$RB))]>;

// EFSNABS is the SPE instruction efsnabs.
// SPEPEM Table B-1 lists extended opcode 709 for efsnabs.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 320
//     efsnabs extended opcode 709
//
// Applicability:
//   SPE or embedded floating-point instruction efsnabs.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 320 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// efsnabs is primary opcode 4 with extended opcode 0x2C5 in bits 21-31. Bits
// 16-20 must be 0. e200z759n3CRM Table 5-17 and e200z760RM Table 5-17 give the
// same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.2, Table 6-17, page 6-116
// Reference Revision: Rev. 0, 10/2009
// EFSNABS is the SPE instruction efsnabs.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 320, Table B-1]
def EFSNABS        : EFXForm_2<709, (outs spe4rc:$RT), (ins spe4rc:$RA),
                               "efsnabs $RT, $RA", IIC_FPGeneral,
                               [(set f32:$RT, (fneg (fabs f32:$RA)))]>;

// EFSNEG is the SPE instruction efsneg.
// SPEPEM Table B-1 lists extended opcode 710 for efsneg.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 320
//     efsneg extended opcode 710
//
// Applicability:
//   SPE or embedded floating-point instruction efsneg.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 320 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// efsneg is primary opcode 4 with extended opcode 0x2C6 in bits 21-31. Bits
// 16-20 must be 0. e200z759n3CRM Table 5-17 and e200z760RM Table 5-17 give the
// same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.2, Table 6-17, page 6-116
// Reference Revision: Rev. 0, 10/2009
// EFSNEG is the SPE instruction efsneg.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 320, Table B-1]
def EFSNEG         : EFXForm_2<710, (outs spe4rc:$RT), (ins spe4rc:$RA),
                               "efsneg $RT, $RA", IIC_FPGeneral,
                               [(set f32:$RT, (fneg f32:$RA))]>;

// EFSSUB is the SPE instruction efssub.
// SPEPEM Table B-1 lists extended opcode 705 for efssub.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 320
//     efssub extended opcode 705
//
// Applicability:
//   SPE or embedded floating-point instruction efssub.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 320 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// efssub is primary opcode 4 with extended opcode 0x2C1 in bits 21-31.
// e200z759n3CRM Table 5-17 and e200z760RM Table 5-17 give the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.2, Table 6-17, page 6-116
// Reference Revision: Rev. 0, 10/2009
// EFSSUB is the SPE instruction efssub.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 320, Table B-1]
def EFSSUB         : EFXForm_1<705, (outs spe4rc:$RT), (ins spe4rc:$RA, spe4rc:$RB),
                               "efssub $RT, $RA, $RB", IIC_FPSGeneral,
                               [(set f32:$RT, (any_fsub f32:$RA, f32:$RB))]>;

let isCompare = 1 in {
// EFSTSTEQ is the SPE instruction efststeq.
// SPEPEM Table B-1 lists extended opcode 734 for efststeq.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 320
//     efststeq extended opcode 734
//
// Applicability:
//   SPE or embedded floating-point instruction efststeq.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 320 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// efststeq is primary opcode 4 with extended opcode 0x2DE in bits 21-31. crfD
// is in bits 6-8 and bits 9-10 are 0. e200z759n3CRM Table 5-17 and e200z760RM
// Table 5-17 give the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.2, Table 6-17, page 6-117
// Reference Revision: Rev. 0, 10/2009
// EFSTSTEQ is the SPE instruction efststeq.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 320, Table B-1]
def EFSTSTEQ       : EFXForm_3<734, (outs crrc:$crD), (ins sperc:$RA, sperc:$RB),
                               "efststeq $crD, $RA, $RB", IIC_FPCompare>;
// EFSTSTGT is the SPE instruction efststgt.
// SPEPEM Table B-1 lists extended opcode 732 for efststgt.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 321
//     efststgt extended opcode 732
//
// Applicability:
//   SPE or embedded floating-point instruction efststgt.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 321 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// efststgt is primary opcode 4 with extended opcode 0x2DC in bits 21-31. crfD
// is in bits 6-8 and bits 9-10 are 0. e200z759n3CRM Table 5-17 and e200z760RM
// Table 5-17 give the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.2, Table 6-17, page 6-117
// Reference Revision: Rev. 0, 10/2009
// EFSTSTGT is the SPE instruction efststgt.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 321, Table B-1]
def EFSTSTGT       : EFXForm_3<732, (outs crrc:$crD), (ins sperc:$RA, sperc:$RB),
                               "efststgt $crD, $RA, $RB", IIC_FPCompare>;
// EFSTSTLT is the SPE instruction efststlt.
// SPEPEM Table B-1 lists extended opcode 733 for efststlt.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 321
//     efststlt extended opcode 733
//
// Applicability:
//   SPE or embedded floating-point instruction efststlt.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 321 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// efststlt is primary opcode 4 with extended opcode 0x2DD in bits 21-31. crfD
// is in bits 6-8 and bits 9-10 are 0. e200z759n3CRM Table 5-17 and e200z760RM
// Table 5-17 give the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.2, Table 6-17, page 6-117
// Reference Revision: Rev. 0, 10/2009
def EFSTSTLT       : EFXForm_3<733, (outs crrc:$crD), (ins sperc:$RA, sperc:$RB),
                               "efststlt $crD, $RA, $RB", IIC_FPCompare>;
}

// SPE Vector operations
let Predicates = [HasSPE, HasSPEVector] in {

// EVABS is the SPE instruction evabs.
// SPEPEM Table B-1 lists extended opcode 520 for evabs.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 321
//     evabs extended opcode 520
//
// Applicability:
//   SPE or embedded floating-point instruction evabs.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 321 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evabs is primary opcode 4 with extended opcode 0x208 in bits 21-31. Bits
// 16-20 must be 0. e200z759n3CRM Table 6-8 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.1, Table 7-11, page 7-207
// Reference Revision: Rev. 0, 10/2009
// EVABS is the SPE instruction evabs.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 321, Table B-1]
def EVABS          : EVXForm_2<520, (outs sperc:$RT), (ins sperc:$RA),
                               "evabs $RT, $RA", IIC_VecGeneral,
                               []>;

// EVADDIW is the SPE instruction evaddiw.
// SPEPEM Table B-1 lists extended opcode 514 for evaddiw.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 321
//     evaddiw extended opcode 514
//
// Applicability:
//   SPE or embedded floating-point instruction evaddiw.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 321 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evaddiw is primary opcode 4 with extended opcode 0x202 in bits 21-31. UIMM is
// in bits 11-15 and rB in bits 16-20. e200z759n3CRM Table 6-8 gives the same
// encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.1, Table 7-11, page 7-207
// Reference Revision: Rev. 0, 10/2009
// EVADDIW is the SPE instruction evaddiw.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 321, Table B-1]
def EVADDIW        : EVXForm_1<514, (outs sperc:$RT), (ins u5imm:$RA, sperc:$RB),
                               "evaddiw $RT, $RB, $RA", IIC_VecGeneral, []>;
// evaddsmiaaw is primary opcode 4 with extended opcode 0x4C9 in bits 21-31.
// Bits 16-20 must be 0. e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-210
// Reference Revision: Rev. 0, 10/2009
let Uses = [SPEACC], Defs = [SPEACC] in
// EVADDSMIAAW is the SPE instruction evaddsmiaaw.
// SPEPEM Table B-1 lists extended opcode 1225 for evaddsmiaaw.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 321
//     evaddsmiaaw extended opcode 1225
//
// Applicability:
//   SPE or embedded floating-point instruction evaddsmiaaw.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 321 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVADDSMIAAW is the SPE instruction evaddsmiaaw.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 321, Table B-1]
def EVADDSMIAAW    : EVXForm_2<1225, (outs sperc:$RT), (ins sperc:$RA),
                               "evaddsmiaaw $RT, $RA", IIC_VecComplex, []>;
// evaddssiaaw is primary opcode 4 with extended opcode 0x4C1 in bits 21-31.
// Bits 16-20 must be 0. e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-210
// Reference Revision: Rev. 0, 10/2009
let Uses = [SPEACC], Defs = [SPEACC] in
// EVADDSSIAAW is the SPE instruction evaddssiaaw.
// SPEPEM Table B-1 lists extended opcode 1217 for evaddssiaaw.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 321
//     evaddssiaaw extended opcode 1217
//
// Applicability:
//   SPE or embedded floating-point instruction evaddssiaaw.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 321 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVADDSSIAAW is the SPE instruction evaddssiaaw.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 321, Table B-1]
def EVADDSSIAAW    : EVXForm_2<1217, (outs sperc:$RT), (ins sperc:$RA),
                               "evaddssiaaw $RT, $RA", IIC_VecComplex, []>;
// evaddusiaaw is primary opcode 4 with extended opcode 0x4C0 in bits 21-31.
// Bits 16-20 must be 0. e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-210
// Reference Revision: Rev. 0, 10/2009
let Uses = [SPEACC], Defs = [SPEACC] in
// EVADDUSIAAW is the SPE instruction evaddusiaaw.
// SPEPEM Table B-1 lists extended opcode 1216 for evaddusiaaw.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 321
//     evaddusiaaw extended opcode 1216
//
// Applicability:
//   SPE or embedded floating-point instruction evaddusiaaw.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 321 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVADDUSIAAW is the SPE instruction evaddusiaaw.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 321, Table B-1]
def EVADDUSIAAW    : EVXForm_2<1216, (outs sperc:$RT), (ins sperc:$RA),
                               "evaddusiaaw $RT, $RA", IIC_VecComplex, []>;
// evaddumiaaw is primary opcode 4 with extended opcode 0x4C8 in bits 21-31.
// Bits 16-20 must be 0. e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-210
// Reference Revision: Rev. 0, 10/2009
let Uses = [SPEACC], Defs = [SPEACC] in
// EVADDUMIAAW is the SPE instruction evaddumiaaw.
// SPEPEM Table B-1 lists extended opcode 1224 for evaddumiaaw.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 321
//     evaddumiaaw extended opcode 1224
//
// Applicability:
//   SPE or embedded floating-point instruction evaddumiaaw.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 321 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVADDUMIAAW is the SPE instruction evaddumiaaw.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 321, Table B-1]
def EVADDUMIAAW    : EVXForm_2<1224, (outs sperc:$RT), (ins sperc:$RA),
                               "evaddumiaaw $RT, $RA", IIC_VecComplex, []>;
// EVADDW is the SPE instruction evaddw.
// SPEPEM Table B-1 lists extended opcode 512 for evaddw.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 321
//     evaddw extended opcode 512
//
// Applicability:
//   SPE or embedded floating-point instruction evaddw.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 321 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evaddw is primary opcode 4 with extended opcode 0x200 in bits 21-31.
// e200z759n3CRM Table 6-8 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.1, Table 7-11, page 7-207
// Reference Revision: Rev. 0, 10/2009
// EVADDW is the SPE instruction evaddw.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 321, Table B-1]
def EVADDW         : EVXForm_1<512, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evaddw $RT, $RA, $RB", IIC_VecGeneral,
                               []>;

// EVAND is the SPE instruction evand.
// SPEPEM Table B-1 lists extended opcode 529 for evand.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 321
//     evand extended opcode 529
//
// Applicability:
//   SPE or embedded floating-point instruction evand.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 321 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evand is primary opcode 4 with extended opcode 0x211 in bits 21-31.
// e200z759n3CRM Table 6-8 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.1, Table 7-11, page 7-207
// Reference Revision: Rev. 0, 10/2009
// EVAND is the SPE instruction evand.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 321, Table B-1]
def EVAND          : EVXForm_1<529, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evand $RT, $RA, $RB", IIC_VecGeneral,
                               []>;
// EVANDC is the SPE instruction evandc.
// SPEPEM Table B-1 lists extended opcode 530 for evandc.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 321
//     evandc extended opcode 530
//
// Applicability:
//   SPE or embedded floating-point instruction evandc.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 321 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evandc is primary opcode 4 with extended opcode 0x212 in bits 21-31.
// e200z759n3CRM Table 6-8 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.1, Table 7-11, page 7-207
// Reference Revision: Rev. 0, 10/2009
// EVANDC is the SPE instruction evandc.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 321, Table B-1]
def EVANDC         : EVXForm_1<530, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evandc $RT, $RA, $RB", IIC_VecGeneral,
                               []>;

let isCompare = 1 in {
// EVCMPEQ is the SPE instruction evcmpeq.
// SPEPEM Table B-1 lists extended opcode 564 for evcmpeq.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 321
//     evcmpeq extended opcode 564
//
// Applicability:
//   SPE or embedded floating-point instruction evcmpeq.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 321 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evcmpeq is primary opcode 4 with extended opcode 0x234 in bits 21-31. crfD is
// in bits 6-8 and bits 9-10 are 0. e200z759n3CRM Table 6-8 gives the same
// encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.1, Table 7-11, page 7-207
// Reference Revision: Rev. 0, 10/2009
// EVCMPEQ is the SPE instruction evcmpeq.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 321, Table B-1]
def EVCMPEQ        : EVXForm_3<564, (outs crrc:$crD), (ins sperc:$RA, sperc:$RB),
                               "evcmpeq $crD, $RA, $RB", IIC_VecGeneral, []>;
// EVCMPGTS is the SPE instruction evcmpgts.
// SPEPEM Table B-1 lists extended opcode 561 for evcmpgts.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 321
//     evcmpgts extended opcode 561
//
// Applicability:
//   SPE or embedded floating-point instruction evcmpgts.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 321 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evcmpgts is primary opcode 4 with extended opcode 0x231 in bits 21-31. crfD
// is in bits 6-8 and bits 9-10 are 0. e200z759n3CRM Table 6-8 gives the same
// encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.1, Table 7-11, page 7-207
// Reference Revision: Rev. 0, 10/2009
// EVCMPGTS is the SPE instruction evcmpgts.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 321, Table B-1]
def EVCMPGTS       : EVXForm_3<561, (outs crrc:$crD), (ins sperc:$RA, sperc:$RB),
                               "evcmpgts $crD, $RA, $RB", IIC_VecGeneral, []>;
// EVCMPGTU is the SPE instruction evcmpgtu.
// SPEPEM Table B-1 lists extended opcode 560 for evcmpgtu.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 321
//     evcmpgtu extended opcode 560
//
// Applicability:
//   SPE or embedded floating-point instruction evcmpgtu.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 321 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evcmpgtu is primary opcode 4 with extended opcode 0x230 in bits 21-31. crfD
// is in bits 6-8 and bits 9-10 are 0. e200z759n3CRM Table 6-8 gives the same
// encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.1, Table 7-11, page 7-207
// Reference Revision: Rev. 0, 10/2009
// EVCMPGTU is the SPE instruction evcmpgtu.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 321, Table B-1]
def EVCMPGTU       : EVXForm_3<560, (outs crrc:$crD), (ins sperc:$RA, sperc:$RB),
                               "evcmpgtu $crD, $RA, $RB", IIC_VecGeneral, []>;
// EVCMPLTS is the SPE instruction evcmplts.
// SPEPEM Table B-1 lists extended opcode 563 for evcmplts.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 321
//     evcmplts extended opcode 563
//
// Applicability:
//   SPE or embedded floating-point instruction evcmplts.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 321 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evcmplts is primary opcode 4 with extended opcode 0x233 in bits 21-31. crfD
// is in bits 6-8 and bits 9-10 are 0. e200z759n3CRM Table 6-8 gives the same
// encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.1, Table 7-11, page 7-207
// Reference Revision: Rev. 0, 10/2009
// EVCMPLTS is the SPE instruction evcmplts.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 321, Table B-1]
def EVCMPLTS       : EVXForm_3<563, (outs crrc:$crD), (ins sperc:$RA, sperc:$RB),
                               "evcmplts $crD, $RA, $RB", IIC_VecGeneral, []>;
// EVCMPLTU is the SPE instruction evcmpltu.
// SPEPEM Table B-1 lists extended opcode 562 for evcmpltu.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 321
//     evcmpltu extended opcode 562
//
// Applicability:
//   SPE or embedded floating-point instruction evcmpltu.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 321 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evcmpltu is primary opcode 4 with extended opcode 0x232 in bits 21-31. crfD
// is in bits 6-8 and bits 9-10 are 0. e200z759n3CRM Table 6-8 gives the same
// encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.1, Table 7-11, page 7-207
// Reference Revision: Rev. 0, 10/2009
def EVCMPLTU       : EVXForm_3<562, (outs crrc:$crD), (ins sperc:$RA, sperc:$RB),
                               "evcmpltu $crD, $RA, $RB", IIC_VecGeneral, []>;
}

// EVCNTLSW is the SPE instruction evcntlsw.
// SPEPEM Table B-1 lists extended opcode 526 for evcntlsw.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 321
//     evcntlsw extended opcode 526
//
// Applicability:
//   SPE or embedded floating-point instruction evcntlsw.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 321 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evcntlsw is primary opcode 4 with extended opcode 0x20E in bits 21-31. Bits
// 16-20 must be 0. e200z759n3CRM Table 6-8 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.1, Table 7-11, page 7-207
// Reference Revision: Rev. 0, 10/2009
// EVCNTLSW is the SPE instruction evcntlsw.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 321, Table B-1]
def EVCNTLSW       : EVXForm_2<526, (outs sperc:$RT), (ins sperc:$RA),
                               "evcntlsw $RT, $RA", IIC_VecGeneral, []>;
// EVCNTLZW is the SPE instruction evcntlzw.
// SPEPEM Table B-1 lists extended opcode 525 for evcntlzw.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 321
//     evcntlzw extended opcode 525
//
// Applicability:
//   SPE or embedded floating-point instruction evcntlzw.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 321 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evcntlzw is primary opcode 4 with extended opcode 0x20D in bits 21-31. Bits
// 16-20 must be 0. e200z759n3CRM Table 6-8 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.1, Table 7-11, page 7-207
// Reference Revision: Rev. 0, 10/2009
// EVCNTLZW is the SPE instruction evcntlzw.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 321, Table B-1]
def EVCNTLZW       : EVXForm_2<525, (outs sperc:$RT), (ins sperc:$RA),
                               "evcntlzw $RT, $RA", IIC_VecGeneral,
                               []>;

// EVDIVWS is the SPE instruction evdivws.
// SPEPEM Table B-1 lists extended opcode 1222 for evdivws.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 321
//     evdivws extended opcode 1222
//
// Applicability:
//   SPE or embedded floating-point instruction evdivws.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 321 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evdivws is primary opcode 4 with extended opcode 0x4C6 in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-210
// Reference Revision: Rev. 0, 10/2009
// EVDIVWS is the SPE instruction evdivws.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 321, Table B-1]
def EVDIVWS        : EVXForm_1<1222, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evdivws $RT, $RA, $RB", IIC_VecComplex,
                               []>;
// EVDIVWU is the SPE instruction evdivwu.
// SPEPEM Table B-1 lists extended opcode 1223 for evdivwu.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 321
//     evdivwu extended opcode 1223
//
// Applicability:
//   SPE or embedded floating-point instruction evdivwu.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 321 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evdivwu is primary opcode 4 with extended opcode 0x4C7 in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-210
// Reference Revision: Rev. 0, 10/2009
// EVDIVWU is the SPE instruction evdivwu.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 321, Table B-1]
def EVDIVWU        : EVXForm_1<1223, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evdivwu $RT, $RA, $RB", IIC_VecComplex,
                               []>;

// EVEQV is the SPE instruction eveqv.
// SPEPEM Table B-1 lists extended opcode 537 for eveqv.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 321
//     eveqv extended opcode 537
//
// Applicability:
//   SPE or embedded floating-point instruction eveqv.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 321 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// eveqv is primary opcode 4 with extended opcode 0x219 in bits 21-31.
// e200z759n3CRM Table 6-8 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.1, Table 7-11, page 7-207
// Reference Revision: Rev. 0, 10/2009
// EVEQV is the SPE instruction eveqv.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 321, Table B-1]
def EVEQV          : EVXForm_1<537, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "eveqv $RT, $RA, $RB", IIC_VecGeneral,
                               []>;

// EVEXTSB is the SPE instruction evextsb.
// SPEPEM Table B-1 lists extended opcode 522 for evextsb.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 321
//     evextsb extended opcode 522
//
// Applicability:
//   SPE or embedded floating-point instruction evextsb.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 321 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evextsb is primary opcode 4 with extended opcode 0x20A in bits 21-31. Bits
// 16-20 must be 0. e200z759n3CRM Table 6-8 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.1, Table 7-11, page 7-207
// Reference Revision: Rev. 0, 10/2009
// EVEXTSB is the SPE instruction evextsb.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 321, Table B-1]
def EVEXTSB        : EVXForm_2<522, (outs sperc:$RT), (ins sperc:$RA),
                               "evextsb $RT, $RA", IIC_VecGeneral,
                               []>;
// EVEXTSH is the SPE instruction evextsh.
// SPEPEM Table B-1 lists extended opcode 523 for evextsh.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 321
//     evextsh extended opcode 523
//
// Applicability:
//   SPE or embedded floating-point instruction evextsh.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 321 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evextsh is primary opcode 4 with extended opcode 0x20B in bits 21-31. Bits
// 16-20 must be 0. e200z759n3CRM Table 6-8 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.1, Table 7-11, page 7-207
// Reference Revision: Rev. 0, 10/2009
// EVEXTSH is the SPE instruction evextsh.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 321, Table B-1]
def EVEXTSH        : EVXForm_2<523, (outs sperc:$RT), (ins sperc:$RA),
                               "evextsh $RT, $RA", IIC_VecGeneral,
                               []>;

// EVFSABS is the SPE instruction evfsabs.
// SPEPEM Table B-1 lists extended opcode 644 for evfsabs.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 321
//     evfsabs extended opcode 644
//
// Applicability:
//   SPE or embedded floating-point instruction evfsabs.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 321 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evfsabs is primary opcode 4 with extended opcode 0x284 in bits 21-31. Bits
// 16-20 must be 0. e200z759n3CRM Table 5-16 and e200z760RM Table 5-16 give the
// same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.1, Table 6-16, page 6-114
// Reference Revision: Rev. 0, 10/2009
// EVFSABS is the SPE instruction evfsabs.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 321, Table B-1]
def EVFSABS        : EVXForm_2<644, (outs sperc:$RT), (ins sperc:$RA),
                               "evfsabs $RT, $RA", IIC_VecGeneral,
                               []>;
// EVFSADD is the SPE instruction evfsadd.
// SPEPEM Table B-1 lists extended opcode 640 for evfsadd.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 321
//     evfsadd extended opcode 640
//
// Applicability:
//   SPE or embedded floating-point instruction evfsadd.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 321 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evfsadd is primary opcode 4 with extended opcode 0x280 in bits 21-31.
// e200z759n3CRM Table 5-16 and e200z760RM Table 5-16 give the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.1, Table 6-16, page 6-114
// Reference Revision: Rev. 0, 10/2009
// EVFSADD is the SPE instruction evfsadd.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 321, Table B-1]
def EVFSADD        : EVXForm_1<640, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evfsadd $RT, $RA, $RB", IIC_VecComplex,
                               []>;
// EVFSCFSF is the SPE instruction evfscfsf.
// SPEPEM Table B-1 lists extended opcode 659 for evfscfsf.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 321
//     evfscfsf extended opcode 659
//
// Applicability:
//   SPE or embedded floating-point instruction evfscfsf.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 321 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evfscfsf is primary opcode 4 with extended opcode 0x293 in bits 21-31. Bits
// 11-15 must be 0. e200z759n3CRM Table 5-16 and e200z760RM Table 5-16 give the
// same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.1, Table 6-16, page 6-115
// Reference Revision: Rev. 0, 10/2009
// EVFSCFSF is the SPE instruction evfscfsf.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 321, Table B-1]
def EVFSCFSF       : EVXForm_2a<659, (outs sperc:$RT), (ins sperc:$RB),
                                "evfscfsf $RT, $RB", IIC_VecComplex, []>;
// EVFSCFSI is the SPE instruction evfscfsi.
// SPEPEM Table B-1 lists extended opcode 657 for evfscfsi.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 321
//     evfscfsi extended opcode 657
//
// Applicability:
//   SPE or embedded floating-point instruction evfscfsi.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 321 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evfscfsi is primary opcode 4 with extended opcode 0x291 in bits 21-31. Bits
// 11-15 must be 0. e200z759n3CRM Table 5-16 and e200z760RM Table 5-16 give the
// same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.1, Table 6-16, page 6-115
// Reference Revision: Rev. 0, 10/2009
// EVFSCFSI is the SPE instruction evfscfsi.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 321, Table B-1]
def EVFSCFSI       : EVXForm_2a<657, (outs sperc:$RT), (ins sperc:$RB),
                                "evfscfsi $RT, $RB", IIC_VecComplex,
                                []>;
// EVFSCFUF is the SPE instruction evfscfuf.
// SPEPEM Table B-1 lists extended opcode 658 for evfscfuf.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 321
//     evfscfuf extended opcode 658
//
// Applicability:
//   SPE or embedded floating-point instruction evfscfuf.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 321 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evfscfuf is primary opcode 4 with extended opcode 0x292 in bits 21-31. Bits
// 11-15 must be 0. e200z759n3CRM Table 5-16 and e200z760RM Table 5-16 give the
// same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.1, Table 6-16, page 6-115
// Reference Revision: Rev. 0, 10/2009
// EVFSCFUF is the SPE instruction evfscfuf.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 321, Table B-1]
def EVFSCFUF       : EVXForm_2a<658, (outs sperc:$RT), (ins sperc:$RB),
                                "evfscfuf $RT, $RB", IIC_VecComplex, []>;
// EVFSCFUI is the SPE instruction evfscfui.
// SPEPEM Table B-1 lists extended opcode 656 for evfscfui.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 321
//     evfscfui extended opcode 656
//
// Applicability:
//   SPE or embedded floating-point instruction evfscfui.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 321 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evfscfui is primary opcode 4 with extended opcode 0x290 in bits 21-31. Bits
// 11-15 must be 0. e200z759n3CRM Table 5-16 and e200z760RM Table 5-16 give the
// same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.1, Table 6-16, page 6-115
// Reference Revision: Rev. 0, 10/2009
// EVFSCFUI is the SPE instruction evfscfui.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 321, Table B-1]
def EVFSCFUI       : EVXForm_2a<656, (outs sperc:$RT), (ins sperc:$RB),
                                "evfscfui $RT, $RB", IIC_VecComplex,
                                []>;
let isCompare = 1 in {
// EVFSCMPEQ is the SPE instruction evfscmpeq.
// SPEPEM Table B-1 lists extended opcode 654 for evfscmpeq.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 321
//     evfscmpeq extended opcode 654
//
// Applicability:
//   SPE or embedded floating-point instruction evfscmpeq.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 321 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evfscmpeq is primary opcode 4 with extended opcode 0x28E in bits 21-31. crfD
// is in bits 6-8 and bits 9-10 are 0. e200z759n3CRM Table 5-16 and e200z760RM
// Table 5-16 give the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.1, Table 6-16, page 6-115
// Reference Revision: Rev. 0, 10/2009
// EVFSCMPEQ is the SPE instruction evfscmpeq.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 321, Table B-1]
def EVFSCMPEQ      : EVXForm_3<654, (outs crrc:$crD), (ins sperc:$RA, sperc:$RB),
                               "evfscmpeq $crD, $RA, $RB", IIC_FPSGeneral, []>;
// EVFSCMPGT is the SPE instruction evfscmpgt.
// SPEPEM Table B-1 lists extended opcode 652 for evfscmpgt.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 321
//     evfscmpgt extended opcode 652
//
// Applicability:
//   SPE or embedded floating-point instruction evfscmpgt.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 321 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evfscmpgt is primary opcode 4 with extended opcode 0x28C in bits 21-31. crfD
// is in bits 6-8 and bits 9-10 are 0. e200z759n3CRM Table 5-16 and e200z760RM
// Table 5-16 give the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.1, Table 6-16, page 6-114
// Reference Revision: Rev. 0, 10/2009
// EVFSCMPGT is the SPE instruction evfscmpgt.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 321, Table B-1]
def EVFSCMPGT      : EVXForm_3<652, (outs crrc:$crD), (ins sperc:$RA, sperc:$RB),
                               "evfscmpgt $crD, $RA, $RB", IIC_FPSGeneral, []>;
// EVFSCMPLT is the SPE instruction evfscmplt.
// SPEPEM Table B-1 lists extended opcode 653 for evfscmplt.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 321
//     evfscmplt extended opcode 653
//
// Applicability:
//   SPE or embedded floating-point instruction evfscmplt.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 321 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evfscmplt is primary opcode 4 with extended opcode 0x28D in bits 21-31. crfD
// is in bits 6-8 and bits 9-10 are 0. e200z759n3CRM Table 5-16 and e200z760RM
// Table 5-16 give the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.1, Table 6-16, page 6-114
// Reference Revision: Rev. 0, 10/2009
def EVFSCMPLT      : EVXForm_3<653, (outs crrc:$crD), (ins sperc:$RA, sperc:$RB),
                               "evfscmplt $crD, $RA, $RB", IIC_FPSGeneral, []>;
}

// EVFSCTSF is the SPE instruction evfsctsf.
// SPEPEM Table B-1 lists extended opcode 663 for evfsctsf.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 321
//     evfsctsf extended opcode 663
//
// Applicability:
//   SPE or embedded floating-point instruction evfsctsf.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 321 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evfsctsf is primary opcode 4 with extended opcode 0x297 in bits 21-31. Bits
// 11-15 must be 0. e200z759n3CRM Table 5-16 and e200z760RM Table 5-16 give the
// same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.1, Table 6-16, page 6-115
// Reference Revision: Rev. 0, 10/2009
// EVFSCTSF is the SPE instruction evfsctsf.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 321, Table B-1]
def EVFSCTSF        : EVXForm_2a<663, (outs sperc:$RT), (ins sperc:$RB),
                                "evfsctsf $RT, $RB", IIC_VecComplex, []>;
// EVFSCTSI is the SPE instruction evfsctsi.
// SPEPEM Table B-1 lists extended opcode 661 for evfsctsi.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 322
//     evfsctsi extended opcode 661
//
// Applicability:
//   SPE or embedded floating-point instruction evfsctsi.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 322 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evfsctsi is primary opcode 4 with extended opcode 0x295 in bits 21-31. Bits
// 11-15 must be 0. e200z759n3CRM Table 5-16 and e200z760RM Table 5-16 give the
// same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.1, Table 6-16, page 6-115
// Reference Revision: Rev. 0, 10/2009
// EVFSCTSI is the SPE instruction evfsctsi.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 322, Table B-1]
def EVFSCTSI        : EVXForm_2a<661, (outs sperc:$RT), (ins sperc:$RB),
                                "evfsctsi $RT, $RB", IIC_VecComplex,
                                []>;
// EVFSCTSIZ is the SPE instruction evfsctsiz.
// SPEPEM Table B-1 lists extended opcode 666 for evfsctsiz.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 322
//     evfsctsiz extended opcode 666
//
// Applicability:
//   SPE or embedded floating-point instruction evfsctsiz.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 322 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evfsctsiz is primary opcode 4 with extended opcode 0x29A in bits 21-31. Bits
// 11-15 must be 0. e200z759n3CRM Table 5-16 and e200z760RM Table 5-16 give the
// same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.1, Table 6-16, page 6-115
// Reference Revision: Rev. 0, 10/2009
// EVFSCTSIZ is the SPE instruction evfsctsiz.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 322, Table B-1]
def EVFSCTSIZ       : EVXForm_2a<666, (outs sperc:$RT), (ins sperc:$RB),
                                "evfsctsiz $RT, $RB", IIC_VecComplex,
                                []>;
// EVFSCTUF is the SPE instruction evfsctuf.
// SPEPEM Table B-1 lists extended opcode 662 for evfsctuf.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 322
//     evfsctuf extended opcode 662
//
// Applicability:
//   SPE or embedded floating-point instruction evfsctuf.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 322 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evfsctuf is primary opcode 4 with extended opcode 0x296 in bits 21-31. Bits
// 11-15 must be 0. e200z759n3CRM Table 5-16 and e200z760RM Table 5-16 give the
// same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.1, Table 6-16, page 6-115
// Reference Revision: Rev. 0, 10/2009
// EVFSCTUF is the SPE instruction evfsctuf.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 322, Table B-1]
def EVFSCTUF        : EVXForm_2a<662, (outs sperc:$RT), (ins sperc:$RB),
                                "evfsctuf $RT, $RB", IIC_VecComplex, []>;
// EVFSCTUI is the SPE instruction evfsctui.
// SPEPEM Table B-1 lists extended opcode 660 for evfsctui.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 322
//     evfsctui extended opcode 660
//
// Applicability:
//   SPE or embedded floating-point instruction evfsctui.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 322 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evfsctui is primary opcode 4 with extended opcode 0x294 in bits 21-31. Bits
// 11-15 must be 0. e200z759n3CRM Table 5-16 and e200z760RM Table 5-16 give the
// same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.1, Table 6-16, page 6-115
// Reference Revision: Rev. 0, 10/2009
// EVFSCTUI is the SPE instruction evfsctui.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 322, Table B-1]
def EVFSCTUI        : EVXForm_2a<660, (outs sperc:$RT), (ins sperc:$RB),
                                "evfsctui $RT, $RB", IIC_VecComplex,
                                []>;
// EVFSCTUIZ is the SPE instruction evfsctuiz.
// SPEPEM Table B-1 lists extended opcode 664 for evfsctuiz.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 322
//     evfsctuiz extended opcode 664
//
// Applicability:
//   SPE or embedded floating-point instruction evfsctuiz.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 322 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evfsctuiz is primary opcode 4 with extended opcode 0x298 in bits 21-31. Bits
// 11-15 must be 0. e200z759n3CRM Table 5-16 and e200z760RM Table 5-16 give the
// same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.1, Table 6-16, page 6-115
// Reference Revision: Rev. 0, 10/2009
// EVFSCTUIZ is the SPE instruction evfsctuiz.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 322, Table B-1]
def EVFSCTUIZ       : EVXForm_2a<664, (outs sperc:$RT), (ins sperc:$RB),
                                "evfsctuiz $RT, $RB", IIC_VecComplex,
                                []>;
// EVFSDIV is the SPE instruction evfsdiv.
// SPEPEM Table B-1 lists extended opcode 649 for evfsdiv.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 322
//     evfsdiv extended opcode 649
//
// Applicability:
//   SPE or embedded floating-point instruction evfsdiv.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 322 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evfsdiv is primary opcode 4 with extended opcode 0x289 in bits 21-31.
// e200z759n3CRM Table 5-16 and e200z760RM Table 5-16 give the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.1, Table 6-16, page 6-114
// Reference Revision: Rev. 0, 10/2009
// EVFSDIV is the SPE instruction evfsdiv.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 322, Table B-1]
def EVFSDIV         : EVXForm_1<649, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evfsdiv $RT, $RA, $RB", IIC_FPDivD,
                               []>;
// EVFSMUL is the SPE instruction evfsmul.
// SPEPEM Table B-1 lists extended opcode 648 for evfsmul.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 322
//     evfsmul extended opcode 648
//
// Applicability:
//   SPE or embedded floating-point instruction evfsmul.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 322 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evfsmul is primary opcode 4 with extended opcode 0x288 in bits 21-31.
// e200z759n3CRM Table 5-16 and e200z760RM Table 5-16 give the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.1, Table 6-16, page 6-114
// Reference Revision: Rev. 0, 10/2009
// EVFSMUL is the SPE instruction evfsmul.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 322, Table B-1]
def EVFSMUL         : EVXForm_1<648, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evfsmul $RT, $RA, $RB", IIC_VecComplex,
                               []>;
// EVFSNABS is the SPE instruction evfsnabs.
// SPEPEM Table B-1 lists extended opcode 645 for evfsnabs.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 322
//     evfsnabs extended opcode 645
//
// Applicability:
//   SPE or embedded floating-point instruction evfsnabs.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 322 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evfsnabs is primary opcode 4 with extended opcode 0x285 in bits 21-31. Bits
// 16-20 must be 0. e200z759n3CRM Table 5-16 and e200z760RM Table 5-16 give the
// same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.1, Table 6-16, page 6-114
// Reference Revision: Rev. 0, 10/2009
// EVFSNABS is the SPE instruction evfsnabs.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 322, Table B-1]
def EVFSNABS        : EVXForm_2<645, (outs sperc:$RT), (ins sperc:$RA),
                               "evfsnabs $RT, $RA", IIC_VecGeneral,
                               []>;
// EVFSNEG is the SPE instruction evfsneg.
// SPEPEM Table B-1 lists extended opcode 646 for evfsneg.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 322
//     evfsneg extended opcode 646
//
// Applicability:
//   SPE or embedded floating-point instruction evfsneg.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 322 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evfsneg is primary opcode 4 with extended opcode 0x286 in bits 21-31. Bits
// 16-20 must be 0. e200z759n3CRM Table 5-16 and e200z760RM Table 5-16 give the
// same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.1, Table 6-16, page 6-114
// Reference Revision: Rev. 0, 10/2009
// EVFSNEG is the SPE instruction evfsneg.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 322, Table B-1]
def EVFSNEG         : EVXForm_2<646, (outs sperc:$RT), (ins sperc:$RA),
                               "evfsneg $RT, $RA", IIC_VecGeneral,
                               []>;
// EVFSSUB is the SPE instruction evfssub.
// SPEPEM Table B-1 lists extended opcode 641 for evfssub.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 322
//     evfssub extended opcode 641
//
// Applicability:
//   SPE or embedded floating-point instruction evfssub.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 322 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evfssub is primary opcode 4 with extended opcode 0x281 in bits 21-31.
// e200z759n3CRM Table 5-16 and e200z760RM Table 5-16 give the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.1, Table 6-16, page 6-114
// Reference Revision: Rev. 0, 10/2009
// EVFSSUB is the SPE instruction evfssub.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 322, Table B-1]
def EVFSSUB         : EVXForm_1<641, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evfssub $RT, $RA, $RB", IIC_VecComplex,
                               []>;

let isCompare = 1 in {
// EVFSTSTEQ is the SPE instruction evfststeq.
// SPEPEM Table B-1 lists extended opcode 670 for evfststeq.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 322
//     evfststeq extended opcode 670
//
// Applicability:
//   SPE or embedded floating-point instruction evfststeq.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 322 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evfststeq is primary opcode 4 with extended opcode 0x29E in bits 21-31. crfD
// is in bits 6-8 and bits 9-10 are 0. e200z759n3CRM Table 5-16 and e200z760RM
// Table 5-16 give the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.1, Table 6-16, page 6-115
// Reference Revision: Rev. 0, 10/2009
// EVFSTSTEQ is the SPE instruction evfststeq.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 322, Table B-1]
def EVFSTSTEQ       : EVXForm_3<670, (outs crrc:$crD), (ins sperc:$RA, sperc:$RB),
                               "evfststeq $crD, $RA, $RB", IIC_VecGeneral, []>;
// EVFSTSTGT is the SPE instruction evfststgt.
// SPEPEM Table B-1 lists extended opcode 668 for evfststgt.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 322
//     evfststgt extended opcode 668
//
// Applicability:
//   SPE or embedded floating-point instruction evfststgt.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 322 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evfststgt is primary opcode 4 with extended opcode 0x29C in bits 21-31. crfD
// is in bits 6-8 and bits 9-10 are 0. e200z759n3CRM Table 5-16 and e200z760RM
// Table 5-16 give the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.1, Table 6-16, page 6-115
// Reference Revision: Rev. 0, 10/2009
// EVFSTSTGT is the SPE instruction evfststgt.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 322, Table B-1]
def EVFSTSTGT       : EVXForm_3<668, (outs crrc:$crD), (ins sperc:$RA, sperc:$RB),
                               "evfststgt $crD, $RA, $RB", IIC_VecGeneral, []>;
// EVFSTSTLT is the SPE instruction evfststlt.
// SPEPEM Table B-1 lists extended opcode 669 for evfststlt.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 322
//     evfststlt extended opcode 669
//
// Applicability:
//   SPE or embedded floating-point instruction evfststlt.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 322 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evfststlt is primary opcode 4 with extended opcode 0x29D in bits 21-31. crfD
// is in bits 6-8 and bits 9-10 are 0. e200z759n3CRM Table 5-16 and e200z760RM
// Table 5-16 give the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.1, Table 6-16, page 6-115
// Reference Revision: Rev. 0, 10/2009
def EVFSTSTLT       : EVXForm_3<669, (outs crrc:$crD), (ins sperc:$RA, sperc:$RB),
                               "evfststlt $crD, $RA, $RB", IIC_VecGeneral, []>;
}

// EVLDD is the SPE instruction evldd.
// SPEPEM Table B-1 lists extended opcode 769 for evldd.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 322
//     evldd extended opcode 769
//
// Applicability:
//   SPE or embedded floating-point instruction evldd.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 322 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evldd is primary opcode 4 with extended opcode 0x301 in bits 21-31. UIMM is
// in bits 16-20. e200z759n3CRM Table 6-9 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.2, Table 7-12, page 7-208
// Reference Revision: Rev. 0, 10/2009
// EVLDD is the SPE instruction evldd.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 322, Table B-1]
def EVLDD          : EVXForm_D<769, (outs sperc:$RT), (ins (spe8dis $D, $RA):$dst),
                               "evldd $RT, $dst", IIC_LdStLoad,
                               [(set f64:$RT, (load iaddr:$dst))]>;
// EVLDDX is the SPE instruction evlddx.
// SPEPEM Table B-1 lists extended opcode 768 for evlddx.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 322
//     evlddx extended opcode 768
//
// Applicability:
//   SPE or embedded floating-point instruction evlddx.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 322 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evlddx is primary opcode 4 with extended opcode 0x300 in bits 21-31.
// e200z759n3CRM Table 6-9 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.2, Table 7-12, page 7-208
// Reference Revision: Rev. 0, 10/2009
// EVLDDX is the SPE instruction evlddx.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 322, Table B-1]
def EVLDDX         : EVXForm_1<768, (outs sperc:$RT), (ins (memrr $RA, $RB):$src),
                               "evlddx $RT, $src", IIC_LdStLoad,
                               [(set f64:$RT, (load xaddr:$src))]>;
// EVLDH is the SPE instruction evldh.
// SPEPEM Table B-1 lists extended opcode 773 for evldh.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 322
//     evldh extended opcode 773
//
// Applicability:
//   SPE or embedded floating-point instruction evldh.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 322 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evldh is primary opcode 4 with extended opcode 0x305 in bits 21-31. UIMM is
// in bits 16-20. e200z759n3CRM Table 6-9 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.2, Table 7-12, page 7-209
// Reference Revision: Rev. 0, 10/2009
// EVLDH is the SPE instruction evldh.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 322, Table B-1]
def EVLDH          : EVXForm_D<773, (outs sperc:$RT), (ins (spe8dis $D, $RA):$dst),
                               "evldh $RT, $dst", IIC_LdStLoad, []>;
// EVLDHX is the SPE instruction evldhx.
// SPEPEM Table B-1 lists extended opcode 772 for evldhx.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 322
//     evldhx extended opcode 772
//
// Applicability:
//   SPE or embedded floating-point instruction evldhx.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 322 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evldhx is primary opcode 4 with extended opcode 0x304 in bits 21-31.
// e200z759n3CRM Table 6-9 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.2, Table 7-12, page 7-209
// Reference Revision: Rev. 0, 10/2009
// EVLDHX is the SPE instruction evldhx.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 322, Table B-1]
def EVLDHX         : EVXForm_1<772, (outs sperc:$RT), (ins (memrr $RA, $RB):$src),
                               "evldhx $RT, $src", IIC_LdStLoad, []>;
// EVLDW is the SPE instruction evldw.
// SPEPEM Table B-1 lists extended opcode 771 for evldw.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 322
//     evldw extended opcode 771
//
// Applicability:
//   SPE or embedded floating-point instruction evldw.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 322 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evldw is primary opcode 4 with extended opcode 0x303 in bits 21-31. UIMM is
// in bits 16-20. e200z759n3CRM Table 6-9 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.2, Table 7-12, page 7-209
// Reference Revision: Rev. 0, 10/2009
// EVLDW is the SPE instruction evldw.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 322, Table B-1]
def EVLDW          : EVXForm_D<771, (outs sperc:$RT), (ins (spe8dis $D, $RA):$dst),
                               "evldw $RT, $dst", IIC_LdStLoad,
                               []>;
// EVLDWX is the SPE instruction evldwx.
// SPEPEM Table B-1 lists extended opcode 770 for evldwx.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 322
//     evldwx extended opcode 770
//
// Applicability:
//   SPE or embedded floating-point instruction evldwx.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 322 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evldwx is primary opcode 4 with extended opcode 0x302 in bits 21-31.
// e200z759n3CRM Table 6-9 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.2, Table 7-12, page 7-209
// Reference Revision: Rev. 0, 10/2009
// EVLDWX is the SPE instruction evldwx.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 322, Table B-1]
def EVLDWX         : EVXForm_1<770, (outs sperc:$RT), (ins (memrr $RA, $RB):$src),
                               "evldwx $RT, $src", IIC_LdStLoad,
                               []>;
// EVLHHESPLAT is the SPE instruction evlhhesplat.
// SPEPEM Table B-1 lists extended opcode 777 for evlhhesplat.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 322
//     evlhhesplat extended opcode 777
//
// Applicability:
//   SPE or embedded floating-point instruction evlhhesplat.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 322 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evlhhesplat is primary opcode 4 with extended opcode 0x309 in bits 21-31.
// UIMM is in bits 16-20. e200z759n3CRM Table 6-9 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.2, Table 7-12, page 7-209
// Reference Revision: Rev. 0, 10/2009
// EVLHHESPLAT is the SPE instruction evlhhesplat.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 322, Table B-1]
def EVLHHESPLAT    : EVXForm_D<777, (outs sperc:$RT), (ins (spe2dis $D, $RA):$dst),
                               "evlhhesplat $RT, $dst", IIC_LdStLoad, []>;
// EVLHHESPLATX is the SPE instruction evlhhesplatx.
// SPEPEM Table B-1 lists extended opcode 776 for evlhhesplatx.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 322
//     evlhhesplatx extended opcode 776
//
// Applicability:
//   SPE or embedded floating-point instruction evlhhesplatx.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 322 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evlhhesplatx is primary opcode 4 with extended opcode 0x308 in bits 21-31.
// e200z759n3CRM Table 6-9 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.2, Table 7-12, page 7-209
// Reference Revision: Rev. 0, 10/2009
// EVLHHESPLATX is the SPE instruction evlhhesplatx.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 322, Table B-1]
def EVLHHESPLATX   : EVXForm_1<776, (outs sperc:$RT), (ins (memrr $RA, $RB):$src),
                               "evlhhesplatx $RT, $src", IIC_LdStLoad, []>;
// EVLHHOUSPLAT is the SPE instruction evlhhousplat.
// SPEPEM Table B-1 lists extended opcode 781 for evlhhousplat.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 322
//     evlhhousplat extended opcode 781
//
// Applicability:
//   SPE or embedded floating-point instruction evlhhousplat.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 322 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evlhhousplat is primary opcode 4 with extended opcode 0x30D in bits 21-31.
// UIMM is in bits 16-20. e200z759n3CRM Table 6-9 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.2, Table 7-12, page 7-209
// Reference Revision: Rev. 0, 10/2009
// EVLHHOUSPLAT is the SPE instruction evlhhousplat.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 322, Table B-1]
def EVLHHOUSPLAT   : EVXForm_D<781, (outs sperc:$RT), (ins (spe2dis $D, $RA):$dst),
                               "evlhhousplat $RT, $dst", IIC_LdStLoad, []>;
// EVLHHOUSPLATX is the SPE instruction evlhhousplatx.
// SPEPEM Table B-1 lists extended opcode 780 for evlhhousplatx.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 322
//     evlhhousplatx extended opcode 780
//
// Applicability:
//   SPE or embedded floating-point instruction evlhhousplatx.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 322 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evlhhousplatx is primary opcode 4 with extended opcode 0x30C in bits 21-31.
// e200z759n3CRM Table 6-9 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.2, Table 7-12, page 7-209
// Reference Revision: Rev. 0, 10/2009
// EVLHHOUSPLATX is the SPE instruction evlhhousplatx.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 322, Table B-1]
def EVLHHOUSPLATX  : EVXForm_1<780, (outs sperc:$RT), (ins (memrr $RA, $RB):$src),
                               "evlhhousplatx $RT, $src", IIC_LdStLoad, []>;
// EVLHHOSSPLAT is the SPE instruction evlhhossplat.
// SPEPEM Table B-1 lists extended opcode 783 for evlhhossplat.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 322
//     evlhhossplat extended opcode 783
//
// Applicability:
//   SPE or embedded floating-point instruction evlhhossplat.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 322 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evlhhossplat is primary opcode 4 with extended opcode 0x30F in bits 21-31.
// UIMM is in bits 16-20. e200z759n3CRM Table 6-9 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.2, Table 7-12, page 7-209
// Reference Revision: Rev. 0, 10/2009
// EVLHHOSSPLAT is the SPE instruction evlhhossplat.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 322, Table B-1]
def EVLHHOSSPLAT   : EVXForm_D<783, (outs sperc:$RT), (ins (spe2dis $D, $RA):$dst),
                               "evlhhossplat $RT, $dst", IIC_LdStLoad, []>;
// EVLHHOSSPLATX is the SPE instruction evlhhossplatx.
// SPEPEM Table B-1 lists extended opcode 782 for evlhhossplatx.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 322
//     evlhhossplatx extended opcode 782
//
// Applicability:
//   SPE or embedded floating-point instruction evlhhossplatx.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 322 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evlhhossplatx is primary opcode 4 with extended opcode 0x30E in bits 21-31.
// e200z759n3CRM Table 6-9 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.2, Table 7-12, page 7-209
// Reference Revision: Rev. 0, 10/2009
// EVLHHOSSPLATX is the SPE instruction evlhhossplatx.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 322, Table B-1]
def EVLHHOSSPLATX  : EVXForm_1<782, (outs sperc:$RT), (ins (memrr $RA, $RB):$src),
                               "evlhhossplatx $RT, $src", IIC_LdStLoad, []>;
// EVLWHE is the SPE instruction evlwhe.
// SPEPEM Table B-1 lists extended opcode 785 for evlwhe.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 322
//     evlwhe extended opcode 785
//
// Applicability:
//   SPE or embedded floating-point instruction evlwhe.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 322 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evlwhe is primary opcode 4 with extended opcode 0x311 in bits 21-31. UIMM is
// in bits 16-20. e200z759n3CRM Table 6-9 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.2, Table 7-12, page 7-209
// Reference Revision: Rev. 0, 10/2009
// EVLWHE is the SPE instruction evlwhe.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 322, Table B-1]
def EVLWHE         : EVXForm_D<785, (outs sperc:$RT), (ins (spe4dis $D, $RA):$dst),
                               "evlwhe $RT, $dst", IIC_LdStLoad, []>;
// EVLWHEX is the SPE instruction evlwhex.
// SPEPEM Table B-1 lists extended opcode 784 for evlwhex.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 322
//     evlwhex extended opcode 784
//
// Applicability:
//   SPE or embedded floating-point instruction evlwhex.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 322 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evlwhex is primary opcode 4 with extended opcode 0x310 in bits 21-31.
// e200z759n3CRM Table 6-9 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.2, Table 7-12, page 7-209
// Reference Revision: Rev. 0, 10/2009
// EVLWHEX is the SPE instruction evlwhex.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 322, Table B-1]
def EVLWHEX        : EVXForm_1<784, (outs sperc:$RT), (ins (memrr $RA, $RB):$src),
                               "evlwhex $RT, $src", IIC_LdStLoad, []>;
// EVLWHOS is the SPE instruction evlwhos.
// SPEPEM Table B-1 lists extended opcode 791 for evlwhos.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 322
//     evlwhos extended opcode 791
//
// Applicability:
//   SPE or embedded floating-point instruction evlwhos.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 322 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evlwhos is primary opcode 4 with extended opcode 0x317 in bits 21-31. UIMM is
// in bits 16-20. e200z759n3CRM Table 6-9 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.2, Table 7-12, page 7-209
// Reference Revision: Rev. 0, 10/2009
// EVLWHOS is the SPE instruction evlwhos.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 322, Table B-1]
def EVLWHOS        : EVXForm_D<791, (outs sperc:$RT), (ins (spe4dis $D, $RA):$dst),
                               "evlwhos $RT, $dst", IIC_LdStLoad, []>;
// EVLWHOSX is the SPE instruction evlwhosx.
// SPEPEM Table B-1 lists extended opcode 790 for evlwhosx.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 322
//     evlwhosx extended opcode 790
//
// Applicability:
//   SPE or embedded floating-point instruction evlwhosx.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 322 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evlwhosx is primary opcode 4 with extended opcode 0x316 in bits 21-31.
// e200z759n3CRM Table 6-9 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.2, Table 7-12, page 7-209
// Reference Revision: Rev. 0, 10/2009
// EVLWHOSX is the SPE instruction evlwhosx.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 322, Table B-1]
def EVLWHOSX       : EVXForm_1<790, (outs sperc:$RT), (ins (memrr $RA, $RB):$src),
                               "evlwhosx $RT, $src", IIC_LdStLoad, []>;
// EVLWHOU is the SPE instruction evlwhou.
// SPEPEM Table B-1 lists extended opcode 789 for evlwhou.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 322
//     evlwhou extended opcode 789
//
// Applicability:
//   SPE or embedded floating-point instruction evlwhou.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 322 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evlwhou is primary opcode 4 with extended opcode 0x315 in bits 21-31. UIMM is
// in bits 16-20. e200z759n3CRM Table 6-9 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.2, Table 7-12, page 7-209
// Reference Revision: Rev. 0, 10/2009
// EVLWHOU is the SPE instruction evlwhou.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 322, Table B-1]
def EVLWHOU        : EVXForm_D<789, (outs sperc:$RT), (ins (spe4dis $D, $RA):$dst),
                               "evlwhou $RT, $dst", IIC_LdStLoad, []>;
// EVLWHOUX is the SPE instruction evlwhoux.
// SPEPEM Table B-1 lists extended opcode 788 for evlwhoux.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 322
//     evlwhoux extended opcode 788
//
// Applicability:
//   SPE or embedded floating-point instruction evlwhoux.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 322 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evlwhoux is primary opcode 4 with extended opcode 0x314 in bits 21-31.
// e200z759n3CRM Table 6-9 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.2, Table 7-12, page 7-209
// Reference Revision: Rev. 0, 10/2009
// EVLWHOUX is the SPE instruction evlwhoux.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 322, Table B-1]
def EVLWHOUX       : EVXForm_1<788, (outs sperc:$RT), (ins (memrr $RA, $RB):$src),
                               "evlwhoux $RT, $src", IIC_LdStLoad, []>;
// EVLWHSPLAT is the SPE instruction evlwhsplat.
// SPEPEM Table B-1 lists extended opcode 797 for evlwhsplat.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 322
//     evlwhsplat extended opcode 797
//
// Applicability:
//   SPE or embedded floating-point instruction evlwhsplat.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 322 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evlwhsplat is primary opcode 4 with extended opcode 0x31D in bits 21-31. UIMM
// is in bits 16-20. e200z759n3CRM Table 6-9 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.2, Table 7-12, page 7-209
// Reference Revision: Rev. 0, 10/2009
// EVLWHSPLAT is the SPE instruction evlwhsplat.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 322, Table B-1]
def EVLWHSPLAT     : EVXForm_D<797, (outs sperc:$RT), (ins (spe4dis $D, $RA):$dst),
                               "evlwhsplat $RT, $dst", IIC_LdStLoad, []>;
// EVLWHSPLATX is the SPE instruction evlwhsplatx.
// SPEPEM Table B-1 lists extended opcode 796 for evlwhsplatx.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 322
//     evlwhsplatx extended opcode 796
//
// Applicability:
//   SPE or embedded floating-point instruction evlwhsplatx.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 322 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evlwhsplatx is primary opcode 4 with extended opcode 0x31C in bits 21-31.
// e200z759n3CRM Table 6-9 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.2, Table 7-12, page 7-209
// Reference Revision: Rev. 0, 10/2009
// EVLWHSPLATX is the SPE instruction evlwhsplatx.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 322, Table B-1]
def EVLWHSPLATX    : EVXForm_1<796, (outs sperc:$RT), (ins (memrr $RA, $RB):$src),
                               "evlwhsplatx $RT, $src", IIC_LdStLoad, []>;
// EVLWWSPLAT is the SPE instruction evlwwsplat.
// SPEPEM Table B-1 lists extended opcode 793 for evlwwsplat.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 323
//     evlwwsplat extended opcode 793
//
// Applicability:
//   SPE or embedded floating-point instruction evlwwsplat.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 323 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evlwwsplat is primary opcode 4 with extended opcode 0x319 in bits 21-31. UIMM
// is in bits 16-20. e200z759n3CRM Table 6-9 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.2, Table 7-12, page 7-209
// Reference Revision: Rev. 0, 10/2009
// EVLWWSPLAT is the SPE instruction evlwwsplat.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 323, Table B-1]
def EVLWWSPLAT     : EVXForm_D<793, (outs sperc:$RT), (ins (spe4dis $D, $RA):$dst),
                               "evlwwsplat $RT, $dst", IIC_LdStLoad, []>;
// EVLWWSPLATX is the SPE instruction evlwwsplatx.
// SPEPEM Table B-1 lists extended opcode 792 for evlwwsplatx.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 323
//     evlwwsplatx extended opcode 792
//
// Applicability:
//   SPE or embedded floating-point instruction evlwwsplatx.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 323 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evlwwsplatx is primary opcode 4 with extended opcode 0x318 in bits 21-31.
// e200z759n3CRM Table 6-9 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.2, Table 7-12, page 7-209
// Reference Revision: Rev. 0, 10/2009
// EVLWWSPLATX is the SPE instruction evlwwsplatx.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 323, Table B-1]
def EVLWWSPLATX    : EVXForm_1<792, (outs sperc:$RT), (ins (memrr $RA, $RB):$src),
                               "evlwwsplatx $RT, $src", IIC_LdStLoad, []>;

// EVMERGEHI is the SPE instruction evmergehi.
// SPEPEM Table B-1 lists extended opcode 556 for evmergehi.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 323
//     evmergehi extended opcode 556
//
// Applicability:
//   SPE or embedded floating-point instruction evmergehi.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 323 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evmergehi is primary opcode 4 with extended opcode 0x22C in bits 21-31.
// e200z759n3CRM Table 6-8 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.1, Table 7-11, page 7-207
// Reference Revision: Rev. 0, 10/2009
// EVMERGEHI is the SPE instruction evmergehi.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 323, Table B-1]
def EVMERGEHI      : EVXForm_1<556, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmergehi $RT, $RA, $RB", IIC_VecGeneral, []>;
// EVMERGELO is the SPE instruction evmergelo.
// SPEPEM Table B-1 lists extended opcode 557 for evmergelo.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 323
//     evmergelo extended opcode 557
//
// Applicability:
//   SPE or embedded floating-point instruction evmergelo.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 323 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evmergelo is primary opcode 4 with extended opcode 0x22D in bits 21-31.
// e200z759n3CRM Table 6-8 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.1, Table 7-11, page 7-207
// Reference Revision: Rev. 0, 10/2009
// EVMERGELO is the SPE instruction evmergelo.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 323, Table B-1]
def EVMERGELO      : EVXForm_1<557, (outs sperc:$RT), (ins gprc:$RA, gprc:$RB),
                               "evmergelo $RT, $RA, $RB", IIC_VecGeneral, []>;
// EVMERGEHILO is the SPE instruction evmergehilo.
// SPEPEM Table B-1 lists extended opcode 558 for evmergehilo.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 323
//     evmergehilo extended opcode 558
//
// Applicability:
//   SPE or embedded floating-point instruction evmergehilo.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 323 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evmergehilo is primary opcode 4 with extended opcode 0x22E in bits 21-31.
// e200z759n3CRM Table 6-8 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.1, Table 7-11, page 7-207
// Reference Revision: Rev. 0, 10/2009
// EVMERGEHILO is the SPE instruction evmergehilo.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 323, Table B-1]
def EVMERGEHILO    : EVXForm_1<558, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmergehilo $RT, $RA, $RB", IIC_VecGeneral, []>;
// EVMERGELOHI is the SPE instruction evmergelohi.
// SPEPEM Table B-1 lists extended opcode 559 for evmergelohi.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 323
//     evmergelohi extended opcode 559
//
// Applicability:
//   SPE or embedded floating-point instruction evmergelohi.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 323 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evmergelohi is primary opcode 4 with extended opcode 0x22F in bits 21-31.
// e200z759n3CRM Table 6-8 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.1, Table 7-11, page 7-208
// Reference Revision: Rev. 0, 10/2009
// EVMERGELOHI is the SPE instruction evmergelohi.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 323, Table B-1]
def EVMERGELOHI    : EVXForm_1<559, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmergelohi $RT, $RA, $RB", IIC_VecGeneral, []>;

// evmhegsmfaa is primary opcode 4 with extended opcode 0x52B in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-210
// Reference Revision: Rev. 0, 10/2009
let Uses = [SPEACC], Defs = [SPEACC] in
// EVMHEGSMFAA is the SPE instruction evmhegsmfaa.
// SPEPEM Table B-1 lists extended opcode 1323 for evmhegsmfaa.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 323
//     evmhegsmfaa extended opcode 1323
//
// Applicability:
//   SPE or embedded floating-point instruction evmhegsmfaa.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 323 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMHEGSMFAA is the SPE instruction evmhegsmfaa.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 323, Table B-1]
def EVMHEGSMFAA    : EVXForm_1<1323, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmhegsmfaa $RT, $RA, $RB", IIC_VecComplex, []>;
// evmhegsmfan is primary opcode 4 with extended opcode 0x5AB in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-210
// Reference Revision: Rev. 0, 10/2009
let Uses = [SPEACC], Defs = [SPEACC] in
// EVMHEGSMFAN is the SPE instruction evmhegsmfan.
// SPEPEM Table B-1 lists extended opcode 1451 for evmhegsmfan.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 323
//     evmhegsmfan extended opcode 1451
//
// Applicability:
//   SPE or embedded floating-point instruction evmhegsmfan.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 323 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMHEGSMFAN is the SPE instruction evmhegsmfan.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 323, Table B-1]
def EVMHEGSMFAN    : EVXForm_1<1451, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmhegsmfan $RT, $RA, $RB", IIC_VecComplex, []>;
// evmhegsmiaa is primary opcode 4 with extended opcode 0x529 in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-210
// Reference Revision: Rev. 0, 10/2009
let Uses = [SPEACC], Defs = [SPEACC] in
// EVMHEGSMIAA is the SPE instruction evmhegsmiaa.
// SPEPEM Table B-1 lists extended opcode 1321 for evmhegsmiaa.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 323
//     evmhegsmiaa extended opcode 1321
//
// Applicability:
//   SPE or embedded floating-point instruction evmhegsmiaa.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 323 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMHEGSMIAA is the SPE instruction evmhegsmiaa.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 323, Table B-1]
def EVMHEGSMIAA    : EVXForm_1<1321, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmhegsmiaa $RT, $RA, $RB", IIC_VecComplex, []>;
// evmhegsmian is primary opcode 4 with extended opcode 0x5A9 in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-210
// Reference Revision: Rev. 0, 10/2009
let Uses = [SPEACC], Defs = [SPEACC] in
// EVMHEGSMIAN is the SPE instruction evmhegsmian.
// SPEPEM Table B-1 lists extended opcode 1449 for evmhegsmian.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 323
//     evmhegsmian extended opcode 1449
//
// Applicability:
//   SPE or embedded floating-point instruction evmhegsmian.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 323 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMHEGSMIAN is the SPE instruction evmhegsmian.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 323, Table B-1]
def EVMHEGSMIAN    : EVXForm_1<1449, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmhegsmian $RT, $RA, $RB", IIC_VecComplex, []>;
// evmhegumiaa is primary opcode 4 with extended opcode 0x528 in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-210
// Reference Revision: Rev. 0, 10/2009
let Uses = [SPEACC], Defs = [SPEACC] in
// EVMHEGUMIAA is the SPE instruction evmhegumiaa.
// SPEPEM Table B-1 lists extended opcode 1320 for evmhegumiaa.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 323
//     evmhegumiaa extended opcode 1320
//
// Applicability:
//   SPE or embedded floating-point instruction evmhegumiaa.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 323 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMHEGUMIAA is the SPE instruction evmhegumiaa.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 323, Table B-1]
def EVMHEGUMIAA    : EVXForm_1<1320, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmhegumiaa $RT, $RA, $RB", IIC_VecComplex, []>;
// evmhegumian is primary opcode 4 with extended opcode 0x5A8 in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-210
// Reference Revision: Rev. 0, 10/2009
let Uses = [SPEACC], Defs = [SPEACC] in
// EVMHEGUMIAN is the SPE instruction evmhegumian.
// SPEPEM Table B-1 lists extended opcode 1448 for evmhegumian.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 323
//     evmhegumian extended opcode 1448
//
// Applicability:
//   SPE or embedded floating-point instruction evmhegumian.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 323 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMHEGUMIAN is the SPE instruction evmhegumian.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 323, Table B-1]
def EVMHEGUMIAN    : EVXForm_1<1448, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmhegumian $RT, $RA, $RB", IIC_VecComplex, []>;

// EVMHESMF is the SPE instruction evmhesmf.
// SPEPEM Table B-1 lists extended opcode 1035 for evmhesmf.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 323
//     evmhesmf extended opcode 1035
//
// Applicability:
//   SPE or embedded floating-point instruction evmhesmf.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 323 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evmhesmf is primary opcode 4 with extended opcode 0x40B in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-210
// Reference Revision: Rev. 0, 10/2009
// EVMHESMF is the SPE instruction evmhesmf.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 323, Table B-1]
def EVMHESMF       : EVXForm_1<1035, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmhesmf $RT, $RA, $RB", IIC_VecComplex, []>;
// evmhesmfa is primary opcode 4 with extended opcode 0x42B in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-210
// Reference Revision: Rev. 0, 10/2009
let Defs = [SPEACC] in
// EVMHESMFA is the SPE instruction evmhesmfa.
// SPEPEM Table B-1 lists extended opcode 1067 for evmhesmfa.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 323
//     evmhesmfa extended opcode 1067
//
// Applicability:
//   SPE or embedded floating-point instruction evmhesmfa.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 323 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMHESMFA is the SPE instruction evmhesmfa.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 323, Table B-1]
def EVMHESMFA      : EVXForm_1<1067, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmhesmfa $RT, $RA, $RB", IIC_VecComplex, []>;
// evmhesmfaaw is primary opcode 4 with extended opcode 0x50B in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-210
// Reference Revision: Rev. 0, 10/2009
let Uses = [SPEACC], Defs = [SPEACC] in
// EVMHESMFAAW is the SPE instruction evmhesmfaaw.
// SPEPEM Table B-1 lists extended opcode 1291 for evmhesmfaaw.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 323
//     evmhesmfaaw extended opcode 1291
//
// Applicability:
//   SPE or embedded floating-point instruction evmhesmfaaw.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 323 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMHESMFAAW is the SPE instruction evmhesmfaaw.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 323, Table B-1]
def EVMHESMFAAW    : EVXForm_1<1291, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmhesmfaaw $RT, $RA, $RB", IIC_VecComplex, []>;
// evmhesmfanw is primary opcode 4 with extended opcode 0x58B in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-210
// Reference Revision: Rev. 0, 10/2009
let Uses = [SPEACC], Defs = [SPEACC] in
// EVMHESMFANW is the SPE instruction evmhesmfanw.
// SPEPEM Table B-1 lists extended opcode 1419 for evmhesmfanw.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 323
//     evmhesmfanw extended opcode 1419
//
// Applicability:
//   SPE or embedded floating-point instruction evmhesmfanw.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 323 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMHESMFANW is the SPE instruction evmhesmfanw.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 323, Table B-1]
def EVMHESMFANW    : EVXForm_1<1419, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmhesmfanw $RT, $RA, $RB", IIC_VecComplex, []>;
// EVMHESMI is the SPE instruction evmhesmi.
// SPEPEM Table B-1 lists extended opcode 1033 for evmhesmi.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 323
//     evmhesmi extended opcode 1033
//
// Applicability:
//   SPE or embedded floating-point instruction evmhesmi.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 323 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evmhesmi is primary opcode 4 with extended opcode 0x409 in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-210
// Reference Revision: Rev. 0, 10/2009
// EVMHESMI is the SPE instruction evmhesmi.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 323, Table B-1]
def EVMHESMI       : EVXForm_1<1033, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmhesmi $RT, $RA, $RB", IIC_VecComplex, []>;
// evmhesmia is primary opcode 4 with extended opcode 0x429 in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-210
// Reference Revision: Rev. 0, 10/2009
let Defs = [SPEACC] in
// EVMHESMIA is the SPE instruction evmhesmia.
// SPEPEM Table B-1 lists extended opcode 1065 for evmhesmia.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 323
//     evmhesmia extended opcode 1065
//
// Applicability:
//   SPE or embedded floating-point instruction evmhesmia.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 323 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMHESMIA is the SPE instruction evmhesmia.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 323, Table B-1]
def EVMHESMIA      : EVXForm_1<1065, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmhesmia $RT, $RA, $RB", IIC_VecComplex, []>;
// evmhesmiaaw is primary opcode 4 with extended opcode 0x509 in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-210
// Reference Revision: Rev. 0, 10/2009
let Uses = [SPEACC], Defs = [SPEACC] in
// EVMHESMIAAW is the SPE instruction evmhesmiaaw.
// SPEPEM Table B-1 lists extended opcode 1289 for evmhesmiaaw.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 323
//     evmhesmiaaw extended opcode 1289
//
// Applicability:
//   SPE or embedded floating-point instruction evmhesmiaaw.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 323 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMHESMIAAW is the SPE instruction evmhesmiaaw.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 323, Table B-1]
def EVMHESMIAAW    : EVXForm_1<1289, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmhesmiaaw $RT, $RA, $RB", IIC_VecComplex, []>;
// evmhesmianw is primary opcode 4 with extended opcode 0x589 in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-210
// Reference Revision: Rev. 0, 10/2009
let Uses = [SPEACC], Defs = [SPEACC] in
// EVMHESMIANW is the SPE instruction evmhesmianw.
// SPEPEM Table B-1 lists extended opcode 1417 for evmhesmianw.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 323
//     evmhesmianw extended opcode 1417
//
// Applicability:
//   SPE or embedded floating-point instruction evmhesmianw.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 323 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMHESMIANW is the SPE instruction evmhesmianw.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 323, Table B-1]
def EVMHESMIANW    : EVXForm_1<1417, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmhesmianw $RT, $RA, $RB", IIC_VecComplex, []>;
// EVMHESSF is the SPE instruction evmhessf.
// SPEPEM Table B-1 lists extended opcode 1027 for evmhessf.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 323
//     evmhessf extended opcode 1027
//
// Applicability:
//   SPE or embedded floating-point instruction evmhessf.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 323 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evmhessf is primary opcode 4 with extended opcode 0x403 in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-210
// Reference Revision: Rev. 0, 10/2009
// EVMHESSF is the SPE instruction evmhessf.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 323, Table B-1]
def EVMHESSF       : EVXForm_1<1027, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmhessf $RT, $RA, $RB", IIC_VecComplex, []>;
// evmhessfa is primary opcode 4 with extended opcode 0x423 in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-210
// Reference Revision: Rev. 0, 10/2009
let Defs = [SPEACC] in
// EVMHESSFA is the SPE instruction evmhessfa.
// SPEPEM Table B-1 lists extended opcode 1059 for evmhessfa.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 323
//     evmhessfa extended opcode 1059
//
// Applicability:
//   SPE or embedded floating-point instruction evmhessfa.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 323 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMHESSFA is the SPE instruction evmhessfa.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 323, Table B-1]
def EVMHESSFA      : EVXForm_1<1059, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmhessfa $RT, $RA, $RB", IIC_VecComplex, []>;
// evmhessfaaw is primary opcode 4 with extended opcode 0x503 in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-211
// Reference Revision: Rev. 0, 10/2009
let Uses = [SPEACC], Defs = [SPEACC] in
// EVMHESSFAAW is the SPE instruction evmhessfaaw.
// SPEPEM Table B-1 lists extended opcode 1283 for evmhessfaaw.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 323
//     evmhessfaaw extended opcode 1283
//
// Applicability:
//   SPE or embedded floating-point instruction evmhessfaaw.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 323 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMHESSFAAW is the SPE instruction evmhessfaaw.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 323, Table B-1]
def EVMHESSFAAW    : EVXForm_1<1283, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmhessfaaw $RT, $RA, $RB", IIC_VecComplex, []>;
// evmhessfanw is primary opcode 4 with extended opcode 0x583 in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-211
// Reference Revision: Rev. 0, 10/2009
let Uses = [SPEACC], Defs = [SPEACC] in
// EVMHESSFANW is the SPE instruction evmhessfanw.
// SPEPEM Table B-1 lists extended opcode 1411 for evmhessfanw.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 323
//     evmhessfanw extended opcode 1411
//
// Applicability:
//   SPE or embedded floating-point instruction evmhessfanw.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 323 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMHESSFANW is the SPE instruction evmhessfanw.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 323, Table B-1]
def EVMHESSFANW    : EVXForm_1<1411, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmhessfanw $RT, $RA, $RB", IIC_VecComplex, []>;
// evmhessiaaw is primary opcode 4 with extended opcode 0x501 in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-211
// Reference Revision: Rev. 0, 10/2009
let Uses = [SPEACC], Defs = [SPEACC] in
// EVMHESSIAAW is the SPE instruction evmhessiaaw.
// SPEPEM Table B-1 lists extended opcode 1281 for evmhessiaaw.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 323
//     evmhessiaaw extended opcode 1281
//
// Applicability:
//   SPE or embedded floating-point instruction evmhessiaaw.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 323 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMHESSIAAW is the SPE instruction evmhessiaaw.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 323, Table B-1]
def EVMHESSIAAW    : EVXForm_1<1281, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmhessiaaw $RT, $RA, $RB", IIC_VecComplex, []>;
// evmhessianw is primary opcode 4 with extended opcode 0x581 in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-211
// Reference Revision: Rev. 0, 10/2009
let Uses = [SPEACC], Defs = [SPEACC] in
// EVMHESSIANW is the SPE instruction evmhessianw.
// SPEPEM Table B-1 lists extended opcode 1409 for evmhessianw.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 323
//     evmhessianw extended opcode 1409
//
// Applicability:
//   SPE or embedded floating-point instruction evmhessianw.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 323 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMHESSIANW is the SPE instruction evmhessianw.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 323, Table B-1]
def EVMHESSIANW    : EVXForm_1<1409, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmhessianw $RT, $RA, $RB", IIC_VecComplex, []>;
// EVMHEUMI is the SPE instruction evmheumi.
// SPEPEM Table B-1 lists extended opcode 1032 for evmheumi.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 323
//     evmheumi extended opcode 1032
//
// Applicability:
//   SPE or embedded floating-point instruction evmheumi.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 323 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evmheumi is primary opcode 4 with extended opcode 0x408 in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-211
// Reference Revision: Rev. 0, 10/2009
// EVMHEUMI is the SPE instruction evmheumi.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 323, Table B-1]
def EVMHEUMI       : EVXForm_1<1032, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmheumi $RT, $RA, $RB", IIC_VecComplex, []>;
// evmheumia is primary opcode 4 with extended opcode 0x428 in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-211
// Reference Revision: Rev. 0, 10/2009
let Defs = [SPEACC] in
// EVMHEUMIA is the SPE instruction evmheumia.
// SPEPEM Table B-1 lists extended opcode 1064 for evmheumia.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 323
//     evmheumia extended opcode 1064
//
// Applicability:
//   SPE or embedded floating-point instruction evmheumia.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 323 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMHEUMIA is the SPE instruction evmheumia.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 323, Table B-1]
def EVMHEUMIA      : EVXForm_1<1064, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmheumia $RT, $RA, $RB", IIC_VecComplex, []>;
// evmheumiaaw is primary opcode 4 with extended opcode 0x508 in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-211
// Reference Revision: Rev. 0, 10/2009
let Uses = [SPEACC], Defs = [SPEACC] in
// EVMHEUMIAAW is the SPE instruction evmheumiaaw.
// SPEPEM Table B-1 lists extended opcode 1288 for evmheumiaaw.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 323
//     evmheumiaaw extended opcode 1288
//
// Applicability:
//   SPE or embedded floating-point instruction evmheumiaaw.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 323 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMHEUMIAAW is the SPE instruction evmheumiaaw.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 323, Table B-1]
def EVMHEUMIAAW    : EVXForm_1<1288, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmheumiaaw $RT, $RA, $RB", IIC_VecComplex, []>;
// evmheumianw is primary opcode 4 with extended opcode 0x588 in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-211
// Reference Revision: Rev. 0, 10/2009
let Uses = [SPEACC], Defs = [SPEACC] in
// EVMHEUMIANW is the SPE instruction evmheumianw.
// SPEPEM Table B-1 lists extended opcode 1416 for evmheumianw.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 323
//     evmheumianw extended opcode 1416
//
// Applicability:
//   SPE or embedded floating-point instruction evmheumianw.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 323 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMHEUMIANW is the SPE instruction evmheumianw.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 323, Table B-1]
def EVMHEUMIANW    : EVXForm_1<1416, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmheumianw $RT, $RA, $RB", IIC_VecComplex, []>;
// evmheusiaaw is primary opcode 4 with extended opcode 0x500 in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-211
// Reference Revision: Rev. 0, 10/2009
let Uses = [SPEACC], Defs = [SPEACC] in
// EVMHEUSIAAW is the SPE instruction evmheusiaaw.
// SPEPEM Table B-1 lists extended opcode 1280 for evmheusiaaw.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 323
//     evmheusiaaw extended opcode 1280
//
// Applicability:
//   SPE or embedded floating-point instruction evmheusiaaw.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 323 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMHEUSIAAW is the SPE instruction evmheusiaaw.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 323, Table B-1]
def EVMHEUSIAAW    : EVXForm_1<1280, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmheusiaaw $RT, $RA, $RB", IIC_VecComplex, []>;
// evmheusianw is primary opcode 4 with extended opcode 0x580 in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-211
// Reference Revision: Rev. 0, 10/2009
let Uses = [SPEACC], Defs = [SPEACC] in
// EVMHEUSIANW is the SPE instruction evmheusianw.
// SPEPEM Table B-1 lists extended opcode 1408 for evmheusianw.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 323
//     evmheusianw extended opcode 1408
//
// Applicability:
//   SPE or embedded floating-point instruction evmheusianw.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 323 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMHEUSIANW is the SPE instruction evmheusianw.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 323, Table B-1]
def EVMHEUSIANW    : EVXForm_1<1408, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmheusianw $RT, $RA, $RB", IIC_VecComplex, []>;
// evmhogsmfaa is primary opcode 4 with extended opcode 0x52F in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-211
// Reference Revision: Rev. 0, 10/2009
let Uses = [SPEACC], Defs = [SPEACC] in
// EVMHOGSMFAA is the SPE instruction evmhogsmfaa.
// SPEPEM Table B-1 lists extended opcode 1327 for evmhogsmfaa.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 323
//     evmhogsmfaa extended opcode 1327
//
// Applicability:
//   SPE or embedded floating-point instruction evmhogsmfaa.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 323 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMHOGSMFAA is the SPE instruction evmhogsmfaa.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 323, Table B-1]
def EVMHOGSMFAA    : EVXForm_1<1327, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmhogsmfaa $RT, $RA, $RB", IIC_VecComplex, []>;
// evmhogsmfan is primary opcode 4 with extended opcode 0x5AF in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-211
// Reference Revision: Rev. 0, 10/2009
let Uses = [SPEACC], Defs = [SPEACC] in
// EVMHOGSMFAN is the SPE instruction evmhogsmfan.
// SPEPEM Table B-1 lists extended opcode 1455 for evmhogsmfan.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 324
//     evmhogsmfan extended opcode 1455
//
// Applicability:
//   SPE or embedded floating-point instruction evmhogsmfan.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 324 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMHOGSMFAN is the SPE instruction evmhogsmfan.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 324, Table B-1]
def EVMHOGSMFAN    : EVXForm_1<1455, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmhogsmfan $RT, $RA, $RB", IIC_VecComplex, []>;
// evmhogsmiaa is primary opcode 4 with extended opcode 0x52D in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-211
// Reference Revision: Rev. 0, 10/2009
let Uses = [SPEACC], Defs = [SPEACC] in
// EVMHOGSMIAA is the SPE instruction evmhogsmiaa.
// SPEPEM Table B-1 lists extended opcode 1325 for evmhogsmiaa.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 324
//     evmhogsmiaa extended opcode 1325
//
// Applicability:
//   SPE or embedded floating-point instruction evmhogsmiaa.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 324 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMHOGSMIAA is the SPE instruction evmhogsmiaa.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 324, Table B-1]
def EVMHOGSMIAA    : EVXForm_1<1325, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmhogsmiaa $RT, $RA, $RB", IIC_VecComplex, []>;
// evmhogsmian is primary opcode 4 with extended opcode 0x5AD in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-211
// Reference Revision: Rev. 0, 10/2009
let Uses = [SPEACC], Defs = [SPEACC] in
// EVMHOGSMIAN is the SPE instruction evmhogsmian.
// SPEPEM Table B-1 lists extended opcode 1453 for evmhogsmian.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 324
//     evmhogsmian extended opcode 1453
//
// Applicability:
//   SPE or embedded floating-point instruction evmhogsmian.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 324 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMHOGSMIAN is the SPE instruction evmhogsmian.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 324, Table B-1]
def EVMHOGSMIAN    : EVXForm_1<1453, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmhogsmian $RT, $RA, $RB", IIC_VecComplex, []>;
// evmhogumiaa is primary opcode 4 with extended opcode 0x52C in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-211
// Reference Revision: Rev. 0, 10/2009
let Uses = [SPEACC], Defs = [SPEACC] in
// EVMHOGUMIAA is the SPE instruction evmhogumiaa.
// SPEPEM Table B-1 lists extended opcode 1324 for evmhogumiaa.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 324
//     evmhogumiaa extended opcode 1324
//
// Applicability:
//   SPE or embedded floating-point instruction evmhogumiaa.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 324 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMHOGUMIAA is the SPE instruction evmhogumiaa.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 324, Table B-1]
def EVMHOGUMIAA    : EVXForm_1<1324, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmhogumiaa $RT, $RA, $RB", IIC_VecComplex, []>;
// evmhogumian is primary opcode 4 with extended opcode 0x5AC in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-211
// Reference Revision: Rev. 0, 10/2009
let Uses = [SPEACC], Defs = [SPEACC] in
// EVMHOGUMIAN is the SPE instruction evmhogumian.
// SPEPEM Table B-1 lists extended opcode 1452 for evmhogumian.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 324
//     evmhogumian extended opcode 1452
//
// Applicability:
//   SPE or embedded floating-point instruction evmhogumian.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 324 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMHOGUMIAN is the SPE instruction evmhogumian.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 324, Table B-1]
def EVMHOGUMIAN    : EVXForm_1<1452, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmhogumian $RT, $RA, $RB", IIC_VecComplex, []>;
// EVMHOSMF is the SPE instruction evmhosmf.
// SPEPEM Table B-1 lists extended opcode 1039 for evmhosmf.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 324
//     evmhosmf extended opcode 1039
//
// Applicability:
//   SPE or embedded floating-point instruction evmhosmf.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 324 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evmhosmf is primary opcode 4 with extended opcode 0x40F in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-211
// Reference Revision: Rev. 0, 10/2009
// EVMHOSMF is the SPE instruction evmhosmf.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 324, Table B-1]
def EVMHOSMF       : EVXForm_1<1039, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmhosmf $RT, $RA, $RB", IIC_VecComplex, []>;
// evmhosmfa is primary opcode 4 with extended opcode 0x42F in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-211
// Reference Revision: Rev. 0, 10/2009
let Defs = [SPEACC] in
// EVMHOSMFA is the SPE instruction evmhosmfa.
// SPEPEM Table B-1 lists extended opcode 1071 for evmhosmfa.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 324
//     evmhosmfa extended opcode 1071
//
// Applicability:
//   SPE or embedded floating-point instruction evmhosmfa.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 324 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMHOSMFA is the SPE instruction evmhosmfa.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 324, Table B-1]
def EVMHOSMFA      : EVXForm_1<1071, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmhosmfa $RT, $RA, $RB", IIC_VecComplex, []>;
// evmhosmfaaw is primary opcode 4 with extended opcode 0x50F in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-211
// Reference Revision: Rev. 0, 10/2009
let Uses = [SPEACC], Defs = [SPEACC] in
// EVMHOSMFAAW is the SPE instruction evmhosmfaaw.
// SPEPEM Table B-1 lists extended opcode 1295 for evmhosmfaaw.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 324
//     evmhosmfaaw extended opcode 1295
//
// Applicability:
//   SPE or embedded floating-point instruction evmhosmfaaw.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 324 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMHOSMFAAW is the SPE instruction evmhosmfaaw.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 324, Table B-1]
def EVMHOSMFAAW    : EVXForm_1<1295, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmhosmfaaw $RT, $RA, $RB", IIC_VecComplex, []>;
// evmhosmfanw is primary opcode 4 with extended opcode 0x58F in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-211
// Reference Revision: Rev. 0, 10/2009
let Uses = [SPEACC], Defs = [SPEACC] in
// EVMHOSMFANW is the SPE instruction evmhosmfanw.
// SPEPEM Table B-1 lists extended opcode 1423 for evmhosmfanw.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 324
//     evmhosmfanw extended opcode 1423
//
// Applicability:
//   SPE or embedded floating-point instruction evmhosmfanw.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 324 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMHOSMFANW is the SPE instruction evmhosmfanw.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 324, Table B-1]
def EVMHOSMFANW    : EVXForm_1<1423, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmhosmfanw $RT, $RA, $RB", IIC_VecComplex, []>;
// EVMHOSMI is the SPE instruction evmhosmi.
// SPEPEM Table B-1 lists extended opcode 1037 for evmhosmi.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 324
//     evmhosmi extended opcode 1037
//
// Applicability:
//   SPE or embedded floating-point instruction evmhosmi.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 324 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evmhosmi is primary opcode 4 with extended opcode 0x40D in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-211
// Reference Revision: Rev. 0, 10/2009
// EVMHOSMI is the SPE instruction evmhosmi.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 324, Table B-1]
def EVMHOSMI       : EVXForm_1<1037, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmhosmi $RT, $RA, $RB", IIC_VecComplex, []>;
// evmhosmia is primary opcode 4 with extended opcode 0x42D in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-211
// Reference Revision: Rev. 0, 10/2009
let Defs = [SPEACC] in
// EVMHOSMIA is the SPE instruction evmhosmia.
// SPEPEM Table B-1 lists extended opcode 1069 for evmhosmia.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 324
//     evmhosmia extended opcode 1069
//
// Applicability:
//   SPE or embedded floating-point instruction evmhosmia.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 324 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMHOSMIA is the SPE instruction evmhosmia.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 324, Table B-1]
def EVMHOSMIA      : EVXForm_1<1069, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmhosmia $RT, $RA, $RB", IIC_VecComplex, []>;
// evmhosmiaaw is primary opcode 4 with extended opcode 0x50D in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-211
// Reference Revision: Rev. 0, 10/2009
let Uses = [SPEACC], Defs = [SPEACC] in
// EVMHOSMIAAW is the SPE instruction evmhosmiaaw.
// SPEPEM Table B-1 lists extended opcode 1293 for evmhosmiaaw.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 324
//     evmhosmiaaw extended opcode 1293
//
// Applicability:
//   SPE or embedded floating-point instruction evmhosmiaaw.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 324 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMHOSMIAAW is the SPE instruction evmhosmiaaw.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 324, Table B-1]
def EVMHOSMIAAW    : EVXForm_1<1293, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmhosmiaaw $RT, $RA, $RB", IIC_VecComplex, []>;
// evmhosmianw is primary opcode 4 with extended opcode 0x58D in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-211
// Reference Revision: Rev. 0, 10/2009
let Uses = [SPEACC], Defs = [SPEACC] in
// EVMHOSMIANW is the SPE instruction evmhosmianw.
// SPEPEM Table B-1 lists extended opcode 1421 for evmhosmianw.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 324
//     evmhosmianw extended opcode 1421
//
// Applicability:
//   SPE or embedded floating-point instruction evmhosmianw.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 324 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMHOSMIANW is the SPE instruction evmhosmianw.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 324, Table B-1]
def EVMHOSMIANW    : EVXForm_1<1421, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmhosmianw $RT, $RA, $RB", IIC_VecComplex, []>;
// EVMHOSSF is the SPE instruction evmhossf.
// SPEPEM Table B-1 lists extended opcode 1031 for evmhossf.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 324
//     evmhossf extended opcode 1031
//
// Applicability:
//   SPE or embedded floating-point instruction evmhossf.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 324 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evmhossf is primary opcode 4 with extended opcode 0x407 in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-211
// Reference Revision: Rev. 0, 10/2009
// EVMHOSSF is the SPE instruction evmhossf.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 324, Table B-1]
def EVMHOSSF       : EVXForm_1<1031, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmhossf $RT, $RA, $RB", IIC_VecComplex, []>;
// evmhossfa is primary opcode 4 with extended opcode 0x427 in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-211
// Reference Revision: Rev. 0, 10/2009
let Defs = [SPEACC] in
// EVMHOSSFA is the SPE instruction evmhossfa.
// SPEPEM Table B-1 lists extended opcode 1063 for evmhossfa.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 324
//     evmhossfa extended opcode 1063
//
// Applicability:
//   SPE or embedded floating-point instruction evmhossfa.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 324 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMHOSSFA is the SPE instruction evmhossfa.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 324, Table B-1]
def EVMHOSSFA      : EVXForm_1<1063, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmhossfa $RT, $RA, $RB", IIC_VecComplex, []>;
// evmhossfaaw is primary opcode 4 with extended opcode 0x507 in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-211
// Reference Revision: Rev. 0, 10/2009
let Uses = [SPEACC], Defs = [SPEACC] in
// EVMHOSSFAAW is the SPE instruction evmhossfaaw.
// SPEPEM Table B-1 lists extended opcode 1287 for evmhossfaaw.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 324
//     evmhossfaaw extended opcode 1287
//
// Applicability:
//   SPE or embedded floating-point instruction evmhossfaaw.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 324 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMHOSSFAAW is the SPE instruction evmhossfaaw.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 324, Table B-1]
def EVMHOSSFAAW    : EVXForm_1<1287, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmhossfaaw $RT, $RA, $RB", IIC_VecComplex, []>;
// evmhossfanw is primary opcode 4 with extended opcode 0x587 in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-211
// Reference Revision: Rev. 0, 10/2009
let Uses = [SPEACC], Defs = [SPEACC] in
// EVMHOSSFANW is the SPE instruction evmhossfanw.
// SPEPEM Table B-1 lists extended opcode 1415 for evmhossfanw.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 324
//     evmhossfanw extended opcode 1415
//
// Applicability:
//   SPE or embedded floating-point instruction evmhossfanw.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 324 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMHOSSFANW is the SPE instruction evmhossfanw.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 324, Table B-1]
def EVMHOSSFANW    : EVXForm_1<1415, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmhossfanw $RT, $RA, $RB", IIC_VecComplex, []>;
// evmhossiaaw is primary opcode 4 with extended opcode 0x505 in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-211
// Reference Revision: Rev. 0, 10/2009
let Uses = [SPEACC], Defs = [SPEACC] in
// EVMHOSSIAAW is the SPE instruction evmhossiaaw.
// SPEPEM Table B-1 lists extended opcode 1285 for evmhossiaaw.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 324
//     evmhossiaaw extended opcode 1285
//
// Applicability:
//   SPE or embedded floating-point instruction evmhossiaaw.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 324 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMHOSSIAAW is the SPE instruction evmhossiaaw.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 324, Table B-1]
def EVMHOSSIAAW    : EVXForm_1<1285, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmhossiaaw $RT, $RA, $RB", IIC_VecComplex, []>;
// evmhossianw is primary opcode 4 with extended opcode 0x585 in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-211
// Reference Revision: Rev. 0, 10/2009
let Uses = [SPEACC], Defs = [SPEACC] in
// EVMHOSSIANW is the SPE instruction evmhossianw.
// SPEPEM Table B-1 lists extended opcode 1413 for evmhossianw.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 324
//     evmhossianw extended opcode 1413
//
// Applicability:
//   SPE or embedded floating-point instruction evmhossianw.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 324 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMHOSSIANW is the SPE instruction evmhossianw.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 324, Table B-1]
def EVMHOSSIANW    : EVXForm_1<1413, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmhossianw $RT, $RA, $RB", IIC_VecComplex, []>;
// EVMHOUMI is the SPE instruction evmhoumi.
// SPEPEM Table B-1 lists extended opcode 1036 for evmhoumi.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 324
//     evmhoumi extended opcode 1036
//
// Applicability:
//   SPE or embedded floating-point instruction evmhoumi.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 324 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evmhoumi is primary opcode 4 with extended opcode 0x40C in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-211
// Reference Revision: Rev. 0, 10/2009
// EVMHOUMI is the SPE instruction evmhoumi.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 324, Table B-1]
def EVMHOUMI       : EVXForm_1<1036, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmhoumi $RT, $RA, $RB", IIC_VecComplex, []>;
// evmhoumia is primary opcode 4 with extended opcode 0x42C in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-212
// Reference Revision: Rev. 0, 10/2009
let Defs = [SPEACC] in
// EVMHOUMIA is the SPE instruction evmhoumia.
// SPEPEM Table B-1 lists extended opcode 1068 for evmhoumia.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 324
//     evmhoumia extended opcode 1068
//
// Applicability:
//   SPE or embedded floating-point instruction evmhoumia.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 324 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMHOUMIA is the SPE instruction evmhoumia.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 324, Table B-1]
def EVMHOUMIA      : EVXForm_1<1068, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmhoumia $RT, $RA, $RB", IIC_VecComplex, []>;
// evmhoumiaaw is primary opcode 4 with extended opcode 0x50C in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-212
// Reference Revision: Rev. 0, 10/2009
let Uses = [SPEACC], Defs = [SPEACC] in
// EVMHOUMIAAW is the SPE instruction evmhoumiaaw.
// SPEPEM Table B-1 lists extended opcode 1292 for evmhoumiaaw.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 324
//     evmhoumiaaw extended opcode 1292
//
// Applicability:
//   SPE or embedded floating-point instruction evmhoumiaaw.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 324 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMHOUMIAAW is the SPE instruction evmhoumiaaw.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 324, Table B-1]
def EVMHOUMIAAW    : EVXForm_1<1292, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmhoumiaaw $RT, $RA, $RB", IIC_VecComplex, []>;
// evmhoumianw is primary opcode 4 with extended opcode 0x58C in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-212
// Reference Revision: Rev. 0, 10/2009
let Uses = [SPEACC], Defs = [SPEACC] in
// EVMHOUMIANW is the SPE instruction evmhoumianw.
// SPEPEM Table B-1 lists extended opcode 1420 for evmhoumianw.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 324
//     evmhoumianw extended opcode 1420
//
// Applicability:
//   SPE or embedded floating-point instruction evmhoumianw.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 324 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMHOUMIANW is the SPE instruction evmhoumianw.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 324, Table B-1]
def EVMHOUMIANW    : EVXForm_1<1420, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmhoumianw $RT, $RA, $RB", IIC_VecComplex, []>;
// evmhousiaaw is primary opcode 4 with extended opcode 0x504 in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-212
// Reference Revision: Rev. 0, 10/2009
let Uses = [SPEACC], Defs = [SPEACC] in
// EVMHOUSIAAW is the SPE instruction evmhousiaaw.
// SPEPEM Table B-1 lists extended opcode 1284 for evmhousiaaw.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 324
//     evmhousiaaw extended opcode 1284
//
// Applicability:
//   SPE or embedded floating-point instruction evmhousiaaw.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 324 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMHOUSIAAW is the SPE instruction evmhousiaaw.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 324, Table B-1]
def EVMHOUSIAAW    : EVXForm_1<1284, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmhousiaaw $RT, $RA, $RB", IIC_VecComplex, []>;
// evmhousianw is primary opcode 4 with extended opcode 0x584 in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-212
// Reference Revision: Rev. 0, 10/2009
let Uses = [SPEACC], Defs = [SPEACC] in
// EVMHOUSIANW is the SPE instruction evmhousianw.
// SPEPEM Table B-1 lists extended opcode 1412 for evmhousianw.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 324
//     evmhousianw extended opcode 1412
//
// Applicability:
//   SPE or embedded floating-point instruction evmhousianw.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 324 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMHOUSIANW is the SPE instruction evmhousianw.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 324, Table B-1]
def EVMHOUSIANW    : EVXForm_1<1412, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmhousianw $RT, $RA, $RB", IIC_VecComplex, []>;

// evmra is primary opcode 4 with extended opcode 0x4C4 in bits 21-31. Bits
// 16-20 must be 0. e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-212
// Reference Revision: Rev. 0, 10/2009
let Defs = [SPEACC] in
// EVMRA is the SPE instruction evmra.
// SPEPEM Table B-1 lists extended opcode 1220 for evmra.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 324
//     evmra extended opcode 1220
//
// Applicability:
//   SPE or embedded floating-point instruction evmra.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 324 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMRA is the SPE instruction evmra.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 324, Table B-1]
def EVMRA          : EVXForm_2<1220, (outs sperc:$RT), (ins sperc:$RA),
                               "evmra $RT, $RA", IIC_VecComplex, []>;

// EVMWHSMF is the SPE instruction evmwhsmf.
// SPEPEM Table B-1 lists extended opcode 1103 for evmwhsmf.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 324
//     evmwhsmf extended opcode 1103
//
// Applicability:
//   SPE or embedded floating-point instruction evmwhsmf.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 324 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evmwhsmf is primary opcode 4 with extended opcode 0x44F in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-212
// Reference Revision: Rev. 0, 10/2009
// EVMWHSMF is the SPE instruction evmwhsmf.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 324, Table B-1]
def EVMWHSMF       : EVXForm_1<1103, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmwhsmf $RT, $RA, $RB", IIC_VecComplex, []>;
// evmwhsmfa is primary opcode 4 with extended opcode 0x46F in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-212
// Reference Revision: Rev. 0, 10/2009
let Defs = [SPEACC] in
// EVMWHSMFA is the SPE instruction evmwhsmfa.
// SPEPEM Table B-1 lists extended opcode 1135 for evmwhsmfa.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 324
//     evmwhsmfa extended opcode 1135
//
// Applicability:
//   SPE or embedded floating-point instruction evmwhsmfa.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 324 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMWHSMFA is the SPE instruction evmwhsmfa.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 324, Table B-1]
def EVMWHSMFA      : EVXForm_1<1135, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmwhsmfa $RT, $RA, $RB", IIC_VecComplex, []>;
// EVMWHSMI is the SPE instruction evmwhsmi.
// SPEPEM Table B-1 lists extended opcode 1101 for evmwhsmi.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 324
//     evmwhsmi extended opcode 1101
//
// Applicability:
//   SPE or embedded floating-point instruction evmwhsmi.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 324 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evmwhsmi is primary opcode 4 with extended opcode 0x44D in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-212
// Reference Revision: Rev. 0, 10/2009
// EVMWHSMI is the SPE instruction evmwhsmi.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 324, Table B-1]
def EVMWHSMI       : EVXForm_1<1101, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmwhsmi $RT, $RA, $RB", IIC_VecComplex, []>;
// evmwhsmia is primary opcode 4 with extended opcode 0x46D in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-212
// Reference Revision: Rev. 0, 10/2009
let Defs = [SPEACC] in
// EVMWHSMIA is the SPE instruction evmwhsmia.
// SPEPEM Table B-1 lists extended opcode 1133 for evmwhsmia.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 324
//     evmwhsmia extended opcode 1133
//
// Applicability:
//   SPE or embedded floating-point instruction evmwhsmia.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 324 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMWHSMIA is the SPE instruction evmwhsmia.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 324, Table B-1]
def EVMWHSMIA      : EVXForm_1<1133, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmwhsmia $RT, $RA, $RB", IIC_VecComplex, []>;
// EVMWHSSF is the SPE instruction evmwhssf.
// SPEPEM Table B-1 lists extended opcode 1095 for evmwhssf.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 324
//     evmwhssf extended opcode 1095
//
// Applicability:
//   SPE or embedded floating-point instruction evmwhssf.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 324 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evmwhssf is primary opcode 4 with extended opcode 0x447 in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-212
// Reference Revision: Rev. 0, 10/2009
// EVMWHSSF is the SPE instruction evmwhssf.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 324, Table B-1]
def EVMWHSSF       : EVXForm_1<1095, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmwhssf $RT, $RA, $RB", IIC_VecComplex, []>;
// evmwhssfa is primary opcode 4 with extended opcode 0x467 in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-212
// Reference Revision: Rev. 0, 10/2009
let Defs = [SPEACC] in
// EVMWHSSFA is the SPE instruction evmwhssfa.
// SPEPEM Table B-1 lists extended opcode 1127 for evmwhssfa.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 324
//     evmwhssfa extended opcode 1127
//
// Applicability:
//   SPE or embedded floating-point instruction evmwhssfa.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 324 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMWHSSFA is the SPE instruction evmwhssfa.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 324, Table B-1]
def EVMWHSSFA      : EVXForm_1<1127, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmwhssfa $RT, $RA, $RB", IIC_VecComplex, []>;
// EVMWHUMI is the SPE instruction evmwhumi.
// SPEPEM Table B-1 lists extended opcode 1100 for evmwhumi.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 325
//     evmwhumi extended opcode 1100
//
// Applicability:
//   SPE or embedded floating-point instruction evmwhumi.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 325 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evmwhumi is primary opcode 4 with extended opcode 0x44C in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-212
// Reference Revision: Rev. 0, 10/2009
// EVMWHUMI is the SPE instruction evmwhumi.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 325, Table B-1]
def EVMWHUMI       : EVXForm_1<1100, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmwhumi $RT, $RA, $RB", IIC_VecComplex, []>;
// evmwhumia is primary opcode 4 with extended opcode 0x46C in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-212
// Reference Revision: Rev. 0, 10/2009
let Defs = [SPEACC] in
// EVMWHUMIA is the SPE instruction evmwhumia.
// SPEPEM Table B-1 lists extended opcode 1132 for evmwhumia.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 325
//     evmwhumia extended opcode 1132
//
// Applicability:
//   SPE or embedded floating-point instruction evmwhumia.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 325 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMWHUMIA is the SPE instruction evmwhumia.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 325, Table B-1]
def EVMWHUMIA      : EVXForm_1<1132, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmwhumia $RT, $RA, $RB", IIC_VecComplex, []>;
// evmwlsmiaaw is primary opcode 4 with extended opcode 0x549 in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-212
// Reference Revision: Rev. 0, 10/2009
let Uses = [SPEACC], Defs = [SPEACC] in
// EVMWLSMIAAW is the SPE instruction evmwlsmiaaw.
// PDF p. 251 shows evmwlsmiaaw with the 11-bit extended opcode 1353.
// The definition uses that extended opcode. Operand fields are not fixed opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Instruction diagram
//     PDF p. 251
//     evmwlsmiaaw extended opcode 1353
//
// Applicability:
//   SPE instruction evmwlsmiaaw.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The diagram on PDF p. 251 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMWLSMIAAW is the SPE instruction evmwlsmiaaw.
def EVMWLSMIAAW    : EVXForm_1<1353, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmwlsmiaaw $RT, $RA, $RB", IIC_VecComplex, []>;
// evmwlsmianw is primary opcode 4 with extended opcode 0x5C9 in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-212
// Reference Revision: Rev. 0, 10/2009
let Uses = [SPEACC], Defs = [SPEACC] in
// EVMWLSMIANW is the SPE instruction evmwlsmianw.
// PDF p. 252 shows evmwlsmianw with the 11-bit extended opcode 1481.
// The definition uses that extended opcode. Operand fields are not fixed opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Instruction diagram
//     PDF p. 252
//     evmwlsmianw extended opcode 1481
//
// Applicability:
//   SPE instruction evmwlsmianw.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The diagram on PDF p. 252 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMWLSMIANW is the SPE instruction evmwlsmianw.
def EVMWLSMIANW    : EVXForm_1<1481, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmwlsmianw $RT, $RA, $RB", IIC_VecComplex, []>;
// evmwlssiaaw is primary opcode 4 with extended opcode 0x541 in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-212
// Reference Revision: Rev. 0, 10/2009
let Uses = [SPEACC], Defs = [SPEACC] in
// EVMWLSSIAAW is the SPE instruction evmwlssiaaw.
// PDF p. 253 shows evmwlssiaaw with the 11-bit extended opcode 1345.
// The definition uses that extended opcode. Operand fields are not fixed opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Instruction diagram
//     PDF p. 253
//     evmwlssiaaw extended opcode 1345
//
// Applicability:
//   SPE instruction evmwlssiaaw.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The diagram on PDF p. 253 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMWLSSIAAW is the SPE instruction evmwlssiaaw.
def EVMWLSSIAAW    : EVXForm_1<1345, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmwlssiaaw $RT, $RA, $RB", IIC_VecComplex, []>;
// evmwlssianw is primary opcode 4 with extended opcode 0x5C1 in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-212
// Reference Revision: Rev. 0, 10/2009
let Uses = [SPEACC], Defs = [SPEACC] in
// EVMWLSSIANW is the SPE instruction evmwlssianw.
// PDF p. 255 shows evmwlssianw with the 11-bit extended opcode 1473.
// The definition uses that extended opcode. Operand fields are not fixed opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Instruction diagram
//     PDF p. 255
//     evmwlssianw extended opcode 1473
//
// Applicability:
//   SPE instruction evmwlssianw.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The diagram on PDF p. 255 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMWLSSIANW is the SPE instruction evmwlssianw.
def EVMWLSSIANW    : EVXForm_1<1473, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmwlssianw $RT, $RA, $RB", IIC_VecComplex, []>;
// EVMWLUMI is the SPE instruction evmwlumi.
// SPEPEM Table B-1 lists extended opcode 1096 for evmwlumi.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 325
//     evmwlumi extended opcode 1096
//
// Applicability:
//   SPE or embedded floating-point instruction evmwlumi.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 325 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evmwlumi is primary opcode 4 with extended opcode 0x448 in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-212
// Reference Revision: Rev. 0, 10/2009
// EVMWLUMI is the SPE instruction evmwlumi.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 325, Table B-1]
def EVMWLUMI       : EVXForm_1<1096, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmwlumi $RT, $RA, $RB", IIC_VecComplex,
                               []>;
// evmwlumia is primary opcode 4 with extended opcode 0x468 in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-212
// Reference Revision: Rev. 0, 10/2009
let Defs = [SPEACC] in
// EVMWLUMIA is the SPE instruction evmwlumia.
// SPEPEM Table B-1 lists extended opcode 1128 for evmwlumia.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 325
//     evmwlumia extended opcode 1128
//
// Applicability:
//   SPE or embedded floating-point instruction evmwlumia.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 325 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMWLUMIA is the SPE instruction evmwlumia.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 325, Table B-1]
def EVMWLUMIA      : EVXForm_1<1128, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmwlumia $RT, $RA, $RB", IIC_VecComplex, []>;
// evmwlumiaaw is primary opcode 4 with extended opcode 0x548 in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-212
// Reference Revision: Rev. 0, 10/2009
let Uses = [SPEACC], Defs = [SPEACC] in
// EVMWLUMIAAW is the SPE instruction evmwlumiaaw.
// SPEPEM Table B-1 lists extended opcode 1352 for evmwlumiaaw.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 325
//     evmwlumiaaw extended opcode 1352
//
// Applicability:
//   SPE or embedded floating-point instruction evmwlumiaaw.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 325 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMWLUMIAAW is the SPE instruction evmwlumiaaw.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 325, Table B-1]
def EVMWLUMIAAW    : EVXForm_1<1352, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmwlumiaaw $RT, $RA, $RB", IIC_VecComplex, []>;
// evmwlumianw is primary opcode 4 with extended opcode 0x5C8 in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-212
// Reference Revision: Rev. 0, 10/2009
let Uses = [SPEACC], Defs = [SPEACC] in
// EVMWLUMIANW is the SPE instruction evmwlumianw.
// SPEPEM Table B-1 lists extended opcode 1480 for evmwlumianw.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 325
//     evmwlumianw extended opcode 1480
//
// Applicability:
//   SPE or embedded floating-point instruction evmwlumianw.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 325 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMWLUMIANW is the SPE instruction evmwlumianw.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 325, Table B-1]
def EVMWLUMIANW    : EVXForm_1<1480, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmwlumianw $RT, $RA, $RB", IIC_VecComplex, []>;
// evmwlusiaaw is primary opcode 4 with extended opcode 0x540 in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-212
// Reference Revision: Rev. 0, 10/2009
let Uses = [SPEACC], Defs = [SPEACC] in
// EVMWLUSIAAW is the SPE instruction evmwlusiaaw.
// SPEPEM Table B-1 lists extended opcode 1344 for evmwlusiaaw.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 325
//     evmwlusiaaw extended opcode 1344
//
// Applicability:
//   SPE or embedded floating-point instruction evmwlusiaaw.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 325 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMWLUSIAAW is the SPE instruction evmwlusiaaw.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 325, Table B-1]
def EVMWLUSIAAW    : EVXForm_1<1344, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmwlusiaaw $RT, $RA, $RB", IIC_VecComplex, []>;
// evmwlusianw is primary opcode 4 with extended opcode 0x5C0 in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-212
// Reference Revision: Rev. 0, 10/2009
let Uses = [SPEACC], Defs = [SPEACC] in
// EVMWLUSIANW is the SPE instruction evmwlusianw.
// SPEPEM Table B-1 lists extended opcode 1472 for evmwlusianw.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 325
//     evmwlusianw extended opcode 1472
//
// Applicability:
//   SPE or embedded floating-point instruction evmwlusianw.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 325 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMWLUSIANW is the SPE instruction evmwlusianw.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 325, Table B-1]
def EVMWLUSIANW    : EVXForm_1<1472, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmwlusianw $RT, $RA, $RB", IIC_VecComplex, []>;
// EVMWSMF is the SPE instruction evmwsmf.
// SPEPEM Table B-1 lists extended opcode 1115 for evmwsmf.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 325
//     evmwsmf extended opcode 1115
//
// Applicability:
//   SPE or embedded floating-point instruction evmwsmf.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 325 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evmwsmf is primary opcode 4 with extended opcode 0x45B in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-212
// Reference Revision: Rev. 0, 10/2009
// EVMWSMF is the SPE instruction evmwsmf.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 325, Table B-1]
def EVMWSMF        : EVXForm_1<1115, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmwsmf $RT, $RA, $RB", IIC_VecComplex, []>;
// evmwsmfa is primary opcode 4 with extended opcode 0x47B in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-212
// Reference Revision: Rev. 0, 10/2009
let Defs = [SPEACC] in
// EVMWSMFA is the SPE instruction evmwsmfa.
// SPEPEM Table B-1 lists extended opcode 1147 for evmwsmfa.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 325
//     evmwsmfa extended opcode 1147
//
// Applicability:
//   SPE or embedded floating-point instruction evmwsmfa.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 325 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMWSMFA is the SPE instruction evmwsmfa.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 325, Table B-1]
def EVMWSMFA       : EVXForm_1<1147, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmwsmfa $RT, $RA, $RB", IIC_VecComplex, []>;
// evmwsmfaa is primary opcode 4 with extended opcode 0x55B in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-212
// Reference Revision: Rev. 0, 10/2009
let Uses = [SPEACC], Defs = [SPEACC] in
// EVMWSMFAA is the SPE instruction evmwsmfaa.
// SPEPEM Table B-1 lists extended opcode 1371 for evmwsmfaa.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 325
//     evmwsmfaa extended opcode 1371
//
// Applicability:
//   SPE or embedded floating-point instruction evmwsmfaa.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 325 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMWSMFAA is the SPE instruction evmwsmfaa.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 325, Table B-1]
def EVMWSMFAA      : EVXForm_1<1371, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmwsmfaa $RT, $RA, $RB", IIC_VecComplex, []>;
// evmwsmfan is primary opcode 4 with extended opcode 0x5DB in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-212
// Reference Revision: Rev. 0, 10/2009
let Uses = [SPEACC], Defs = [SPEACC] in
// EVMWSMFAN is the SPE instruction evmwsmfan.
// SPEPEM Table B-1 lists extended opcode 1499 for evmwsmfan.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 325
//     evmwsmfan extended opcode 1499
//
// Applicability:
//   SPE or embedded floating-point instruction evmwsmfan.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 325 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMWSMFAN is the SPE instruction evmwsmfan.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 325, Table B-1]
def EVMWSMFAN      : EVXForm_1<1499, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmwsmfan $RT, $RA, $RB", IIC_VecComplex, []>;
// EVMWSMI is the SPE instruction evmwsmi.
// SPEPEM Table B-1 lists extended opcode 1113 for evmwsmi.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 325
//     evmwsmi extended opcode 1113
//
// Applicability:
//   SPE or embedded floating-point instruction evmwsmi.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 325 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evmwsmi is primary opcode 4 with extended opcode 0x459 in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-212
// Reference Revision: Rev. 0, 10/2009
// EVMWSMI is the SPE instruction evmwsmi.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 325, Table B-1]
def EVMWSMI        : EVXForm_1<1113, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmwsmi $RT, $RA, $RB", IIC_VecComplex, []>;
// evmwsmia is primary opcode 4 with extended opcode 0x479 in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-212
// Reference Revision: Rev. 0, 10/2009
let Defs = [SPEACC] in
// EVMWSMIA is the SPE instruction evmwsmia.
// SPEPEM Table B-1 lists extended opcode 1145 for evmwsmia.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 325
//     evmwsmia extended opcode 1145
//
// Applicability:
//   SPE or embedded floating-point instruction evmwsmia.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 325 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMWSMIA is the SPE instruction evmwsmia.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 325, Table B-1]
def EVMWSMIA       : EVXForm_1<1145, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmwsmia $RT, $RA, $RB", IIC_VecComplex, []>;
// evmwsmiaa is primary opcode 4 with extended opcode 0x559 in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-212
// Reference Revision: Rev. 0, 10/2009
let Uses = [SPEACC], Defs = [SPEACC] in
// EVMWSMIAA is the SPE instruction evmwsmiaa.
// SPEPEM Table B-1 lists extended opcode 1369 for evmwsmiaa.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 325
//     evmwsmiaa extended opcode 1369
//
// Applicability:
//   SPE or embedded floating-point instruction evmwsmiaa.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 325 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMWSMIAA is the SPE instruction evmwsmiaa.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 325, Table B-1]
def EVMWSMIAA      : EVXForm_1<1369, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmwsmiaa $RT, $RA, $RB", IIC_VecComplex, []>;
// evmwsmian is primary opcode 4 with extended opcode 0x5D9 in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-213
// Reference Revision: Rev. 0, 10/2009
let Uses = [SPEACC], Defs = [SPEACC] in
// EVMWSMIAN is the SPE instruction evmwsmian.
// SPEPEM Table B-1 lists extended opcode 1497 for evmwsmian.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 325
//     evmwsmian extended opcode 1497
//
// Applicability:
//   SPE or embedded floating-point instruction evmwsmian.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 325 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMWSMIAN is the SPE instruction evmwsmian.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 325, Table B-1]
def EVMWSMIAN      : EVXForm_1<1497, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmwsmian $RT, $RA, $RB", IIC_VecComplex, []>;
// EVMWSSF is the SPE instruction evmwssf.
// SPEPEM Table B-1 lists extended opcode 1107 for evmwssf.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 325
//     evmwssf extended opcode 1107
//
// Applicability:
//   SPE or embedded floating-point instruction evmwssf.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 325 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evmwssf is primary opcode 4 with extended opcode 0x453 in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-213
// Reference Revision: Rev. 0, 10/2009
// EVMWSSF is the SPE instruction evmwssf.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 325, Table B-1]
def EVMWSSF        : EVXForm_1<1107, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmwssf $RT, $RA, $RB", IIC_VecComplex, []>;
// evmwssfa is primary opcode 4 with extended opcode 0x473 in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-213
// Reference Revision: Rev. 0, 10/2009
let Defs = [SPEACC] in
// EVMWSSFA is the SPE instruction evmwssfa.
// SPEPEM Table B-1 lists extended opcode 1139 for evmwssfa.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 325
//     evmwssfa extended opcode 1139
//
// Applicability:
//   SPE or embedded floating-point instruction evmwssfa.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 325 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMWSSFA is the SPE instruction evmwssfa.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 325, Table B-1]
def EVMWSSFA       : EVXForm_1<1139, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmwssfa $RT, $RA, $RB", IIC_VecComplex, []>;
// evmwssfaa is primary opcode 4 with extended opcode 0x553 in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-213
// Reference Revision: Rev. 0, 10/2009
let Uses = [SPEACC], Defs = [SPEACC] in
// EVMWSSFAA is the SPE instruction evmwssfaa.
// SPEPEM Table B-1 lists extended opcode 1363 for evmwssfaa.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 325
//     evmwssfaa extended opcode 1363
//
// Applicability:
//   SPE or embedded floating-point instruction evmwssfaa.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 325 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMWSSFAA is the SPE instruction evmwssfaa.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 325, Table B-1]
def EVMWSSFAA      : EVXForm_1<1363, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmwssfaa $RT, $RA, $RB", IIC_VecComplex, []>;
// evmwssfan is primary opcode 4 with extended opcode 0x5D3 in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-213
// Reference Revision: Rev. 0, 10/2009
let Uses = [SPEACC], Defs = [SPEACC] in
// EVMWSSFAN is the SPE instruction evmwssfan.
// SPEPEM Table B-1 lists extended opcode 1491 for evmwssfan.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 325
//     evmwssfan extended opcode 1491
//
// Applicability:
//   SPE or embedded floating-point instruction evmwssfan.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 325 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMWSSFAN is the SPE instruction evmwssfan.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 325, Table B-1]
def EVMWSSFAN      : EVXForm_1<1491, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmwssfan $RT, $RA, $RB", IIC_VecComplex, []>;
// EVMWUMI is the SPE instruction evmwumi.
// SPEPEM Table B-1 lists extended opcode 1112 for evmwumi.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 325
//     evmwumi extended opcode 1112
//
// Applicability:
//   SPE or embedded floating-point instruction evmwumi.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 325 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evmwumi is primary opcode 4 with extended opcode 0x458 in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-213
// Reference Revision: Rev. 0, 10/2009
// EVMWUMI is the SPE instruction evmwumi.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 325, Table B-1]
def EVMWUMI        : EVXForm_1<1112, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmwumi $RT, $RA, $RB", IIC_VecComplex, []>;
// evmwumia is primary opcode 4 with extended opcode 0x478 in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-213
// Reference Revision: Rev. 0, 10/2009
let Defs = [SPEACC] in
// EVMWUMIA is the SPE instruction evmwumia.
// SPEPEM Table B-1 lists extended opcode 1144 for evmwumia.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 325
//     evmwumia extended opcode 1144
//
// Applicability:
//   SPE or embedded floating-point instruction evmwumia.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 325 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMWUMIA is the SPE instruction evmwumia.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 325, Table B-1]
def EVMWUMIA       : EVXForm_1<1144, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmwumia $RT, $RA, $RB", IIC_VecComplex, []>;
// evmwumiaa is primary opcode 4 with extended opcode 0x558 in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-213
// Reference Revision: Rev. 0, 10/2009
let Uses = [SPEACC], Defs = [SPEACC] in
// EVMWUMIAA is the SPE instruction evmwumiaa.
// SPEPEM Table B-1 lists extended opcode 1368 for evmwumiaa.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 325
//     evmwumiaa extended opcode 1368
//
// Applicability:
//   SPE or embedded floating-point instruction evmwumiaa.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 325 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMWUMIAA is the SPE instruction evmwumiaa.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 325, Table B-1]
def EVMWUMIAA      : EVXForm_1<1368, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmwumiaa $RT, $RA, $RB", IIC_VecComplex, []>;
// evmwumian is primary opcode 4 with extended opcode 0x5D8 in bits 21-31.
// e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-213
// Reference Revision: Rev. 0, 10/2009
let Uses = [SPEACC], Defs = [SPEACC] in
// EVMWUMIAN is the SPE instruction evmwumian.
// SPEPEM Table B-1 lists extended opcode 1496 for evmwumian.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 325
//     evmwumian extended opcode 1496
//
// Applicability:
//   SPE or embedded floating-point instruction evmwumian.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 325 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVMWUMIAN is the SPE instruction evmwumian.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 325, Table B-1]
def EVMWUMIAN      : EVXForm_1<1496, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evmwumian $RT, $RA, $RB", IIC_VecComplex, []>;


// EVNAND is the SPE instruction evnand.
// SPEPEM Table B-1 lists extended opcode 542 for evnand.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 325
//     evnand extended opcode 542
//
// Applicability:
//   SPE or embedded floating-point instruction evnand.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 325 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evnand is primary opcode 4 with extended opcode 0x21E in bits 21-31.
// e200z759n3CRM Table 6-8 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.1, Table 7-11, page 7-208
// Reference Revision: Rev. 0, 10/2009
// EVNAND is the SPE instruction evnand.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 325, Table B-1]
def EVNAND         : EVXForm_1<542, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evnand $RT, $RA, $RB", IIC_VecGeneral,
                               []>;

// EVNEG is the SPE instruction evneg.
// SPEPEM Table B-1 lists extended opcode 521 for evneg.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 325
//     evneg extended opcode 521
//
// Applicability:
//   SPE or embedded floating-point instruction evneg.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 325 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evneg is primary opcode 4 with extended opcode 0x209 in bits 21-31. Bits
// 16-20 must be 0. e200z759n3CRM Table 6-8 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.1, Table 7-11, page 7-208
// Reference Revision: Rev. 0, 10/2009
// EVNEG is the SPE instruction evneg.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 325, Table B-1]
def EVNEG          : EVXForm_2<521, (outs sperc:$RT), (ins sperc:$RA),
                               "evneg $RT, $RA", IIC_VecGeneral,
                               []>;

// EVNOR is the SPE instruction evnor.
// SPEPEM Table B-1 lists extended opcode 536 for evnor.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 325
//     evnor extended opcode 536
//
// Applicability:
//   SPE or embedded floating-point instruction evnor.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 325 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evnor is primary opcode 4 with extended opcode 0x218 in bits 21-31.
// e200z759n3CRM Table 6-8 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.1, Table 7-11, page 7-208
// Reference Revision: Rev. 0, 10/2009
// EVNOR is the SPE instruction evnor.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 325, Table B-1]
def EVNOR          : EVXForm_1<536, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evnor $RT, $RA, $RB", IIC_VecGeneral,
                               []>;
// EVOR is the SPE instruction evor.
// SPEPEM Table B-1 lists extended opcode 535 for evor.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 325
//     evor extended opcode 535
//
// Applicability:
//   SPE or embedded floating-point instruction evor.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 325 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evor is primary opcode 4 with extended opcode 0x217 in bits 21-31.
// e200z759n3CRM Table 6-8 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.1, Table 7-11, page 7-208
// Reference Revision: Rev. 0, 10/2009
// EVOR is the SPE instruction evor.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 325, Table B-1]
def EVOR           : EVXForm_1<535, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evor $RT, $RA, $RB", IIC_VecGeneral,
                               []>;
// EVORC is the SPE instruction evorc.
// SPEPEM Table B-1 lists extended opcode 539 for evorc.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 325
//     evorc extended opcode 539
//
// Applicability:
//   SPE or embedded floating-point instruction evorc.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 325 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evorc is primary opcode 4 with extended opcode 0x21B in bits 21-31.
// e200z759n3CRM Table 6-8 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.1, Table 7-11, page 7-208
// Reference Revision: Rev. 0, 10/2009
// EVORC is the SPE instruction evorc.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 325, Table B-1]
def EVORC          : EVXForm_1<539, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evorc $RT, $RA, $RB", IIC_VecGeneral,
                               []>;

// EVRLWI is the SPE instruction evrlwi.
// SPEPEM Table B-1 lists extended opcode 554 for evrlwi.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 326
//     evrlwi extended opcode 554
//
// Applicability:
//   SPE or embedded floating-point instruction evrlwi.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 326 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evrlwi is primary opcode 4 with extended opcode 0x22A in bits 21-31. UIMM is
// in bits 16-20. e200z759n3CRM Table 6-8 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.1, Table 7-11, page 7-208
// Reference Revision: Rev. 0, 10/2009
// EVRLWI is the SPE instruction evrlwi.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 326, Table B-1]
def EVRLWI         : EVXForm_1<554, (outs sperc:$RT), (ins sperc:$RA, u5imm:$RB),
                               "evrlwi $RT, $RA, $RB", IIC_VecGeneral, []>;
// EVRLW is the SPE instruction evrlw.
// SPEPEM Table B-1 lists extended opcode 552 for evrlw.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 325
//     evrlw extended opcode 552
//
// Applicability:
//   SPE or embedded floating-point instruction evrlw.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 325 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evrlw is primary opcode 4 with extended opcode 0x228 in bits 21-31.
// e200z759n3CRM Table 6-8 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.1, Table 7-11, page 7-208
// Reference Revision: Rev. 0, 10/2009
// EVRLW is the SPE instruction evrlw.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 325, Table B-1]
def EVRLW          : EVXForm_1<552, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evrlw $RT, $RA, $RB", IIC_VecGeneral,
                               []>;

// EVRNDW is the SPE instruction evrndw.
// SPEPEM Table B-1 lists extended opcode 524 for evrndw.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 326
//     evrndw extended opcode 524
//
// Applicability:
//   SPE or embedded floating-point instruction evrndw.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 326 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evrndw is primary opcode 4 with extended opcode 0x20C in bits 21-31. Bits
// 16-20 must be 0. e200z759n3CRM Table 6-8 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.1, Table 7-11, page 7-208
// Reference Revision: Rev. 0, 10/2009
// EVRNDW is the SPE instruction evrndw.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 326, Table B-1]
def EVRNDW         : EVXForm_2<524, (outs sperc:$RT), (ins sperc:$RA),
                               "evrndw $RT, $RA", IIC_VecGeneral, []>;

// EVSEL is the SPE instruction evsel.
// PDF p. 281 shows evsel with bits 21:28 equal to 79 and crS in bits 29:31.
// The definition uses that extended opcode. Operand fields are not fixed opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Instruction diagram
//     PDF p. 281
//     evsel extended opcode 79
//
// Applicability:
//   SPE instruction evsel.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The diagram on PDF p. 281 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evsel is primary opcode 4; bits 21-28 hold 0b01001111 and bits 29-31 hold
// crfS. e200z759n3CRM Table 6-8 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.1, Table 7-11, page 7-208
// Reference Revision: Rev. 0, 10/2009
// EVSEL is the SPE instruction evsel.
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 281, Table 6-8]
def EVSEL          : EVXForm_4<79, (outs sperc:$RT),
                               (ins sperc:$RA, sperc:$RB, crrc:$crD),
                               "evsel $RT, $RA, $RB, $crD", IIC_VecGeneral, []>;

// EVSLWI is the SPE instruction evslwi.
// SPEPEM Table B-1 lists extended opcode 550 for evslwi.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 326
//     evslwi extended opcode 550
//
// Applicability:
//   SPE or embedded floating-point instruction evslwi.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 326 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evslwi is primary opcode 4 with extended opcode 0x226 in bits 21-31. UIMM is
// in bits 16-20. e200z759n3CRM Table 6-8 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.1, Table 7-11, page 7-208
// Reference Revision: Rev. 0, 10/2009
// EVSLWI is the SPE instruction evslwi.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 326, Table B-1]
def EVSLWI         : EVXForm_1<550, (outs sperc:$RT), (ins sperc:$RA, u5imm:$RB),
                               "evslwi $RT, $RA, $RB", IIC_VecGeneral, []>;
// EVSLW is the SPE instruction evslw.
// SPEPEM Table B-1 lists extended opcode 548 for evslw.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 326
//     evslw extended opcode 548
//
// Applicability:
//   SPE or embedded floating-point instruction evslw.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 326 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evslw is primary opcode 4 with extended opcode 0x224 in bits 21-31.
// e200z759n3CRM Table 6-8 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.1, Table 7-11, page 7-208
// Reference Revision: Rev. 0, 10/2009
// EVSLW is the SPE instruction evslw.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 326, Table B-1]
def EVSLW          : EVXForm_1<548, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evslw $RT, $RA, $RB", IIC_VecGeneral,
                               []>;

// EVSPLATFI is the SPE instruction evsplatfi.
// SPEPEM Table B-1 lists extended opcode 555 for evsplatfi.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 326
//     evsplatfi extended opcode 555
//
// Applicability:
//   SPE or embedded floating-point instruction evsplatfi.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 326 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evsplatfi is primary opcode 4 with extended opcode 0x22B in bits 21-31. SIMM
// is in bits 11-15 and bits 16-20 must be 0. e200z759n3CRM Table 6-8 gives the
// same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.1, Table 7-11, page 7-208
// Reference Revision: Rev. 0, 10/2009
// EVSPLATFI is the SPE instruction evsplatfi.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 326, Table B-1]
def EVSPLATFI      : EVXForm_2<555, (outs sperc:$RT), (ins s5imm:$RA),
                               "evsplatfi $RT, $RA", IIC_VecGeneral, []>;
// EVSPLATI is the SPE instruction evsplati.
// SPEPEM Table B-1 lists extended opcode 553 for evsplati.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 326
//     evsplati extended opcode 553
//
// Applicability:
//   SPE or embedded floating-point instruction evsplati.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 326 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evsplati is primary opcode 4 with extended opcode 0x229 in bits 21-31. SIMM
// is in bits 11-15 and bits 16-20 must be 0. e200z759n3CRM Table 6-8 gives the
// same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.1, Table 7-11, page 7-208
// Reference Revision: Rev. 0, 10/2009
// EVSPLATI is the SPE instruction evsplati.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 326, Table B-1]
def EVSPLATI       : EVXForm_2<553, (outs sperc:$RT), (ins s5imm:$RA),
                               "evsplati $RT, $RA", IIC_VecGeneral, []>;

// EVSRWIS is the SPE instruction evsrwis.
// SPEPEM Table B-1 lists extended opcode 547 for evsrwis.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 326
//     evsrwis extended opcode 547
//
// Applicability:
//   SPE or embedded floating-point instruction evsrwis.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 326 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evsrwis is primary opcode 4 with extended opcode 0x223 in bits 21-31. UIMM is
// in bits 16-20. e200z759n3CRM Table 6-8 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.1, Table 7-11, page 7-208
// Reference Revision: Rev. 0, 10/2009
// EVSRWIS is the SPE instruction evsrwis.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 326, Table B-1]
def EVSRWIS        : EVXForm_1<547, (outs sperc:$RT), (ins sperc:$RA, u5imm:$RB),
                               "evsrwis $RT, $RA, $RB", IIC_VecGeneral, []>;
// EVSRWIU is the SPE instruction evsrwiu.
// SPEPEM Table B-1 lists extended opcode 546 for evsrwiu.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 326
//     evsrwiu extended opcode 546
//
// Applicability:
//   SPE or embedded floating-point instruction evsrwiu.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 326 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evsrwiu is primary opcode 4 with extended opcode 0x222 in bits 21-31. UIMM is
// in bits 16-20. e200z759n3CRM Table 6-8 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.1, Table 7-11, page 7-208
// Reference Revision: Rev. 0, 10/2009
// EVSRWIU is the SPE instruction evsrwiu.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 326, Table B-1]
def EVSRWIU        : EVXForm_1<546, (outs sperc:$RT), (ins sperc:$RA, u5imm:$RB),
                               "evsrwiu $RT, $RA, $RB", IIC_VecGeneral, []>;
// EVSRWS is the SPE instruction evsrws.
// SPEPEM Table B-1 lists extended opcode 545 for evsrws.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 326
//     evsrws extended opcode 545
//
// Applicability:
//   SPE or embedded floating-point instruction evsrws.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 326 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evsrws is primary opcode 4 with extended opcode 0x221 in bits 21-31.
// e200z759n3CRM Table 6-8 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.1, Table 7-11, page 7-208
// Reference Revision: Rev. 0, 10/2009
// EVSRWS is the SPE instruction evsrws.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 326, Table B-1]
def EVSRWS         : EVXForm_1<545, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evsrws $RT, $RA, $RB", IIC_VecGeneral,
                               []>;
// EVSRWU is the SPE instruction evsrwu.
// SPEPEM Table B-1 lists extended opcode 544 for evsrwu.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 326
//     evsrwu extended opcode 544
//
// Applicability:
//   SPE or embedded floating-point instruction evsrwu.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 326 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evsrwu is primary opcode 4 with extended opcode 0x220 in bits 21-31.
// e200z759n3CRM Table 6-8 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.1, Table 7-11, page 7-208
// Reference Revision: Rev. 0, 10/2009
// EVSRWU is the SPE instruction evsrwu.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 326, Table B-1]
def EVSRWU         : EVXForm_1<544, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evsrwu $RT, $RA, $RB", IIC_VecGeneral,
                               []>;

// EVSTDD is the SPE instruction evstdd.
// SPEPEM Table B-1 lists extended opcode 801 for evstdd.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 326
//     evstdd extended opcode 801
//
// Applicability:
//   SPE or embedded floating-point instruction evstdd.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 326 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evstdd is primary opcode 4 with extended opcode 0x321 in bits 21-31. UIMM is
// in bits 16-20. e200z759n3CRM Table 6-9 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.2, Table 7-12, page 7-209
// Reference Revision: Rev. 0, 10/2009
// EVSTDD is the SPE instruction evstdd.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 326, Table B-1]
def EVSTDD         : EVXForm_D<801, (outs), (ins sperc:$RT, (spe8dis $D, $RA):$dst),
                               "evstdd $RT, $dst", IIC_LdStStore,
                               [(store f64:$RT, iaddr:$dst)]>;
// EVSTDDX is the SPE instruction evstddx.
// SPEPEM Table B-1 lists extended opcode 800 for evstddx.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 326
//     evstddx extended opcode 800
//
// Applicability:
//   SPE or embedded floating-point instruction evstddx.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 326 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evstddx is primary opcode 4 with extended opcode 0x320 in bits 21-31.
// e200z759n3CRM Table 6-9 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.2, Table 7-12, page 7-209
// Reference Revision: Rev. 0, 10/2009
// EVSTDDX is the SPE instruction evstddx.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 326, Table B-1]
def EVSTDDX        : EVXForm_1<800, (outs), (ins sperc:$RT, (memrr $RA, $RB):$dst),
                               "evstddx $RT, $dst", IIC_LdStStore,
                               [(store f64:$RT, xaddr:$dst)]>;
// EVSTDH is the SPE instruction evstdh.
// SPEPEM Table B-1 lists extended opcode 805 for evstdh.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 326
//     evstdh extended opcode 805
//
// Applicability:
//   SPE or embedded floating-point instruction evstdh.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 326 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evstdh is primary opcode 4 with extended opcode 0x325 in bits 21-31. UIMM is
// in bits 16-20. e200z759n3CRM Table 6-9 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.2, Table 7-12, page 7-209
// Reference Revision: Rev. 0, 10/2009
// EVSTDH is the SPE instruction evstdh.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 326, Table B-1]
def EVSTDH         : EVXForm_D<805, (outs), (ins sperc:$RT, (spe8dis $D, $RA):$dst),
                               "evstdh $RT, $dst", IIC_LdStStore, []>;
// EVSTDHX is the SPE instruction evstdhx.
// SPEPEM Table B-1 lists extended opcode 804 for evstdhx.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 326
//     evstdhx extended opcode 804
//
// Applicability:
//   SPE or embedded floating-point instruction evstdhx.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 326 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evstdhx is primary opcode 4 with extended opcode 0x324 in bits 21-31.
// e200z759n3CRM Table 6-9 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.2, Table 7-12, page 7-209
// Reference Revision: Rev. 0, 10/2009
// EVSTDHX is the SPE instruction evstdhx.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 326, Table B-1]
def EVSTDHX        : EVXForm_1<804, (outs), (ins sperc:$RT, (memrr $RA, $RB):$dst),
                               "evstdhx $RT, $dst", IIC_LdStStore, []>;
// EVSTDW is the SPE instruction evstdw.
// SPEPEM Table B-1 lists extended opcode 803 for evstdw.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 326
//     evstdw extended opcode 803
//
// Applicability:
//   SPE or embedded floating-point instruction evstdw.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 326 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evstdw is primary opcode 4 with extended opcode 0x323 in bits 21-31. UIMM is
// in bits 16-20. e200z759n3CRM Table 6-9 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.2, Table 7-12, page 7-209
// Reference Revision: Rev. 0, 10/2009
// EVSTDW is the SPE instruction evstdw.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 326, Table B-1]
def EVSTDW         : EVXForm_D<803, (outs), (ins sperc:$RT, (spe8dis $D, $RA):$dst),
                               "evstdw $RT, $dst", IIC_LdStStore,
                               []>;
// EVSTDWX is the SPE instruction evstdwx.
// SPEPEM Table B-1 lists extended opcode 802 for evstdwx.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 326
//     evstdwx extended opcode 802
//
// Applicability:
//   SPE or embedded floating-point instruction evstdwx.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 326 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evstdwx is primary opcode 4 with extended opcode 0x322 in bits 21-31.
// e200z759n3CRM Table 6-9 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.2, Table 7-12, page 7-209
// Reference Revision: Rev. 0, 10/2009
// EVSTDWX is the SPE instruction evstdwx.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 326, Table B-1]
def EVSTDWX        : EVXForm_1<802, (outs), (ins sperc:$RT, (memrr $RA, $RB):$dst),
                               "evstdwx $RT, $dst", IIC_LdStStore,
                               []>;
// EVSTWHE is the SPE instruction evstwhe.
// SPEPEM Table B-1 lists extended opcode 817 for evstwhe.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 326
//     evstwhe extended opcode 817
//
// Applicability:
//   SPE or embedded floating-point instruction evstwhe.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 326 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evstwhe is primary opcode 4 with extended opcode 0x331 in bits 21-31. UIMM is
// in bits 16-20. e200z759n3CRM Table 6-9 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.2, Table 7-12, page 7-209
// Reference Revision: Rev. 0, 10/2009
// EVSTWHE is the SPE instruction evstwhe.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 326, Table B-1]
def EVSTWHE        : EVXForm_D<817, (outs), (ins sperc:$RT, (spe4dis $D, $RA):$dst),
                               "evstwhe $RT, $dst", IIC_LdStStore, []>;
// EVSTWHEX is the SPE instruction evstwhex.
// SPEPEM Table B-1 lists extended opcode 816 for evstwhex.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 326
//     evstwhex extended opcode 816
//
// Applicability:
//   SPE or embedded floating-point instruction evstwhex.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 326 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evstwhex is primary opcode 4 with extended opcode 0x330 in bits 21-31.
// e200z759n3CRM Table 6-9 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.2, Table 7-12, page 7-209
// Reference Revision: Rev. 0, 10/2009
// EVSTWHEX is the SPE instruction evstwhex.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 326, Table B-1]
def EVSTWHEX       : EVXForm_1<816, (outs), (ins sperc:$RT, (memrr $RA, $RB):$dst),
                               "evstwhex $RT, $dst", IIC_LdStStore, []>;
// EVSTWHO is the SPE instruction evstwho.
// SPEPEM Table B-1 lists extended opcode 821 for evstwho.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 326
//     evstwho extended opcode 821
//
// Applicability:
//   SPE or embedded floating-point instruction evstwho.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 326 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evstwho is primary opcode 4 with extended opcode 0x335 in bits 21-31. UIMM is
// in bits 16-20. e200z759n3CRM Table 6-9 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.2, Table 7-12, page 7-209
// Reference Revision: Rev. 0, 10/2009
// EVSTWHO is the SPE instruction evstwho.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 326, Table B-1]
def EVSTWHO        : EVXForm_D<821, (outs), (ins sperc:$RT, (spe4dis $D, $RA):$dst),
                               "evstwho $RT, $dst", IIC_LdStStore, []>;
// EVSTWHOX is the SPE instruction evstwhox.
// SPEPEM Table B-1 lists extended opcode 820 for evstwhox.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 326
//     evstwhox extended opcode 820
//
// Applicability:
//   SPE or embedded floating-point instruction evstwhox.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 326 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evstwhox is primary opcode 4 with extended opcode 0x334 in bits 21-31.
// e200z759n3CRM Table 6-9 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.2, Table 7-12, page 7-209
// Reference Revision: Rev. 0, 10/2009
// EVSTWHOX is the SPE instruction evstwhox.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 326, Table B-1]
def EVSTWHOX       : EVXForm_1<820, (outs), (ins sperc:$RT, (memrr $RA, $RB):$dst),
                               "evstwhox $RT, $dst", IIC_LdStStore, []>;
// EVSTWWE is the SPE instruction evstwwe.
// SPEPEM Table B-1 lists extended opcode 825 for evstwwe.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 326
//     evstwwe extended opcode 825
//
// Applicability:
//   SPE or embedded floating-point instruction evstwwe.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 326 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evstwwe is primary opcode 4 with extended opcode 0x339 in bits 21-31. UIMM is
// in bits 16-20. e200z759n3CRM Table 6-9 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.2, Table 7-12, page 7-209
// Reference Revision: Rev. 0, 10/2009
// EVSTWWE is the SPE instruction evstwwe.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 326, Table B-1]
def EVSTWWE        : EVXForm_D<825, (outs), (ins sperc:$RT, (spe4dis $D, $RA):$dst),
                               "evstwwe $RT, $dst", IIC_LdStStore, []>;
// EVSTWWEX is the SPE instruction evstwwex.
// SPEPEM Table B-1 lists extended opcode 824 for evstwwex.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 326
//     evstwwex extended opcode 824
//
// Applicability:
//   SPE or embedded floating-point instruction evstwwex.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 326 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evstwwex is primary opcode 4 with extended opcode 0x338 in bits 21-31.
// e200z759n3CRM Table 6-9 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.2, Table 7-12, page 7-210
// Reference Revision: Rev. 0, 10/2009
// EVSTWWEX is the SPE instruction evstwwex.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 326, Table B-1]
def EVSTWWEX       : EVXForm_1<824, (outs), (ins sperc:$RT, (memrr $RA, $RB):$dst),
                               "evstwwex $RT, $dst", IIC_LdStStore, []>;
// EVSTWWO is the SPE instruction evstwwo.
// SPEPEM Table B-1 lists extended opcode 829 for evstwwo.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 326
//     evstwwo extended opcode 829
//
// Applicability:
//   SPE or embedded floating-point instruction evstwwo.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 326 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evstwwo is primary opcode 4 with extended opcode 0x33D in bits 21-31. UIMM is
// in bits 16-20. e200z759n3CRM Table 6-9 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.2, Table 7-12, page 7-210
// Reference Revision: Rev. 0, 10/2009
// EVSTWWO is the SPE instruction evstwwo.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 326, Table B-1]
def EVSTWWO        : EVXForm_D<829, (outs), (ins sperc:$RT, (spe4dis $D, $RA):$dst),
                               "evstwwo $RT, $dst", IIC_LdStStore, []>;
// EVSTWWOX is the SPE instruction evstwwox.
// SPEPEM Table B-1 lists extended opcode 828 for evstwwox.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 326
//     evstwwox extended opcode 828
//
// Applicability:
//   SPE or embedded floating-point instruction evstwwox.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 326 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evstwwox is primary opcode 4 with extended opcode 0x33C in bits 21-31.
// e200z759n3CRM Table 6-9 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.2, Table 7-12, page 7-210
// Reference Revision: Rev. 0, 10/2009
// EVSTWWOX is the SPE instruction evstwwox.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 326, Table B-1]
def EVSTWWOX       : EVXForm_1<828, (outs), (ins sperc:$RT, (memrr $RA, $RB):$dst),
                               "evstwwox $RT, $dst", IIC_LdStStore, []>;

// evsubfssiaaw is primary opcode 4 with extended opcode 0x4C3 in bits 21-31.
// Bits 16-20 must be 0. e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-213
// Reference Revision: Rev. 0, 10/2009
let Uses = [SPEACC], Defs = [SPEACC] in
// EVSUBFSSIAAW is the SPE instruction evsubfssiaaw.
// SPEPEM Table B-1 lists extended opcode 1219 for evsubfssiaaw.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 326
//     evsubfssiaaw extended opcode 1219
//
// Applicability:
//   SPE or embedded floating-point instruction evsubfssiaaw.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 326 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVSUBFSSIAAW is the SPE instruction evsubfssiaaw.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 326, Table B-1]
def EVSUBFSSIAAW   : EVXForm_2<1219, (outs sperc:$RT), (ins sperc:$RA),
                               "evsubfssiaaw $RT, $RA", IIC_VecComplex, []>;
// evsubfsmiaaw is primary opcode 4 with extended opcode 0x4CB in bits 21-31.
// Bits 16-20 must be 0. e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-213
// Reference Revision: Rev. 0, 10/2009
let Uses = [SPEACC], Defs = [SPEACC] in
// EVSUBFSMIAAW is the SPE instruction evsubfsmiaaw.
// SPEPEM Table B-1 lists extended opcode 1227 for evsubfsmiaaw.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 326
//     evsubfsmiaaw extended opcode 1227
//
// Applicability:
//   SPE or embedded floating-point instruction evsubfsmiaaw.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 326 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVSUBFSMIAAW is the SPE instruction evsubfsmiaaw.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 326, Table B-1]
def EVSUBFSMIAAW   : EVXForm_2<1227, (outs sperc:$RT), (ins sperc:$RA),
                               "evsubfsmiaaw $RT, $RA", IIC_VecComplex, []>;
// evsubfumiaaw is primary opcode 4 with extended opcode 0x4CA in bits 21-31.
// Bits 16-20 must be 0. e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-213
// Reference Revision: Rev. 0, 10/2009
let Uses = [SPEACC], Defs = [SPEACC] in
// EVSUBFUMIAAW is the SPE instruction evsubfumiaaw.
// SPEPEM Table B-1 lists extended opcode 1226 for evsubfumiaaw.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 326
//     evsubfumiaaw extended opcode 1226
//
// Applicability:
//   SPE or embedded floating-point instruction evsubfumiaaw.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 326 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVSUBFUMIAAW is the SPE instruction evsubfumiaaw.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 326, Table B-1]
def EVSUBFUMIAAW   : EVXForm_2<1226, (outs sperc:$RT), (ins sperc:$RA),
                               "evsubfumiaaw $RT, $RA", IIC_VecComplex, []>;
// evsubfusiaaw is primary opcode 4 with extended opcode 0x4C2 in bits 21-31.
// Bits 16-20 must be 0. e200z759n3CRM Table 6-10 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.3, Table 7-13, page 7-213
// Reference Revision: Rev. 0, 10/2009
let Uses = [SPEACC], Defs = [SPEACC] in
// EVSUBFUSIAAW is the SPE instruction evsubfusiaaw.
// SPEPEM Table B-1 lists extended opcode 1218 for evsubfusiaaw.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 326
//     evsubfusiaaw extended opcode 1218
//
// Applicability:
//   SPE or embedded floating-point instruction evsubfusiaaw.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 326 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// EVSUBFUSIAAW is the SPE instruction evsubfusiaaw.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 326, Table B-1]
def EVSUBFUSIAAW   : EVXForm_2<1218, (outs sperc:$RT), (ins sperc:$RA),
                               "evsubfusiaaw $RT, $RA", IIC_VecComplex, []>;
// EVSUBFW is the SPE instruction evsubfw.
// SPEPEM Table B-1 lists extended opcode 516 for evsubfw.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 326
//     evsubfw extended opcode 516
//
// Applicability:
//   SPE or embedded floating-point instruction evsubfw.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 326 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evsubfw is primary opcode 4 with extended opcode 0x204 in bits 21-31.
// e200z759n3CRM Table 6-8 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.1, Table 7-11, page 7-208
// Reference Revision: Rev. 0, 10/2009
// EVSUBFW is the SPE instruction evsubfw.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 326, Table B-1]
def EVSUBFW        : EVXForm_1<516, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evsubfw $RT, $RA, $RB", IIC_VecGeneral,
                               []>;
// EVSUBIFW is the SPE instruction evsubifw.
// SPEPEM Table B-1 lists extended opcode 518 for evsubifw.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 326
//     evsubifw extended opcode 518
//
// Applicability:
//   SPE or embedded floating-point instruction evsubifw.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 326 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evsubifw is primary opcode 4 with extended opcode 0x206 in bits 21-31. UIMM
// is in bits 11-15 and rB in bits 16-20. e200z759n3CRM Table 6-8 gives the same
// encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.1, Table 7-11, page 7-208
// Reference Revision: Rev. 0, 10/2009
// EVSUBIFW is the SPE instruction evsubifw.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 326, Table B-1]
def EVSUBIFW       : EVXForm_1<518, (outs sperc:$RT), (ins u5imm:$RA, sperc:$RB),
                               "evsubifw $RT, $RA, $RB", IIC_VecGeneral, []>;
// EVXOR is the SPE instruction evxor.
// SPEPEM Table B-1 lists extended opcode 534 for evxor.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Table B-1
//     PDF p. 327
//     evxor extended opcode 534
//
// Applicability:
//   SPE or embedded floating-point instruction evxor.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table B-1 on PDF p. 327 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evxor is primary opcode 4 with extended opcode 0x216 in bits 21-31.
// e200z759n3CRM Table 6-8 gives the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 7.7.1, Table 7-11, page 7-208
// Reference Revision: Rev. 0, 10/2009
// EVXOR is the SPE instruction evxor.
// [Req: SRS022]
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 327, Table B-1]
def EVXOR          : EVXForm_1<534, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evxor $RT, $RA, $RB", IIC_VecGeneral,
                               []>;
} // Predicates = [HasSPE, HasSPEVector]

let isAsmParserOnly = 1 in {
// SPELWZ is the integer instruction lwz on an SPE register class.
// The mnemonic is the Book E integer form, with an SPE register class.
// An SPE opcode page was not used for this definition.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   None.
//
// Applicability:
//   Integer memory operation on an SPE register class.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   IMPLEMENTATION_DERIVED
//
// Verification:
//   The definition was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Identical to the integer Load/Stores, but to handle floats
// lwz loads an f32 held in a GPR; it is the D-form lwz, primary opcode 32. Only
// the assembly parser matches this alias.
// Reference Part Number: e200z4RM
// Reference Location: Section 3.18.1, Table 3-5, page 3-29
// Reference Revision: Rev. 0, 10/2009
// SPELWZ is the integer instruction lwz on an SPE register class.
def SPELWZ        : DForm_1<32, (outs spe4rc:$RST), (ins (memri $D, $RA):$addr),
                            "lwz $RST, $addr", IIC_LdStLoad,
                            [(set f32:$RST, (load iaddr:$addr))]>;
// SPELWZX is the integer instruction lwzx on an SPE register class.
// The mnemonic is the Book E integer form, with an SPE register class.
// An SPE opcode page was not used for this definition.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   None.
//
// Applicability:
//   Integer memory operation on an SPE register class.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   IMPLEMENTATION_DERIVED
//
// Verification:
//   The definition was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// lwzx loads an f32 held in a GPR; it is the X-form lwzx, primary opcode 31
// with extended opcode 23 in bits 21-30. Only the assembly parser matches this
// alias.
// Reference Part Number: e200z4RM
// Reference Location: Section 3.18.1, Table 3-5, page 3-29
// Reference Revision: Rev. 0, 10/2009
// SPELWZX is the integer instruction lwzx on an SPE register class.
def SPELWZX       : XForm_1<31,  23, (outs spe4rc:$RST), (ins (memrr $RA, $RB):$addr),
                            "lwzx $RST, $addr", IIC_LdStLoad,
                            [(set f32:$RST, (load xaddr:$addr))]>;
// SPESTW is the integer instruction stw on an SPE register class.
// The mnemonic is the Book E integer form, with an SPE register class.
// An SPE opcode page was not used for this definition.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   None.
//
// Applicability:
//   Integer memory operation on an SPE register class.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   IMPLEMENTATION_DERIVED
//
// Verification:
//   The definition was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// stw stores an f32 held in a GPR; it is the D-form stw, primary opcode 36.
// Only the assembly parser matches this alias.
// Reference Part Number: e200z4RM
// Reference Location: Section 3.18.1, Table 3-5, page 3-32
// Reference Revision: Rev. 0, 10/2009
// SPESTW is the integer instruction stw on an SPE register class.
def SPESTW        : DForm_1<36, (outs), (ins spe4rc:$RST, (memri $D, $RA):$addr),
                            "stw $RST, $addr", IIC_LdStStore,
                            [(store f32:$RST, iaddr:$addr)]>;
// SPESTWX is the integer instruction stwx on an SPE register class.
// The mnemonic is the Book E integer form, with an SPE register class.
// An SPE opcode page was not used for this definition.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   None.
//
// Applicability:
//   Integer memory operation on an SPE register class.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   IMPLEMENTATION_DERIVED
//
// Verification:
//   The definition was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// stwx stores an f32 held in a GPR; it is the X-form stwx, primary opcode 31
// with extended opcode 151 in bits 21-30. Only the assembly parser matches this
// alias.
// Reference Part Number: e200z4RM
// Reference Location: Section 3.18.1, Table 3-5, page 3-32
// Reference Revision: Rev. 0, 10/2009
// SPESTWX is the integer instruction stwx on an SPE register class.
def SPESTWX       : XForm_8<31, 151, (outs), (ins spe4rc:$RST, (memrr $RA, $RB):$addr),
                           "stwx $RST, $addr", IIC_LdStStore,
                           [(store f32:$RST, xaddr:$addr)]>;
}

} // HasSPE

// Embedded floating-point multiply-add: rD is both the addend and the result
// (EB689, Rev. 0, Table 2 and 2.2; e200z4 RM Tables 6-16 and 6-17).
// [Req: SRS022]

let DecoderNamespace = "SPE", Predicates = [HasSPE, HasEFPMulAdd] in {
// EFSMADD is the scalar embedded floating-point instruction efsmadd.
// e200z4RM Table 6-17 lists extended opcode 706 for efsmadd.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
//     e200z4RM, Rev. 0, 10/2009
//     Table 6-17
//     PDF p. 320
//     efsmadd extended opcode 706
//
// Applicability:
//   Scalar single-precision EFPU instruction efsmadd. The manual supports e200z446n3.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table 6-17 on PDF p. 320 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// efsmadd is primary opcode 4 with extended opcode 0x2C2 in bits 21-31.
// e200z759n3CRM Table 5-17 and e200z760RM Table 5-17 give the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.2, Table 6-17, page 6-116
// Reference Revision: Rev. 0, 10/2009
// EFSMADD is the scalar embedded floating-point instruction efsmadd.
// [Req: SRS022]
// [Reference: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf, p. 320, Table 6-17]
def EFSMADD        : EFXForm_1<706, (outs spe4rc:$RT),
                               (ins spe4rc:$RTi, spe4rc:$RA, spe4rc:$RB),
                               "efsmadd $RT, $RA, $RB", IIC_FPFused, []>,
                     RegConstraint<"$RTi = $RT">;
// EFSMSUB is the scalar embedded floating-point instruction efsmsub.
// e200z4RM Table 6-17 lists extended opcode 707 for efsmsub.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
//     e200z4RM, Rev. 0, 10/2009
//     Table 6-17
//     PDF p. 320
//     efsmsub extended opcode 707
//
// Applicability:
//   Scalar single-precision EFPU instruction efsmsub. The manual supports e200z446n3.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table 6-17 on PDF p. 320 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// efsmsub is primary opcode 4 with extended opcode 0x2C3 in bits 21-31.
// e200z759n3CRM Table 5-17 and e200z760RM Table 5-17 give the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.2, Table 6-17, page 6-116
// Reference Revision: Rev. 0, 10/2009
// EFSMSUB is the scalar embedded floating-point instruction efsmsub.
// [Req: SRS022]
// [Reference: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf, p. 320, Table 6-17]
def EFSMSUB        : EFXForm_1<707, (outs spe4rc:$RT),
                               (ins spe4rc:$RTi, spe4rc:$RA, spe4rc:$RB),
                               "efsmsub $RT, $RA, $RB", IIC_FPFused, []>,
                     RegConstraint<"$RTi = $RT">;
// EFSNMADD is the scalar embedded floating-point instruction efsnmadd.
// e200z4RM Table 6-17 lists extended opcode 714 for efsnmadd.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
//     e200z4RM, Rev. 0, 10/2009
//     Table 6-17
//     PDF p. 320
//     efsnmadd extended opcode 714
//
// Applicability:
//   Scalar single-precision EFPU instruction efsnmadd. The manual supports e200z446n3.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table 6-17 on PDF p. 320 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// efsnmadd is primary opcode 4 with extended opcode 0x2CA in bits 21-31.
// e200z759n3CRM Table 5-17 and e200z760RM Table 5-17 give the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.2, Table 6-17, page 6-116
// Reference Revision: Rev. 0, 10/2009
// EFSNMADD is the scalar embedded floating-point instruction efsnmadd.
// [Req: SRS022]
// [Reference: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf, p. 320, Table 6-17]
def EFSNMADD       : EFXForm_1<714, (outs spe4rc:$RT),
                               (ins spe4rc:$RTi, spe4rc:$RA, spe4rc:$RB),
                               "efsnmadd $RT, $RA, $RB", IIC_FPFused, []>,
                     RegConstraint<"$RTi = $RT">;
// EFSNMSUB is the scalar embedded floating-point instruction efsnmsub.
// e200z4RM Table 6-17 lists extended opcode 715 for efsnmsub.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
//     e200z4RM, Rev. 0, 10/2009
//     Table 6-17
//     PDF p. 320
//     efsnmsub extended opcode 715
//
// Applicability:
//   Scalar single-precision EFPU instruction efsnmsub. The manual supports e200z446n3.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table 6-17 on PDF p. 320 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// efsnmsub is primary opcode 4 with extended opcode 0x2CB in bits 21-31.
// e200z759n3CRM Table 5-17 and e200z760RM Table 5-17 give the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.2, Table 6-17, page 6-116
// Reference Revision: Rev. 0, 10/2009
// EFSNMSUB is the scalar embedded floating-point instruction efsnmsub.
// [Req: SRS022]
// [Reference: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf, p. 320, Table 6-17]
def EFSNMSUB       : EFXForm_1<715, (outs spe4rc:$RT),
                               (ins spe4rc:$RTi, spe4rc:$RA, spe4rc:$RB),
                               "efsnmsub $RT, $RA, $RB", IIC_FPFused, []>,
                     RegConstraint<"$RTi = $RT">;
let Predicates = [HasSPE, HasEFPMulAdd, HasSPEVector] in {
// EVFSMADD is the EFPU2 instruction evfsmadd.
// PDF p. 318 lists evfsmadd with extended opcode 642.
// The definition uses that extended opcode. Register fields are not fixed opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
//     e200z4RM, Rev. 0, 10/2009
//     Table 6-16 or Table 6-17
//     PDF p. 318
//     evfsmadd extended opcode 642
//
// Applicability:
//   EFPU2 instruction. The manual supports e200z446n3.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode table on PDF p. 318 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evfsmadd is primary opcode 4 with extended opcode 0x282 in bits 21-31.
// e200z759n3CRM Table 5-16 and e200z760RM Table 5-16 give the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.1, Table 6-16, page 6-114
// Reference Revision: Rev. 0, 10/2009
// EVFSMADD is the EFPU2 instruction evfsmadd.
// [Reference: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf, p. 318, Table 6-16]
def EVFSMADD       : EVXForm_1<642, (outs sperc:$RT),
                               (ins sperc:$RTi, sperc:$RA, sperc:$RB),
                               "evfsmadd $RT, $RA, $RB", IIC_VecComplex, []>,
                     RegConstraint<"$RTi = $RT">;
// EVFSMSUB is the EFPU2 instruction evfsmsub.
// PDF p. 318 lists evfsmsub with extended opcode 643.
// The definition uses that extended opcode. Register fields are not fixed opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
//     e200z4RM, Rev. 0, 10/2009
//     Table 6-16 or Table 6-17
//     PDF p. 318
//     evfsmsub extended opcode 643
//
// Applicability:
//   EFPU2 instruction. The manual supports e200z446n3.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode table on PDF p. 318 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evfsmsub is primary opcode 4 with extended opcode 0x283 in bits 21-31.
// e200z759n3CRM Table 5-16 and e200z760RM Table 5-16 give the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.1, Table 6-16, page 6-114
// Reference Revision: Rev. 0, 10/2009
// EVFSMSUB is the EFPU2 instruction evfsmsub.
// [Reference: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf, p. 318, Table 6-16]
def EVFSMSUB       : EVXForm_1<643, (outs sperc:$RT),
                               (ins sperc:$RTi, sperc:$RA, sperc:$RB),
                               "evfsmsub $RT, $RA, $RB", IIC_VecComplex, []>,
                     RegConstraint<"$RTi = $RT">;
// EVFSNMADD is the EFPU2 instruction evfsnmadd.
// PDF p. 318 lists evfsnmadd with extended opcode 650.
// The definition uses that extended opcode. Register fields are not fixed opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
//     e200z4RM, Rev. 0, 10/2009
//     Table 6-16 or Table 6-17
//     PDF p. 318
//     evfsnmadd extended opcode 650
//
// Applicability:
//   EFPU2 instruction. The manual supports e200z446n3.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode table on PDF p. 318 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evfsnmadd is primary opcode 4 with extended opcode 0x28A in bits 21-31.
// e200z759n3CRM Table 5-16 and e200z760RM Table 5-16 give the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.1, Table 6-16, page 6-114
// Reference Revision: Rev. 0, 10/2009
// EVFSNMADD is the EFPU2 instruction evfsnmadd.
// [Reference: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf, p. 318, Table 6-16]
def EVFSNMADD      : EVXForm_1<650, (outs sperc:$RT),
                               (ins sperc:$RTi, sperc:$RA, sperc:$RB),
                               "evfsnmadd $RT, $RA, $RB", IIC_VecComplex, []>,
                     RegConstraint<"$RTi = $RT">;
// EVFSNMSUB is the EFPU2 instruction evfsnmsub.
// PDF p. 318 lists evfsnmsub with extended opcode 651.
// The definition uses that extended opcode. Register fields are not fixed opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
//     e200z4RM, Rev. 0, 10/2009
//     Table 6-16 or Table 6-17
//     PDF p. 318
//     evfsnmsub extended opcode 651
//
// Applicability:
//   EFPU2 instruction. The manual supports e200z446n3.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode table on PDF p. 318 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evfsnmsub is primary opcode 4 with extended opcode 0x28B in bits 21-31.
// e200z759n3CRM Table 5-16 and e200z760RM Table 5-16 give the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.1, Table 6-16, page 6-114
// Reference Revision: Rev. 0, 10/2009
// EVFSNMSUB is the EFPU2 instruction evfsnmsub.
// [Reference: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf, p. 318, Table 6-16]
def EVFSNMSUB      : EVXForm_1<651, (outs sperc:$RT),
                               (ins sperc:$RTi, sperc:$RA, sperc:$RB),
                               "evfsnmsub $RT, $RA, $RB", IIC_VecComplex, []>,
                     RegConstraint<"$RTi = $RT">;
} // Predicates = [HasSPE, HasEFPMulAdd, HasSPEVector]
} // Predicates = [HasSPE, HasEFPMulAdd]

// The other EFPU2 additions (e200z4 RM 6.6, Tables 6-16 and 6-17; the
// e200z759n3 RM and e200z7 RM ch. 5 have the same opcodes). The
// half-precision conversions share their extended opcode with the integer
// conversions and have 0b00100 in the rA field.
// [Req: SRS022]

let DecoderNamespace = "SPE", Predicates = [HasSPE, HasEFPU2] in {
let isCommutable = 1 in {
// EFSMAX is the scalar embedded floating-point instruction efsmax.
// e200z4RM Table 6-17 lists extended opcode 688 for efsmax.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
//     e200z4RM, Rev. 0, 10/2009
//     Table 6-17
//     PDF p. 320
//     efsmax extended opcode 688
//
// Applicability:
//   Scalar single-precision EFPU instruction efsmax. The manual supports e200z446n3.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table 6-17 on PDF p. 320 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// efsmax is primary opcode 4 with extended opcode 0x2B0 in bits 21-31.
// e200z759n3CRM Table 5-17 and e200z760RM Table 5-17 give the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.2, Table 6-17, page 6-116
// Reference Revision: Rev. 0, 10/2009
// EFSMAX is the scalar embedded floating-point instruction efsmax.
// [Req: SRS022]
// [Reference: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf, p. 320, Table 6-17]
def EFSMAX         : EFXForm_1<688, (outs spe4rc:$RT), (ins spe4rc:$RA, spe4rc:$RB),
                               "efsmax $RT, $RA, $RB", IIC_FPSGeneral,
                               [(set f32:$RT, (fmaxnum f32:$RA, f32:$RB))]>;
// EFSMIN is the scalar embedded floating-point instruction efsmin.
// e200z4RM Table 6-17 lists extended opcode 689 for efsmin.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
//     e200z4RM, Rev. 0, 10/2009
//     Table 6-17
//     PDF p. 320
//     efsmin extended opcode 689
//
// Applicability:
//   Scalar single-precision EFPU instruction efsmin. The manual supports e200z446n3.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table 6-17 on PDF p. 320 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// efsmin is primary opcode 4 with extended opcode 0x2B1 in bits 21-31.
// e200z759n3CRM Table 5-17 and e200z760RM Table 5-17 give the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.2, Table 6-17, page 6-116
// Reference Revision: Rev. 0, 10/2009
// EFSMIN is the scalar embedded floating-point instruction efsmin.
// [Req: SRS022]
// [Reference: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf, p. 320, Table 6-17]
def EFSMIN         : EFXForm_1<689, (outs spe4rc:$RT), (ins spe4rc:$RA, spe4rc:$RB),
                               "efsmin $RT, $RA, $RB", IIC_FPSGeneral,
                               [(set f32:$RT, (fminnum f32:$RA, f32:$RB))]>;
}
// EFSSQRT is the scalar embedded floating-point instruction efssqrt.
// e200z4RM Table 6-17 lists extended opcode 711 for efssqrt.
// The definition uses that extended opcode. The bits were not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
//     e200z4RM, Rev. 0, 10/2009
//     Table 6-17
//     PDF p. 320
//     efssqrt extended opcode 711
//
// Applicability:
//   Scalar single-precision EFPU instruction efssqrt. The manual supports e200z446n3.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   Table 6-17 on PDF p. 320 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// efssqrt is primary opcode 4 with extended opcode 0x2C7 in bits 21-31. Bits
// 16-20 must be 0. e200z759n3CRM Table 5-17 and e200z760RM Table 5-17 give the
// same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.2, Table 6-17, page 6-116
// Reference Revision: Rev. 0, 10/2009
// EFSSQRT is the scalar embedded floating-point instruction efssqrt.
// [Req: SRS022]
// [Reference: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf, p. 320, Table 6-17]
def EFSSQRT        : EFXForm_2<711, (outs spe4rc:$RT), (ins spe4rc:$RA),
                               "efssqrt $RT, $RA", IIC_FPSqrtS,
                               [(set f32:$RT, (any_fsqrt f32:$RA))]>;
let RA = 4 in {
// EFSCFH is the EFPU2 instruction efscfh.
// PDF p. 321 lists efscfh with extended opcode 721.
// A let RA = 4 above the definition sets bits 11:15 to 00100, which is the half-precision field on that row.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
//     e200z4RM, Rev. 0, 10/2009
//     Table 6-16 or Table 6-17
//     PDF p. 321
//     efscfh extended opcode 721
//
// Applicability:
//   EFPU2 instruction. The manual supports e200z446n3.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode table on PDF p. 321 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// efscfh is primary opcode 4 with extended opcode 0x2D1 in bits 21-31. Bits
// 11-15 hold 0b00100, which selects the half-precision form. e200z759n3CRM
// Table 5-17 and e200z760RM Table 5-17 give the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.2, Table 6-17, page 6-117
// Reference Revision: Rev. 0, 10/2009
// EFSCFH is the EFPU2 instruction efscfh.
// [Reference: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf, p. 321, Table 6-16]
def EFSCFH         : EFXForm_1<721, (outs spe4rc:$RT), (ins gprc:$RB),
                               "efscfh $RT, $RB", IIC_FPSGeneral, []>;
// EFSCTH is the EFPU2 instruction efscth.
// PDF p. 321 lists efscth with extended opcode 725.
// A let RA = 4 above the definition sets bits 11:15 to 00100, which is the half-precision field on that row.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
//     e200z4RM, Rev. 0, 10/2009
//     Table 6-16 or Table 6-17
//     PDF p. 321
//     efscth extended opcode 725
//
// Applicability:
//   EFPU2 instruction. The manual supports e200z446n3.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode table on PDF p. 321 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// efscth is primary opcode 4 with extended opcode 0x2D5 in bits 21-31. Bits
// 11-15 hold 0b00100, which selects the half-precision form. e200z759n3CRM
// Table 5-17 and e200z760RM Table 5-17 give the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.2, Table 6-17, page 6-117
// Reference Revision: Rev. 0, 10/2009
// EFSCTH is the EFPU2 instruction efscth.
// [Reference: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf, p. 321, Table 6-16]
def EFSCTH         : EFXForm_1<725, (outs gprc:$RT), (ins spe4rc:$RB),
                               "efscth $RT, $RB", IIC_FPSGeneral, []>;
let Predicates = [HasSPE, HasEFPU2, HasSPEVector] in {
// EVFSCFH is the EFPU2 instruction evfscfh.
// PDF p. 319 lists evfscfh with extended opcode 657.
// A let RA = 4 above the definition sets bits 11:15 to 00100, which is the half-precision field on that row.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
//     e200z4RM, Rev. 0, 10/2009
//     Table 6-16 or Table 6-17
//     PDF p. 319
//     evfscfh extended opcode 657
//
// Applicability:
//   EFPU2 instruction. The manual supports e200z446n3.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode table on PDF p. 319 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evfscfh is primary opcode 4 with extended opcode 0x291 in bits 21-31. Bits
// 11-15 hold 0b00100, which selects the half-precision form. e200z759n3CRM
// Table 5-16 and e200z760RM Table 5-16 give the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.1, Table 6-16, page 6-115
// Reference Revision: Rev. 0, 10/2009
// EVFSCFH is the EFPU2 instruction evfscfh.
// [Reference: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf, p. 319, Table 6-16]
def EVFSCFH        : EVXForm_1<657, (outs sperc:$RT), (ins sperc:$RB),
                               "evfscfh $RT, $RB", IIC_VecComplex, []>;
// EVFSCTH is the EFPU2 instruction evfscth.
// PDF p. 319 lists evfscth with extended opcode 661.
// A let RA = 4 above the definition sets bits 11:15 to 00100, which is the half-precision field on that row.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
//     e200z4RM, Rev. 0, 10/2009
//     Table 6-16 or Table 6-17
//     PDF p. 319
//     evfscth extended opcode 661
//
// Applicability:
//   EFPU2 instruction. The manual supports e200z446n3.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode table on PDF p. 319 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evfscth is primary opcode 4 with extended opcode 0x295 in bits 21-31. Bits
// 11-15 hold 0b00100, which selects the half-precision form. e200z759n3CRM
// Table 5-16 and e200z760RM Table 5-16 give the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.1, Table 6-16, page 6-115
// Reference Revision: Rev. 0, 10/2009
// EVFSCTH is the EFPU2 instruction evfscth.
// [Reference: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf, p. 319, Table 6-16]
def EVFSCTH        : EVXForm_1<661, (outs sperc:$RT), (ins sperc:$RB),
                               "evfscth $RT, $RB", IIC_VecComplex, []>;
}
}
let Predicates = [HasSPE, HasEFPU2, HasSPEVector] in {
// EVFSSQRT is the EFPU2 instruction evfssqrt.
// PDF p. 318 lists evfssqrt with extended opcode 647.
// The definition uses that extended opcode. Register fields are not fixed opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
//     e200z4RM, Rev. 0, 10/2009
//     Table 6-16 or Table 6-17
//     PDF p. 318
//     evfssqrt extended opcode 647
//
// Applicability:
//   EFPU2 instruction. The manual supports e200z446n3.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode table on PDF p. 318 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evfssqrt is primary opcode 4 with extended opcode 0x287 in bits 21-31. Bits
// 16-20 must be 0. e200z759n3CRM Table 5-16 and e200z760RM Table 5-16 give the
// same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.1, Table 6-16, page 6-114
// Reference Revision: Rev. 0, 10/2009
// EVFSSQRT is the EFPU2 instruction evfssqrt.
// [Reference: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf, p. 318, Table 6-16]
def EVFSSQRT       : EVXForm_2<647, (outs sperc:$RT), (ins sperc:$RA),
                               "evfssqrt $RT, $RA", IIC_FPSqrtS, []>;
// EVFSMAX is the EFPU2 instruction evfsmax.
// PDF p. 319 lists evfsmax with extended opcode 672.
// The definition uses that extended opcode. Register fields are not fixed opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
//     e200z4RM, Rev. 0, 10/2009
//     Table 6-16 or Table 6-17
//     PDF p. 319
//     evfsmax extended opcode 672
//
// Applicability:
//   EFPU2 instruction. The manual supports e200z446n3.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode table on PDF p. 319 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evfsmax is primary opcode 4 with extended opcode 0x2A0 in bits 21-31.
// e200z759n3CRM Table 5-16 and e200z760RM Table 5-16 give the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.1, Table 6-16, page 6-115
// Reference Revision: Rev. 0, 10/2009
// EVFSMAX is the EFPU2 instruction evfsmax.
// [Reference: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf, p. 319, Table 6-16]
def EVFSMAX        : EVXForm_1<672, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evfsmax $RT, $RA, $RB", IIC_VecComplex, []>;
// EVFSMIN is the EFPU2 instruction evfsmin.
// PDF p. 319 lists evfsmin with extended opcode 673.
// The definition uses that extended opcode. Register fields are not fixed opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
//     e200z4RM, Rev. 0, 10/2009
//     Table 6-16 or Table 6-17
//     PDF p. 319
//     evfsmin extended opcode 673
//
// Applicability:
//   EFPU2 instruction. The manual supports e200z446n3.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode table on PDF p. 319 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evfsmin is primary opcode 4 with extended opcode 0x2A1 in bits 21-31.
// e200z759n3CRM Table 5-16 and e200z760RM Table 5-16 give the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.1, Table 6-16, page 6-115
// Reference Revision: Rev. 0, 10/2009
// EVFSMIN is the EFPU2 instruction evfsmin.
// [Reference: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf, p. 319, Table 6-16]
def EVFSMIN        : EVXForm_1<673, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evfsmin $RT, $RA, $RB", IIC_VecComplex, []>;
// EVFSADDSUB is the EFPU2 instruction evfsaddsub.
// PDF p. 319 lists evfsaddsub with extended opcode 674.
// The definition uses that extended opcode. Register fields are not fixed opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
//     e200z4RM, Rev. 0, 10/2009
//     Table 6-16 or Table 6-17
//     PDF p. 319
//     evfsaddsub extended opcode 674
//
// Applicability:
//   EFPU2 instruction. The manual supports e200z446n3.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode table on PDF p. 319 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evfsaddsub is primary opcode 4 with extended opcode 0x2A2 in bits 21-31.
// e200z759n3CRM Table 5-16 and e200z760RM Table 5-16 give the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.1, Table 6-16, page 6-115
// Reference Revision: Rev. 0, 10/2009
// EVFSADDSUB is the EFPU2 instruction evfsaddsub.
// [Reference: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf, p. 319, Table 6-16]
def EVFSADDSUB     : EVXForm_1<674, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evfsaddsub $RT, $RA, $RB", IIC_VecComplex, []>;
// EVFSSUBADD is the EFPU2 instruction evfssubadd.
// PDF p. 319 lists evfssubadd with extended opcode 675.
// The definition uses that extended opcode. Register fields are not fixed opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
//     e200z4RM, Rev. 0, 10/2009
//     Table 6-16 or Table 6-17
//     PDF p. 319
//     evfssubadd extended opcode 675
//
// Applicability:
//   EFPU2 instruction. The manual supports e200z446n3.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode table on PDF p. 319 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evfssubadd is primary opcode 4 with extended opcode 0x2A3 in bits 21-31.
// e200z759n3CRM Table 5-16 and e200z760RM Table 5-16 give the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.1, Table 6-16, page 6-115
// Reference Revision: Rev. 0, 10/2009
// EVFSSUBADD is the EFPU2 instruction evfssubadd.
// [Reference: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf, p. 319, Table 6-16]
def EVFSSUBADD     : EVXForm_1<675, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evfssubadd $RT, $RA, $RB", IIC_VecComplex, []>;
// EVFSSUM is the EFPU2 instruction evfssum.
// PDF p. 319 lists evfssum with extended opcode 676.
// The definition uses that extended opcode. Register fields are not fixed opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
//     e200z4RM, Rev. 0, 10/2009
//     Table 6-16 or Table 6-17
//     PDF p. 319
//     evfssum extended opcode 676
//
// Applicability:
//   EFPU2 instruction. The manual supports e200z446n3.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode table on PDF p. 319 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evfssum is primary opcode 4 with extended opcode 0x2A4 in bits 21-31.
// e200z759n3CRM Table 5-16 and e200z760RM Table 5-16 give the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.1, Table 6-16, page 6-115
// Reference Revision: Rev. 0, 10/2009
// EVFSSUM is the EFPU2 instruction evfssum.
// [Reference: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf, p. 319, Table 6-16]
def EVFSSUM        : EVXForm_1<676, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evfssum $RT, $RA, $RB", IIC_VecComplex, []>;
// EVFSDIFF is the EFPU2 instruction evfsdiff.
// PDF p. 319 lists evfsdiff with extended opcode 677.
// The definition uses that extended opcode. Register fields are not fixed opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
//     e200z4RM, Rev. 0, 10/2009
//     Table 6-16 or Table 6-17
//     PDF p. 319
//     evfsdiff extended opcode 677
//
// Applicability:
//   EFPU2 instruction. The manual supports e200z446n3.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode table on PDF p. 319 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evfsdiff is primary opcode 4 with extended opcode 0x2A5 in bits 21-31.
// e200z759n3CRM Table 5-16 and e200z760RM Table 5-16 give the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.1, Table 6-16, page 6-115
// Reference Revision: Rev. 0, 10/2009
// EVFSDIFF is the EFPU2 instruction evfsdiff.
// [Reference: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf, p. 319, Table 6-16]
def EVFSDIFF       : EVXForm_1<677, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evfsdiff $RT, $RA, $RB", IIC_VecComplex, []>;
// EVFSSUMDIFF is the EFPU2 instruction evfssumdiff.
// PDF p. 319 lists evfssumdiff with extended opcode 678.
// The definition uses that extended opcode. Register fields are not fixed opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
//     e200z4RM, Rev. 0, 10/2009
//     Table 6-16 or Table 6-17
//     PDF p. 319
//     evfssumdiff extended opcode 678
//
// Applicability:
//   EFPU2 instruction. The manual supports e200z446n3.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode table on PDF p. 319 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evfssumdiff is primary opcode 4 with extended opcode 0x2A6 in bits 21-31.
// e200z759n3CRM Table 5-16 and e200z760RM Table 5-16 give the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.1, Table 6-16, page 6-115
// Reference Revision: Rev. 0, 10/2009
// EVFSSUMDIFF is the EFPU2 instruction evfssumdiff.
// [Reference: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf, p. 319, Table 6-16]
def EVFSSUMDIFF    : EVXForm_1<678, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evfssumdiff $RT, $RA, $RB", IIC_VecComplex, []>;
// EVFSDIFFSUM is the EFPU2 instruction evfsdiffsum.
// PDF p. 319 lists evfsdiffsum with extended opcode 679.
// The definition uses that extended opcode. Register fields are not fixed opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
//     e200z4RM, Rev. 0, 10/2009
//     Table 6-16 or Table 6-17
//     PDF p. 319
//     evfsdiffsum extended opcode 679
//
// Applicability:
//   EFPU2 instruction. The manual supports e200z446n3.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode table on PDF p. 319 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evfsdiffsum is primary opcode 4 with extended opcode 0x2A7 in bits 21-31.
// e200z759n3CRM Table 5-16 and e200z760RM Table 5-16 give the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.1, Table 6-16, page 6-115
// Reference Revision: Rev. 0, 10/2009
// EVFSDIFFSUM is the EFPU2 instruction evfsdiffsum.
// [Reference: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf, p. 319, Table 6-16]
def EVFSDIFFSUM    : EVXForm_1<679, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evfsdiffsum $RT, $RA, $RB", IIC_VecComplex, []>;
// EVFSADDX is the EFPU2 instruction evfsaddx.
// PDF p. 319 lists evfsaddx with extended opcode 680.
// The definition uses that extended opcode. Register fields are not fixed opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
//     e200z4RM, Rev. 0, 10/2009
//     Table 6-16 or Table 6-17
//     PDF p. 319
//     evfsaddx extended opcode 680
//
// Applicability:
//   EFPU2 instruction. The manual supports e200z446n3.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode table on PDF p. 319 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evfsaddx is primary opcode 4 with extended opcode 0x2A8 in bits 21-31.
// e200z759n3CRM Table 5-16 and e200z760RM Table 5-16 give the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.1, Table 6-16, page 6-115
// Reference Revision: Rev. 0, 10/2009
// EVFSADDX is the EFPU2 instruction evfsaddx.
// [Reference: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf, p. 319, Table 6-16]
def EVFSADDX       : EVXForm_1<680, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evfsaddx $RT, $RA, $RB", IIC_VecComplex, []>;
// EVFSSUBX is the EFPU2 instruction evfssubx.
// PDF p. 319 lists evfssubx with extended opcode 681.
// The definition uses that extended opcode. Register fields are not fixed opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
//     e200z4RM, Rev. 0, 10/2009
//     Table 6-16 or Table 6-17
//     PDF p. 319
//     evfssubx extended opcode 681
//
// Applicability:
//   EFPU2 instruction. The manual supports e200z446n3.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode table on PDF p. 319 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evfssubx is primary opcode 4 with extended opcode 0x2A9 in bits 21-31.
// e200z759n3CRM Table 5-16 and e200z760RM Table 5-16 give the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.1, Table 6-16, page 6-115
// Reference Revision: Rev. 0, 10/2009
// EVFSSUBX is the EFPU2 instruction evfssubx.
// [Reference: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf, p. 319, Table 6-16]
def EVFSSUBX       : EVXForm_1<681, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evfssubx $RT, $RA, $RB", IIC_VecComplex, []>;
// EVFSADDSUBX is the EFPU2 instruction evfsaddsubx.
// PDF p. 319 lists evfsaddsubx with extended opcode 682.
// The definition uses that extended opcode. Register fields are not fixed opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
//     e200z4RM, Rev. 0, 10/2009
//     Table 6-16 or Table 6-17
//     PDF p. 319
//     evfsaddsubx extended opcode 682
//
// Applicability:
//   EFPU2 instruction. The manual supports e200z446n3.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode table on PDF p. 319 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evfsaddsubx is primary opcode 4 with extended opcode 0x2AA in bits 21-31.
// e200z759n3CRM Table 5-16 and e200z760RM Table 5-16 give the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.1, Table 6-16, page 6-115
// Reference Revision: Rev. 0, 10/2009
// EVFSADDSUBX is the EFPU2 instruction evfsaddsubx.
// [Reference: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf, p. 319, Table 6-16]
def EVFSADDSUBX    : EVXForm_1<682, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evfsaddsubx $RT, $RA, $RB", IIC_VecComplex, []>;
// EVFSSUBADDX is the EFPU2 instruction evfssubaddx.
// PDF p. 320 lists evfssubaddx with extended opcode 683.
// The definition uses that extended opcode. Register fields are not fixed opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
//     e200z4RM, Rev. 0, 10/2009
//     Table 6-16 or Table 6-17
//     PDF p. 320
//     evfssubaddx extended opcode 683
//
// Applicability:
//   EFPU2 instruction. The manual supports e200z446n3.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode table on PDF p. 320 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evfssubaddx is primary opcode 4 with extended opcode 0x2AB in bits 21-31.
// e200z759n3CRM Table 5-16 and e200z760RM Table 5-16 give the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.1, Table 6-16, page 6-116
// Reference Revision: Rev. 0, 10/2009
// EVFSSUBADDX is the EFPU2 instruction evfssubaddx.
// [Reference: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf, p. 320, Table 6-16]
def EVFSSUBADDX    : EVXForm_1<683, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evfssubaddx $RT, $RA, $RB", IIC_VecComplex, []>;
// EVFSMULX is the EFPU2 instruction evfsmulx.
// PDF p. 320 lists evfsmulx with extended opcode 684.
// The definition uses that extended opcode. Register fields are not fixed opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
//     e200z4RM, Rev. 0, 10/2009
//     Table 6-16 or Table 6-17
//     PDF p. 320
//     evfsmulx extended opcode 684
//
// Applicability:
//   EFPU2 instruction. The manual supports e200z446n3.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode table on PDF p. 320 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evfsmulx is primary opcode 4 with extended opcode 0x2AC in bits 21-31.
// e200z759n3CRM Table 5-16 and e200z760RM Table 5-16 give the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.1, Table 6-16, page 6-116
// Reference Revision: Rev. 0, 10/2009
// EVFSMULX is the EFPU2 instruction evfsmulx.
// [Reference: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf, p. 320, Table 6-16]
def EVFSMULX       : EVXForm_1<684, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evfsmulx $RT, $RA, $RB", IIC_VecComplex, []>;
// EVFSMULE is the EFPU2 instruction evfsmule.
// PDF p. 320 lists evfsmule with extended opcode 686.
// The definition uses that extended opcode. Register fields are not fixed opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
//     e200z4RM, Rev. 0, 10/2009
//     Table 6-16 or Table 6-17
//     PDF p. 320
//     evfsmule extended opcode 686
//
// Applicability:
//   EFPU2 instruction. The manual supports e200z446n3.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode table on PDF p. 320 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evfsmule is primary opcode 4 with extended opcode 0x2AE in bits 21-31.
// e200z759n3CRM Table 5-16 and e200z760RM Table 5-16 give the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.1, Table 6-16, page 6-116
// Reference Revision: Rev. 0, 10/2009
// EVFSMULE is the EFPU2 instruction evfsmule.
// [Reference: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf, p. 320, Table 6-16]
def EVFSMULE       : EVXForm_1<686, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evfsmule $RT, $RA, $RB", IIC_VecComplex, []>;
// EVFSMULO is the EFPU2 instruction evfsmulo.
// PDF p. 320 lists evfsmulo with extended opcode 687.
// The definition uses that extended opcode. Register fields are not fixed opcode bits.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
//     e200z4RM, Rev. 0, 10/2009
//     Table 6-16 or Table 6-17
//     PDF p. 320
//     evfsmulo extended opcode 687
//
// Applicability:
//   EFPU2 instruction. The manual supports e200z446n3.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The opcode table on PDF p. 320 was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// evfsmulo is primary opcode 4 with extended opcode 0x2AF in bits 21-31.
// e200z759n3CRM Table 5-16 and e200z760RM Table 5-16 give the same encoding.
// Reference Part Number: e200z4RM
// Reference Location: Section 6.6.1, Table 6-16, page 6-116
// Reference Revision: Rev. 0, 10/2009
// EVFSMULO is the EFPU2 instruction evfsmulo.
// [Reference: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf, p. 320, Table 6-16]
def EVFSMULO       : EVXForm_1<687, (outs sperc:$RT), (ins sperc:$RA, sperc:$RB),
                               "evfsmulo $RT, $RA, $RB", IIC_VecComplex, []>;
} // Predicates = [HasSPE, HasEFPU2, HasSPEVector]
} // Predicates = [HasSPE, HasEFPU2]

let Predicates = [HasSPE, HasEFPU2] in {
// Defines an e200 instruction pattern for this target.
def : Pat<(f32 (fmaximumnum f32:$a, f32:$b)), (EFSMAX $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(f32 (fminimumnum f32:$a, f32:$b)), (EFSMIN $a, $b)>;
}

// PPCfmul_contract is an LLVM selection helper.
// It is a pattern fragment, a custom inserter, an immediate predicate, or an address matcher.
// It does not define an instruction opcode.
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
// A multiply and an add or subtract that may be contracted. efsmadd and its
// variants compute (rA * rB) +/- rD, negated for efsnm*; the e200 manuals do
// not say whether the product is rounded first, so only contractible
// operations, for which either result is allowed, are selected. The multiply
// must have a single use, as for the DAG combiner's FMA formation.
// PPCfmul_contract is an LLVM selection helper.
def PPCfmul_contract : PatFrag<(ops node:$a, node:$b), (fmul node:$a, node:$b), [{
  return N->hasOneUse() && N->getFlags().hasAllowContract();
}]>;
// PPCfadd_contract is an LLVM selection helper.
// It is a pattern fragment, a custom inserter, an immediate predicate, or an address matcher.
// It does not define an instruction opcode.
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
// PPCfadd_contract is an LLVM selection helper.
def PPCfadd_contract : PatFrag<(ops node:$a, node:$b), (fadd node:$a, node:$b), [{
  return N->getFlags().hasAllowContract();
}]>;
// PPCfsub_contract is an LLVM selection helper.
// It is a pattern fragment, a custom inserter, an immediate predicate, or an address matcher.
// It does not define an instruction opcode.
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
// PPCfsub_contract is an LLVM selection helper.
def PPCfsub_contract : PatFrag<(ops node:$a, node:$b), (fsub node:$a, node:$b), [{
  return N->getFlags().hasAllowContract();
}]>;

let Predicates = [HasSPE, HasEFPMulAdd] in {
// Defines an e200 instruction pattern for this target.
def : Pat<(f32 (fmuladd f32:$a, f32:$b, f32:$c)), (EFSMADD $c, $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(f32 (fmuladd f32:$a, f32:$b, (fneg f32:$c))), (EFSMSUB $c, $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(f32 (fneg (fmuladd f32:$a, f32:$b, f32:$c))),
          (EFSNMADD $c, $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(f32 (fneg (fmuladd f32:$a, f32:$b, (fneg f32:$c)))),
          (EFSNMSUB $c, $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(f32 (PPCfadd_contract (PPCfmul_contract f32:$a, f32:$b), f32:$c)),
          (EFSMADD $c, $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(f32 (PPCfsub_contract (PPCfmul_contract f32:$a, f32:$b), f32:$c)),
          (EFSMSUB $c, $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(f32 (fneg (PPCfadd_contract (PPCfmul_contract f32:$a, f32:$b),
                                       f32:$c))),
          (EFSNMADD $c, $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(f32 (fneg (PPCfsub_contract (PPCfmul_contract f32:$a, f32:$b),
                                       f32:$c))),
          (EFSNMSUB $c, $a, $b)>;
}

// An f32 lives in a GPR, so a bit cast to or from i32 is a copy, and lrintf
// is efsctsi (current rounding mode; e200z4 RM, efsctsi).
let Predicates = [HasSPE] in {
// Defines an e200 instruction pattern for this target.
def : Pat<(f32 (bitconvert i32:$v)), (f32 (COPY_TO_REGCLASS $v, GPRC))>;
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (bitconvert f32:$v)), (i32 (COPY_TO_REGCLASS $v, GPRC))>;
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (lrint f32:$v)), (EFSCTSI $v)>;
}

// Half precision in the low 16 bits of a GPR (e200z4 RM, efscfh and efscth).
let Predicates = [HasSPE, HasEFPU2] in {
// Defines an e200 instruction pattern for this target.
def : Pat<(f32 (f16_to_fp i32:$v)), (EFSCFH $v)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (fp_to_f16 f32:$v)), (EFSCTH $v)>;
}

let Predicates = [HasSPE] in {
// SELECT_CC_SPE4 is an LLVM selection helper.
// It is a pattern fragment, a custom inserter, an immediate predicate, or an address matcher.
// It does not define an instruction opcode.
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
// SELECT_CC_SPE4 is an LLVM selection helper.
def SELECT_CC_SPE4 : PPCCustomInserterPseudo<(outs spe4rc:$dst),
                            (ins crrc:$cond, spe4rc:$T, spe4rc:$F,
                            i32imm:$BROPC), "#SELECT_CC_SPE4",
                            []>;
// SELECT_CC_SPE is an LLVM selection helper.
// It is a pattern fragment, a custom inserter, an immediate predicate, or an address matcher.
// It does not define an instruction opcode.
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
// SELECT_CC_SPE is an LLVM selection helper.
def SELECT_CC_SPE  : PPCCustomInserterPseudo<(outs sperc:$dst),
                            (ins crrc:$cond, sperc:$T, sperc:$F, i32imm:$BROPC),
                            "#SELECT_CC_SPE",
                            []>;
// SELECT_SPE4 is an LLVM selection helper.
// It is a pattern fragment, a custom inserter, an immediate predicate, or an address matcher.
// It does not define an instruction opcode.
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
// SELECT_SPE4 is an LLVM selection helper.
def SELECT_SPE4  : PPCCustomInserterPseudo<(outs spe4rc:$dst), (ins crbitrc:$cond,
                          spe4rc:$T, spe4rc:$F), "#SELECT_SPE4",
                          [(set f32:$dst, (select i1:$cond, f32:$T, f32:$F))]>;
// SELECT_SPE is an LLVM selection helper.
// It is a pattern fragment, a custom inserter, an immediate predicate, or an address matcher.
// It does not define an instruction opcode.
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
def SELECT_SPE   : PPCCustomInserterPseudo<(outs sperc:$dst), (ins crbitrc:$cond,
                          sperc:$T, sperc:$F), "#SELECT_SPE",
                          [(set f64:$dst, (select i1:$cond, f64:$T, f64:$F))]>;

def : Pat<(f32 (selectcc i1:$lhs, i1:$rhs, f32:$tval, f32:$fval, SETLT)),
          (SELECT_SPE4 (CRANDC $lhs, $rhs), $tval, $fval)>;
def : Pat<(f32 (selectcc i1:$lhs, i1:$rhs, f32:$tval, f32:$fval, SETULT)),
          (SELECT_SPE4 (CRANDC $rhs, $lhs), $tval, $fval)>;
def : Pat<(f32 (selectcc i1:$lhs, i1:$rhs, f32:$tval, f32:$fval, SETLE)),
          (SELECT_SPE4 (CRORC  $lhs, $rhs), $tval, $fval)>;
def : Pat<(f32 (selectcc i1:$lhs, i1:$rhs, f32:$tval, f32:$fval, SETULE)),
          (SELECT_SPE4 (CRORC  $rhs, $lhs), $tval, $fval)>;
def : Pat<(f32 (selectcc i1:$lhs, i1:$rhs, f32:$tval, f32:$fval, SETEQ)),
          (SELECT_SPE4 (CREQV $lhs, $rhs), $tval, $fval)>;
def : Pat<(f32 (selectcc i1:$lhs, i1:$rhs, f32:$tval, f32:$fval, SETGE)),
          (SELECT_SPE4 (CRORC  $rhs, $lhs), $tval, $fval)>;
def : Pat<(f32 (selectcc i1:$lhs, i1:$rhs, f32:$tval, f32:$fval, SETUGE)),
          (SELECT_SPE4 (CRORC  $lhs, $rhs), $tval, $fval)>;
def : Pat<(f32 (selectcc i1:$lhs, i1:$rhs, f32:$tval, f32:$fval, SETGT)),
          (SELECT_SPE4 (CRANDC $rhs, $lhs), $tval, $fval)>;
def : Pat<(f32 (selectcc i1:$lhs, i1:$rhs, f32:$tval, f32:$fval, SETUGT)),
          (SELECT_SPE4 (CRANDC $lhs, $rhs), $tval, $fval)>;
def : Pat<(f32 (selectcc i1:$lhs, i1:$rhs, f32:$tval, f32:$fval, SETNE)),
          (SELECT_SPE4 (CRXOR $lhs, $rhs), $tval, $fval)>;

def : Pat<(f64 (selectcc i1:$lhs, i1:$rhs, f64:$tval, f64:$fval, SETLT)),
          (SELECT_SPE (CRANDC $lhs, $rhs), $tval, $fval)>;
def : Pat<(f64 (selectcc i1:$lhs, i1:$rhs, f64:$tval, f64:$fval, SETULT)),
          (SELECT_SPE (CRANDC $rhs, $lhs), $tval, $fval)>;
def : Pat<(f64 (selectcc i1:$lhs, i1:$rhs, f64:$tval, f64:$fval, SETLE)),
          (SELECT_SPE (CRORC  $lhs, $rhs), $tval, $fval)>;
def : Pat<(f64 (selectcc i1:$lhs, i1:$rhs, f64:$tval, f64:$fval, SETULE)),
          (SELECT_SPE (CRORC  $rhs, $lhs), $tval, $fval)>;
def : Pat<(f64 (selectcc i1:$lhs, i1:$rhs, f64:$tval, f64:$fval, SETEQ)),
          (SELECT_SPE (CREQV $lhs, $rhs), $tval, $fval)>;
def : Pat<(f64 (selectcc i1:$lhs, i1:$rhs, f64:$tval, f64:$fval, SETGE)),
          (SELECT_SPE (CRORC  $rhs, $lhs), $tval, $fval)>;
def : Pat<(f64 (selectcc i1:$lhs, i1:$rhs, f64:$tval, f64:$fval, SETUGE)),
          (SELECT_SPE (CRORC  $lhs, $rhs), $tval, $fval)>;
def : Pat<(f64 (selectcc i1:$lhs, i1:$rhs, f64:$tval, f64:$fval, SETGT)),
          (SELECT_SPE (CRANDC $rhs, $lhs), $tval, $fval)>;
def : Pat<(f64 (selectcc i1:$lhs, i1:$rhs, f64:$tval, f64:$fval, SETUGT)),
          (SELECT_SPE (CRANDC $lhs, $rhs), $tval, $fval)>;
def : Pat<(f64 (selectcc i1:$lhs, i1:$rhs, f64:$tval, f64:$fval, SETNE)),
          (SELECT_SPE (CRXOR $lhs, $rhs), $tval, $fval)>;


def : Pat<(f64 (PPCbuild_spe64 i32:$rB, i32:$rA)),
          (f64 (COPY_TO_REGCLASS (EVMERGELO $rA, $rB), SPERC))>;

def : Pat<(i32 (PPCextract_spe f64:$rA, 1)),
          (i32 (EXTRACT_SUBREG (EVMERGEHI $rA, $rA), sub_32))>;
def : Pat<(i32 (PPCextract_spe f64:$rA, 0)),
          (i32 (EXTRACT_SUBREG $rA, sub_32))>;

}

// SPE 64-bit vector types (SPE2PIM 2.2.1): loads, stores and copies use the
// doubleword instructions; bitcasts between them are free.
foreach VT = [v2i32, v4i16, v8i8, v1i64, v2f32] in {
  let Predicates = [HasSPE] in {
  // Defines an e200 instruction pattern for this target.
  def : Pat<(VT (load iaddr:$src)), (EVLDD iaddr:$src)>;
  // Defines an e200 instruction pattern for this target.
  def : Pat<(VT (load xaddr:$src)), (EVLDDX xaddr:$src)>;
  // Defines an e200 instruction pattern for this target.
  def : Pat<(store VT:$v, iaddr:$dst), (EVSTDD $v, iaddr:$dst)>;
  // Defines an e200 instruction pattern for this target.
  def : Pat<(store VT:$v, xaddr:$dst), (EVSTDDX $v, xaddr:$dst)>;
  }
  foreach SrcVT = [f64, v2i32, v4i16, v8i8, v1i64, v2f32] in
    if !ne(VT, SrcVT) then
      // Defines an e200 instruction pattern for this target.
      def : Pat<(VT (bitconvert SrcVT:$v)), (VT SPERC:$v)>,
            Requires<[HasSPE]>;
}
foreach SrcVT = [v2i32, v4i16, v8i8, v1i64, v2f32] in
  // Defines an e200 instruction pattern for this target.
  def : Pat<(f64 (bitconvert SrcVT:$v)), (f64 SPERC:$v)>, Requires<[HasSPE]>;

// Words of a v2i32 or v2f32: word 0 is the upper word and word 1 the lower
// word, which is also the 32-bit GPR (SPE2PIM Figure 4-1). evmergelo
// rD,rA,rB sets the upper word from rA and the lower word from rB; evmergehi
// copies the upper words and evmergehilo takes the upper word of rA and the
// lower word of rB.
foreach P = [[v2i32, i32], [v2f32, f32]] in {
  defvar VT = P[0];
  defvar ET = P[1];
  let Predicates = [HasSPE] in {
  // Defines an e200 instruction pattern for this target.
  def : Pat<(VT (build_vector ET:$a, ET:$b)), (VT (EVMERGELO $a, $b))>;
  // Defines an e200 instruction pattern for this target.
  def : Pat<(ET (extractelt VT:$v, 1)), (ET (EXTRACT_SUBREG $v, sub_32))>;
  // Defines an e200 instruction pattern for this target.
  def : Pat<(ET (extractelt VT:$v, 0)),
            (ET (EXTRACT_SUBREG (EVMERGEHI $v, $v), sub_32))>;
  // Defines an e200 instruction pattern for this target.
  def : Pat<(VT (insertelt VT:$v, ET:$x, 0)),
            (VT (EVMERGELO $x, (ET (EXTRACT_SUBREG $v, sub_32))))>;
  // Defines an e200 instruction pattern for this target.
  def : Pat<(VT (insertelt VT:$v, ET:$x, 1)),
            (VT (EVMERGEHILO $v, (INSERT_SUBREG (VT (IMPLICIT_DEF)), $x,
                                                sub_32)))>;
  }
}

// The SPE2 instructions; the intrinsic patterns below select them too.
include "PPCInstrSPE2.td"

// Bit Bit (0 lt, 1 gt, 2 eq, 3 un) of CR field cr as 0 or 1 in a GPR, for the
// SPE predicate intrinsics when CR bits are not allocatable (below -O2).
// Expanded after register allocation, when the field is known, into mfocrf
// (mfcr without FeatureMFOCRF) and rlwinm.
let hasSideEffects = 0 in
// SPE_CRBIT is an LLVM selection helper.
// It is a pattern fragment, a custom inserter, an immediate predicate, or an address matcher.
// It does not define an instruction opcode.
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
// SPE_CRBIT is an LLVM selection helper.
def SPE_CRBIT : PPCPostRAExpPseudo<(outs gprc:$rD), (ins crrc:$cr, u2imm:$bit)>;

// SPEAddr1 is an LLVM selection helper.
// It is a pattern fragment, a custom inserter, an immediate predicate, or an address matcher.
// It does not define an instruction opcode.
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
// Addresses for the SPE D-form loads and stores: a base register plus a
// displacement that fits the 5-bit UIMM scaled by 1 (the SPE2 byte forms), 2,
// 4 or 8.
// Defines the embedded SelectSPEAddr1 instruction.
def SPEAddr1 : ComplexPattern<iPTR, 2, "SelectSPEAddr1", [], []>;
// SPEAddr2 is an LLVM selection helper.
// It is a pattern fragment, a custom inserter, an immediate predicate, or an address matcher.
// It does not define an instruction opcode.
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
// Defines the embedded SelectSPEAddr2 instruction.
def SPEAddr2 : ComplexPattern<iPTR, 2, "SelectSPEAddr2", [], []>;
// SPEAddr4 is an LLVM selection helper.
// It is a pattern fragment, a custom inserter, an immediate predicate, or an address matcher.
// It does not define an instruction opcode.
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
// Defines the embedded SelectSPEAddr4 instruction.
def SPEAddr4 : ComplexPattern<iPTR, 2, "SelectSPEAddr4", [], []>;
// SPEAddr8 is an LLVM selection helper.
// It is a pattern fragment, a custom inserter, an immediate predicate, or an address matcher.
// It does not define an instruction opcode.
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
// Defines the embedded SelectSPEAddr8 instruction.
def SPEAddr8 : ComplexPattern<iPTR, 2, "SelectSPEAddr8", [], []>;

// SPEu5timm is an LLVM selection helper.
// It is a pattern fragment, a custom inserter, an immediate predicate, or an address matcher.
// It does not define an instruction opcode.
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
// SPE intrinsics (SPE2PIM 3.7.1, 3.7.2). Loads and stores use the D form when
// the displacement fits and the indexed form otherwise; predicates read one
// bit of the CR field the compare sets.
// BEGIN SPE intrinsics (generated by plans/tools/gen_spe_intrinsics.py)
// SPEu5timm is an LLVM selection helper.
def SPEu5timm : TImmLeaf<i32, [{ return isUInt<5>(Imm); }]>;
// SPEs5timm is an LLVM selection helper.
// It is a pattern fragment, a custom inserter, an immediate predicate, or an address matcher.
// It does not define an instruction opcode.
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
// SPEs5timm is an LLVM selection helper.
def SPEs5timm : TImmLeaf<i32, [{ return isInt<5>(Imm); }]>;
// SPEu2timm is an LLVM selection helper.
// It is a pattern fragment, a custom inserter, an immediate predicate, or an address matcher.
// It does not define an instruction opcode.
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
// SPEu2timm is an LLVM selection helper.
def SPEu2timm : TImmLeaf<i32, [{ return isUInt<2>(Imm); }]>;
// SPEu3timm is an LLVM selection helper.
// It is a pattern fragment, a custom inserter, an immediate predicate, or an address matcher.
// It does not define an instruction opcode.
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
// SPEu3timm is an LLVM selection helper.
def SPEu3timm : TImmLeaf<i32, [{ return isUInt<3>(Imm); }]>;
// SPEu4timm is an LLVM selection helper.
// It is a pattern fragment, a custom inserter, an immediate predicate, or an address matcher.
// It does not define an instruction opcode.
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
// SPEu4timm is an LLVM selection helper.
def SPEu4timm : TImmLeaf<i32, [{ return isUInt<4>(Imm); }]>;
// SPEu3nztimm is an LLVM selection helper.
// It is a pattern fragment, a custom inserter, an immediate predicate, or an address matcher.
// It does not define an instruction opcode.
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
// SPEu3nztimm is an LLVM selection helper.
def SPEu3nztimm : TImmLeaf<i32, [{ return Imm >= 1 && Imm <= 7; }]>;
// SPEu5nztimm is an LLVM selection helper.
// It is a pattern fragment, a custom inserter, an immediate predicate, or an address matcher.
// It does not define an instruction opcode.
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
// SPEu5nztimm is an LLVM selection helper.
def SPEu5nztimm : TImmLeaf<i32, [{ return Imm >= 1 && Imm <= 31; }]>;
// SPEdisp2 is an LLVM selection helper.
// It is a pattern fragment, a custom inserter, an immediate predicate, or an address matcher.
// It does not define an instruction opcode.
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
// SPEdisp2 is an LLVM selection helper.
def SPEdisp2 : SDNodeXForm<timm, [{
  return CurDAG->getTargetConstant(N->getZExtValue() * 2, SDLoc(N), MVT::i32);
}]>;
// SPEdisp4 is an LLVM selection helper.
// It is a pattern fragment, a custom inserter, an immediate predicate, or an address matcher.
// It does not define an instruction opcode.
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
// SPEdisp4 is an LLVM selection helper.
def SPEdisp4 : SDNodeXForm<timm, [{
  return CurDAG->getTargetConstant(N->getZExtValue() * 4, SDLoc(N), MVT::i32);
}]>;
// SPEdisp8 is an LLVM selection helper.
// It is a pattern fragment, a custom inserter, an immediate predicate, or an address matcher.
// It does not define an instruction opcode.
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
// SPEdisp8 is an LLVM selection helper.
def SPEdisp8 : SDNodeXForm<timm, [{
  return CurDAG->getTargetConstant(N->getZExtValue() * 8, SDLoc(N), MVT::i32);
}]>;
// SPEpred_all is an LLVM selection helper.
// It is a pattern fragment, a custom inserter, an immediate predicate, or an address matcher.
// It does not define an instruction opcode.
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
// SPEpred_all is an LLVM selection helper.
def SPEpred_all : TImmLeaf<i32, [{ return Imm == 0; }]>;
// SPEpred_any is an LLVM selection helper.
// It is a pattern fragment, a custom inserter, an immediate predicate, or an address matcher.
// It does not define an instruction opcode.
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
// SPEpred_any is an LLVM selection helper.
def SPEpred_any : TImmLeaf<i32, [{ return Imm == 1; }]>;
// SPEpred_upper is an LLVM selection helper.
// It is a pattern fragment, a custom inserter, an immediate predicate, or an address matcher.
// It does not define an instruction opcode.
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
// SPEpred_upper is an LLVM selection helper.
def SPEpred_upper : TImmLeaf<i32, [{ return Imm == 2; }]>;
// SPEpred_lower is an LLVM selection helper.
// It is a pattern fragment, a custom inserter, an immediate predicate, or an address matcher.
// It does not define an instruction opcode.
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
// SPEpred_lower is an LLVM selection helper.
def SPEpred_lower : TImmLeaf<i32, [{ return Imm == 3; }]>;

let Predicates = [HasSPE] in {
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_brinc i32:$a, i32:$b)), (BRINC $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evabs v2i32:$a)), (EVABS $a)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evaddiw v2i32:$a, SPEu5timm:$imm)), (EVADDIW SPEu5timm:$imm, $a)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evaddsmiaaw v2i32:$a)), (EVADDSMIAAW $a)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evaddssiaaw v2i32:$a)), (EVADDSSIAAW $a)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evaddumiaaw v2i32:$a)), (EVADDUMIAAW $a)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evaddusiaaw v2i32:$a)), (EVADDUSIAAW $a)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evaddw v2i32:$a, v2i32:$b)), (EVADDW $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evand v2i32:$a, v2i32:$b)), (EVAND $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evandc v2i32:$a, v2i32:$b)), (EVANDC $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evcntlsw v2i32:$a)), (EVCNTLSW $a)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evcntlzw v2i32:$a)), (EVCNTLZW $a)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evdivws v2i32:$a, v2i32:$b)), (EVDIVWS $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evdivwu v2i32:$a, v2i32:$b)), (EVDIVWU $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_eveqv v2i32:$a, v2i32:$b)), (EVEQV $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evextsb v2i32:$a)), (EVEXTSB $a)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evextsh v2i32:$a)), (EVEXTSH $a)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evfsabs v2i32:$a)), (EVFSABS $a)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evfsadd v2i32:$a, v2i32:$b)), (EVFSADD $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evfscfsf v2i32:$a)), (EVFSCFSF $a)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evfscfsi v2i32:$a)), (EVFSCFSI $a)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evfscfuf v2i32:$a)), (EVFSCFUF $a)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evfscfui v2i32:$a)), (EVFSCFUI $a)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evfsctsf v2i32:$a)), (EVFSCTSF $a)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evfsctsi v2i32:$a)), (EVFSCTSI $a)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evfsctsiz v2i32:$a)), (EVFSCTSIZ $a)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evfsctuf v2i32:$a)), (EVFSCTUF $a)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evfsctui v2i32:$a)), (EVFSCTUI $a)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evfsctuiz v2i32:$a)), (EVFSCTUIZ $a)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evfsdiv v2i32:$a, v2i32:$b)), (EVFSDIV $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evfsmul v2i32:$a, v2i32:$b)), (EVFSMUL $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evfsnabs v2i32:$a)), (EVFSNABS $a)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evfsneg v2i32:$a)), (EVFSNEG $a)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evfssub v2i32:$a, v2i32:$b)), (EVFSSUB $a, $b)>;
let AddedComplexity = 10 in
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evldd SPEAddr8:$src)), (EVLDD SPEAddr8:$src)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evldd ForceXForm:$src)), (EVLDDX ForceXForm:$src)>;
let AddedComplexity = 10 in
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evldh SPEAddr8:$src)), (EVLDH SPEAddr8:$src)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evldh ForceXForm:$src)), (EVLDHX ForceXForm:$src)>;
let AddedComplexity = 10 in
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evldw SPEAddr8:$src)), (EVLDW SPEAddr8:$src)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evldw ForceXForm:$src)), (EVLDWX ForceXForm:$src)>;
let AddedComplexity = 10 in
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evlhhesplat SPEAddr2:$src)), (EVLHHESPLAT SPEAddr2:$src)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evlhhesplat ForceXForm:$src)), (EVLHHESPLATX ForceXForm:$src)>;
let AddedComplexity = 10 in
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evlhhossplat SPEAddr2:$src)), (EVLHHOSSPLAT SPEAddr2:$src)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evlhhossplat ForceXForm:$src)), (EVLHHOSSPLATX ForceXForm:$src)>;
let AddedComplexity = 10 in
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evlhhousplat SPEAddr2:$src)), (EVLHHOUSPLAT SPEAddr2:$src)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evlhhousplat ForceXForm:$src)), (EVLHHOUSPLATX ForceXForm:$src)>;
let AddedComplexity = 10 in
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evlwhe SPEAddr4:$src)), (EVLWHE SPEAddr4:$src)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evlwhe ForceXForm:$src)), (EVLWHEX ForceXForm:$src)>;
let AddedComplexity = 10 in
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evlwhos SPEAddr4:$src)), (EVLWHOS SPEAddr4:$src)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evlwhos ForceXForm:$src)), (EVLWHOSX ForceXForm:$src)>;
let AddedComplexity = 10 in
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evlwhou SPEAddr4:$src)), (EVLWHOU SPEAddr4:$src)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evlwhou ForceXForm:$src)), (EVLWHOUX ForceXForm:$src)>;
let AddedComplexity = 10 in
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evlwhsplat SPEAddr4:$src)), (EVLWHSPLAT SPEAddr4:$src)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evlwhsplat ForceXForm:$src)), (EVLWHSPLATX ForceXForm:$src)>;
let AddedComplexity = 10 in
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evlwwsplat SPEAddr4:$src)), (EVLWWSPLAT SPEAddr4:$src)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evlwwsplat ForceXForm:$src)), (EVLWWSPLATX ForceXForm:$src)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmergehi v2i32:$a, v2i32:$b)), (EVMERGEHI $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmergehilo v2i32:$a, v2i32:$b)), (EVMERGEHILO $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmergelo v2i32:$a, v2i32:$b)), (EVMERGELO (i32 (EXTRACT_SUBREG $a, sub_32)), (i32 (EXTRACT_SUBREG $b, sub_32)))>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmergelohi v2i32:$a, v2i32:$b)), (EVMERGELOHI $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmhegsmfaa v2i32:$a, v2i32:$b)), (EVMHEGSMFAA $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmhegsmfan v2i32:$a, v2i32:$b)), (EVMHEGSMFAN $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmhegsmiaa v2i32:$a, v2i32:$b)), (EVMHEGSMIAA $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmhegsmian v2i32:$a, v2i32:$b)), (EVMHEGSMIAN $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmhegumiaa v2i32:$a, v2i32:$b)), (EVMHEGUMIAA $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmhegumian v2i32:$a, v2i32:$b)), (EVMHEGUMIAN $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmhesmf v2i32:$a, v2i32:$b)), (EVMHESMF $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmhesmfa v2i32:$a, v2i32:$b)), (EVMHESMFA $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmhesmfaaw v2i32:$a, v2i32:$b)), (EVMHESMFAAW $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmhesmfanw v2i32:$a, v2i32:$b)), (EVMHESMFANW $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmhesmi v2i32:$a, v2i32:$b)), (EVMHESMI $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmhesmia v2i32:$a, v2i32:$b)), (EVMHESMIA $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmhesmiaaw v2i32:$a, v2i32:$b)), (EVMHESMIAAW $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmhesmianw v2i32:$a, v2i32:$b)), (EVMHESMIANW $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmhessf v2i32:$a, v2i32:$b)), (EVMHESSF $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmhessfa v2i32:$a, v2i32:$b)), (EVMHESSFA $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmhessfaaw v2i32:$a, v2i32:$b)), (EVMHESSFAAW $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmhessfanw v2i32:$a, v2i32:$b)), (EVMHESSFANW $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmhessiaaw v2i32:$a, v2i32:$b)), (EVMHESSIAAW $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmhessianw v2i32:$a, v2i32:$b)), (EVMHESSIANW $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmheumi v2i32:$a, v2i32:$b)), (EVMHEUMI $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmheumia v2i32:$a, v2i32:$b)), (EVMHEUMIA $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmheumiaaw v2i32:$a, v2i32:$b)), (EVMHEUMIAAW $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmheumianw v2i32:$a, v2i32:$b)), (EVMHEUMIANW $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmheusiaaw v2i32:$a, v2i32:$b)), (EVMHEUSIAAW $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmheusianw v2i32:$a, v2i32:$b)), (EVMHEUSIANW $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmhogsmfaa v2i32:$a, v2i32:$b)), (EVMHOGSMFAA $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmhogsmfan v2i32:$a, v2i32:$b)), (EVMHOGSMFAN $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmhogsmiaa v2i32:$a, v2i32:$b)), (EVMHOGSMIAA $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmhogsmian v2i32:$a, v2i32:$b)), (EVMHOGSMIAN $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmhogumiaa v2i32:$a, v2i32:$b)), (EVMHOGUMIAA $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmhogumian v2i32:$a, v2i32:$b)), (EVMHOGUMIAN $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmhosmf v2i32:$a, v2i32:$b)), (EVMHOSMF $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmhosmfa v2i32:$a, v2i32:$b)), (EVMHOSMFA $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmhosmfaaw v2i32:$a, v2i32:$b)), (EVMHOSMFAAW $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmhosmfanw v2i32:$a, v2i32:$b)), (EVMHOSMFANW $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmhosmi v2i32:$a, v2i32:$b)), (EVMHOSMI $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmhosmia v2i32:$a, v2i32:$b)), (EVMHOSMIA $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmhosmiaaw v2i32:$a, v2i32:$b)), (EVMHOSMIAAW $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmhosmianw v2i32:$a, v2i32:$b)), (EVMHOSMIANW $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmhossf v2i32:$a, v2i32:$b)), (EVMHOSSF $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmhossfa v2i32:$a, v2i32:$b)), (EVMHOSSFA $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmhossfaaw v2i32:$a, v2i32:$b)), (EVMHOSSFAAW $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmhossfanw v2i32:$a, v2i32:$b)), (EVMHOSSFANW $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmhossiaaw v2i32:$a, v2i32:$b)), (EVMHOSSIAAW $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmhossianw v2i32:$a, v2i32:$b)), (EVMHOSSIANW $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmhoumi v2i32:$a, v2i32:$b)), (EVMHOUMI $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmhoumia v2i32:$a, v2i32:$b)), (EVMHOUMIA $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmhoumiaaw v2i32:$a, v2i32:$b)), (EVMHOUMIAAW $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmhoumianw v2i32:$a, v2i32:$b)), (EVMHOUMIANW $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmhousiaaw v2i32:$a, v2i32:$b)), (EVMHOUSIAAW $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmhousianw v2i32:$a, v2i32:$b)), (EVMHOUSIANW $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmra v2i32:$a)), (EVMRA $a)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmwhsmf v2i32:$a, v2i32:$b)), (EVMWHSMF $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmwhsmfa v2i32:$a, v2i32:$b)), (EVMWHSMFA $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmwhsmi v2i32:$a, v2i32:$b)), (EVMWHSMI $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmwhsmia v2i32:$a, v2i32:$b)), (EVMWHSMIA $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmwhssf v2i32:$a, v2i32:$b)), (EVMWHSSF $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmwhssfa v2i32:$a, v2i32:$b)), (EVMWHSSFA $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmwhumi v2i32:$a, v2i32:$b)), (EVMWHUMI $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmwlsmiaaw v2i32:$a, v2i32:$b)), (EVMWLSMIAAW $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmwlsmianw v2i32:$a, v2i32:$b)), (EVMWLSMIANW $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmwlssiaaw v2i32:$a, v2i32:$b)), (EVMWLSSIAAW $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmwlssianw v2i32:$a, v2i32:$b)), (EVMWLSSIANW $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmwlumi v2i32:$a, v2i32:$b)), (EVMWLUMI $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmwlumia v2i32:$a, v2i32:$b)), (EVMWLUMIA $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmwlumiaaw v2i32:$a, v2i32:$b)), (EVMWLUMIAAW $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmwlumianw v2i32:$a, v2i32:$b)), (EVMWLUMIANW $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmwlusiaaw v2i32:$a, v2i32:$b)), (EVMWLUSIAAW $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmwlusianw v2i32:$a, v2i32:$b)), (EVMWLUSIANW $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmwsmf v2i32:$a, v2i32:$b)), (EVMWSMF $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmwsmfa v2i32:$a, v2i32:$b)), (EVMWSMFA $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmwsmfaa v2i32:$a, v2i32:$b)), (EVMWSMFAA $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmwsmfan v2i32:$a, v2i32:$b)), (EVMWSMFAN $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmwsmi v2i32:$a, v2i32:$b)), (EVMWSMI $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmwsmia v2i32:$a, v2i32:$b)), (EVMWSMIA $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmwsmiaa v2i32:$a, v2i32:$b)), (EVMWSMIAA $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmwsmian v2i32:$a, v2i32:$b)), (EVMWSMIAN $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmwssf v2i32:$a, v2i32:$b)), (EVMWSSF $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmwssfa v2i32:$a, v2i32:$b)), (EVMWSSFA $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmwssfaa v2i32:$a, v2i32:$b)), (EVMWSSFAA $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmwssfan v2i32:$a, v2i32:$b)), (EVMWSSFAN $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmwumi v2i32:$a, v2i32:$b)), (EVMWUMI $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmwumia v2i32:$a, v2i32:$b)), (EVMWUMIA $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmwumiaa v2i32:$a, v2i32:$b)), (EVMWUMIAA $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evmwumian v2i32:$a, v2i32:$b)), (EVMWUMIAN $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evnand v2i32:$a, v2i32:$b)), (EVNAND $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evneg v2i32:$a)), (EVNEG $a)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evnor v2i32:$a, v2i32:$b)), (EVNOR $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evor v2i32:$a, v2i32:$b)), (EVOR $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evorc v2i32:$a, v2i32:$b)), (EVORC $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evrlw v2i32:$a, v2i32:$b)), (EVRLW $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evrlwi v2i32:$a, SPEu5timm:$imm)), (EVRLWI $a, SPEu5timm:$imm)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evrndw v2i32:$a)), (EVRNDW $a)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evsel_eq v2i32:$a, v2i32:$b, v2i32:$c, v2i32:$d)),
          (EVSEL $c, $d, (EVCMPEQ $a, $b))>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evsel_fseq v2i32:$a, v2i32:$b, v2i32:$c, v2i32:$d)),
          (EVSEL $c, $d, (EVFSCMPEQ $a, $b))>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evsel_fsgt v2i32:$a, v2i32:$b, v2i32:$c, v2i32:$d)),
          (EVSEL $c, $d, (EVFSCMPGT $a, $b))>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evsel_fslt v2i32:$a, v2i32:$b, v2i32:$c, v2i32:$d)),
          (EVSEL $c, $d, (EVFSCMPLT $a, $b))>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evsel_fststeq v2i32:$a, v2i32:$b, v2i32:$c, v2i32:$d)),
          (EVSEL $c, $d, (EVFSTSTEQ $a, $b))>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evsel_fststgt v2i32:$a, v2i32:$b, v2i32:$c, v2i32:$d)),
          (EVSEL $c, $d, (EVFSTSTGT $a, $b))>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evsel_fststlt v2i32:$a, v2i32:$b, v2i32:$c, v2i32:$d)),
          (EVSEL $c, $d, (EVFSTSTLT $a, $b))>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evsel_gts v2i32:$a, v2i32:$b, v2i32:$c, v2i32:$d)),
          (EVSEL $c, $d, (EVCMPGTS $a, $b))>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evsel_gtu v2i32:$a, v2i32:$b, v2i32:$c, v2i32:$d)),
          (EVSEL $c, $d, (EVCMPGTU $a, $b))>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evsel_lts v2i32:$a, v2i32:$b, v2i32:$c, v2i32:$d)),
          (EVSEL $c, $d, (EVCMPLTS $a, $b))>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evsel_ltu v2i32:$a, v2i32:$b, v2i32:$c, v2i32:$d)),
          (EVSEL $c, $d, (EVCMPLTU $a, $b))>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evslw v2i32:$a, v2i32:$b)), (EVSLW $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evslwi v2i32:$a, SPEu5timm:$imm)), (EVSLWI $a, SPEu5timm:$imm)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evsplatfi SPEs5timm:$imm)), (EVSPLATFI SPEs5timm:$imm)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evsplati SPEs5timm:$imm)), (EVSPLATI SPEs5timm:$imm)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evsrwis v2i32:$a, SPEu5timm:$imm)), (EVSRWIS $a, SPEu5timm:$imm)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evsrwiu v2i32:$a, SPEu5timm:$imm)), (EVSRWIU $a, SPEu5timm:$imm)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evsrws v2i32:$a, v2i32:$b)), (EVSRWS $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evsrwu v2i32:$a, v2i32:$b)), (EVSRWU $a, $b)>;
let AddedComplexity = 10 in
// Defines an e200 instruction pattern for this target.
def : Pat<(int_ppc_spe_evstdd v2i32:$v, SPEAddr8:$dst), (EVSTDD $v, SPEAddr8:$dst)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(int_ppc_spe_evstdd v2i32:$v, ForceXForm:$dst), (EVSTDDX $v, ForceXForm:$dst)>;
let AddedComplexity = 10 in
// Defines an e200 instruction pattern for this target.
def : Pat<(int_ppc_spe_evstdh v2i32:$v, SPEAddr8:$dst), (EVSTDH $v, SPEAddr8:$dst)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(int_ppc_spe_evstdh v2i32:$v, ForceXForm:$dst), (EVSTDHX $v, ForceXForm:$dst)>;
let AddedComplexity = 10 in
// Defines an e200 instruction pattern for this target.
def : Pat<(int_ppc_spe_evstdw v2i32:$v, SPEAddr8:$dst), (EVSTDW $v, SPEAddr8:$dst)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(int_ppc_spe_evstdw v2i32:$v, ForceXForm:$dst), (EVSTDWX $v, ForceXForm:$dst)>;
let AddedComplexity = 10 in
// Defines an e200 instruction pattern for this target.
def : Pat<(int_ppc_spe_evstwhe v2i32:$v, SPEAddr4:$dst), (EVSTWHE $v, SPEAddr4:$dst)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(int_ppc_spe_evstwhe v2i32:$v, ForceXForm:$dst), (EVSTWHEX $v, ForceXForm:$dst)>;
let AddedComplexity = 10 in
// Defines an e200 instruction pattern for this target.
def : Pat<(int_ppc_spe_evstwho v2i32:$v, SPEAddr4:$dst), (EVSTWHO $v, SPEAddr4:$dst)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(int_ppc_spe_evstwho v2i32:$v, ForceXForm:$dst), (EVSTWHOX $v, ForceXForm:$dst)>;
let AddedComplexity = 10 in
// Defines an e200 instruction pattern for this target.
def : Pat<(int_ppc_spe_evstwwe v2i32:$v, SPEAddr4:$dst), (EVSTWWE $v, SPEAddr4:$dst)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(int_ppc_spe_evstwwe v2i32:$v, ForceXForm:$dst), (EVSTWWEX $v, ForceXForm:$dst)>;
let AddedComplexity = 10 in
// Defines an e200 instruction pattern for this target.
def : Pat<(int_ppc_spe_evstwwo v2i32:$v, SPEAddr4:$dst), (EVSTWWO $v, SPEAddr4:$dst)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(int_ppc_spe_evstwwo v2i32:$v, ForceXForm:$dst), (EVSTWWOX $v, ForceXForm:$dst)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evsubfsmiaaw v2i32:$a)), (EVSUBFSMIAAW $a)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evsubfssiaaw v2i32:$a)), (EVSUBFSSIAAW $a)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evsubfumiaaw v2i32:$a)), (EVSUBFUMIAAW $a)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evsubfusiaaw v2i32:$a)), (EVSUBFUSIAAW $a)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evsubfw v2i32:$a, v2i32:$b)), (EVSUBFW $a, $b)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evsubifw v2i32:$a, SPEu5timm:$imm)), (EVSUBIFW SPEu5timm:$imm, $a)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evxor v2i32:$a, v2i32:$b)), (EVXOR $a, $b)>;
}
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_circinc v2i32:$a, v2i32:$b)), (CIRCINC $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evabsb v2i32:$a)), (EVABSB $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evabsbs v2i32:$a)), (EVABSBS $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evabsd v2i32:$a)), (EVABSD $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evabsdifsb v2i32:$a, v2i32:$b)), (EVABSDIFSB $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evabsdifsh v2i32:$a, v2i32:$b)), (EVABSDIFSH $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evabsdifsw v2i32:$a, v2i32:$b)), (EVABSDIFSW $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evabsdifub v2i32:$a, v2i32:$b)), (EVABSDIFUB $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evabsdifuh v2i32:$a, v2i32:$b)), (EVABSDIFUH $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evabsdifuw v2i32:$a, v2i32:$b)), (EVABSDIFUW $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evabsds v2i32:$a)), (EVABSDS $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evabsh v2i32:$a)), (EVABSH $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evabshs v2i32:$a)), (EVABSHS $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evabss v2i32:$a)), (EVABSS $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evadd2subf2h v2i32:$a, v2i32:$b)), (EVADD2SUBF2H $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evadd2subf2hss v2i32:$a, v2i32:$b)), (EVADD2SUBF2HSS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evaddb v2i32:$a, v2i32:$b)), (EVADDB $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evaddbss v2i32:$a, v2i32:$b)), (EVADDBSS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evaddbus v2i32:$a, v2i32:$b)), (EVADDBUS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evaddd v2i32:$a, v2i32:$b)), (EVADDD $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evadddss v2i32:$a, v2i32:$b)), (EVADDDSS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evadddus v2i32:$a, v2i32:$b)), (EVADDDUS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evaddh v2i32:$a, v2i32:$b)), (EVADDH $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evaddhhisw v2i32:$a, v2i32:$b)), (EVADDHHISW $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evaddhhiuw v2i32:$a, v2i32:$b)), (EVADDHHIUW $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evaddhlosw v2i32:$a, v2i32:$b)), (EVADDHLOSW $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evaddhlouw v2i32:$a, v2i32:$b)), (EVADDHLOUW $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evaddhss v2i32:$a, v2i32:$b)), (EVADDHSS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evaddhus v2i32:$a, v2i32:$b)), (EVADDHUS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evaddhx v2i32:$a, v2i32:$b)), (EVADDHX $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evaddhxss v2i32:$a, v2i32:$b)), (EVADDHXSS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evaddhxus v2i32:$a, v2i32:$b)), (EVADDHXUS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evaddib v2i32:$a, SPEu5timm:$imm)), (EVADDIB $a, SPEu5timm:$imm)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evaddih v2i32:$a, SPEu5timm:$imm)), (EVADDIH $a, SPEu5timm:$imm)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evaddsmiaa v2i32:$a)), (EVADDSMIAA $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evaddssiaa v2i32:$a)), (EVADDSSIAA $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evaddsubfh v2i32:$a, v2i32:$b)), (EVADDSUBFH $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evaddsubfhss v2i32:$a, v2i32:$b)), (EVADDSUBFHSS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evaddsubfhx v2i32:$a, v2i32:$b)), (EVADDSUBFHX $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evaddsubfhxss v2i32:$a, v2i32:$b)), (EVADDSUBFHXSS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evaddsubfw v2i32:$a, v2i32:$b)), (EVADDSUBFW $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evaddsubfwss v2i32:$a, v2i32:$b)), (EVADDSUBFWSS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evaddsubfwx v2i32:$a, v2i32:$b)), (EVADDSUBFWX $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evaddsubfwxss v2i32:$a, v2i32:$b)), (EVADDSUBFWXSS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evaddusiaa v2i32:$a)), (EVADDUSIAA $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evaddwegsf v2i32:$a, v2i32:$b)), (EVADDWEGSF $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evaddwegsi v2i32:$a, v2i32:$b)), (EVADDWEGSI $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evaddwogsf v2i32:$a, v2i32:$b)), (EVADDWOGSF $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evaddwogsi v2i32:$a, v2i32:$b)), (EVADDWOGSI $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evaddwss v2i32:$a, v2i32:$b)), (EVADDWSS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evaddwus v2i32:$a, v2i32:$b)), (EVADDWUS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evaddwx v2i32:$a, v2i32:$b)), (EVADDWX $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evaddwxss v2i32:$a, v2i32:$b)), (EVADDWXSS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evaddwxus v2i32:$a, v2i32:$b)), (EVADDWXUS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evavgbs v2i32:$a, v2i32:$b)), (EVAVGBS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evavgbsr v2i32:$a, v2i32:$b)), (EVAVGBSR $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evavgbu v2i32:$a, v2i32:$b)), (EVAVGBU $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evavgbur v2i32:$a, v2i32:$b)), (EVAVGBUR $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evavgds v2i32:$a, v2i32:$b)), (EVAVGDS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evavgdsr v2i32:$a, v2i32:$b)), (EVAVGDSR $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evavgdu v2i32:$a, v2i32:$b)), (EVAVGDU $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evavgdur v2i32:$a, v2i32:$b)), (EVAVGDUR $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evavghs v2i32:$a, v2i32:$b)), (EVAVGHS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evavghsr v2i32:$a, v2i32:$b)), (EVAVGHSR $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evavghu v2i32:$a, v2i32:$b)), (EVAVGHU $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evavghur v2i32:$a, v2i32:$b)), (EVAVGHUR $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evavgws v2i32:$a, v2i32:$b)), (EVAVGWS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evavgwsr v2i32:$a, v2i32:$b)), (EVAVGWSR $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evavgwu v2i32:$a, v2i32:$b)), (EVAVGWU $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evavgwur v2i32:$a, v2i32:$b)), (EVAVGWUR $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evclrbe v2i32:$a, SPEu4timm:$b)), (EVCLRBE $a, SPEu4timm:$b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evclrbo v2i32:$a, SPEu4timm:$b)), (EVCLRBO $a, SPEu4timm:$b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evclrh v2i32:$a, SPEu4timm:$b)), (EVCLRH $a, SPEu4timm:$b)>;
let Predicates = [HasSPE, UseCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evcmpeq SPEpred_all, v2i32:$a, v2i32:$b)),
          (ISEL (LI 1), (LI 0), (EXTRACT_SUBREG (EVCMPEQ $a, $b), sub_un))>;
let Predicates = [HasSPE, NoCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evcmpeq SPEpred_all, v2i32:$a, v2i32:$b)),
          (SPE_CRBIT (EVCMPEQ $a, $b), 3)>;
let Predicates = [HasSPE, UseCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evcmpeq SPEpred_any, v2i32:$a, v2i32:$b)),
          (ISEL (LI 1), (LI 0), (EXTRACT_SUBREG (EVCMPEQ $a, $b), sub_eq))>;
let Predicates = [HasSPE, NoCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evcmpeq SPEpred_any, v2i32:$a, v2i32:$b)),
          (SPE_CRBIT (EVCMPEQ $a, $b), 2)>;
let Predicates = [HasSPE, UseCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evcmpeq SPEpred_upper, v2i32:$a, v2i32:$b)),
          (ISEL (LI 1), (LI 0), (EXTRACT_SUBREG (EVCMPEQ $a, $b), sub_lt))>;
let Predicates = [HasSPE, NoCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evcmpeq SPEpred_upper, v2i32:$a, v2i32:$b)),
          (SPE_CRBIT (EVCMPEQ $a, $b), 0)>;
let Predicates = [HasSPE, UseCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evcmpeq SPEpred_lower, v2i32:$a, v2i32:$b)),
          (ISEL (LI 1), (LI 0), (EXTRACT_SUBREG (EVCMPEQ $a, $b), sub_gt))>;
let Predicates = [HasSPE, NoCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evcmpeq SPEpred_lower, v2i32:$a, v2i32:$b)),
          (SPE_CRBIT (EVCMPEQ $a, $b), 1)>;
let Predicates = [HasSPE, UseCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evcmpgts SPEpred_all, v2i32:$a, v2i32:$b)),
          (ISEL (LI 1), (LI 0), (EXTRACT_SUBREG (EVCMPGTS $a, $b), sub_un))>;
let Predicates = [HasSPE, NoCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evcmpgts SPEpred_all, v2i32:$a, v2i32:$b)),
          (SPE_CRBIT (EVCMPGTS $a, $b), 3)>;
let Predicates = [HasSPE, UseCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evcmpgts SPEpred_any, v2i32:$a, v2i32:$b)),
          (ISEL (LI 1), (LI 0), (EXTRACT_SUBREG (EVCMPGTS $a, $b), sub_eq))>;
let Predicates = [HasSPE, NoCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evcmpgts SPEpred_any, v2i32:$a, v2i32:$b)),
          (SPE_CRBIT (EVCMPGTS $a, $b), 2)>;
let Predicates = [HasSPE, UseCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evcmpgts SPEpred_upper, v2i32:$a, v2i32:$b)),
          (ISEL (LI 1), (LI 0), (EXTRACT_SUBREG (EVCMPGTS $a, $b), sub_lt))>;
let Predicates = [HasSPE, NoCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evcmpgts SPEpred_upper, v2i32:$a, v2i32:$b)),
          (SPE_CRBIT (EVCMPGTS $a, $b), 0)>;
let Predicates = [HasSPE, UseCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evcmpgts SPEpred_lower, v2i32:$a, v2i32:$b)),
          (ISEL (LI 1), (LI 0), (EXTRACT_SUBREG (EVCMPGTS $a, $b), sub_gt))>;
let Predicates = [HasSPE, NoCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evcmpgts SPEpred_lower, v2i32:$a, v2i32:$b)),
          (SPE_CRBIT (EVCMPGTS $a, $b), 1)>;
let Predicates = [HasSPE, UseCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evcmpgtu SPEpred_all, v2i32:$a, v2i32:$b)),
          (ISEL (LI 1), (LI 0), (EXTRACT_SUBREG (EVCMPGTU $a, $b), sub_un))>;
let Predicates = [HasSPE, NoCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evcmpgtu SPEpred_all, v2i32:$a, v2i32:$b)),
          (SPE_CRBIT (EVCMPGTU $a, $b), 3)>;
let Predicates = [HasSPE, UseCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evcmpgtu SPEpred_any, v2i32:$a, v2i32:$b)),
          (ISEL (LI 1), (LI 0), (EXTRACT_SUBREG (EVCMPGTU $a, $b), sub_eq))>;
let Predicates = [HasSPE, NoCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evcmpgtu SPEpred_any, v2i32:$a, v2i32:$b)),
          (SPE_CRBIT (EVCMPGTU $a, $b), 2)>;
let Predicates = [HasSPE, UseCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evcmpgtu SPEpred_upper, v2i32:$a, v2i32:$b)),
          (ISEL (LI 1), (LI 0), (EXTRACT_SUBREG (EVCMPGTU $a, $b), sub_lt))>;
let Predicates = [HasSPE, NoCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evcmpgtu SPEpred_upper, v2i32:$a, v2i32:$b)),
          (SPE_CRBIT (EVCMPGTU $a, $b), 0)>;
let Predicates = [HasSPE, UseCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evcmpgtu SPEpred_lower, v2i32:$a, v2i32:$b)),
          (ISEL (LI 1), (LI 0), (EXTRACT_SUBREG (EVCMPGTU $a, $b), sub_gt))>;
let Predicates = [HasSPE, NoCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evcmpgtu SPEpred_lower, v2i32:$a, v2i32:$b)),
          (SPE_CRBIT (EVCMPGTU $a, $b), 1)>;
let Predicates = [HasSPE, UseCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evcmplts SPEpred_all, v2i32:$a, v2i32:$b)),
          (ISEL (LI 1), (LI 0), (EXTRACT_SUBREG (EVCMPLTS $a, $b), sub_un))>;
let Predicates = [HasSPE, NoCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evcmplts SPEpred_all, v2i32:$a, v2i32:$b)),
          (SPE_CRBIT (EVCMPLTS $a, $b), 3)>;
let Predicates = [HasSPE, UseCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evcmplts SPEpred_any, v2i32:$a, v2i32:$b)),
          (ISEL (LI 1), (LI 0), (EXTRACT_SUBREG (EVCMPLTS $a, $b), sub_eq))>;
let Predicates = [HasSPE, NoCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evcmplts SPEpred_any, v2i32:$a, v2i32:$b)),
          (SPE_CRBIT (EVCMPLTS $a, $b), 2)>;
let Predicates = [HasSPE, UseCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evcmplts SPEpred_upper, v2i32:$a, v2i32:$b)),
          (ISEL (LI 1), (LI 0), (EXTRACT_SUBREG (EVCMPLTS $a, $b), sub_lt))>;
let Predicates = [HasSPE, NoCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evcmplts SPEpred_upper, v2i32:$a, v2i32:$b)),
          (SPE_CRBIT (EVCMPLTS $a, $b), 0)>;
let Predicates = [HasSPE, UseCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evcmplts SPEpred_lower, v2i32:$a, v2i32:$b)),
          (ISEL (LI 1), (LI 0), (EXTRACT_SUBREG (EVCMPLTS $a, $b), sub_gt))>;
let Predicates = [HasSPE, NoCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evcmplts SPEpred_lower, v2i32:$a, v2i32:$b)),
          (SPE_CRBIT (EVCMPLTS $a, $b), 1)>;
let Predicates = [HasSPE, UseCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evcmpltu SPEpred_all, v2i32:$a, v2i32:$b)),
          (ISEL (LI 1), (LI 0), (EXTRACT_SUBREG (EVCMPLTU $a, $b), sub_un))>;
let Predicates = [HasSPE, NoCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evcmpltu SPEpred_all, v2i32:$a, v2i32:$b)),
          (SPE_CRBIT (EVCMPLTU $a, $b), 3)>;
let Predicates = [HasSPE, UseCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evcmpltu SPEpred_any, v2i32:$a, v2i32:$b)),
          (ISEL (LI 1), (LI 0), (EXTRACT_SUBREG (EVCMPLTU $a, $b), sub_eq))>;
let Predicates = [HasSPE, NoCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evcmpltu SPEpred_any, v2i32:$a, v2i32:$b)),
          (SPE_CRBIT (EVCMPLTU $a, $b), 2)>;
let Predicates = [HasSPE, UseCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evcmpltu SPEpred_upper, v2i32:$a, v2i32:$b)),
          (ISEL (LI 1), (LI 0), (EXTRACT_SUBREG (EVCMPLTU $a, $b), sub_lt))>;
let Predicates = [HasSPE, NoCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evcmpltu SPEpred_upper, v2i32:$a, v2i32:$b)),
          (SPE_CRBIT (EVCMPLTU $a, $b), 0)>;
let Predicates = [HasSPE, UseCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evcmpltu SPEpred_lower, v2i32:$a, v2i32:$b)),
          (ISEL (LI 1), (LI 0), (EXTRACT_SUBREG (EVCMPLTU $a, $b), sub_gt))>;
let Predicates = [HasSPE, NoCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evcmpltu SPEpred_lower, v2i32:$a, v2i32:$b)),
          (SPE_CRBIT (EVCMPLTU $a, $b), 1)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evcntlsh v2i32:$a)), (EVCNTLSH $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evcntlzh v2i32:$a)), (EVCNTLZH $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdiff2his v2i32:$a)), (EVDIFF2HIS $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdiff2hisa v2i32:$a)), (EVDIFF2HISA $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdiff2hisaaw v2i32:$a)), (EVDIFF2HISAAW $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdivs v2i32:$a, v2i32:$b)), (EVDIVS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdivu v2i32:$a, v2i32:$b)), (EVDIVU $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdivwsf v2i32:$a, v2i32:$b)), (EVDIVWSF $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdivwuf v2i32:$a, v2i32:$b)), (EVDIVWUF $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdlveb v2i32:$a, v2i32:$b)), (EVDLVEB $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdlveh v2i32:$a, v2i32:$b)), (EVDLVEH $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdlveob v2i32:$a, v2i32:$b)), (EVDLVEOB $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdlveoh v2i32:$a, v2i32:$b)), (EVDLVEOH $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdlvob v2i32:$a, v2i32:$b)), (EVDLVOB $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdlvoeb v2i32:$a, v2i32:$b)), (EVDLVOEB $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdlvoeh v2i32:$a, v2i32:$b)), (EVDLVOEH $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdlvoh v2i32:$a, v2i32:$b)), (EVDLVOH $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotp4hgasmf v2i32:$a, v2i32:$b)), (EVDOTP4HGASMF $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotp4hgasmfa v2i32:$a, v2i32:$b)), (EVDOTP4HGASMFA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotp4hgasmfaa v2i32:$a, v2i32:$b)), (EVDOTP4HGASMFAA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotp4hgasmfaa3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVDOTP4HGASMFAA3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotp4hgasmi v2i32:$a, v2i32:$b)), (EVDOTP4HGASMI $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotp4hgasmia v2i32:$a, v2i32:$b)), (EVDOTP4HGASMIA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotp4hgasmiaa v2i32:$a, v2i32:$b)), (EVDOTP4HGASMIAA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotp4hgasmiaa3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVDOTP4HGASMIAA3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotp4hgasumi v2i32:$a, v2i32:$b)), (EVDOTP4HGASUMI $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotp4hgasumia v2i32:$a, v2i32:$b)), (EVDOTP4HGASUMIA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotp4hgasumiaa v2i32:$a, v2i32:$b)), (EVDOTP4HGASUMIAA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotp4hgasumiaa3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVDOTP4HGASUMIAA3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotp4hgaumi v2i32:$a, v2i32:$b)), (EVDOTP4HGAUMI $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotp4hgaumia v2i32:$a, v2i32:$b)), (EVDOTP4HGAUMIA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotp4hgaumiaa v2i32:$a, v2i32:$b)), (EVDOTP4HGAUMIAA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotp4hgaumiaa3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVDOTP4HGAUMIAA3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotp4hgssmf v2i32:$a, v2i32:$b)), (EVDOTP4HGSSMF $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotp4hgssmfa v2i32:$a, v2i32:$b)), (EVDOTP4HGSSMFA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotp4hgssmfaa v2i32:$a, v2i32:$b)), (EVDOTP4HGSSMFAA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotp4hgssmfaa3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVDOTP4HGSSMFAA3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotp4hgssmi v2i32:$a, v2i32:$b)), (EVDOTP4HGSSMI $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotp4hgssmia v2i32:$a, v2i32:$b)), (EVDOTP4HGSSMIA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotp4hgssmiaa v2i32:$a, v2i32:$b)), (EVDOTP4HGSSMIAA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotp4hgssmiaa3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVDOTP4HGSSMIAA3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotp4hxgasmf v2i32:$a, v2i32:$b)), (EVDOTP4HXGASMF $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotp4hxgasmfa v2i32:$a, v2i32:$b)), (EVDOTP4HXGASMFA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotp4hxgasmfaa v2i32:$a, v2i32:$b)), (EVDOTP4HXGASMFAA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotp4hxgasmfaa3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVDOTP4HXGASMFAA3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotp4hxgasmi v2i32:$a, v2i32:$b)), (EVDOTP4HXGASMI $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotp4hxgasmia v2i32:$a, v2i32:$b)), (EVDOTP4HXGASMIA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotp4hxgasmiaa v2i32:$a, v2i32:$b)), (EVDOTP4HXGASMIAA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotp4hxgasmiaa3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVDOTP4HXGASMIAA3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotp4hxgssmf v2i32:$a, v2i32:$b)), (EVDOTP4HXGSSMF $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotp4hxgssmfa v2i32:$a, v2i32:$b)), (EVDOTP4HXGSSMFA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotp4hxgssmfaa v2i32:$a, v2i32:$b)), (EVDOTP4HXGSSMFAA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotp4hxgssmfaa3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVDOTP4HXGSSMFAA3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotp4hxgssmi v2i32:$a, v2i32:$b)), (EVDOTP4HXGSSMI $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotp4hxgssmia v2i32:$a, v2i32:$b)), (EVDOTP4HXGSSMIA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotp4hxgssmiaa v2i32:$a, v2i32:$b)), (EVDOTP4HXGSSMIAA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotp4hxgssmiaa3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVDOTP4HXGSSMIAA3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpbasmi v2i32:$a, v2i32:$b)), (EVDOTPBASMI $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpbasmia v2i32:$a, v2i32:$b)), (EVDOTPBASMIA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpbasmiaaw v2i32:$a, v2i32:$b)), (EVDOTPBASMIAAW $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpbasmiaaw3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVDOTPBASMIAAW3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpbasumi v2i32:$a, v2i32:$b)), (EVDOTPBASUMI $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpbasumia v2i32:$a, v2i32:$b)), (EVDOTPBASUMIA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpbasumiaaw v2i32:$a, v2i32:$b)), (EVDOTPBASUMIAAW $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpbasumiaaw3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVDOTPBASUMIAAW3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpbaumi v2i32:$a, v2i32:$b)), (EVDOTPBAUMI $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpbaumia v2i32:$a, v2i32:$b)), (EVDOTPBAUMIA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpbaumiaaw v2i32:$a, v2i32:$b)), (EVDOTPBAUMIAAW $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpbaumiaaw3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVDOTPBAUMIAAW3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphasmi v2i32:$a, v2i32:$b)), (EVDOTPHASMI $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphasmia v2i32:$a, v2i32:$b)), (EVDOTPHASMIA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphasmiaaw v2i32:$a, v2i32:$b)), (EVDOTPHASMIAAW $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphasmiaaw3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVDOTPHASMIAAW3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphassf v2i32:$a, v2i32:$b)), (EVDOTPHASSF $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphassfa v2i32:$a, v2i32:$b)), (EVDOTPHASSFA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphassfaaw v2i32:$a, v2i32:$b)), (EVDOTPHASSFAAW $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphassfaaw3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVDOTPHASSFAAW3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphassfr v2i32:$a, v2i32:$b)), (EVDOTPHASSFR $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphassfra v2i32:$a, v2i32:$b)), (EVDOTPHASSFRA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphassfraaw v2i32:$a, v2i32:$b)), (EVDOTPHASSFRAAW $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphassfraaw3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVDOTPHASSFRAAW3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphassi v2i32:$a, v2i32:$b)), (EVDOTPHASSI $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphassia v2i32:$a, v2i32:$b)), (EVDOTPHASSIA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphassiaaw v2i32:$a, v2i32:$b)), (EVDOTPHASSIAAW $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphassiaaw3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVDOTPHASSIAAW3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphasumi v2i32:$a, v2i32:$b)), (EVDOTPHASUMI $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphasumia v2i32:$a, v2i32:$b)), (EVDOTPHASUMIA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphasumiaaw v2i32:$a, v2i32:$b)), (EVDOTPHASUMIAAW $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphasumiaaw3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVDOTPHASUMIAAW3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphasusi v2i32:$a, v2i32:$b)), (EVDOTPHASUSI $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphasusia v2i32:$a, v2i32:$b)), (EVDOTPHASUSIA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphasusiaaw v2i32:$a, v2i32:$b)), (EVDOTPHASUSIAAW $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphasusiaaw3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVDOTPHASUSIAAW3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphaumi v2i32:$a, v2i32:$b)), (EVDOTPHAUMI $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphaumia v2i32:$a, v2i32:$b)), (EVDOTPHAUMIA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphaumiaaw v2i32:$a, v2i32:$b)), (EVDOTPHAUMIAAW $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphaumiaaw3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVDOTPHAUMIAAW3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphausi v2i32:$a, v2i32:$b)), (EVDOTPHAUSI $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphausia v2i32:$a, v2i32:$b)), (EVDOTPHAUSIA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphausiaaw v2i32:$a, v2i32:$b)), (EVDOTPHAUSIAAW $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphausiaaw3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVDOTPHAUSIAAW3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphihcsmi v2i32:$a, v2i32:$b)), (EVDOTPHIHCSMI $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphihcsmia v2i32:$a, v2i32:$b)), (EVDOTPHIHCSMIA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphihcsmiaaw v2i32:$a, v2i32:$b)), (EVDOTPHIHCSMIAAW $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphihcsmiaaw3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVDOTPHIHCSMIAAW3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphihcssf v2i32:$a, v2i32:$b)), (EVDOTPHIHCSSF $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphihcssfa v2i32:$a, v2i32:$b)), (EVDOTPHIHCSSFA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphihcssfaaw v2i32:$a, v2i32:$b)), (EVDOTPHIHCSSFAAW $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphihcssfaaw3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVDOTPHIHCSSFAAW3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphihcssfr v2i32:$a, v2i32:$b)), (EVDOTPHIHCSSFR $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphihcssfra v2i32:$a, v2i32:$b)), (EVDOTPHIHCSSFRA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphihcssfraaw v2i32:$a, v2i32:$b)), (EVDOTPHIHCSSFRAAW $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphihcssfraaw3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVDOTPHIHCSSFRAAW3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphihcssi v2i32:$a, v2i32:$b)), (EVDOTPHIHCSSI $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphihcssia v2i32:$a, v2i32:$b)), (EVDOTPHIHCSSIA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphihcssiaaw v2i32:$a, v2i32:$b)), (EVDOTPHIHCSSIAAW $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphihcssiaaw3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVDOTPHIHCSSIAAW3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphssmi v2i32:$a, v2i32:$b)), (EVDOTPHSSMI $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphssmia v2i32:$a, v2i32:$b)), (EVDOTPHSSMIA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphssmiaaw v2i32:$a, v2i32:$b)), (EVDOTPHSSMIAAW $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphssmiaaw3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVDOTPHSSMIAAW3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphsssf v2i32:$a, v2i32:$b)), (EVDOTPHSSSF $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphsssfa v2i32:$a, v2i32:$b)), (EVDOTPHSSSFA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphsssfaaw v2i32:$a, v2i32:$b)), (EVDOTPHSSSFAAW $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphsssfaaw3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVDOTPHSSSFAAW3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphsssfr v2i32:$a, v2i32:$b)), (EVDOTPHSSSFR $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphsssfra v2i32:$a, v2i32:$b)), (EVDOTPHSSSFRA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphsssfraaw v2i32:$a, v2i32:$b)), (EVDOTPHSSSFRAAW $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphsssfraaw3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVDOTPHSSSFRAAW3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphsssiaaw v2i32:$a, v2i32:$b)), (EVDOTPHSSSIAAW $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotphsssiaaw3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVDOTPHSSSIAAW3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotplohcsmi v2i32:$a, v2i32:$b)), (EVDOTPLOHCSMI $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotplohcsmia v2i32:$a, v2i32:$b)), (EVDOTPLOHCSMIA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotplohcsmiaaw v2i32:$a, v2i32:$b)), (EVDOTPLOHCSMIAAW $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotplohcsmiaaw3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVDOTPLOHCSMIAAW3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotplohcssf v2i32:$a, v2i32:$b)), (EVDOTPLOHCSSF $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotplohcssfa v2i32:$a, v2i32:$b)), (EVDOTPLOHCSSFA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotplohcssfaaw v2i32:$a, v2i32:$b)), (EVDOTPLOHCSSFAAW $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotplohcssfaaw3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVDOTPLOHCSSFAAW3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotplohcssfr v2i32:$a, v2i32:$b)), (EVDOTPLOHCSSFR $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotplohcssfra v2i32:$a, v2i32:$b)), (EVDOTPLOHCSSFRA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotplohcssfraaw v2i32:$a, v2i32:$b)), (EVDOTPLOHCSSFRAAW $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotplohcssfraaw3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVDOTPLOHCSSFRAAW3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotplohcssi v2i32:$a, v2i32:$b)), (EVDOTPLOHCSSI $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotplohcssia v2i32:$a, v2i32:$b)), (EVDOTPLOHCSSIA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotplohcssiaaw v2i32:$a, v2i32:$b)), (EVDOTPLOHCSSIAAW $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotplohcssiaaw3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVDOTPLOHCSSIAAW3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwasmi v2i32:$a, v2i32:$b)), (EVDOTPWASMI $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwasmia v2i32:$a, v2i32:$b)), (EVDOTPWASMIA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwasmiaa v2i32:$a, v2i32:$b)), (EVDOTPWASMIAA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwasmiaa3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVDOTPWASMIAA3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwassi v2i32:$a, v2i32:$b)), (EVDOTPWASSI $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwassia v2i32:$a, v2i32:$b)), (EVDOTPWASSIA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwassiaa v2i32:$a, v2i32:$b)), (EVDOTPWASSIAA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwassiaa3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVDOTPWASSIAA3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwasumi v2i32:$a, v2i32:$b)), (EVDOTPWASUMI $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwasumia v2i32:$a, v2i32:$b)), (EVDOTPWASUMIA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwasumiaa v2i32:$a, v2i32:$b)), (EVDOTPWASUMIAA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwasumiaa3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVDOTPWASUMIAA3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwasusi v2i32:$a, v2i32:$b)), (EVDOTPWASUSI $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwasusia v2i32:$a, v2i32:$b)), (EVDOTPWASUSIA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwasusiaa v2i32:$a, v2i32:$b)), (EVDOTPWASUSIAA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwasusiaa3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVDOTPWASUSIAA3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwaumi v2i32:$a, v2i32:$b)), (EVDOTPWAUMI $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwaumia v2i32:$a, v2i32:$b)), (EVDOTPWAUMIA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwaumiaa v2i32:$a, v2i32:$b)), (EVDOTPWAUMIAA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwaumiaa3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVDOTPWAUMIAA3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwausi v2i32:$a, v2i32:$b)), (EVDOTPWAUSI $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwausia v2i32:$a, v2i32:$b)), (EVDOTPWAUSIA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwausiaa v2i32:$a, v2i32:$b)), (EVDOTPWAUSIAA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwausiaa3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVDOTPWAUSIAA3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwcsmi v2i32:$a, v2i32:$b)), (EVDOTPWCSMI $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwcsmia v2i32:$a, v2i32:$b)), (EVDOTPWCSMIA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwcsmiaaw v2i32:$a, v2i32:$b)), (EVDOTPWCSMIAAW $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwcsmiaaw3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVDOTPWCSMIAAW3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwcssf v2i32:$a, v2i32:$b)), (EVDOTPWCSSF $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwcssfa v2i32:$a, v2i32:$b)), (EVDOTPWCSSFA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwcssfaaw v2i32:$a, v2i32:$b)), (EVDOTPWCSSFAAW $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwcssfaaw3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVDOTPWCSSFAAW3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwcssfr v2i32:$a, v2i32:$b)), (EVDOTPWCSSFR $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwcssfra v2i32:$a, v2i32:$b)), (EVDOTPWCSSFRA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwcssfraaw v2i32:$a, v2i32:$b)), (EVDOTPWCSSFRAAW $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwcssfraaw3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVDOTPWCSSFRAAW3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwcssi v2i32:$a, v2i32:$b)), (EVDOTPWCSSI $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwcssia v2i32:$a, v2i32:$b)), (EVDOTPWCSSIA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwcssiaaw v2i32:$a, v2i32:$b)), (EVDOTPWCSSIAAW $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwcssiaaw3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVDOTPWCSSIAAW3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwgasmf v2i32:$a, v2i32:$b)), (EVDOTPWGASMF $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwgasmfa v2i32:$a, v2i32:$b)), (EVDOTPWGASMFA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwgasmfaa v2i32:$a, v2i32:$b)), (EVDOTPWGASMFAA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwgasmfaa3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVDOTPWGASMFAA3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwgasmfr v2i32:$a, v2i32:$b)), (EVDOTPWGASMFR $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwgasmfra v2i32:$a, v2i32:$b)), (EVDOTPWGASMFRA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwgasmfraa v2i32:$a, v2i32:$b)), (EVDOTPWGASMFRAA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwgasmfraa3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVDOTPWGASMFRAA3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwgssmf v2i32:$a, v2i32:$b)), (EVDOTPWGSSMF $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwgssmfa v2i32:$a, v2i32:$b)), (EVDOTPWGSSMFA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwgssmfaa v2i32:$a, v2i32:$b)), (EVDOTPWGSSMFAA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwgssmfaa3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVDOTPWGSSMFAA3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwgssmfr v2i32:$a, v2i32:$b)), (EVDOTPWGSSMFR $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwgssmfra v2i32:$a, v2i32:$b)), (EVDOTPWGSSMFRA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwgssmfraa v2i32:$a, v2i32:$b)), (EVDOTPWGSSMFRAA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwgssmfraa3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVDOTPWGSSMFRAA3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwssmi v2i32:$a, v2i32:$b)), (EVDOTPWSSMI $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwssmia v2i32:$a, v2i32:$b)), (EVDOTPWSSMIA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwssmiaa v2i32:$a, v2i32:$b)), (EVDOTPWSSMIAA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwssmiaa3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVDOTPWSSMIAA3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwsssiaa v2i32:$a, v2i32:$b)), (EVDOTPWSSSIAA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwsssiaa3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVDOTPWSSSIAA3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwxgasmf v2i32:$a, v2i32:$b)), (EVDOTPWXGASMF $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwxgasmfa v2i32:$a, v2i32:$b)), (EVDOTPWXGASMFA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwxgasmfaa v2i32:$a, v2i32:$b)), (EVDOTPWXGASMFAA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwxgasmfaa3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVDOTPWXGASMFAA3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwxgasmfr v2i32:$a, v2i32:$b)), (EVDOTPWXGASMFR $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwxgasmfra v2i32:$a, v2i32:$b)), (EVDOTPWXGASMFRA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwxgasmfraa v2i32:$a, v2i32:$b)), (EVDOTPWXGASMFRAA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwxgasmfraa3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVDOTPWXGASMFRAA3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwxgssmf v2i32:$a, v2i32:$b)), (EVDOTPWXGSSMF $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwxgssmfa v2i32:$a, v2i32:$b)), (EVDOTPWXGSSMFA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwxgssmfaa v2i32:$a, v2i32:$b)), (EVDOTPWXGSSMFAA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwxgssmfaa3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVDOTPWXGSSMFAA3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwxgssmfr v2i32:$a, v2i32:$b)), (EVDOTPWXGSSMFR $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwxgssmfra v2i32:$a, v2i32:$b)), (EVDOTPWXGSSMFRA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwxgssmfraa v2i32:$a, v2i32:$b)), (EVDOTPWXGSSMFRAA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evdotpwxgssmfraa3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVDOTPWXGSSMFRAA3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evextsbh v2i32:$a)), (EVEXTSBH $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evextsw v2i32:$a)), (EVEXTSW $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evextzb v2i32:$a)), (EVEXTZB $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasEFPU2] in def : Pat<(v2i32 (int_ppc_spe_evfsaddsub v2i32:$a, v2i32:$b)), (EVFSADDSUB $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasEFPU2] in def : Pat<(v2i32 (int_ppc_spe_evfsaddsubx v2i32:$a, v2i32:$b)), (EVFSADDSUBX $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasEFPU2] in def : Pat<(v2i32 (int_ppc_spe_evfsaddx v2i32:$a, v2i32:$b)), (EVFSADDX $a, $b)>;
let Predicates = [HasSPE, UseCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evfscmpeq SPEpred_all, v2i32:$a, v2i32:$b)),
          (ISEL (LI 1), (LI 0), (EXTRACT_SUBREG (EVFSCMPEQ $a, $b), sub_un))>;
let Predicates = [HasSPE, NoCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evfscmpeq SPEpred_all, v2i32:$a, v2i32:$b)),
          (SPE_CRBIT (EVFSCMPEQ $a, $b), 3)>;
let Predicates = [HasSPE, UseCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evfscmpeq SPEpred_any, v2i32:$a, v2i32:$b)),
          (ISEL (LI 1), (LI 0), (EXTRACT_SUBREG (EVFSCMPEQ $a, $b), sub_eq))>;
let Predicates = [HasSPE, NoCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evfscmpeq SPEpred_any, v2i32:$a, v2i32:$b)),
          (SPE_CRBIT (EVFSCMPEQ $a, $b), 2)>;
let Predicates = [HasSPE, UseCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evfscmpeq SPEpred_upper, v2i32:$a, v2i32:$b)),
          (ISEL (LI 1), (LI 0), (EXTRACT_SUBREG (EVFSCMPEQ $a, $b), sub_lt))>;
let Predicates = [HasSPE, NoCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evfscmpeq SPEpred_upper, v2i32:$a, v2i32:$b)),
          (SPE_CRBIT (EVFSCMPEQ $a, $b), 0)>;
let Predicates = [HasSPE, UseCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evfscmpeq SPEpred_lower, v2i32:$a, v2i32:$b)),
          (ISEL (LI 1), (LI 0), (EXTRACT_SUBREG (EVFSCMPEQ $a, $b), sub_gt))>;
let Predicates = [HasSPE, NoCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evfscmpeq SPEpred_lower, v2i32:$a, v2i32:$b)),
          (SPE_CRBIT (EVFSCMPEQ $a, $b), 1)>;
let Predicates = [HasSPE, UseCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evfscmpgt SPEpred_all, v2i32:$a, v2i32:$b)),
          (ISEL (LI 1), (LI 0), (EXTRACT_SUBREG (EVFSCMPGT $a, $b), sub_un))>;
let Predicates = [HasSPE, NoCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evfscmpgt SPEpred_all, v2i32:$a, v2i32:$b)),
          (SPE_CRBIT (EVFSCMPGT $a, $b), 3)>;
let Predicates = [HasSPE, UseCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evfscmpgt SPEpred_any, v2i32:$a, v2i32:$b)),
          (ISEL (LI 1), (LI 0), (EXTRACT_SUBREG (EVFSCMPGT $a, $b), sub_eq))>;
let Predicates = [HasSPE, NoCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evfscmpgt SPEpred_any, v2i32:$a, v2i32:$b)),
          (SPE_CRBIT (EVFSCMPGT $a, $b), 2)>;
let Predicates = [HasSPE, UseCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evfscmpgt SPEpred_upper, v2i32:$a, v2i32:$b)),
          (ISEL (LI 1), (LI 0), (EXTRACT_SUBREG (EVFSCMPGT $a, $b), sub_lt))>;
let Predicates = [HasSPE, NoCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evfscmpgt SPEpred_upper, v2i32:$a, v2i32:$b)),
          (SPE_CRBIT (EVFSCMPGT $a, $b), 0)>;
let Predicates = [HasSPE, UseCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evfscmpgt SPEpred_lower, v2i32:$a, v2i32:$b)),
          (ISEL (LI 1), (LI 0), (EXTRACT_SUBREG (EVFSCMPGT $a, $b), sub_gt))>;
let Predicates = [HasSPE, NoCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evfscmpgt SPEpred_lower, v2i32:$a, v2i32:$b)),
          (SPE_CRBIT (EVFSCMPGT $a, $b), 1)>;
let Predicates = [HasSPE, UseCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evfscmplt SPEpred_all, v2i32:$a, v2i32:$b)),
          (ISEL (LI 1), (LI 0), (EXTRACT_SUBREG (EVFSCMPLT $a, $b), sub_un))>;
let Predicates = [HasSPE, NoCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evfscmplt SPEpred_all, v2i32:$a, v2i32:$b)),
          (SPE_CRBIT (EVFSCMPLT $a, $b), 3)>;
let Predicates = [HasSPE, UseCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evfscmplt SPEpred_any, v2i32:$a, v2i32:$b)),
          (ISEL (LI 1), (LI 0), (EXTRACT_SUBREG (EVFSCMPLT $a, $b), sub_eq))>;
let Predicates = [HasSPE, NoCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evfscmplt SPEpred_any, v2i32:$a, v2i32:$b)),
          (SPE_CRBIT (EVFSCMPLT $a, $b), 2)>;
let Predicates = [HasSPE, UseCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evfscmplt SPEpred_upper, v2i32:$a, v2i32:$b)),
          (ISEL (LI 1), (LI 0), (EXTRACT_SUBREG (EVFSCMPLT $a, $b), sub_lt))>;
let Predicates = [HasSPE, NoCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evfscmplt SPEpred_upper, v2i32:$a, v2i32:$b)),
          (SPE_CRBIT (EVFSCMPLT $a, $b), 0)>;
let Predicates = [HasSPE, UseCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evfscmplt SPEpred_lower, v2i32:$a, v2i32:$b)),
          (ISEL (LI 1), (LI 0), (EXTRACT_SUBREG (EVFSCMPLT $a, $b), sub_gt))>;
let Predicates = [HasSPE, NoCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evfscmplt SPEpred_lower, v2i32:$a, v2i32:$b)),
          (SPE_CRBIT (EVFSCMPLT $a, $b), 1)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasEFPU2] in def : Pat<(v2i32 (int_ppc_spe_evfsdiff v2i32:$a, v2i32:$b)), (EVFSDIFF $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasEFPU2] in def : Pat<(v2i32 (int_ppc_spe_evfsdiffsum v2i32:$a, v2i32:$b)), (EVFSDIFFSUM $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasEFPU2] in def : Pat<(v2i32 (int_ppc_spe_evfsmax v2i32:$a, v2i32:$b)), (EVFSMAX $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasEFPU2] in def : Pat<(v2i32 (int_ppc_spe_evfsmin v2i32:$a, v2i32:$b)), (EVFSMIN $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasEFPU2] in def : Pat<(v2i32 (int_ppc_spe_evfsmule v2i32:$a, v2i32:$b)), (EVFSMULE $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasEFPU2] in def : Pat<(v2i32 (int_ppc_spe_evfsmulo v2i32:$a, v2i32:$b)), (EVFSMULO $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasEFPU2] in def : Pat<(v2i32 (int_ppc_spe_evfsmulx v2i32:$a, v2i32:$b)), (EVFSMULX $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasEFPU2] in def : Pat<(v2i32 (int_ppc_spe_evfssqrt v2i32:$a)), (EVFSSQRT $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasEFPU2] in def : Pat<(v2i32 (int_ppc_spe_evfssubadd v2i32:$a, v2i32:$b)), (EVFSSUBADD $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasEFPU2] in def : Pat<(v2i32 (int_ppc_spe_evfssubaddx v2i32:$a, v2i32:$b)), (EVFSSUBADDX $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasEFPU2] in def : Pat<(v2i32 (int_ppc_spe_evfssubx v2i32:$a, v2i32:$b)), (EVFSSUBX $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasEFPU2] in def : Pat<(v2i32 (int_ppc_spe_evfssum v2i32:$a, v2i32:$b)), (EVFSSUM $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasEFPU2] in def : Pat<(v2i32 (int_ppc_spe_evfssumdiff v2i32:$a, v2i32:$b)), (EVFSSUMDIFF $a, $b)>;
let Predicates = [HasSPE, UseCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evfststeq SPEpred_all, v2i32:$a, v2i32:$b)),
          (ISEL (LI 1), (LI 0), (EXTRACT_SUBREG (EVFSTSTEQ $a, $b), sub_un))>;
let Predicates = [HasSPE, NoCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evfststeq SPEpred_all, v2i32:$a, v2i32:$b)),
          (SPE_CRBIT (EVFSTSTEQ $a, $b), 3)>;
let Predicates = [HasSPE, UseCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evfststeq SPEpred_any, v2i32:$a, v2i32:$b)),
          (ISEL (LI 1), (LI 0), (EXTRACT_SUBREG (EVFSTSTEQ $a, $b), sub_eq))>;
let Predicates = [HasSPE, NoCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evfststeq SPEpred_any, v2i32:$a, v2i32:$b)),
          (SPE_CRBIT (EVFSTSTEQ $a, $b), 2)>;
let Predicates = [HasSPE, UseCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evfststeq SPEpred_upper, v2i32:$a, v2i32:$b)),
          (ISEL (LI 1), (LI 0), (EXTRACT_SUBREG (EVFSTSTEQ $a, $b), sub_lt))>;
let Predicates = [HasSPE, NoCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evfststeq SPEpred_upper, v2i32:$a, v2i32:$b)),
          (SPE_CRBIT (EVFSTSTEQ $a, $b), 0)>;
let Predicates = [HasSPE, UseCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evfststeq SPEpred_lower, v2i32:$a, v2i32:$b)),
          (ISEL (LI 1), (LI 0), (EXTRACT_SUBREG (EVFSTSTEQ $a, $b), sub_gt))>;
let Predicates = [HasSPE, NoCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evfststeq SPEpred_lower, v2i32:$a, v2i32:$b)),
          (SPE_CRBIT (EVFSTSTEQ $a, $b), 1)>;
let Predicates = [HasSPE, UseCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evfststgt SPEpred_all, v2i32:$a, v2i32:$b)),
          (ISEL (LI 1), (LI 0), (EXTRACT_SUBREG (EVFSTSTGT $a, $b), sub_un))>;
let Predicates = [HasSPE, NoCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evfststgt SPEpred_all, v2i32:$a, v2i32:$b)),
          (SPE_CRBIT (EVFSTSTGT $a, $b), 3)>;
let Predicates = [HasSPE, UseCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evfststgt SPEpred_any, v2i32:$a, v2i32:$b)),
          (ISEL (LI 1), (LI 0), (EXTRACT_SUBREG (EVFSTSTGT $a, $b), sub_eq))>;
let Predicates = [HasSPE, NoCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evfststgt SPEpred_any, v2i32:$a, v2i32:$b)),
          (SPE_CRBIT (EVFSTSTGT $a, $b), 2)>;
let Predicates = [HasSPE, UseCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evfststgt SPEpred_upper, v2i32:$a, v2i32:$b)),
          (ISEL (LI 1), (LI 0), (EXTRACT_SUBREG (EVFSTSTGT $a, $b), sub_lt))>;
let Predicates = [HasSPE, NoCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evfststgt SPEpred_upper, v2i32:$a, v2i32:$b)),
          (SPE_CRBIT (EVFSTSTGT $a, $b), 0)>;
let Predicates = [HasSPE, UseCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evfststgt SPEpred_lower, v2i32:$a, v2i32:$b)),
          (ISEL (LI 1), (LI 0), (EXTRACT_SUBREG (EVFSTSTGT $a, $b), sub_gt))>;
let Predicates = [HasSPE, NoCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evfststgt SPEpred_lower, v2i32:$a, v2i32:$b)),
          (SPE_CRBIT (EVFSTSTGT $a, $b), 1)>;
let Predicates = [HasSPE, UseCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evfststlt SPEpred_all, v2i32:$a, v2i32:$b)),
          (ISEL (LI 1), (LI 0), (EXTRACT_SUBREG (EVFSTSTLT $a, $b), sub_un))>;
let Predicates = [HasSPE, NoCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evfststlt SPEpred_all, v2i32:$a, v2i32:$b)),
          (SPE_CRBIT (EVFSTSTLT $a, $b), 3)>;
let Predicates = [HasSPE, UseCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evfststlt SPEpred_any, v2i32:$a, v2i32:$b)),
          (ISEL (LI 1), (LI 0), (EXTRACT_SUBREG (EVFSTSTLT $a, $b), sub_eq))>;
let Predicates = [HasSPE, NoCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evfststlt SPEpred_any, v2i32:$a, v2i32:$b)),
          (SPE_CRBIT (EVFSTSTLT $a, $b), 2)>;
let Predicates = [HasSPE, UseCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evfststlt SPEpred_upper, v2i32:$a, v2i32:$b)),
          (ISEL (LI 1), (LI 0), (EXTRACT_SUBREG (EVFSTSTLT $a, $b), sub_lt))>;
let Predicates = [HasSPE, NoCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evfststlt SPEpred_upper, v2i32:$a, v2i32:$b)),
          (SPE_CRBIT (EVFSTSTLT $a, $b), 0)>;
let Predicates = [HasSPE, UseCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evfststlt SPEpred_lower, v2i32:$a, v2i32:$b)),
          (ISEL (LI 1), (LI 0), (EXTRACT_SUBREG (EVFSTSTLT $a, $b), sub_gt))>;
let Predicates = [HasSPE, NoCRBits] in
// Defines an e200 instruction pattern for this target.
def : Pat<(i32 (int_ppc_spe_evfststlt SPEpred_lower, v2i32:$a, v2i32:$b)),
          (SPE_CRBIT (EVFSTSTLT $a, $b), 1)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evilveh v2i32:$a, v2i32:$b)), (EVILVEH $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evilveoh v2i32:$a, v2i32:$b)), (EVILVEOH $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evilvhih v2i32:$a, v2i32:$b)), (EVILVHIH $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evilvhiloh v2i32:$a, v2i32:$b)), (EVILVHILOH $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evilvloh v2i32:$a, v2i32:$b)), (EVILVLOH $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evilvlohih v2i32:$a, v2i32:$b)), (EVILVLOHIH $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evilvoeh v2i32:$a, v2i32:$b)), (EVILVOEH $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evilvoh v2i32:$a, v2i32:$b)), (EVILVOH $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evinsb v2i32:$a, v2i32:$b, SPEu3timm:$c, SPEu3timm:$s)), (EVINSB $a, $b, SPEu3timm:$s, SPEu3timm:$c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evinsh v2i32:$a, v2i32:$b, SPEu2timm:$c, SPEu2timm:$s)), (EVINSH $a, $b, SPEu2timm:$s, SPEu2timm:$c)>;
let Predicates = [HasSPE, HasSPE2] in {
let AddedComplexity = 10 in
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evlbbsplatb SPEAddr1:$src)), (EVLBBSPLATB SPEAddr1:$src)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evlbbsplatb ForceXForm:$src)), (EVLBBSPLATBX ForceXForm:$src)>;
}
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evlbbsplatbmx v2i32:$a, i32:$b), (EVLBBSPLATBMX $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evlbbsplatbu iPTR:$p, SPEu5nztimm:$n), (EVLBBSPLATBU SPEu5nztimm:$n, $p)>;
let Predicates = [HasSPE, HasSPE2] in {
let AddedComplexity = 10 in
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evldb SPEAddr8:$src)), (EVLDB SPEAddr8:$src)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evldb ForceXForm:$src)), (EVLDBX ForceXForm:$src)>;
}
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evldbmx v2i32:$a, i32:$b), (EVLDBMX $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evldbu iPTR:$p, SPEu5nztimm:$n), (EVLDBU (SPEdisp8 $n), $p)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evlddmx v2i32:$a, i32:$b), (EVLDDMX $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evlddu iPTR:$p, SPEu5nztimm:$n), (EVLDDU (SPEdisp8 $n), $p)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evldhmx v2i32:$a, i32:$b), (EVLDHMX $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evldhu iPTR:$p, SPEu5nztimm:$n), (EVLDHU (SPEdisp8 $n), $p)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evldwmx v2i32:$a, i32:$b), (EVLDWMX $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evldwu iPTR:$p, SPEu5nztimm:$n), (EVLDWU (SPEdisp8 $n), $p)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evlhhesplatmx v2i32:$a, i32:$b), (EVLHHESPLATMX $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evlhhesplatu iPTR:$p, SPEu5nztimm:$n), (EVLHHESPLATU (SPEdisp2 $n), $p)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evlhhossplatmx v2i32:$a, i32:$b), (EVLHHOSSPLATMX $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evlhhossplatu iPTR:$p, SPEu5nztimm:$n), (EVLHHOSSPLATU (SPEdisp2 $n), $p)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evlhhousplatmx v2i32:$a, i32:$b), (EVLHHOUSPLATMX $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evlhhousplatu iPTR:$p, SPEu5nztimm:$n), (EVLHHOUSPLATU (SPEdisp2 $n), $p)>;
let Predicates = [HasSPE, HasSPE2] in {
let AddedComplexity = 10 in
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evlhhsplath SPEAddr2:$src)), (EVLHHSPLATH SPEAddr2:$src)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evlhhsplath ForceXForm:$src)), (EVLHHSPLATHX ForceXForm:$src)>;
}
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evlhhsplathmx v2i32:$a, i32:$b), (EVLHHSPLATHMX $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evlhhsplathu iPTR:$p, SPEu5nztimm:$n), (EVLHHSPLATHU (SPEdisp2 $n), $p)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evlvsl v2i32:$a, v2i32:$b)), (EVLVSL (i32 (EXTRACT_SUBREG $a, sub_32)), (i32 (EXTRACT_SUBREG $b, sub_32)))>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evlvsr v2i32:$a, v2i32:$b)), (EVLVSR (i32 (EXTRACT_SUBREG $a, sub_32)), (i32 (EXTRACT_SUBREG $b, sub_32)))>;
let Predicates = [HasSPE, HasSPE2] in {
let AddedComplexity = 10 in
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evlwbe SPEAddr4:$src)), (EVLWBE SPEAddr4:$src)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evlwbe ForceXForm:$src)), (EVLWBEX ForceXForm:$src)>;
}
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evlwbemx v2i32:$a, i32:$b), (EVLWBEMX $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evlwbeu iPTR:$p, SPEu5nztimm:$n), (EVLWBEU (SPEdisp4 $n), $p)>;
let Predicates = [HasSPE, HasSPE2] in {
let AddedComplexity = 10 in
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evlwbos SPEAddr4:$src)), (EVLWBOS SPEAddr4:$src)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evlwbos ForceXForm:$src)), (EVLWBOSX ForceXForm:$src)>;
}
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evlwbosmx v2i32:$a, i32:$b), (EVLWBOSMX $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evlwbosu iPTR:$p, SPEu5nztimm:$n), (EVLWBOSU (SPEdisp4 $n), $p)>;
let Predicates = [HasSPE, HasSPE2] in {
let AddedComplexity = 10 in
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evlwbou SPEAddr4:$src)), (EVLWBOU SPEAddr4:$src)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evlwbou ForceXForm:$src)), (EVLWBOUX ForceXForm:$src)>;
}
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evlwboumx v2i32:$a, i32:$b), (EVLWBOUMX $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evlwbouu iPTR:$p, SPEu5nztimm:$n), (EVLWBOUU (SPEdisp4 $n), $p)>;
let Predicates = [HasSPE, HasSPE2] in {
let AddedComplexity = 10 in
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evlwbsplatw SPEAddr4:$src)), (EVLWBSPLATW SPEAddr4:$src)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evlwbsplatw ForceXForm:$src)), (EVLWBSPLATWX ForceXForm:$src)>;
}
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evlwbsplatwmx v2i32:$a, i32:$b), (EVLWBSPLATWMX $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evlwbsplatwu iPTR:$p, SPEu5nztimm:$n), (EVLWBSPLATWU (SPEdisp4 $n), $p)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evlwhemx v2i32:$a, i32:$b), (EVLWHEMX $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evlwheu iPTR:$p, SPEu5nztimm:$n), (EVLWHEU (SPEdisp4 $n), $p)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evlwhosmx v2i32:$a, i32:$b), (EVLWHOSMX $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evlwhosu iPTR:$p, SPEu5nztimm:$n), (EVLWHOSU (SPEdisp4 $n), $p)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evlwhoumx v2i32:$a, i32:$b), (EVLWHOUMX $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evlwhouu iPTR:$p, SPEu5nztimm:$n), (EVLWHOUU (SPEdisp4 $n), $p)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evlwhsplatmx v2i32:$a, i32:$b), (EVLWHSPLATMX $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evlwhsplatu iPTR:$p, SPEu5nztimm:$n), (EVLWHSPLATU (SPEdisp4 $n), $p)>;
let Predicates = [HasSPE, HasSPE2] in {
let AddedComplexity = 10 in
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evlwhsplatw SPEAddr4:$src)), (EVLWHSPLATW SPEAddr4:$src)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(v2i32 (int_ppc_spe_evlwhsplatw ForceXForm:$src)), (EVLWHSPLATWX ForceXForm:$src)>;
}
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evlwhsplatwmx v2i32:$a, i32:$b), (EVLWHSPLATWMX $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evlwhsplatwu iPTR:$p, SPEu5nztimm:$n), (EVLWHSPLATWU (SPEdisp4 $n), $p)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evlwwsplatmx v2i32:$a, i32:$b), (EVLWWSPLATMX $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evlwwsplatu iPTR:$p, SPEu5nztimm:$n), (EVLWWSPLATU (SPEdisp4 $n), $p)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmar)), (EVMAR)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmaxbpsh v2i32:$a)), (EVMAXBPSH $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmaxbpuh v2i32:$a)), (EVMAXBPUH $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmaxbs v2i32:$a, v2i32:$b)), (EVMAXBS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmaxbu v2i32:$a, v2i32:$b)), (EVMAXBU $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmaxds v2i32:$a, v2i32:$b)), (EVMAXDS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmaxdu v2i32:$a, v2i32:$b)), (EVMAXDU $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmaxhpsw v2i32:$a)), (EVMAXHPSW $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmaxhpuw v2i32:$a)), (EVMAXHPUW $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmaxhs v2i32:$a, v2i32:$b)), (EVMAXHS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmaxhu v2i32:$a, v2i32:$b)), (EVMAXHU $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmaxmagws v2i32:$a, v2i32:$b)), (EVMAXMAGWS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmaxwpsd v2i32:$a)), (EVMAXWPSD $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmaxwpud v2i32:$a)), (EVMAXWPUD $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmaxws v2i32:$a, v2i32:$b)), (EVMAXWS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmaxwu v2i32:$a, v2i32:$b)), (EVMAXWU $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmbesmi v2i32:$a, v2i32:$b)), (EVMBESMI $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmbesmia v2i32:$a, v2i32:$b)), (EVMBESMIA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmbesmiaah v2i32:$a, v2i32:$b)), (EVMBESMIAAH $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmbesmianh v2i32:$a, v2i32:$b)), (EVMBESMIANH $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmbessiaah v2i32:$a, v2i32:$b)), (EVMBESSIAAH $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmbessianh v2i32:$a, v2i32:$b)), (EVMBESSIANH $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmbesumi v2i32:$a, v2i32:$b)), (EVMBESUMI $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmbesumia v2i32:$a, v2i32:$b)), (EVMBESUMIA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmbesumiaah v2i32:$a, v2i32:$b)), (EVMBESUMIAAH $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmbesumianh v2i32:$a, v2i32:$b)), (EVMBESUMIANH $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmbesusiaah v2i32:$a, v2i32:$b)), (EVMBESUSIAAH $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmbesusianh v2i32:$a, v2i32:$b)), (EVMBESUSIANH $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmbeumi v2i32:$a, v2i32:$b)), (EVMBEUMI $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmbeumia v2i32:$a, v2i32:$b)), (EVMBEUMIA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmbeumiaah v2i32:$a, v2i32:$b)), (EVMBEUMIAAH $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmbeumianh v2i32:$a, v2i32:$b)), (EVMBEUMIANH $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmbeusiaah v2i32:$a, v2i32:$b)), (EVMBEUSIAAH $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmbeusianh v2i32:$a, v2i32:$b)), (EVMBEUSIANH $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmbosmi v2i32:$a, v2i32:$b)), (EVMBOSMI $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmbosmia v2i32:$a, v2i32:$b)), (EVMBOSMIA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmbosmiaah v2i32:$a, v2i32:$b)), (EVMBOSMIAAH $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmbosmianh v2i32:$a, v2i32:$b)), (EVMBOSMIANH $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmbossiaah v2i32:$a, v2i32:$b)), (EVMBOSSIAAH $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmbossianh v2i32:$a, v2i32:$b)), (EVMBOSSIANH $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmbosumi v2i32:$a, v2i32:$b)), (EVMBOSUMI $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmbosumia v2i32:$a, v2i32:$b)), (EVMBOSUMIA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmbosumiaah v2i32:$a, v2i32:$b)), (EVMBOSUMIAAH $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmbosumianh v2i32:$a, v2i32:$b)), (EVMBOSUMIANH $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmbosusiaah v2i32:$a, v2i32:$b)), (EVMBOSUSIAAH $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmbosusianh v2i32:$a, v2i32:$b)), (EVMBOSUSIANH $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmboumi v2i32:$a, v2i32:$b)), (EVMBOUMI $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmboumia v2i32:$a, v2i32:$b)), (EVMBOUMIA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmboumiaah v2i32:$a, v2i32:$b)), (EVMBOUMIAAH $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmboumianh v2i32:$a, v2i32:$b)), (EVMBOUMIANH $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmbousiaah v2i32:$a, v2i32:$b)), (EVMBOUSIAAH $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmbousianh v2i32:$a, v2i32:$b)), (EVMBOUSIANH $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmhesumi v2i32:$a, v2i32:$b)), (EVMHESUMI $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmhesumia v2i32:$a, v2i32:$b)), (EVMHESUMIA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmhesumiaaw v2i32:$a, v2i32:$b)), (EVMHESUMIAAW $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmhesumianw v2i32:$a, v2i32:$b)), (EVMHESUMIANW $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmhesusiaaw v2i32:$a, v2i32:$b)), (EVMHESUSIAAW $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmhesusianw v2i32:$a, v2i32:$b)), (EVMHESUSIANW $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmhosumi v2i32:$a, v2i32:$b)), (EVMHOSUMI $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmhosumia v2i32:$a, v2i32:$b)), (EVMHOSUMIA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmhosumiaaw v2i32:$a, v2i32:$b)), (EVMHOSUMIAAW $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmhosumianw v2i32:$a, v2i32:$b)), (EVMHOSUMIANW $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmhosusiaaw v2i32:$a, v2i32:$b)), (EVMHOSUSIAAW $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmhosusianw v2i32:$a, v2i32:$b)), (EVMHOSUSIANW $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmhssf v2i32:$a, v2i32:$b)), (EVMHSSF $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmhssfr v2i32:$a, v2i32:$b)), (EVMHSSFR $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmhssi v2i32:$a, v2i32:$b)), (EVMHSSI $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmhsusi v2i32:$a, v2i32:$b)), (EVMHSUSI $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmhumi v2i32:$a, v2i32:$b)), (EVMHUMI $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmhusi v2i32:$a, v2i32:$b)), (EVMHUSI $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evminbpsh v2i32:$a)), (EVMINBPSH $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evminbpuh v2i32:$a)), (EVMINBPUH $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evminbs v2i32:$a, v2i32:$b)), (EVMINBS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evminbu v2i32:$a, v2i32:$b)), (EVMINBU $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evminds v2i32:$a, v2i32:$b)), (EVMINDS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmindu v2i32:$a, v2i32:$b)), (EVMINDU $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evminhpsw v2i32:$a)), (EVMINHPSW $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evminhpuw v2i32:$a)), (EVMINHPUW $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evminhs v2i32:$a, v2i32:$b)), (EVMINHS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evminhu v2i32:$a, v2i32:$b)), (EVMINHU $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evminwpsd v2i32:$a)), (EVMINWPSD $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evminwpud v2i32:$a)), (EVMINWPUD $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evminws v2i32:$a, v2i32:$b)), (EVMINWS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evminwu v2i32:$a, v2i32:$b)), (EVMINWU $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmwehgsmf v2i32:$a, v2i32:$b)), (EVMWEHGSMF $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmwehgsmfa v2i32:$a, v2i32:$b)), (EVMWEHGSMFA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmwehgsmfaa v2i32:$a, v2i32:$b)), (EVMWEHGSMFAA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmwehgsmfan v2i32:$a, v2i32:$b)), (EVMWEHGSMFAN $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmwehgsmfr v2i32:$a, v2i32:$b)), (EVMWEHGSMFR $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmwehgsmfra v2i32:$a, v2i32:$b)), (EVMWEHGSMFRA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmwehgsmfraa v2i32:$a, v2i32:$b)), (EVMWEHGSMFRAA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmwehgsmfran v2i32:$a, v2i32:$b)), (EVMWEHGSMFRAN $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmwhssfaaw v2i32:$a, v2i32:$b)), (EVMWHSSFAAW $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmwhssfaaw3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVMWHSSFAAW3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmwhssfanw v2i32:$a, v2i32:$b)), (EVMWHSSFANW $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmwhssfanw3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVMWHSSFANW3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmwhssfr v2i32:$a, v2i32:$b)), (EVMWHSSFR $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmwhssfra v2i32:$a, v2i32:$b)), (EVMWHSSFRA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmwhssfraaw v2i32:$a, v2i32:$b)), (EVMWHSSFRAAW $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmwhssfraaw3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVMWHSSFRAAW3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmwhssfranw v2i32:$a, v2i32:$b)), (EVMWHSSFRANW $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmwhssfranw3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVMWHSSFRANW3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmwlsmiaaw3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVMWLSMIAAW3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmwlsmianw3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVMWLSMIANW3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmwlssiaaw3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVMWLSSIAAW3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmwlssianw3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVMWLSSIANW3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmwlumiaaw3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVMWLUMIAAW3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmwlumianw3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVMWLUMIANW3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmwlusiaaw3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVMWLUSIAAW3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmwlusianw3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVMWLUSIANW3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmwohgsmf v2i32:$a, v2i32:$b)), (EVMWOHGSMF $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmwohgsmfa v2i32:$a, v2i32:$b)), (EVMWOHGSMFA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmwohgsmfaa v2i32:$a, v2i32:$b)), (EVMWOHGSMFAA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmwohgsmfan v2i32:$a, v2i32:$b)), (EVMWOHGSMFAN $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmwohgsmfr v2i32:$a, v2i32:$b)), (EVMWOHGSMFR $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmwohgsmfra v2i32:$a, v2i32:$b)), (EVMWOHGSMFRA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmwohgsmfraa v2i32:$a, v2i32:$b)), (EVMWOHGSMFRAA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmwohgsmfran v2i32:$a, v2i32:$b)), (EVMWOHGSMFRAN $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmwssiaa v2i32:$a, v2i32:$b)), (EVMWSSIAA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmwssian v2i32:$a, v2i32:$b)), (EVMWSSIAN $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmwssiw v2i32:$a, v2i32:$b)), (EVMWSSIW $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmwusiaa v2i32:$a, v2i32:$b)), (EVMWUSIAA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmwusian v2i32:$a, v2i32:$b)), (EVMWUSIAN $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evmwusiw v2i32:$a, v2i32:$b)), (EVMWUSIW $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evnegb v2i32:$a)), (EVNEGB $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evnegbo v2i32:$a)), (EVNEGBO $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evnegbos v2i32:$a)), (EVNEGBOS $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evnegbs v2i32:$a)), (EVNEGBS $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evnegd v2i32:$a)), (EVNEGD $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evnegds v2i32:$a)), (EVNEGDS $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evnegh v2i32:$a)), (EVNEGH $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evnegho v2i32:$a)), (EVNEGHO $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evneghos v2i32:$a)), (EVNEGHOS $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evneghs v2i32:$a)), (EVNEGHS $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evnegs v2i32:$a)), (EVNEGS $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evnegwo v2i32:$a)), (EVNEGWO $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evnegwos v2i32:$a)), (EVNEGWOS $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evperm v2i32:$a, v2i32:$b)), (EVPERM $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evperm2 v2i32:$a, v2i32:$b, v2i32:$c)), (EVPERM2 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evperm3 v2i32:$a, v2i32:$b, v2i32:$c)), (EVPERM3 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evpksdshefrs v2i32:$a, v2i32:$b)), (EVPKSDSHEFRS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evpksdswfrs v2i32:$a, v2i32:$b)), (EVPKSDSWFRS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evpksdsws v2i32:$a, v2i32:$b)), (EVPKSDSWS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evpkshsbs v2i32:$a, v2i32:$b)), (EVPKSHSBS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evpkshubs v2i32:$a, v2i32:$b)), (EVPKSHUBS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evpkswgswfrs v2i32:$a, v2i32:$b)), (EVPKSWGSWFRS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evpkswshfrs v2i32:$a, v2i32:$b)), (EVPKSWSHFRS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evpkswshilvfrs v2i32:$a, v2i32:$b)), (EVPKSWSHILVFRS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evpkswshilvs v2i32:$a, v2i32:$b)), (EVPKSWSHILVS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evpkswshs v2i32:$a, v2i32:$b)), (EVPKSWSHS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evpkswuhs v2i32:$a, v2i32:$b)), (EVPKSWUHS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evpkuduws v2i32:$a, v2i32:$b)), (EVPKUDUWS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evpkuhubs v2i32:$a, v2i32:$b)), (EVPKUHUBS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evpkuwuhs v2i32:$a, v2i32:$b)), (EVPKUWUHS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evpopcntb v2i32:$a)), (EVPOPCNTB $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evrlb v2i32:$a, v2i32:$b)), (EVRLB $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evrlbi v2i32:$a, SPEu5timm:$imm)), (EVRLBI $a, SPEu5timm:$imm)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evrlh v2i32:$a, v2i32:$b)), (EVRLH $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evrlhi v2i32:$a, SPEu5timm:$imm)), (EVRLHI $a, SPEu5timm:$imm)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evrnddnw v2i32:$a)), (EVRNDDNW $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evrnddnwss v2i32:$a)), (EVRNDDNWSS $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evrnddnwus v2i32:$a)), (EVRNDDNWUS $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evrnddw v2i32:$a)), (EVRNDDW $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evrnddwss v2i32:$a)), (EVRNDDWSS $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evrnddwus v2i32:$a)), (EVRNDDWUS $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evrndhb v2i32:$a)), (EVRNDHB $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evrndhbss v2i32:$a)), (EVRNDHBSS $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evrndhbus v2i32:$a)), (EVRNDHBUS $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evrndhnb v2i32:$a)), (EVRNDHNB $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evrndhnbss v2i32:$a)), (EVRNDHNBSS $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evrndhnbus v2i32:$a)), (EVRNDHNBUS $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evrndwhss v2i32:$a)), (EVRNDWHSS $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evrndwhus v2i32:$a)), (EVRNDWHUS $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evrndwnh v2i32:$a)), (EVRNDWNH $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evrndwnhss v2i32:$a)), (EVRNDWNHSS $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evrndwnhus v2i32:$a)), (EVRNDWNHUS $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsad2sh v2i32:$a, v2i32:$b)), (EVSAD2SH $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsad2sha v2i32:$a, v2i32:$b)), (EVSAD2SHA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsad2shaaw v2i32:$a, v2i32:$b)), (EVSAD2SHAAW $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsad2uh v2i32:$a, v2i32:$b)), (EVSAD2UH $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsad2uha v2i32:$a, v2i32:$b)), (EVSAD2UHA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsad2uhaaw v2i32:$a, v2i32:$b)), (EVSAD2UHAAW $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsad4sb v2i32:$a, v2i32:$b)), (EVSAD4SB $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsad4sba v2i32:$a, v2i32:$b)), (EVSAD4SBA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsad4sbaaw v2i32:$a, v2i32:$b)), (EVSAD4SBAAW $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsad4ub v2i32:$a, v2i32:$b)), (EVSAD4UB $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsad4uba v2i32:$a, v2i32:$b)), (EVSAD4UBA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsad4ubaaw v2i32:$a, v2i32:$b)), (EVSAD4UBAAW $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsadsw v2i32:$a, v2i32:$b)), (EVSADSW $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsadswa v2i32:$a, v2i32:$b)), (EVSADSWA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsadswaa v2i32:$a, v2i32:$b)), (EVSADSWAA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsaduw v2i32:$a, v2i32:$b)), (EVSADUW $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsaduwa v2i32:$a, v2i32:$b)), (EVSADUWA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsaduwaa v2i32:$a, v2i32:$b)), (EVSADUWAA $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsatsbub v2i32:$a)), (EVSATSBUB $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsatsdsw v2i32:$a)), (EVSATSDSW $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsatsduw v2i32:$a)), (EVSATSDUW $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsatshsb v2i32:$a)), (EVSATSHSB $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsatshub v2i32:$a)), (EVSATSHUB $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsatshuh v2i32:$a)), (EVSATSHUH $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsatswgsdf v2i32:$a)), (EVSATSWGSDF $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsatswsh v2i32:$a)), (EVSATSWSH $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsatswuh v2i32:$a)), (EVSATSWUH $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsatswuw v2i32:$a)), (EVSATSWUW $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsatubsb v2i32:$a)), (EVSATUBSB $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsatuduw v2i32:$a)), (EVSATUDUW $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsatuhsh v2i32:$a)), (EVSATUHSH $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsatuhub v2i32:$a)), (EVSATUHUB $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsatuwsw v2i32:$a)), (EVSATUWSW $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsatuwuh v2i32:$a)), (EVSATUWUH $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evselbit v2i32:$a, v2i32:$b, v2i32:$c)), (EVSELBIT $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evselbitm0 v2i32:$a, v2i32:$b, v2i32:$c)), (EVSELBITM0 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evselbitm1 v2i32:$a, v2i32:$b, v2i32:$c)), (EVSELBITM1 $a, $b, $c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evseteqb v2i32:$a, v2i32:$b)), (EVSETEQB $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evseteqb_rc v2i32:$a, v2i32:$b)), (EVSETEQB_rec $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evseteqh v2i32:$a, v2i32:$b)), (EVSETEQH $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evseteqh_rc v2i32:$a, v2i32:$b)), (EVSETEQH_rec $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evseteqw v2i32:$a, v2i32:$b)), (EVSETEQW $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evseteqw_rc v2i32:$a, v2i32:$b)), (EVSETEQW_rec $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsetgtbs v2i32:$a, v2i32:$b)), (EVSETGTBS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsetgtbs_rc v2i32:$a, v2i32:$b)), (EVSETGTBS_rec $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsetgtbu v2i32:$a, v2i32:$b)), (EVSETGTBU $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsetgtbu_rc v2i32:$a, v2i32:$b)), (EVSETGTBU_rec $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsetgths v2i32:$a, v2i32:$b)), (EVSETGTHS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsetgths_rc v2i32:$a, v2i32:$b)), (EVSETGTHS_rec $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsetgthu v2i32:$a, v2i32:$b)), (EVSETGTHU $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsetgthu_rc v2i32:$a, v2i32:$b)), (EVSETGTHU_rec $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsetgtws v2i32:$a, v2i32:$b)), (EVSETGTWS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsetgtws_rc v2i32:$a, v2i32:$b)), (EVSETGTWS_rec $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsetgtwu v2i32:$a, v2i32:$b)), (EVSETGTWU $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsetgtwu_rc v2i32:$a, v2i32:$b)), (EVSETGTWU_rec $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsetltbs v2i32:$a, v2i32:$b)), (EVSETLTBS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsetltbs_rc v2i32:$a, v2i32:$b)), (EVSETLTBS_rec $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsetltbu v2i32:$a, v2i32:$b)), (EVSETLTBU $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsetltbu_rc v2i32:$a, v2i32:$b)), (EVSETLTBU_rec $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsetlths v2i32:$a, v2i32:$b)), (EVSETLTHS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsetlths_rc v2i32:$a, v2i32:$b)), (EVSETLTHS_rec $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsetlthu v2i32:$a, v2i32:$b)), (EVSETLTHU $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsetlthu_rc v2i32:$a, v2i32:$b)), (EVSETLTHU_rec $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsetltws v2i32:$a, v2i32:$b)), (EVSETLTWS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsetltws_rc v2i32:$a, v2i32:$b)), (EVSETLTWS_rec $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsetltwu v2i32:$a, v2i32:$b)), (EVSETLTWU $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsetltwu_rc v2i32:$a, v2i32:$b)), (EVSETLTWU_rec $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsl v2i32:$a, v2i32:$b)), (EVSL $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evslb v2i32:$a, v2i32:$b)), (EVSLB $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evslbi v2i32:$a, SPEu5timm:$imm)), (EVSLBI $a, SPEu5timm:$imm)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evslh v2i32:$a, v2i32:$b)), (EVSLH $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evslhi v2i32:$a, SPEu5timm:$imm)), (EVSLHI $a, SPEu5timm:$imm)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsli v2i32:$a, SPEu5timm:$imm)), (EVSLI $a, SPEu5timm:$imm)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsloi v2i32:$a, SPEu3timm:$b)), (EVSLOI $a, SPEu3timm:$b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsplatb v2i32:$a, SPEu3timm:$b)), (EVSPLATB $a, SPEu3timm:$b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsplatfia SPEs5timm:$imm)), (EVSPLATFIA SPEs5timm:$imm)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsplatfib SPEs5timm:$imm)), (EVSPLATFIB SPEs5timm:$imm)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsplatfiba SPEs5timm:$imm)), (EVSPLATFIBA SPEs5timm:$imm)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsplatfibo SPEs5timm:$imm)), (EVSPLATFIBO SPEs5timm:$imm)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsplatfiboa SPEs5timm:$imm)), (EVSPLATFIBOA SPEs5timm:$imm)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsplatfid SPEs5timm:$imm)), (EVSPLATFID SPEs5timm:$imm)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsplatfida SPEs5timm:$imm)), (EVSPLATFIDA SPEs5timm:$imm)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsplatfih SPEs5timm:$imm)), (EVSPLATFIH SPEs5timm:$imm)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsplatfiha SPEs5timm:$imm)), (EVSPLATFIHA SPEs5timm:$imm)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsplatfiho SPEs5timm:$imm)), (EVSPLATFIHO SPEs5timm:$imm)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsplatfihoa SPEs5timm:$imm)), (EVSPLATFIHOA SPEs5timm:$imm)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsplatfio SPEs5timm:$imm)), (EVSPLATFIO SPEs5timm:$imm)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsplatfioa SPEs5timm:$imm)), (EVSPLATFIOA SPEs5timm:$imm)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsplath v2i32:$a, SPEu2timm:$b)), (EVSPLATH $a, SPEu2timm:$b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsplatia SPEs5timm:$imm)), (EVSPLATIA SPEs5timm:$imm)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsplatib SPEs5timm:$imm)), (EVSPLATIB SPEs5timm:$imm)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsplatiba SPEs5timm:$imm)), (EVSPLATIBA SPEs5timm:$imm)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsplatibe SPEs5timm:$imm)), (EVSPLATIBE SPEs5timm:$imm)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsplatibea SPEs5timm:$imm)), (EVSPLATIBEA SPEs5timm:$imm)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsplatid SPEs5timm:$imm)), (EVSPLATID SPEs5timm:$imm)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsplatida SPEs5timm:$imm)), (EVSPLATIDA SPEs5timm:$imm)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsplatie SPEs5timm:$imm)), (EVSPLATIE SPEs5timm:$imm)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsplatiea SPEs5timm:$imm)), (EVSPLATIEA SPEs5timm:$imm)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsplatih SPEs5timm:$imm)), (EVSPLATIH SPEs5timm:$imm)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsplatiha SPEs5timm:$imm)), (EVSPLATIHA SPEs5timm:$imm)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsplatihe SPEs5timm:$imm)), (EVSPLATIHE SPEs5timm:$imm)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsplatihea SPEs5timm:$imm)), (EVSPLATIHEA SPEs5timm:$imm)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsrbis v2i32:$a, SPEu5timm:$imm)), (EVSRBIS $a, SPEu5timm:$imm)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsrbiu v2i32:$a, SPEu5timm:$imm)), (EVSRBIU $a, SPEu5timm:$imm)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsrbs v2i32:$a, v2i32:$b)), (EVSRBS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsrbu v2i32:$a, v2i32:$b)), (EVSRBU $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsrhis v2i32:$a, SPEu5timm:$imm)), (EVSRHIS $a, SPEu5timm:$imm)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsrhiu v2i32:$a, SPEu5timm:$imm)), (EVSRHIU $a, SPEu5timm:$imm)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsrhs v2i32:$a, v2i32:$b)), (EVSRHS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsrhu v2i32:$a, v2i32:$b)), (EVSRHU $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsris v2i32:$a, SPEu5timm:$imm)), (EVSRIS $a, SPEu5timm:$imm)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsriu v2i32:$a, SPEu5timm:$imm)), (EVSRIU $a, SPEu5timm:$imm)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsrois v2i32:$a, SPEu3timm:$b)), (EVSROIS $a, SPEu3timm:$b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsroiu v2i32:$a, SPEu3timm:$b)), (EVSROIU $a, SPEu3timm:$b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsrs v2i32:$a, v2i32:$b)), (EVSRS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsru v2i32:$a, v2i32:$b)), (EVSRU $a, $b)>;
let Predicates = [HasSPE, HasSPE2] in {
let AddedComplexity = 10 in
// Defines an e200 instruction pattern for this target.
def : Pat<(int_ppc_spe_evstdb v2i32:$v, SPEAddr8:$dst), (EVSTDB $v, SPEAddr8:$dst)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(int_ppc_spe_evstdb v2i32:$v, ForceXForm:$dst), (EVSTDBX $v, ForceXForm:$dst)>;
}
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evstdbmx v2i32:$v, v2i32:$a, i32:$b), (EVSTDBMX $v, $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evstdbu v2i32:$v, iPTR:$p, SPEu5nztimm:$n), (EVSTDBU $v, (SPEdisp8 $n), $p)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evstddmx v2i32:$v, v2i32:$a, i32:$b), (EVSTDDMX $v, $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evstddu v2i32:$v, iPTR:$p, SPEu5nztimm:$n), (EVSTDDU $v, (SPEdisp8 $n), $p)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evstdhmx v2i32:$v, v2i32:$a, i32:$b), (EVSTDHMX $v, $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evstdhu v2i32:$v, iPTR:$p, SPEu5nztimm:$n), (EVSTDHU $v, (SPEdisp8 $n), $p)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evstdwmx v2i32:$v, v2i32:$a, i32:$b), (EVSTDWMX $v, $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evstdwu v2i32:$v, iPTR:$p, SPEu5nztimm:$n), (EVSTDWU $v, (SPEdisp8 $n), $p)>;
let Predicates = [HasSPE, HasSPE2] in {
let AddedComplexity = 10 in
// Defines an e200 instruction pattern for this target.
def : Pat<(int_ppc_spe_evsthb v2i32:$v, SPEAddr2:$dst), (EVSTHB $v, SPEAddr2:$dst)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(int_ppc_spe_evsthb v2i32:$v, ForceXForm:$dst), (EVSTHBX $v, ForceXForm:$dst)>;
}
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evsthbmx v2i32:$v, v2i32:$a, i32:$b), (EVSTHBMX $v, $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evsthbu v2i32:$v, iPTR:$p, SPEu5nztimm:$n), (EVSTHBU $v, (SPEdisp2 $n), $p)>;
let Predicates = [HasSPE, HasSPE2] in {
let AddedComplexity = 10 in
// Defines an e200 instruction pattern for this target.
def : Pat<(int_ppc_spe_evstwb v2i32:$v, SPEAddr4:$dst), (EVSTWB $v, SPEAddr4:$dst)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(int_ppc_spe_evstwb v2i32:$v, ForceXForm:$dst), (EVSTWBX $v, ForceXForm:$dst)>;
}
let Predicates = [HasSPE, HasSPE2] in {
let AddedComplexity = 10 in
// Defines an e200 instruction pattern for this target.
def : Pat<(int_ppc_spe_evstwbe v2i32:$v, SPEAddr4:$dst), (EVSTWBE $v, SPEAddr4:$dst)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(int_ppc_spe_evstwbe v2i32:$v, ForceXForm:$dst), (EVSTWBEX $v, ForceXForm:$dst)>;
}
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evstwbemx v2i32:$v, v2i32:$a, i32:$b), (EVSTWBEMX $v, $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evstwbeu v2i32:$v, iPTR:$p, SPEu5nztimm:$n), (EVSTWBEU $v, (SPEdisp4 $n), $p)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evstwbmx v2i32:$v, v2i32:$a, i32:$b), (EVSTWBMX $v, $a, $b)>;
let Predicates = [HasSPE, HasSPE2] in {
let AddedComplexity = 10 in
// Defines an e200 instruction pattern for this target.
def : Pat<(int_ppc_spe_evstwbo v2i32:$v, SPEAddr4:$dst), (EVSTWBO $v, SPEAddr4:$dst)>;
// Defines an e200 instruction pattern for this target.
def : Pat<(int_ppc_spe_evstwbo v2i32:$v, ForceXForm:$dst), (EVSTWBOX $v, ForceXForm:$dst)>;
}
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evstwbomx v2i32:$v, v2i32:$a, i32:$b), (EVSTWBOMX $v, $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evstwbou v2i32:$v, iPTR:$p, SPEu5nztimm:$n), (EVSTWBOU $v, (SPEdisp4 $n), $p)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evstwbu v2i32:$v, iPTR:$p, SPEu5nztimm:$n), (EVSTWBU $v, (SPEdisp4 $n), $p)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evstwhemx v2i32:$v, v2i32:$a, i32:$b), (EVSTWHEMX $v, $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evstwheu v2i32:$v, iPTR:$p, SPEu5nztimm:$n), (EVSTWHEU $v, (SPEdisp4 $n), $p)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evstwhomx v2i32:$v, v2i32:$a, i32:$b), (EVSTWHOMX $v, $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evstwhou v2i32:$v, iPTR:$p, SPEu5nztimm:$n), (EVSTWHOU $v, (SPEdisp4 $n), $p)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evstwwemx v2i32:$v, v2i32:$a, i32:$b), (EVSTWWEMX $v, $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evstwweu v2i32:$v, iPTR:$p, SPEu5nztimm:$n), (EVSTWWEU $v, (SPEdisp4 $n), $p)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evstwwomx v2i32:$v, v2i32:$a, i32:$b), (EVSTWWOMX $v, $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(int_ppc_spe_evstwwou v2i32:$v, iPTR:$p, SPEu5nztimm:$n), (EVSTWWOU $v, (SPEdisp4 $n), $p)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsubf2add2h v2i32:$a, v2i32:$b)), (EVSUBF2ADD2H $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsubf2add2hss v2i32:$a, v2i32:$b)), (EVSUBF2ADD2HSS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsubfaddh v2i32:$a, v2i32:$b)), (EVSUBFADDH $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsubfaddhss v2i32:$a, v2i32:$b)), (EVSUBFADDHSS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsubfaddhx v2i32:$a, v2i32:$b)), (EVSUBFADDHX $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsubfaddhxss v2i32:$a, v2i32:$b)), (EVSUBFADDHXSS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsubfaddw v2i32:$a, v2i32:$b)), (EVSUBFADDW $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsubfaddwss v2i32:$a, v2i32:$b)), (EVSUBFADDWSS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsubfaddwx v2i32:$a, v2i32:$b)), (EVSUBFADDWX $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsubfb v2i32:$a, v2i32:$b)), (EVSUBFB $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsubfbss v2i32:$a, v2i32:$b)), (EVSUBFBSS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsubfbus v2i32:$a, v2i32:$b)), (EVSUBFBUS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsubfd v2i32:$a, v2i32:$b)), (EVSUBFD $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsubfdss v2i32:$a, v2i32:$b)), (EVSUBFDSS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsubfdus v2i32:$a, v2i32:$b)), (EVSUBFDUS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsubfh v2i32:$a, v2i32:$b)), (EVSUBFH $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsubfhhisw v2i32:$a, v2i32:$b)), (EVSUBFHHISW $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsubfhhiuw v2i32:$a, v2i32:$b)), (EVSUBFHHIUW $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsubfhlosw v2i32:$a, v2i32:$b)), (EVSUBFHLOSW $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsubfhlouw v2i32:$a, v2i32:$b)), (EVSUBFHLOUW $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsubfhss v2i32:$a, v2i32:$b)), (EVSUBFHSS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsubfhus v2i32:$a, v2i32:$b)), (EVSUBFHUS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsubfhx v2i32:$a, v2i32:$b)), (EVSUBFHX $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsubfhxss v2i32:$a, v2i32:$b)), (EVSUBFHXSS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsubfhxus v2i32:$a, v2i32:$b)), (EVSUBFHXUS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsubfsmiaa v2i32:$a)), (EVSUBFSMIAA $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsubfssiaa v2i32:$a)), (EVSUBFSSIAA $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsubfusiaa v2i32:$a)), (EVSUBFUSIAA $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsubfwegsf v2i32:$a, v2i32:$b)), (EVSUBFWEGSF $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsubfwegsi v2i32:$a, v2i32:$b)), (EVSUBFWEGSI $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsubfwogsf v2i32:$a, v2i32:$b)), (EVSUBFWOGSF $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsubfwogsi v2i32:$a, v2i32:$b)), (EVSUBFWOGSI $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsubfwss v2i32:$a, v2i32:$b)), (EVSUBFWSS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsubfwus v2i32:$a, v2i32:$b)), (EVSUBFWUS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsubfwx v2i32:$a, v2i32:$b)), (EVSUBFWX $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsubfwxss v2i32:$a, v2i32:$b)), (EVSUBFWXSS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsubfwxus v2i32:$a, v2i32:$b)), (EVSUBFWXUS $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsubifb v2i32:$a, SPEu5timm:$imm)), (EVSUBIFB SPEu5timm:$imm, $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsubifh v2i32:$a, SPEu5timm:$imm)), (EVSUBIFH SPEu5timm:$imm, $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsum2his v2i32:$a)), (EVSUM2HIS $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsum2hisa v2i32:$a)), (EVSUM2HISA $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsum2hisaaw v2i32:$a)), (EVSUM2HISAAW $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsum2hs v2i32:$a)), (EVSUM2HS $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsum2hsa v2i32:$a)), (EVSUM2HSA $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsum2hsaaw v2i32:$a)), (EVSUM2HSAAW $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsum2hu v2i32:$a)), (EVSUM2HU $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsum2hua v2i32:$a)), (EVSUM2HUA $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsum2huaaw v2i32:$a)), (EVSUM2HUAAW $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsum4bs v2i32:$a)), (EVSUM4BS $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsum4bsa v2i32:$a)), (EVSUM4BSA $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsum4bsaaw v2i32:$a)), (EVSUM4BSAAW $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsum4bu v2i32:$a)), (EVSUM4BU $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsum4bua v2i32:$a)), (EVSUM4BUA $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsum4buaaw v2i32:$a)), (EVSUM4BUAAW $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsumws v2i32:$a)), (EVSUMWS $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsumwsa v2i32:$a)), (EVSUMWSA $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsumwsaa v2i32:$a)), (EVSUMWSAA $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsumwu v2i32:$a)), (EVSUMWU $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsumwua v2i32:$a)), (EVSUMWUA $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evsumwuaa v2i32:$a)), (EVSUMWUAA $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evswapbhilo v2i32:$a, v2i32:$b)), (EVSWAPBHILO $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evswapblohi v2i32:$a, v2i32:$b)), (EVSWAPBLOHI $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evswaphe v2i32:$a, v2i32:$b)), (EVSWAPHE $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evswaphhi v2i32:$a, v2i32:$b)), (EVSWAPHHI $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evswaphhilo v2i32:$a, v2i32:$b)), (EVSWAPHHILO $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evswaphlo v2i32:$a, v2i32:$b)), (EVSWAPHLO $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evswaphlohi v2i32:$a, v2i32:$b)), (EVSWAPHLOHI $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evswapho v2i32:$a, v2i32:$b)), (EVSWAPHO $a, $b)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evunpkhibsi v2i32:$a)), (EVUNPKHIBSI $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evunpkhibui v2i32:$a)), (EVUNPKHIBUI $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evunpkhihf v2i32:$a)), (EVUNPKHIHF $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evunpkhihsi v2i32:$a)), (EVUNPKHIHSI $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evunpkhihui v2i32:$a)), (EVUNPKHIHUI $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evunpkhiwgsf v2i32:$a)), (EVUNPKHIWGSF $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evunpklobsi v2i32:$a)), (EVUNPKLOBSI $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evunpklobui v2i32:$a)), (EVUNPKLOBUI $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evunpklohf v2i32:$a)), (EVUNPKLOHF $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evunpklohsi v2i32:$a)), (EVUNPKLOHSI $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evunpklohui v2i32:$a)), (EVUNPKLOHUI $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evunpklowgsf v2i32:$a)), (EVUNPKLOWGSF $a)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evxtrb v2i32:$a, SPEu3timm:$b, SPEu3timm:$c)), (EVXTRB $a, SPEu3timm:$b, SPEu3timm:$c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evxtrd v2i32:$a, v2i32:$b, SPEu3nztimm:$c)), (EVXTRD $a, $b, SPEu3nztimm:$c)>;
// Defines an e200 instruction pattern for this target.
let Predicates = [HasSPE, HasSPE2] in def : Pat<(v2i32 (int_ppc_spe_evxtrh v2i32:$a, SPEu2timm:$b, SPEu2timm:$c)), (EVXTRH $a, SPEu2timm:$b, SPEu2timm:$c)>;
// END SPE intrinsics
