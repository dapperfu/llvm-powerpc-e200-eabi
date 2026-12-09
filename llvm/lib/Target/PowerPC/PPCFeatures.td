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
def FeatureLSP : SubtargetFeature<"lsp", "HasLSP", "true",
                                  "Enable Lightweight Signal Processing (LSP) "
                                  "APU instructions">;
// The single-precision embedded floating-point APUs (SPFP) of the e200z3 and File: e200_references/cores/e200z3 Power Architecture Core Reference Manual [e200z3coreRM].pdf PDF p. 143 to 144; e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 135 to 136
// e200z6: scalar efs* and vector evfs* in the GPRs. Their tables list no File: e200_references/cores/e200z3 Power Architecture Core Reference Manual [e200z3coreRM].pdf PDF p. 143 to 144; e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 135 to 136
// double-precision efd* forms, so double precision is soft-float. File: e200_references/cores/e200z3 Power Architecture Core Reference Manual [e200z3coreRM].pdf PDF p. 143 to 144; e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 135 to 136
// Reference Part Number: e200z3coreRM File: e200_references/cores/e200z3 Power Architecture Core Reference Manual [e200z3coreRM].pdf PDF p. 143 to 144; e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 135 to 136
// Reference Location: Section 3.10.6, Table 3-8, pages 3-15 to 3-16 File: e200_references/cores/e200z3 Power Architecture Core Reference Manual [e200z3coreRM].pdf PDF p. 143 to 144; e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 135 to 136
// Reference Revision: Rev. 2, 06/2008 File: e200_references/cores/e200z3 Power Architecture Core Reference Manual [e200z3coreRM].pdf PDF p. 143 to 144; e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 135 to 136
// Reference Part Number: e200z6RM File: e200_references/cores/e200z3 Power Architecture Core Reference Manual [e200z3coreRM].pdf PDF p. 143 to 144; e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 135 to 136
// Reference Location: Section 3.6.4, Table 3-6, pages 3-15 to 3-16 File: e200_references/cores/e200z3 Power Architecture Core Reference Manual [e200z3coreRM].pdf PDF p. 143 to 144; e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 135 to 136
// Reference Revision: Rev. 0, 6/2004 File: e200_references/cores/e200z3 Power Architecture Core Reference Manual [e200z3coreRM].pdf PDF p. 143 to 144; e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 135 to 136
def FeatureSPFP : SubtargetFeature<"spfp", "HasSPFP", "true",
                    "Enable only single-precision SPE embedded floating point "
                    "(no efd* instructions)",
                    [FeatureSPE]>;
// The eight embedded floating-point multiply-add instructions efs[n]madd, File: e200_references/cores/e200z3 Power Architecture Core Reference Manual [e200z3coreRM].pdf PDF p. 39 to 40
// efs[n]msub and their evfs* vector forms. The e200z3 family has them. The File: e200_references/cores/e200z3 Power Architecture Core Reference Manual [e200z3coreRM].pdf PDF p. 39 to 40
// e200z6 with VLE has them per EB689, which is not a core manual. File: e200_references/cores/e200z3 Power Architecture Core Reference Manual [e200z3coreRM].pdf PDF p. 39 to 40
// Reference Part Number: e200z3coreRM File: e200_references/cores/e200z3 Power Architecture Core Reference Manual [e200z3coreRM].pdf PDF p. 39 to 40
// Reference Location: Section 1.3, Table 1-1, pages 1-7 to 1-8 File: e200_references/cores/e200z3 Power Architecture Core Reference Manual [e200z3coreRM].pdf PDF p. 39 to 40
// Reference Revision: Rev. 2, 06/2008 File: e200_references/cores/e200z3 Power Architecture Core Reference Manual [e200z3coreRM].pdf PDF p. 39 to 40
// FIXME: Authoritative core reference required. File: e200_references/cores/e200z3 Power Architecture Core Reference Manual [e200z3coreRM].pdf PDF p. 39 to 40
def FeatureEFPMulAdd : SubtargetFeature<"efp-madd", "HasEFPMulAdd", "true",
                         "Enable the embedded floating-point multiply-add "
                         "instructions",
                         [FeatureSPE]>;
