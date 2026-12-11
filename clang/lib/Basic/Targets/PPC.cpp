//===--- PPC.cpp - Implement PPC target feature support -------------------===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//
//
// This file implements PPC TargetInfo objects.
//
//===----------------------------------------------------------------------===//

#include "PPC.h"
#include "clang/Basic/Diagnostic.h"
#include "clang/Basic/MacroBuilder.h"
#include "clang/Basic/TargetBuiltins.h"
#include "llvm/TargetParser/PPCTargetParser.h"
#include <optional>

using namespace clang;
using namespace clang::targets;

static constexpr int NumBuiltins =
    clang::PPC::LastTSBuiltin - Builtin::FirstTSBuiltin;

static constexpr llvm::StringTable BuiltinStrings =
    CLANG_BUILTIN_STR_TABLE_START
#define BUILTIN CLANG_BUILTIN_STR_TABLE
#define TARGET_BUILTIN CLANG_TARGET_BUILTIN_STR_TABLE
#include "clang/Basic/BuiltinsPPC.def"
    ;

static constexpr auto BuiltinInfos = Builtin::MakeInfos<NumBuiltins>({
#define BUILTIN CLANG_BUILTIN_ENTRY
#define TARGET_BUILTIN CLANG_TARGET_BUILTIN_ENTRY
#define LIBBUILTIN CLANG_LIBBUILTIN_ENTRY
#include "clang/Basic/BuiltinsPPC.def"
});

/// handleTargetFeatures - Perform initialization based on the user
/// configured set of features.
///
/// Double Reference: Turns the -target-feature list into PPCTargetInfo state.
/// For e200 it records +vle, +lsp, +efp-scalar-only, +spe, +efpu2 and +spe2,
/// makes long double the 64-bit IEEE double for any SPE-family feature, and
/// forces soft float for the e200z210n3.
///
/// Requirements:
///   SRS220, SRS221 and IRS056 are already linked by the Implements lines
///   inside this function. This header adds no link. The long double choice is
///   the subject of IRS029, which reqs/trace/file_register.tsv does not map to
///   this file.
///
/// References:
///   NXP/Freescale:
///     EREF 2.0, A Programmer's Reference Manual for Freescale Power
///     Architecture Processors, Rev. 0, 09/2011 (Freescale Semiconductor).
///     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf
///     Section 1.1.5.3.1, Table 1-2 PowerISA category acronyms, PDF p. 42,
///     printed p. 1-7. Lists SP, SP.FS, SP.FD, SP.FV and VLE as separate
///     categories. It does not name LSP or SPE2.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/EREF%202.0%20Programmer's%20Reference%20Manual%20for%20Freescale%20Power%20Architecture%20Processors%20%5BEREFRM%5D.pdf#page=42
///     Power Architecture 32-bit ABI Supplement 1.0 Embedded, 1.3, April 19,
///     2011 (Freescale Semiconductor with IBM, Green Hills, CodeSourcery and
///     Eager Consulting).
///     e200_references/abi/Power Architecture 32-bit Application Binary Interface Supplement 1.0 Embedded.pdf
///     Section 3.1.2, Table 3-10 Long Double Is Double Type, PDF p. 16, printed
///     p. 8. Table 3-10 allows long double to be double: 8 bytes, doubleword
///     aligned.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/abi/Power%20Architecture%2032-bit%20Application%20Binary%20Interface%20Supplement%201.0%20Embedded.pdf#page=16
///   STMicroelectronics:
///     RM0004, Programmer's reference manual for Book E processors, DocID13694
///     Rev 2, May 2015 (STMicroelectronics).
///     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf
///     Sections 2.1.1 Auxiliary processing units and 2.2 Instruction set, PDF
///     p. 34, printed p. 34. Lists the SPE APU and the embedded vector, scalar
///     single and scalar double floating-point APUs as separate APUs. It does
///     not name VLE, LSP or SPE2 and says nothing of long double.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Programmer's%20Reference%20Manual%20for%20Book%20E%20Processors%20%5BRM0004%5D.pdf#page=34
///
/// Applicability:
///   Clang front end, PowerPC targets. The e200 branches are +vle, +lsp,
///   +efp-scalar-only, +spe, +efpu2, +spe2 and -mcpu=e200z210n3.
///
/// Errata:
///   NOT_ASSESSED
///
/// Reference Assessment:
///   DUAL_PARTIAL
///   Both manufacturers treat SPE and embedded floating point as optional
///   units. The LSP, SPE2 and long double branches have NXP-side text only, and
///   the feature spellings are LLVM names. See DRD-CLANG-PPC-CPP-001 (long
///   double) and DRD-CLANG-PPC-CPP-003 (efpu2 sets HasSPE).
///
/// Verification:
///   This commit ran the comment-only check and did not run llvm-lit. Related
///   tests, not run: clang/test/Driver/ppc-features.cpp (efpu2),
///   clang/test/Driver/s32r-cpu.c (spe2).
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Traceability of e200 front-end target configuration to
///   manufacturer pages.
///   Review: Independent review not performed.
bool PPCTargetInfo::handleTargetFeatures(std::vector<std::string> &Features,
                                         DiagnosticsEngine &Diags) {
  FloatABI = HardFloat;
  for (const auto &Feature : Features) {
    if (Feature == "+altivec") {
      HasAltivec = true;
    } else if (Feature == "+vsx") {
      HasVSX = true;
    } else if (Feature == "+power8-vector") {
      HasP8Vector = true;
    } else if (Feature == "+crypto") {
      HasP8Crypto = true;
    } else if (Feature == "+htm") {
      HasHTM = true;
    } else if (Feature == "+float128") {
      HasFloat128 = !getTriple().isOSAIX();
    } else if (Feature == "+power9-vector") {
      HasP9Vector = true;
    } else if (Feature == "+power10-vector") {
      HasP10Vector = true;
    } else if (Feature == "+future-vector") {
      HasFutureVector = true;
    } else if (Feature == "+pcrelative-memops") {
      HasPCRelativeMemops = true;
    // Adds the e200 behavior in PPCTargetInfo::handleTargetFeatures.
    } else if (Feature == "+lsp") {
      HasLSP = true;
    } else if (Feature == "+vle") {
      HasVLE = true;
    } else if (Feature == "+efp-scalar-only") {
      HasOnlyScalarEFP = true;
    } else if (Feature == "+spe" || Feature == "+efpu2" ||
               Feature == "+spe2") {
      HasStrictFP = false;
      HasSPE = true;
      // SPE2PIM 2.2.5 names only __SPE__.
      // SPE2PIM 3.7.1. Like SPE, SPE2 has no predefined macro of its own:
      // SPE2PIM 2.2.5 names only __SPE__.
      if (Feature == "+spe2")
        HasSPE2 = true;
      LongDoubleWidth = LongDoubleAlign = 64;
      LongDoubleFormat = &llvm::APFloat::IEEEdouble();
    } else if (Feature == "+frsqrte") {
      HasFrsqrte = true;
    } else if (Feature == "+frsqrtes") {
      HasFrsqrtes = true;
    } else if (Feature == "-hard-float") {
      FloatABI = SoftFloat;
    } else if (Feature == "+mma") {
      HasMMA = true;
    } else if (Feature == "+rop-protect") {
      HasROPProtect = true;
    } else if (Feature == "+quadword-atomics") {
      HasQuadwordAtomics = true;
    } else if (Feature == "+longcall") {
      UseLongCalls = true;
    }
    // TODO: Finish this list and add an assert that we've handled them
    // all.
  }

  // The e200z4204n3 comment records scalar embedded floating point
  // in the GPRs. AN4802 Table 3 prints the MPC5748G revision 1.0
  // row for e200z4204n3 with Floating Point Scalar. This function
  // does not assign a float ABI for that core.
  //
  // Requirements:
  //   SRS220.
  //
  // References:
  //   NXP:
  //     cores/MPC57xx e200zx Core Differences [AN4802].pdf
  //     Document: AN4802
  //     Revision: Rev 0
  //     Date: 10/2013
  //     Section: 2.1 e200zx core execution options, Table 3
  //     Page: 4
  //     PDF Page: 4
  //     The MPC5748G revision 1.0 row names e200z4204n3. The
  //     Floating Point column is Scalar. The Rev 0 pages name
  //     Freescale as the publisher. The page does not name a
  //     mask set.
  //
  // Applicability:
  //   Chip: MPC5748G
  //   Silicon: unavailable
  //   Core: e200z4204n3
  //   Restrictions: This function does not change the float ABI
  //   for e200z4204n3. The table Revision column prints 1.0.
  //
  // Errata:
  //   UNAVAILABLE. No MPC5748G mask-set errata file was opened
  //   for this comment.
  //
  // Reference Assessment:
  //   SINGLE_VERIFIED
  //
  // Verification:
  //   clang/test/Driver/ppc-mpc5748g.c is the driver test for the
  //   MPC5748G processor names. This commit did not run that test.
  //
  // Functional Safety:
  //   Objective: ASIL-D / SIL 4 tool qualification support.
  //   Evidence: Device-to-core configuration traceability.
  //   Review: AI-assisted reference check only. Independent human
  //   review is outstanding.
  // Records the e200 behavior covered by PPC.
  // [Req: SRS220]
  // The e200z210n3 assignment forces the soft-float ABI. AN4802
  // Table 3 prints MPC5748G revision 1.0 Core 2 as e200z210n3 with
  // Floating Point No. That page does not name a silicon mask, and
  // the assignment is unchanged.
  //
  // Requirements:
  //   SRS221, IRS056.
  //
  // References:
  //   NXP:
  //     cores/MPC57xx e200zx Core Differences [AN4802].pdf
  //     Document: AN4802
  //     Revision: Rev 0
  //     Date: 10/2013
  //     Section: 2.1 e200zx core execution options, Table 3
  //     Page: 3
  //     PDF Page: 3
  //     The MPC5748G row, revision 1.0, Core 2, names e200z210n3.
  //     The Floating Point column is No. The Rev 0 pages name
  //     Freescale as the publisher.
  //
  // Applicability:
  //   Chip: MPC5748G
  //   Silicon: unavailable
  //   Core: e200z210n3
  //   Restrictions: The soft-float assignment is unchanged. The
  //   table Revision column prints 1.0. The page does not name a
  //   mask set.
  //
  // Errata:
  //   UNAVAILABLE. No MPC5748G mask-set errata file was opened
  //   for this comment.
  //
  // Reference Assessment:
  //   SINGLE_VERIFIED
  //
  // Verification:
  //   clang/test/Driver/ppc-mpc5748g.c checks that -mhard-float is
  //   rejected for -mcpu=e200z210n3. This commit did not run that
  //   test.
  //
  // Functional Safety:
  //   Objective: ASIL-D / SIL 4 tool qualification support.
  //   Evidence: Device-to-core configuration traceability.
  //   Review: AI-assisted reference check only. Independent human
  //   review is outstanding.
  // Records the e200 behavior covered by PPC.
  // [Req: SRS221]
  // [Req: IRS056]

  // Adds the e200 behavior in PPCTargetInfo::handleTargetFeatures.
  // [Req: SRS221]
  // [Req: IRS056]
  if (CPU == "e200z210n3")
    FloatABI = SoftFloat;

  return true;
}

