//===--- PPC.cpp - PPC Helpers for Tools ------------------------*- C++ -*-===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//

#include "PPC.h"
#include "clang/Driver/CommonArgs.h"
#include "clang/Driver/Driver.h"
#include "clang/Options/Options.h"
#include "llvm/ADT/StringSwitch.h"
#include "llvm/Option/ArgList.h"
#include "llvm/TargetParser/Host.h"
#include "llvm/TargetParser/PPCTargetParser.h"

using namespace clang::driver;
using namespace clang::driver::tools;
using namespace clang;
using namespace llvm::opt;

/// Double Reference: getPPCAsmModeForCPU.
/// Maps a -mcpu name to the assembler mode option the driver passes
/// to an external assembler: -mpower7 .. -mpower11 for the IBM
/// server processors (and ppc64le), -many for every other name,
/// e200 cores included.
///
/// Requirements:
///   N/A - Driver implementation detail for IBM POWER processors.
///   No reqs/ UID covers assembler mode selection; e200 names take
///   the -many default.
///
/// References:
///   NXP/Freescale:
///     EREF 2.0, Rev. 0, 09/2011 (Freescale Semiconductor).
///     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf
///     Section 1.1 and 1.1.1, PDF p. 36, printed p. 1-1.
///     Closest section: Book III-S (server, PowerPC 2.02
///     lineage) versus Book III-E (embedded). The page does not
///     define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/EREF%202.0%20Programmer's%20Reference%20Manual%20for%20Freescale%20Power%20Architecture%20Processors%20%5BEREFRM%5D.pdf#page=36
///   STMicroelectronics:
///     RM0004, DocID13694 Rev 2, May 2015.
///     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf
///     Section 4.2 Instruction set summary, PDF p. 135, printed p. 135.
///     Closest section: instruction functional categories. The
///     page does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Programmer's%20Reference%20Manual%20for%20Book%20E%20Processors%20%5BRM0004%5D.pdf#page=135
///
/// Applicability:
///   Clang driver on the host, all PowerPC triples. e200 names
///   fall to -many; the mapping names no e200 core.
///
/// Errata:
///   NOT_ASSESSED
///
/// Reference Assessment:
///   N/A
///   Assembler option spelling; neither manufacturer defines it.
///
/// Verification:
///   This commit ran the comment-only check and did not run llvm-lit.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Configuration management of a Clang driver unit.
///   Review: Independent review not performed.
const char *ppc::getPPCAsmModeForCPU(StringRef Name) {
  return llvm::StringSwitch<const char *>(Name)
      .Case("pwr7", "-mpower7")
      .Case("power7", "-mpower7")
      .Case("pwr8", "-mpower8")
      .Case("power8", "-mpower8")
      .Case("ppc64le", "-mpower8")
      .Case("pwr9", "-mpower9")
      .Case("power9", "-mpower9")
      .Case("pwr10", "-mpower10")
      .Case("power10", "-mpower10")
      .Case("pwr11", "-mpower11")
      .Case("power11", "-mpower11")
      .Default("-many");
}

