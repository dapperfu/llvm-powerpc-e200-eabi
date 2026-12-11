//===-- PPCFeatures.td - PowerPC Feature Definitions -------*- tablegen -*-===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//

//===----------------------------------------------------------------------===//
// PowerPC Subtarget features.
//

//===----------------------------------------------------------------------===//
// CPU Directives                                                             //
//===----------------------------------------------------------------------===//

// These are only used for profitability decisions, so ignore during inlining.
class Directive<string enum_name>
  : SubtargetFeature<"", "CPUDirective", enum_name, "", [], InlineIgnore>;

def Directive440 : Directive<"PPC::DIR_440">;
def Directive601 : Directive<"PPC::DIR_601">;
def Directive602 : Directive<"PPC::DIR_602">;
def Directive603 : Directive<"PPC::DIR_603">;
def Directive604 : Directive<"PPC::DIR_603">;
def Directive620 : Directive<"PPC::DIR_603">;
def Directive7400: Directive<"PPC::DIR_7400">;
def Directive750 : Directive<"PPC::DIR_750">;
def Directive970 : Directive<"PPC::DIR_970">;
def Directive32  : Directive<"PPC::DIR_32">;
def Directive64  : Directive<"PPC::DIR_64">;
def DirectiveA2  : Directive<"PPC::DIR_A2">;
// Defines the Directive E 200 definition used by the e200 PowerPC target.
def DirectiveE200   : Directive<"PPC::DIR_E200">;
def DirectiveE500   : Directive<"PPC::DIR_E500">;
def DirectiveE500mc : Directive<"PPC::DIR_E500mc">;
def DirectiveE5500  : Directive<"PPC::DIR_E5500">;
def DirectivePwr3: Directive<"PPC::DIR_PWR3">;
def DirectivePwr4: Directive<"PPC::DIR_PWR4">;
def DirectivePwr5: Directive<"PPC::DIR_PWR5">;
def DirectivePwr5x : Directive<"PPC::DIR_PWR5X">;
def DirectivePwr6: Directive<"PPC::DIR_PWR6">;
def DirectivePwr6x : Directive<"PPC::DIR_PWR6X">;
def DirectivePwr7: Directive<"PPC::DIR_PWR7">;
def DirectivePwr8: Directive<"PPC::DIR_PWR8">;
def DirectivePwr9: Directive<"PPC::DIR_PWR9">;
def DirectivePwr10: Directive<"PPC::DIR_PWR10">;
def DirectivePwr11: Directive<"PPC::DIR_PWR11">;
def DirectivePwrFuture : Directive<"PPC::DIR_PWR_FUTURE">;

// Specifies that the selected CPU supports 64-bit instructions, regardless of
// whether we are in 32-bit or 64-bit mode.
def Feature64BitSupport : SubtargetFeature<"64bit-support", "Has64BitSupport", "true",
                                        "Supports 64-bit instructions">;
// 64-bit is enabled.
def Feature64Bit     : SubtargetFeature<"64bit", "IsPPC64", "true",
                                        "Enable 64-bit mode",
                                        [Feature64BitSupport],
                                        InlineMustMatch>;

def AIXOS: SubtargetFeature<"aix", "IsAIX", "true", "AIX OS">;
def FeatureModernAIXAs
    : SubtargetFeature<"modern-aix-as", "HasModernAIXAs", "true",
                       "AIX system assembler is modern enough to support new mnes">;
def FeatureHardFloat : SubtargetFeature<"hard-float", "HasHardFloat", "true",
                              "Enable floating-point instructions">;

// Specifies that we are in 64-bit mode or that we should use 64-bit registers
// in 32-bit mode when possible. Requires Feature64Bit to be enabled.
def Feature64BitRegs : SubtargetFeature<"64bitregs","Use64BitRegs", "true",
                              "Enable 64-bit registers usage for ppc32 [beta]">;

// Specify if we should store and manipulate i1 values in the individual
// condition register bits.
def FeatureCRBits    : SubtargetFeature<"crbits", "UseCRBits", "true",
                              "Use condition-register bits individually">;
def FeatureFPU       : SubtargetFeature<"fpu","HasFPU","true",
                                        "Enable classic FPU instructions",
                                        [FeatureHardFloat]>;
// Defines the altivec instruction.
def FeatureAltivec   : SubtargetFeature<"altivec","HasAltivec", "true",
                                        "Enable Altivec instructions",
                                        [FeatureFPU]>;
// This flag turns on the signal-processing instructions.
// Those instructions use 64-bit general-purpose registers, and their names usually start with ev.
// Turning the flag on also turns on hard-float, even though the manual only says embedded floating point may be present.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     SPEPEM, Rev. 0, 01/2008
//     Section 1.1, p. 1-1
//     PDF p. 23
//     Category SPE
//
// Applicability:
//   Extension: SPE category
//   Core: not fixed here. A processor model lists this feature, or a
//   feature that implies it, only for a core whose manual includes SPE.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_PARTIAL
//
// Verification:
//   llvm/test/MC/PowerPC/spe-e200.s exercises SPE encodings.
//   This header commit did not run that test.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Feature traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// This flag turns on the signal-processing instructions.
// [Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, p. 23, Section 1.1]
def FeatureSPE       : SubtargetFeature<"spe","HasSPE", "true",
                                        "Enable SPE instructions",
                                        [FeatureHardFloat]>;
// This flag turns on the lightweight signal-processing instructions.
// AN4802 Table 3 names that unit on e200z225n3, e200z225Bn3, e200z425n3,
// e200z425Bn3, and e200z4251n3. This flag does not add the e200z225 cores.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
//     AN4802, Rev 0, 10/2013
//     Section 2, Table 3, p. 3
//     PDF p. 3
//     LSP column for e200z225n3 and e200z225Bn3
//     e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
//     AN4802, Rev 0, 10/2013
//     Section 2, Table 3, p. 4
//     PDF p. 4
//     LSP column for e200z425n3, e200z425Bn3, and e200z4251n3
//   Freescale:
//     e200_references/instructions/LSPAPURM.pdf
//     LSPAPURM, Rev. 3, 12/2012
//     Section 1.1, p. 3
//     PDF p. 3
//     LSP APU version 1
//
// Applicability:
//   Extension: LSP
//   Core: e200z225n3 and e200z225Bn3 are named by AN4802 and are not
//   processor models. e200z425n3, e200z425Bn3, and e200z4251n3 are models.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   MULTI_VERIFIED
//
// Verification:
//   llvm/test/MC/PowerPC/lsp-encoding.s is the encoding test when present.
//   This header commit did not run it.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Feature traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// This header commit did not run it.
// [Req: SRS239]
// [Reference: e200_references/instructions/LSPAPURM.pdf, p. 3, Table 3]
def FeatureLSP : SubtargetFeature<"lsp", "HasLSP", "true",
                                  "Enable Lightweight Signal Processing (LSP) "
                                  "APU instructions">;