/// Double Reference: Defines the IBM XL C compatibility spellings of PowerPC
/// builtins (BCD, trap, FPSCR and similar). getTargetDefines calls it only for
/// AIX and Linux triples, so it does nothing for powerpc-unknown-eabi.
///
/// Requirements:
///   N/A - Internal Clang implementation detail for AIX and Linux. No reqs/ UID
///   covers it.
///
/// References:
///   NXP/Freescale:
///     EREF 2.0, A Programmer's Reference Manual for Freescale Power
///     Architecture Processors, Rev. 0, 09/2011 (Freescale Semiconductor).
///     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf
///     Section 1.1.5.3.1, Table 1-2 PowerISA category acronyms, PDF p. 42,
///     printed p. 1-7. No BCD, decimal or XL category is listed. Closest
///     section; the page does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/EREF%202.0%20Programmer's%20Reference%20Manual%20for%20Freescale%20Power%20Architecture%20Processors%20%5BEREFRM%5D.pdf#page=42
///   STMicroelectronics:
///     RM0004, Programmer's reference manual for Book E processors, DocID13694
///     Rev 2, May 2015 (STMicroelectronics).
///     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf
///     Sections 2.1.1 Auxiliary processing units and 2.2 Instruction set, PDF
///     p. 34, printed p. 34. The APU list. Closest section; the page does not
///     define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Programmer's%20Reference%20Manual%20for%20Book%20E%20Processors%20%5BRM0004%5D.pdf#page=34
///
/// Applicability:
///   AIX and Linux PowerPC triples. Not reached for the e200 EABI triples.
///
/// Errata:
///   N/A
///
/// Reference Assessment:
///   N/A
///   Neither page defines the XL compiler macros; they are an IBM compiler
///   convention.
///
/// Verification:
///   This commit ran the comment-only check and did not run llvm-lit.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Configuration management of a Clang implementation detail.
///   Review: Independent review not performed.
static void defineXLCompatMacros(MacroBuilder &Builder) {
  Builder.defineMacro("__builtin_bcdcopysign", "__builtin_ppc_bcdcopysign");
  Builder.defineMacro("__builtin_bcdsetsign", "__builtin_ppc_bcdsetsign");
  Builder.defineMacro("__builtin_bcdshift", "__builtin_ppc_bcdshift");
  Builder.defineMacro("__builtin_bcdshiftround", "__builtin_ppc_bcdshiftround");
  Builder.defineMacro("__builtin_bcdtruncate", "__builtin_ppc_bcdtruncate");
  Builder.defineMacro("__builtin_bcdunsignedtruncate",
                      "__builtin_ppc_bcdunsignedtruncate");
  Builder.defineMacro("__builtin_bcdunsignedshift",
                      "__builtin_ppc_bcdunsignedshift");
  Builder.defineMacro("__builtin_national2packed",
                      "__builtin_ppc_national2packed");
  Builder.defineMacro("__builtin_packed2national",
                      "__builtin_ppc_packed2national");
  Builder.defineMacro("__builtin_packed2zoned", "__builtin_ppc_packed2zoned");
  Builder.defineMacro("__builtin_zoned2packed", "__builtin_ppc_zoned2packed");
  Builder.defineMacro("__cdtbcd", "__builtin_ppc_cdtbcd");
  Builder.defineMacro("__cbcdtd", "__builtin_ppc_cbcdtd");
  Builder.defineMacro("__addg6s", "__builtin_ppc_addg6s");
  Builder.defineMacro("__popcntb", "__builtin_ppc_popcntb");
  Builder.defineMacro("__poppar4", "__builtin_ppc_poppar4");
  Builder.defineMacro("__poppar8", "__builtin_ppc_poppar8");
  Builder.defineMacro("__eieio", "__builtin_ppc_eieio");
  Builder.defineMacro("__iospace_eieio", "__builtin_ppc_iospace_eieio");
  Builder.defineMacro("__isync", "__builtin_ppc_isync");
  Builder.defineMacro("__lwsync", "__builtin_ppc_lwsync");
  Builder.defineMacro("__iospace_lwsync", "__builtin_ppc_iospace_lwsync");
  Builder.defineMacro("__sync", "__builtin_ppc_sync");
  Builder.defineMacro("__iospace_sync", "__builtin_ppc_iospace_sync");
  Builder.defineMacro("__dcbfl", "__builtin_ppc_dcbfl");
  Builder.defineMacro("__dcbflp", "__builtin_ppc_dcbflp");
  Builder.defineMacro("__dcbst", "__builtin_ppc_dcbst");
  Builder.defineMacro("__dcbt", "__builtin_ppc_dcbt");
  Builder.defineMacro("__dcbtst", "__builtin_ppc_dcbtst");
  Builder.defineMacro("__dcbz", "__builtin_ppc_dcbz");
  Builder.defineMacro("__icbt", "__builtin_ppc_icbt");
  Builder.defineMacro("__compare_and_swap", "__builtin_ppc_compare_and_swap");
  Builder.defineMacro("__compare_and_swaplp",
                      "__builtin_ppc_compare_and_swaplp");
  Builder.defineMacro("__fetch_and_add", "__builtin_ppc_fetch_and_add");
  Builder.defineMacro("__fetch_and_addlp", "__builtin_ppc_fetch_and_addlp");
  Builder.defineMacro("__fetch_and_and", "__builtin_ppc_fetch_and_and");
  Builder.defineMacro("__fetch_and_andlp", "__builtin_ppc_fetch_and_andlp");
  Builder.defineMacro("__fetch_and_or", "__builtin_ppc_fetch_and_or");
  Builder.defineMacro("__fetch_and_orlp", "__builtin_ppc_fetch_and_orlp");
  Builder.defineMacro("__fetch_and_swap", "__builtin_ppc_fetch_and_swap");
  Builder.defineMacro("__fetch_and_swaplp", "__builtin_ppc_fetch_and_swaplp");
  Builder.defineMacro("__ldarx", "__builtin_ppc_ldarx");
  Builder.defineMacro("__lwarx", "__builtin_ppc_lwarx");
  Builder.defineMacro("__lharx", "__builtin_ppc_lharx");
  Builder.defineMacro("__lbarx", "__builtin_ppc_lbarx");
  Builder.defineMacro("__stfiw", "__builtin_ppc_stfiw");
  Builder.defineMacro("__stdcx", "__builtin_ppc_stdcx");
  Builder.defineMacro("__stwcx", "__builtin_ppc_stwcx");
  Builder.defineMacro("__sthcx", "__builtin_ppc_sthcx");
  Builder.defineMacro("__stbcx", "__builtin_ppc_stbcx");
  Builder.defineMacro("__tdw", "__builtin_ppc_tdw");
  Builder.defineMacro("__tw", "__builtin_ppc_tw");
  Builder.defineMacro("__trap", "__builtin_ppc_trap");
  Builder.defineMacro("__trapd", "__builtin_ppc_trapd");
  Builder.defineMacro("__fcfid", "__builtin_ppc_fcfid");
  Builder.defineMacro("__fcfud", "__builtin_ppc_fcfud");
  Builder.defineMacro("__fctid", "__builtin_ppc_fctid");
  Builder.defineMacro("__fctidz", "__builtin_ppc_fctidz");
  Builder.defineMacro("__fctiw", "__builtin_ppc_fctiw");
  Builder.defineMacro("__fctiwz", "__builtin_ppc_fctiwz");
  Builder.defineMacro("__fctudz", "__builtin_ppc_fctudz");
  Builder.defineMacro("__fctuwz", "__builtin_ppc_fctuwz");
  Builder.defineMacro("__cmpeqb", "__builtin_ppc_cmpeqb");
  Builder.defineMacro("__cmprb", "__builtin_ppc_cmprb");
  Builder.defineMacro("__setb", "__builtin_ppc_setb");
  Builder.defineMacro("__cmpb", "__builtin_ppc_cmpb");
  Builder.defineMacro("__mulhd", "__builtin_ppc_mulhd");
  Builder.defineMacro("__mulhdu", "__builtin_ppc_mulhdu");
  Builder.defineMacro("__mulhw", "__builtin_ppc_mulhw");
  Builder.defineMacro("__mulhwu", "__builtin_ppc_mulhwu");
  Builder.defineMacro("__maddhd", "__builtin_ppc_maddhd");
  Builder.defineMacro("__maddhdu", "__builtin_ppc_maddhdu");
  Builder.defineMacro("__maddld", "__builtin_ppc_maddld");
  Builder.defineMacro("__rlwnm", "__builtin_ppc_rlwnm");
  Builder.defineMacro("__rlwimi", "__builtin_ppc_rlwimi");
  Builder.defineMacro("__rldimi", "__builtin_ppc_rldimi");
  Builder.defineMacro("__load2r", "__builtin_ppc_load2r");
  Builder.defineMacro("__load4r", "__builtin_ppc_load4r");
  Builder.defineMacro("__load8r", "__builtin_ppc_load8r");
  Builder.defineMacro("__store2r", "__builtin_ppc_store2r");
  Builder.defineMacro("__store4r", "__builtin_ppc_store4r");
  Builder.defineMacro("__store8r", "__builtin_ppc_store8r");
  Builder.defineMacro("__extract_exp", "__builtin_ppc_extract_exp");
  Builder.defineMacro("__extract_sig", "__builtin_ppc_extract_sig");
  Builder.defineMacro("__mtfsb0", "__builtin_ppc_mtfsb0");
  Builder.defineMacro("__mtfsb1", "__builtin_ppc_mtfsb1");
  Builder.defineMacro("__mtfsf", "__builtin_ppc_mtfsf");
  Builder.defineMacro("__mtfsfi", "__builtin_ppc_mtfsfi");
  Builder.defineMacro("__insert_exp", "__builtin_ppc_insert_exp");
  Builder.defineMacro("__fmsub", "__builtin_ppc_fmsub");
  Builder.defineMacro("__fmsubs", "__builtin_ppc_fmsubs");
  Builder.defineMacro("__fnmadd", "__builtin_ppc_fnmadd");
  Builder.defineMacro("__fnmadds", "__builtin_ppc_fnmadds");
  Builder.defineMacro("__fnmsub", "__builtin_ppc_fnmsub");
  Builder.defineMacro("__fnmsubs", "__builtin_ppc_fnmsubs");
  Builder.defineMacro("__fre", "__builtin_ppc_fre");
  Builder.defineMacro("__fres", "__builtin_ppc_fres");
  Builder.defineMacro("__swdiv_nochk", "__builtin_ppc_swdiv_nochk");
  Builder.defineMacro("__swdivs_nochk", "__builtin_ppc_swdivs_nochk");
  Builder.defineMacro("__alloca", "__builtin_alloca");
  Builder.defineMacro("__vcipher", "__builtin_altivec_crypto_vcipher");
  Builder.defineMacro("__vcipherlast", "__builtin_altivec_crypto_vcipherlast");
  Builder.defineMacro("__vncipher", "__builtin_altivec_crypto_vncipher");
  Builder.defineMacro("__vncipherlast",
                      "__builtin_altivec_crypto_vncipherlast");
  Builder.defineMacro("__vpermxor", "__builtin_altivec_crypto_vpermxor");
  Builder.defineMacro("__vpmsumb", "__builtin_altivec_crypto_vpmsumb");
  Builder.defineMacro("__vpmsumd", "__builtin_altivec_crypto_vpmsumd");
  Builder.defineMacro("__vpmsumh", "__builtin_altivec_crypto_vpmsumh");
  Builder.defineMacro("__vpmsumw", "__builtin_altivec_crypto_vpmsumw");
  Builder.defineMacro("__divde", "__builtin_divde");
  Builder.defineMacro("__divwe", "__builtin_divwe");
  Builder.defineMacro("__divdeu", "__builtin_divdeu");
  Builder.defineMacro("__divweu", "__builtin_divweu");
  Builder.defineMacro("__alignx", "__builtin_ppc_alignx");
  Builder.defineMacro("__bcopy", "bcopy");
  Builder.defineMacro("__bpermd", "__builtin_bpermd");
  Builder.defineMacro("__cntlz4", "__builtin_clz");
  Builder.defineMacro("__cntlz8", "__builtin_clzll");
  Builder.defineMacro("__cmplx", "__builtin_complex");
  Builder.defineMacro("__cmplxf", "__builtin_complex");
  Builder.defineMacro("__cnttz4", "__builtin_ctz");
  Builder.defineMacro("__cnttz8", "__builtin_ctzll");
  Builder.defineMacro("__darn", "__builtin_darn");
  Builder.defineMacro("__darn_32", "__builtin_darn_32");
  Builder.defineMacro("__darn_raw", "__builtin_darn_raw");
  Builder.defineMacro("__dcbf", "__builtin_dcbf");
  Builder.defineMacro("__fence", "__builtin_ppc_fence");
  Builder.defineMacro("__fmadd", "__builtin_fma");
  Builder.defineMacro("__fmadds", "__builtin_fmaf");
  Builder.defineMacro("__abs", "__builtin_abs");
  Builder.defineMacro("__labs", "__builtin_labs");
  Builder.defineMacro("__llabs", "__builtin_llabs");
  Builder.defineMacro("__popcnt4", "__builtin_popcount");
  Builder.defineMacro("__popcnt8", "__builtin_popcountll");
  Builder.defineMacro("__readflm", "__builtin_readflm");
  Builder.defineMacro("__rotatel4", "__builtin_rotateleft32");
  Builder.defineMacro("__rotatel8", "__builtin_rotateleft64");
  Builder.defineMacro("__rdlam", "__builtin_ppc_rdlam");
  Builder.defineMacro("__setflm", "__builtin_setflm");
  Builder.defineMacro("__setrnd", "__builtin_setrnd");
  Builder.defineMacro("__dcbtstt", "__builtin_ppc_dcbtstt");
  Builder.defineMacro("__dcbtt", "__builtin_ppc_dcbtt");
  Builder.defineMacro("__mftbu", "__builtin_ppc_mftbu");
  Builder.defineMacro("__mfmsr", "__builtin_ppc_mfmsr");
  Builder.defineMacro("__mtmsr", "__builtin_ppc_mtmsr");
  Builder.defineMacro("__mfspr", "__builtin_ppc_mfspr");
  Builder.defineMacro("__mtspr", "__builtin_ppc_mtspr");
  Builder.defineMacro("__fric", "__builtin_ppc_fric");
  Builder.defineMacro("__frim", "__builtin_ppc_frim");
  Builder.defineMacro("__frims", "__builtin_ppc_frims");
  Builder.defineMacro("__frin", "__builtin_ppc_frin");
  Builder.defineMacro("__frins", "__builtin_ppc_frins");
  Builder.defineMacro("__frip", "__builtin_ppc_frip");
  Builder.defineMacro("__frips", "__builtin_ppc_frips");
  Builder.defineMacro("__friz", "__builtin_ppc_friz");
  Builder.defineMacro("__frizs", "__builtin_ppc_frizs");
  Builder.defineMacro("__fsel", "__builtin_ppc_fsel");
  Builder.defineMacro("__fsels", "__builtin_ppc_fsels");
  Builder.defineMacro("__frsqrte", "__builtin_ppc_frsqrte");
  Builder.defineMacro("__frsqrtes", "__builtin_ppc_frsqrtes");
  Builder.defineMacro("__fsqrt", "__builtin_ppc_fsqrt");
  Builder.defineMacro("__fsqrts", "__builtin_ppc_fsqrts");
  Builder.defineMacro("__addex", "__builtin_ppc_addex");
  Builder.defineMacro("__cmplxl", "__builtin_complex");
  Builder.defineMacro("__compare_exp_uo", "__builtin_ppc_compare_exp_uo");
  Builder.defineMacro("__compare_exp_lt", "__builtin_ppc_compare_exp_lt");
  Builder.defineMacro("__compare_exp_gt", "__builtin_ppc_compare_exp_gt");
  Builder.defineMacro("__compare_exp_eq", "__builtin_ppc_compare_exp_eq");
  Builder.defineMacro("__test_data_class", "__builtin_ppc_test_data_class");
  Builder.defineMacro("__swdiv", "__builtin_ppc_swdiv");
  Builder.defineMacro("__swdivs", "__builtin_ppc_swdivs");
  Builder.defineMacro("__fnabs", "__builtin_ppc_fnabs");
  Builder.defineMacro("__fnabss", "__builtin_ppc_fnabss");
  Builder.defineMacro("__builtin_maxfe", "__builtin_ppc_maxfe");
  Builder.defineMacro("__builtin_maxfl", "__builtin_ppc_maxfl");
  Builder.defineMacro("__builtin_maxfs", "__builtin_ppc_maxfs");
  Builder.defineMacro("__builtin_minfe", "__builtin_ppc_minfe");
  Builder.defineMacro("__builtin_minfl", "__builtin_ppc_minfl");
  Builder.defineMacro("__builtin_minfs", "__builtin_ppc_minfs");
  Builder.defineMacro("__builtin_mffs", "__builtin_ppc_mffs");
  Builder.defineMacro("__builtin_mffsl", "__builtin_ppc_mffsl");
  Builder.defineMacro("__builtin_mtfsf", "__builtin_ppc_mtfsf");
  Builder.defineMacro("__builtin_set_fpscr_rn", "__builtin_ppc_set_fpscr_rn");
}

/// PPCTargetInfo::getTargetDefines - Return a set of the PowerPC-specific
/// #defines that are not tied to a specific subtarget.
///
/// Double Reference: Predefines the PowerPC target macros. For e200 it defines
/// __NO_LWSYNC__, the __PPCE200Zn__ family macro except for the exact cores it
/// lists, __VLE__ and __PPCVLE__ for VLE, __SPE__ only when SPE is on and not
/// scalar-only, and __NO_FPRS__. It removes both endian macros for e200z4204n3,
/// e200z210n3 and e200z710n3.
///
/// Requirements:
///   SRS104 and IRS011 are already linked above this function. SRS213, SRS214,
///   SRS217, IRS049, SRS232, IRS055 and IRS056 are already linked inside it.
///   This header adds no link.
///
/// References:
///   NXP/Freescale:
///     SPE2PIM, Enhanced SPE and Embedded Floating-Point Version 2 APU
///     Programming Interface Manual, Rev. 1.0-2 (Freescale Semiconductor).
///     e200_references/instructions/Enhanced SPE and Embedded Floating-Point Version 2 APU Programming Interface Manual [SPE2PIM].pdf
///     Section 2.2.5 Programming Interface, PDF p. 17, printed p. 2-5. If an
///     implementation provides __SPE__, define it with a nonzero value. Clang
///     defines __SPE__ as 1.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Enhanced%20SPE%20and%20Embedded%20Floating-Point%20Version%202%20APU%20Programming%20Interface%20Manual%20%5BSPE2PIM%5D.pdf#page=17
///     e200z4RM, e200z4 Power Architecture Core Reference Manual, Rev. 0,
///     10/2009 (Freescale Semiconductor).
///     e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
///     Section 3.6 Memory Synchronization and Reservation Instructions, PDF p.
///     95, printed p. 3-3. msync and mbar are the synchronization instructions;
///     lwsync is not listed.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/cores/e200z4%20Power%20Architecture%20Core%20Reference%20Manual%20%5Be200z4RM%5D.pdf#page=95
///   STMicroelectronics:
///     PM0045, SPE APU programming interface manual, Doc ID 13881 Rev 3
///     (STMicroelectronics).
///     e200_references/instructions/Signal Processing Engine APU Programming Interface Manual [PM0045].pdf
///     Section 2.2.5 Programming interface, PDF p. 18, printed p. 18. Same
///     __SPE__ rule as the NXP page.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Signal%20Processing%20Engine%20APU%20Programming%20Interface%20Manual%20%5BPM0045%5D.pdf#page=18
///     RM0004, Programmer's reference manual for Book E processors, DocID13694
///     Rev 2, May 2015 (STMicroelectronics).
///     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf
///     Section 3.7.1 HID0, Table 22 HID0 field descriptions, LWSYNC_EN, PDF p.
///     75, printed p. 75. msync performs Book E synchronization unless the
///     implementation-dependent HID0[LWSYNC_EN] bit is set.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Programmer's%20Reference%20Manual%20for%20Book%20E%20Processors%20%5BRM0004%5D.pdf#page=75
///
/// Applicability:
///   Clang front end, PowerPC targets. The e200 branches apply to
///   ArchDefineE200 processors and to the CPU names in the conditions.
///
/// Errata:
///   NOT_ASSESSED
///
/// Reference Assessment:
///   DUAL_PARTIAL
///   The __SPE__ rule is the same on both sides and matches the code. Both
///   sides give msync, not lwsync, as the e200 or Book E sync, which supports
///   __NO_LWSYNC__. __VLE__, __PPCVLE__, __PPCE200Zn__ and the endian removal
///   are GCC-compatibility or project decisions that neither page defines.
///
/// Verification:
///   This commit ran the comment-only check and did not run llvm-lit. Related
///   tests, not run: clang/test/Preprocessor/ppc-e200.c, ppc-e200z425n3.c,
///   ppc-e200z710n3.c, ppc-e200z760.c, ppc-mpc5748g.c.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Traceability of e200 front-end target configuration to
///   manufacturer pages.
///   Review: Independent review not performed.
// [Req: SRS104]
// [Req: IRS011]