/// Double Reference: getPPCTargetFeatures.
/// Builds the target feature list. It first rejects an ambiguous
/// e200 family or unsuffixed name (one diagnostic and two notes,
/// then returns without features), adds +spe for the SPE subarch
/// triple, applies -m feature options, adds -hard-float for the
/// soft-float ABI and +secure-plt for the secure-PLT GOT mode, and
/// checks the AIX-only TLS and ptrgl options.
///
/// Requirements:
///   SRS217 (the name e200z7 is rejected), IRS058 (e200z759n3
///   processor option), IRS059 (e200z7 rejected on the command
///   line): the existing // Implements: lines in the body.
///   This commit does not implement or verify them; it adds the
///   header only.
///
/// References:
///   NXP/Freescale:
///     AN4802, Qorivva MPC57xx e200zx Core Differences, Rev 0,
///     10/2013 (Freescale Semiconductor).
///     e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
///     Table 3 (continued), PDF p. 4, printed p. 4.
///     e200z710n3, e200z720n3, e200z7260n3 and e200z759n3 differ
///     in Book E support, issue width, GPR width, SPE (none, SPE2,
///     SPE1.1) and floating point, so the family name alone does
///     not select one instruction set.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/cores/MPC57xx%20e200zx%20Core%20Differences%20%5BAN4802%5D.pdf#page=4
///   STMicroelectronics:
///     PM0045, Doc ID 13881 Rev 3, September 2013.
///     e200_references/instructions/Signal Processing Engine APU Programming Interface Manual [PM0045].pdf
///     Sections 2.1 and 2.2, PDF p. 15, printed p. 15.
///     High-level language interface to the SPE APU (closest ST
///     section for +spe). The page does not define the ambiguity
///     rule or the driver feature names.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Signal%20Processing%20Engine%20APU%20Programming%20Interface%20Manual%20%5BPM0045%5D.pdf#page=15
///
/// Applicability:
///   Clang driver, all PowerPC triples. The ambiguity check
///   applies to e200 family and unsuffixed names; +spe applies to
///   the powerpcspe subarch; the AIX checks do not apply to e200.
///
/// Errata:
///   NOT_ASSESSED
///
/// Reference Assessment:
///   IMPLEMENTATION_DERIVED
///   The rejection of family names is derived from the NXP core
///   variation table; the ST page supports SPE use only.
///
/// Verification:
///   This commit ran the comment-only check and did not run llvm-lit.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Configuration management of a Clang driver unit.
///   Review: Independent review not performed.
void ppc::getPPCTargetFeatures(const Driver &D, const llvm::Triple &Triple,
                               const ArgList &Args,
                               std::vector<StringRef> &Features) {
  // A family or unsuffixed silicon name does not select one instruction set.
  // e200z446n3, e200z759n3 and e200z760 are processors and are not in this
  // list. The comparison is the whole string.
  // [Req: SRS217]
  // [Req: IRS058]
  // [Req: IRS059]

  // Adds the e200 behavior in ppc::getPPCTargetFeatures.
  // [Req: SRS217]
  // [Req: IRS058]
  // [Req: IRS059]
  std::string CPU = getCPUName(D, Args, Triple);
  if (const llvm::PPC::E200AmbiguousCPU *Ambiguous =
          llvm::PPC::ambiguousE200CPU(CPU)) {
    D.Diag(diag::err_target_ambiguous_cpu) << CPU;
    D.Diag(diag::note_target_ambiguous_cpu) << Ambiguous->What;
    D.Diag(diag::note_target_ambiguous_cpu) << Ambiguous->Variants;
    return;
  }

  if (Triple.getSubArch() == llvm::Triple::PPCSubArch_spe)
    Features.push_back("+spe");

  handleTargetFeaturesGroup(D, Triple, Args, Features,
                            options::OPT_m_ppc_Features_Group);

  // Adds the e200 behavior in ppc::getPPCTargetFeatures.
  ppc::FloatABI FloatABI = ppc::getPPCFloatABI(D, Triple, Args);
  if (FloatABI == ppc::FloatABI::Soft)
    Features.push_back("-hard-float");

  ppc::ReadGOTPtrMode ReadGOT = ppc::getPPCReadGOTPtrMode(D, Triple, Args);
  if (ReadGOT == ppc::ReadGOTPtrMode::SecurePlt)
    Features.push_back("+secure-plt");

  bool UseSeparateSections = isUseSeparateSections(Triple);
  bool HasDefaultDataSections = Triple.isOSBinFormatXCOFF();
  if (Args.hasArg(options::OPT_maix_small_local_exec_tls) ||
      Args.hasArg(options::OPT_maix_small_local_dynamic_tls)) {
    if (!Triple.isOSAIX() || !Triple.isArch64Bit())
      D.Diag(diag::err_opt_not_valid_on_target)
          << "-maix-small-local-[exec|dynamic]-tls";

    // The -maix-small-local-[exec|dynamic]-tls option should only be used with
    // -fdata-sections, as having data sections turned off with this option
    // is not ideal for performance. Moreover, the
    // small-local-[exec|dynamic]-tls region is a limited resource, and should
    // not be used for variables that may be replaced.
    if (!Args.hasFlag(options::OPT_fdata_sections,
                      options::OPT_fno_data_sections,
                      UseSeparateSections || HasDefaultDataSections))
      D.Diag(diag::err_drv_argument_only_allowed_with)
          << "-maix-small-local-[exec|dynamic]-tls" << "-fdata-sections";
  }

  if (Args.hasArg(options::OPT_maix_shared_lib_tls_model_opt) &&
      !(Triple.isOSAIX() && Triple.isArch64Bit()))
    D.Diag(diag::err_opt_not_valid_on_target)
        << "-maix-shared-lib-tls-model-opt";

  // The integrated assembler counts as a "modern AIX assembler" for the
  // purposes of the modern-aix-as.
  if (Args.hasFlag(options::OPT_fintegrated_as, options::OPT_fno_integrated_as,
                   true) &&
      Triple.isOSAIX())
    Features.push_back("+modern-aix-as");

  if (Arg *A = Args.getLastArg(options::OPT_mnoaix_use_ptrgl,
                               options::OPT_maix_use_ptrgl)) {
    if (!Triple.isOSAIX())
      D.Diag(diag::err_drv_unsupported_opt_for_target)
          << A->getAsString(Args) << Triple.str();
    else if (A->getOption().matches(options::OPT_maix_use_ptrgl))
      Features.push_back("+use-ptrgl-helper");
  }
}

