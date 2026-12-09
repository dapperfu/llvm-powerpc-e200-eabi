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
def : ProcessorModel<"e200z446n3", NoSchedModel,
                  [DirectiveE200, FeatureBookE, FeatureISEL, FeatureMSYNC,
                   FeatureMFTB, FeatureEFPU2, FeaturePartwordAtomic,
                   FeatureDNH, FeatureVolatileContext]>;
// The e200z4d model uses the core name printed for the SPC56EL60. File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 407, 71, 164
// Section 18.2 says that core has signal-processing extension version File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 407, 71, 164
// 1.1 and embedded floating point version 2. The model keeps Book E, File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 407, 71, 164
// and the manual also says the core supports variable-length encoding. File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 407, 71, 164
// File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 407, 71, 164
// Requirements: File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 407, 71, 164
//   MISSING - Derived device-specific requirement requires formal File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 407, 71, 164
//   allocation. File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 407, 71, 164
// File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 407, 71, 164
// References: File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 407, 71, 164
//   STMicroelectronics: File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 407, 71, 164
//     e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 407, 71, 164
//     Document: RM0032 File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 407, 71, 164
//     Revision: DocID15265 Rev 13 File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 407, 71, 164
//     Date: February 2014 File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 407, 71, 164
//     Section: 18.2 Features File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 407, 71, 164
//     Page: 407/1454 File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 407, 71, 164
//     PDF Page: 407 File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 407, 71, 164
//     Signal processing extension unit, version 1.1, and embedded File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 407, 71, 164
//     floating-point unit, version 2, using the 64-bit general-purpose File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 407, 71, 164
//     register file. File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 407, 71, 164
//     Section: 2.5.1 High-performance e200z4d core File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 407, 71, 164
//     Page: 71/1454 File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 407, 71, 164
//     PDF Page: 71 File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 407, 71, 164
//     Full support for the Power Architecture instruction set and File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 407, 71, 164
//     variable-length encoding. File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 407, 71, 164
//     Section: 5.2 Lock Step Mode (LSM) File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 407, 71, 164
//     Page: 164/1454 File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 407, 71, 164
//     PDF Page: 164 File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 407, 71, 164
//     Both cores execute the same commands in lockstep. File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 407, 71, 164
// File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 407, 71, 164
// Applicability: File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 407, 71, 164
//   Chip: SPC56EL60 File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 407, 71, 164
//   Silicon: unavailable File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 407, 71, 164
//   Core: e200z4d File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 407, 71, 164
//   Restrictions: FeatureVLE is not on this model line. The manual File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 407, 71, 164
//   says the core supports variable-length encoding. This comment did File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 407, 71, 164
//   not search the manual for a per-instruction latency table. File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 407, 71, 164
//   NoSchedModel is unchanged. File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 407, 71, 164
// File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 407, 71, 164
// Errata: File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 407, 71, 164
//   UNAVAILABLE. No SPC56EL60 mask-set errata file is in File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 407, 71, 164
//   e200_references/chips/. File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 407, 71, 164
// File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 407, 71, 164
// Reference Assessment: File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 407, 71, 164
//   SINGLE_VERIFIED File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 407, 71, 164
// File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 407, 71, 164
// Verification: File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 407, 71, 164
//   clang/test/Driver/ppc-e200-silicon-aliases.c checks the spc56el60 File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 407, 71, 164
//   alias. This commit did not run that test. File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 407, 71, 164
// File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 407, 71, 164
// Functional Safety: File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 407, 71, 164
//   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 407, 71, 164
//   Evidence: Device-to-core configuration traceability. File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 407, 71, 164
//   Review: AI-assisted reference check only. Independent human File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 407, 71, 164
//   review is outstanding. File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 407, 71, 164
def : ProcessorModel<"e200z4d", NoSchedModel,
                  [DirectiveE200, FeatureBookE, FeatureISEL, FeatureMSYNC,
                   FeatureMFTB, FeatureEFPU2, FeaturePartwordAtomic,
                   FeatureDNH, FeatureVolatileContext, FeatureGPR64File]>;
