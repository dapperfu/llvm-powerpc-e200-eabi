//===-- PPCProcessors.td - PowerPC Processor Definitions ---*- tablegen -*-===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//

//===----------------------------------------------------------------------===//
// PowerPC processors supported.
//

def : Processor<"generic", G3Itineraries, [Directive32, FeatureHardFloat,
                                           FeatureMFTB]>;
def : ProcessorModel<"440", PPC440Model, [Directive440, FeatureISEL,
                                          FeatureFRES, FeatureFRSQRTE,
                                          FeatureICBT, FeatureBookE,
                                          FeatureMSYNC, FeatureMFTB]>;
def : ProcessorModel<"450", PPC440Model, [Directive440, FeatureISEL,
                                          FeatureFRES, FeatureFRSQRTE,
                                          FeatureICBT, FeatureBookE,
                                          FeatureMSYNC, FeatureMFTB]>;
def : Processor<"601", G3Itineraries, [Directive601, FeatureFPU]>;
def : Processor<"602", G3Itineraries, [Directive602, FeatureFPU,
                                       FeatureMFTB]>;
def : Processor<"603", G3Itineraries, [Directive603,
                                       FeatureFRES, FeatureFRSQRTE,
                                       FeatureMFTB]>;
def : Processor<"603e", G3Itineraries, [Directive603,
                                        FeatureFRES, FeatureFRSQRTE,
                                        FeatureMFTB]>;
def : Processor<"603ev", G3Itineraries, [Directive603,
                                         FeatureFRES, FeatureFRSQRTE,
                                         FeatureMFTB]>;
def : Processor<"604", G3Itineraries, [Directive604,
                                       FeatureFRES, FeatureFRSQRTE,
                                       FeatureMFTB]>;
def : Processor<"604e", G3Itineraries, [Directive604,
                                        FeatureFRES, FeatureFRSQRTE,
                                        FeatureMFTB]>;
def : Processor<"620", G3Itineraries, [Directive620,
                                       FeatureFRES, FeatureFRSQRTE,
                                       FeatureMFTB]>;
def : Processor<"750", G4Itineraries, [Directive750,
                                       FeatureFRES, FeatureFRSQRTE,
                                       FeatureMFTB]>;
def : Processor<"g3", G3Itineraries, [Directive750,
                                      FeatureFRES, FeatureFRSQRTE,
                                      FeatureMFTB]>;
def : Processor<"7400", G4Itineraries, [Directive7400, FeatureAltivec,
                                        FeatureFRES, FeatureFRSQRTE,
                                        FeatureMFTB]>;
def : Processor<"g4", G4Itineraries, [Directive7400, FeatureAltivec,
                                      FeatureFRES, FeatureFRSQRTE,
                                      FeatureMFTB]>;
def : Processor<"7450", G4PlusItineraries, [Directive7400, FeatureAltivec,
                                            FeatureFRES, FeatureFRSQRTE,
                                            FeatureMFTB]>;
def : Processor<"g4+", G4PlusItineraries, [Directive7400, FeatureAltivec,
                                           FeatureFRES, FeatureFRSQRTE,
                                           FeatureMFTB]>;

def : ProcessorModel<"970", G5Model,
                  [Directive970, FeatureAltivec,
                   FeatureMFOCRF, FeatureFSqrt,
                   FeatureFRES, FeatureFRSQRTE, FeatureSTFIWX,
                   Feature64BitSupport /*, Feature64BitRegs */,
                   FeatureMFTB]>;
// Defines the g5 instruction.
def : ProcessorModel<"g5", G5Model,
                  [Directive970, FeatureAltivec,
                   FeatureMFOCRF, FeatureFSqrt, FeatureSTFIWX,
                   FeatureFRES, FeatureFRSQRTE,
                   Feature64BitSupport /*, Feature64BitRegs */,
                   FeatureMFTB, DeprecatedDST]>;
// e200 cores. Each feature list follows that core's reference manual. The
// family models e200z1, e200z3 and e200z6 are those family manuals. e200z4 is
// not a processor: e200z4RM, Rev. 0, supports e200z446n3, and that is the
// model below. The name e200z7 is not a processor. None of these is the
// e200z760 or the e200z759n3. FeatureVLE stays off on e200z446n3 because that
// core also executes Book E pages.

// The e200z0 is single-issue and VLE-only, with 32-bit GPRs and no FPRs.
// Section 3.7 defines isel, and section 3.4 defines msync.
// FeatureVLE implies Book E, and the model sets FeatureMFTB. The manual does not.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf
//     e200z0CORERM, Rev. 0, 4/2008
//     Section 1.1, printed p. 1-1
//     PDF p. 23
//     VLE-only, single-issue, 32-bit GPRs
//     e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf
//     e200z0CORERM, Rev. 0, 4/2008
//     Register model, printed p. 2-4
//     PDF p. 34
//     FPR0-FPR31 and FPSCR are absent
//     e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf
//     e200z0CORERM, Rev. 0, 4/2008
//     Section 3.7
//     PDF p. 57
//     isel APU
//     e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf
//     e200z0CORERM, Rev. 0, 4/2008
//     Table 3-3, printed p. 3-6
//     PDF p. 60
//     TBU and TBL unimplemented
//
// Applicability:
//   Core: e200z0. e200z0h is the next model.
//   Schedule: PPCE200Z0Model. Chapter 4 was not compared instruction by instruction.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   IMPLEMENTATION_MISMATCH
//
// Verification:
//   SRD-001 records FeatureMFTB. SRD-005 records the Book E implication.
//   This header commit did not run llvm-lit.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Processor-model traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Core: e200z0. e200z0h is the next model.
// [Reference: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf, p. 23, Table 3-3]
def : ProcessorModel<"e200z0", PPCE200Z0Model,
                  [DirectiveE200, FeatureVLE, FeatureISEL, FeatureMSYNC,
                   FeatureMFTB]>;