// This flag turns on scalar efs and vector evfs single-precision forms.
// The opened e200z3 and e200z6 tables list those forms and do not contain efd.
// The flag also turns on FeatureSPE, which turns on hard-float.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//   e200_references/cores/e200z3 Power Architecture Core Reference Manual [e200z3coreRM].pdf
//   e200z3coreRM, Rev. 2, 06/2008
//   Section 3.10.6, printed p. 3-15
//   PDF p. 143
//   Embedded vector and scalar single-precision floating-point instructions
//   e200_references/cores/e200z3 Power Architecture Core Reference Manual [e200z3coreRM].pdf
//   e200z3coreRM, Rev. 2, 06/2008
//   Printed p. 3-16
//   PDF p. 144
//   efs and evfs forms; the page text does not contain efd
//   Freescale:
//   e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
//   e200z6RM, Rev. 0, 6/2004
//   Printed p. 3-15
//   PDF p. 135
//   Scalar and vector single-precision conversion forms
//   e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
//   e200z6RM, Rev. 0, 6/2004
//   Printed p. 3-16
//   PDF p. 136
//   efs and evfs forms; the page text does not contain efd
//
// Applicability:
//   Extension: scalar and vector single-precision embedded floating point
//   Core: e200z3 and e200z6 tables were opened. Other cores are not settled here.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_PARTIAL
//
// Verification:
//   A whole-manual search found no efd string in e200z3coreRM or e200z6RM.
//   This header commit did not run llvm-lit.
//   The hard-float implication is broader than the opened floating-point tables.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Feature traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Core: e200z3 and e200z6 tables were opened. Other cores are not settled here.
def FeatureSPFP : SubtargetFeature<"spfp", "HasSPFP", "true",
                    "Enable only single-precision SPE embedded floating point "
                    "(no efd* instructions)",
                    [FeatureSPE]>;
// This flag turns on the embedded floating-point multiply-add forms.
// e200z3coreRM Table 1-1 lists efsmadd, evfsmadd, efsnmadd, and evfsnmadd.
// Which other cores implement the same eight forms was not re-opened here.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//   e200_references/cores/e200z3 Power Architecture Core Reference Manual [e200z3coreRM].pdf
//   e200z3coreRM, Rev. 2, 06/2008
//   Section 1.3, Table 1-1, printed p. 1-7
//   PDF p. 39
//   Embedded floating-point instructions are listed in Table 1-1
//   e200_references/cores/e200z3 Power Architecture Core Reference Manual [e200z3coreRM].pdf
//   e200z3coreRM, Rev. 2, 06/2008
//   Table 1-1 continued, printed p. 1-8
//   PDF p. 40
//   Single-precision multiply-add and negative multiply-add forms
//
// Applicability:
//   Extension: embedded floating-point multiply-add
//   Core: the opened table is the e200z3 family table.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   PDF pages 39 and 40 were read.
//   This header commit did not run llvm-lit.
//   EB689 was not opened for this commit.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Feature traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// This flag turns on the embedded floating-point multiply-add forms.
def FeatureEFPMulAdd : SubtargetFeature<"efp-madd", "HasEFPMulAdd", "true",
                         "Enable the embedded floating-point multiply-add "
                         "instructions",
                         [FeatureSPE]>;
// This flag turns on the embedded floating-point instructions tabulated as EFPU.
// e200z4RM PDF page 320 lists efsmin, efssqrt, and efsmadd with primary opcode 4.
// Those opened pages do not use the name EFPU2, and the flag implies single-precision and multiply-add.
//
// Requirements:
//   SRS005
//
// References:
//   Freescale:
//   e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
//   e200z4RM, Rev. 0, 10/2009
//   Chapter 6 opcode table, printed p. 6-116
//   PDF p. 320
//   efsmin, efssqrt, and efsmadd rows
//
// Applicability:
//   Extension: EFPU forms named by the e200z446n3 manual
//   Core: e200z4RM supports e200z446n3. Other manuals were not opened for this flag.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_PARTIAL
//
// Verification:
//   PDF page 320 was read. Pages 318 through 321 were searched for those mnemonics.
//   This header commit did not run llvm-lit.
//   SRS005 calls this feature scalar. The flag also implies FeatureSPFP.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Feature traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// This flag turns on the embedded floating-point instructions tabulated as EFPU.
// [Req: SRS005]
def FeatureEFPU2 : SubtargetFeature<"efpu2", "HasEFPU2", "true",
                                        "Enable Embedded Floating-Point APU 2 instructions",
                                        [FeatureSPFP, FeatureEFPMulAdd]>;
// This flag turns on SPE version 2.1 instructions.
// e200z760RM chapter 6 describes signal processing engine version 2.1.
// AN4802 Table 3 lists SPE2 for the e200z7260n3 and SPE 1.1 for the e200z759n3.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//   e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf
//   e200z760RM, Rev. 2, 06/2012
//   Chapter 6, printed p. 6-1
//   PDF p. 274
//   Signal processing engine, version 2.1
//   Freescale:
//   e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
//   AN4802, Rev 0, 10/2013
//   Section 2, Table 3, p. 4
//   PDF p. 4
//   e200z7260n3 SPE2 and e200z759n3 SPE 1.1 rows
//
// Applicability:
//   Extension: SPE version 2.1
//   Core: e200z760n3 and e200z7260n3. The e200z759n3 row is SPE 1.1.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   MULTI_VERIFIED
//
// Verification:
//   PDF page 274 and AN4802 page 4 were read.
//   This header commit did not run llvm-lit.
//   SPE2 bit patterns are a later instruction pass and are not verified here.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Feature traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// This flag turns on SPE version 2.1 instructions.
def FeatureSPE2 : SubtargetFeature<"spe2", "HasSPE2", "true",
                                   "Enable SPE2 instructions",
                                   [FeatureSPE]>;
// This flag selects thirty-two 64-bit general-purpose registers on a 32-bit machine.
// e200z4RM describes 64-bit GPRs, including the e200z446n3 SPE register extension.
// e200z3coreRM also describes 64-bit GPRs. The e200z3 and e200z446n3 models do not set this flag.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//   e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
//   e200z4RM, Rev. 0, 10/2009
//   Printed p. 1-1
//   PDF p. 43
//   32-bit design with 64-bit general-purpose registers
//   e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
//   e200z4RM, Rev. 0, 10/2009
//   Section 2.1, printed p. 2-1
//   PDF p. 57
//   e200z446n3 extends the GPRs to 64 bits for SPE
//   Freescale:
//   e200_references/cores/e200z3 Power Architecture Core Reference Manual [e200z3coreRM].pdf
//   e200z3coreRM, Rev. 2, 06/2008
//   Printed p. 1-3
//   PDF p. 35
//   32-bit design with 64-bit general-purpose registers
//
// Applicability:
//   Extension: 64-bit GPR file
//   Core: the opened pages name the e200z4 family, the e200z446n3, and the e200z3.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   MULTI_VERIFIED
//
// Verification:
//   PDF pages 43, 57, and 35 were read.
//   SRD-002 records the e200z3 model. SRD-003 records the e200z446n3 model.
//   This header commit did not change either feature list and did not run llvm-lit.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Feature traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Core: the opened pages name the e200z4 family, the e200z446n3, and the e200z3.
def FeatureGPR64File : SubtargetFeature<"gpr64", "HasGPR64File", "true",
                         "Thirty-two 64-bit general-purpose registers">;
// This flag marks scalar-only embedded floating point and implies FeatureSPFP.
// AN4802 Table 3 uses a Scalar column for several 32-bit e200zx cores.
// The flag does not remove FeatureSPE. A core manual for this predicate was not opened.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//   e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
//   AN4802, Rev 0, 10/2013
//   Section 2, Table 3, p. 4
//   PDF p. 4
//   Scalar and Vector columns
//
// Applicability:
//   Extension: scalar embedded floating point
//   Core: exact model rows are recorded with each processor model, not on this flag.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_PARTIAL
//
// Verification:
//   AN4802 page 4 was read. It is an application note.
//   This header commit did not run llvm-lit.
//   SRS026 is a processor instruction-set requirement and is not this flag.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Feature traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// This flag marks scalar-only embedded floating point and implies FeatureSPFP.
def FeatureOnlyScalarEFP : SubtargetFeature<"efp-scalar-only",
                             "HasOnlyScalarEFP", "true",
                             "Has only the scalar single-precision embedded "
                             "floating-point instructions (no SPE vector or "
                             "efd* instructions)",
                             [FeatureSPFP]>;