// The e200z448n3 model is the core section 1.4.2 names for the File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74
// SPC564A80 and the SPC564A74. That section lists variable-length File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74
// encoding, thirty-two 64-bit registers, the signal-processing File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74
// extension, and single-precision floating point. It does not print File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74
// the tokens SPE 1.1 or EFPU2, and this comment leaves the model File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74
// line as it is. File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74
// File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74
// Requirements: File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74
//   MISSING - Derived device-specific requirement requires formal File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74
//   allocation. File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74
// File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74
// References: File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74
//   STMicroelectronics: File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74
//     e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74
//     Document: RM0029 File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74
//     Revision: Doc ID 15177 Rev 8 File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74
//     Date: September 2013 File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74
//     Section: 1.4.2 e200z4 core File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74
//     Page: 74/1740 File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74
//     PDF Page: 74 File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74
//     SPC564A74xx and SPC564A80xx devices have a high performance File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74
//     e200z448n3 core, with variable-length encoding, thirty-two File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74
//     64-bit general purpose registers, the signal processing File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74
//     extension APU, and single-precision floating point. File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74
// File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74
// Applicability: File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74
//   Chip: SPC564A80 and SPC564A74 File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74
//   Silicon: unavailable File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74
//   Core: e200z448n3 File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74
//   Restrictions: FeatureVLE is not on this model line. The schedule File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74
//   model was not rechecked against the manual. File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74
// File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74
// Errata: File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74
//   UNAVAILABLE. No SPC564A80 mask-set errata file is in File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74
//   e200_references/chips/. File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74
// File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74
// Reference Assessment: File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74
//   SINGLE_PARTIAL File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74
// File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74
// Verification: File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74
//   clang/test/Driver/ppc-e200-silicon-aliases.c checks the File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74
//   spc564a80 alias. This commit did not run that test. File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74
// File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74
// Functional Safety: File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74
//   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74
//   Evidence: Device-to-core configuration traceability. File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74
//   Review: AI-assisted reference check only. Independent human File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74
//   review is outstanding. File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74
def : ProcessorModel<"e200z448n3", PPCE200Z448Model,
                  [DirectiveE200, FeatureBookE, FeatureISEL, FeatureMSYNC,
                   FeatureMFTB, FeatureEFPU2, FeaturePartwordAtomic,
                   FeatureDNH, FeatureVolatileContext, FeatureGPR64File]>;
// AN4802 Table 3 lists the e200z4251n3 as Book E No, dual issue, 32x32, with LSP and scalar floating point.
// AN4802 is an application note. A core reference manual was not opened for this model.
// FeatureVLE implies Book E, and Table 3 prints Book E as No. That gap is SRD-009.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
//     AN4802, Rev 0, 10/2013
//     Section 2.1, Table 3
//     PDF p. 4
//     Book E, issue width, register width, signal processing, and floating point
//
// Applicability:
//   Core: e200z4251n3. A family name is not this model.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_PARTIAL
//
// Verification:
//   SRD-009 records the Book E column.
//   This header commit did not run llvm-lit.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Processor-model traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
def : ProcessorModel<"e200z4251n3", PPCE200Z4Model,
                  [DirectiveE200, FeatureBookE, FeatureVLE, FeatureISEL,
                   FeatureMSYNC, FeatureMFTB, FeatureEFPU2,
                   FeatureOnlyScalarEFP, FeatureLSP, FeaturePartwordAtomic,
                   FeatureDNH, FeatureVolatileContext, FeatureVLESC,
                   FeatureMPU, FeatureDecoratedCacheBypass]>;
// AN4802 Table 3 lists the e200z425n3 as Book E No, dual issue, 32x32, with LSP and scalar floating point.
// AN4802 is an application note. A core reference manual was not opened for this model.
// FeatureVLE implies Book E, and Table 3 prints Book E as No. That gap is SRD-009.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
//     AN4802, Rev 0, 10/2013
//     Section 2.1, Table 3
//     PDF p. 4
//     Book E, issue width, register width, signal processing, and floating point
//
// Applicability:
//   Core: e200z425n3. A family name is not this model.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_PARTIAL
//
// Verification:
//   SRD-009 records the Book E column.
//   This header commit did not run llvm-lit.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Processor-model traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
def : ProcessorModel<"e200z425n3", NoSchedModel,
                  [DirectiveE200, FeatureVLE, FeatureEFPU2,
                   FeatureOnlyScalarEFP, FeatureLSP]>;
