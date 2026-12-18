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

// Purpose: Select each e200 core by the spelling its capability requirement names.
// Rationale: e200z0 and e200z0h use PPCE200Z0Model. e200z760 uses PPCE200Z760Model. Every other e200 row that names NoSchedModel stays there, because SRS256 forbids inventing latencies.
// Assumptions: Unknown capability cells are left unset. FeatureEFPU2 is set only when SPE is not Prohibited, because that feature implies SPE. FeatureMFTB stays off on e200z0 because TBU and TBL are unimplemented.
// Constraints: These definitions do not change the feature lists of the baseline processors above.
// Reference: [Req: SRS001], plans/2026-12-10_open-code-requirements.md
// Reference: [Req: SRS006], plans/2026-12-10_open-code-requirements.md
// Reference: [Req: SRS263], plans/2026-12-10_open-code-requirements.md
// Reference: [Req: SRS264], plans/2026-12-10_open-code-requirements.md
// Reference: [Req: SRS265], plans/2026-12-10_open-code-requirements.md
// Reference: [Req: SRS266], plans/2026-12-10_open-code-requirements.md
// Reference: [Req: SRS267], plans/2026-12-10_open-code-requirements.md
// Reference: [Req: SRS268], plans/2026-12-10_open-code-requirements.md
// Reference: [Req: SRS269], plans/2026-12-10_open-code-requirements.md
// Reference: [Req: SRS270], plans/2026-12-10_open-code-requirements.md
// Reference: [Req: SRS271], plans/2026-12-10_open-code-requirements.md
// Reference: [Req: SRS272], plans/2026-12-10_open-code-requirements.md
// Reference: [Req: SRS273], plans/2026-12-10_open-code-requirements.md
// Reference: [Req: SRS274], plans/2026-12-10_open-code-requirements.md
// Reference: [Req: SRS275], plans/2026-12-10_open-code-requirements.md
// Reference: [Req: SRS276], plans/2026-12-10_open-code-requirements.md
// Reference: [Req: SRS277], plans/2026-12-10_open-code-requirements.md
// Reference: [Req: SRS277], plans/2026-12-10_e200z760n3-core.md
// Reference: e200_references/cores/e200z760n3.pdf, section 1.1, Table 4-3, Tables 5-13 and 5-14, Table 5-15
// Reference: [Req: SRS278], plans/2026-12-10_open-code-requirements.md
// Reference: [Req: SRS279], plans/2026-12-10_open-code-requirements.md
// Reference: [Req: SRS280], plans/2026-12-10_open-code-requirements.md
// Reference: [Req: SRS281], plans/2026-12-10_open-code-requirements.md
// Reference: [Req: SRS282], plans/2026-12-10_open-code-requirements.md
// Reference: [Req: SRS272], plans/2026-12-10_an4802-scalar-fp.md
// Reference: e200_references/instructions/AN4802.pdf, Table 3
// Reference: [Req: SRS239], plans/2026-12-10_lsp-spe2.md
// Reference: e200_references/instructions/LSPAPURM.pdf, Table 15
// Reference: [Req: SRS218], plans/2026-12-10_open-code-requirements.md
// Reference: [Req: SRS235], plans/2026-12-10_open-code-requirements.md
// Reference: e200_references/cores/E200Z0.pdf, Table 4-2
// Reference: Req: SRS263, plans/2026-12-10_e200z0-core.md
// Reference: Req: SRS264, plans/2026-12-10_e200z0-core.md
// Purpose: Give each e200 core the encodings and floating point its reference manual describes.
// Rationale: e200z3, e200z6, e200z448n3, and e200z4d have SPE with single-precision embedded floating point and no classic FPU. e200z4256n3 has EFPU2 and LSP on 32-bit GPRs, so it is scalar.
// Assumptions: FeatureSPFPOnly keeps f64 in software, because no e200 manual defines efd instructions.
// Constraints: e200z4d stays a processor model for the spc56el60 alias. The driver rejects -mcpu=e200z4d because the name covers different cores.
// Reference: e200_references/cores/e200z3 Power Architecture Core Reference Manual [e200z3coreRM].pdf, chapter 1
// Reference: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf, chapter 1
// Reference: e200_references/chips/MPC5644A Microcontroller Reference Manual [MPC5644ARM].pdf, section 1.4
// Reference: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf, section 2.5.1
// Reference: e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf, section 15.1
// Reference: e200_references/instructions/Enhanced SPE and Embedded Floating-Point Version 2 APU Programming Interface Manual [SPE2PIM].pdf, chapter 1: e200z7260n3 has EFP2 with SPE2
def : ProcessorModel<"e200z0", PPCE200Z0Model,
                     [FeatureE200, Directive32, FeatureVLE, FeatureISEL, FeatureMSYNC,
                      FeatureNoTimeBase]>;