def FeatureMFOCRF    : SubtargetFeature<"mfocrf","HasMFOCRF", "true",
                                        "Enable the MFOCRF instruction">;
def FeatureFSqrt     : SubtargetFeature<"fsqrt","HasFSQRT", "true",
                                        "Enable the fsqrt instruction",
                                        [FeatureFPU]>;
def FeatureFCPSGN    : SubtargetFeature<"fcpsgn", "HasFCPSGN", "true",
                                        "Enable the fcpsgn instruction",
                                        [FeatureFPU]>;
def FeatureFRE       : SubtargetFeature<"fre", "HasFRE", "true",
                                        "Enable the fre instruction",
                                        [FeatureFPU]>;
def FeatureFRES      : SubtargetFeature<"fres", "HasFRES", "true",
                                        "Enable the fres instruction",
                                        [FeatureFPU]>;
def FeatureFRSQRTE   : SubtargetFeature<"frsqrte", "HasFRSQRTE", "true",
                                        "Enable the frsqrte instruction",
                                        [FeatureFPU]>;
def FeatureFRSQRTES  : SubtargetFeature<"frsqrtes", "HasFRSQRTES", "true",
                                        "Enable the frsqrtes instruction",
                                        [FeatureFPU]>;
def FeatureRecipPrec : SubtargetFeature<"recipprec", "HasRecipPrec", "true",
                              "Assume higher precision reciprocal estimates">;
def FeatureSTFIWX    : SubtargetFeature<"stfiwx","HasSTFIWX", "true",
                                        "Enable the stfiwx instruction",
                                        [FeatureFPU]>;
def FeatureLFIWAX    : SubtargetFeature<"lfiwax","HasLFIWAX", "true",
                                        "Enable the lfiwax instruction",
                                        [FeatureFPU]>;
def FeatureFPRND     : SubtargetFeature<"fprnd", "HasFPRND", "true",
                                        "Enable the fri[mnpz] instructions",
                                        [FeatureFPU]>;
// Defines the fpcvt instruction.
def FeatureFPCVT     : SubtargetFeature<"fpcvt", "HasFPCVT", "true",
  "Enable fc[ft]* (unsigned and single-precision) and lfiwzx instructions",
                                        [FeatureFPU]>;
// This flag turns on the isel instruction.
// e200z1RM section 3.9 says the e200 core implements the Freescale EIS isel APU.
// The page says that APU extends the Power Architecture Book E instruction set.
//
// Requirements:
//   SRS005
//
// References:
//   Freescale:
//   e200_references/cores/e200z1 Power Architecture Core Reference Manual [e200z1RM].pdf
//   e200z1RM, Rev. 0, 09/2008
//   Section 3.9
//   PDF p. 58
//   Freescale EIS isel APU
//
// Applicability:
//   Extension: isel
//   Core: e200z1RM supports e200z1. Other cores are named on their processor models.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   PDF page 58 was read.
//   This header commit did not run llvm-lit.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Feature traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
def FeatureISEL      : SubtargetFeature<"isel","HasISEL", "true",
                                        "Enable the isel instruction">;
def FeatureBPERMD    : SubtargetFeature<"bpermd", "HasBPERMD", "true",
                                        "Enable the bpermd instruction">;
def FeatureExtDiv    : SubtargetFeature<"extdiv", "HasExtDiv", "true",
                                        "Enable extended divide instructions">;
def FeatureLDBRX     : SubtargetFeature<"ldbrx","HasLDBRX", "true",
                                        "Enable the ldbrx instruction">;
def FeatureCMPB      : SubtargetFeature<"cmpb", "HasCMPB", "true",
                                        "Enable the cmpb instruction">;
// Defines the icbt instruction.
def FeatureICBT      : SubtargetFeature<"icbt","HasICBT", "true",
                                        "Enable icbt instruction">;
// This flag turns on Book E instructions and also turns on icbt.
// e200z0CORERM section 1.1 describes e200 processors as Power Architecture Book E designs.
// The opened page does not mention icbt, so that implication stays partial.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//   e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf
//   e200z0CORERM, Rev. 0, 4/2008
//   Section 1.1, printed p. 1-1
//   PDF p. 23
//   Power Architecture Book E
//
// Applicability:
//   Extension: Book E
//   Core: the opened sentence is the family introduction in the e200z0 manual.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_PARTIAL
//
// Verification:
//   PDF page 23 was read.
//   This header commit did not run llvm-lit.
//   FeatureICBT was not given its own header in this commit.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Feature traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// This flag turns on Book E instructions and also turns on icbt.
def FeatureBookE     : SubtargetFeature<"booke", "IsBookE", "true",
                                        "Enable Book E instructions",
                                        [FeatureICBT]>;
// This flag says the core has msync where a generic core would have sync.
// e200z0CORERM section 3.4 defines msync as the memory barrier and says mbar matches it.
// The same manual still prints a sync instruction in a power-saving sequence on PDF page 179.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//   e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf
//   e200z0CORERM, Rev. 0, 4/2008
//   Section 3.4, printed p. 3-2
//   PDF p. 56
//   msync memory synchronization
//   e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf
//   e200z0CORERM, Rev. 0, 4/2008
//   Power-saving program sequence
//   PDF p. 179
//   The sequence prints sync, mtmsr, and isync
//
// Applicability:
//   Extension: msync
//   Core: e200z0 and e200z0h are the cores of e200z0CORERM.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_PARTIAL
//
// Verification:
//   PDF pages 56 and 179 were read.
//   SRD-004 records the sync sentence against this flag.
//   This header commit did not run llvm-lit.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Feature traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
def FeatureMSYNC     : SubtargetFeature<"msync", "HasOnlyMSYNC", "true",
                              "Has only the msync instruction instead of sync",
                              [FeatureBookE]>;
// Defines the e500 instruction.
def FeatureE500      : SubtargetFeature<"e500", "IsE500", "true",
                                        "Enable E500/E500mc instructions">;
// This flag turns on the 16-bit and 32-bit variable-length encodings and implies Book E.
// e200z0CORERM section 1.1 describes the e200z0 and e200z0h as VLE-only Book E designs.
// AN4802 says the earlier e200z0 was VLE only and most new MPC57xx cores are VLE only.
//
// Requirements:
//   SRS005
//
// References:
//   Freescale:
//   e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf
//   e200z0CORERM, Rev. 0, 4/2008
//   Section 1.1, printed p. 1-1
//   PDF p. 23
//   VLE-only Book E design with 32-bit GPRs
//   Freescale:
//   e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
//   AN4802, Rev 0, 10/2013
//   Section 2, p. 4
//   PDF p. 4
//   Book E and VLE paragraph
//
// Applicability:
//   Extension: VLE
//   Core: e200z0 and e200z0h on the core manual. AN4802 speaks about the MPC57xx family.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   MULTI_VERIFIED
//
// Verification:
//   PDF page 23 and AN4802 page 4 were read.
//   This header commit did not run llvm-lit.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Feature traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// This flag turns on the 16-bit and 32-bit variable-length encodings and implies Book E.
// [Req: SRS005]
def FeatureVLE       : SubtargetFeature<"vle", "HasVLE", "true",
                         "Enable Variable-Length Encoding (VLE) instructions",
                         [FeatureBookE]>;