void PPCTargetInfo::getTargetDefines(const LangOptions &Opts,
                                     MacroBuilder &Builder) const {

  // We define the XLC compatibility macros only on AIX and Linux since XLC
  // was never available on any other platforms.
  if (getTriple().isOSAIX() || getTriple().isOSLinux())
    defineXLCompatMacros(Builder);

  // Target identification.
  Builder.defineMacro("__ppc__");
  Builder.defineMacro("__PPC__");
  Builder.defineMacro("_ARCH_PPC");
  Builder.defineMacro("__powerpc__");
  Builder.defineMacro("__POWERPC__");
  if (PointerWidth == 64) {
    Builder.defineMacro("_ARCH_PPC64");
    Builder.defineMacro("__powerpc64__");
    Builder.defineMacro("__PPC64__");
  } else if (getTriple().isOSAIX()) {
    // The XL compilers on AIX define _ARCH_PPC64 for both 32 and 64-bit modes.
    Builder.defineMacro("_ARCH_PPC64");
  }
  if (getTriple().isOSAIX()) {
    Builder.defineMacro("__THW_PPC__");
    // Define __PPC and __powerpc for AIX XL C/C++ compatibility
    Builder.defineMacro("__PPC");
    Builder.defineMacro("__powerpc");
  }

  // Target properties.
  if (getTriple().getArch() == llvm::Triple::ppc64le ||
      getTriple().getArch() == llvm::Triple::ppcle) {
    Builder.defineMacro("_LITTLE_ENDIAN");
  } else {
    if (!getTriple().isOSNetBSD() &&
        !getTriple().isOSOpenBSD())
      Builder.defineMacro("_BIG_ENDIAN");
  }

  // ABI options.
  if (ABI == "elfv1")
    Builder.defineMacro("_CALL_ELF", "1");
  if (ABI == "elfv2")
    Builder.defineMacro("_CALL_ELF", "2");

  // This typically is only for a new enough linker (bfd >= 2.16.2 or gold), but
  // our support post-dates this and it should work on all 64-bit ppc linux
  // platforms. It is guaranteed to work on all elfv2 platforms.
  if (getTriple().getOS() == llvm::Triple::Linux && PointerWidth == 64)
    Builder.defineMacro("_CALL_LINUX", "1");

  // Subtarget options.
  if (!getTriple().isOSAIX()){
    Builder.defineMacro("__NATURAL_ALIGNMENT__");
  }
  Builder.defineMacro("__REGISTER_PREFIX__", "");

  // FIXME: Should be controlled by command line option.
  if (LongDoubleWidth == 128) {
    Builder.defineMacro("__LONG_DOUBLE_128__");
    Builder.defineMacro("__LONGDOUBLE128");
    if (Opts.PPCIEEELongDouble)
      Builder.defineMacro("__LONG_DOUBLE_IEEE128__");
    else
      Builder.defineMacro("__LONG_DOUBLE_IBM128__");
  }

  if (getTriple().isOSAIX() && Opts.LongDoubleSize == 64) {
    assert(LongDoubleWidth == 64);
    Builder.defineMacro("__LONGDOUBLE64");
  }

  // Define this for elfv2 (64-bit only).
  if (ABI == "elfv2")
    Builder.defineMacro("__STRUCT_PARM_ALIGN__", "16");

  if (ArchDefs & ArchDefineName)
    Builder.defineMacro(Twine("_ARCH_", StringRef(CPU).upper()));
  if (ArchDefs & ArchDefinePpcgr)
    Builder.defineMacro("_ARCH_PPCGR");
  if (ArchDefs & ArchDefinePpcsq)
    Builder.defineMacro("_ARCH_PPCSQ");
  if (ArchDefs & ArchDefine440)
    Builder.defineMacro("_ARCH_440");
  if (ArchDefs & ArchDefine603)
    Builder.defineMacro("_ARCH_603");
  if (ArchDefs & ArchDefine604)
    Builder.defineMacro("_ARCH_604");
  if (ArchDefs & ArchDefinePwr4)
    Builder.defineMacro("_ARCH_PWR4");
  if (ArchDefs & ArchDefinePwr5)
    Builder.defineMacro("_ARCH_PWR5");
  if (ArchDefs & ArchDefinePwr5x)
    Builder.defineMacro("_ARCH_PWR5X");
  if (ArchDefs & ArchDefinePwr6)
    Builder.defineMacro("_ARCH_PWR6");
  if (ArchDefs & ArchDefinePwr6x)
    Builder.defineMacro("_ARCH_PWR6X");
  if (ArchDefs & ArchDefinePwr7)
    Builder.defineMacro("_ARCH_PWR7");
  if (ArchDefs & ArchDefinePwr8)
    Builder.defineMacro("_ARCH_PWR8");
  if (ArchDefs & ArchDefinePwr9)
    Builder.defineMacro("_ARCH_PWR9");
  if (ArchDefs & ArchDefinePwr10)
    Builder.defineMacro("_ARCH_PWR10");
  if (ArchDefs & ArchDefinePwr11)
    Builder.defineMacro("_ARCH_PWR11");
  if (ArchDefs & ArchDefineA2)
    Builder.defineMacro("_ARCH_A2");
  // Adds the e200 behavior in PPCTargetInfo::getTargetDefines.
  // e200 cores implement msync but not lwsync, like e500 (e200z4 RM 3.6).
  if (ArchDefs & (ArchDefineE500 | ArchDefineE200))
    Builder.defineMacro("__NO_LWSYNC__");
  // GCC compatibility: NXP GCC 4.9.4 defines __PPCE200Z<n>__ for each core.
  // It has no -mcpu for the MPC57xx e200z4 variants such as the e200z4251n3
  // and builds for them with -mcpu=e200z4, so they define __PPCE200Z4__.
  // The six-character prefix is the e200z1/e200z3/e200z4 family macro NXP GCC
  // defines. The MPC5748G names e200z4204n3 and e200z210n3 are
  // excluded from that six-character family macro, and the comparison
  // is unchanged. MPC5748GRM section 58.1 says this device uses two
  // e200z4204n3 cores and one e200z210n3 core. Those names are longer
  // than the e200z4 and e200z2 prefixes, and the page does not name a
  // silicon revision.
  //
  // Requirements:
  //   IRS055, IRS056.
  //
  // References:
  //   NXP:
  //     chips/MPC5748G Reference Manual [MPC5748GRM].pdf
  //     Document: MPC5748GRM
  //     Revision: Rev. 7.1
  //     Date: 01/2019
  //     Section: 58.1 Overview of the e200z210n3 and e200z4204n3 cores
  //     Page: 2867
  //     PDF Page: 2867
  //     This device uses two e200z4204n3 cores and one e200z210n3
  //     core. The page does not print the six-character family
  //     prefixes as the core names, and it does not name a silicon
  //     revision.
  //
  // Applicability:
  //   Chip: MPC5748G
  //   Silicon: unavailable
  //   Core: e200z4204n3 and e200z210n3
  //   Restrictions: The prefix comparison is unchanged.
  //
  // Errata:
  //   UNAVAILABLE. No MPC5748G mask-set errata file was opened
  //   for this comment.
  //
  // Reference Assessment:
  //   SINGLE_VERIFIED
  //
  // Verification:
  //   clang/test/Preprocessor/ppc-mpc5748g.c dumps macros for
  //   -target-cpu e200z4204n3 and e200z210n3. This commit did not
  //   run that test.
  //
  // Functional Safety:
  //   Objective: ASIL-D / SIL 4 tool qualification support.
  //   Evidence: Device-to-core configuration traceability.
  //   Review: AI-assisted reference check only. Independent human
  //   review is outstanding.
  // e200z760 and e200z759n3 both begin with the six characters e200z7. That
  // prefix is the family macro, not these cores (e200z760RM cover, PDF page
  // 1; e200z759n3CRM chapter 1, printed page 23, PDF page 21).
  // e200z425n3 begins with the six characters e200z4. That prefix is the
  // family macro, not the MPC5743R core. MPC5746RRM section 8.1 prints
  // the core as e200z425n3, and Table 2-1 names the MPC5743R. No cited
  // page names a silicon revision.
  //
  // Requirements:
  //   IRS049.
  //
  // References:
  //   NXP:
  //     chips/MPC5746RRM.pdf
  //     Document: MPC5746RRM
  //     Revision: Rev. 6, 03/2016, inside the Rev. 6.2, 06/2017 set
  //     Date: 03/2016 on the cited pages; set date 06/2017
  //     Section: 2.8 Feature list, Table 2-1; 8.1 Overview of the
  //     e200z425n3 core
  //     Page: 102, 103, 157
  //     PDF Page: 699, 700, 754
  //     Section 8.1 prints e200z425n3 with VLE, EFPU2, and an LSP APU.
  //     Table 2-1 names an MPC5743R column. These pages do not name a
  //     silicon revision. The Rev. 6 pages name Freescale as the
  //     publisher. The set cover names NXP.
  //
  // Applicability:
  //   Chip: MPC5743R
  //   Silicon: unavailable
  //   Core: e200z425n3
  //   Restrictions: The six-character prefix test is unchanged.
  //
  // Errata:
  //   UNAVAILABLE. No MPC5743R or MPC5746R mask-set errata file is
  //   in e200_references/chips/.
  //
  // Reference Assessment:
  //   SINGLE_VERIFIED
  //
  // Verification:
  //   clang/test/Preprocessor/ppc-e200z425n3.c checks that
  //   __PPCE200Z4__ is not defined for -target-cpu e200z425n3.
  //   This commit did not run that test.
  //
  // Functional Safety:
  //   Objective: ASIL-D / SIL 4 tool qualification support.
  //   Evidence: Device-to-core configuration traceability.
  //   Review: AI-assisted reference check only. Independent human
  //   review is outstanding.
  // Records the e200 behavior covered by PPC.
  // [Req: SRS213]
  // [Req: SRS214]
  // [Req: SRS217]
  // [Req: IRS049]
  // The e200z710n3 name begins with e200z7, and the six-character
  // family macro is not emitted for that name. MPC5777MRM chapter
  // 15.1 prints the core as e200z710n3, a 32-bit Power ISA 2.06 VLE
  // design. The cited page does not name a silicon revision, and the
  // comparison is unchanged.
  //
  // Requirements:
  //   SRS232.
  //
  // References:
  //   NXP:
  //     chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf
  //     Document: MPC5777MRM
  //     Revision: Rev. 4, 04/2015, inside the Rev. 4.3, 01/2017 set
  //     Date: 04/2015 on the cited page; set date 01/2017
  //     Section: 15.1 Overview of the e200z710n3 core
  //     Page: 551
  //     PDF Page: 607
  //     The page prints e200z710n3, not the six-character prefix
  //     e200z7. It does not name a silicon revision. The cited page
  //     footer is the Rev. 4 body inside the Rev. 4.3 set.
  //
  // Applicability:
  //   Chip: MPC5777M
  //   Silicon: unavailable
  //   Core: e200z710n3
  //   Restrictions: The six-character prefix comparison is unchanged.
  //
  // Errata:
  //   UNAVAILABLE. No MPC5777M mask-set errata file was opened
  //   for this comment.
  //
  // Reference Assessment:
  //   SINGLE_VERIFIED
  //
  // Verification:
  //   This commit did not add or run a test. The exclusion of
  //   e200z710n3 from the six-character macro is unchanged.
  //
  // Functional Safety:
  //   Objective: ASIL-D / SIL 4 tool qualification support.
  //   Evidence: Device-to-core configuration traceability.
  //   Review: AI-assisted reference check only. Independent human
  //   review is outstanding.
  // Records the e200 behavior covered by PPC.
  // [Req: SRS232]

  // Adds the e200 behavior in PPCTargetInfo::getTargetDefines.
  // [Req: SRS232]
  if ((ArchDefs & ArchDefineE200) && CPU != "e200z4204n3" &&
      CPU != "e200z4201n3" && CPU != "e200z210n3" && CPU != "e200z710n3" &&
      CPU != "e200z7260n3" && CPU != "e200z760" && CPU != "e200z759n3" &&
      CPU != "e200z425n3" && CPU != "e200z425Bn3" && CPU != "e200z4256n3" &&
      CPU != "e200z448n3")
    Builder.defineMacro("__PPC" + StringRef(CPU).take_front(6).upper() + "__");
  if (ArchDefs & ArchDefineFuture)
    Builder.defineMacro("_ARCH_PWR_FUTURE");

  if (HasAltivec) {
    Builder.defineMacro("__VEC__", "10206");
    Builder.defineMacro("__ALTIVEC__");
  }
  // A core with only the scalar embedded floating point has no SPE APU.
  // A core with only the scalar embedded floating point has no SPE APU.
  if (HasSPE && !HasOnlyScalarEFP)
    Builder.defineMacro("__SPE__");
  // GCC compatibility: NXP GCC 4.9.4 defines both macros for -mvle.
  // The VLE macros are defined for any core that has VLE, and this
  // comparison is unchanged. MPC5748GRM section 58.1 says every core
  // on this device is a 32-bit PowerISA 2.06 VLE-compliant design, and
  // section 57.4.8.4 says the MCU only supports VLE code. AN4802
  // Table 3 prints Book E as No for the MPC5748G e200z4204n3 and
  // e200z210n3 rows, with Floating Point Scalar and No.
  //
  // Requirements:
  //   IRS055, IRS056.
  //
  // References:
  //   NXP:
  //     chips/MPC5748G Reference Manual [MPC5748GRM].pdf
  //     Document: MPC5748GRM
  //     Revision: Rev. 7.1
  //     Date: 01/2019
  //     Section: 57.4.8.4 Download start address, VLE bit;
  //     58.1 Overview of the e200z210n3 and e200z4204n3 cores
  //     Page: 2861, 2867
  //     PDF Page: 2861, 2867
  //     Section 58.1 says this device uses two e200z4204n3 cores and
  //     one e200z210n3 core, and that all cores are VLE-compliant
  //     with 32-bit GPRs. Section 57.4.8.4 says the MCU only supports
  //     VLE code. These pages do not name a silicon revision.
  //     cores/MPC57xx e200zx Core Differences [AN4802].pdf
  //     Document: AN4802
  //     Revision: Rev 0
  //     Date: 10/2013
  //     Section: 2.1 e200zx core execution options, Table 3
  //     Page: 3, 4
  //     PDF Page: 3, 4
  //     The MPC5748G rows print Book E No. Floating Point is Scalar
  //     for e200z4204n3 and No for e200z210n3. The Rev 0 pages name
  //     Freescale as the publisher. The research note
  //     chips/MPC5748G Research Note.md is a project record in
  //     e200_references/chips/. It is not a manufacturer manual and
  //     is not a reference for this comment.
  //
  // Applicability:
  //   Chip: MPC5748G
  //   Silicon: unavailable
  //   Core: e200z4204n3 and e200z210n3
  //   Restrictions: The VLE-macro test is unchanged. It is not
  //   limited to these two names.
  //
  // Errata:
  //   UNAVAILABLE. No MPC5748G mask-set errata file was opened
  //   for this comment.
  //
  // Reference Assessment:
  //   MULTI_VERIFIED
  //
  // Verification:
  //   clang/test/Preprocessor/ppc-mpc5748g.c checks __VLE__ for
  //   -target-cpu e200z4204n3. This commit did not run that test.
  //
  // Functional Safety:
  //   Objective: ASIL-D / SIL 4 tool qualification support.
  //   Evidence: Device-to-core configuration traceability.
  //   Review: AI-assisted reference check only. Independent human
  //   review is outstanding.
  // Records the e200 behavior covered by PPC.
  // [Req: IRS055]
  // [Req: IRS056]

  // Note.md is a project record, not a manufacturer manual.
  // [Req: IRS055]
  // [Req: IRS056]
  if (HasVLE) {
    Builder.defineMacro("__VLE__");
    Builder.defineMacro("__PPCVLE__");
  }
  // This test clears both endian macros for e200z4204n3, e200z210n3,
  // and e200z710n3, and the test is unchanged. MPC5748GRM section 58.1
  // does not state the instruction endianness of the e200z4204n3 or the
  // e200z210n3, and section 6.4 is endian control for non-core masters.
  // AN4802 does not mention endianness, and chips/MPC5748G Research
  // Note.md is a project record, not a manufacturer manual.
  //
  // Requirements:
  //   IRS055, IRS056.
  //
  // References:
  //   NXP:
  //     chips/MPC5748G Reference Manual [MPC5748GRM].pdf
  //     Document: MPC5748GRM
  //     Revision: Rev. 7.1
  //     Date: 01/2019
  //     Section: 6.4 Endianess control; 58.1 Overview of the
  //     e200z210n3 and e200z4204n3 cores
  //     Page: 148, 2867
  //     PDF Page: 148, 2867
  //     Section 58.1 names two e200z4204n3 cores and one e200z210n3
  //     core and does not state their instruction endianness.
  //     Section 6.4 gives suggested configuration for non-core
  //     masters. These pages do not name a silicon revision.
  //     cores/MPC57xx e200zx Core Differences [AN4802].pdf
  //     Document: AN4802
  //     Revision: Rev 0
  //     Date: 10/2013
  //     Section: 2.1 e200zx core execution options, Table 3
  //     Page: 3, 4
  //     PDF Page: 3, 4
  //     The opened AN4802 pages do not mention endianness. The Rev 0
  //     pages name Freescale as the publisher. chips/MPC5748G
  //     Research Note.md is in e200_references/chips/ and is not used
  //     as the reference.
  //
  // Applicability:
  //   Chip: MPC5748G
  //   Silicon: unavailable
  //   Core: e200z4204n3 and e200z210n3
  //   Restrictions: The comparisons are unchanged. The same test also
  //   names e200z710n3, which is not an MPC5748G core and is not this
  //   citation.
  //
  // Errata:
  //   UNAVAILABLE. No MPC5748G mask-set errata file was opened
  //   for this comment.
  //
  // Reference Assessment:
  //   SINGLE_PARTIAL
  //
  // Verification:
  //   clang/test/Preprocessor/ppc-mpc5748g.c checks that
  //   __BIG_ENDIAN__ is not defined for -target-cpu e200z4204n3.
  //   This commit did not run that test.
  //
  // Functional Safety:
  //   Objective: ASIL-D / SIL 4 tool qualification support.
  //   Evidence: Device-to-core configuration traceability.
  //   Review: AI-assisted reference check only. Independent human
  //   review is outstanding.
  // Records the e200 behavior covered by PPC.
  // [Req: IRS055]
  // [Req: IRS056]

  // Adds the e200 behavior in PPCTargetInfo::getTargetDefines.
  // [Req: IRS055]
  // [Req: IRS056]
  if (CPU == "e200z4204n3" || CPU == "e200z210n3" || CPU == "e200z710n3") {
    Builder.undefineMacro("__BIG_ENDIAN__");
    Builder.undefineMacro("__LITTLE_ENDIAN__");
  }
  if (HasSPE || FloatABI == SoftFloat || CPU == "e200z4204n3" ||
      CPU == "e200z210n3" || CPU == "e200z710n3")
    Builder.defineMacro("__NO_FPRS__");
  if (FloatABI == SoftFloat) {
    Builder.defineMacro("_SOFT_FLOAT");
    Builder.defineMacro("_SOFT_DOUBLE");
  } else {
    if (HasFrsqrte)
      Builder.defineMacro("__RSQRTE__");
    if (HasFrsqrtes)
      Builder.defineMacro("__RSQRTEF__");
  }
  if (HasVSX)
    Builder.defineMacro("__VSX__");
  if (HasP8Vector)
    Builder.defineMacro("__POWER8_VECTOR__");
  if (HasP8Crypto)
    Builder.defineMacro("__CRYPTO__");
  if (HasHTM)
    Builder.defineMacro("__HTM__");
  if (HasFloat128)
    Builder.defineMacro("__FLOAT128__");
  if (HasP9Vector)
    Builder.defineMacro("__POWER9_VECTOR__");
  if (HasMMA)
    Builder.defineMacro("__MMA__");
  if (HasROPProtect)
    Builder.defineMacro("__ROP_PROTECT__");
  if (HasP10Vector)
    Builder.defineMacro("__POWER10_VECTOR__");
  if (HasPCRelativeMemops)
    Builder.defineMacro("__PCREL__");
  if (HasFutureVector)
    Builder.defineMacro("__FUTURE_VECTOR__");

  Builder.defineMacro("__GCC_HAVE_SYNC_COMPARE_AND_SWAP_1");
  Builder.defineMacro("__GCC_HAVE_SYNC_COMPARE_AND_SWAP_2");
  Builder.defineMacro("__GCC_HAVE_SYNC_COMPARE_AND_SWAP_4");
  if (PointerWidth == 64)
    Builder.defineMacro("__GCC_HAVE_SYNC_COMPARE_AND_SWAP_8");

  // We have support for the bswap intrinsics so we can define this.
  Builder.defineMacro("__HAVE_BSWAP__", "1");

  // FIXME: The following are not yet generated here by Clang, but are
  //        generated by GCC:
  //
  //   __RECIP_PRECISION__
  //   __APPLE_ALTIVEC__
  //   __RECIP__
  //   __RECIPF__
  //   __NO_LWSYNC__
  //   __CMODEL_MEDIUM__
  //   __CMODEL_LARGE__
  //   _CALL_SYSV
  //   _CALL_DARWIN
}