/// Double Reference: getPPCReadGOTPtrMode.
/// Returns SecurePlt when -msecure-plt is given or the triple
/// defaults to secure PLT, otherwise Bss. The caller turns
/// SecurePlt into the +secure-plt feature.
///
/// Requirements:
///   N/A - Driver implementation detail of the PPC32 PIC/PLT model.
///   No reqs/ UID covers secure PLT.
///
/// References:
///   NXP/Freescale:
///     Power Architecture 32-bit ABI Supplement 1.0 Embedded,
///     Rev 1.3, April 19, 2011 (Freescale Semiconductor and IBM).
///     e200_references/abi/Power Architecture 32-bit Application Binary Interface Supplement 1.0 Embedded.pdf
///     Preface, PDF p. 8, printed p. viii.
///     Secure-PLT is an optional ABI software feature that may
///     or may not be present in an implementation. The page does
///     not define this driver option.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/abi/Power%20Architecture%2032-bit%20Application%20Binary%20Interface%20Supplement%201.0%20Embedded.pdf#page=8
///   STMicroelectronics:
///     RM0004, DocID13694 Rev 2, May 2015.
///     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf
///     Section 4.6.6.1.2, PDF p. 206, printed p. 206.
///     Closest section: mfspr and se_mflr move from LR, used by
///     PIC GOT-pointer sequences. The page does not define this
///     unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Programmer's%20Reference%20Manual%20for%20Book%20E%20Processors%20%5BRM0004%5D.pdf#page=206
///
/// Applicability:
///   Clang driver, 32-bit PowerPC ELF triples. Bare-metal e200
///   EABI links do not use a PLT; the value only sets a feature.
///
/// Errata:
///   NOT_ASSESSED
///
/// Reference Assessment:
///   N/A
///   ABI software option; neither manufacturer page defines it.
///
/// Verification:
///   This commit ran the comment-only check and did not run llvm-lit.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Configuration management of a Clang driver unit.
///   Review: Independent review not performed.
ppc::ReadGOTPtrMode ppc::getPPCReadGOTPtrMode(const Driver &D, const llvm::Triple &Triple,
                                              const ArgList &Args) {
  if (Args.getLastArg(options::OPT_msecure_plt))
    return ppc::ReadGOTPtrMode::SecurePlt;
  if (Triple.isPPC32SecurePlt())
    return ppc::ReadGOTPtrMode::SecurePlt;
  else
    return ppc::ReadGOTPtrMode::Bss;
}

/// Double Reference: getPPCFloatABI.
/// Returns the float ABI: the last of -msoft-float, -mhard-float
/// or -mfloat-abi= wins (an unknown -mfloat-abi value is an
/// error and gives Hard); with none, Soft when the CPU default
/// features lack hard-float, else Hard. For -mcpu=e200z210n3 a
/// Hard result is an error.
///
/// Requirements:
///   IRS004 (floating-point options), SRS083 (all-software floating
///   point), SRS221 (instructions of the e200z210n3), IRS056
///   (predefined macros for the e200z210n3): the existing
///   // Implements: lines. This commit does not implement or
///   verify them; it adds the header only.
///
/// References:
///   NXP/Freescale:
///     AN4802, Qorivva MPC57xx e200zx Core Differences, Rev 0,
///     10/2013 (Freescale Semiconductor).
///     e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
///     Table 3, PDF p. 3, printed p. 3.
///     e200z210n3 (MPC5748G Core 2) has Floating Point = No,
///     which the e200z210n3 hard-float error enforces.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/cores/MPC57xx%20e200zx%20Core%20Differences%20%5BAN4802%5D.pdf#page=3
///   STMicroelectronics:
///     RM0004, DocID13694 Rev 2, May 2015.
///     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf
///     Section 4.2, PDF p. 135, printed p. 135.
///     Some implementations do not support Book E floating-point
///     instructions or registers. The page does not name the
///     e200z210n3 or define the driver options.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Programmer's%20Reference%20Manual%20for%20Book%20E%20Processors%20%5BRM0004%5D.pdf#page=135
///
/// Applicability:
///   Clang driver, all PowerPC triples. The hard-float error
///   applies to e200z210n3 only; the CPU default applies to every
///   processor known to PPCTargetParser.
///
/// Errata:
///   NOT_ASSESSED
///
/// Reference Assessment:
///   SINGLE_NXP
///   Only the NXP page names the e200z210n3 as having no
///   floating point; the ST page states the general case only.
///
/// Verification:
///   This commit ran the comment-only check and did not run llvm-lit.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Configuration management of a Clang driver unit.
///   Review: Independent review not performed.
// [Req: IRS004]
// [Req: SRS083]