// AN4802 Table 3 lists the e200z425Bn3 as Book E No, dual issue, 32x32, with LSP and scalar floating point.
// AN4802 is an application note. A core reference manual was not opened for this model.
// FeatureVLE implies Book E, and Table 3 prints Book E as No. That gap is SRD-009.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
//     AN4802, Rev 0, 10/2013
//     Section 2.1, Table 3
//     PDF p. 4
//     Book E, issue width, register width, signal processing, and floating point
//
// Applicability:
//   Core: e200z425Bn3. A family name is not this model.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_PARTIAL
//
// Verification:
//   SRD-009 records the Book E column.
//   This header commit did not run llvm-lit.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Processor-model traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
def : ProcessorModel<"e200z425Bn3", NoSchedModel,
                  [DirectiveE200, FeatureVLE, FeatureEFPU2,
                   FeatureOnlyScalarEFP, FeatureLSP]>;
// e200z4256n3 of SPC58NH92 (RM0452). VLE only, dual issue, 32-bit GPRs,
// scalar EFPU2. No SPE. LSP encodings are unpublished and are not enabled.
// Schedule is PPCE200Z4256Model (issue width only; latencies not printed).
def : ProcessorModel<"e200z4256n3", PPCE200Z4256Model,
                  [DirectiveE200, FeatureVLE, FeatureEFPU2,
                   FeatureOnlyScalarEFP]>;
// AN4802 Table 3 lists the e200z4204n3 as Book E No, dual issue, 32x32, with no signal processing and scalar floating point.
// AN4802 is an application note. A core reference manual was not opened for this model.
// FeatureVLE implies Book E, and Table 3 prints Book E as No. That gap is SRD-009.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
//     AN4802, Rev 0, 10/2013
//     Section 2.1, Table 3
//     PDF p. 4
//     Book E, issue width, register width, signal processing, and floating point
//
// Applicability:
//   Core: e200z4204n3. A family name is not this model.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_PARTIAL
//
// Verification:
//   SRD-009 records the Book E column.
//   This header commit did not run llvm-lit.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Processor-model traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
def : ProcessorModel<"e200z4204n3", PPCE200Z4204Model,
                  [DirectiveE200, FeatureVLE, FeatureOnlyScalarEFP]>;
// AN4802 Table 3 lists the e200z4201n3 as Book E No, dual issue, 32x32, with no signal processing and scalar floating point.
// AN4802 is an application note. A core reference manual was not opened for this model.
// FeatureVLE implies Book E, and Table 3 prints Book E as No. That gap is SRD-009.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
//     AN4802, Rev 0, 10/2013
//     Section 2.1, Table 3
//     PDF p. 4
//     Book E, issue width, register width, signal processing, and floating point
//
// Applicability:
//   Core: e200z4201n3. A family name is not this model.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_PARTIAL
//
// Verification:
//   SRD-009 records the Book E column.
//   This header commit did not run llvm-lit.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Processor-model traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
def : ProcessorModel<"e200z4201n3", PPCE200Z4201Model,
                  [DirectiveE200, FeatureVLE, FeatureISEL, FeatureMSYNC,
                   FeatureEFPU2, FeatureOnlyScalarEFP, FeaturePartwordAtomic,
                   FeatureDNH, FeatureVLESC, FeatureMPU,
                   FeatureDecoratedCacheBypass]>;
// AN4802 Table 3 lists the e200z210n3 as Book E No, single issue, 32x32, with no signal processing and no floating point.
// AN4802 is an application note. A core reference manual was not opened for this model.
// FeatureVLE implies Book E, and Table 3 prints Book E as No. That gap is SRD-009.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
//     AN4802, Rev 0, 10/2013
//     Section 2.1, Table 3
//     PDF p. 3
//     Book E, issue width, register width, signal processing, and floating point
//
// Applicability:
//   Core: e200z210n3. A family name is not this model.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_PARTIAL
//
// Verification:
//   SRD-009 records the Book E column.
//   This header commit did not run llvm-lit.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Processor-model traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
def : ProcessorModel<"e200z210n3", PPCE200Z210Model,
                  [DirectiveE200, FeatureVLE]>;