// Handle explicit options being passed to the compiler here:
// - if we've explicitly turned off vsx and turned on any of:
//   - power8-vector
//   - direct-move
//   - float128
//   - power9-vector
//   - paired-vector-memops
//   - mma
//   - power10-vector
// - if we've explicitly turned on vsx and turned off altivec.
// - if we've explicitly turned off hard-float and turned on altivec.
// then go ahead and error since the customer has expressed an incompatible
// set of options.
///
/// Double Reference: Rejects option sets that combine -mno-vsx with a
/// VSX-dependent feature, -mvsx with -mno-altivec, or -msoft-float with AltiVec
/// or VSX features.
///
/// Requirements:
///   N/A - Upstream PowerPC option check. SRS007 and SRS107 cover e200 option
///   rejection through e200z4251n3FeaturesCheck, not this function.
///
/// References:
///   NXP/Freescale:
///     EREF 2.0, A Programmer's Reference Manual for Freescale Power
///     Architecture Processors, Rev. 0, 09/2011 (Freescale Semiconductor).
///     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf
///     Section 1.1.5.3.1, Table 1-2 PowerISA category acronyms, PDF p. 42,
///     printed p. 1-7. Lists Vector (V); VSX is not listed. Closest section;
///     the page does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/EREF%202.0%20Programmer's%20Reference%20Manual%20for%20Freescale%20Power%20Architecture%20Processors%20%5BEREFRM%5D.pdf#page=42
///   STMicroelectronics:
///     RM0004, Programmer's reference manual for Book E processors, DocID13694
///     Rev 2, May 2015 (STMicroelectronics).
///     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf
///     Sections 2.1.1 Auxiliary processing units and 2.2 Instruction set, PDF
///     p. 34, printed p. 34. Lists no vector-scalar APU. Closest section; the
///     page does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Programmer's%20Reference%20Manual%20for%20Book%20E%20Processors%20%5BRM0004%5D.pdf#page=34
///
/// Applicability:
///   All PowerPC targets. For e200 it matters only when a user names AltiVec or
///   VSX options.
///
/// Errata:
///   N/A
///
/// Reference Assessment:
///   N/A
///   The check concerns server-class POWER features that neither page defines.
///
/// Verification:
///   This commit ran the comment-only check and did not run llvm-lit.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Configuration management of a Clang implementation detail.
///   Review: Independent review not performed.
static bool ppcUserFeaturesCheck(DiagnosticsEngine &Diags,
                                 const std::vector<std::string> &FeaturesVec) {
  auto FindVSXSubfeature = [&](StringRef Feature, StringRef SubOption,
                               StringRef Option) {
    if (llvm::is_contained(FeaturesVec, Feature)) {
      Diags.Report(diag::err_opt_not_valid_with_opt) << SubOption << Option;
      return true;
    }
    return false;
  };

  // Cannot allow soft-float with VSX, Altivec, or any
  // VSX subfeatures.
  bool Found = false;
  if (llvm::is_contained(FeaturesVec, "-hard-float")) {
    Found |= FindVSXSubfeature("+vsx", "-mvsx", "-msoft-float");
    Found |= FindVSXSubfeature("+altivec", "-maltivec", "-msoft-float");
    Found |=
        FindVSXSubfeature("+power8-vector", "-mpower8-vector", "-msoft-float");
    Found |= FindVSXSubfeature("+direct-move", "-mdirect-move", "-msoft-float");
    Found |= FindVSXSubfeature("+float128", "-mfloat128", "-msoft-float");
    Found |=
        FindVSXSubfeature("+power9-vector", "-mpower9-vector", "-msoft-float");
    Found |= FindVSXSubfeature("+paired-vector-memops",
                               "-mpaired-vector-memops", "-msoft-float");
    Found |= FindVSXSubfeature("+mma", "-mmma", "-msoft-float");
    Found |= FindVSXSubfeature("+crypto", "-mcrypto", "-msoft-float");
    Found |= FindVSXSubfeature("+power10-vector", "-mpower10-vector",
                               "-msoft-float");
  }
  if (Found)
    return false;

  // Cannot allow VSX with no Altivec.
  if (llvm::is_contained(FeaturesVec, "+vsx") &&
      llvm::is_contained(FeaturesVec, "-altivec")) {
    Diags.Report(diag::err_opt_not_valid_with_opt) << "-mvsx"
                                                   << "-mno-altivec";
    return false;
  }

  // vsx was not explicitly turned off.
  if (!llvm::is_contained(FeaturesVec, "-vsx"))
    return true;

  Found = FindVSXSubfeature("+power8-vector", "-mpower8-vector", "-mno-vsx");
  Found |= FindVSXSubfeature("+direct-move", "-mdirect-move", "-mno-vsx");
  Found |= FindVSXSubfeature("+float128", "-mfloat128", "-mno-vsx");
  Found |= FindVSXSubfeature("+power9-vector", "-mpower9-vector", "-mno-vsx");
  Found |= FindVSXSubfeature("+paired-vector-memops", "-mpaired-vector-memops",
                             "-mno-vsx");
  Found |= FindVSXSubfeature("+mma", "-mmma", "-mno-vsx");
  Found |= FindVSXSubfeature("+power10-vector", "-mpower10-vector", "-mno-vsx");

  // Return false if any vsx subfeatures was found.
  return !Found;
}

/// e200z4251n3FeaturesCheck rejects an option that contradicts the feature
/// set implied for the named processor, including disabling VLE for a
/// core this function classifies as VLE-only. MPC5744PRM section 14.1
/// prints Main Core_0 as an e200z4251n3, and section 14.2 says that core
/// implements VLE and that the fixed-length PowerISA 2.06 set is not
/// directly supported. The body also names e200z425n3, which is a
/// different core, and AN4658 is not in e200_references/chips/.
///
/// \param Diags      receives the error.
/// \param Triple     the target triple; a 64-bit one is rejected.
/// \param CPU        the -mcpu processor name.
/// \param Defaults   the features the processor model implies.
/// \param FeaturesVec the features the options request, as +name or -name.
/// \return false after reporting an error, true otherwise.
///
// Requirements:
//   SRS007.
//
// References:
//   NXP:
//     chips/MPC5744P Reference Manual [MPC5744PRM].pdf
//     Document: MPC5744PRM
//     Revision: Rev. 6, 06/2016, inside the Rev. 6.1, 10/2017 set
//     Date: 06/2016 on the cited pages; set date 10/2017
//     Section: 14.1 Introduction; 14.2 Overview of e200z4251n3 and
//     e200z424 cores; 14.3 Features; 15.1 Overview of the e200z4251n3
//     core
//     Page: 355, 356, 365
//     PDF Page: 717, 718, 727
//     Section 14.1 says Main Core_0 uses an e200z4251n3 and Checker
//     Core_0s is an e200z424 in lockstep. Section 14.2 says the
//     fixed-length PowerISA 2.06 set is not directly supported.
//     Sections 14.3 and 15.1 list EFPU2 and an LSP APU. These pages
//     do not name a silicon revision.
//
// Applicability:
//   Chip: MPC5744P
//   Silicon: unavailable
//   Core: e200z4251n3
//   Restrictions: The comparisons are unchanged. This citation does
//   not cover the other names in the same function.
//
// Errata:
//   UNAVAILABLE. No MPC5744P mask-set errata file is in
//   e200_references/chips/.
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   clang/test/Driver/ppc-e200-contradictory-features.c checks that
//   -mno-vle is rejected for -mcpu=e200z4251n3. This commit did not
//   run that test.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Device-to-core configuration traceability.
//   Review: AI-assisted reference check only. Independent human
//   review is outstanding.
///
/// Double Reference: For the VLE-only and VLE-optional e200z4 and e200z0
/// models, rejects a 64-bit triple, an option that enables a hardware feature
/// the model does not imply (longcall, secure-plt and hard-float stay allowed),
/// and -mno-vle for a VLE-only model.
///
/// Requirements:
///   SRS007, SRS107, SRS182 and IRS048 are already linked above this function.
///   This header adds no link.
///
/// References:
///   NXP/Freescale:
///     MPC5744PRM, MPC5744P Reference Manual, Rev. 6, 06/2016 on the page
///     footer; the manifest records 6.1, 10/2017 (NXP Semiconductors).
///     e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf
///     Section 2.1.2 Core features, PDF p. 446, printed p. 84. The z425n3 is
///     VLE; the base PowerISA 2.06 fixed-length 32-bit set is not directly
///     supported; EFPU2 and LSP APUs are present.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/chips/MPC5744P%20Reference%20Manual%20%5BMPC5744PRM%5D.pdf#page=446
///   STMicroelectronics:
///     UM0438, Variable-Length Encoding (VLE) extension programming interface
///     manual, Rev 1, July 2007 (STMicroelectronics).
///     e200_references/instructions/Variable-Length Encoding Extension Programming Interface Manual [UM0438].pdf
///     Chapter 2 Application Binary Interface, 2.1 Instruction and data
///     representation, PDF p. 12, printed p. 12. VLE or Book E is selected per
///     page and both can coexist. Closest ST section; it does not name a
///     VLE-only core.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Extension%20Programming%20Interface%20Manual%20%5BUM0438%5D.pdf#page=12
///
/// Applicability:
///   VLE only: e200z4251n3, e200z425n3, e200z4256n3, e200z0, e200z0h,
///   e200z4201n3, e200z7260n3. VLE optional: e200z446n3, e200z448n3, e200z4d.
///
/// Errata:
///   NOT_ASSESSED
///
/// Reference Assessment:
///   SINGLE_NXP
///   The NXP chip manual states that the MPC5744P core runs VLE only, which the
///   -mno-vle rejection enforces. No opened ST page names a VLE-only core. The
///   other cores in the list were not checked against their own manuals in this
///   commit.
///
/// Verification:
///   This commit ran the comment-only check and did not run llvm-lit. Related
///   tests, not run: clang/test/Driver/ppc-e200-contradictory-features.c,
///   ppc-e200z425n3.c, s32r-cpu.c.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Traceability of e200 front-end target configuration to
///   manufacturer pages.
///   Review: Independent review not performed.
// [Req: SRS007]
// [Req: SRS107]
// [Req: SRS182]
// [Req: IRS048]