// The e200z0h adds a branch target buffer, a 4-entry instruction buffer, and a separate data bus.
// It is otherwise the same VLE-only core as the e200z0, including isel and no FPRs.
// It also sets FeatureMFTB, and FeatureVLE implies Book E. SRD-001 and SRD-005 already record both.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf
//     e200z0CORERM, Rev. 0, 4/2008
//     Section 1.1, printed p. 1-1
//     PDF p. 23
//     Branch target buffer and a separate data bus, e200z0h only
//     e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf
//     e200z0CORERM, Rev. 0, 4/2008
//     Printed p. 1-2
//     PDF p. 24
//     Four-entry instruction buffer on e200z0h
//     e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf
//     e200z0CORERM, Rev. 0, 4/2008
//     Section 3.5
//     PDF p. 57
//     Branch prediction uses the branch target buffer
//
// Applicability:
//   Core: e200z0h. Not the e200z0 model.
//   Schedule: PPCE200Z0Model. Chapter 4 was not compared instruction by instruction.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   IMPLEMENTATION_MISMATCH
//
// Verification:
//   SRD-001 and SRD-005 name this model with e200z0.
//   This header commit did not run llvm-lit.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Processor-model traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// The e200z0h adds a branch target buffer, a 4-entry instruction buffer, and a separate data bus.
// [Reference: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf, p. 23, Section 1.1]
def : ProcessorModel<"e200z0h", PPCE200Z0Model,
                  [DirectiveE200, FeatureVLE, FeatureISEL, FeatureMSYNC,
                   FeatureMFTB]>;
// The e200z1 is a single-issue 32-bit Book E core with 32-bit GPRs and the VLE APU.
// Section 3.9 defines the isel APU. Book E floating-point instructions are not supported.
// The model does not set FeatureVLE. That gap is SRD-006.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/cores/e200z1 Power Architecture Core Reference Manual [e200z1RM].pdf
//     e200z1RM, Rev. 0, 09/2008
//     Section 1.1, printed p. 1-1
//     PDF p. 21
//     Single-issue Book E core with 32-bit GPRs and the VLE APU
//     e200_references/cores/e200z1 Power Architecture Core Reference Manual [e200z1RM].pdf
//     e200z1RM, Rev. 0, 09/2008
//     Section 3.9
//     PDF p. 58
//     Freescale EIS isel APU
//
// Applicability:
//   Core: e200z1. NoSchedModel. This is not a family name for another core.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   IMPLEMENTATION_MISMATCH
//
// Verification:
//   SRD-006 records the missing FeatureVLE.
//   This header commit did not run llvm-lit.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Processor-model traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// The e200z1 is a single-issue 32-bit Book E core with 32-bit GPRs and the VLE APU.
// [Reference: e200_references/cores/e200z1 Power Architecture Core Reference Manual [e200z1RM].pdf, p. 21, Section 3.9]
def : ProcessorModel<"e200z1", NoSchedModel,
                  [DirectiveE200, FeatureBookE, FeatureISEL, FeatureMSYNC,
                   FeatureMFTB]>;
// The e200z3 is single-issue, with 64-bit GPRs, the VLE category, and embedded floating point.
// The model sets the single-precision and multiply-add flags and does not set FeatureVLE or FeatureGPR64File.
// Those two gaps are SRD-007 and SRD-002. The feature list was not changed.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/cores/e200z3 Power Architecture Core Reference Manual [e200z3coreRM].pdf
//     e200z3coreRM, Rev. 2, 06/2008
//     Printed p. 1-3
//     PDF p. 35
//     Single-issue design with 64-bit GPRs
//     e200_references/cores/e200z3 Power Architecture Core Reference Manual [e200z3coreRM].pdf
//     e200z3coreRM, Rev. 2, 06/2008
//     Feature list, printed p. 1-4
//     PDF p. 36
//     VLE category
//     e200_references/cores/e200z3 Power Architecture Core Reference Manual [e200z3coreRM].pdf
//     e200z3coreRM, Rev. 2, 06/2008
//     Section 3.10.6, printed p. 3-15
//     PDF p. 143
//     Scalar and vector single-precision floating point
//
// Applicability:
//   Core: e200z3. The same manual also names e200z335, which is not a model.
//   Schedule: NoSchedModel.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   IMPLEMENTATION_MISMATCH
//
// Verification:
//   SRD-002 records the register file. SRD-007 records FeatureVLE.
//   This header commit did not run llvm-lit.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Processor-model traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// The e200z3 is single-issue, with 64-bit GPRs, the VLE category, and embedded floating point.
// [Reference: e200_references/cores/e200z3 Power Architecture Core Reference Manual [e200z3coreRM].pdf, p. 35, Section 3.10.6]
def : ProcessorModel<"e200z3", NoSchedModel,
                  [DirectiveE200, FeatureBookE, FeatureISEL, FeatureMSYNC,
                   FeatureMFTB, FeatureSPFP, FeatureEFPMulAdd]>;
// The e200z446n3 manual describes a dual-issue core with 64-bit GPRs and VLE.
// This model sets EFPU2, part-word atomics, debug notify halt, and volatile context.
// It sets neither FeatureGPR64File nor FeatureVLE. Those gaps are SRD-003 and SRD-008.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
//     e200z4RM, Rev. 0, 10/2009
//     Printed p. 1-1
//     PDF p. 43
//     Dual-issue, 64-bit GPRs, e200z446n3
//     e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
//     e200z4RM, Rev. 0, 10/2009
//     PDF p. 44
//     VLE category in addition to the base embedded category
//     e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
//     e200z4RM, Rev. 0, 10/2009
//     Section 2.1, printed p. 2-1
//     PDF p. 57
//     GPRs extended to 64 bits for SPE
//
// Applicability:
//   Core: e200z446n3. e200z4 is not a separate model.
//   Schedule: NoSchedModel. The opened page says dual-issue.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   IMPLEMENTATION_MISMATCH
//
// Verification:
//   SRD-003 records the register file. SRD-008 records FeatureVLE.
//   DNH, volatile context, EFPU opcodes, and part-word reservations were read on other pages of this manual.
//   This header commit did not run llvm-lit.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Processor-model traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// The e200z446n3 manual describes a dual-issue core with 64-bit GPRs and VLE.
// [Reference: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf, p. 43, Section 2.1]
def : ProcessorModel<"e200z446n3", NoSchedModel,
                  [DirectiveE200, FeatureBookE, FeatureISEL, FeatureMSYNC,
                   FeatureMFTB, FeatureEFPU2, FeaturePartwordAtomic,
                   FeatureDNH, FeatureVolatileContext]>;