// This flag turns on the volatile context save and restore instructions.
// e200z4RM section 3.15 says the e200 implements that embedded category to save and restore context quickly.
// The opened page was not checked against every e_lmv and e_stmv encoding.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//   e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
//   e200z4RM, Rev. 0, 10/2009
//   Section 3.15, printed p. 3-16
//   PDF p. 108
//   Volatile Context Save/Restore
//
// Applicability:
//   Extension: volatile context save and restore
//   Core: e200z4RM supports e200z446n3.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_PARTIAL
//
// Verification:
//   PDF page 108 was read.
//   This header commit did not run llvm-lit.
//   The e200z759 and e200z760 citations in the old comment were not re-opened.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Feature traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// This flag turns on the volatile context save and restore instructions.
// [Req: SRS023]
def FeatureVolatileContext : SubtargetFeature<"volatile-context",
                               "HasVolatileContext", "true",
                               "Enable the VLE volatile context save and "
                               "restore instructions">;
// This flag turns on the debug notify halt instructions.
// e200z4RM section 3.11.1 names dnh, e_dnh, and se_dnh.
// The page says those instructions connect non-halted execution to an external debug facility.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//   e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
//   e200z4RM, Rev. 0, 10/2009
//   Section 3.11.1, printed p. 3-8
//   PDF p. 100
//   dnh, e_dnh, and se_dnh
//
// Applicability:
//   Extension: debug notify halt
//   Core: e200z4RM supports e200z446n3. e_dnh and se_dnh are the VLE forms named on this page.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   PDF page 100 was read.
//   This header commit did not run llvm-lit.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Feature traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// This flag turns on the debug notify halt instructions.
// [Req: SRS023]
// [Reference: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf, p. 100, section 3.11.1]
def FeatureDNH       : SubtargetFeature<"dnh", "HasDNH", "true",
                         "Enable the Debug Notify Halt instructions">;
// This flag turns on the 32-bit VLE system call e_sc and implies FeatureVLE.
// MPC5746R and MPC5746C timing tables list e_sc with the 32-bit mnemonics.
// Those pages do not name e200z4251n3, e200z4201n3, or e200z7260n3.
//
// Requirements:
//   SRS005
//
// References:
//   NXP:
//   e200_references/chips/MPC5746RRM.pdf
//   MPC5746R Reference Manual, Rev. 6, 03/2016, inside the Rev. 6.2, 06/2017 set
//   Table 8-4, printed p. 169
//   PDF p. 766
//   e_sc row in the 32-bit timing table
//   NXP:
//   e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf
//   MPC5746C Reference Manual, Rev. 6.1, 01/2019
//   Instruction timing table, printed p. 2432
//   PDF p. 2432
//   se_sc and e_sc in the class timing table
//
// Applicability:
//   Extension: 32-bit VLE system call
//   Core: the opened pages are device timing tables, not a core feature list.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   MULTI_VERIFIED
//
// Verification:
//   PDF pages 766 and 2432 were read.
//   The encoding fields were not on those timing rows.
//   This header commit did not run llvm-lit.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Feature traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// This flag turns on the 32-bit VLE system call e_sc and implies FeatureVLE.
// [Req: SRS005]
def FeatureVLESC     : SubtargetFeature<"vle-esc", "HasVLESC", "true",
                         "Enable the 32-bit VLE system call e_sc",
                         [FeatureVLE]>;
// This flag turns on mpure, mpuwe, and mpusync.
// AN4802 Table 5 gives a 24-entry memory protection unit to more cores than this sentence identifies.
// The opened table does not show those three instruction encodings.
//
// Requirements:
//   SRS005
//
// References:
//   Freescale:
//   e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
//   AN4802, Rev 0, 10/2013
//   Table 5, p. 6
//   PDF p. 6
//   24-entry MPU column and the MPU paragraph
//
// Applicability:
//   Extension: core MPU
//   Core: which processor models set this flag is recorded on those models.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_PARTIAL
//
// Verification:
//   AN4802 page 6 was read. It is an application note.
//   This header commit did not run llvm-lit.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Feature traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// This flag turns on mpure, mpuwe, and mpusync.
// [Req: SRS005]
// [Reference: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf, p. 6, Table 5]
def FeatureMPU       : SubtargetFeature<"mpu", "HasMPU", "true",
                         "Enable the e200 core MPU instructions mpure, mpuwe "
                         "and mpusync",
                         [FeatureBookE]>;
// This flag turns on decorated loads and stores and implies Book E.
// EREF says rA carries the decoration, rB carries the address, and dsn is the notify form.
// The flag is also implied by FeatureDecoratedCacheBypass.
//
// Requirements:
//   SRS005
//
// References:
//   Freescale:
//   e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf
//   EREF_RM, Rev. 0, 09/2011
//   Section 4.6.1.2.9, printed p. 4-35
//   PDF p. 243
//   Decorated Load and Store Instructions
//
// Applicability:
//   Extension: Decorated Storage
//   Core: EREF supports the e200 core family. Exact models are not named on this page.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   PDF page 243 was read.
//   This header commit did not run llvm-lit.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Feature traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// This flag turns on decorated loads and stores and implies Book E.
// [Req: SRS005]
def FeatureDecoratedStorage : SubtargetFeature<"decorated-storage",
                         "HasDecoratedStorage", "true",
                         "Enable the decorated storage instructions",
                         [FeatureBookE]>;
// This flag turns on the cache-bypass decorated loads and stores.
// A full-text search of EREF found the decorated category and did not find those bypass mnemonics.
// The flag implies FeatureDecoratedStorage. The bypass forms stay source-missing.
//
// Requirements:
//   SRS005
//
// References:
//   Freescale:
//   e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf
//   EREF_RM, Rev. 0, 09/2011
//   Section 4.6.1.2.9, printed p. 4-35
//   PDF p. 243
//   Decorated loads are described. lbdcbx is not on this page.
//
// Applicability:
//   Extension: cache-bypass decorated storage
//   Core: not named on the opened page.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SOURCE_MISSING
//
// Verification:
//   EREF was searched for cache bypass and lbdcbx. Neither string was found.
//   SRG-014 records that gap.
//   This header commit did not run llvm-lit.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Feature traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// This flag turns on the cache-bypass decorated loads and stores.
// [Req: SRS005]
def FeatureDecoratedCacheBypass : SubtargetFeature<"decorated-cache-bypass",
                         "HasDecoratedCacheBypass", "true",
                         "Enable the cache-bypass decorated loads and stores",
                         [FeatureDecoratedStorage]>;
def FeatureSecurePlt : SubtargetFeature<"secure-plt","IsSecurePlt", "true",
                                        "Enable secure plt mode">;
def FeaturePPC4xx    : SubtargetFeature<"ppc4xx", "IsPPC4xx", "true",
                                        "Enable PPC 4xx instructions">;
def FeaturePPC6xx    : SubtargetFeature<"ppc6xx", "IsPPC6xx", "true",
                                        "Enable PPC 6xx instructions">;
def FeatureVSX       : SubtargetFeature<"vsx","HasVSX", "true",
                                        "Enable VSX instructions",
                                        [FeatureAltivec]>;