static bool
// Defines e 200 z 4251 n 3 Features Check for the e200 target.
// [Req: SRS007]
// [Req: SRS107]
// [Req: SRS182]
// [Req: IRS048]
e200z4251n3FeaturesCheck(DiagnosticsEngine &Diags, const llvm::Triple &Triple,
                         StringRef CPU, const llvm::StringMap<bool> &Defaults,
                         const std::vector<std::string> &FeaturesVec) {
  StringRef Canon = llvm::PPC::normalizeCPUName(CPU);
  // e200z446n3 and e200z448n3 execute Book E and, with -mvle, VLE.
  // The VLEOnly list classifies e200z425n3, the MPC5743R main core,
  // as a core that cannot disable VLE. MPC5746RRM section 7.1 says
  // Main Core_0 and Main Core_1 are e200z425n3, and section 8.1 says
  // that core implements VLE, with EFPU2 and an LSP APU. Those pages
  // do not say the fixed-length PowerISA 2.06 set is unsupported, and
  // they do not name a silicon revision.
  //
  // Requirements:
  //   SRS182, IRS048.
  //
  // References:
  //   NXP:
  //     chips/MPC5746RRM.pdf
  //     Document: MPC5746RRM
  //     Revision: Rev. 6, 03/2016, inside the Rev. 6.2, 06/2017 set
  //     Date: 03/2016 on the cited pages; set date 06/2017
  //     Section: 7.1 Introduction; 8.1 Overview of the e200z425n3 core
  //     Page: 149, 157
  //     PDF Page: 746, 754
  //     Section 7.1 says both main cores use an e200z425n3 and Checker
  //     Core_0s is an e200z424 in lockstep with Main Core_0. Section
  //     8.1 prints e200z425n3 with VLE, EFPU2, and an LSP APU. These
  //     pages do not name a silicon revision. The Rev. 6 pages name
  //     Freescale as the publisher. The set cover names NXP.
  //
  // Applicability:
  //   Chip: MPC5743R
  //   Silicon: unavailable
  //   Core: e200z425n3
  //   Restrictions: The VLEOnly comparisons are unchanged. The same
  //   list also names e200z4251n3, e200z4256n3, e200z0, e200z0h,
  //   e200z4201n3, and e200z7260n3. Those names are not this citation.
  //
  // Errata:
  //   UNAVAILABLE. No MPC5743R or MPC5746R mask-set errata file is
  //   in e200_references/chips/.
  //
  // Reference Assessment:
  //   SINGLE_PARTIAL
  //
  // Verification:
  //   clang/test/Driver/ppc-e200z425n3.c checks that -mno-vle is
  //   rejected for -mcpu=e200z425n3. This commit did not run that
  //   test.
  //
  // Functional Safety:
  //   Objective: ASIL-D / SIL 4 tool qualification support.
  //   Evidence: Device-to-core configuration traceability.
  //   Review: AI-assisted reference check only. Independent human
  //   review is outstanding.
  bool VLEOptional = Canon == "e200z446n3" || Canon == "e200z448n3" ||
                     Canon == "e200z4d";
  bool VLEOnly = Canon == "e200z4251n3" || Canon == "e200z425n3" ||
                 Canon == "e200z4256n3" || Canon == "e200z0" ||
                 Canon == "e200z0h" || Canon == "e200z4201n3" ||
                 Canon == "e200z7260n3";
  if (!VLEOptional && !VLEOnly)
    return true;
  CPU = Canon;
  // A 64-bit target triple is rejected for every core this function
  // classifies, and that test is unchanged. The e200z7260n3 note had
  // pointed at S32R274RM for a 64-bit GPR file. That PDF does not open,
  // so the GPR width and SPE2 claim were not re-established.
  //
  // Requirements:
  //   MISSING - Derived device-specific requirement requires formal
  //   allocation.
  //
  // References:
  //   NXP:
  //     chips/S32R274 Series Reference Manual Rev 4 (truncated
  //     download) [S32R274RM].pdf
  //     Document: S32R274RM
  //     Revision: unavailable
  //     Date: unavailable
  //     Section: unavailable
  //     Page: unavailable
  //     PDF Page: unavailable
  //     pdftotext reports no trailer dictionary and a null pages
  //     object. No page was read. The filename says the download is
  //     truncated.
  //
  // Applicability:
  //   Chip: S32R274
  //   Silicon: unavailable
  //   Core: e200z7260n3
  //   Restrictions: The 64-bit rejection is unchanged. It is not
  //   limited to e200z7260n3. The device-to-core link was not
  //   re-established.
  //
  // Errata:
  //   UNAVAILABLE. No S32R274 mask-set errata file was opened for
  //   this comment.
  //
  // Reference Assessment:
  //   SOURCE_MISSING
  //
  // Verification:
  //   clang/test/Driver/s32r-cpu.c checks -mcpu=e200z7260n3. This
  //   commit did not run that test.
  //
  // Functional Safety:
  //   Objective: ASIL-D / SIL 4 tool qualification support.
  //   Evidence: Device-to-core configuration traceability.
  //   Review: AI-assisted reference check only. Independent human
  //   review is outstanding.
  if (Triple.isArch64Bit()) {
    Diags.Report(diag::err_opt_not_valid_on_target) << ("-mcpu=" + CPU).str();
    return false;
  }
  static const char *const CodeGenChoices[] = {"longcall", "secure-plt",
                                               "hard-float"};
  for (const std::string &Feature : FeaturesVec) {
    StringRef Name = StringRef(Feature).drop_front();
    bool Enables = Feature[0] == '+';
    bool OptionalVLE = VLEOptional && Name == "vle";
    bool Contradicts = Enables ? !Defaults.lookup(Name) &&
                                     !llvm::is_contained(CodeGenChoices, Name) &&
                                     !OptionalVLE
                               : VLEOnly && Name == "vle";
    if (Contradicts) {
      Diags.Report(diag::err_opt_not_valid_with_opt)
          << ((Enables ? "-m" : "-mno-") + Name).str()
          << ("-mcpu=" + CPU).str();
      return false;
    }
  }
  return true;
}

/// Double Reference: Builds the feature map from the processor defaults, turns
/// hard-float off for a model with no floating-point unit, runs
/// ppcUserFeaturesCheck and e200z4251n3FeaturesCheck, rejects VLE on a
/// little-endian triple, then applies the upstream POWER checks.
///
/// Requirements:
///   N/A at this function. It calls e200z4251n3FeaturesCheck, which carries
///   SRS007, SRS107, SRS182 and IRS048. No UID is linked to the little-endian
///   VLE rejection.
///
/// References:
///   NXP/Freescale:
///     VLEPEM, Variable-Length Encoding (VLE) Programming Environments Manual,
///     Rev. 0, 07/2007 (Freescale Semiconductor).
///     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
///     Section 2.5.5 Instruction Alignment and Byte Ordering, PDF p. 31,
///     printed p. 2-11. Fetching VLE instructions from a little-endian page is
///     an instruction storage interrupt byte-ordering exception.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Programming%20Environments%20Manual%20%5BVLEPEM%5D.pdf#page=31
///   STMicroelectronics:
///     UM0438, Variable-Length Encoding (VLE) extension programming interface
///     manual, Rev 1, July 2007 (STMicroelectronics).
///     e200_references/instructions/Variable-Length Encoding Extension Programming Interface Manual [UM0438].pdf
///     Chapter 2 Application Binary Interface, 2.1 Instruction and data
///     representation, PDF p. 12, printed p. 12. VLE instructions are supported
///     only in big-endian mode; the VLE ABI is endian-independent for data.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Extension%20Programming%20Interface%20Manual%20%5BUM0438%5D.pdf#page=12
///
/// Applicability:
///   Clang front end, PowerPC targets. The VLE check applies to powerpcle
///   triples with +vle or a VLE default.
///
/// Errata:
///   NOT_ASSESSED
///
/// Reference Assessment:
///   DUAL_PARTIAL
///   Both pages require big-endian VLE instruction pages, which the
///   little-endian rejection enforces. The code is stricter: it rejects the
///   whole little-endian triple, while UM0438 leaves data endianness free
///   (DRD-CLANG-PPC-CPP-002). The other checks are upstream POWER logic that
///   neither page defines.
///
/// Verification:
///   This commit ran the comment-only check and did not run llvm-lit. Related
///   test, not run: clang/test/Preprocessor/ppc-e200.c (powerpcle RUN lines).
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Traceability of e200 front-end target configuration to
///   manufacturer pages.
///   Review: Independent review not performed.
bool PPCTargetInfo::initFeatureMap(
    llvm::StringMap<bool> &Features, DiagnosticsEngine &Diags, StringRef CPU,
    const std::vector<std::string> &FeaturesVec) const {

  const llvm::Triple &TheTriple = getTriple();

  std::optional<llvm::StringMap<bool>> FeaturesOpt =
      llvm::PPC::getPPCDefaultTargetFeatures(TheTriple,
                                             llvm::PPC::normalizeCPUName(CPU));
  // Adds the e200 behavior in PPCTargetInfo::initFeatureMap.
  if (FeaturesOpt) {
    Features = FeaturesOpt.value();
    // A core with no floating-point unit at all, such as e200z1, is soft-float.
    // A core with no floating-point unit at all, such as e200z1, is soft-float.
    if (!Features.lookup("hard-float"))
      Features["hard-float"] = false;
  }

  if (!ppcUserFeaturesCheck(Diags, FeaturesVec))
    return false;

  // Environments Manual, Rev. 0, 2.5.5).
  if (FeaturesOpt &&
      !e200z4251n3FeaturesCheck(Diags, TheTriple, CPU, Features, FeaturesVec))
    return false;

  // VLE code is big-endian only: fetching VLE instructions from a
  // little-endian page is an instruction storage interrupt (VLE Programming
  // Environments Manual, Rev. 0, 2.5.5).
  if (TheTriple.isLittleEndian()) {
    if (llvm::is_contained(FeaturesVec, "+vle")) {
      Diags.Report(diag::err_opt_not_valid_on_target) << "-mvle";
      return false;
    }
    if (Features.lookup("vle") && !llvm::is_contained(FeaturesVec, "-vle")) {
      Diags.Report(diag::err_opt_not_valid_on_target) << ("-mcpu=" + CPU).str();
      return false;
    }
  }

  if (!(ArchDefs & ArchDefinePwr7) && (ArchDefs & ArchDefinePpcgr) &&
      llvm::is_contained(FeaturesVec, "+float128")) {
    // We have __float128 on PPC but not pre-VSX targets.
    Diags.Report(diag::err_opt_not_valid_with_opt) << "-mfloat128" << CPU;
    return false;
  }

  if (!(ArchDefs & ArchDefinePwr10)) {
    if (llvm::is_contained(FeaturesVec, "+mma")) {
      // MMA operations are not available pre-Power10.
      Diags.Report(diag::err_opt_not_valid_with_opt) << "-mmma" << CPU;
      return false;
    }
    if (llvm::is_contained(FeaturesVec, "+pcrel")) {
      // PC-Relative instructions are not available pre-Power10,
      // and these instructions also require prefixed instructions support.
      Diags.Report(diag::err_opt_not_valid_without_opt)
          << "-mpcrel"
          << "-mcpu=pwr10 -mprefixed";
      return false;
    }
    if (llvm::is_contained(FeaturesVec, "+prefixed")) {
      // Prefixed instructions are not available pre-Power10.
      Diags.Report(diag::err_opt_not_valid_without_opt) << "-mprefixed"
                                                        << "-mcpu=pwr10";
      return false;
    }
    if (llvm::is_contained(FeaturesVec, "+paired-vector-memops")) {
      // Paired vector memops are not available pre-Power10.
      Diags.Report(diag::err_opt_not_valid_without_opt)
          << "-mpaired-vector-memops"
          << "-mcpu=pwr10";
      return false;
    }
  }

  if (llvm::is_contained(FeaturesVec, "+rop-protect")) {
    if (PointerWidth == 32) {
      Diags.Report(diag::err_opt_not_valid_on_target) << "-mrop-protect";
      return false;
    }

    if (!(ArchDefs & ArchDefinePwr8)) {
      // We can turn on ROP Protect on Power 8 and above.
      Diags.Report(diag::err_opt_not_valid_with_opt) << "-mrop-protect" << CPU;
      return false;
    }
  }

  if (!(ArchDefs & ArchDefinePwr8) &&
      llvm::is_contained(FeaturesVec, "+privileged")) {
    Diags.Report(diag::err_opt_not_valid_with_opt) << "-mprivileged" << CPU;
    return false;
  }
  return TargetInfo::initFeatureMap(Features, Diags, CPU, FeaturesVec);
}

/// Double Reference: Reports whether a named target feature is active, from the
/// state handleTargetFeatures set, including hard-float, spe, spe2, lsp and
/// vle.
///
/// Requirements:
///   N/A - No reqs/ UID names these query strings.
///
/// References:
///   NXP/Freescale:
///     EREF 2.0, A Programmer's Reference Manual for Freescale Power
///     Architecture Processors, Rev. 0, 09/2011 (Freescale Semiconductor).
///     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf
///     Section 1.1.5.3.1, Table 1-2 PowerISA category acronyms, PDF p. 42,
///     printed p. 1-7. Category names; the LLVM spellings differ. Closest
///     section; the page does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/EREF%202.0%20Programmer's%20Reference%20Manual%20for%20Freescale%20Power%20Architecture%20Processors%20%5BEREFRM%5D.pdf#page=42
///   STMicroelectronics:
///     RM0004, Programmer's reference manual for Book E processors, DocID13694
///     Rev 2, May 2015 (STMicroelectronics).
///     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf
///     Sections 2.1.1 Auxiliary processing units and 2.2 Instruction set, PDF
///     p. 34, printed p. 34. APU names. Closest section; the page does not
///     define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Programmer's%20Reference%20Manual%20for%20Book%20E%20Processors%20%5BRM0004%5D.pdf#page=34
///
/// Applicability:
///   Clang front end, PowerPC targets.
///
/// Errata:
///   N/A
///
/// Reference Assessment:
///   IMPLEMENTATION_DERIVED
///   The query strings are LLVM feature names. The units they stand for (SPE,
///   embedded floating point, VLE) appear on both pages; LSP only in NXP
///   documents. spe reports true when efpu2 is on (DRD-CLANG-PPC-CPP-003).
///
/// Verification:
///   This commit ran the comment-only check and did not run llvm-lit.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Configuration management of a Clang implementation detail.
///   Review: Independent review not performed.
bool PPCTargetInfo::hasFeature(StringRef Feature) const {
  return llvm::StringSwitch<bool>(Feature)
      .Case("powerpc", true)
      .Case("altivec", HasAltivec)
      .Case("vsx", HasVSX)
      .Case("power8-vector", HasP8Vector)
      .Case("crypto", HasP8Crypto)
      .Case("htm", HasHTM)
      .Case("float128", HasFloat128)
      .Case("power9-vector", HasP9Vector)
      .Case("power10-vector", HasP10Vector)
      .Case("pcrelative-memops", HasPCRelativeMemops)
      // Adds the e200 behavior in PPCTargetInfo::hasFeature.
      .Case("hard-float", FloatABI == HardFloat)
      .Case("spe", HasSPE)
      // Adds the e200 behavior in PPCTargetInfo::hasFeature.
      .Case("spe2", HasSPE2)
      .Case("lsp", HasLSP)
      .Case("vle", HasVLE)
      .Case("mma", HasMMA)
      .Case("rop-protect", HasROPProtect)
      .Case("quadword-atomics", HasQuadwordAtomics)
      .Case("longcall", UseLongCalls)
      .Default(false);
}

