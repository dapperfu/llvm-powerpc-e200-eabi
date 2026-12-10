//===-- PPCInstrE200.td - e200 core-specific instructions --*- tablegen -*-===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//
//
// Records the e200 behavior covered by PPCInstrE200.
// [Req: SRS023]
// Instructions of particular e200 core variants that are not part of Book E,
// VLE or an APU with a file of its own: the core MPU and decorated storage.
//
//===----------------------------------------------------------------------===//

// The core memory protection unit (MPU) of the MPC57xx e200z4 cores
// (MPC5744P RM, Rev. 6, 15.9.2 to 15.9.5). The three instructions are
// privileged and have no operands: MAS0[INST, SHD, ESEL] selects the entry.
// They are tlbre, tlbwe and tlbsync (extended opcodes 946, 978 and 566) with
// bit 6 set, the high bit of the rD field (here RST = 16), and keep that
// encoding in VLE code (VLEPEM Table B-3 has the three Book E rows).
let Predicates = [IsBookE, HasMPU], hasSideEffects = 1, RST = 16 in {
// MPURE is the instruction mpure.
// AN4802 PDF p. 6 describes the MPU and entry counts. It does not give the mpure encoding.
// The definition text is unchanged.
//
// Requirements:
//   SRS023
//
// References:
//   Freescale:
//     e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
//     AN4802, Rev 0, 10/2013
//     Opcode or feature table
//     PDF p. 6
//     mpure
//
// Applicability:
//   e200 core-specific instruction mpure.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SOURCE_MISSING
//
// Verification:
//   The cited page was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// mpure copies the MPU entry picked by MAS0[INST, SHD, ESEL] into MAS0-MAS3. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 6
// It is the tlbre word with bit 6 set, so it encodes as 0x7E000764. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 6
// Reference Part Number: AN4802 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 6
// Reference Location: Section 2.2, Table 5, page 6 (e200z4251n3 MPU) File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 6
// Reference Revision: Rev 0, 10/2013 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 6
// FIXME: Authoritative core reference required. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 6
// Defines the e200 mpure instruction.
// [Req: SRS023]
def MPURE   : XForm_0<31, 946, (outs), (ins), "mpure", IIC_LdStLoad, []>;
// MPUWE is the instruction mpuwe.
// AN4802 PDF p. 6 describes the MPU and entry counts. It does not give the mpuwe encoding.
// The definition text is unchanged.
//
// Requirements:
//   SRS023
//
// References:
//   Freescale:
//     e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
//     AN4802, Rev 0, 10/2013
//     Opcode or feature table
//     PDF p. 6
//     mpuwe
//
// Applicability:
//   e200 core-specific instruction mpuwe.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SOURCE_MISSING
//
// Verification:
//   The cited page was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// mpuwe writes MAS0-MAS3 into the MPU entry picked by MAS0[INST, SHD, ESEL]. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 6
// It is the tlbwe word with bit 6 set, so it encodes as 0x7E0007A4. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 6
// Reference Part Number: AN4802 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 6
// Reference Location: Section 2.2, Table 5, page 6 (e200z4251n3 MPU) File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 6
// Reference Revision: Rev 0, 10/2013 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 6
// FIXME: Authoritative core reference required. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 6
// Defines the e200 mpuwe instruction.
// [Req: SRS023]
def MPUWE   : XForm_0<31, 978, (outs), (ins), "mpuwe", IIC_LdStLoad, []>;
// MPUSYNC is the instruction mpusync.
// AN4802 PDF p. 6 describes the MPU and entry counts. It does not give the mpusync encoding.
// The definition text is unchanged.
//
// Requirements:
//   SRS023
//
// References:
//   Freescale:
//     e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
//     AN4802, Rev 0, 10/2013
//     Opcode or feature table
//     PDF p. 6
//     mpusync
//
// Applicability:
//   e200 core-specific instruction mpusync.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SOURCE_MISSING
//
// Verification:
//   The cited page was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// mpusync is the MPU synchronize instruction; the e200z4251n3 treats it as a File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 6
// privileged no-op. It is the tlbsync word with bit 6 set (0x7E00046C). File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 6
// Reference Part Number: AN4802 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 6
// Reference Location: Section 2.2, Table 5, page 6 (e200z4251n3 MPU) File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 6
// Reference Revision: Rev 0, 10/2013 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 6
// FIXME: Authoritative core reference required. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 6
// Defines the e200 mpusync instruction.
// [Req: SRS023]
def MPUSYNC : XForm_0<31, 566, (outs), (ins), "mpusync", IIC_SprTLBSYNC, []>;
}