// The e200z4d model sets FeatureGPR64File and does not set
// FeatureVLE. RM0032 section 18.1 says this SPC56EL60 core is a
// dual-issue e200z4d with 64-bit GPRs and that it implements VLE
// and the SPE category. The page does not name a silicon mask.
//
// Requirements:
//   MISSING - Derived device-specific requirement requires formal
//   allocation.
//
// References:
//   STMicroelectronics:
//     chips/SPC56EL60 Reference Manual [RM0032].pdf
//     Document: RM0032
//     Revision: DocID15265 Rev 13
//     Date: February 2014
//     Section: 18.1 Overview
//     Page: 405
//     PDF Page: 405
//     The e200z4d core is a dual-issue 32-bit design with 64-bit
//     GPRs. It implements the variable-length encoding category
//     and the signal processing extension category. The page does
//     not name a silicon revision. The front matter prints
//     www.st.com. The cover title is the SPC56EL60 family.
//
// Applicability:
//   Chip: SPC56EL60
//   Silicon: unavailable
//   Core: e200z4d
//   Restrictions: The model line is unchanged. It sets
//   FeatureGPR64File and does not set FeatureVLE. The page also
//   lists the SPE category, and the model line has no SPE feature.
//
// Errata:
//   UNAVAILABLE. No SPC56EL60 mask-set errata file was opened for
//   this comment.
//
// Reference Assessment:
//   IMPLEMENTATION_MISMATCH
//
// Verification:
//   The model line is unchanged. This commit did not run a test.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Device-to-core configuration traceability.
//   Review: AI-assisted reference check only. Independent human
//   review is outstanding.
// The model line is unchanged. This commit did not run a test.
def : ProcessorModel<"e200z4d", NoSchedModel,
                  [DirectiveE200, FeatureBookE, FeatureISEL, FeatureMSYNC,
                   FeatureMFTB, FeatureEFPU2, FeaturePartwordAtomic,
                   FeatureDNH, FeatureVolatileContext, FeatureGPR64File]>;
// The e200z448n3 model sets FeatureGPR64File and does not set
// FeatureVLE. RM0029 section 1.4.2 says the SPC564A74xx and
// SPC564A80xx use an e200z448n3 with variable-length encoding and
// thirty-two 64-bit GPRs. The page also lists an SPE APU, and it
// does not name a silicon mask.
//
// Requirements:
//   MISSING - Derived device-specific requirement requires formal
//   allocation.
//
// References:
//   STMicroelectronics:
//     chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf
//     Document: RM0029
//     Revision: Doc ID 15177 Rev 8
//     Date: September 2013
//     Section: 1.4.2 e200z4 core
//     Page: 74
//     PDF Page: 74
//     SPC564A74xx and SPC564A80xx devices have an e200z448n3 core.
//     The bullets include variable-length encoding, thirty-two
//     64-bit general purpose registers, an SPE APU, and
//     single-precision floating point, scalar and vector. The page
//     does not name a silicon revision. The cover prints www.st.com.
//
// Applicability:
//   Chip: SPC564A74xx and SPC564A80xx
//   Silicon: unavailable
//   Core: e200z448n3
//   Restrictions: The model line is unchanged. It sets
//   FeatureGPR64File and does not set FeatureVLE. The page lists
//   an SPE APU, and the model line has no SPE feature.
//
// Errata:
//   UNAVAILABLE. No SPC564A74xx or SPC564A80xx mask-set errata
//   file was opened for this comment.
//
// Reference Assessment:
//   IMPLEMENTATION_MISMATCH
//
// Verification:
//   The model line is unchanged. This commit did not run a test.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Device-to-core configuration traceability.
//   Review: AI-assisted reference check only. Independent human
//   review is outstanding.
// SPC564A74xx and SPC564A80xx devices have an e200z448n3 core.
def : ProcessorModel<"e200z448n3", PPCE200Z448Model,
                  [DirectiveE200, FeatureBookE, FeatureISEL, FeatureMSYNC,
                   FeatureMFTB, FeatureEFPU2, FeaturePartwordAtomic,
                   FeatureDNH, FeatureVolatileContext, FeatureGPR64File]>;
// The e200z4251n3 model sets FeatureBookE and FeatureVLE.
// MPC5744PRM section 14.2 says Main Core_0 uses an e200z4251n3 and
// that the fixed-length instruction set is not directly supported,
// and section 14.3 lists EFPU2 and LSP. AN4802 Table 3 prints Book
// E as No for this core, and neither page names a silicon mask.
//
// Requirements:
//   MISSING - Derived device-specific requirement requires formal
//   allocation.
//
// References:
//   NXP:
//     chips/MPC5744P Reference Manual [MPC5744PRM].pdf
//     Document: MPC5744PRM
//     Revision: Rev. 6, 06/2016, inside the Rev. 6.1, 10/2017 set
//     Date: 06/2016 on the cited pages; set date 10/2017
//     Section: 14.2 Overview of e200z4251n3 and e200z424 cores;
//     14.3 Features
//     Page: 355, 356
//     PDF Page: 717, 718
//     Main Core_0 uses an e200z4251n3. The cores are dual-issue
//     32-bit Power VLE designs, and the base fixed-length
//     instruction set is not directly supported. Section 14.3
//     lists EFPU2 and LSP. These pages do not name a silicon
//     revision. The cited pages name NXP as the publisher.
//     cores/MPC57xx e200zx Core Differences [AN4802].pdf
//     Document: AN4802
//     Revision: Rev 0
//     Date: 10/2013
//     Section: Table 3
//     Page: 4
//     PDF Page: 4
//     The MPC5744P revision 2.0 Core 0 row lists e200z4251n3 with
//     Book E No, dual issue, 32x32, LSP, and scalar floating point.
//     Revision 2.0 in the table is not a silicon mask. The page
//     names Freescale as the publisher. This is a core note beside
//     MPC5744PRM.
//
// Applicability:
//   Chip: MPC5744P
//   Silicon: unavailable
//   Core: e200z4251n3
//   Restrictions: The model line is unchanged. It sets
//   FeatureBookE. The chip page says the fixed-length set is not
//   directly supported, and AN4802 prints Book E as No.
//
// Errata:
//   UNAVAILABLE. No MPC5744P mask-set errata file was opened for
//   this comment.
//
// Reference Assessment:
//   IMPLEMENTATION_MISMATCH
//
// Verification:
//   The model line is unchanged. This commit did not run a test.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Device-to-core configuration traceability.
//   Review: AI-assisted reference check only. Independent human
//   review is outstanding.
// Book E No, dual issue, 32x32, LSP, and scalar floating point.
// [Req: SRS004]
// Defined in the 32-bit big-endian PowerPC target (powerpc).
// Implements: SRS003
def : ProcessorModel<"e200z4251n3", PPCE200Z4Model,
                  [DirectiveE200, FeatureBookE, FeatureVLE, FeatureISEL,
                   FeatureMSYNC, FeatureMFTB, FeatureEFPU2,
                   FeatureOnlyScalarEFP, FeatureLSP, FeaturePartwordAtomic,
                   FeatureDNH, FeatureVolatileContext, FeatureVLESC,
                   FeatureMPU, FeatureDecoratedCacheBypass]>;