def FeatureTwoConstNR :
  SubtargetFeature<"two-const-nr", "NeedsTwoConstNR", "true",
                   "Requires two constant Newton-Raphson computation">;
def FeatureP8Altivec : SubtargetFeature<"power8-altivec", "HasP8Altivec", "true",
                                        "Enable POWER8 Altivec instructions",
                                        [FeatureAltivec]>;
def FeatureP8Crypto : SubtargetFeature<"crypto", "HasP8Crypto", "true",
                                       "Enable POWER8 Crypto instructions",
                                       [FeatureP8Altivec]>;
def FeatureP8Vector  : SubtargetFeature<"power8-vector", "HasP8Vector", "true",
                                        "Enable POWER8 vector instructions",
                                        [FeatureVSX, FeatureP8Altivec]>;
// Defines the HasDirectMove instruction.
def FeatureDirectMove :
  SubtargetFeature<"direct-move", "HasDirectMove", "true",
                   "Enable Power8 direct move instructions",
                   [FeatureVSX]>;
// This flag turns on the byte and halfword reservation instructions.
// e200z4RM Table 3-3 names lbarx, lharx, stbcx., and sthcx. with lwarx and stwcx.
// The table does not say every e200 core implements that set.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//   e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
//   e200z4RM, Rev. 0, 10/2009
//   Table 3-3
//   PDF p. 95
//   lbarx, lharx, and the matching conditional stores
//
// Applicability:
//   Extension: part-word atomic reservations
//   Core: e200z4RM supports e200z446n3. Other models are not settled on this page.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   PDF page 95 was read.
//   This header commit did not run llvm-lit.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Feature traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
def FeaturePartwordAtomic : SubtargetFeature<"partword-atomics",
                                             "HasPartwordAtomics", "true",
                                             "Enable l[bh]arx and st[bh]cx.">;
def FeatureQuadwordAtomic : SubtargetFeature<"quadword-atomics",
                                             "HasQuadwordAtomics", "true",
                                             "Enable lqarx and stqcx.">;
// Set on CPUs that keep the larx reservation across a fence before the stcx.
def FeatureFenceKeepsReservation :
  SubtargetFeature<"fence-keeps-reservation", "FenceKeepsReservation", "true",
                   "A fence between larx and stcx. keeps the reservation", [],
                   InlineIgnore>;
def FeatureInvariantFunctionDescriptors :
  SubtargetFeature<"invariant-function-descriptors",
                   "HasInvariantFunctionDescriptors", "true",
                   "Assume function descriptors are invariant",
                   [], InlineInverse>;
def FeatureLongCall : SubtargetFeature<"longcall", "UseLongCalls", "true",
                                       "Always use indirect calls">;
// Defines the htm instruction.
def FeatureHTM : SubtargetFeature<"htm", "HasHTM", "true",
                                  "Enable Hardware Transactional Memory instructions">;
// This flag tells the compiler to implement mftb with mfspr.
// EREF Table 4-38 lists mftb as Move from Time Base, separate from mfspr.
// e200z0CORERM lists TBU and TBL as unimplemented. Models that set this flag are SRD-001.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//   e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf
//   EREF_RM, Rev. 0, 09/2011
//   Table 4-38, printed p. 4-60
//   PDF p. 268
//   Move from Time Base mftb
//   Freescale:
//   e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf
//   e200z0CORERM, Rev. 0, 4/2008
//   Table 3-3, printed p. 3-6
//   PDF p. 60
//   TBU and TBL are unimplemented SPRs
//
// Applicability:
//   Extension: time base move
//   Core: e200z0 and e200z0h are the cores of the unimplemented-SPR table.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_PARTIAL
//
// Verification:
//   PDF pages 268 and 60 were read.
//   SRD-001 records the e200z0 and e200z0h models.
//   This header commit did not run llvm-lit.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Feature traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
def FeatureMFTB   : SubtargetFeature<"", "IsFeatureMFTB", "true",
                                        "Implement mftb using the mfspr instruction">;
def FeatureFusion : SubtargetFeature<"fusion", "HasFusion", "true",
                                     "Target supports instruction fusion">;
def FeatureAddiLoadFusion : SubtargetFeature<"fuse-addi-load",
                                             "HasAddiLoadFusion", "true",
                                             "Power8 Addi-Load fusion",
                                             [FeatureFusion]>;
def FeatureAddisLoadFusion : SubtargetFeature<"fuse-addis-load",
                                              "HasAddisLoadFusion", "true",
                                              "Power8 Addis-Load fusion",
                                              [FeatureFusion]>;
def FeatureStoreFusion : SubtargetFeature<"fuse-store", "HasStoreFusion", "true",
                                          "Target supports store clustering",
                                          [FeatureFusion]>;
def FeatureArithAddFusion :
  SubtargetFeature<"fuse-arith-add", "HasArithAddFusion", "true",
                   "Target supports Arithmetic Operations with Add fusion",
                   [FeatureFusion]>;
def FeatureAddLogicalFusion :
  SubtargetFeature<"fuse-add-logical", "HasAddLogicalFusion", "true",
                   "Target supports Add with Logical Operations fusion",
                   [FeatureFusion]>;
def FeatureLogicalAddFusion :
  SubtargetFeature<"fuse-logical-add", "HasLogicalAddFusion", "true",
                   "Target supports Logical with Add Operations fusion",
                   [FeatureFusion]>;
def FeatureLogicalFusion :
  SubtargetFeature<"fuse-logical", "HasLogicalFusion", "true",
                   "Target supports Logical Operations fusion",
                   [FeatureFusion]>;
def FeatureSha3Fusion :
  SubtargetFeature<"fuse-sha3", "HasSha3Fusion", "true",
                   "Target supports SHA3 assist fusion",
                   [FeatureFusion]>;
def FeatureCompareFusion:
  SubtargetFeature<"fuse-cmp", "HasCompareFusion", "true",
                   "Target supports Comparison Operations fusion",
                   [FeatureFusion]>;
def FeatureWideImmFusion:
  SubtargetFeature<"fuse-wideimm", "HasWideImmFusion", "true",
                   "Target supports Wide-Immediate fusion",
                   [FeatureFusion]>;
def FeatureZeroMoveFusion:
  SubtargetFeature<"fuse-zeromove", "HasZeroMoveFusion", "true",
                   "Target supports move to SPR with branch fusion",
                   [FeatureFusion]>;
def FeatureBack2BackFusion:
  SubtargetFeature<"fuse-back2back", "HasBack2BackFusion", "true",
                   "Target supports general back to back fusion",
                   [FeatureFusion]>;
def FeatureUnalignedFloats :
  SubtargetFeature<"allow-unaligned-fp-access", "AllowsUnalignedFPAccess",
                   "true", "CPU does not trap on unaligned FP access">;
def FeaturePPCPreRASched:
  SubtargetFeature<"ppc-prera-sched", "UsePPCPreRASchedStrategy", "true",
                   "Use PowerPC pre-RA scheduling strategy",
                   [], InlineIgnore>;
def FeaturePPCPostRASched:
  SubtargetFeature<"ppc-postra-sched", "UsePPCPostRASchedStrategy", "true",
                   "Use PowerPC post-RA scheduling strategy",
                   [], InlineIgnore>;
def FeatureFloat128 :
  SubtargetFeature<"float128", "HasFloat128", "true",
                   "Enable the __float128 data type for IEEE-754R Binary128.",
                   [FeatureVSX]>;