// Thread management registers (Power ISA 2.07B Book III-E 3.7.2, mttmr; the
// primary opcode 31 map of Appendix D gives mftmr extended opcode 366). The
// 10-bit TMR field is split like an SPR number. The e200z4251n3 has one,
// TMCFG0, TMR 16 (MPC5744P RM, Rev. 6, Figure 15-2).
let Predicates = [IsBookE] in {
// MFTMR is the instruction mftmr.
// A full-text search of EREF found no mftmr. PDF p. 815 is an opcode row for dsn, not this instruction.
// The definition text is unchanged.
//
// Requirements:
//   SRS023
//
// References:
//   Freescale:
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf
//     EREF 2.0, Rev. 0, 09/2011
//     Opcode or feature table
//     PDF p. 815
//     mftmr
//
// Applicability:
//   e200 core-specific instruction mftmr.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SOURCE_MISSING
//
// Verification:
//   The cited page was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// mftmr copies a thread management register into rT. The 10-bit TMR number
// is split into swapped 5-bit halves like an SPR number (31/366).
// FIXME: Authoritative core reference required.
// Defines the e200 mftmr instruction.
// [Req: SRS023]
def MFTMR : XFXForm_1<31, 366, (outs gprc:$RST), (ins i32imm:$SPR),
                      "mftmr $RST, $SPR", IIC_SprMFSPR>;
// MTTMR is the instruction mttmr.
// A full-text search of EREF found no mttmr. PDF p. 815 is an opcode row for dsn, not this instruction.
// The definition text is unchanged.
//
// Requirements:
//   SRS023
//
// References:
//   Freescale:
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf
//     EREF 2.0, Rev. 0, 09/2011
//     Opcode or feature table
//     PDF p. 815
//     mttmr
//
// Applicability:
//   e200 core-specific instruction mttmr.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SOURCE_MISSING
//
// Verification:
//   The cited page was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// mttmr copies rS into a thread management register. The 10-bit TMR number
// is split into swapped 5-bit halves like an SPR number (31/494).
// FIXME: Authoritative core reference required.
// Defines the e200 mttmr instruction.
// [Req: SRS023]
def MTTMR : XFXForm_1<31, 494, (outs), (ins i32imm:$SPR, gprc:$RST),
                      "mttmr $SPR, $RST", IIC_SprMTSPR>;
}