def : ProcessorModel<"e200z0h", PPCE200Z0Model,
                     [FeatureE200, Directive32, FeatureVLE, FeatureISEL, FeatureMSYNC,
                      FeatureNoTimeBase]>;
def : ProcessorModel<"e200z1", NoSchedModel, [FeatureE200, FeatureVLE, FeatureBookE, FeatureISEL]>;
def : ProcessorModel<"e200z3", NoSchedModel, [FeatureE200, FeatureVLE, FeatureSPE, FeatureSPFPOnly]>;
def : ProcessorModel<"e200z446n3", NoSchedModel, [FeatureE200, FeatureVLE, FeatureEFPU2]>;
def : ProcessorModel<"e200z448n3", NoSchedModel, [FeatureE200, FeatureVLE, FeatureSPE, FeatureSPFPOnly]>;
def : ProcessorModel<"e200z4251n3", NoSchedModel, [FeatureE200, FeatureVLE, FeatureScalarEFP, FeatureLSP]>;
def : ProcessorModel<"e200z425n3", NoSchedModel, [FeatureE200, FeatureVLE, FeatureScalarEFP, FeatureLSP]>;
def : ProcessorModel<"e200z4256n3", NoSchedModel, [FeatureE200, FeatureVLE, FeatureScalarEFP, FeatureLSP]>;
def : ProcessorModel<"e200z4204n3", NoSchedModel, [FeatureE200, FeatureVLE, FeatureScalarEFP]>;
def : ProcessorModel<"e200z4201n3", NoSchedModel, [FeatureE200, FeatureVLE, FeatureScalarEFP]>;
def : ProcessorModel<"e200z210n3", NoSchedModel, [FeatureE200, FeatureVLE]>;
def : ProcessorModel<"e200z6", NoSchedModel, [FeatureE200, FeatureBookE, FeatureSPE, FeatureSPFPOnly]>;
def : ProcessorModel<"e200z759n3", NoSchedModel, [FeatureE200, FeatureVLE, FeatureEFPU2]>;
def : ProcessorModel<"e200z760", PPCE200Z760Model,
                     [FeatureE200, FeatureVLE, FeatureEFPU2, FeatureSPE2, FeatureE200Z760,
                      FeatureBookE, FeatureISEL, FeatureMSYNC,
                      FeaturePartwordAtomic]>;
// Purpose: Accept the manual's own name for e200z760 in llc and llvm-mc.
// Rationale: The clang driver maps e200z760n3 to e200z760, but the backend tools take -mcpu directly.
// Reference: e200_references/cores/e200z760n3.pdf, section 1.1
def : ProcessorModel<"e200z760n3", PPCE200Z760Model,
                     [FeatureE200, FeatureVLE, FeatureEFPU2, FeatureSPE2, FeatureE200Z760,
                      FeatureBookE, FeatureISEL, FeatureMSYNC,
                      FeaturePartwordAtomic]>;
def : ProcessorModel<"e200z7260n3", NoSchedModel, [FeatureE200, FeatureVLE, FeatureSPE2, FeatureScalarEFP]>;
def : ProcessorModel<"e200z4d", NoSchedModel, [FeatureE200, FeatureVLE, FeatureSPE, FeatureSPFPOnly]>;
def : ProcessorModel<"e200z6vle", NoSchedModel, [FeatureE200, FeatureVLE, FeatureBookE, FeatureSPE, FeatureSPFPOnly]>;
def : ProcessorModel<"e200z710n3", NoSchedModel, [FeatureE200, FeatureVLE, FeatureScalarEFP]>;
def : ProcessorModel<"e200z425Bn3", NoSchedModel, [FeatureE200, FeatureVLE, FeatureScalarEFP, FeatureLSP]>;