def FeaturePOPCNTD   : SubtargetFeature<"popcntd","HasPOPCNTD",
                                        "POPCNTD_Fast",
                                        "Enable the popcnt[dw] instructions">;
// Note that for the a2 processor models we should not use popcnt[dw] by
// default. These processors do support the instructions, but they're
// microcoded, and the software emulation is about twice as fast.
def FeatureSlowPOPCNTD : SubtargetFeature<"slow-popcntd","HasPOPCNTD",
                                          "POPCNTD_Slow",
                                          "Has slow popcnt[dw] instructions",
                                          [], InlineIgnore>;

def DeprecatedDST    : SubtargetFeature<"", "IsDeprecatedDST", "true",
  "Treat vector data stream cache control instructions as deprecated">;

def FeatureISA2_06 : SubtargetFeature<"isa-v206-instructions", "IsISA2_06",
                                      "true",
                                      "Enable instructions in ISA 2.06.">;
def FeatureISA2_07 : SubtargetFeature<"isa-v207-instructions", "IsISA2_07",
                                      "true",
                                      "Enable instructions in ISA 2.07.",
                                      [FeatureISA2_06]>;
def FeatureISA3_0 : SubtargetFeature<"isa-v30-instructions", "IsISA3_0",
                                     "true",
                                     "Enable instructions in ISA 3.0.",
                                     [FeatureISA2_07]>;
def FeatureISA3_1 : SubtargetFeature<"isa-v31-instructions", "IsISA3_1",
                                     "true",
                                     "Enable instructions in ISA 3.1.",
                                     [FeatureISA3_0]>;
def FeatureISAFuture : SubtargetFeature<"isa-future-instructions",
                                        "IsISAFuture", "true",
                                        "Enable instructions for Future ISA.",
                                        [FeatureISA3_1]>;
def FeatureP9Altivec : SubtargetFeature<"power9-altivec", "HasP9Altivec", "true",
                                        "Enable POWER9 Altivec instructions",
                                        [FeatureISA3_0, FeatureP8Altivec]>;
def FeatureP9Vector  : SubtargetFeature<"power9-vector", "HasP9Vector", "true",
                                        "Enable POWER9 vector instructions",
                                        [FeatureISA3_0, FeatureP8Vector,
                                         FeatureP9Altivec]>;
def FeatureP10Vector  : SubtargetFeature<"power10-vector", "HasP10Vector",
                                         "true",
                                         "Enable POWER10 vector instructions",
                                         [FeatureISA3_1, FeatureP9Vector]>;
def FeatureFutureVector : SubtargetFeature<"future-vector", "HasFutureVector",
                                           "true",
                                           "Enable Future vector instructions",
                                           [FeatureISAFuture, FeatureP10Vector]>;
// A separate feature for this even though it is equivalent to P9Vector
// because this is a feature of the implementation rather than the architecture
// and may go away with future CPU's.
def FeatureVectorsUseTwoUnits : SubtargetFeature<"vectors-use-two-units",
                                                 "VectorsUseTwoUnits",
                                                 "true",
                                                 "Vectors use two units",
                                                 [], InlineIgnore>;
def FeaturePrefixInstrs : SubtargetFeature<"prefix-instrs", "HasPrefixInstrs",
                                           "true",
                                           "Enable prefixed instructions",
                                           [FeatureISA3_1]>;
def FeaturePCRelativeMemops :
  SubtargetFeature<"pcrelative-memops", "HasPCRelativeMemops", "true",
                   "Enable PC relative Memory Ops",
                   [FeatureISA3_0, FeaturePrefixInstrs]>;
def FeaturePairedVectorMemops:
  SubtargetFeature<"paired-vector-memops", "PairedVectorMemops", "true",
                   "32Byte load and store instructions",
                   [FeatureISA3_0, FeatureVSX]>;
def FeatureMMA : SubtargetFeature<"mma", "HasMMA", "true",
                                  "Enable MMA instructions",
                                  [FeatureP8Vector, FeatureP9Altivec,
                                   FeaturePairedVectorMemops]>;
def FeatureROPProtect :
  SubtargetFeature<"rop-protect", "HasROPProtect", "true",
                   "Add ROP protect">;

def FeaturePrivileged :
  SubtargetFeature<"privileged", "HasPrivileged", "true",
                   "Add privileged instructions">;

// Specifies that local-exec TLS accesses in any function with this target
// attribute should use the optimized TOC-free sequence (where the offset is an
// immediate off of R13 for which the linker might add fix-up code if the
// immediate is too large).
// Clearly, this isn't really a feature of the subtarget, but is used as a
// convenient way to affect code generation for individual functions.
def FeatureAIXLocalExecTLS :
  SubtargetFeature<"aix-small-local-exec-tls", "HasAIXSmallLocalExecTLS", "true",
                   "Produce a TOC-free local-exec TLS sequence for this function "
                   "for 64-bit AIX">;

// Specifies that local-dynamic TLS accesses in any function with this target
// attribute should use the optimized sequence (where the offset is an immediate
// off the module-handle for which the linker might add fix-up code for if the
// immediate is too large).
def FeatureAIXLocalDynamicTLS :
  SubtargetFeature<"aix-small-local-dynamic-tls", "HasAIXSmallLocalDynamicTLS",
                   "true", "Produce a faster local-dynamic TLS sequence for this "
                   "function for 64-bit AIX">;

def FeatureAIXSharedLibTLSModelOpt :
  SubtargetFeature<"aix-shared-lib-tls-model-opt",
                   "HasAIXShLibTLSModelOpt", "true",
                   "Tune TLS model at function level in shared library loaded "
                   "with the main program (for 64-bit AIX only)">;

def FeaturePredictableSelectIsExpensive :
  SubtargetFeature<"predictable-select-expensive",
                   "PredictableSelectIsExpensive",
                   "true",
                   "Prefer likely predicted branches over selects",
                   [], InlineIgnore>;

def FeatureFastMFLR : SubtargetFeature<"fast-MFLR", "HasFastMFLR", "true",
                                       "MFLR is a fast instruction",
                                       [], InlineIgnore>;

// When enabled indirect calls will place the address of the descriptor
// into r11 and do a direct branch to the ._ptrgl routine.
def FeaturePointerGlueHelper :
 SubtargetFeature<"use-ptrgl-helper", "UsePointerGlueHelper", "true",
                  "Use ._ptrgl for indirect calls",
                  [], InlineMustMatch>;

//===----------------------------------------------------------------------===//
// PowerPC Instruction Predicate Definitions.

def IsLittleEndian : Predicate<"Subtarget->isLittleEndian()">;
def IsBigEndian : Predicate<"!Subtarget->isLittleEndian()">;
def IsPPC32 : Predicate<"!Subtarget->isPPC64()">;
def IsPPC64 : Predicate<"Subtarget->isPPC64()">;
def IsBookE  : Predicate<"Subtarget->isBookE()">;
def IsNotBookE  : Predicate<"!Subtarget->isBookE()">;
def HasOnlyMSYNC : Predicate<"Subtarget->hasOnlyMSYNC()">;
def HasSYNC   : Predicate<"!Subtarget->hasOnlyMSYNC()">;
def IsPPC4xx  : Predicate<"Subtarget->isPPC4xx()">;
def IsPPC6xx  : Predicate<"Subtarget->isPPC6xx()">;
def IsE500  : Predicate<"Subtarget->isE500()">;
// Defines the spe instruction.
// In VLE code SPE mnemonics need the spe feature, so e200 cores without SPE
// reject them. Elsewhere the assembler accepts them, as the baseline release
// does.
def HasSPE  : Predicate<"Subtarget->hasSPE()">,
              AssemblerPredicate<(any_of FeatureSPE, (none_of FeatureVLE)), "spe">;