/// Double Reference: Applies one feature switch and its implications: enabling
/// efpu2 or spe2 also enables spe, and disabling spe disables efpu2 and spe2.
/// The VSX family implications are upstream.
///
/// Requirements:
///   N/A - No reqs/ UID states these implications. SRS220 requires SPE vector
///   instructions to be disabled for the e200z4204n3; see
///   DRD-CLANG-PPC-CPP-003.
///
/// References:
///   NXP/Freescale:
///     SPE2PIM, Enhanced SPE and Embedded Floating-Point Version 2 APU
///     Programming Interface Manual, Rev. 1.0-2 (Freescale Semiconductor).
///     e200_references/instructions/Enhanced SPE and Embedded Floating-Point Version 2 APU Programming Interface Manual [SPE2PIM].pdf
///     Section 2.2.1, Table 2-1 Data Types, PDF p. 13, printed p. 2-1. SPE2
///     data types include every SPE type plus 8-bit element types.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Enhanced%20SPE%20and%20Embedded%20Floating-Point%20Version%202%20APU%20Programming%20Interface%20Manual%20%5BSPE2PIM%5D.pdf#page=13
///     SPE2PIM, Enhanced SPE and Embedded Floating-Point Version 2 APU
///     Programming Interface Manual, Rev. 1.0-2 (Freescale Semiconductor).
///     e200_references/instructions/Enhanced SPE and Embedded Floating-Point Version 2 APU Programming Interface Manual [SPE2PIM].pdf
///     Section 3.7.1 SPE2 Intrinsic Definitions, PDF p. 34, printed p. 3-16.
///     The SPE2 intrinsic list begins with __brinc, an SPE instruction.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Enhanced%20SPE%20and%20Embedded%20Floating-Point%20Version%202%20APU%20Programming%20Interface%20Manual%20%5BSPE2PIM%5D.pdf#page=34
///   STMicroelectronics:
///     PM0045, SPE APU programming interface manual, Doc ID 13881 Rev 3
///     (STMicroelectronics).
///     e200_references/instructions/Signal Processing Engine APU Programming Interface Manual [PM0045].pdf
///     Section 2.2.1, Table 1 Data types, PDF p. 15, printed p. 15. SPE data
///     types only; no 8-bit element types and no SPE2.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Signal%20Processing%20Engine%20APU%20Programming%20Interface%20Manual%20%5BPM0045%5D.pdf#page=15
///
/// Applicability:
///   Clang front end, PowerPC targets; spe, efpu2 and spe2 on e200.
///
/// Errata:
///   NOT_ASSESSED
///
/// Reference Assessment:
///   SINGLE_NXP
///   spe2 implying spe is supported by the NXP SPE2PIM only; PM0045 describes
///   SPE alone, which fits SPE2 being a superset but does not say so. efpu2
///   implying spe is an LLVM modeling choice the opened pages do not support
///   (DRD-CLANG-PPC-CPP-003).
///
/// Verification:
///   This commit ran the comment-only check and did not run llvm-lit. Related
///   tests, not run: clang/test/Driver/ppc-features.cpp,
///   clang/test/Driver/s32r-cpu.c.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Traceability of e200 front-end target configuration to
///   manufacturer pages.
///   Review: Independent review not performed.
void PPCTargetInfo::setFeatureEnabled(llvm::StringMap<bool> &Features,
                                      StringRef Name, bool Enabled) const {
  if (Enabled) {
    // SPE2 (SPE2PIM 3.7.1) includes the SPE 1.1 instructions.
    // SPE2 (SPE2PIM 3.7.1) includes the SPE 1.1 instructions.
    if (Name == "efpu2" || Name == "spe2")
      Features["spe"] = true;
    // If we're enabling any of the vsx based features then enable vsx and
    // altivec. We'll diagnose any problems later.
    bool FeatureHasVSX = llvm::StringSwitch<bool>(Name)
                             .Case("vsx", true)
                             .Case("direct-move", true)
                             .Case("power8-vector", true)
                             .Case("power9-vector", true)
                             .Case("paired-vector-memops", true)
                             .Case("power10-vector", true)
                             .Case("float128", true)
                             .Case("mma", true)
                             .Default(false);
    if (FeatureHasVSX)
      Features["vsx"] = Features["altivec"] = true;
    if (Name == "power9-vector")
      Features["power8-vector"] = true;
    else if (Name == "power10-vector")
      Features["power8-vector"] = Features["power9-vector"] = true;
    if (Name == "pcrel")
      Features["pcrelative-memops"] = true;
    else if (Name == "prefixed")
      Features["prefix-instrs"] = true;
    else
      Features[Name] = true;
  } else {
    if (Name == "spe")
      // Adds the e200 behavior in PPCTargetInfo::setFeatureEnabled.
      Features["efpu2"] = Features["spe2"] = false;
    // If we're disabling altivec, hard-float, or vsx go ahead and disable all
    // of the vsx features.
    if ((Name == "altivec") || (Name == "vsx") || (Name == "hard-float")) {
      if (Name != "vsx")
        Features["altivec"] = Features["crypto"] = false;
      Features["vsx"] = Features["direct-move"] = Features["power8-vector"] =
          Features["float128"] = Features["power9-vector"] =
              Features["paired-vector-memops"] = Features["mma"] =
                  Features["power10-vector"] = false;
    }
    if (Name == "power8-vector")
      Features["power9-vector"] = Features["paired-vector-memops"] =
          Features["mma"] = Features["power10-vector"] = false;
    else if (Name == "power9-vector")
      Features["paired-vector-memops"] = Features["mma"] =
          Features["power10-vector"] = false;
    if (Name == "pcrel")
      Features["pcrelative-memops"] = false;
    else if (Name == "prefixed")
      Features["prefix-instrs"] = false;
    else
      Features[Name] = false;
  }
}

/// Double Reference: Parses the string of __attribute__((target(...))) into
/// cpu=, tune= and +/- feature entries.
///
/// Requirements:
///   N/A - Internal Clang implementation detail. No reqs/ UID covers it.
///
/// References:
///   NXP/Freescale:
///     EREF 2.0, A Programmer's Reference Manual for Freescale Power
///     Architecture Processors, Rev. 0, 09/2011 (Freescale Semiconductor).
///     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf
///     Section 1.1.5.3.1, Table 1-2 PowerISA category acronyms, PDF p. 42,
///     printed p. 1-7. Category names. Closest section; the page does not
///     define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/EREF%202.0%20Programmer's%20Reference%20Manual%20for%20Freescale%20Power%20Architecture%20Processors%20%5BEREFRM%5D.pdf#page=42
///   STMicroelectronics:
///     RM0004, Programmer's reference manual for Book E processors, DocID13694
///     Rev 2, May 2015 (STMicroelectronics).
///     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf
///     Sections 2.1.1 Auxiliary processing units and 2.2 Instruction set, PDF
///     p. 34, printed p. 34. APU names. Closest section; the page does not
///     define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Programmer's%20Reference%20Manual%20for%20Book%20E%20Processors%20%5BRM0004%5D.pdf#page=34
///
/// Applicability:
///   Clang front end, all PowerPC targets.
///
/// Errata:
///   N/A
///
/// Reference Assessment:
///   N/A
///   Attribute string syntax is a Clang convention that neither page defines.
///
/// Verification:
///   This commit ran the comment-only check and did not run llvm-lit.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Configuration management of a Clang implementation detail.
///   Review: Independent review not performed.
ParsedTargetAttr PPCTargetInfo::parseTargetAttr(StringRef Features) const {
  ParsedTargetAttr Ret;
  if (Features == "default")
    return Ret;
  SmallVector<StringRef, 1> AttrFeatures;
  Features.split(AttrFeatures, ",");

  // Grab the various features and prepend a "+" to turn on the feature to
  // the backend and add them to our existing set of features.
  for (auto &Feature : AttrFeatures) {
    // Go ahead and trim whitespace rather than either erroring or
    // accepting it weirdly.
    Feature = Feature.trim();

    if (Feature.starts_with("cpu=")) {
      if (!Ret.CPU.empty())
        Ret.Duplicate = "cpu=";
      else
        Ret.CPU = Feature.split("=").second.trim();
    } else if (Feature.starts_with("tune=")) {
      if (!Ret.Tune.empty())
        Ret.Duplicate = "tune=";
      else
        Ret.Tune = Feature.split("=").second.trim();
    } else if (Feature.starts_with("no-"))
      Ret.Features.push_back("-" + Feature.split("-").second.str());
    else
      Ret.Features.push_back("+" + Feature.str());
  }
  return Ret;
}

/// Double Reference: Accepts pcrel and prefixed in addition to the TargetParser
/// feature names.
///
/// Requirements:
///   N/A - Internal Clang implementation detail. No reqs/ UID covers it.
///
/// References:
///   NXP/Freescale:
///     EREF 2.0, A Programmer's Reference Manual for Freescale Power
///     Architecture Processors, Rev. 0, 09/2011 (Freescale Semiconductor).
///     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf
///     Section 1.1.5.3.1, Table 1-2 PowerISA category acronyms, PDF p. 42,
///     printed p. 1-7. Category names. Closest section; the page does not
///     define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/EREF%202.0%20Programmer's%20Reference%20Manual%20for%20Freescale%20Power%20Architecture%20Processors%20%5BEREFRM%5D.pdf#page=42
///   STMicroelectronics:
///     RM0004, Programmer's reference manual for Book E processors, DocID13694
///     Rev 2, May 2015 (STMicroelectronics).
///     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf
///     Sections 2.1.1 Auxiliary processing units and 2.2 Instruction set, PDF
///     p. 34, printed p. 34. APU names. Closest section; the page does not
///     define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Programmer's%20Reference%20Manual%20for%20Book%20E%20Processors%20%5BRM0004%5D.pdf#page=34
///
/// Applicability:
///   Clang front end, all PowerPC targets.
///
/// Errata:
///   N/A
///
/// Reference Assessment:
///   N/A
///   Feature spellings are LLVM names that neither page defines.
///
/// Verification:
///   This commit ran the comment-only check and did not run llvm-lit.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Configuration management of a Clang implementation detail.
///   Review: Independent review not performed.
bool PPCTargetInfo::isValidFeatureName(StringRef Name) const {
  // we have some target features that are spelled differently on the command
  // line versus what's in PPC.td. We need to continue accepting them.
  if (Name == "pcrel" || Name == "prefixed")
    return true;
  return llvm::PPC::isValidFeatureName(Name);
}

/// Double Reference: Ranks target_clones versions by CPU and feature priority
/// from PPCTargetParser.def. Only the AIX clone tables feed it.
///
/// Requirements:
///   N/A - Internal Clang implementation detail for AIX function
///   multiversioning. No reqs/ UID covers it.
///
/// References:
///   NXP/Freescale:
///     EREF 2.0, A Programmer's Reference Manual for Freescale Power
///     Architecture Processors, Rev. 0, 09/2011 (Freescale Semiconductor).
///     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf
///     Section 1.1.5.3.1, Table 1-2 PowerISA category acronyms, PDF p. 42,
///     printed p. 1-7. Category names. Closest section; the page does not
///     define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/EREF%202.0%20Programmer's%20Reference%20Manual%20for%20Freescale%20Power%20Architecture%20Processors%20%5BEREFRM%5D.pdf#page=42
///   STMicroelectronics:
///     RM0004, Programmer's reference manual for Book E processors, DocID13694
///     Rev 2, May 2015 (STMicroelectronics).
///     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf
///     Sections 2.1.1 Auxiliary processing units and 2.2 Instruction set, PDF
///     p. 34, printed p. 34. APU names. Closest section; the page does not
///     define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Programmer's%20Reference%20Manual%20for%20Book%20E%20Processors%20%5BRM0004%5D.pdf#page=34
///
/// Applicability:
///   AIX PowerPC targets with target_clones. Not used by the e200 EABI triples.
///
/// Errata:
///   N/A
///
/// Reference Assessment:
///   N/A
///   Function multiversioning priority is a compiler convention that neither
///   page defines.
///
/// Verification:
///   This commit ran the comment-only check and did not run llvm-lit.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Configuration management of a Clang implementation detail.
///   Review: Independent review not performed.
llvm::APInt PPCTargetInfo::getFMVPriority(ArrayRef<StringRef> Features) const {
  if (Features.empty())
    return llvm::APInt(32, 0);
  assert(Features.size() == 1 && "one feature/cpu per clone on PowerPC");
  ParsedTargetAttr ParsedAttr = parseTargetAttr(Features[0]);

  // Priority scheme:
  // CPU specifications: 100-500 (pwr7=100, pwr8=200, ..., pwr11=500)
  // For target-features, they can be divided into 3 categories:
  // 1) non-CPU properties (e.g. invariant-function-descriptors); those cannot
  //    be tested at runtime, and are currently excluded from target_clones.
  // 2) CPU properties that cannot be disabled (e.g. mma); these features map to
  //    CPUs directly:
  //     +feature => __builtin_cpu_supports("<minimum-cpu>")
  //              => true for CPU <minimum-cpu> and above.
  //     -feature => !__builtin_cpu_supports("<minimum-cpu>")
  //              => true for CPU <minimum-cpu-minus-one> and below.
  // 3) CPU properties that can be disabled (e.g. vsx); those can map to CPUs
  // directly for the positive requirement (same as (2));
  // for the negative requirement checking the CPU is incorrect:
  //   target_clones(no-vsx, cpu=pwr8)
  // should pick no-vsx when vsx is disabled at runtime, so we need to test
  // negative form of category 3 first, and will only allow one negative form
  // from this category on a target_clones.
  if (!ParsedAttr.CPU.empty()) {
    int Priority = llvm::StringSwitch<int>(ParsedAttr.CPU)
#define PPC_AIX_CLONES_CPU(CPU_NAME, _, PRIORITY) .Case(CPU_NAME, PRIORITY)
#include "llvm/TargetParser/PPCTargetParser.def"
                       .Default(0);
    return llvm::APInt(32, Priority);
  }

  // Feature strings
  if (ParsedAttr.Features.size() == 1) {
    StringRef Feature = ParsedAttr.Features[0];
    bool IsNegated = Feature.starts_with("-");
    // Remove leading '+' or '-'
    if (Feature.starts_with("+") || Feature.starts_with("-"))
      Feature = Feature.drop_front(1);

    // Check if this is a negative disableable feature (highest priority)
    // Sema guarantees there's only one such version on a target_clones.
    if (IsNegated && llvm::PPC::canDisableFeatureOnAIX(Feature))
      return llvm::APInt(32, NEGATIVE_FEATURE_PRIORITY);

    // Regular feature priority (positive or negative category 2)
    int Priority = llvm::StringSwitch<int>(Feature)
#define PPC_AIX_CLONES_FEATURE(FEATURE_NAME, _, __, PRIORITY)                  \
  .Case(FEATURE_NAME, PRIORITY)
#include "llvm/TargetParser/PPCTargetParser.def"
                       .Default(0);
    return llvm::APInt(32, Priority);
  }
  llvm_unreachable("Invalid target_clones parameter");
}