// AN4802 Table 3 lists the e200z710n3 as Book E No, single issue, 32x32, with no signal processing and scalar floating point.
// AN4802 is an application note. A core reference manual was not opened for this model.
// FeatureVLE implies Book E, and Table 3 prints Book E as No. That gap is SRD-009.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
//     AN4802, Rev 0, 10/2013
//     Section 2.1, Table 3
//     PDF p. 4
//     Book E, issue width, register width, signal processing, and floating point
//
// Applicability:
//   Core: e200z710n3. A family name is not this model.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_PARTIAL
//
// Verification:
//   SRD-009 records the Book E column.
//   This header commit did not run llvm-lit.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Processor-model traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
def : ProcessorModel<"e200z710n3", PPCE200Z710Model,
                  [DirectiveE200, FeatureVLE, FeatureEFPU2,
                   FeatureOnlyScalarEFP]>;
// AN4802 Table 3 lists the e200z7260n3 as Book E No, dual issue, 32x64, with SPE2 and vector floating point.
// AN4802 is an application note. A core reference manual was not opened for this model.
// FeatureVLE implies Book E, and Table 3 prints Book E as No. That gap is SRD-009.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
//     AN4802, Rev 0, 10/2013
//     Section 2.1, Table 3
//     PDF p. 4
//     Book E, issue width, register width, signal processing, and floating point
//
// Applicability:
//   Core: e200z7260n3. A family name is not this model.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_PARTIAL
//
// Verification:
//   SRD-009 records the Book E column.
//   This header commit did not run llvm-lit.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Processor-model traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
def : ProcessorModel<"e200z7260n3", PPCE200Z7260Model,
                  [DirectiveE200, FeatureVLE, FeatureISEL, FeatureMSYNC,
                   FeatureEFPU2, FeatureSPE2, FeatureGPR64File,
                   FeaturePartwordAtomic, FeatureDNH, FeatureVLESC,
                   FeatureMPU, FeatureDecoratedCacheBypass]>;
// The e200z759n3 of e200z759n3CRM, Rev. 2 (January 2015),
// e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf.
// Chapter 1 (printed pages 23-24, PDF pages
// 21-22): 32-bit PowerISA 2.06, the VLE category, a 64-bit GPR file, EFPU2,
// and SPE 1.1. Chapter 6 (printed page 261, PDF page 259) is SPE version 1.1,
// not SPE 2.1. Register model (printed page 33, PDF page 31): thirty-two
// 64-bit GPRs; Book E integer instructions use the low 32 bits; no classic
// FPRs. Chapter 3: ISEL (3.9), msync, enhanced reservations, debug notify
// halt (3.10.1) and volatile context save/restore (3.14). No other spelling
// selects this core. This is not the e200z4 family model.
// HARD STOP on scheduling: no SchedMachineModel is attached. Do not guess
// latencies or issue width from a different e200z7 derivative.
// Implements: SRS214
// Implements: SRS216
def : ProcessorModel<"e200z759n3", NoSchedModel,
                  [DirectiveE200, FeatureBookE, FeatureVLE, FeatureISEL,
                   FeatureMSYNC, FeatureMFTB, FeatureEFPU2,
                   FeaturePartwordAtomic, FeatureDNH, FeatureVolatileContext,
                   FeatureGPR64File]>;
// The e200z760 of e200z760RM, Rev. 2 (06/2012). The cover (PDF page 1) names
// the supported core e200z760n3. That spelling is this one model and is not
// another processor. Chapter 1 (printed page 1-2, PDF page 45): a 32-bit
// Power ISA core and the VLE category. Register model (printed page 2-4, PDF
// page 63): thirty-two 64-bit GPRs, no classic FPRs, embedded integer
// instructions use the low 32 bits. Chapter 5 (printed page 5-1, PDF page
// 160): EFPU2. Chapter 6 (printed pages 6-1 and 6-2, PDF pages 274-275): SPE
// version 2.1 and the 64-bit register file. Chapter 3: isel (3.9), msync
// (3.5), enhanced reservations (3.13), debug notify halt (3.10.1) and
// volatile context save/restore (3.14). This is not the e200z7 family model.
// Implements: SRS213
// Implements: SRS215
// e200z760RM, Rev. 2, tables 4-1 through 4-4 and section 6.3.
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