// Records the e200 behavior covered by PPCFeatures.
// [Req: SRS239]

// Records the e200 behavior covered by PPCFeatures.
def HasLSP  : Predicate<"Subtarget->hasLSP()">,
              AssemblerPredicate<(all_of FeatureLSP), "lsp">;
// Records the e200 behavior covered by PPCFeatures.
// [Req: SRS240]

// Records the e200 behavior covered by PPCFeatures.
def HasSPEOrLSP : Predicate<"Subtarget->hasSPE() || Subtarget->hasLSP()">,
                  AssemblerPredicate<(any_of FeatureSPE, FeatureLSP)>;
// SPE.Embedded Float Scalar Double (efd*), which single-precision units lack.
def HasSPEFloatDouble : Predicate<"!Subtarget->hasSPFP()">,
                        AssemblerPredicate<(all_of (none_of FeatureSPFP))>;
// brinc and the SPE vector instructions, including the vector floating-point
// ones, which cores with only scalar embedded floating point lack.
// Defines the Has SPE Vector definition used by the e200 PowerPC target.
def HasSPEVector : Predicate<"!Subtarget->hasOnlyScalarEFP()">,
                   AssemblerPredicate<(all_of (none_of FeatureOnlyScalarEFP))>;
// Defines the Has EFP Mul Add definition used by the e200 PowerPC target.
def HasEFPMulAdd : Predicate<"Subtarget->hasEFPMulAdd()">,
                   AssemblerPredicate<(all_of FeatureEFPMulAdd), "efp-madd">;
// Defines the efpu2 instruction.
def HasEFPU2 : Predicate<"Subtarget->hasEFPU2()">,
               AssemblerPredicate<(all_of FeatureEFPU2), "efpu2">;
// Defines the spe2 instruction.
def HasSPE2 : Predicate<"Subtarget->hasSPE2()">,
              AssemblerPredicate<(all_of FeatureSPE2), "spe2">;
// CR bits are allocatable (i1 in CRBITRC); PPCTargetMachine turns them on
// from -O2.
// Defines the Use CR Bits definition used by the e200 PowerPC target.
def UseCRBits : Predicate<"Subtarget->useCRBits()">;
// Defines the No CR Bits definition used by the e200 PowerPC target.
def NoCRBits : Predicate<"!Subtarget->useCRBits()">;
// Records the e200 behavior covered by PPCFeatures.
// [Req: SRS002]

// Records the e200 behavior covered by PPCFeatures.
def HasVLE  : Predicate<"Subtarget->hasVLE()">,
              AssemblerPredicate<(all_of FeatureVLE), "vle">;
// Defines the Not VLE definition used by the e200 PowerPC target.
def NotVLE  : Predicate<"!Subtarget->hasVLE()">;
// Defines the Has Volatile Context definition used by the e200 PowerPC target.
def HasVolatileContext : Predicate<"Subtarget->hasVolatileContext()">,
    AssemblerPredicate<(all_of FeatureVolatileContext), "volatile-context">;
// Defines the dnh instruction.
def HasDNH  : Predicate<"Subtarget->hasDNH()">,
              AssemblerPredicate<(all_of FeatureDNH), "dnh">;
// Defines the Has VLESC definition used by the e200 PowerPC target.
def HasVLESC : Predicate<"Subtarget->hasVLESC()">,
               AssemblerPredicate<(all_of FeatureVLESC), "vle-esc">;
// Defines the mpu instruction.
def HasMPU  : Predicate<"Subtarget->hasMPU()">,
              AssemblerPredicate<(all_of FeatureMPU), "mpu">;
// Defines the Has Decorated Storage definition used by the e200 PowerPC target.
def HasDecoratedStorage : Predicate<"Subtarget->hasDecoratedStorage()">,
    AssemblerPredicate<(all_of FeatureDecoratedStorage), "decorated-storage">;
// Defines the Has Decorated Cache Bypass definition used by the e200 PowerPC target.
def HasDecoratedCacheBypass : Predicate<"Subtarget->hasDecoratedCacheBypass()">,
    AssemblerPredicate<(all_of FeatureDecoratedCacheBypass),
                       "decorated-cache-bypass">;
// Book E and Power ISA 3.0 define different wait instructions: extended opcode
// 62 with WC and WH in the EREF (Wait category) and the e200 reference manuals,
// and extended opcode 30 with L in Power ISA 3.0.
// Defines the booke instruction.
def HasBookEWait : Predicate<"Subtarget->isBookE()">,
                   AssemblerPredicate<(all_of FeatureBookE), "booke">;
// Defines the Not Book E Wait definition used by the e200 PowerPC target.
def NotBookEWait : Predicate<"!Subtarget->isBookE()">,
                   AssemblerPredicate<(all_of (none_of FeatureBookE))>;
def HasICBT : Predicate<"Subtarget->hasICBT()">;
def HasPartwordAtomics : Predicate<"Subtarget->hasPartwordAtomics()">;
def HasQuadwordAtomics : Predicate<"Subtarget->hasQuadwordAtomics()">;
def HasBPERMD : Predicate<"Subtarget->hasBPERMD()">;
def HasExtDiv : Predicate<"Subtarget->hasExtDiv()">;
def HasFPU : Predicate<"Subtarget->hasFPU()">;
def HasHTM : Predicate<"Subtarget->hasHTM()">;
def HasDirectMove : Predicate<"Subtarget->hasDirectMove()">;
def HasP8Crypto : Predicate<"Subtarget->hasP8Crypto()">;
def PCRelativeMemops : Predicate<"Subtarget->hasPCRelativeMemops()">;
def PrefixInstrs : Predicate<"Subtarget->hasPrefixInstrs()">;
def PairedVectorMemops : Predicate<"Subtarget->pairedVectorMemops()">;
def MMA : Predicate<"Subtarget->hasMMA()">;

// Vector support predicates
def HasVSX : Predicate<"Subtarget->hasVSX()">;
def NoP8Vector : Predicate<"!Subtarget->hasP8Vector()">;
def HasP8Vector : Predicate<"Subtarget->hasP8Vector()">;
def HasAltivec : Predicate<"Subtarget->hasAltivec()">;
def HasP8Altivec : Predicate<"Subtarget->hasP8Altivec()">;
def NoP9Vector : Predicate<"!Subtarget->hasP9Vector()">;
def HasP9Vector : Predicate<"Subtarget->hasP9Vector()">;
def NoP9Altivec : Predicate<"!Subtarget->hasP9Altivec()">;
def HasP9Altivec : Predicate<"Subtarget->hasP9Altivec()">;
def HasOnlySwappingMemOps : Predicate<"!Subtarget->hasP9Vector()">;
def NoP10Vector : Predicate<"!Subtarget->hasP10Vector()">;
def HasP10Vector : Predicate<"Subtarget->hasP10Vector()">;
def HasFutureVector : Predicate<"Subtarget->hasFutureVector()">;