// Embedded Floating-Point Unit version 2 (EFPU2): single precision only, with File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 205; 318 to 321; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 141; 255 to 258; e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 160; 270 to 273
// multiply-add, min, max, square root, half-precision conversions and more File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 205; 318 to 321; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 141; 255 to 258; e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 160; 270 to 273
// vector forms. The three manuals below have the same opcode tables. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 205; 318 to 321; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 141; 255 to 258; e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 160; 270 to 273
// Reference Part Number: e200z4RM File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 205; 318 to 321; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 141; 255 to 258; e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 160; 270 to 273
// Reference Location: Chapter 6, Tables 6-16 and 6-17, pages 6-114 to 6-117 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 205; 318 to 321; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 141; 255 to 258; e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 160; 270 to 273
// Reference Revision: Rev. 0, 10/2009 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 205; 318 to 321; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 141; 255 to 258; e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 160; 270 to 273
// Reference Part Number: e200z759n3CRM File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 205; 318 to 321; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 141; 255 to 258; e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 160; 270 to 273
// Reference Location: Chapter 5, Tables 5-16 and 5-17, pages 257 to 260 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 205; 318 to 321; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 141; 255 to 258; e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 160; 270 to 273
// Reference Revision: Rev. 2, January 2015 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 205; 318 to 321; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 141; 255 to 258; e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 160; 270 to 273
// Reference Part Number: e200z760RM File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 205; 318 to 321; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 141; 255 to 258; e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 160; 270 to 273
// Reference Location: Chapter 5, Tables 5-16 and 5-17, pages 5-111 to 5-114 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 205; 318 to 321; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 141; 255 to 258; e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 160; 270 to 273
// Reference Revision: Rev. 2, 06/2012 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 205; 318 to 321; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 141; 255 to 258; e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 160; 270 to 273
// Implements: SRS005
def FeatureEFPU2 : SubtargetFeature<"efpu2", "HasEFPU2", "true",
                                        "Enable Embedded Floating-Point APU 2 instructions",
                                        [FeatureSPFP, FeatureEFPMulAdd]>;
// SPE version 2.1: SIMD on two, four or eight elements of the 64-bit GPRs and File: e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 274; e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 4 and 5; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 259
// an accumulator, fully backward compatible with SPE 1.1. The e200z760n3 and File: e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 274; e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 4 and 5; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 259
// the e200z7260n3 have it. The e200z759n3 has SPE 1.1 and does not set it. File: e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 274; e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 4 and 5; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 259
// Reference Part Number: e200z760RM File: e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 274; e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 4 and 5; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 259
// Reference Location: Chapter 6, page 6-1 File: e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 274; e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 4 and 5; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 259
// Reference Revision: Rev. 2, 06/2012 File: e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 274; e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 4 and 5; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 259
// Reference Part Number: AN4802 File: e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 274; e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 4 and 5; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 259
// Reference Location: Section 2.1, Tables 3 and 4, pages 4-5 File: e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 274; e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 4 and 5; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 259
// Reference Revision: Rev 0, 10/2013 File: e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 274; e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 4 and 5; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 259
// Reference Part Number: e200z759n3CRM File: e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 274; e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 4 and 5; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 259
// Reference Location: Chapter 6, page 261 File: e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 274; e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 4 and 5; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 259
// Reference Revision: Rev. 2, January 2015 File: e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 274; e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 4 and 5; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 259
// Implements: SRS215
// Implements: SRS216
def FeatureSPE2 : SubtargetFeature<"spe2", "HasSPE2", "true",
                                   "Enable SPE2 instructions",
                                   [FeatureSPE]>;