// The e200z425n3 model sets FeatureVLE, FeatureEFPU2, and
// FeatureLSP. MPC5746RRM section 7.1 says the main cores use an
// e200z425n3, and section 8.1 says that core is a PowerISA 2.06 VLE
// design with EFPU2 and LSP. Table 2-1 has an MPC5743R column, and
// these pages do not name a silicon mask.
//
// Requirements:
//   MISSING - Derived device-specific requirement requires formal
//   allocation.
//
// References:
//   NXP:
//     chips/MPC5746RRM.pdf
//     Document: MPC5746RRM
//     Revision: Rev. 6, 03/2016, inside the Rev. 6.2, 06/2017 set
//     Date: 03/2016 on the cited pages; set date 06/2017
//     Section: 7.1 Introduction; 8.1 Overview of the e200z425n3
//     core; Table 2-1 Features list
//     Page: 149, 157, 102
//     PDF Page: 746, 754, 699
//     Section 7.1 says Main Core_0 and Main Core_1 use an
//     e200z425n3, and Checker Core_0s is an e200z424. Section 8.1
//     says the e200z425n3 is a dual-issue 32-bit PowerISA 2.06 VLE
//     design with EFPU2 and LSP. Table 2-1 has an MPC5743R column.
//     These pages do not name a silicon revision. The cited pages
//     name Freescale. The set cover names NXP.
//
// Applicability:
//   Chip: MPC5743R, in the MPC5746R manual
//   Silicon: unavailable
//   Core: e200z425n3
//   Restrictions: The model line is unchanged. AN4802 Table 3
//   rows that print e200z425n3 name the MPC5746M and a future
//   device, so those rows are not the authority for this model.
//
// Errata:
//   UNAVAILABLE. No MPC5743R or MPC5746R mask-set errata file was
//   opened for this comment.
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The model line is unchanged. This commit did not run a test.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Device-to-core configuration traceability.
//   Review: AI-assisted reference check only. Independent human
//   review is outstanding.
// The model line is unchanged. This commit did not run a test.
// [Req: SRS180]
def : ProcessorModel<"e200z425n3", NoSchedModel,
                  [DirectiveE200, FeatureVLE, FeatureEFPU2,
                   FeatureOnlyScalarEFP, FeatureLSP]>;
// The e200z425Bn3 model sets FeatureVLE, FeatureEFPU2, and
// FeatureLSP. MPC5777MRM section 7.2 says Peripheral Core_2
// employs an e200z425Bn3. AN4802 Table 3 prints that core on the
// MPC5777M revision 1.0 row with Book E No, LSP, and scalar
// floating point, and neither page names a silicon mask.
//
// Requirements:
//   MISSING - Derived device-specific requirement requires formal
//   allocation.
//
// References:
//   NXP:
//     chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf
//     Document: MPC5777MRM
//     Revision: Rev. 4, 04/2015, inside the Rev. 4.3, 01/2017 set
//     Date: 04/2015 on the cited page; set date 01/2017
//     Section: 7.2 Core modules, Table 7-1
//     Page: 195
//     PDF Page: 251
//     Peripheral Core_2 employs an e200z425Bn3 and is generally
//     used to control various I/O modules. The page does not name
//     a silicon revision. The cited page names NXP as the
//     publisher.
//     cores/MPC57xx e200zx Core Differences [AN4802].pdf
//     Document: AN4802
//     Revision: Rev 0
//     Date: 10/2013
//     Section: Table 3
//     Page: 4
//     PDF Page: 4
//     The MPC5777M revision 1.0 Core 2 row lists e200z425Bn3 with
//     Book E No, dual issue, 32x32, LSP, and scalar floating
//     point. Revision 1.0 in the table is not a silicon mask.
//     The page names Freescale as the publisher. This is a core
//     note beside MPC5777MRM.
//
// Applicability:
//   Chip: MPC5777M
//   Silicon: unavailable
//   Core: e200z425Bn3
//   Restrictions: The model line is unchanged. Table 7-1 does
//   not list LSP or EFPU2. The AN4802 feature row is revision
//   1.0.
//
// Errata:
//   UNAVAILABLE. No MPC5777M mask-set errata file was opened for
//   this comment.
//
// Reference Assessment:
//   SINGLE_PARTIAL
//
// Verification:
//   The model line is unchanged. This commit did not run a test.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Device-to-core configuration traceability.
//   Review: AI-assisted reference check only. Independent human
//   review is outstanding.
// The model line is unchanged. This commit did not run a test.
// Implements: SRS237
def : ProcessorModel<"e200z425Bn3", NoSchedModel,
                  [DirectiveE200, FeatureVLE, FeatureEFPU2,
                   FeatureOnlyScalarEFP, FeatureLSP]>;
