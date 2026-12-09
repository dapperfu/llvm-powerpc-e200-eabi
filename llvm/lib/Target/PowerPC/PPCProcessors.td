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
// The e200z4251n3 model is the Main Core_0 named in MPC5744PRM File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
// section 14.1, and AN4802 Table 2 prints that same core for File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
// MPC5744P revision 2. Section 14.2 says the core is variable-length File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
// encoding only and that the base fixed-length PowerISA 2.06 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
// instruction set is not directly supported. The model line still File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
// enables Book E instructions, which this comment leaves unchanged. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
// File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
// Requirements: File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
//   SRS001, SRS004, SRS006, SRS008. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
// File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
// References: File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
//   NXP: File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
//     e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
//     Document: MPC5744PRM File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
//     Revision: Rev. 6, inside the Rev. 6.1, 10/2017 set File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
//     Date: 06/2016 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
//     Section: 14.1 Introduction and 14.2 Overview of e200z4251n3 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
//     and e200z424 cores File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
//     Page: 355 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
//     PDF Page: 717 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
//     Main Core_0 uses an e200z4251n3 core. Checker Core_0s is an File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
//     e200z424 core in lock step. The cores have 32-bit general File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
//     purpose registers and an EFPU2 APU. The base fixed-length File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
//     instruction set is not directly supported. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
//     Section: 14.3 Features File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
//     Page: 356 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
//     PDF Page: 718 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
//     Lists the EFPU2 APU, a memory protection unit, and the File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
//     lightweight signal processing extension APU. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
//     e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
//     Document: AN4802 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
//     Revision: Rev 0 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
//     Date: 10/2013 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
//     Section: Table 2 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
//     Page: 2 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
//     PDF Page: 2 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
//     MPC5744P revision 2 Core 0 is e200z4251n3 and the lock-step File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
//     core is e200z424. Revision 1, marked by footnote 3, is File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
//     e200z4201n3. Original publisher: Freescale Semiconductor. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
//     Page: 2 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
//     PDF Page: 2 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
//     Footnote 3: this revision is not intended for production. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
// File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
// Applicability: File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
//   Chip: MPC5744P File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
//   Silicon: revision 2 in AN4802 Table 2. The cited RM pages do File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
//   not name a mask. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
//   Core: e200z4251n3 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
//   Restrictions: FeatureBookE remains on the model line. Tables File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
//   15-5 and 15-6, section 15.9, chapter 34, and Figure 15-1 were File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
//   not rechecked. The schedule model was not rechecked. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
// File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
// Errata: File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
//   UNAVAILABLE. No MPC5744P mask-set errata file is in File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
//   e200_references/chips/. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
// File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
// Reference Assessment: File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
//   IMPLEMENTATION_MISMATCH File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
// File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
// Verification: File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
//   clang/test/Driver/ppc-e200.c checks -mcpu=e200z4251n3. This File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
//   commit did not run that test. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
// File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
// Functional Safety: File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
//   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
//   Evidence: Device-to-core configuration traceability. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
//   Review: AI-assisted reference check only. Independent human File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
//   review is outstanding. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 718
// Implements: SRS004
// Implements: SRS006
// Implements: SRS001
// Implements: SRS008
def : ProcessorModel<"e200z4251n3", PPCE200Z4Model,
                  [DirectiveE200, FeatureBookE, FeatureVLE, FeatureISEL,
                   FeatureMSYNC, FeatureMFTB, FeatureEFPU2,
                   FeatureOnlyScalarEFP, FeatureLSP, FeaturePartwordAtomic,
                   FeatureDNH, FeatureVolatileContext, FeatureVLESC,
                   FeatureMPU, FeatureDecoratedCacheBypass]>;