// Make sure that registers are added in the correct array index which should be
// the DWARF number for PPC registers.
const char *const PPCTargetInfo::GCCRegNames[] = {
    "r0",  "r1",     "r2",   "r3",      "r4",      "r5",  "r6",  "r7",  "r8",
    "r9",  "r10",    "r11",  "r12",     "r13",     "r14", "r15", "r16", "r17",
    "r18", "r19",    "r20",  "r21",     "r22",     "r23", "r24", "r25", "r26",
    "r27", "r28",    "r29",  "r30",     "r31",     "f0",  "f1",  "f2",  "f3",
    "f4",  "f5",     "f6",   "f7",      "f8",      "f9",  "f10", "f11", "f12",
    "f13", "f14",    "f15",  "f16",     "f17",     "f18", "f19", "f20", "f21",
    "f22", "f23",    "f24",  "f25",     "f26",     "f27", "f28", "f29", "f30",
    "f31", "mq",     "lr",   "ctr",     "ap",      "cr0", "cr1", "cr2", "cr3",
    "cr4", "cr5",    "cr6",  "cr7",     "xer",     "v0",  "v1",  "v2",  "v3",
    "v4",  "v5",     "v6",   "v7",      "v8",      "v9",  "v10", "v11", "v12",
    "v13", "v14",    "v15",  "v16",     "v17",     "v18", "v19", "v20", "v21",
    "v22", "v23",    "v24",  "v25",     "v26",     "v27", "v28", "v29", "v30",
    "v31", "vrsave", "vscr", "spe_acc", "spefscr", "sfp"
};

/// Double Reference: Returns GCCRegNames, the register names accepted in inline
/// assembly operands and clobbers: r0-r31 at 0-31, f0-f31 at 32-63, then mq,
/// lr, ctr, ap, cr0-cr7, xer, v0-v31, vrsave, vscr, spe_acc, spefscr and sfp.
///
/// Requirements:
///   N/A - No UID is mapped to this function in reqs/trace/file_register.tsv.
///   SRS111 (inline assembly register validation) is related; see
///   DRD-CLANG-PPC-CPP-005.
///
/// References:
///   NXP/Freescale:
///     Power Architecture 32-bit ABI Supplement 1.0 Embedded, 1.3, April 19,
///     2011 (Freescale Semiconductor with IBM, Green Hills, CodeSourcery and
///     Eager Consulting).
///     e200_references/abi/Power Architecture 32-bit Application Binary Interface Supplement 1.0 Embedded.pdf
///     Section 3.4, Table 3-34 Register Mappings, PDF p. 67, printed p. 59.
///     Maps R0-R31 to 0-31, F0-F31 to 32-63, CR 64, FPSCR 65, MSR 66, ACC 99,
///     SPRs 100-1123, V0-V31 1124-1155, SPE upper GPR halves 1200-1231.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/abi/Power%20Architecture%2032-bit%20Application%20Binary%20Interface%20Supplement%201.0%20Embedded.pdf#page=67
///   STMicroelectronics:
///     RM0004, Programmer's reference manual for Book E processors, DocID13694
///     Rev 2, May 2015 (STMicroelectronics).
///     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf
///     Section 3.2 Register model for 32-bit Book E implementations, PDF p. 47,
///     printed p. 47. Book E register model; the embedded floating-point APUs
///     do not implement FPRs.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Programmer's%20Reference%20Manual%20for%20Book%20E%20Processors%20%5BRM0004%5D.pdf#page=47
///
/// Applicability:
///   Clang front end, all PowerPC targets. The table does not depend on the
///   processor.
///
/// Errata:
///   N/A
///
/// Reference Assessment:
///   DUAL_PARTIAL
///   The r0-r31 and f0-f31 names and indices 0-63 agree with Table 3-34.
///   Indices 64 and above do not match Table 3-34, although the source comment
///   calls them DWARF numbers (DRD-CLANG-PPC-CPP-004). RM0004 confirms e200
///   embedded floating point has no FPRs, yet f0-f31 are accepted for every
///   PowerPC processor (DRD-CLANG-PPC-CPP-005).
///
/// Verification:
///   This commit ran the comment-only check and did not run llvm-lit.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Traceability of e200 front-end target configuration to
///   manufacturer pages.
///   Review: Independent review not performed.
ArrayRef<const char *> PPCTargetInfo::getGCCRegNames() const {
  return llvm::ArrayRef(GCCRegNames);
}

// A register name in an inline assembly operand, clobber or register
// variable must name a register of the selected processor: f0-f31 need
// floating-point registers, v0-v31, vs0-vs63, vrsave and vscr need vector
// registers, and spe_acc and spefscr need SPE.
// Implements: SRS111
bool PPCTargetInfo::isValidGCCRegisterName(StringRef Name) const {
  if (!TargetInfo::isValidGCCRegisterName(Name))
    return false;
  // getNormalizedGCCRegisterName calls this function, so resolve the alias
  // here. Additional names (vs0-vs63) are classified by their own spelling.
  StringRef N = Name;
  if (!N.empty() && (N[0] == '%' || N[0] == '#'))
    N = N.drop_front();
  for (const GCCRegAlias &GRA : getGCCRegAliases())
    for (const char *A : GRA.Aliases)
      if (A && N == A)
        N = GRA.Register;
  unsigned Num;
  if (N.starts_with("vs") && !N.drop_front(2).getAsInteger(10, Num))
    return HasVSX;
  if (N.size() > 1 && N[0] == 'f' && !N.drop_front().getAsInteger(10, Num))
    return hasFPRegisters();
  if ((N.size() > 1 && N[0] == 'v' && !N.drop_front().getAsInteger(10, Num)) ||
      N == "vrsave" || N == "vscr")
    return hasVectorRegisters();
  if (N == "spe_acc" || N == "spefscr")
    return HasSPE;
  return true;
}

const TargetInfo::GCCRegAlias PPCTargetInfo::GCCRegAliases[] = {
    // While some of these aliases do map to different registers
    // they still share the same register name.
    {{"0"}, "r0"},     {{"1", "sp"}, "r1"}, {{"2"}, "r2"},
    {{"3"}, "r3"},     {{"4"}, "r4"},       {{"5"}, "r5"},
    {{"6"}, "r6"},     {{"7"}, "r7"},       {{"8"}, "r8"},
    {{"9"}, "r9"},     {{"10"}, "r10"},     {{"11"}, "r11"},
    {{"12"}, "r12"},   {{"13"}, "r13"},     {{"14"}, "r14"},
    {{"15"}, "r15"},   {{"16"}, "r16"},     {{"17"}, "r17"},
    {{"18"}, "r18"},   {{"19"}, "r19"},     {{"20"}, "r20"},
    {{"21"}, "r21"},   {{"22"}, "r22"},     {{"23"}, "r23"},
    {{"24"}, "r24"},   {{"25"}, "r25"},     {{"26"}, "r26"},
    {{"27"}, "r27"},   {{"28"}, "r28"},     {{"29"}, "r29"},
    {{"30"}, "r30"},   {{"31"}, "r31"},     {{"fr0"}, "f0"},
    {{"fr1"}, "f1"},   {{"fr2"}, "f2"},     {{"fr3"}, "f3"},
    {{"fr4"}, "f4"},   {{"fr5"}, "f5"},     {{"fr6"}, "f6"},
    {{"fr7"}, "f7"},   {{"fr8"}, "f8"},     {{"fr9"}, "f9"},
    {{"fr10"}, "f10"}, {{"fr11"}, "f11"},   {{"fr12"}, "f12"},
    {{"fr13"}, "f13"}, {{"fr14"}, "f14"},   {{"fr15"}, "f15"},
    {{"fr16"}, "f16"}, {{"fr17"}, "f17"},   {{"fr18"}, "f18"},
    {{"fr19"}, "f19"}, {{"fr20"}, "f20"},   {{"fr21"}, "f21"},
    {{"fr22"}, "f22"}, {{"fr23"}, "f23"},   {{"fr24"}, "f24"},
    {{"fr25"}, "f25"}, {{"fr26"}, "f26"},   {{"fr27"}, "f27"},
    {{"fr28"}, "f28"}, {{"fr29"}, "f29"},   {{"fr30"}, "f30"},
    {{"fr31"}, "f31"}, {{"cc"}, "cr0"},
};

/// Double Reference: Returns GCCRegAliases: 0-31 and sp for the GPRs (sp is
/// r1), fr0-fr31 for f0-f31, and cc for cr0.
///
/// Requirements:
///   N/A - No UID is mapped to this function. SRS111 is related; see
///   DRD-CLANG-PPC-CPP-005.
///
/// References:
///   NXP/Freescale:
///     Power Architecture 32-bit ABI Supplement 1.0 Embedded, 1.3, April 19,
///     2011 (Freescale Semiconductor with IBM, Green Hills, CodeSourcery and
///     Eager Consulting).
///     e200_references/abi/Power Architecture 32-bit Application Binary Interface Supplement 1.0 Embedded.pdf
///     Section 3.4, Table 3-34 Register Mappings, PDF p. 67, printed p. 59.
///     Register names R0-R31, F0-F31 and CR that the aliases resolve to.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/abi/Power%20Architecture%2032-bit%20Application%20Binary%20Interface%20Supplement%201.0%20Embedded.pdf#page=67
///   STMicroelectronics:
///     RM0004, Programmer's reference manual for Book E processors, DocID13694
///     Rev 2, May 2015 (STMicroelectronics).
///     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf
///     Section 3.2 Register model for 32-bit Book E implementations, PDF p. 47,
///     printed p. 47. GPR, FPR and CR register model.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Programmer's%20Reference%20Manual%20for%20Book%20E%20Processors%20%5BRM0004%5D.pdf#page=47
///
/// Applicability:
///   Clang front end, all PowerPC targets.
///
/// Errata:
///   N/A
///
/// Reference Assessment:
///   IMPLEMENTATION_DERIVED
///   The alias spellings are GCC assembler conventions. The pages give the
///   registers the aliases resolve to, not the aliases. sp as r1 follows the
///   ABI stack-pointer use, which these pages do not state.
///
/// Verification:
///   This commit ran the comment-only check and did not run llvm-lit.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Configuration management of a Clang implementation detail.
///   Review: Independent review not performed.
ArrayRef<TargetInfo::GCCRegAlias> PPCTargetInfo::getGCCRegAliases() const {
  return llvm::ArrayRef(GCCRegAliases);
}

// PPC ELFABIv2 DWARF Definition "Table 2.26. Mappings of Common Registers".
// vs0 ~ vs31 is mapping to 32 - 63,
// vs32 ~ vs63 is mapping to 77 - 108.
// And this mapping applies to all OSes which run on powerpc.
const TargetInfo::AddlRegName GCCAddlRegNames[] = {
    // Table of additional register names to use in user input.
    {{"vs0"}, 32},   {{"vs1"}, 33},   {{"vs2"}, 34},   {{"vs3"}, 35},
    {{"vs4"}, 36},   {{"vs5"}, 37},   {{"vs6"}, 38},   {{"vs7"}, 39},
    {{"vs8"}, 40},   {{"vs9"}, 41},   {{"vs10"}, 42},  {{"vs11"}, 43},
    {{"vs12"}, 44},  {{"vs13"}, 45},  {{"vs14"}, 46},  {{"vs15"}, 47},
    {{"vs16"}, 48},  {{"vs17"}, 49},  {{"vs18"}, 50},  {{"vs19"}, 51},
    {{"vs20"}, 52},  {{"vs21"}, 53},  {{"vs22"}, 54},  {{"vs23"}, 55},
    {{"vs24"}, 56},  {{"vs25"}, 57},  {{"vs26"}, 58},  {{"vs27"}, 59},
    {{"vs28"}, 60},  {{"vs29"}, 61},  {{"vs30"}, 62},  {{"vs31"}, 63},
    {{"vs32"}, 77},  {{"vs33"}, 78},  {{"vs34"}, 79},  {{"vs35"}, 80},
    {{"vs36"}, 81},  {{"vs37"}, 82},  {{"vs38"}, 83},  {{"vs39"}, 84},
    {{"vs40"}, 85},  {{"vs41"}, 86},  {{"vs42"}, 87},  {{"vs43"}, 88},
    {{"vs44"}, 89},  {{"vs45"}, 90},  {{"vs46"}, 91},  {{"vs47"}, 92},
    {{"vs48"}, 93},  {{"vs49"}, 94},  {{"vs50"}, 95},  {{"vs51"}, 96},
    {{"vs52"}, 97},  {{"vs53"}, 98},  {{"vs54"}, 99},  {{"vs55"}, 100},
    {{"vs56"}, 101}, {{"vs57"}, 102}, {{"vs58"}, 103}, {{"vs59"}, 104},
    {{"vs60"}, 105}, {{"vs61"}, 106}, {{"vs62"}, 107}, {{"vs63"}, 108},
};

/// Double Reference: Returns GCCAddlRegNames: vs0-vs31 as 32-63 and vs32-vs63
/// as 77-108, the VSX register names. No e200 core has VSX.
///
/// Requirements:
///   N/A - Internal Clang implementation detail for VSX. No reqs/ UID covers
///   it.
///
/// References:
///   NXP/Freescale:
///     Power Architecture 32-bit ABI Supplement 1.0 Embedded, 1.3, April 19,
///     2011 (Freescale Semiconductor with IBM, Green Hills, CodeSourcery and
///     Eager Consulting).
///     e200_references/abi/Power Architecture 32-bit Application Binary Interface Supplement 1.0 Embedded.pdf
///     Section 3.4, Table 3-34 Register Mappings, PDF p. 67, printed p. 59.
///     32-63 are F0-F31, matching vs0-vs31; V0-V31 are 1124-1155, not 77-108.
///     Closest section; the page does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/abi/Power%20Architecture%2032-bit%20Application%20Binary%20Interface%20Supplement%201.0%20Embedded.pdf#page=67
///   STMicroelectronics:
///     RM0004, Programmer's reference manual for Book E processors, DocID13694
///     Rev 2, May 2015 (STMicroelectronics).
///     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf
///     Section 3.2 Register model for 32-bit Book E implementations, PDF p. 47,
///     printed p. 47. Register model without VSX. Closest section; the page
///     does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Programmer's%20Reference%20Manual%20for%20Book%20E%20Processors%20%5BRM0004%5D.pdf#page=47
///
/// Applicability:
///   Clang front end, PowerPC targets with VSX. Not an e200 feature.
///
/// Errata:
///   N/A
///
/// Reference Assessment:
///   N/A
///   Neither page defines VSX. The vs32-vs63 values are this file's array
///   indices for v0-v31, not Table 3-34 numbers (DRD-CLANG-PPC-CPP-004).
///
/// Verification:
///   This commit ran the comment-only check and did not run llvm-lit.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Configuration management of a Clang implementation detail.
///   Review: Independent review not performed.
ArrayRef<TargetInfo::AddlRegName> PPCTargetInfo::getGCCAddlRegNames() const {
  return llvm::ArrayRef(GCCAddlRegNames);
}