// The e200z4256n3 model sets FeatureVLE and FeatureEFPU2 and
// does not set FeatureLSP. RM0452 section 2.1.2 says the
// SPC58xHx shells use e200z4256n3 cores and that those cores
// include LSP, and section 14.1 says the fixed-length
// instruction set is not directly supported. Table 2 prints
// e200z4256, the chapter header says e200z4d, and these pages
// do not name a silicon mask.
//
// Requirements:
//   MISSING - Derived device-specific requirement requires formal
//   allocation.
//
// References:
//   STMicroelectronics:
//     chips/SPC58 H Line Reference Manual [RM0452].pdf
//     Document: RM0452
//     Revision: Rev 4
//     Date: June 2021
//     Section: 2.1.2 Core features; Table 2; 14.1 Overview of
//     the e200z4256n3, e200z4246 cores
//     Page: 58, 425
//     PDF Page: 58, 425
//     Table 2 lists Main Core_0, Main Core_2, and Main Core_1
//     as e200z4256, and Checker Core_2s as e200z4246. Section
//     2.1.2 then names e200z4256n3 and says all of those cores
//     include LSP. Section 14.1 says they are dual-issue 32-bit
//     Power VLE designs with 32-bit GPRs and EFPU2, and that
//     the fixed-length instruction set is not directly
//     supported. The chapter header says e200z4d. The cover
//     names SPC58xHx and does not print SPC58NH92. The pages
//     name no silicon revision. The cover prints www.st.com.
//     chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf
//     Document: DS12304
//     Revision: Rev 5
//     Date: June 2021
//     Section: Features; Part number
//     Page: 1, 2
//     PDF Page: 1, 2
//     The features list says high performance e200z4 triple
//     core. The part-number table includes SPC58NH92. It does
//     not print e200z4256n3. The cover prints www.st.com.
//
// Applicability:
//   Chip: SPC58xHx. DS12304 lists the SPC58NH92 orderable.
//   Silicon: unavailable
//   Core: e200z4256n3. The checker e200z4246 is not this model.
//   Restrictions: The model line is unchanged. It does not set
//   FeatureLSP. RM0452 does not print SPC58NH92.
//
// Errata:
//   UNAVAILABLE. No SPC58xHx mask-set errata file was opened
//   for this comment.
//
// Reference Assessment:
//   IMPLEMENTATION_MISMATCH
//
// Verification:
//   The model line is unchanged. This commit did not run a test.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Device-to-core configuration traceability.
//   Review: AI-assisted reference check only. Independent human
//   review is outstanding.
// Chip: SPC58xHx. DS12304 lists the SPC58NH92 orderable.
def : ProcessorModel<"e200z4256n3", PPCE200Z4256Model,
                  [DirectiveE200, FeatureVLE, FeatureEFPU2,
                   FeatureOnlyScalarEFP]>;
// The e200z4204n3 model sets FeatureVLE and
// FeatureOnlyScalarEFP. MPC5748GRM section 58.1 says this
// device uses two e200z4204n3 cores and that all cores are
// 32-bit PowerISA 2.06 VLE designs. AN4802 Table 3 prints
// Book E as No and floating point as Scalar for that core,
// and neither page names a silicon mask.
//
// Requirements:
//   MISSING - Derived device-specific requirement requires formal
//   allocation.
//
// References:
//   NXP:
//     chips/MPC5748G Reference Manual [MPC5748GRM].pdf
//     Document: MPC5748GRM
//     Revision: Rev. 7.1
//     Date: 01/2019
//     Section: 58.1 Overview of the e200z210n3 and
//     e200z4204n3 cores
//     Page: 2867
//     PDF Page: 2867
//     This device uses two e200z4204n3 cores and one
//     e200z210n3 core. All cores implement a 32-bit PowerISA
//     2.06 VLE design with 32-bit GPRs. The z4204n3 core is
//     dual-issue. The page does not state floating-point
//     hardware or a silicon revision. The cited page names
//     NXP as the publisher.
//     cores/MPC57xx e200zx Core Differences [AN4802].pdf
//     Document: AN4802
//     Revision: Rev 0
//     Date: 10/2013
//     Section: Table 3
//     Page: 4
//     PDF Page: 4
//     The MPC5748G revision 1.0 row continues as e200z4204n3
//     with Book E No, dual issue, 32x32, and floating point
//     Scalar. Revision 1.0 in the table is not a silicon
//     mask. The page names Freescale as the publisher. This
//     is a core note beside MPC5748GRM.
//
// Applicability:
//   Chip: MPC5748G
//   Silicon: unavailable
//   Core: e200z4204n3
//   Restrictions: The model line is unchanged. Section 58.1
//   does not state floating-point hardware.
//
// Errata:
//   UNAVAILABLE. No MPC5748G mask-set errata file was opened
//   for this comment.
//
// Reference Assessment:
//   SINGLE_PARTIAL
//
// Verification:
//   The model line is unchanged. This commit did not run a test.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Device-to-core configuration traceability.
//   Review: AI-assisted reference check only. Independent human
//   review is outstanding.
// The model line is unchanged. This commit did not run a test.
// [Req: SRS203]
def : ProcessorModel<"e200z4204n3", PPCE200Z4204Model,
                  [DirectiveE200, FeatureVLE, FeatureOnlyScalarEFP]>;
// The e200z4201n3 model sets FeatureVLE and FeatureEFPU2.
// AN4802 Table 3 lists that core for MPC5744P revision 1.0 and
// for the MPC5775K, with Book E No and floating point Scalar.
// No opened chip manual prints e200z4201n3, and the table does
// not name a silicon mask.
//
// Requirements:
//   MISSING - Derived device-specific requirement requires formal
//   allocation.
//
// References:
//   NXP:
//     cores/MPC57xx e200zx Core Differences [AN4802].pdf
//     Document: AN4802
//     Revision: Rev 0
//     Date: 10/2013
//     Section: Table 3
//     Page: 4
//     PDF Page: 4
//     The MPC5744P revision 1.0 Core 0 row and the MPC5775K
//     Core 0 row list e200z4201n3, Book E No, dual issue,
//     32x32, and floating point Scalar. Revision cells are not
//     silicon masks. The page names Freescale as the publisher.
//     This note does not replace a chip manual.
//     chips/MPC5744P Reference Manual [MPC5744PRM].pdf
//     Document: MPC5744PRM
//     Revision: Rev. 6.1 on the set cover
//     Date: 10/2017 on the set cover
//     Section: full-text search
//     Page: unavailable
//     PDF Page: unavailable
//     A text search of this manual found no e200z4201 string.
//     chips/S32R274 Series Reference Manual Rev 4 (truncated
//     download) [S32R274RM].pdf
//     Document: S32R274RM
//     Revision: unavailable
//     Date: unavailable
//     Section: unavailable
//     Page: unavailable
//     PDF Page: unavailable
//     The file does not open. No page was read.
//
// Applicability:
//   Chip: unavailable. AN4802 names MPC5744P revision 1.0 and
//   the MPC5775K. No MPC5775K manual is in
//   e200_references/chips.
//   Silicon: unavailable
//   Core: e200z4201n3
//   Restrictions: The model line is unchanged.
//
// Errata:
//   UNAVAILABLE. No mask-set errata file was opened for this
//   comment.
//
// Reference Assessment:
//   SOURCE_MISSING
//
// Verification:
//   The model line is unchanged. This commit did not run a test.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Device-to-core configuration traceability.
//   Review: AI-assisted reference check only. Independent human
//   review is outstanding.
// This note does not replace a chip manual.
def : ProcessorModel<"e200z4201n3", PPCE200Z4201Model,
                  [DirectiveE200, FeatureVLE, FeatureISEL, FeatureMSYNC,
                   FeatureEFPU2, FeatureOnlyScalarEFP, FeaturePartwordAtomic,
                   FeatureDNH, FeatureVLESC, FeatureMPU,
                   FeatureDecoratedCacheBypass]>;