// Predicates used to differenciate between different ISAs.
def IsISA2_06 : Predicate<"Subtarget->isISA2_06()">;
def IsISA2_07 : Predicate<"Subtarget->isISA2_07()">;
def IsISA3_0 : Predicate<"Subtarget->isISA3_0()">;
def IsNotISA3_0 : Predicate<"!Subtarget->isISA3_0()">;
def IsISA3_1 : Predicate<"Subtarget->isISA3_1()">;
def IsNotISA3_1 : Predicate<"!Subtarget->isISA3_1()">;
def IsISAFuture : Predicate<"Subtarget->isISAFuture()">;
def IsNotISAFuture : Predicate<"!Subtarget->isISAFuture()">;

// AIX assembler may not be modern enough to support some extended mne.
def ModernAs: Predicate<"!Subtarget->isAIXABI() || Subtarget->HasModernAIXAs">,
                 AssemblerPredicate<(any_of (none_of AIXOS),
                                            FeatureModernAIXAs)>;
def IsAIX : Predicate<"Subtarget->isAIXABI()">;
def NotAIX : Predicate<"!Subtarget->isAIXABI()">;

// Since new processors generally contain a superset of features of those that
// came before them, the idea is to make implementations of new processors
// less error prone and easier to read.
// Namely:
//     list<SubtargetFeature> P8InheritableFeatures = ...
//     list<SubtargetFeature> FutureProcessorAddtionalFeatures =
//         [ features that Power8 does not support but inheritable ]
//     list<SubtargetFeature> FutureProcessorSpecificFeatures =
//         [ features that Power8 does not support and not inheritable ]
//     list<SubtargetFeature> FutureProcessorInheritableFeatures =
//         !listconcat(P8InheritableFeatures, FutureProcessorAddtionalFeatures)
//     list<SubtargetFeature> FutureProcessorFeatures =
//         !listconcat(FutureProcessorInheritableFeatures,
//                     FutureProcessorSpecificFeatures)

// Makes it explicit and obvious what is new in FutureProcessor vs. Power8 as
// well as providing a single point of definition if the feature set will be
// used elsewhere.
def ProcessorFeatures {
  // Power7
  list<SubtargetFeature> P7InheritableFeatures = [DirectivePwr7,
                                                  FeatureAltivec,
                                                  FeatureVSX,
                                                  FeatureMFOCRF,
                                                  FeatureFCPSGN,
                                                  FeatureFSqrt,
                                                  FeatureFRE,
                                                  FeatureFRES,
                                                  FeatureFRSQRTE,
                                                  FeatureFRSQRTES,
                                                  FeatureRecipPrec,
                                                  FeatureSTFIWX,
                                                  FeatureLFIWAX,
                                                  FeatureFPRND,
                                                  FeatureFPCVT,
                                                  FeatureISEL,
                                                  FeaturePOPCNTD,
                                                  FeatureCMPB,
                                                  FeatureLDBRX,
                                                  Feature64BitSupport,
                                                  /* Feature64BitRegs, */
                                                  FeatureBPERMD,
                                                  FeatureExtDiv,
                                                  FeatureMFTB,
                                                  DeprecatedDST,
                                                  FeatureTwoConstNR,
                                                  FeatureUnalignedFloats,
                                                  FeatureISA2_06,
                                                  FeatureFenceKeepsReservation];
  list<SubtargetFeature> P7SpecificFeatures = [];
  list<SubtargetFeature> P7Features =
    !listconcat(P7InheritableFeatures, P7SpecificFeatures);

  // Power8
  list<SubtargetFeature> P8AdditionalFeatures =
    [DirectivePwr8,
     FeatureP8Altivec,
     FeatureP8Vector,
     FeatureP8Crypto,
     FeatureDirectMove,
     FeatureICBT,
     FeaturePartwordAtomic,
     FeatureQuadwordAtomic,
     FeaturePredictableSelectIsExpensive,
     FeatureISA2_07,
     FeatureCRBits
    ];

  list<SubtargetFeature> P8SpecificFeatures = [FeatureAddiLoadFusion,
                                               FeatureHTM,
                                               FeatureAddisLoadFusion];
  list<SubtargetFeature> P8InheritableFeatures =
    !listconcat(P7InheritableFeatures, P8AdditionalFeatures);
  list<SubtargetFeature> P8Features =
    !listconcat(P8InheritableFeatures, P8SpecificFeatures);

  // Power9
  list<SubtargetFeature> P9AdditionalFeatures =
    [DirectivePwr9,
     FeatureP9Altivec,
     FeatureP9Vector,
     FeaturePPCPreRASched,
     FeaturePPCPostRASched,
     FeatureISA3_0
    ];

  // Some features are unique to Power9 and there is no reason to assume
  // they will be part of any future CPUs. One example is the narrower
  // dispatch for vector operations than scalar ones. For the time being,
  // this list also includes scheduling-related features since we do not have
  // enough info to create custom scheduling strategies for future CPUs.
  list<SubtargetFeature> P9SpecificFeatures = [FeatureVectorsUseTwoUnits, FeatureHTM];
  list<SubtargetFeature> P9InheritableFeatures =
    !listconcat(P8InheritableFeatures, P9AdditionalFeatures);
  list<SubtargetFeature> P9Features =
    !listconcat(P9InheritableFeatures, P9SpecificFeatures);

  // Power10
  // For P10 CPU we assume that all of the existing features from Power9
  // still exist with the exception of those we know are Power9 specific.
  list<SubtargetFeature> FusionFeatures = [
    FeatureStoreFusion, FeatureAddLogicalFusion, FeatureLogicalAddFusion,
    FeatureLogicalFusion, FeatureArithAddFusion, FeatureSha3Fusion,
  ];
  list<SubtargetFeature> P10AdditionalFeatures =
    !listconcat(FusionFeatures, [
       DirectivePwr10, FeatureISA3_1, FeaturePrefixInstrs,
       FeaturePCRelativeMemops, FeatureP10Vector, FeatureMMA,
       FeaturePairedVectorMemops, FeatureFastMFLR]);
  list<SubtargetFeature> P10SpecificFeatures = [];
  list<SubtargetFeature> P10InheritableFeatures =
    !listconcat(P9InheritableFeatures, P10AdditionalFeatures);
  list<SubtargetFeature> P10Features =
    !listconcat(P10InheritableFeatures, P10SpecificFeatures);

  // Power11
  // For P11 CPU we assume that all the existing features from Power10
  // still exist with the exception of those we know are Power10 specific.
  list<SubtargetFeature> P11AdditionalFeatures =
    [DirectivePwr11];
  list<SubtargetFeature> P11SpecificFeatures =
    [];
  list<SubtargetFeature> P11InheritableFeatures =
    !listconcat(P10InheritableFeatures, P11AdditionalFeatures);
  list<SubtargetFeature> P11Features =
    !listconcat(P11InheritableFeatures, P11SpecificFeatures);

  // Future
  // For future CPU we assume that all of the existing features from Power11
  // still exist with the exception of those we know are Power11 specific.
  list<SubtargetFeature> FutureAdditionalFeatures = [DirectivePwrFuture,
                                                     FeatureISAFuture,
                                                     FeatureFutureVector];
  list<SubtargetFeature> FutureSpecificFeatures = [];
  list<SubtargetFeature> FutureInheritableFeatures =
    !listconcat(P11InheritableFeatures, FutureAdditionalFeatures);
  list<SubtargetFeature> FutureFeatures =
    !listconcat(FutureInheritableFeatures, FutureSpecificFeatures);
}

// Note: Future features to add when support is extended to more
// recent ISA levels:
//
// DFP          p6, p6x, p7        decimal floating-point instructions
// POPCNTB      p5 through p7      popcntb and related instructions