// Thirty-two 64-bit GPRs. Book E integer instructions use the low 32 bits and File: e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 63; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 31; e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 4; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 43
// SPE and EFPU instructions use all 64. This is not Feature64Bit: the machine File: e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 63; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 31; e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 4; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 43
// stays 32-bit. File: e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 63; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 31; e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 4; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 43
// Reference Part Number: e200z760RM File: e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 63; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 31; e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 4; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 43
// Reference Location: Section 2.1, page 2-4 File: e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 63; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 31; e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 4; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 43
// Reference Revision: Rev. 2, 06/2012 File: e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 63; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 31; e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 4; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 43
// Reference Part Number: e200z759n3CRM File: e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 63; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 31; e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 4; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 43
// Reference Location: Section 2.1, page 33 File: e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 63; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 31; e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 4; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 43
// Reference Revision: Rev. 2, January 2015 File: e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 63; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 31; e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 4; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 43
// Reference Part Number: AN4802 File: e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 63; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 31; e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 4; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 43
// Reference Location: Section 2.1, Table 3, page 4 (e200z7260n3: 32x64) File: e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 63; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 31; e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 4; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 43
// Reference Revision: Rev 0, 10/2013 File: e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 63; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 31; e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 4; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 43
// FIXME: e200z4RM, Rev. 0, page 1-1 gives the e200z446n3 64-bit GPRs, but File: e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 63; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 31; e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 4; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 43
// the e200z446n3 processor model does not set this feature. File: e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 63; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 31; e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 4; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 43
// Implements: SRS215
// Implements: SRS216
def FeatureGPR64File : SubtargetFeature<"gpr64", "HasGPR64File", "true",
                         "Thirty-two 64-bit general-purpose registers">;
// Scalar-only embedded floating point: the efs* instructions in 32-bit GPRs, File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 3, 4 and 5
// without brinc, ev* or efd*, so the 64-bit SPE vector types are not legal. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 3, 4 and 5
// AN4802 gives e200z4201n3, e200z4204n3, e200z425n3, e200z425Bn3, e200z4251n3 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 3, 4 and 5
// and e200z710n3 32x32 GPRs and scalar floating point; vector needs the SPE. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 3, 4 and 5
// Reference Part Number: AN4802 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 3, 4 and 5
// Reference Location: Section 2.1, Table 3 and text, pages 3-5 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 3, 4 and 5
// Reference Revision: Rev 0, 10/2013 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 3, 4 and 5
// FIXME: Authoritative core reference required. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 3, 4 and 5
// Implements: SRS026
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
def FeatureFPCVT     : SubtargetFeature<"fpcvt", "HasFPCVT", "true",
  "Enable fc[ft]* (unsigned and single-precision) and lfiwzx instructions",
                                        [FeatureFPU]>;
// Implements: SRS005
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
def FeatureICBT      : SubtargetFeature<"icbt","HasICBT", "true",
                                        "Enable icbt instruction">;
def FeatureBookE     : SubtargetFeature<"booke", "IsBookE", "true",
                                        "Enable Book E instructions",
                                        [FeatureICBT]>;
def FeatureMSYNC     : SubtargetFeature<"msync", "HasOnlyMSYNC", "true",
                              "Has only the msync instruction instead of sync",
                              [FeatureBookE]>;
def FeatureE500      : SubtargetFeature<"e500", "IsE500", "true",
                                        "Enable E500/E500mc instructions">;
// The Variable-Length Encoding (VLE) category: the 16-bit se_ and 32-bit e_ File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 23; e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 4
// instructions, generated when this is set (as with -mvle). The e200z0 and File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 23; e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 4
// e200z0h implement only VLE, and most MPC57xx cores are VLE only. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 23; e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 4
// Reference Part Number: e200z0CORERM File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 23; e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 4
// Reference Location: Section 1.1, page 1-1 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 23; e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 4
// Reference Revision: Rev. 0, 4/2008 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 23; e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 4
// Reference Part Number: AN4802 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 23; e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 4
// Reference Location: Section 2.1, Table 3 Book E column and text, page 4 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 23; e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 4
// Reference Revision: Rev 0, 10/2013 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 23; e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 4
// Engineering Note: VLE cores are Book E implementations, so this implies File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 23; e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 4
// FeatureBookE. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 23; e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 4
// Implements: SRS005
def FeatureVLE       : SubtargetFeature<"vle", "HasVLE", "true",
                         "Enable Variable-Length Encoding (VLE) instructions",
                         [FeatureBookE]>;