// The e200z210n3 model sets FeatureVLE. MPC5748GRM section
// 58.1 says this device uses one e200z210n3 core and that all
// cores are 32-bit PowerISA 2.06 VLE designs, and the note says
// the z210n3 core is single-issue. AN4802 Table 3 prints Book E
// as No and floating point as No for that core, and neither
// page names a silicon mask.
//
// Requirements:
//   MISSING - Derived device-specific requirement requires formal
//   allocation.
//
// References:
//   NXP:
//     chips/MPC5748G Reference Manual [MPC5748GRM].pdf
//     Document: MPC5748GRM
//     Revision: Rev. 7.1
//     Date: 01/2019
//     Section: 58.1 Overview of the e200z210n3 and
//     e200z4204n3 cores
//     Page: 2867
//     PDF Page: 2867
//     This device uses one e200z210n3 core. All cores implement
//     a 32-bit PowerISA 2.06 VLE design with 32-bit GPRs. The
//     z210n3 core is single-issue. The page does not state
//     floating-point hardware or a silicon revision. The cited
//     page names NXP as the publisher.
//     cores/MPC57xx e200zx Core Differences [AN4802].pdf
//     Document: AN4802
//     Revision: Rev 0
//     Date: 10/2013
//     Section: Table 3
//     Page: 3
//     PDF Page: 3
//     The MPC5748G revision 1.0 Core 2 row lists e200z210n3
//     with Book E No, single issue, lockstep No, 32x32, signal
//     processing No, saturation No, and floating point No.
//     Revision 1.0 in the table is not a silicon mask. The page
//     names Freescale as the publisher. This is a core note
//     beside MPC5748GRM.
//
// Applicability:
//   Chip: MPC5748G
//   Silicon: unavailable
//   Core: e200z210n3
//   Restrictions: The model line is unchanged. Section 58.1
//   does not state floating-point hardware.
//
// Errata:
//   UNAVAILABLE. No MPC5748G mask-set errata file was opened
//   for this comment.
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The model line is unchanged. This commit did not run a test.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Device-to-core configuration traceability.
//   Review: AI-assisted reference check only. Independent human
//   review is outstanding.
// The model line is unchanged. This commit did not run a test.
// [Req: SRS204]
def : ProcessorModel<"e200z210n3", PPCE200Z210Model,
                  [DirectiveE200, FeatureVLE]>;
// The e200z710n3 model sets FeatureVLE, FeatureEFPU2, and
// FeatureOnlyScalarEFP. MPC5777MRM section 15.1 says this
// core is a single-issue 32-bit Power ISA 2.06 VLE design
// with 32-bit GPRs and an EFPU2 APU for single-precision
// operations on those registers, and Table 7-1 says Main
// Core_0 and Main Core_1 use that core. AN4802 Table 3
// prints Book E as No and floating point as Scalar, and
// section 15.1 does not name a silicon mask.
//
// Requirements:
//   MISSING - Derived device-specific requirement requires formal
//   allocation.
//
// References:
//   NXP:
//     chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf
//     Document: MPC5777MRM
//     Revision: Rev. 4.3 on the set cover. The cited pages
//     say Rev. 4, 04/2015.
//     Date: 01/2017 on the set cover
//     Section: 7.2 Table 7-1
//     Page: 195
//     PDF Page: 251
//     Main Core_0 and Main Core_1 use an e200z710n3 core.
//     Checker Core_0s is a lockstep checker of Main Core_0.
//     The page does not name a silicon revision. The cited
//     page names NXP as the publisher.
//     Section: 15.1 Overview of the e200z710n3 core
//     Page: 551
//     PDF Page: 607
//     The e200z710n3 is a single-issue 32-bit Power ISA 2.06
//     VLE design with 32-bit GPRs. An EFPU2 APU supports
//     single-precision operations using those registers. The
//     page does not say the fixed-length set is unsupported
//     and does not name a silicon revision.
//     cores/MPC57xx e200zx Core Differences [AN4802].pdf
//     Document: AN4802
//     Revision: Rev 0
//     Date: 10/2013
//     Section: Table 3
//     Page: 4
//     PDF Page: 4
//     The MPC5777M revision 2.0 Core 0/1 row lists e200z710n3
//     with Book E No, single issue, lockstep Delayed, 32x32,
//     signal processing No, saturation Yes, and floating point
//     Scalar. The revision cell is not a silicon mask. The
//     page names Freescale as the publisher. This is a core
//     note beside MPC5777MRM.
//
// Applicability:
//   Chip: MPC5777M
//   Silicon: unavailable
//   Core: e200z710n3
//   Restrictions: The model line is unchanged. Section 15.1
//   does not state a silicon revision.
//
// Errata:
//   UNAVAILABLE. No MPC5777M mask-set errata file was opened
//   for this comment.
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The model line is unchanged. This commit did not run a test.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Device-to-core configuration traceability.
//   Review: AI-assisted reference check only. Independent human
//   review is outstanding.
// The model line is unchanged. This commit did not run a test.
// [Req: SRS232]
def : ProcessorModel<"e200z710n3", PPCE200Z710Model,
                  [DirectiveE200, FeatureVLE, FeatureEFPU2,
                   FeatureOnlyScalarEFP]>;