/// Double Reference: Delegates -mcpu name validation to llvm::PPC::isValidCPU
/// in TargetParser.
///
/// Requirements:
///   N/A at this function. SRS213, SRS214, SRS217 and SRS232 name processor
///   spellings; the TargetParser tables implement them, not this one-line
///   delegate.
///
/// References:
///   NXP/Freescale:
///     MPC5744PRM, MPC5744P Reference Manual, Rev. 6, 06/2016 on the page
///     footer; the manifest records 6.1, 10/2017 (NXP Semiconductors).
///     e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf
///     Section 2.1.2 Core features, PDF p. 446, printed p. 84. Names the
///     MPC5744P core. Closest section; the page does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/chips/MPC5744P%20Reference%20Manual%20%5BMPC5744PRM%5D.pdf#page=446
///   STMicroelectronics:
///     UM0434, e200z3 PowerPC core reference manual, Rev 2
///     (STMicroelectronics).
///     e200_references/cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf
///     Section 3.1 Overview of the e200z3, PDF p. 23, printed p. 24. e200z3
///     core overview. Closest section; the page does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/cores/e200z3%20PowerPC%20Core%20Reference%20Manual%20%5BUM0434%5D.pdf#page=23
///
/// Applicability:
///   Clang front end, all PowerPC targets.
///
/// Errata:
///   N/A
///
/// Reference Assessment:
///   N/A
///   The accepted names come from the TargetParser table; this function adds no
///   processor fact.
///
/// Verification:
///   This commit ran the comment-only check and did not run llvm-lit.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Configuration management of a Clang implementation detail.
///   Review: Independent review not performed.
bool PPCTargetInfo::isValidCPUName(StringRef Name) const {
  return llvm::PPC::isValidCPU(Name);
}

/// Double Reference: Delegates the list of valid -mcpu names to
/// llvm::PPC::fillValidCPUList in TargetParser.
///
/// Requirements:
///   N/A at this function. SRS213, SRS214 and SRS232 require names to appear in
///   the supported list; the TargetParser tables implement that.
///
/// References:
///   NXP/Freescale:
///     MPC5744PRM, MPC5744P Reference Manual, Rev. 6, 06/2016 on the page
///     footer; the manifest records 6.1, 10/2017 (NXP Semiconductors).
///     e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf
///     Section 2.1.2 Core features, PDF p. 446, printed p. 84. Names the
///     MPC5744P core. Closest section; the page does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/chips/MPC5744P%20Reference%20Manual%20%5BMPC5744PRM%5D.pdf#page=446
///   STMicroelectronics:
///     UM0434, e200z3 PowerPC core reference manual, Rev 2
///     (STMicroelectronics).
///     e200_references/cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf
///     Section 3.1 Overview of the e200z3, PDF p. 23, printed p. 24. e200z3
///     core overview. Closest section; the page does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/cores/e200z3%20PowerPC%20Core%20Reference%20Manual%20%5BUM0434%5D.pdf#page=23
///
/// Applicability:
///   Clang front end, all PowerPC targets.
///
/// Errata:
///   N/A
///
/// Reference Assessment:
///   N/A
///   The list comes from the TargetParser table; this function adds no
///   processor fact.
///
/// Verification:
///   This commit ran the comment-only check and did not run llvm-lit.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Configuration management of a Clang implementation detail.
///   Review: Independent review not performed.
void PPCTargetInfo::fillValidCPUList(SmallVectorImpl<StringRef> &Values) const {
  llvm::PPC::fillValidCPUList(Values);
}

/// Double Reference: Accepts a target_clones feature only if
/// PPCTargetParser.def lists it as runtime-detectable on AIX.
///
/// Requirements:
///   N/A - Internal Clang implementation detail for AIX function
///   multiversioning.
///
/// References:
///   NXP/Freescale:
///     EREF 2.0, A Programmer's Reference Manual for Freescale Power
///     Architecture Processors, Rev. 0, 09/2011 (Freescale Semiconductor).
///     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf
///     Section 1.1.5.3.1, Table 1-2 PowerISA category acronyms, PDF p. 42,
///     printed p. 1-7. Category names. Closest section; the page does not
///     define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/EREF%202.0%20Programmer's%20Reference%20Manual%20for%20Freescale%20Power%20Architecture%20Processors%20%5BEREFRM%5D.pdf#page=42
///   STMicroelectronics:
///     RM0004, Programmer's reference manual for Book E processors, DocID13694
///     Rev 2, May 2015 (STMicroelectronics).
///     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf
///     Sections 2.1.1 Auxiliary processing units and 2.2 Instruction set, PDF
///     p. 34, printed p. 34. APU names. Closest section; the page does not
///     define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Programmer's%20Reference%20Manual%20for%20Book%20E%20Processors%20%5BRM0004%5D.pdf#page=34
///
/// Applicability:
///   AIX PowerPC targets with target_clones.
///
/// Errata:
///   N/A
///
/// Reference Assessment:
///   N/A
///   Runtime feature detection on AIX is outside both manufacturers' documents.
///
/// Verification:
///   This commit ran the comment-only check and did not run llvm-lit.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Configuration management of a Clang implementation detail.
///   Review: Independent review not performed.
bool PPCTargetInfo::isValidClonesFeatureName(StringRef FeatureStr) const {
  // Only features with runtime detection are valid for target_clones
  return llvm::StringSwitch<bool>(FeatureStr)
#define PPC_AIX_CLONES_FEATURE(FEATURE_NAME, _, __, ___)                       \
  .Case(FEATURE_NAME, true)
#include "llvm/TargetParser/PPCTargetParser.def"
      .Default(false);
}

/// Double Reference: Sets Opts.AltiVec when AltiVec is on. Keeps the 64-bit
/// IEEE double long double that handleTargetFeatures set for SPE, and otherwise
/// selects IEEE quad or IBM double-double. Sets IEEE128, and applies the
/// AIX-only quadword atomics and extended AltiVec ABI.
///
/// Requirements:
///   N/A - No UID is mapped. IRS029 (long double format of PPC32ABI-EMB) is
///   related and is not mapped to this file.
///
/// References:
///   NXP/Freescale:
///     Power Architecture 32-bit ABI Supplement 1.0 Embedded, 1.3, April 19,
///     2011 (Freescale Semiconductor with IBM, Green Hills, CodeSourcery and
///     Eager Consulting).
///     e200_references/abi/Power Architecture 32-bit Application Binary Interface Supplement 1.0 Embedded.pdf
///     Section 3.1.2, Table 3-10 Long Double Is Double Type, PDF p. 16, printed
///     p. 8. Table 3-10: long double may be double. The page names
///     ATR-LONG-DOUBLE-IS-DOUBLE and ATR-LONG-DOUBLE-IBM as the choices; the
///     text of the IBM choice was not on the pages read.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/abi/Power%20Architecture%2032-bit%20Application%20Binary%20Interface%20Supplement%201.0%20Embedded.pdf#page=16
///   STMicroelectronics:
///     UM0438, Variable-Length Encoding (VLE) extension programming interface
///     manual, Rev 1, July 2007 (STMicroelectronics).
///     e200_references/instructions/Variable-Length Encoding Extension Programming Interface Manual [UM0438].pdf
///     Chapter 2 Application Binary Interface, 2.1 Instruction and data
///     representation, PDF p. 12, printed p. 12. The VLE ABI defers to the e500
///     ABI and does not state long double. Closest ST section.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Extension%20Programming%20Interface%20Manual%20%5BUM0438%5D.pdf#page=12
///
/// Applicability:
///   Clang front end, all PowerPC targets. On e200 the long double branch
///   depends on whether an SPE-family feature is on.
///
/// Errata:
///   N/A
///
/// Reference Assessment:
///   SINGLE_NXP
///   Only the NXP-side ABI supplement addresses long double. The 64-bit IEEE
///   choice for SPE matches Table 3-10. PPCEABI 1.0 states a 16-byte long
///   double (DRD-CLANG-PPC-CPP-001).
///
/// Verification:
///   This commit ran the comment-only check and did not run llvm-lit.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Traceability of e200 front-end target configuration to
///   manufacturer pages.
///   Review: Independent review not performed.
void PPCTargetInfo::adjust(DiagnosticsEngine &Diags, LangOptions &Opts,
                           const TargetInfo *Aux) {
  if (HasAltivec)
    Opts.AltiVec = 1;
  TargetInfo::adjust(Diags, Opts, Aux);
  if (LongDoubleFormat != &llvm::APFloat::IEEEdouble())
    LongDoubleFormat = Opts.PPCIEEELongDouble
                           ? &llvm::APFloat::IEEEquad()
                           : &llvm::APFloat::PPCDoubleDouble();
  Opts.IEEE128 = 1;
  if (getTriple().isOSAIX() && Opts.EnableAIXQuadwordAtomicsABI &&
      HasQuadwordAtomics)
    MaxAtomicInlineWidth = 128;

  if (getTriple().isOSAIX() && Opts.EnableAIXExtendedAltivecABI)
    ABI = "vec-extabi";
}

/// Double Reference: Returns the PowerPC builtin table built from
/// clang/Basic/BuiltinsPPC.def, which includes the generated __builtin_lsp_*
/// section. The table is a generated region and is not commented here.
///
/// Requirements:
///   N/A at this function. The LSP builtin section of BuiltinsPPC.def carries
///   its own requirement note.
///
/// References:
///   NXP/Freescale:
///     LSPAPURM, Lightweight Signal Processing APU Reference Manual, Rev. 3,
///     12/2012 (Freescale Semiconductor).
///     e200_references/instructions/LSPAPURM.pdf
///     Section 1.1 Overview, PDF p. 3, printed p. 3. LSP APU overview; the
///     __builtin_lsp_* entries gate on the lsp feature.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/LSPAPURM.pdf#page=3
///   STMicroelectronics:
///     PM0045, SPE APU programming interface manual, Doc ID 13881 Rev 3
///     (STMicroelectronics).
///     e200_references/instructions/Signal Processing Engine APU Programming Interface Manual [PM0045].pdf
///     Section 2.2.5 Programming interface, PDF p. 18, printed p. 18. SPE
///     operators are __ev_ intrinsics; the table read for this commit has no
///     __ev_ entries. Closest section; the page does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Signal%20Processing%20Engine%20APU%20Programming%20Interface%20Manual%20%5BPM0045%5D.pdf#page=18
///
/// Applicability:
///   Clang front end, all PowerPC targets.
///
/// Errata:
///   N/A
///
/// Reference Assessment:
///   IMPLEMENTATION_DERIVED
///   This getter only returns the table. Builtin names are compiler
///   conventions; LSP has NXP documentation only.
///
/// Verification:
///   This commit ran the comment-only check and did not run llvm-lit.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Configuration management of a Clang implementation detail.
///   Review: Independent review not performed.
llvm::SmallVector<Builtin::InfosShard>
PPCTargetInfo::getTargetBuiltins() const {
  return {{&BuiltinStrings, BuiltinInfos}};
}

/// Double Reference: Checks a __builtin_cpu_supports name against the AIX or
/// Linux tables in PPCTargetParser.def and asserts that the OS is one of those
/// two.
///
/// Requirements:
///   N/A - Internal Clang implementation detail for AIX and Linux.
///
/// References:
///   NXP/Freescale:
///     EREF 2.0, A Programmer's Reference Manual for Freescale Power
///     Architecture Processors, Rev. 0, 09/2011 (Freescale Semiconductor).
///     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf
///     Section 1.1.5.3.1, Table 1-2 PowerISA category acronyms, PDF p. 42,
///     printed p. 1-7. Category names. Closest section; the page does not
///     define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/EREF%202.0%20Programmer's%20Reference%20Manual%20for%20Freescale%20Power%20Architecture%20Processors%20%5BEREFRM%5D.pdf#page=42
///   STMicroelectronics:
///     RM0004, Programmer's reference manual for Book E processors, DocID13694
///     Rev 2, May 2015 (STMicroelectronics).
///     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf
///     Sections 2.1.1 Auxiliary processing units and 2.2 Instruction set, PDF
///     p. 34, printed p. 34. APU names. Closest section; the page does not
///     define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Programmer's%20Reference%20Manual%20for%20Book%20E%20Processors%20%5BRM0004%5D.pdf#page=34
///
/// Applicability:
///   AIX and Linux PowerPC targets. Not valid for the e200 EABI triples.
///
/// Errata:
///   N/A
///
/// Reference Assessment:
///   N/A
///   Runtime CPU feature queries on AIX and Linux are outside both
///   manufacturers' documents.
///
/// Verification:
///   This commit ran the comment-only check and did not run llvm-lit.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Configuration management of a Clang implementation detail.
///   Review: Independent review not performed.
bool PPCTargetInfo::validateCpuSupports(StringRef FeatureStr) const {
  llvm::Triple Triple = getTriple();
  if (Triple.isOSAIX()) {
#define PPC_AIX_FEATURE(NAME, DESC, SUPPORT_METHOD, INDEX, MASK, COMP_OP,      \
                        VALUE)                                                 \
  .Case(NAME, true)
    return llvm::StringSwitch<bool>(FeatureStr)
#include "llvm/TargetParser/PPCTargetParser.def"
        .Default(false);
  }

  assert(Triple.isOSLinux() &&
         "__builtin_cpu_supports() is only supported for AIX and Linux.");

#define PPC_LNX_FEATURE(NAME, DESC, ENUMNAME, ENUMVAL, HWCAPN) .Case(NAME, true)
  return llvm::StringSwitch<bool>(FeatureStr)
#include "llvm/TargetParser/PPCTargetParser.def"
      .Default(false);
}

/// Double Reference: Checks a __builtin_cpu_is name against the PPC_CPU table
/// in PPCTargetParser.def for AIX or Linux.
///
/// Requirements:
///   N/A - Internal Clang implementation detail for AIX and Linux.
///
/// References:
///   NXP/Freescale:
///     EREF 2.0, A Programmer's Reference Manual for Freescale Power
///     Architecture Processors, Rev. 0, 09/2011 (Freescale Semiconductor).
///     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf
///     Section 1.1.5.3.1, Table 1-2 PowerISA category acronyms, PDF p. 42,
///     printed p. 1-7. Category names. Closest section; the page does not
///     define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/EREF%202.0%20Programmer's%20Reference%20Manual%20for%20Freescale%20Power%20Architecture%20Processors%20%5BEREFRM%5D.pdf#page=42
///   STMicroelectronics:
///     RM0004, Programmer's reference manual for Book E processors, DocID13694
///     Rev 2, May 2015 (STMicroelectronics).
///     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf
///     Sections 2.1.1 Auxiliary processing units and 2.2 Instruction set, PDF
///     p. 34, printed p. 34. APU names. Closest section; the page does not
///     define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Programmer's%20Reference%20Manual%20for%20Book%20E%20Processors%20%5BRM0004%5D.pdf#page=34
///
/// Applicability:
///   AIX and Linux PowerPC targets. Not valid for the e200 EABI triples.
///
/// Errata:
///   N/A
///
/// Reference Assessment:
///   N/A
///   Runtime CPU identification on AIX and Linux is outside both manufacturers'
///   documents.
///
/// Verification:
///   This commit ran the comment-only check and did not run llvm-lit.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Configuration management of a Clang implementation detail.
///   Review: Independent review not performed.
bool PPCTargetInfo::validateCpuIs(StringRef CPUName) const {
  llvm::Triple Triple = getTriple();
  assert((Triple.isOSAIX() || Triple.isOSLinux()) &&
         "__builtin_cpu_is() is only supported for AIX and Linux.");

#define PPC_CPU(NAME, Linux_SUPPORT_METHOD, LinuxID, AIX_SUPPORT_METHOD,       \
                AIXID)                                                         \
  .Case(NAME, {Linux_SUPPORT_METHOD, AIX_SUPPORT_METHOD})

  std::pair<unsigned, unsigned> SupportMethod =
      llvm::StringSwitch<std::pair<unsigned, unsigned>>(CPUName)
#include "llvm/TargetParser/PPCTargetParser.def"
          .Default({BUILTIN_PPC_UNSUPPORTED, BUILTIN_PPC_UNSUPPORTED});
  return Triple.isOSLinux() ? (SupportMethod.first != BUILTIN_PPC_UNSUPPORTED)
                            : (SupportMethod.second != BUILTIN_PPC_UNSUPPORTED);
}