// The Volatile Context Save/Restore category: the VLE e_lmv* and e_stmv* File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 108; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 77; e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 109
// instructions that save and restore r0, r3-r12, CR, LR, CTR, XER and the File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 108; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 77; e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 109
// save/restore register pairs on interrupt entry. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 108; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 77; e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 109
// Reference Part Number: e200z4RM File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 108; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 77; e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 109
// Reference Location: Section 3.15, Table 3-4, page 3-16 (e200z446n3) File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 108; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 77; e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 109
// Reference Revision: Rev. 0, 10/2009 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 108; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 77; e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 109
// Reference Part Number: e200z759n3CRM File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 108; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 77; e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 109
// Reference Location: Section 3.14, page 79 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 108; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 77; e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 109
// Reference Revision: Rev. 2, January 2015 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 108; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 77; e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 109
// Reference Part Number: e200z760RM File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 108; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 77; e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 109
// Reference Location: Section 3.14, page 3-16 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 108; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 77; e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 109
// Reference Revision: Rev. 2, 06/2012 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 108; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 77; e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 109
def FeatureVolatileContext : SubtargetFeature<"volatile-context",
                               "HasVolatileContext", "true",
                               "Enable the VLE volatile context save and "
                               "restore instructions">;
// The Debug Notify Halt instructions dnh, e_dnh and se_dnh move the core into File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 100; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 69; e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 100
// a debug halted state when an external debugger has enabled it. e_dnh and File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 100; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 69; e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 100
// se_dnh exist only in VLE pages. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 100; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 69; e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 100
// Reference Part Number: e200z4RM File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 100; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 69; e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 100
// Reference Location: Section 3.11.1, page 3-8 (e200z446n3) File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 100; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 69; e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 100
// Reference Revision: Rev. 0, 10/2009 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 100; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 69; e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 100
// Reference Part Number: e200z759n3CRM File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 100; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 69; e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 100
// Reference Location: Section 3.10.1, page 71 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 100; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 69; e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 100
// Reference Revision: Rev. 2, January 2015 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 100; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 69; e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 100
// Reference Part Number: e200z760RM File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 100; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 69; e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 100
// Reference Location: Section 3.10.1, page 3-7 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 100; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 69; e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 100
// Reference Revision: Rev. 2, 06/2012 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 100; e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf PDF p. 69; e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf PDF p. 100
def FeatureDNH       : SubtargetFeature<"dnh", "HasDNH", "true",
                         "Enable the Debug Notify Halt instructions">;
// The 32-bit VLE system call e_sc. No e200 core reference manual and not File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
// AN4802 lists it. It is set on the e200z4251n3, e200z4201n3 and e200z7260n3. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
// FIXME: Authoritative core reference required. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
// Implements: SRS005
def FeatureVLESC     : SubtargetFeature<"vle-esc", "HasVLESC", "true",
                         "Enable the 32-bit VLE system call e_sc",
                         [FeatureVLE]>;
// The core memory protection unit (MPU) of MPC57xx e200 cores, in place of an File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 5 and 6
// MMU: mpure, mpuwe and mpusync read, write and synchronize its entries File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 5 and 6
// through the MAS registers. AN4802 gives a 24-entry MPU to the e200z4251n3, File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 5 and 6
// e200z4201n3 and e200z7260n3, which set this, and to the e200z425n3, File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 5 and 6
// e200z425Bn3 and e200z710n3, which do not. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 5 and 6
// Reference Part Number: AN4802 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 5 and 6
// Reference Location: Section 2.2, Table 5, pages 5-6 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 5 and 6
// Reference Revision: Rev 0, 10/2013 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 5 and 6
// FIXME: Authoritative core reference required. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 5 and 6
def FeatureMPU       : SubtargetFeature<"mpu", "HasMPU", "true",
                         "Enable the e200 core MPU instructions mpure, mpuwe "
                         "and mpusync",
                         [FeatureBookE]>;
// The Decorated Storage category: loads and stores that send a decoration in File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
// rA with the address in rB to the memory controller, and the notify dsn. No File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
// e200 core reference manual and not AN4802 describes it. The e200z4251n3, File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
// e200z4201n3 and e200z7260n3 get it through FeatureDecoratedCacheBypass. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
// FIXME: Authoritative core reference required. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
// Implements: SRS005
def FeatureDecoratedStorage : SubtargetFeature<"decorated-storage",
                         "HasDecoratedStorage", "true",
                         "Enable the decorated storage instructions",
                         [FeatureBookE]>;