// Decorated storage (Power ISA 2.07B Book II ch. 8; EREF 2.0 4.6.1.2.9). The
// address is (rB) and the decoration (rA); a decorated load fills rT and a
// decorated store sends rS. dsn sends only the decoration. They keep their
// encoding in VLE code (Power ISA 2.07B Book VLE ch. 7). EREF 2.0 gives dsn
// extended opcode 473; Power ISA 2.07B (and NXP GNU as) give 483, used here.
// The cache-bypass forms (MPC5744P RM, Rev. 6, Table 34-1) clear bit 30 of
// the extended opcode and treat the access as cache inhibited (34.1).
let hasSideEffects = 1 in {
let mayLoad = 1 in {
let Predicates = [IsBookE, HasDecoratedStorage] in {
// LBDX is the instruction lbdx.
// PDF p. 825 lists lbdx as primary opcode 31 and extended opcode 515.
// The definition text is unchanged.
//
// Requirements:
//   SRS023
//
// References:
//   Freescale:
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf
//     EREF 2.0, Rev. 0, 09/2011
//     Opcode or feature table
//     PDF p. 825
//     lbdx
//
// Applicability:
//   e200 core-specific instruction lbdx.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The cited page was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// lbdx loads a byte from address (rB) into rT, zero-extended, and sends the
// decoration in rA with the access (31/515).
// FIXME: Authoritative core reference required.
// Defines the e200 lbdx instruction.
// [Req: SRS023]
def LBDX : XForm_1<31, 515, (outs gprc:$RST), (ins gprc:$RA, gprc:$RB),
                   "lbdx $RST, $RA, $RB", IIC_LdStLoad, []>;
// LHDX is the instruction lhdx.
// PDF p. 859 lists lhdx extended opcode 546, and PDF p. 910 shows the same bits. PDF p. 826 lists 790. The definition uses 547.
// The definition text is unchanged.
//
// Requirements:
//   SRS023
//
// References:
//   Freescale:
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf
//     EREF 2.0, Rev. 0, 09/2011
//     Opcode or feature table
//     PDF p. 859
//     lhdx
//
// Applicability:
//   e200 core-specific instruction lhdx.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   IMPLEMENTATION_MISMATCH
//
// Verification:
//   The cited page was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// lhdx loads a halfword from address (rB) into rT, zero-extended, and sends
// the decoration in rA with the access (31/547).
// FIXME: Authoritative core reference required.
// Defines the e200 lhdx instruction.
// [Req: SRS023]
def LHDX : XForm_1<31, 547, (outs gprc:$RST), (ins gprc:$RA, gprc:$RB),
                   "lhdx $RST, $RA, $RB", IIC_LdStLoad, []>;
// LWDX is the instruction lwdx.
// PDF p. 859 lists lwdx as primary opcode 31 and extended opcode 579.
// The definition text is unchanged.
//
// Requirements:
//   SRS023
//
// References:
//   Freescale:
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf
//     EREF 2.0, Rev. 0, 09/2011
//     Opcode or feature table
//     PDF p. 859
//     lwdx
//
// Applicability:
//   e200 core-specific instruction lwdx.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The cited page was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// lwdx loads a word from address (rB) into rT and sends the decoration in rA
// with the access (31/579).
// FIXME: Authoritative core reference required.
// Defines the e200 lwdx instruction.
// [Req: SRS023]
def LWDX : XForm_1<31, 579, (outs gprc:$RST), (ins gprc:$RA, gprc:$RB),
                   "lwdx $RST, $RA, $RB", IIC_LdStLoad, []>;
}
let Predicates = [IsBookE, HasDecoratedCacheBypass] in {
// LBDCBX is the instruction lbdcbx.
// PDF p. 244 lists lbdx and does not list lbdcbx. A search of this manual found no lbdcbx.
// The definition text is unchanged.
//
// Requirements:
//   SRS023
//
// References:
//   Freescale:
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf
//     EREF 2.0, Rev. 0, 09/2011
//     Opcode or feature table
//     PDF p. 244
//     lbdcbx
//
// Applicability:
//   e200 core-specific instruction lbdcbx.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SOURCE_MISSING
//
// Verification:
//   The cited page was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// lbdcbx is lbdx with instruction bit 30 clear (31/514). It treats the
// access as cache inhibited, whatever the storage attributes are.
// FIXME: Authoritative core reference required.
// Defines the e200 lbdcbx instruction.
// [Req: SRS023]
def LBDCBX : XForm_1<31, 514, (outs gprc:$RST), (ins gprc:$RA, gprc:$RB),
                     "lbdcbx $RST, $RA, $RB", IIC_LdStLoad, []>;
// LHDCBX is the instruction lhdcbx.
// PDF p. 244 lists lhdx and does not list lhdcbx. A search of this manual found no lhdcbx.
// The definition text is unchanged.
//
// Requirements:
//   SRS023
//
// References:
//   Freescale:
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf
//     EREF 2.0, Rev. 0, 09/2011
//     Opcode or feature table
//     PDF p. 244
//     lhdcbx
//
// Applicability:
//   e200 core-specific instruction lhdcbx.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SOURCE_MISSING
//
// Verification:
//   The cited page was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// lhdcbx is lhdx with instruction bit 30 clear (31/546). It treats the
// access as cache inhibited, whatever the storage attributes are.
// FIXME: Authoritative core reference required.
// Defines the e200 lhdcbx instruction.
// [Req: SRS023]
def LHDCBX : XForm_1<31, 546, (outs gprc:$RST), (ins gprc:$RA, gprc:$RB),
                     "lhdcbx $RST, $RA, $RB", IIC_LdStLoad, []>;
// LWDCBX is the instruction lwdcbx.
// PDF p. 244 lists lwdx and does not list lwdcbx. A search of this manual found no lwdcbx.
// The definition text is unchanged.
//
// Requirements:
//   SRS023
//
// References:
//   Freescale:
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf
//     EREF 2.0, Rev. 0, 09/2011
//     Opcode or feature table
//     PDF p. 244
//     lwdcbx
//
// Applicability:
//   e200 core-specific instruction lwdcbx.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SOURCE_MISSING
//
// Verification:
//   The cited page was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// lwdcbx is lwdx with instruction bit 30 clear (31/578). It treats the
// access as cache inhibited, whatever the storage attributes are.
// FIXME: Authoritative core reference required.
// Defines the e200 lwdcbx instruction.
// [Req: SRS023]
def LWDCBX : XForm_1<31, 578, (outs gprc:$RST), (ins gprc:$RA, gprc:$RB),
                     "lwdcbx $RST, $RA, $RB", IIC_LdStLoad, []>;
}
} // mayLoad = 1

let mayStore = 1 in {
let Predicates = [IsBookE, HasDecoratedStorage] in {
// STBDX is the instruction stbdx.
// PDF p. 860 lists stbdx as primary opcode 31 and extended opcode 643.
// The definition text is unchanged.
//
// Requirements:
//   SRS023
//
// References:
//   Freescale:
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf
//     EREF 2.0, Rev. 0, 09/2011
//     Opcode or feature table
//     PDF p. 860
//     stbdx
//
// Applicability:
//   e200 core-specific instruction stbdx.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The cited page was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// stbdx stores the low byte of rS to address (rB) and sends the decoration
// in rA with the access (31/643).
// FIXME: Authoritative core reference required.
// Defines the e200 stbdx instruction.
// [Req: SRS023]
def STBDX : XForm_8<31, 643, (outs), (ins gprc:$RST, gprc:$RA, gprc:$RB),
                    "stbdx $RST, $RA, $RB", IIC_LdStStore, []>;
// STHDX is the instruction sthdx.
// PDF p. 860 lists sthdx as primary opcode 31 and extended opcode 675.
// The definition text is unchanged.
//
// Requirements:
//   SRS023
//
// References:
//   Freescale:
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf
//     EREF 2.0, Rev. 0, 09/2011
//     Opcode or feature table
//     PDF p. 860
//     sthdx
//
// Applicability:
//   e200 core-specific instruction sthdx.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The cited page was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// sthdx stores the low halfword of rS to address (rB) and sends the
// decoration in rA with the access (31/675).
// FIXME: Authoritative core reference required.
// Defines the e200 sthdx instruction.
// [Req: SRS023]
def STHDX : XForm_8<31, 675, (outs), (ins gprc:$RST, gprc:$RA, gprc:$RB),
                    "sthdx $RST, $RA, $RB", IIC_LdStStore, []>;
// STWDX is the instruction stwdx.
// PDF p. 860 lists stwdx as primary opcode 31 and extended opcode 707.
// The definition text is unchanged.
//
// Requirements:
//   SRS023
//
// References:
//   Freescale:
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf
//     EREF 2.0, Rev. 0, 09/2011
//     Opcode or feature table
//     PDF p. 860
//     stwdx
//
// Applicability:
//   e200 core-specific instruction stwdx.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The cited page was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// stwdx stores rS to address (rB) and sends the decoration in rA with the
// access (31/707).
// FIXME: Authoritative core reference required.
// Defines the e200 stwdx instruction.
// [Req: SRS023]
def STWDX : XForm_8<31, 707, (outs), (ins gprc:$RST, gprc:$RA, gprc:$RB),
                    "stwdx $RST, $RA, $RB", IIC_LdStStore, []>;
// DSN is the instruction dsn.
// PDF p. 815 lists dsn as primary opcode 31 and extended opcode 473. The definition uses 483.
// The definition text is unchanged.
//
// Requirements:
//   SRS023
//
// References:
//   Freescale:
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf
//     EREF 2.0, Rev. 0, 09/2011
//     Opcode or feature table
//     PDF p. 815
//     dsn
//
// Applicability:
//   e200 core-specific instruction dsn.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   IMPLEMENTATION_MISMATCH
//
// Verification:
//   The cited page was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// dsn sends the decoration in rA to address (rB) with no data. It is treated
// like a store for translation, ordering and debug.
// FIXME: Authoritative core reference required.
// FIXME: EREF 2.0 gives extended opcode 473; Power ISA 2.07B and NXP GNU as
// give 483, which is used here.
// Defines the e200 dsn instruction.
// [Req: SRS023]
def DSN : XForm_1a<31, 483, (outs), (ins gprc:$RA, gprc:$RB),
                   "dsn $RA, $RB", IIC_LdStStore, []>;
}
let Predicates = [IsBookE, HasDecoratedCacheBypass] in {
// STBDCBX is the instruction stbdcbx.
// PDF p. 244 lists stbdx and does not list stbdcbx. A search of this manual found no stbdcbx.
// The definition text is unchanged.
//
// Requirements:
//   SRS023
//
// References:
//   Freescale:
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf
//     EREF 2.0, Rev. 0, 09/2011
//     Opcode or feature table
//     PDF p. 244
//     stbdcbx
//
// Applicability:
//   e200 core-specific instruction stbdcbx.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SOURCE_MISSING
//
// Verification:
//   The cited page was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// stbdcbx is stbdx with instruction bit 30 clear (31/642). It treats the
// access as cache inhibited, whatever the storage attributes are.
// FIXME: Authoritative core reference required.
// Defines the e200 stbdcbx instruction.
// [Req: SRS023]
def STBDCBX : XForm_8<31, 642, (outs), (ins gprc:$RST, gprc:$RA, gprc:$RB),
                      "stbdcbx $RST, $RA, $RB", IIC_LdStStore, []>;
// STHDCBX is the instruction sthdcbx.
// PDF p. 244 lists the decorated stores and does not list sthdcbx.
// The definition text is unchanged.
//
// Requirements:
//   SRS023
//
// References:
//   Freescale:
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf
//     EREF 2.0, Rev. 0, 09/2011
//     Opcode or feature table
//     PDF p. 244
//     sthdcbx
//
// Applicability:
//   e200 core-specific instruction sthdcbx.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SOURCE_MISSING
//
// Verification:
//   The cited page was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// sthdcbx is sthdx with instruction bit 30 clear (31/674). It treats the
// access as cache inhibited, whatever the storage attributes are.
// FIXME: Authoritative core reference required.
// Defines the e200 sthdcbx instruction.
// [Req: SRS023]
def STHDCBX : XForm_8<31, 674, (outs), (ins gprc:$RST, gprc:$RA, gprc:$RB),
                      "sthdcbx $RST, $RA, $RB", IIC_LdStStore, []>;
// STWDCBX is the instruction stwdcbx.
// PDF p. 244 lists stwdx and does not list stwdcbx. A search of this manual found no stwdcbx.
// The definition text is unchanged.
//
// Requirements:
//   SRS023
//
// References:
//   Freescale:
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf
//     EREF 2.0, Rev. 0, 09/2011
//     Opcode or feature table
//     PDF p. 244
//     stwdcbx
//
// Applicability:
//   e200 core-specific instruction stwdcbx.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SOURCE_MISSING
//
// Verification:
//   The cited page was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Encoding traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// stwdcbx is stwdx with instruction bit 30 clear (31/706). It treats the
// access as cache inhibited, whatever the storage attributes are.
// FIXME: Authoritative core reference required.
// Defines the e200 stwdcbx instruction.
// [Req: SRS023]
def STWDCBX : XForm_8<31, 706, (outs), (ins gprc:$RST, gprc:$RA, gprc:$RB),
                      "stwdcbx $RST, $RA, $RB", IIC_LdStStore, []>;
}
} // mayStore = 1
} // hasSideEffects = 1