// Returns the ppc float abi for the e200 code generator.
// [Req: IRS004]
// [Req: SRS083]
ppc::FloatABI ppc::getPPCFloatABI(const Driver &D, const llvm::Triple &Triple,
                                  const ArgList &Args) {
  ppc::FloatABI ABI = ppc::FloatABI::Invalid;
  if (Arg *A =
          Args.getLastArg(options::OPT_msoft_float, options::OPT_mhard_float,
                          options::OPT_mfloat_abi_EQ)) {
    if (A->getOption().matches(options::OPT_msoft_float))
      ABI = ppc::FloatABI::Soft;
    else if (A->getOption().matches(options::OPT_mhard_float))
      ABI = ppc::FloatABI::Hard;
    else {
      ABI = llvm::StringSwitch<ppc::FloatABI>(A->getValue())
                .Case("soft", ppc::FloatABI::Soft)
                .Case("hard", ppc::FloatABI::Hard)
                .Default(ppc::FloatABI::Invalid);
      if (ABI == ppc::FloatABI::Invalid && !StringRef(A->getValue()).empty()) {
        D.Diag(clang::diag::err_drv_invalid_mfloat_abi) << A->getAsString(Args);
        ABI = ppc::FloatABI::Hard;
      }
    }
  }

  // If unspecified, choose the default based on the CPU. A core with no
  // floating-point unit at all, such as e200z1, is soft-float.
  if (ABI == ppc::FloatABI::Invalid) {
    std::optional<llvm::StringMap<bool>> CPUFeatures =
        llvm::PPC::getPPCDefaultTargetFeatures(Triple,
                                               getCPUName(D, Args, Triple));
    if (CPUFeatures && !CPUFeatures->lookup("hard-float"))
      ABI = ppc::FloatABI::Soft;
    else
      ABI = ppc::FloatABI::Hard;
  }

  // The e200z210n3 has no hardware floating-point unit (AN4802 Rev. 0,
  // Table 3). A request for one is an error.
  // [Req: SRS221]
  // [Req: IRS056]

  if (getCPUName(D, Args, Triple) == "e200z210n3" &&
      ABI == ppc::FloatABI::Hard) {
    std::string Which = "-mhard-float";
    if (Arg *A = Args.getLastArg(options::OPT_mfloat_abi_EQ))
      Which = A->getAsString(Args);
    D.Diag(diag::err_drv_argument_not_allowed_with)
        << Which << "-mcpu=e200z210n3";
  }

  return ABI;
}

/// Double Reference: hasPPCAbiArg.
/// Returns true when the last -mabi= option equals Value.
///
/// Requirements:
///   N/A - Driver option query. No reqs/ UID covers -mabi= matching.
///
/// References:
///   NXP/Freescale:
///     PPCEABI, PowerPC EABI 32-Bit Implementation, Version 1.0,
///     01/10/95 (Freescale Semiconductor; IBM co-contact).
///     e200_references/abi/PowerPC Embedded Application Binary Interface 32-Bit Implementation [PPCEABI].pdf
///     Foreword, PDF p. 4, printed p. iii.
///     Closest section: the EABI defines conventions for
///     interoperability of conforming software. The page does not
///     define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/abi/PowerPC%20Embedded%20Application%20Binary%20Interface%2032-Bit%20Implementation%20%5BPPCEABI%5D.pdf#page=4
///   STMicroelectronics:
///     RM0004, DocID13694 Rev 2, May 2015.
///     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf
///     Section 3.1 Register model overview, PDF p. 46, printed p. 46.
///     Closest section: GPR and FPR register files that an ABI
///     assigns. The page does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Programmer's%20Reference%20Manual%20for%20Book%20E%20Processors%20%5BRM0004%5D.pdf#page=46
///
/// Applicability:
///   Clang driver on the host, all PowerPC triples. No e200 core
///   is selected.
///
/// Errata:
///   NOT_ASSESSED
///
/// Reference Assessment:
///   N/A
///   Option string comparison; neither manufacturer defines it.
///
/// Verification:
///   This commit ran the comment-only check and did not run llvm-lit.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Configuration management of a Clang driver unit.
///   Review: Independent review not performed.
bool ppc::hasPPCAbiArg(const ArgList &Args, const char *Value) {
  Arg *A = Args.getLastArg(options::OPT_mabi_EQ);
  return A && (A->getValue() == StringRef(Value));
}