// The cache-bypass decorated loads and stores l[bhw]dcbx and st[bhw]dcbx act File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
// as cache-inhibited whatever the storage attributes. No e200 core reference File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
// manual and not AN4802 describes them. The e200z4251n3, e200z4201n3 and File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
// e200z7260n3 set this. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
// FIXME: Authoritative core reference required. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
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
def FeatureDirectMove :
  SubtargetFeature<"direct-move", "HasDirectMove", "true",
                   "Enable Power8 direct move instructions",
                   [FeatureVSX]>;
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
def FeatureHTM : SubtargetFeature<"htm", "HasHTM", "true",
                                  "Enable Hardware Transactional Memory instructions">;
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
def HasSPE  : Predicate<"Subtarget->hasSPE()">,
              AssemblerPredicate<(all_of FeatureSPE), "spe">;
// Implements: SRS239
def HasLSP  : Predicate<"Subtarget->hasLSP()">,
              AssemblerPredicate<(all_of FeatureLSP), "lsp">;
// Implements: SRS240
def HasSPEOrLSP : Predicate<"Subtarget->hasSPE() || Subtarget->hasLSP()">,
                  AssemblerPredicate<(any_of FeatureSPE, FeatureLSP)>;
// SPE.Embedded Float Scalar Double (efd*), which single-precision units lack.
def HasSPEFloatDouble : Predicate<"!Subtarget->hasSPFP()">,
                        AssemblerPredicate<(all_of (none_of FeatureSPFP))>;
// brinc and the SPE vector instructions, including the vector floating-point
// ones, which cores with only scalar embedded floating point lack.
def HasSPEVector : Predicate<"!Subtarget->hasOnlyScalarEFP()">,
                   AssemblerPredicate<(all_of (none_of FeatureOnlyScalarEFP))>;
def HasEFPMulAdd : Predicate<"Subtarget->hasEFPMulAdd()">,
                   AssemblerPredicate<(all_of FeatureEFPMulAdd), "efp-madd">;
def HasEFPU2 : Predicate<"Subtarget->hasEFPU2()">,
               AssemblerPredicate<(all_of FeatureEFPU2), "efpu2">;
def HasSPE2 : Predicate<"Subtarget->hasSPE2()">,
              AssemblerPredicate<(all_of FeatureSPE2), "spe2">;
// CR bits are allocatable (i1 in CRBITRC); PPCTargetMachine turns them on
// from -O2.
def UseCRBits : Predicate<"Subtarget->useCRBits()">;
def NoCRBits : Predicate<"!Subtarget->useCRBits()">;
// Implements: SRS002
def HasVLE  : Predicate<"Subtarget->hasVLE()">,
              AssemblerPredicate<(all_of FeatureVLE), "vle">;
def NotVLE  : Predicate<"!Subtarget->hasVLE()">;
def HasVolatileContext : Predicate<"Subtarget->hasVolatileContext()">,
    AssemblerPredicate<(all_of FeatureVolatileContext), "volatile-context">;
def HasDNH  : Predicate<"Subtarget->hasDNH()">,
              AssemblerPredicate<(all_of FeatureDNH), "dnh">;
def HasVLESC : Predicate<"Subtarget->hasVLESC()">,
               AssemblerPredicate<(all_of FeatureVLESC), "vle-esc">;
def HasMPU  : Predicate<"Subtarget->hasMPU()">,
              AssemblerPredicate<(all_of FeatureMPU), "mpu">;
def HasDecoratedStorage : Predicate<"Subtarget->hasDecoratedStorage()">,
    AssemblerPredicate<(all_of FeatureDecoratedStorage), "decorated-storage">;
def HasDecoratedCacheBypass : Predicate<"Subtarget->hasDecoratedCacheBypass()">,
    AssemblerPredicate<(all_of FeatureDecoratedCacheBypass),
                       "decorated-cache-bypass">;
// Book E and Power ISA 3.0 define different wait instructions: extended opcode
// 62 with WC and WH in the EREF (Wait category) and the e200 reference manuals,
// and extended opcode 30 with L in Power ISA 3.0.
def HasBookEWait : Predicate<"Subtarget->isBookE()">,
                   AssemblerPredicate<(all_of FeatureBookE), "booke">;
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