// The e200z425n3 model is the processor the tree uses for the
// MPC5743R main core. MPC5746RRM section 8.1 prints that spelling
// with VLE, EFPU2, and an LSP APU, and Table 2-1 names the
// MPC5743R. AN5234 Table 5 prints Core 0 as e200z425 with an
// e200z424 lock-step core, and no cited page names a silicon
// revision.
//
// Requirements:
//   SRS180.
//
// References:
//   NXP:
//     chips/MPC5746RRM.pdf
//     Document: MPC5746RRM
//     Revision: Rev. 6, 03/2016, inside the Rev. 6.2, 06/2017 set
//     Date: 03/2016 on the cited pages; set date 06/2017
//     Section: 2.5 Core features; 2.8 Feature list, Table 2-1;
//     7.1 Introduction; 8.1 Overview of the e200z425n3 core
//     Page: 100, 102, 103, 149, 157
//     PDF Page: 697, 699, 700, 746, 754
//     Section 8.1 prints e200z425n3 with VLE, EFPU2, and an LSP
//     APU. Section 7.1 says Main Core_0 and Main Core_1 use an
//     e200z425n3 core and Checker Core_0s is an e200z424 lock-step
//     core. Section 2.5 prints two e200z425 CPUs and one e200z424.
//     Table 2-1 names an MPC5743R column. These pages do not name
//     a silicon revision. The Rev. 6 pages name Freescale as the
//     publisher. The set cover names NXP.
//     chips/MPC5743R Single-Core Initialization [AN5234].pdf
//     Document number: AN5234
//     Revision: Rev. 2
//     Date: May 2016
//     Section: 2.3 MPC574xR cores, Table 5
//     Page: 8
//     PDF Page: 8
//     Table 5 prints MPC5743R Core 0 and Core 1 as e200z425.
//     Core C is an e200z424 lock-step core and cannot be used as
//     a standalone core. Table 5 does not print e200z425n3.
//
// Applicability:
//   Chip: MPC5743R
//   Silicon: unavailable
//   Core: e200z425n3
//   Restrictions: The model line is unchanged. FeatureLSP remains.
//   NoSchedModel is unchanged.
//
// Errata:
//   UNAVAILABLE. No MPC5743R or MPC5746R mask-set errata file is
//   in e200_references/chips/.
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   clang/test/Driver/ppc-e200z425n3.c checks -mcpu=e200z425n3.
//   This commit did not run that test.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Device-to-core configuration traceability.
//   Review: AI-assisted reference check only. Independent human
//   review is outstanding.
// Implements: SRS180
def : ProcessorModel<"e200z425n3", NoSchedModel,
                  [DirectiveE200, FeatureVLE, FeatureEFPU2,
                   FeatureOnlyScalarEFP, FeatureLSP]>;
// Implements: SRS237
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
// The e200z710n3 of MPC5777M revision 2.0 (production).
// Reference:
//   Document: MPC5777M Reference Manual
//   Document ID: MPC5777MRM Rev. 4.3
//   File: e200_references/chips/MPC5777M Reference Manual Rev 4.3
//         [MPC5777MRM].pdf
//   Chapter: 13 (core complex), 15 (e200z710n3)
//   Section: 15.1 — single-issue 32-bit Power ISA 2.06 VLE, 32-bit GPRs,
//            EFPU2 scalar in the GPRs; no standalone e200z710 core RM exists
//            or is required (architecture is embedded in the device RM).
//   Document: AN4802 Rev. 0 Table 2/3 — Rev2 production; Single Issue;
//            Book E No; SPE/LSP No; EFPU Scalar. Must not inherit dual-issue
//            from preproduction e200z720n3 (Rev1, out of scope).
// Implements: SRS232
// Implements: SRS233
// Implements: SRS235
def : ProcessorModel<"e200z710n3", PPCE200Z710Model,
                  [DirectiveE200, FeatureVLE, FeatureEFPU2,
                   FeatureOnlyScalarEFP]>;
// The e200z7260n3 computation core of the S32R274 (Core_1 and Core_2) and of
// the S32R372 (both computation cores). Not the e200z760: that core implements
// Book E and VLE. This core's Book E support is No.
// Reference:
//   reference/chips/S32R274/S32R274-Series-Reference-Manual-4.pdf
//   Document: S32R274 Reference Manual
//   Revision: Rev. 4, 05/2018
//   Chapter: 13, 15, 20
//   Section: 15.1, 20.1
//   Table: Table 13-1
//   Behavior: VLE only, dual issue, 64-bit GPR file, SPE version 2.1, EFPU2.
//             Chapter 20 is "signal processing engine, version 2.1" and uses
//             the 64-bit GPRs. SPE and EFPU share SPEFSCR, including the
//             high-half status bits. AN4802 Rev. 0 Table 3 records this core
//             as 32x64, SPE2, vector floating point, Book E No.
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
// e200z6 PowerPC Core RM, Rev. 0: Table 3-1, 3.3, 3.6.1, 3.6.3, 3.6.4. SPE
// APU and single-precision scalar and vector embedded floating point. This
// manual does not describe VLE. The multiply-add instructions are only on the
// e200z6 parts with VLE (EB689 Table 1), so FeatureEFPMulAdd is not set.
// Chapter 7 is the pipeline, shared with e200z6vle.
def : ProcessorModel<"e200z6", PPCE200Z6Model,
                  [DirectiveE200, FeatureBookE, FeatureISEL, FeatureMSYNC,
                   FeatureMFTB, FeatureSPFP]>;
// MPC5566RM, Rev. 2, Table 1-1 names the core e200z6 and sets VLE to yes.
// Section 3.4 cites the addendum titled "e200z6 with VLE" (e200z6RMAD1).
// The manual prints no second part number. e200z6vle is the compiler
// spelling of that title. Book E is the default instruction set: VLE is
// selected per page, so FeatureVLE stays off and -mvle turns it on.
// EB689 Table 1 adds the eight multiply-add instructions on e200z6 parts
// that implement VLE. Section 3.3.6 is SPE plus scalar and vector
// single-precision floating point. SPE2 and EFPU2 are absent. The pipeline
// is the e200z6 pipeline (MPC5566RM 1.5.1).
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