// The e200z7260n3 model sets FeatureVLE, FeatureSPE2, and
// FeatureGPR64File. AN4802 Table 3 lists that core for the
// MPC5775K, with Book E No, 32x64 registers, SPE2, and
// floating point Vector. No MPC5775K manual is in the
// collection, the S32R274 PDF does not open, and the table
// does not name a silicon mask.
//
// Requirements:
//   MISSING - Derived device-specific requirement requires formal
//   allocation.
//
// References:
//   NXP:
//     cores/MPC57xx e200zx Core Differences [AN4802].pdf
//     Document: AN4802
//     Revision: Rev 0
//     Date: 10/2013
//     Section: Table 3
//     Page: 4
//     PDF Page: 4
//     The MPC5775K revision 1.0/1.1 Core 1/2 row lists
//     e200z7260n3 with Book E No, dual issue, lockstep No,
//     32x64, signal processing SPE2, saturation No, and
//     floating point Vector. Revision cells are not silicon
//     masks. The page names Freescale as the publisher. This
//     note does not replace a chip manual.
//     chips/S32R274 Series Reference Manual Rev 4 (truncated
//     download) [S32R274RM].pdf
//     Document: S32R274RM
//     Revision: unavailable
//     Date: unavailable
//     Section: unavailable
//     Page: unavailable
//     PDF Page: unavailable
//     The file does not open. No page was read. It is not
//     cited as naming this core.
//
// Applicability:
//   Chip: unavailable. AN4802 names the MPC5775K. No MPC5775K
//   manual is in e200_references/chips.
//   Silicon: unavailable
//   Core: e200z7260n3
//   Restrictions: The model line is unchanged.
//
// Errata:
//   UNAVAILABLE. No mask-set errata file was opened for this
//   comment.
//
// Reference Assessment:
//   SOURCE_MISSING
//
// Verification:
//   The model line is unchanged. This commit did not run a test.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Device-to-core configuration traceability.
//   Review: AI-assisted reference check only. Independent human
//   review is outstanding.
// Restrictions: The model line is unchanged.
def : ProcessorModel<"e200z7260n3", PPCE200Z7260Model,
                  [DirectiveE200, FeatureVLE, FeatureISEL, FeatureMSYNC,
                   FeatureEFPU2, FeatureSPE2, FeatureGPR64File,
                   FeaturePartwordAtomic, FeatureDNH, FeatureVLESC,
                   FeatureMPU, FeatureDecoratedCacheBypass]>;
// The e200z759n3 manual describes a dual-issue core with 64-bit GPRs, VLE, and an SPE APU.
// The model sets those register and VLE flags and does not set FeatureSPE2.
// NoSchedModel does not record the dual issue, and the other flags were not on this page.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf
//     e200z759n3CRM, Rev. 2, January 2015
//     Section 1.1, printed p. 23
//     PDF p. 21
//     Dual-issue PowerISA 2.06 core with 64-bit GPRs, VLE, and SPE
//
// Applicability:
//   Core: e200z759n3.
//   Schedule: NoSchedModel.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_PARTIAL
//
// Verification:
//   PDF page 21 was read.
//   This header commit did not run llvm-lit.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Processor-model traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// The e200z759n3 manual describes a dual-issue core with 64-bit GPRs, VLE, and an SPE APU.
// [Req: SRS214]
// [Reference: e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf, p. 21, Section 1.1]
def : ProcessorModel<"e200z759n3", NoSchedModel,
                  [DirectiveE200, FeatureBookE, FeatureVLE, FeatureISEL,
                   FeatureMSYNC, FeatureMFTB, FeatureEFPU2,
                   FeaturePartwordAtomic, FeatureDNH, FeatureVolatileContext,
                   FeatureGPR64File]>;
// e200z760RM supports the e200z760n3. This definition's token is e200z760.
// The opened pages describe a dual-issue core, 64-bit GPRs, VLE, and SPE version 2.1.
// Flags other than those four were not checked on the opened pages.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf
//     e200z760RM, Rev. 2, 06/2012
//     PDF p. 44
//     Dual-issue Power ISA core with 64-bit GPRs
//     e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf
//     e200z760RM, Rev. 2, 06/2012
//     PDF p. 45
//     VLE category
//     e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf
//     e200z760RM, Rev. 2, 06/2012
//     Chapter 6, printed p. 6-1
//     PDF p. 274
//     Signal processing engine version 2.1
//
// Applicability:
//   Core token: e200z760. Manual support name: e200z760n3.
//   Schedule: PPCE200Z760Model. Not compared with a latency table.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_PARTIAL
//
// Verification:
//   PDF pages 44, 45, and 274 were read.
//   This header commit did not run llvm-lit.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Processor-model traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// The opened pages describe a dual-issue core, 64-bit GPRs, VLE, and SPE version 2.1.
// [Req: SRS213]
def : ProcessorModel<"e200z760", PPCE200Z760Model,
                  [DirectiveE200, FeatureBookE, FeatureVLE, FeatureISEL,
                   FeatureMSYNC, FeatureMFTB, FeatureEFPU2, FeatureSPE2,
                   FeaturePartwordAtomic, FeatureDNH, FeatureVolatileContext,
                   FeatureGPR64File]>;
// The e200z6 is a single-issue 32-bit Book E core with 64-bit GPRs.
// The opened manual has no VLE string, and the model leaves FeatureVLE unset.
// The model also leaves FeatureGPR64File unset. That gap is SRD-010.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
//     e200z6RM, Rev. 0, 6/2004
//     Chapter 1
//     PDF p. 27
//     Single-issue Book E core with 64-bit GPRs
//     e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
//     e200z6RM, Rev. 0, 6/2004
//     Printed p. 3-15
//     PDF p. 135
//     Scalar and vector single-precision forms
//
// Applicability:
//   Core: e200z6. The VLE variant is e200z6vle.
//   Schedule: PPCE200Z6Model. It was not compared with a latency table.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   IMPLEMENTATION_MISMATCH
//
// Verification:
//   SRD-010 records the register file.
//   This header commit did not run llvm-lit.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Processor-model traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// The e200z6 is a single-issue 32-bit Book E core with 64-bit GPRs.
def : ProcessorModel<"e200z6", PPCE200Z6Model,
                  [DirectiveE200, FeatureBookE, FeatureISEL, FeatureMSYNC,
                   FeatureMFTB, FeatureSPFP]>;
// This model is the e200z6 with VLE named by the 2006 addendum.
// That page says the core implements the variable-length encoding APU.
// The model does not set FeatureVLE. That gap is SRD-011.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/cores/Addendum to the e200z6 PowerPC Core Reference Manual [e200z6RMAD1].pdf
//     Addendum, 2006
//     Section 1.1 change
//     PDF p. 1
//     e200z6 with VLE implements the VLE APU
//
// Applicability:
//   Core: e200z6vle. The base core without VLE is e200z6.
//   Schedule: PPCE200Z6Model, shared with e200z6.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   IMPLEMENTATION_MISMATCH
//
// Verification:
//   SRD-011 records FeatureVLE.
//   This header commit did not run llvm-lit.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Processor-model traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// This model is the e200z6 with VLE named by the 2006 addendum.
def : ProcessorModel<"e200z6vle", PPCE200Z6Model,
                  [DirectiveE200, FeatureBookE, FeatureISEL, FeatureMSYNC,
                   FeatureMFTB, FeatureSPFP, FeatureEFPMulAdd]>;
def : ProcessorModel<"e500", PPCE500Model,
                  [DirectiveE500,
                   FeatureICBT, FeatureBookE,
                   FeatureISEL, FeatureMFTB, FeatureMSYNC, FeatureSPE]>;
def : ProcessorModel<"e500mc", PPCE500mcModel,
                  [DirectiveE500mc,
                   FeatureSTFIWX, FeatureICBT, FeatureBookE,
                   FeatureISEL, FeatureMFTB]>;
def : ProcessorModel<"e5500", PPCE5500Model,
                  [DirectiveE5500, FeatureMFOCRF, Feature64BitSupport,
                   FeatureSTFIWX, FeatureICBT, FeatureBookE,
                   FeatureISEL, FeatureMFTB]>;
def : ProcessorModel<"a2", PPCA2Model,
                  [DirectiveA2, FeatureICBT, FeatureBookE, FeatureMFOCRF,
                   FeatureFCPSGN, FeatureFSqrt, FeatureFRE, FeatureFRES,
                   FeatureFRSQRTE, FeatureFRSQRTES, FeatureRecipPrec,
                   FeatureSTFIWX, FeatureLFIWAX,
                   FeatureFPRND, FeatureFPCVT, FeatureISEL,
                   FeatureSlowPOPCNTD, FeatureCMPB, FeatureLDBRX,
                   Feature64BitSupport /*, Feature64BitRegs */, FeatureMFTB,
                   FeatureISA2_06]>;
def : ProcessorModel<"pwr3", G5Model,
                  [DirectivePwr3, FeatureAltivec,
                   FeatureFRES, FeatureFRSQRTE, FeatureMFOCRF,
                   FeatureSTFIWX, Feature64BitSupport]>;
def : ProcessorModel<"pwr4", G5Model,
                  [DirectivePwr4, FeatureAltivec, FeatureMFOCRF,
                   FeatureFSqrt, FeatureFRES, FeatureFRSQRTE,
                   FeatureSTFIWX, Feature64BitSupport, FeatureMFTB]>;
def : ProcessorModel<"pwr5", G5Model,
                  [DirectivePwr5, FeatureAltivec, FeatureMFOCRF,
                   FeatureFSqrt, FeatureFRE, FeatureFRES,
                   FeatureFRSQRTE, FeatureFRSQRTES,
                   FeatureSTFIWX, Feature64BitSupport,
                   FeatureMFTB, DeprecatedDST]>;
def : ProcessorModel<"pwr5x", G5Model,
                  [DirectivePwr5x, FeatureAltivec, FeatureMFOCRF,
                   FeatureFSqrt, FeatureFRE, FeatureFRES,
                   FeatureFRSQRTE, FeatureFRSQRTES,
                   FeatureSTFIWX, FeatureFPRND, Feature64BitSupport,
                   FeatureMFTB, DeprecatedDST]>;
def : ProcessorModel<"pwr6", G5Model,
                  [DirectivePwr6, FeatureAltivec,
                   FeatureMFOCRF, FeatureFCPSGN, FeatureFSqrt, FeatureFRE,
                   FeatureFRES, FeatureFRSQRTE, FeatureFRSQRTES,
                   FeatureRecipPrec, FeatureSTFIWX, FeatureLFIWAX, FeatureCMPB,
                   FeatureFPRND, Feature64BitSupport /*, Feature64BitRegs */,
                   FeatureMFTB, DeprecatedDST]>;
def : ProcessorModel<"pwr6x", G5Model,
                  [DirectivePwr5x, FeatureAltivec, FeatureMFOCRF,
                   FeatureFCPSGN, FeatureFSqrt, FeatureFRE, FeatureFRES,
                   FeatureFRSQRTE, FeatureFRSQRTES, FeatureRecipPrec,
                   FeatureSTFIWX, FeatureLFIWAX, FeatureCMPB,
                   FeatureFPRND, Feature64BitSupport,
                   FeatureMFTB, DeprecatedDST]>;
def : ProcessorModel<"pwr7", P7Model, ProcessorFeatures.P7Features>;
def : ProcessorModel<"pwr8", P8Model, ProcessorFeatures.P8Features>;
def : ProcessorModel<"pwr9", P9Model, ProcessorFeatures.P9Features>;
def : ProcessorModel<"pwr10", P10Model, ProcessorFeatures.P10Features>;
def : ProcessorModel<"pwr11", P10Model, ProcessorFeatures.P11Features>;
// No scheduler model for future CPU.
def : ProcessorModel<"future", NoSchedModel,
                  ProcessorFeatures.FutureFeatures>;
def : Processor<"ppc", G3Itineraries, [Directive32, FeatureHardFloat,
                                       FeatureMFTB]>;
def : Processor<"ppc32", G3Itineraries, [Directive32, FeatureHardFloat,
                                         FeatureMFTB]>;
def : ProcessorModel<"ppc64", G5Model,
                  [Directive64, FeatureAltivec,
                   FeatureMFOCRF, FeatureFSqrt, FeatureFRES,
                   FeatureFRSQRTE, FeatureSTFIWX,
                   Feature64BitSupport /*, Feature64BitRegs */,
                   FeatureMFTB]>;
def : ProcessorModel<"ppc64le", P8Model, ProcessorFeatures.P8Features>;
