//===---- PPCTargetParser.cpp - Parser for target features ------*- C++ -*-===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//
//
// This file implements a target parser to recognise hardware features
// for PPC CPUs.
//
//===----------------------------------------------------------------------===//

#include "llvm/TargetParser/PPCTargetParser.h"
#include "BasicSubtarget.h"
#include "llvm/ADT/StringSwitch.h"
#include "llvm/TargetParser/Host.h"

#define GET_SUBTARGETFEATURES_ENUM
#define GET_SUBTARGETFEATURES_KV
#include "llvm/TargetParser/PPCGenTargetFeatures.inc"

namespace llvm {
namespace PPC {

struct CPUInfo {
  StringLiteral Name;
  // FIXME: add the features field for this CPU.
};

constexpr CPUInfo PPCCPUInfo[] = {
#define PPC_CPU(Name, Linux_SUPPORT_METHOD, LinuxID, AIX_SUPPORT_METHOD,       \
                AIXID)                                                         \
  {Name},
#include "llvm/TargetParser/PPCTargetParser.def"
};

static const CPUInfo *getCPUInfoByName(StringRef CPU) {
  for (auto &C : PPCCPUInfo)
    if (C.Name == CPU)
      return &C;
  return nullptr;
}

// Records the e200 behavior covered by PPCTargetParser.
// [Req: IRS002]
// This function rewrites a few device and family spellings to one exact CPU name.
// AN4802 Table 3 prints distinct cores such as e200z420n3, e200z4201n3, and e200z4204n3.
// Each case comment below is not re-opened by this function header.
//
// Requirements:
//   MISSING - Derived architectural requirement
//   requires formal allocation.
//
// References:
//   Freescale:
//     e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
//     AN4802, Rev 0, 10/2013
//     Table 3, p. 4
//     PDF p. 4
//     Distinct e200z420 spellings
//
// Applicability:
//   Parser aliases. Classic PowerPC cases in this function are outside the e200 pass.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   IMPLEMENTATION_DERIVED
//
// Verification:
//   AN4802 page 4 was read. Individual alias pages were not re-opened here.
//   This header commit did not run llvm-lit.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Alias traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
StringRef normalizeCPUName(StringRef CPUName) {
  // Clang/LLVM does not actually support code generation
  // for the 405 CPU. However, there are uses of this CPU ID
  // in projects that previously used GCC and rely on Clang
  // accepting it. Clang has always ignored it and passed the
  // generic CPU ID to the back end.
  return StringSwitch<StringRef>(CPUName)
      .Cases({"common", "405"}, "generic")
      .Cases({"ppc440", "440fp"}, "440")
      .Cases({"630", "power3"}, "pwr3")
      .Case("G3", "g3")
      .Case("G4", "g4")
      .Case("G4+", "g4+")
      .Case("8548", "e500")
      // Adds the e200 behavior in normalizeCPUName.
      // The name mpc5744p tells the compiler to use the MPC5744P main File: e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 15
      // core. That core is the e200z4251n3. The lockstep checker is a File: e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 15
      // different core, and this name does not select it. File: e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 15
      // File: e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 15
      // Requirements: File: e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 15
      //   IRS002 File: e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 15
      // File: e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 15
      // References: File: e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 15
      //   NXP: File: e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 15
      //     e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf File: e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 15
      //     Document: MPC5744PRM File: e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 15
      //     Revision: Rev. 6 File: e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 15
      //     Date: 06/2016 File: e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 15
      //     Section: 14.1 Introduction File: e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 15
      //     Page: 355 File: e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 15
      //     PDF Page: 717 File: e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 15
      //     Main Core_0 uses an e200z4251n3 core. Checker Core_0s is an File: e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 15
      //     e200z424 core. The PDF cover is the Rev. 6.1, 10/2017 set. File: e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 15
      // File: e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 15
      // Applicability: File: e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 15
      //   Chip: MPC5744P File: e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 15
      //   Silicon: unavailable File: e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 15
      //   Core: e200z4251n3 (Main Core_0) File: e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 15
      //   Restrictions: This alias does not select Checker Core_0s File: e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 15
      //   (e200z424). The cited page does not name a silicon mask. File: e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 15
      // File: e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 15
      // Errata: File: e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 15
      //   UNAVAILABLE. No MPC5744P mask-set errata file is in File: e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 15
      //   e200_references/chips/. The manual addendum, MPC5744PRMAD File: e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 15
      //   Rev. 2, 10/2017, Table 1-1, printed p. 14, PDF p. 15, adds File: e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 15
      //   that the checker core can be disabled by the soc_conf DCF File: e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 15
      //   record. That note does not change the Main Core_0 identity. File: e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 15
      // File: e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 15
      // Reference Assessment: File: e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 15
      //   SINGLE_VERIFIED File: e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 15
      // File: e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 15
      // Verification: File: e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 15
      //   clang/test/Driver/ppc-mpc5744p-cpu.c checks this alias. File: e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 15
      //   This commit did not run that test. File: e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 15
      // File: e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 15
      // Functional Safety: File: e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 15
      //   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 15
      //   Evidence: Device-to-core configuration traceability. File: e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 15
      //   Review: AI-assisted reference check only. Independent human File: e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 15
      //   review is outstanding. File: e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf PDF p. 717, 15
      .Case("mpc5744p", "e200z4251n3")
      // The name mpc5743r selects the compiler model e200z425n3 for the File: e200_references/chips/MPC5743R Single-Core Initialization [AN5234].pdf PDF p. 8
      // MPC5743R. The note on disk names that device's Core 0 as an File: e200_references/chips/MPC5743R Single-Core Initialization [AN5234].pdf PDF p. 8
      // e200z425, and it does not print the n3 suffix. This name is not File: e200_references/chips/MPC5743R Single-Core Initialization [AN5234].pdf PDF p. 8
      // the MPC5744P core. File: e200_references/chips/MPC5743R Single-Core Initialization [AN5234].pdf PDF p. 8
      // File: e200_references/chips/MPC5743R Single-Core Initialization [AN5234].pdf PDF p. 8
      // Requirements: File: e200_references/chips/MPC5743R Single-Core Initialization [AN5234].pdf PDF p. 8
      //   IRS047 File: e200_references/chips/MPC5743R Single-Core Initialization [AN5234].pdf PDF p. 8
      //   SRS180 File: e200_references/chips/MPC5743R Single-Core Initialization [AN5234].pdf PDF p. 8
      // File: e200_references/chips/MPC5743R Single-Core Initialization [AN5234].pdf PDF p. 8
      // References: File: e200_references/chips/MPC5743R Single-Core Initialization [AN5234].pdf PDF p. 8
      //   NXP: File: e200_references/chips/MPC5743R Single-Core Initialization [AN5234].pdf PDF p. 8
      //     e200_references/chips/MPC5743R Single-Core Initialization [AN5234].pdf File: e200_references/chips/MPC5743R Single-Core Initialization [AN5234].pdf PDF p. 8
      //     Document: AN5234 File: e200_references/chips/MPC5743R Single-Core Initialization [AN5234].pdf PDF p. 8
      //     Revision: Rev. 2 File: e200_references/chips/MPC5743R Single-Core Initialization [AN5234].pdf PDF p. 8
      //     Date: May 2016 File: e200_references/chips/MPC5743R Single-Core Initialization [AN5234].pdf PDF p. 8
      //     Section: 2.3 MPC574xR cores File: e200_references/chips/MPC5743R Single-Core Initialization [AN5234].pdf PDF p. 8
      //     Page: 8 File: e200_references/chips/MPC5743R Single-Core Initialization [AN5234].pdf PDF p. 8
      //     PDF Page: 8 File: e200_references/chips/MPC5743R Single-Core Initialization [AN5234].pdf PDF p. 8
      //     Table 5. MPC5743R Core 0 is e200z425. Core C is e200z424. File: e200_references/chips/MPC5743R Single-Core Initialization [AN5234].pdf PDF p. 8
      //     Core 1 is e200z425 and is not for application code after boot. File: e200_references/chips/MPC5743R Single-Core Initialization [AN5234].pdf PDF p. 8
      //     The MPC5746R Reference Manual named in section 2 is not in File: e200_references/chips/MPC5743R Single-Core Initialization [AN5234].pdf PDF p. 8
      //     e200_references/chips/. File: e200_references/chips/MPC5743R Single-Core Initialization [AN5234].pdf PDF p. 8
      // File: e200_references/chips/MPC5743R Single-Core Initialization [AN5234].pdf PDF p. 8
      // Applicability: File: e200_references/chips/MPC5743R Single-Core Initialization [AN5234].pdf PDF p. 8
      //   Chip: MPC5743R File: e200_references/chips/MPC5743R Single-Core Initialization [AN5234].pdf PDF p. 8
      //   Silicon: unavailable File: e200_references/chips/MPC5743R Single-Core Initialization [AN5234].pdf PDF p. 8
      //   Core: e200z425 in Table 5. Compiler spelling e200z425n3. File: e200_references/chips/MPC5743R Single-Core Initialization [AN5234].pdf PDF p. 8
      //   Restrictions: The alias is one spelling. It does not select File: e200_references/chips/MPC5743R Single-Core Initialization [AN5234].pdf PDF p. 8
      //   the lockstep e200z424 or the MPC5744P e200z4251n3. Table 5 File: e200_references/chips/MPC5743R Single-Core Initialization [AN5234].pdf PDF p. 8
      //   does not print e200z425n3. File: e200_references/chips/MPC5743R Single-Core Initialization [AN5234].pdf PDF p. 8
      // File: e200_references/chips/MPC5743R Single-Core Initialization [AN5234].pdf PDF p. 8
      // Errata: File: e200_references/chips/MPC5743R Single-Core Initialization [AN5234].pdf PDF p. 8
      //   UNAVAILABLE. No MPC5743R mask-set errata file is in File: e200_references/chips/MPC5743R Single-Core Initialization [AN5234].pdf PDF p. 8
      //   e200_references/chips/. File: e200_references/chips/MPC5743R Single-Core Initialization [AN5234].pdf PDF p. 8
      // File: e200_references/chips/MPC5743R Single-Core Initialization [AN5234].pdf PDF p. 8
      // Reference Assessment: File: e200_references/chips/MPC5743R Single-Core Initialization [AN5234].pdf PDF p. 8
      //   SINGLE_PARTIAL File: e200_references/chips/MPC5743R Single-Core Initialization [AN5234].pdf PDF p. 8
      // File: e200_references/chips/MPC5743R Single-Core Initialization [AN5234].pdf PDF p. 8
      // Verification: File: e200_references/chips/MPC5743R Single-Core Initialization [AN5234].pdf PDF p. 8
      //   clang/test/Driver/ppc-e200z425n3.c checks this alias. File: e200_references/chips/MPC5743R Single-Core Initialization [AN5234].pdf PDF p. 8
      //   This commit did not run that test. File: e200_references/chips/MPC5743R Single-Core Initialization [AN5234].pdf PDF p. 8
      // File: e200_references/chips/MPC5743R Single-Core Initialization [AN5234].pdf PDF p. 8
      // Functional Safety: File: e200_references/chips/MPC5743R Single-Core Initialization [AN5234].pdf PDF p. 8
      //   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/chips/MPC5743R Single-Core Initialization [AN5234].pdf PDF p. 8
      //   Evidence: Device-to-core configuration traceability. File: e200_references/chips/MPC5743R Single-Core Initialization [AN5234].pdf PDF p. 8
      //   Review: AI-assisted reference check only. Independent human File: e200_references/chips/MPC5743R Single-Core Initialization [AN5234].pdf PDF p. 8
      //   review is outstanding. File: e200_references/chips/MPC5743R Single-Core Initialization [AN5234].pdf PDF p. 8
      // Records the e200 behavior covered by PPCTargetParser.
      // [Req: IRS047]
      // [Req: SRS180]

      // The name s32r372 selects the compiler model e200z7260n3. The File: none. No architecture PDF defines this object.
      // [Req: IRS047]
      // [Req: SRS180]
      .Case("mpc5743r", "e200z425n3")
      // The name mpc5566 selects the compiler model e200z6vle. The manual File: e200_references/chips/MPC5566 Microcontroller Reference Manual [MPC5566RM].pdf PDF p. 68, 21
      // says this chip's core is an e200z6 and that VLE is present. File: e200_references/chips/MPC5566 Microcontroller Reference Manual [MPC5566RM].pdf PDF p. 68, 21
      // e200z6vle is the compiler name for that pair. File: e200_references/chips/MPC5566 Microcontroller Reference Manual [MPC5566RM].pdf PDF p. 68, 21
      // File: e200_references/chips/MPC5566 Microcontroller Reference Manual [MPC5566RM].pdf PDF p. 68, 21
      // Requirements: File: e200_references/chips/MPC5566 Microcontroller Reference Manual [MPC5566RM].pdf PDF p. 68, 21
      //   MISSING - Derived device-specific requirement requires formal File: e200_references/chips/MPC5566 Microcontroller Reference Manual [MPC5566RM].pdf PDF p. 68, 21
      //   allocation. File: e200_references/chips/MPC5566 Microcontroller Reference Manual [MPC5566RM].pdf PDF p. 68, 21
      // File: e200_references/chips/MPC5566 Microcontroller Reference Manual [MPC5566RM].pdf PDF p. 68, 21
      // References: File: e200_references/chips/MPC5566 Microcontroller Reference Manual [MPC5566RM].pdf PDF p. 68, 21
      //   NXP: File: e200_references/chips/MPC5566 Microcontroller Reference Manual [MPC5566RM].pdf PDF p. 68, 21
      //     e200_references/chips/MPC5566 Microcontroller Reference Manual [MPC5566RM].pdf File: e200_references/chips/MPC5566 Microcontroller Reference Manual [MPC5566RM].pdf PDF p. 68, 21
      //     Document: MPC5566RM File: e200_references/chips/MPC5566 Microcontroller Reference Manual [MPC5566RM].pdf PDF p. 68, 21
      //     Revision: Rev. 2 File: e200_references/chips/MPC5566 Microcontroller Reference Manual [MPC5566RM].pdf PDF p. 68, 21
      //     Date: 05/2012 on the file cover. The cited page does not File: e200_references/chips/MPC5566 Microcontroller Reference Manual [MPC5566RM].pdf PDF p. 68, 21
      //     repeat a date. File: e200_references/chips/MPC5566 Microcontroller Reference Manual [MPC5566RM].pdf PDF p. 68, 21
      //     Section: Table 1-1, MPC5554 and MPC5566 Comparison File: e200_references/chips/MPC5566 Microcontroller Reference Manual [MPC5566RM].pdf PDF p. 68, 21
      //     Page: 1-11 File: e200_references/chips/MPC5566 Microcontroller Reference Manual [MPC5566RM].pdf PDF p. 68, 21
      //     PDF Page: 68 File: e200_references/chips/MPC5566 Microcontroller Reference Manual [MPC5566RM].pdf PDF p. 68, 21
      //     PowerPC core e200z6. Variable Length Encoding (VLE) is Y. File: e200_references/chips/MPC5566 Microcontroller Reference Manual [MPC5566RM].pdf PDF p. 68, 21
      //     Original publisher: Freescale Semiconductor. The file cover File: e200_references/chips/MPC5566 Microcontroller Reference Manual [MPC5566RM].pdf PDF p. 68, 21
      //     is the Rev. 2.1, 05/2012 set. File: e200_references/chips/MPC5566 Microcontroller Reference Manual [MPC5566RM].pdf PDF p. 68, 21
      // File: e200_references/chips/MPC5566 Microcontroller Reference Manual [MPC5566RM].pdf PDF p. 68, 21
      // Applicability: File: e200_references/chips/MPC5566 Microcontroller Reference Manual [MPC5566RM].pdf PDF p. 68, 21
      //   Chip: MPC5566 File: e200_references/chips/MPC5566 Microcontroller Reference Manual [MPC5566RM].pdf PDF p. 68, 21
      //   Silicon: unavailable File: e200_references/chips/MPC5566 Microcontroller Reference Manual [MPC5566RM].pdf PDF p. 68, 21
      //   Core: e200z6 with VLE. Compiler spelling e200z6vle. File: e200_references/chips/MPC5566 Microcontroller Reference Manual [MPC5566RM].pdf PDF p. 68, 21
      //   Restrictions: Table 1-1 does not print the spelling e200z6vle. File: e200_references/chips/MPC5566 Microcontroller Reference Manual [MPC5566RM].pdf PDF p. 68, 21
      //   This alias is not the e200z6 model used where VLE is absent. File: e200_references/chips/MPC5566 Microcontroller Reference Manual [MPC5566RM].pdf PDF p. 68, 21
      // File: e200_references/chips/MPC5566 Microcontroller Reference Manual [MPC5566RM].pdf PDF p. 68, 21
      // Errata: File: e200_references/chips/MPC5566 Microcontroller Reference Manual [MPC5566RM].pdf PDF p. 68, 21
      //   APPLICABLE to mask REV0. chips/MPC5566 Rev 0 Chip Errata File: e200_references/chips/MPC5566 Microcontroller Reference Manual [MPC5566RM].pdf PDF p. 68, 21
      //   [MPC5566_REV0].pdf, document MPC5566_REV0, Rev. 30 APR 2013. File: e200_references/chips/MPC5566 Microcontroller Reference Manual [MPC5566RM].pdf PDF p. 68, 21
      //   e2044, printed p. 21, PDF p. 21: the core was renamed from File: e200_references/chips/MPC5566 Microcontroller Reference Manual [MPC5566RM].pdf PDF p. 68, 21
      //   e500z6 to e200z6. e1581, printed pp. 22-23, PDF pp. 22-23: File: e200_references/chips/MPC5566 Microcontroller Reference Manual [MPC5566RM].pdf PDF p. 68, 21
      //   VLE was added to the e200z6 core. Both agree with Table 1-1. File: e200_references/chips/MPC5566 Microcontroller Reference Manual [MPC5566RM].pdf PDF p. 68, 21
      //   No errata file for another mask is in e200_references/chips/. File: e200_references/chips/MPC5566 Microcontroller Reference Manual [MPC5566RM].pdf PDF p. 68, 21
      // File: e200_references/chips/MPC5566 Microcontroller Reference Manual [MPC5566RM].pdf PDF p. 68, 21
      // Reference Assessment: File: e200_references/chips/MPC5566 Microcontroller Reference Manual [MPC5566RM].pdf PDF p. 68, 21
      //   SINGLE_VERIFIED File: e200_references/chips/MPC5566 Microcontroller Reference Manual [MPC5566RM].pdf PDF p. 68, 21
      // File: e200_references/chips/MPC5566 Microcontroller Reference Manual [MPC5566RM].pdf PDF p. 68, 21
      // Verification: File: e200_references/chips/MPC5566 Microcontroller Reference Manual [MPC5566RM].pdf PDF p. 68, 21
      //   clang/test/Driver/ppc-mpc5566-cpu.c checks this alias. File: e200_references/chips/MPC5566 Microcontroller Reference Manual [MPC5566RM].pdf PDF p. 68, 21
      //   This commit did not run that test. File: e200_references/chips/MPC5566 Microcontroller Reference Manual [MPC5566RM].pdf PDF p. 68, 21
      // File: e200_references/chips/MPC5566 Microcontroller Reference Manual [MPC5566RM].pdf PDF p. 68, 21
      // Functional Safety: File: e200_references/chips/MPC5566 Microcontroller Reference Manual [MPC5566RM].pdf PDF p. 68, 21
      //   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/chips/MPC5566 Microcontroller Reference Manual [MPC5566RM].pdf PDF p. 68, 21
      //   Evidence: Device-to-core configuration traceability. File: e200_references/chips/MPC5566 Microcontroller Reference Manual [MPC5566RM].pdf PDF p. 68, 21
      //   Review: AI-assisted reference check only. Independent human File: e200_references/chips/MPC5566 Microcontroller Reference Manual [MPC5566RM].pdf PDF p. 68, 21
      //   review is outstanding. File: e200_references/chips/MPC5566 Microcontroller Reference Manual [MPC5566RM].pdf PDF p. 68, 21
      .Case("mpc5566", "e200z6vle")
      // The name mpc5674f selects the compiler model e200z760. The File: e200_references/chips/MPC5674F Microcontroller Reference Manual Rev 7 [MPC5674FRM].pdf PDF p. 48, 413
      // manual's overview calls the core an e200z7. A later table points File: e200_references/chips/MPC5674F Microcontroller Reference Manual Rev 7 [MPC5674FRM].pdf PDF p. 48, 413
      // at the e200z760n3 reference manual for this chip, and it does not File: e200_references/chips/MPC5674F Microcontroller Reference Manual Rev 7 [MPC5674FRM].pdf PDF p. 48, 413
      // print the spelling e200z760. File: e200_references/chips/MPC5674F Microcontroller Reference Manual Rev 7 [MPC5674FRM].pdf PDF p. 48, 413
      // File: e200_references/chips/MPC5674F Microcontroller Reference Manual Rev 7 [MPC5674FRM].pdf PDF p. 48, 413
      // Requirements: File: e200_references/chips/MPC5674F Microcontroller Reference Manual Rev 7 [MPC5674FRM].pdf PDF p. 48, 413
      //   MISSING - Derived device-specific requirement requires formal File: e200_references/chips/MPC5674F Microcontroller Reference Manual Rev 7 [MPC5674FRM].pdf PDF p. 48, 413
      //   allocation. File: e200_references/chips/MPC5674F Microcontroller Reference Manual Rev 7 [MPC5674FRM].pdf PDF p. 48, 413
      // File: e200_references/chips/MPC5674F Microcontroller Reference Manual Rev 7 [MPC5674FRM].pdf PDF p. 48, 413
      // References: File: e200_references/chips/MPC5674F Microcontroller Reference Manual Rev 7 [MPC5674FRM].pdf PDF p. 48, 413
      //   NXP: File: e200_references/chips/MPC5674F Microcontroller Reference Manual Rev 7 [MPC5674FRM].pdf PDF p. 48, 413
      //     e200_references/chips/MPC5674F Microcontroller Reference Manual Rev 7 [MPC5674FRM].pdf File: e200_references/chips/MPC5674F Microcontroller Reference Manual Rev 7 [MPC5674FRM].pdf PDF p. 48, 413
      //     Document: MPC5674FRM File: e200_references/chips/MPC5674F Microcontroller Reference Manual Rev 7 [MPC5674FRM].pdf PDF p. 48, 413
      //     Revision: Rev. 7 File: e200_references/chips/MPC5674F Microcontroller Reference Manual Rev 7 [MPC5674FRM].pdf PDF p. 48, 413
      //     Date: Feb 2015 File: e200_references/chips/MPC5674F Microcontroller Reference Manual Rev 7 [MPC5674FRM].pdf PDF p. 48, 413
      //     Section: Chapter 1 Device Overview, before section 1.1 File: e200_references/chips/MPC5674F Microcontroller Reference Manual Rev 7 [MPC5674FRM].pdf PDF p. 48, 413
      //     Page: 1-1 File: e200_references/chips/MPC5674F Microcontroller Reference Manual Rev 7 [MPC5674FRM].pdf PDF p. 48, 413
      //     PDF Page: 48 File: e200_references/chips/MPC5674F Microcontroller Reference Manual Rev 7 [MPC5674FRM].pdf PDF p. 48, 413
      //     The e200z7 core of the MPC5674F. Original publisher: File: e200_references/chips/MPC5674F Microcontroller Reference Manual Rev 7 [MPC5674FRM].pdf PDF p. 48, 413
      //     Freescale Semiconductor. File: e200_references/chips/MPC5674F Microcontroller Reference Manual Rev 7 [MPC5674FRM].pdf PDF p. 48, 413
      //     Section: 12.4.5.3 MMU Assist Registers, Table 12-7 File: e200_references/chips/MPC5674F Microcontroller Reference Manual Rev 7 [MPC5674FRM].pdf PDF p. 48, 413
      //     Page: 12-16 File: e200_references/chips/MPC5674F Microcontroller Reference Manual Rev 7 [MPC5674FRM].pdf PDF p. 48, 413
      //     PDF Page: 413 File: e200_references/chips/MPC5674F Microcontroller Reference Manual Rev 7 [MPC5674FRM].pdf PDF p. 48, 413
      //     The IPROT note cites the e200z760n3 reference manual. File: e200_references/chips/MPC5674F Microcontroller Reference Manual Rev 7 [MPC5674FRM].pdf PDF p. 48, 413
      // File: e200_references/chips/MPC5674F Microcontroller Reference Manual Rev 7 [MPC5674FRM].pdf PDF p. 48, 413
      // Applicability: File: e200_references/chips/MPC5674F Microcontroller Reference Manual Rev 7 [MPC5674FRM].pdf PDF p. 48, 413
      //   Chip: MPC5674F File: e200_references/chips/MPC5674F Microcontroller Reference Manual Rev 7 [MPC5674FRM].pdf PDF p. 48, 413
      //   Silicon: unavailable File: e200_references/chips/MPC5674F Microcontroller Reference Manual Rev 7 [MPC5674FRM].pdf PDF p. 48, 413
      //   Core: overview says e200z7. Table 12-7 cites e200z760n3. File: e200_references/chips/MPC5674F Microcontroller Reference Manual Rev 7 [MPC5674FRM].pdf PDF p. 48, 413
      //   Compiler spelling e200z760. File: e200_references/chips/MPC5674F Microcontroller Reference Manual Rev 7 [MPC5674FRM].pdf PDF p. 48, 413
      //   Restrictions: The manual does not print e200z760 without n3. File: e200_references/chips/MPC5674F Microcontroller Reference Manual Rev 7 [MPC5674FRM].pdf PDF p. 48, 413
      //   The title page also names MPC5673F. This alias is only mpc5674f. File: e200_references/chips/MPC5674F Microcontroller Reference Manual Rev 7 [MPC5674FRM].pdf PDF p. 48, 413
      // File: e200_references/chips/MPC5674F Microcontroller Reference Manual Rev 7 [MPC5674FRM].pdf PDF p. 48, 413
      // Errata: File: e200_references/chips/MPC5674F Microcontroller Reference Manual Rev 7 [MPC5674FRM].pdf PDF p. 48, 413
      //   UNAVAILABLE. No MPC5674F mask-set errata file is in File: e200_references/chips/MPC5674F Microcontroller Reference Manual Rev 7 [MPC5674FRM].pdf PDF p. 48, 413
      //   e200_references/chips/. File: e200_references/chips/MPC5674F Microcontroller Reference Manual Rev 7 [MPC5674FRM].pdf PDF p. 48, 413
      // File: e200_references/chips/MPC5674F Microcontroller Reference Manual Rev 7 [MPC5674FRM].pdf PDF p. 48, 413
      // Reference Assessment: File: e200_references/chips/MPC5674F Microcontroller Reference Manual Rev 7 [MPC5674FRM].pdf PDF p. 48, 413
      //   SINGLE_PARTIAL File: e200_references/chips/MPC5674F Microcontroller Reference Manual Rev 7 [MPC5674FRM].pdf PDF p. 48, 413
      // File: e200_references/chips/MPC5674F Microcontroller Reference Manual Rev 7 [MPC5674FRM].pdf PDF p. 48, 413
      // Verification: File: e200_references/chips/MPC5674F Microcontroller Reference Manual Rev 7 [MPC5674FRM].pdf PDF p. 48, 413
      //   clang/test/Driver/ppc-mpc5566-cpu.c also checks this alias. File: e200_references/chips/MPC5674F Microcontroller Reference Manual Rev 7 [MPC5674FRM].pdf PDF p. 48, 413
      //   This commit did not run that test. File: e200_references/chips/MPC5674F Microcontroller Reference Manual Rev 7 [MPC5674FRM].pdf PDF p. 48, 413
      // File: e200_references/chips/MPC5674F Microcontroller Reference Manual Rev 7 [MPC5674FRM].pdf PDF p. 48, 413
      // Functional Safety: File: e200_references/chips/MPC5674F Microcontroller Reference Manual Rev 7 [MPC5674FRM].pdf PDF p. 48, 413
      //   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/chips/MPC5674F Microcontroller Reference Manual Rev 7 [MPC5674FRM].pdf PDF p. 48, 413
      //   Evidence: Device-to-core configuration traceability. File: e200_references/chips/MPC5674F Microcontroller Reference Manual Rev 7 [MPC5674FRM].pdf PDF p. 48, 413
      //   Review: AI-assisted reference check only. Independent human File: e200_references/chips/MPC5674F Microcontroller Reference Manual Rev 7 [MPC5674FRM].pdf PDF p. 48, 413
      //   review is outstanding. File: e200_references/chips/MPC5674F Microcontroller Reference Manual Rev 7 [MPC5674FRM].pdf PDF p. 48, 413
      .Case("mpc5674f", "e200z760")
      // The name mpc5553 selects the compiler model e200z6. The family File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      // table says this chip's core is an e200z6 and that variable-length File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      // instructions are not supported. That is why this name does not File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      // select the VLE model used for the MPC5566. File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      // File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      // Requirements: File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //   MISSING - Derived device-specific requirement requires formal File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //   allocation. File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      // File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      // References: File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //   NXP: File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //     e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //     Document: MPC5553_MPC5554_RM File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //     Revision: Rev. 5 File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //     Date: 03/2012 on the file cover. The cited page does not File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //     repeat a date. File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //     Section: 1.4 MPC5500 Family Comparison, Table 1-1 File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //     Page: 1-12 File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //     PDF Page: 33 File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //     MPC5553 core is e200z6. Variable Length Instruction Support File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //     is No. Original publisher: Freescale Semiconductor. The file File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //     cover is the Rev. 5.1, 03/2012 set. File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //     Section: 1.5.1 e200z6 Core Overview File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //     Page: 1-13 File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //     PDF Page: 34 File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //     The MPC5553 and MPC5554 use the e200z6 core. File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      // File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      // Applicability: File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //   Chip: MPC5553 File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //   Silicon: unavailable File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //   Core: e200z6 File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //   Restrictions: Table 1-1 says variable-length instruction File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //   support is No. This alias is not e200z6vle. File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      // File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      // Errata: File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //   UNAVAILABLE. No MPC5553 mask-set errata file is in File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //   e200_references/chips/. PDF pages 1-32 of this manual, which File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //   hold the bound addendum, do not change Table 1-1 or the File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //   e200z6 core name. File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      // File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      // Reference Assessment: File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //   SINGLE_VERIFIED File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      // File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      // Verification: File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //   clang/test/Driver/ppc-e200-silicon-aliases.c checks this alias. File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //   This commit did not run that test. File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      // File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      // Functional Safety: File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //   Evidence: Device-to-core configuration traceability. File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //   Review: AI-assisted reference check only. Independent human File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //   review is outstanding. File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      .Case("mpc5553", "e200z6")
      // The name mpc5554 selects the compiler model e200z6. The same File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      // family table gives this chip an e200z6 core and no variable-length File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      // instructions. This name does not select the VLE model. File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      // File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      // Requirements: File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //   MISSING - Derived device-specific requirement requires formal File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //   allocation. File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      // File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      // References: File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //   NXP: File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //     e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //     Document: MPC5553_MPC5554_RM File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //     Revision: Rev. 5 File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //     Date: 03/2012 on the file cover. The cited page does not File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //     repeat a date. File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //     Section: 1.4 MPC5500 Family Comparison, Table 1-1 File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //     Page: 1-12 File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //     PDF Page: 33 File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //     MPC5554 core is e200z6. Variable Length Instruction Support File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //     is No. Original publisher: Freescale Semiconductor. The file File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //     cover is the Rev. 5.1, 03/2012 set. File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //     Section: 1.5.1 e200z6 Core Overview File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //     Page: 1-13 File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //     PDF Page: 34 File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //     The MPC5553 and MPC5554 use the e200z6 core. File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      // File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      // Applicability: File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //   Chip: MPC5554 File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //   Silicon: unavailable File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //   Core: e200z6 File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //   Restrictions: Table 1-1 says variable-length instruction File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //   support is No for MPC5554. This alias is not e200z6vle. File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      // File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      // Errata: File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //   UNAVAILABLE. No MPC5554 mask-set errata file is in File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //   e200_references/chips/. PDF pages 1-32 of this manual, which File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //   hold the bound addendum, do not change Table 1-1 or the File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //   e200z6 core name. File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      // File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      // Reference Assessment: File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //   SINGLE_VERIFIED File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      // File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      // Verification: File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //   clang/test/Driver/ppc-e200-silicon-aliases.c checks this alias. File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //   This commit did not run that test. File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      // File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      // Functional Safety: File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //   Evidence: Device-to-core configuration traceability. File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //   Review: AI-assisted reference check only. Independent human File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      //   review is outstanding. File: e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf PDF p. 33, 34
      .Case("mpc5554", "e200z6")
      // The name mpc5607b selects the compiler model e200z0h. The family File: e200_references/chips/MPC5607B Microcontroller Reference Manual [MPC5607BRM].pdf PDF p. 44
      // table lists that core for the MPC5607B. The same page says this host File: e200_references/chips/MPC5607B Microcontroller Reference Manual [MPC5607BRM].pdf PDF p. 44
      // core implements only variable-length instructions. File: e200_references/chips/MPC5607B Microcontroller Reference Manual [MPC5607BRM].pdf PDF p. 44
      // File: e200_references/chips/MPC5607B Microcontroller Reference Manual [MPC5607BRM].pdf PDF p. 44
      // Requirements: File: e200_references/chips/MPC5607B Microcontroller Reference Manual [MPC5607BRM].pdf PDF p. 44
      //   MISSING - Derived device-specific requirement requires formal File: e200_references/chips/MPC5607B Microcontroller Reference Manual [MPC5607BRM].pdf PDF p. 44
      //   allocation. File: e200_references/chips/MPC5607B Microcontroller Reference Manual [MPC5607BRM].pdf PDF p. 44
      // File: e200_references/chips/MPC5607B Microcontroller Reference Manual [MPC5607BRM].pdf PDF p. 44
      // References: File: e200_references/chips/MPC5607B Microcontroller Reference Manual [MPC5607BRM].pdf PDF p. 44
      //   NXP: File: e200_references/chips/MPC5607B Microcontroller Reference Manual [MPC5607BRM].pdf PDF p. 44
      //     e200_references/chips/MPC5607B Microcontroller Reference Manual [MPC5607BRM].pdf File: e200_references/chips/MPC5607B Microcontroller Reference Manual [MPC5607BRM].pdf PDF p. 44
      //     Document: MPC5607BRM File: e200_references/chips/MPC5607B Microcontroller Reference Manual [MPC5607BRM].pdf PDF p. 44
      //     Revision: Rev. 7.1 File: e200_references/chips/MPC5607B Microcontroller Reference Manual [MPC5607BRM].pdf PDF p. 44
      //     Date: 05/2012 on the file cover. The cited page does not File: e200_references/chips/MPC5607B Microcontroller Reference Manual [MPC5607BRM].pdf PDF p. 44
      //     repeat a date. File: e200_references/chips/MPC5607B Microcontroller Reference Manual [MPC5607BRM].pdf PDF p. 44
      //     Section: 2.2 MPC5607B device comparison, Table 2-1 File: e200_references/chips/MPC5607B Microcontroller Reference Manual [MPC5607BRM].pdf PDF p. 44
      //     Page: 33 File: e200_references/chips/MPC5607B Microcontroller Reference Manual [MPC5607BRM].pdf PDF p. 44
      //     PDF Page: 44 File: e200_references/chips/MPC5607B Microcontroller Reference Manual [MPC5607BRM].pdf PDF p. 44
      //     CPU row is e200z0h. Section 2.1 on the same page says the File: e200_references/chips/MPC5607B Microcontroller Reference Manual [MPC5607BRM].pdf PDF p. 44
      //     host core only implements the VLE APU. Original publisher: File: e200_references/chips/MPC5607B Microcontroller Reference Manual [MPC5607BRM].pdf PDF p. 44
      //     Freescale Semiconductor. The file cover is the Rev. 7.2, File: e200_references/chips/MPC5607B Microcontroller Reference Manual [MPC5607BRM].pdf PDF p. 44
      //     05/2012 set. File: e200_references/chips/MPC5607B Microcontroller Reference Manual [MPC5607BRM].pdf PDF p. 44
      // File: e200_references/chips/MPC5607B Microcontroller Reference Manual [MPC5607BRM].pdf PDF p. 44
      // Applicability: File: e200_references/chips/MPC5607B Microcontroller Reference Manual [MPC5607BRM].pdf PDF p. 44
      //   Chip: MPC5607B File: e200_references/chips/MPC5607B Microcontroller Reference Manual [MPC5607BRM].pdf PDF p. 44
      //   Silicon: unavailable File: e200_references/chips/MPC5607B Microcontroller Reference Manual [MPC5607BRM].pdf PDF p. 44
      //   Core: e200z0h File: e200_references/chips/MPC5607B Microcontroller Reference Manual [MPC5607BRM].pdf PDF p. 44
      //   Restrictions: Table 2-1 also lists e200z0h for MPC5605B and File: e200_references/chips/MPC5607B Microcontroller Reference Manual [MPC5607BRM].pdf PDF p. 44
      //   MPC5606B. This alias is only mpc5607b. The cited page does not File: e200_references/chips/MPC5607B Microcontroller Reference Manual [MPC5607BRM].pdf PDF p. 44
      //   name a silicon mask. File: e200_references/chips/MPC5607B Microcontroller Reference Manual [MPC5607BRM].pdf PDF p. 44
      // File: e200_references/chips/MPC5607B Microcontroller Reference Manual [MPC5607BRM].pdf PDF p. 44
      // Errata: File: e200_references/chips/MPC5607B Microcontroller Reference Manual [MPC5607BRM].pdf PDF p. 44
      //   UNAVAILABLE. No MPC5607B mask-set errata file is in File: e200_references/chips/MPC5607B Microcontroller Reference Manual [MPC5607BRM].pdf PDF p. 44
      //   e200_references/chips/. The bound addendum, MPC5607BRMAD File: e200_references/chips/MPC5607B Microcontroller Reference Manual [MPC5607BRM].pdf PDF p. 44
      //   Rev. 1, 05/2012, does not change the Table 2-1 CPU row. File: e200_references/chips/MPC5607B Microcontroller Reference Manual [MPC5607BRM].pdf PDF p. 44
      // File: e200_references/chips/MPC5607B Microcontroller Reference Manual [MPC5607BRM].pdf PDF p. 44
      // Reference Assessment: File: e200_references/chips/MPC5607B Microcontroller Reference Manual [MPC5607BRM].pdf PDF p. 44
      //   SINGLE_VERIFIED File: e200_references/chips/MPC5607B Microcontroller Reference Manual [MPC5607BRM].pdf PDF p. 44
      // File: e200_references/chips/MPC5607B Microcontroller Reference Manual [MPC5607BRM].pdf PDF p. 44
      // Verification: File: e200_references/chips/MPC5607B Microcontroller Reference Manual [MPC5607BRM].pdf PDF p. 44
      //   clang/test/Driver/ppc-e200-silicon-aliases.c checks this alias. File: e200_references/chips/MPC5607B Microcontroller Reference Manual [MPC5607BRM].pdf PDF p. 44
      //   This commit did not run that test. File: e200_references/chips/MPC5607B Microcontroller Reference Manual [MPC5607BRM].pdf PDF p. 44
      // File: e200_references/chips/MPC5607B Microcontroller Reference Manual [MPC5607BRM].pdf PDF p. 44
      // Functional Safety: File: e200_references/chips/MPC5607B Microcontroller Reference Manual [MPC5607BRM].pdf PDF p. 44
      //   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/chips/MPC5607B Microcontroller Reference Manual [MPC5607BRM].pdf PDF p. 44
      //   Evidence: Device-to-core configuration traceability. File: e200_references/chips/MPC5607B Microcontroller Reference Manual [MPC5607BRM].pdf PDF p. 44
      //   Review: AI-assisted reference check only. Independent human File: e200_references/chips/MPC5607B Microcontroller Reference Manual [MPC5607BRM].pdf PDF p. 44
      //   review is outstanding. File: e200_references/chips/MPC5607B Microcontroller Reference Manual [MPC5607BRM].pdf PDF p. 44
      .Case("mpc5607b", "e200z0h")
      // The name spc560b50 selects the compiler model e200z0h. ST's File: e200_references/chips/SPC560B40x SPC560B50x SPC560C40x SPC560C50x Reference Manual [RM0017].pdf PDF p. 47, 260
      // device table lists that core for the SPC560B50 parts. The compiler File: e200_references/chips/SPC560B40x SPC560B50x SPC560C40x SPC560C50x Reference Manual [RM0017].pdf PDF p. 47, 260
      // uses the same spelling it uses for the MPC5607B, and this note File: e200_references/chips/SPC560B40x SPC560B50x SPC560C40x SPC560C50x Reference Manual [RM0017].pdf PDF p. 47, 260
      // uses only the ST manual. File: e200_references/chips/SPC560B40x SPC560B50x SPC560C40x SPC560C50x Reference Manual [RM0017].pdf PDF p. 47, 260
      // File: e200_references/chips/SPC560B40x SPC560B50x SPC560C40x SPC560C50x Reference Manual [RM0017].pdf PDF p. 47, 260
      // Requirements: File: e200_references/chips/SPC560B40x SPC560B50x SPC560C40x SPC560C50x Reference Manual [RM0017].pdf PDF p. 47, 260
      //   MISSING - Derived device-specific requirement requires formal File: e200_references/chips/SPC560B40x SPC560B50x SPC560C40x SPC560C50x Reference Manual [RM0017].pdf PDF p. 47, 260
      //   allocation. File: e200_references/chips/SPC560B40x SPC560B50x SPC560C40x SPC560C50x Reference Manual [RM0017].pdf PDF p. 47, 260
      // File: e200_references/chips/SPC560B40x SPC560B50x SPC560C40x SPC560C50x Reference Manual [RM0017].pdf PDF p. 47, 260
      // References: File: e200_references/chips/SPC560B40x SPC560B50x SPC560C40x SPC560C50x Reference Manual [RM0017].pdf PDF p. 47, 260
      //   STMicroelectronics: File: e200_references/chips/SPC560B40x SPC560B50x SPC560C40x SPC560C50x Reference Manual [RM0017].pdf PDF p. 47, 260
      //     e200_references/chips/SPC560B40x SPC560B50x SPC560C40x SPC560C50x Reference Manual [RM0017].pdf File: e200_references/chips/SPC560B40x SPC560B50x SPC560C40x SPC560C50x Reference Manual [RM0017].pdf PDF p. 47, 260
      //     Document: RM0017 File: e200_references/chips/SPC560B40x SPC560B50x SPC560C40x SPC560C50x Reference Manual [RM0017].pdf PDF p. 47, 260
      //     Revision: DocID14629 Rev 9 File: e200_references/chips/SPC560B40x SPC560B50x SPC560C40x SPC560C50x Reference Manual [RM0017].pdf PDF p. 47, 260
      //     Date: July 2015 File: e200_references/chips/SPC560B40x SPC560B50x SPC560C40x SPC560C50x Reference Manual [RM0017].pdf PDF p. 47, 260
      //     Section: Table 5, SPC560Bx and SPC560Cx device comparison File: e200_references/chips/SPC560B40x SPC560B50x SPC560C40x SPC560C50x Reference Manual [RM0017].pdf PDF p. 47, 260
      //     Page: 47/888 File: e200_references/chips/SPC560B40x SPC560B50x SPC560C40x SPC560C50x Reference Manual [RM0017].pdf PDF p. 47, 260
      //     PDF Page: 47 File: e200_references/chips/SPC560B40x SPC560B50x SPC560C40x SPC560C50x Reference Manual [RM0017].pdf PDF p. 47, 260
      //     The CPU row is e200z0h, including SPC560B50L1, SPC560B50L3, File: e200_references/chips/SPC560B40x SPC560B50x SPC560C40x SPC560C50x Reference Manual [RM0017].pdf PDF p. 47, 260
      //     SPC560B50L5, and SPC560B50B2. File: e200_references/chips/SPC560B40x SPC560B50x SPC560C40x SPC560C50x Reference Manual [RM0017].pdf PDF p. 47, 260
      //     Section: 15 e200z0h Core description File: e200_references/chips/SPC560B40x SPC560B50x SPC560C40x SPC560C50x Reference Manual [RM0017].pdf PDF p. 47, 260
      //     Page: 260/888 File: e200_references/chips/SPC560B40x SPC560B50x SPC560C40x SPC560C50x Reference Manual [RM0017].pdf PDF p. 47, 260
      //     PDF Page: 260 File: e200_references/chips/SPC560B40x SPC560B50x SPC560C40x SPC560C50x Reference Manual [RM0017].pdf PDF p. 47, 260
      //     The e200z0h core is a VLE-only design. File: e200_references/chips/SPC560B40x SPC560B50x SPC560C40x SPC560C50x Reference Manual [RM0017].pdf PDF p. 47, 260
      // File: e200_references/chips/SPC560B40x SPC560B50x SPC560C40x SPC560C50x Reference Manual [RM0017].pdf PDF p. 47, 260
      // Applicability: File: e200_references/chips/SPC560B40x SPC560B50x SPC560C40x SPC560C50x Reference Manual [RM0017].pdf PDF p. 47, 260
      //   Chip: SPC560B50 File: e200_references/chips/SPC560B40x SPC560B50x SPC560C40x SPC560C50x Reference Manual [RM0017].pdf PDF p. 47, 260
      //   Silicon: unavailable File: e200_references/chips/SPC560B40x SPC560B50x SPC560C40x SPC560C50x Reference Manual [RM0017].pdf PDF p. 47, 260
      //   Core: e200z0h File: e200_references/chips/SPC560B40x SPC560B50x SPC560C40x SPC560C50x Reference Manual [RM0017].pdf PDF p. 47, 260
      //   Restrictions: Table 5 uses one CPU row for the SPC560B40, File: e200_references/chips/SPC560B40x SPC560B50x SPC560C40x SPC560C50x Reference Manual [RM0017].pdf PDF p. 47, 260
      //   SPC560B50, and SPC560C40/C50 columns. This alias is only File: e200_references/chips/SPC560B40x SPC560B50x SPC560C40x SPC560C50x Reference Manual [RM0017].pdf PDF p. 47, 260
      //   spc560b50. The NXP MPC5607B manual is not evidence for this File: e200_references/chips/SPC560B40x SPC560B50x SPC560C40x SPC560C50x Reference Manual [RM0017].pdf PDF p. 47, 260
      //   chip. The cited pages do not name a silicon mask. File: e200_references/chips/SPC560B40x SPC560B50x SPC560C40x SPC560C50x Reference Manual [RM0017].pdf PDF p. 47, 260
      // File: e200_references/chips/SPC560B40x SPC560B50x SPC560C40x SPC560C50x Reference Manual [RM0017].pdf PDF p. 47, 260
      // Errata: File: e200_references/chips/SPC560B40x SPC560B50x SPC560C40x SPC560C50x Reference Manual [RM0017].pdf PDF p. 47, 260
      //   UNAVAILABLE. No SPC560B50 mask-set errata file is in File: e200_references/chips/SPC560B40x SPC560B50x SPC560C40x SPC560C50x Reference Manual [RM0017].pdf PDF p. 47, 260
      //   e200_references/chips/. File: e200_references/chips/SPC560B40x SPC560B50x SPC560C40x SPC560C50x Reference Manual [RM0017].pdf PDF p. 47, 260
      // File: e200_references/chips/SPC560B40x SPC560B50x SPC560C40x SPC560C50x Reference Manual [RM0017].pdf PDF p. 47, 260
      // Reference Assessment: File: e200_references/chips/SPC560B40x SPC560B50x SPC560C40x SPC560C50x Reference Manual [RM0017].pdf PDF p. 47, 260
      //   SINGLE_VERIFIED File: e200_references/chips/SPC560B40x SPC560B50x SPC560C40x SPC560C50x Reference Manual [RM0017].pdf PDF p. 47, 260
      // File: e200_references/chips/SPC560B40x SPC560B50x SPC560C40x SPC560C50x Reference Manual [RM0017].pdf PDF p. 47, 260
      // Verification: File: e200_references/chips/SPC560B40x SPC560B50x SPC560C40x SPC560C50x Reference Manual [RM0017].pdf PDF p. 47, 260
      //   clang/test/Driver/ppc-e200-silicon-aliases.c checks this alias. File: e200_references/chips/SPC560B40x SPC560B50x SPC560C40x SPC560C50x Reference Manual [RM0017].pdf PDF p. 47, 260
      //   This commit did not run that test. File: e200_references/chips/SPC560B40x SPC560B50x SPC560C40x SPC560C50x Reference Manual [RM0017].pdf PDF p. 47, 260
      // File: e200_references/chips/SPC560B40x SPC560B50x SPC560C40x SPC560C50x Reference Manual [RM0017].pdf PDF p. 47, 260
      // Functional Safety: File: e200_references/chips/SPC560B40x SPC560B50x SPC560C40x SPC560C50x Reference Manual [RM0017].pdf PDF p. 47, 260
      //   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/chips/SPC560B40x SPC560B50x SPC560C40x SPC560C50x Reference Manual [RM0017].pdf PDF p. 47, 260
      //   Evidence: Device-to-core configuration traceability. File: e200_references/chips/SPC560B40x SPC560B50x SPC560C40x SPC560C50x Reference Manual [RM0017].pdf PDF p. 47, 260
      //   Review: AI-assisted reference check only. Independent human File: e200_references/chips/SPC560B40x SPC560B50x SPC560C40x SPC560C50x Reference Manual [RM0017].pdf PDF p. 47, 260
      //   review is outstanding. File: e200_references/chips/SPC560B40x SPC560B50x SPC560C40x SPC560C50x Reference Manual [RM0017].pdf PDF p. 47, 260
      .Case("spc560b50", "e200z0h")
      // The name mpc5604p selects the compiler model e200z0h. The device File: e200_references/chips/MPC5604P Microcontroller Reference Manual [MPC560XPRM].pdf PDF p. 25, 23
      // table calls the processor a 32-bit e200z0h and says the instruction File: e200_references/chips/MPC5604P Microcontroller Reference Manual [MPC560XPRM].pdf PDF p. 25, 23
      // set is VLE. The introduction also calls that core the Harvard-bus File: e200_references/chips/MPC5604P Microcontroller Reference Manual [MPC560XPRM].pdf PDF p. 25, 23
      // e200z0. File: e200_references/chips/MPC5604P Microcontroller Reference Manual [MPC560XPRM].pdf PDF p. 25, 23
      // File: e200_references/chips/MPC5604P Microcontroller Reference Manual [MPC560XPRM].pdf PDF p. 25, 23
      // Requirements: File: e200_references/chips/MPC5604P Microcontroller Reference Manual [MPC560XPRM].pdf PDF p. 25, 23
      //   MISSING - Derived device-specific requirement requires formal File: e200_references/chips/MPC5604P Microcontroller Reference Manual [MPC560XPRM].pdf PDF p. 25, 23
      //   allocation. File: e200_references/chips/MPC5604P Microcontroller Reference Manual [MPC560XPRM].pdf PDF p. 25, 23
      // File: e200_references/chips/MPC5604P Microcontroller Reference Manual [MPC560XPRM].pdf PDF p. 25, 23
      // References: File: e200_references/chips/MPC5604P Microcontroller Reference Manual [MPC560XPRM].pdf PDF p. 25, 23
      //   NXP: File: e200_references/chips/MPC5604P Microcontroller Reference Manual [MPC560XPRM].pdf PDF p. 25, 23
      //     e200_references/chips/MPC5604P Microcontroller Reference Manual [MPC560XPRM].pdf File: e200_references/chips/MPC5604P Microcontroller Reference Manual [MPC560XPRM].pdf PDF p. 25, 23
      //     Document: MPC560XPRM File: e200_references/chips/MPC5604P Microcontroller Reference Manual [MPC560XPRM].pdf PDF p. 25, 23
      //     Revision: Rev. 6 File: e200_references/chips/MPC5604P Microcontroller Reference Manual [MPC560XPRM].pdf PDF p. 25, 23
      //     Date: 17 June 2014 File: e200_references/chips/MPC5604P Microcontroller Reference Manual [MPC560XPRM].pdf PDF p. 25, 23
      //     Section: 1.3 Features, Table 1-1 File: e200_references/chips/MPC5604P Microcontroller Reference Manual [MPC560XPRM].pdf PDF p. 25, 23
      //     Page: 23 File: e200_references/chips/MPC5604P Microcontroller Reference Manual [MPC560XPRM].pdf PDF p. 25, 23
      //     PDF Page: 25 File: e200_references/chips/MPC5604P Microcontroller Reference Manual [MPC560XPRM].pdf PDF p. 25, 23
      //     Processor core is 32-bit e200z0h. Instruction set is VLE. File: e200_references/chips/MPC5604P Microcontroller Reference Manual [MPC560XPRM].pdf PDF p. 25, 23
      //     Section: 1.1 The MPC5604P microcontroller family File: e200_references/chips/MPC5604P Microcontroller Reference Manual [MPC560XPRM].pdf PDF p. 25, 23
      //     Page: 21 File: e200_references/chips/MPC5604P Microcontroller Reference Manual [MPC560XPRM].pdf PDF p. 25, 23
      //     PDF Page: 23 File: e200_references/chips/MPC5604P Microcontroller Reference Manual [MPC560XPRM].pdf PDF p. 25, 23
      //     The selected core is the Harvard bus version of the e200z0, File: e200_references/chips/MPC5604P Microcontroller Reference Manual [MPC560XPRM].pdf PDF p. 25, 23
      //     and that core implements only VLE. Original publisher: File: e200_references/chips/MPC5604P Microcontroller Reference Manual [MPC560XPRM].pdf PDF p. 25, 23
      //     Freescale Semiconductor. File: e200_references/chips/MPC5604P Microcontroller Reference Manual [MPC560XPRM].pdf PDF p. 25, 23
      // File: e200_references/chips/MPC5604P Microcontroller Reference Manual [MPC560XPRM].pdf PDF p. 25, 23
      // Applicability: File: e200_references/chips/MPC5604P Microcontroller Reference Manual [MPC560XPRM].pdf PDF p. 25, 23
      //   Chip: MPC5604P File: e200_references/chips/MPC5604P Microcontroller Reference Manual [MPC560XPRM].pdf PDF p. 25, 23
      //   Silicon: unavailable File: e200_references/chips/MPC5604P Microcontroller Reference Manual [MPC560XPRM].pdf PDF p. 25, 23
      //   Core: e200z0h File: e200_references/chips/MPC5604P Microcontroller Reference Manual [MPC560XPRM].pdf PDF p. 25, 23
      //   Restrictions: Table 1-1 also lists e200z0h for the MPC5603P. File: e200_references/chips/MPC5604P Microcontroller Reference Manual [MPC560XPRM].pdf PDF p. 25, 23
      //   This alias is only mpc5604p. The cited pages do not name a File: e200_references/chips/MPC5604P Microcontroller Reference Manual [MPC560XPRM].pdf PDF p. 25, 23
      //   silicon mask. File: e200_references/chips/MPC5604P Microcontroller Reference Manual [MPC560XPRM].pdf PDF p. 25, 23
      // File: e200_references/chips/MPC5604P Microcontroller Reference Manual [MPC560XPRM].pdf PDF p. 25, 23
      // Errata: File: e200_references/chips/MPC5604P Microcontroller Reference Manual [MPC560XPRM].pdf PDF p. 25, 23
      //   UNAVAILABLE. No MPC5604P mask-set errata file is in File: e200_references/chips/MPC5604P Microcontroller Reference Manual [MPC560XPRM].pdf PDF p. 25, 23
      //   e200_references/chips/. File: e200_references/chips/MPC5604P Microcontroller Reference Manual [MPC560XPRM].pdf PDF p. 25, 23
      // File: e200_references/chips/MPC5604P Microcontroller Reference Manual [MPC560XPRM].pdf PDF p. 25, 23
      // Reference Assessment: File: e200_references/chips/MPC5604P Microcontroller Reference Manual [MPC560XPRM].pdf PDF p. 25, 23
      //   SINGLE_VERIFIED File: e200_references/chips/MPC5604P Microcontroller Reference Manual [MPC560XPRM].pdf PDF p. 25, 23
      // File: e200_references/chips/MPC5604P Microcontroller Reference Manual [MPC560XPRM].pdf PDF p. 25, 23
      // Verification: File: e200_references/chips/MPC5604P Microcontroller Reference Manual [MPC560XPRM].pdf PDF p. 25, 23
      //   clang/test/Driver/ppc-e200-silicon-aliases.c checks this alias. File: e200_references/chips/MPC5604P Microcontroller Reference Manual [MPC560XPRM].pdf PDF p. 25, 23
      //   This commit did not run that test. File: e200_references/chips/MPC5604P Microcontroller Reference Manual [MPC560XPRM].pdf PDF p. 25, 23
      // File: e200_references/chips/MPC5604P Microcontroller Reference Manual [MPC560XPRM].pdf PDF p. 25, 23
      // Functional Safety: File: e200_references/chips/MPC5604P Microcontroller Reference Manual [MPC560XPRM].pdf PDF p. 25, 23
      //   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/chips/MPC5604P Microcontroller Reference Manual [MPC560XPRM].pdf PDF p. 25, 23
      //   Evidence: Device-to-core configuration traceability. File: e200_references/chips/MPC5604P Microcontroller Reference Manual [MPC560XPRM].pdf PDF p. 25, 23
      //   Review: AI-assisted reference check only. Independent human File: e200_references/chips/MPC5604P Microcontroller Reference Manual [MPC560XPRM].pdf PDF p. 25, 23
      //   review is outstanding. File: e200_references/chips/MPC5604P Microcontroller Reference Manual [MPC560XPRM].pdf PDF p. 25, 23
      .Case("mpc5604p", "e200z0h")
      // The name mpc5534 selects the compiler model e200z3. The features File: e200_references/chips/MPC5534 Microcontroller Reference Manual [MPC5534RM].pdf PDF p. 59
      // list for this chip is the e200z3 core processor. That core can run File: e200_references/chips/MPC5534 Microcontroller Reference Manual [MPC5534RM].pdf PDF p. 59
      // Book E instructions and variable-length instructions. File: e200_references/chips/MPC5534 Microcontroller Reference Manual [MPC5534RM].pdf PDF p. 59
      // File: e200_references/chips/MPC5534 Microcontroller Reference Manual [MPC5534RM].pdf PDF p. 59
      // Requirements: File: e200_references/chips/MPC5534 Microcontroller Reference Manual [MPC5534RM].pdf PDF p. 59
      //   MISSING - Derived device-specific requirement requires formal File: e200_references/chips/MPC5534 Microcontroller Reference Manual [MPC5534RM].pdf PDF p. 59
      //   allocation. File: e200_references/chips/MPC5534 Microcontroller Reference Manual [MPC5534RM].pdf PDF p. 59
      // File: e200_references/chips/MPC5534 Microcontroller Reference Manual [MPC5534RM].pdf PDF p. 59
      // References: File: e200_references/chips/MPC5534 Microcontroller Reference Manual [MPC5534RM].pdf PDF p. 59
      //   NXP: File: e200_references/chips/MPC5534 Microcontroller Reference Manual [MPC5534RM].pdf PDF p. 59
      //     e200_references/chips/MPC5534 Microcontroller Reference Manual [MPC5534RM].pdf File: e200_references/chips/MPC5534 Microcontroller Reference Manual [MPC5534RM].pdf PDF p. 59
      //     Document: MPC5534RM File: e200_references/chips/MPC5534 Microcontroller Reference Manual [MPC5534RM].pdf PDF p. 59
      //     Revision: Rev. 2 File: e200_references/chips/MPC5534 Microcontroller Reference Manual [MPC5534RM].pdf PDF p. 59
      //     Date: 04/2012 on the file cover. The cited page does not File: e200_references/chips/MPC5534 Microcontroller Reference Manual [MPC5534RM].pdf PDF p. 59
      //     repeat a date. File: e200_references/chips/MPC5534 Microcontroller Reference Manual [MPC5534RM].pdf PDF p. 59
      //     Section: 1.2.2 e200z3 Core Processor File: e200_references/chips/MPC5534 Microcontroller Reference Manual [MPC5534RM].pdf PDF p. 59
      //     Page: 1-6 File: e200_references/chips/MPC5534 Microcontroller Reference Manual [MPC5534RM].pdf PDF p. 59
      //     PDF Page: 59 File: e200_references/chips/MPC5534 Microcontroller Reference Manual [MPC5534RM].pdf PDF p. 59
      //     Single-issue 32-bit CPU. The e200z3 supports Book E and VLE. File: e200_references/chips/MPC5534 Microcontroller Reference Manual [MPC5534RM].pdf PDF p. 59
      //     Original publisher: Freescale Semiconductor. The file cover File: e200_references/chips/MPC5534 Microcontroller Reference Manual [MPC5534RM].pdf PDF p. 59
      //     is the Rev. 2.1, 04/2012 set. File: e200_references/chips/MPC5534 Microcontroller Reference Manual [MPC5534RM].pdf PDF p. 59
      // File: e200_references/chips/MPC5534 Microcontroller Reference Manual [MPC5534RM].pdf PDF p. 59
      // Applicability: File: e200_references/chips/MPC5534 Microcontroller Reference Manual [MPC5534RM].pdf PDF p. 59
      //   Chip: MPC5534 File: e200_references/chips/MPC5534 Microcontroller Reference Manual [MPC5534RM].pdf PDF p. 59
      //   Silicon: unavailable File: e200_references/chips/MPC5534 Microcontroller Reference Manual [MPC5534RM].pdf PDF p. 59
      //   Core: e200z3 File: e200_references/chips/MPC5534 Microcontroller Reference Manual [MPC5534RM].pdf PDF p. 59
      //   Restrictions: This alias is not e200z6 and not e200z6vle. File: e200_references/chips/MPC5534 Microcontroller Reference Manual [MPC5534RM].pdf PDF p. 59
      //   The cited page does not name a silicon mask. File: e200_references/chips/MPC5534 Microcontroller Reference Manual [MPC5534RM].pdf PDF p. 59
      // File: e200_references/chips/MPC5534 Microcontroller Reference Manual [MPC5534RM].pdf PDF p. 59
      // Errata: File: e200_references/chips/MPC5534 Microcontroller Reference Manual [MPC5534RM].pdf PDF p. 59
      //   UNAVAILABLE. No MPC5534 mask-set errata file is in File: e200_references/chips/MPC5534 Microcontroller Reference Manual [MPC5534RM].pdf PDF p. 59
      //   e200_references/chips/. File: e200_references/chips/MPC5534 Microcontroller Reference Manual [MPC5534RM].pdf PDF p. 59
      // File: e200_references/chips/MPC5534 Microcontroller Reference Manual [MPC5534RM].pdf PDF p. 59
      // Reference Assessment: File: e200_references/chips/MPC5534 Microcontroller Reference Manual [MPC5534RM].pdf PDF p. 59
      //   SINGLE_VERIFIED File: e200_references/chips/MPC5534 Microcontroller Reference Manual [MPC5534RM].pdf PDF p. 59
      // File: e200_references/chips/MPC5534 Microcontroller Reference Manual [MPC5534RM].pdf PDF p. 59
      // Verification: File: e200_references/chips/MPC5534 Microcontroller Reference Manual [MPC5534RM].pdf PDF p. 59
      //   clang/test/Driver/ppc-e200-silicon-aliases.c checks this alias. File: e200_references/chips/MPC5534 Microcontroller Reference Manual [MPC5534RM].pdf PDF p. 59
      //   This commit did not run that test. File: e200_references/chips/MPC5534 Microcontroller Reference Manual [MPC5534RM].pdf PDF p. 59
      // File: e200_references/chips/MPC5534 Microcontroller Reference Manual [MPC5534RM].pdf PDF p. 59
      // Functional Safety: File: e200_references/chips/MPC5534 Microcontroller Reference Manual [MPC5534RM].pdf PDF p. 59
      //   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/chips/MPC5534 Microcontroller Reference Manual [MPC5534RM].pdf PDF p. 59
      //   Evidence: Device-to-core configuration traceability. File: e200_references/chips/MPC5534 Microcontroller Reference Manual [MPC5534RM].pdf PDF p. 59
      //   Review: AI-assisted reference check only. Independent human File: e200_references/chips/MPC5534 Microcontroller Reference Manual [MPC5534RM].pdf PDF p. 59
      //   review is outstanding. File: e200_references/chips/MPC5534 Microcontroller Reference Manual [MPC5534RM].pdf PDF p. 59
      .Case("mpc5534", "e200z3")
      // The name mpc5565 selects the compiler model e200z6vle. The File: e200_references/chips/MPC5565 Microcontroller Reference Manual [MPC5565RM].pdf PDF p. 38, 110
      // feature list says this chip has an e200z6 core and variable-length File: e200_references/chips/MPC5565 Microcontroller Reference Manual [MPC5565RM].pdf PDF p. 38, 110
      // encoding. e200z6vle is the compiler name for that pair. File: e200_references/chips/MPC5565 Microcontroller Reference Manual [MPC5565RM].pdf PDF p. 38, 110
      // File: e200_references/chips/MPC5565 Microcontroller Reference Manual [MPC5565RM].pdf PDF p. 38, 110
      // Requirements: File: e200_references/chips/MPC5565 Microcontroller Reference Manual [MPC5565RM].pdf PDF p. 38, 110
      //   MISSING - Derived device-specific requirement requires formal File: e200_references/chips/MPC5565 Microcontroller Reference Manual [MPC5565RM].pdf PDF p. 38, 110
      //   allocation. File: e200_references/chips/MPC5565 Microcontroller Reference Manual [MPC5565RM].pdf PDF p. 38, 110
      // File: e200_references/chips/MPC5565 Microcontroller Reference Manual [MPC5565RM].pdf PDF p. 38, 110
      // References: File: e200_references/chips/MPC5565 Microcontroller Reference Manual [MPC5565RM].pdf PDF p. 38, 110
      //   NXP: File: e200_references/chips/MPC5565 Microcontroller Reference Manual [MPC5565RM].pdf PDF p. 38, 110
      //     e200_references/chips/MPC5565 Microcontroller Reference Manual [MPC5565RM].pdf File: e200_references/chips/MPC5565 Microcontroller Reference Manual [MPC5565RM].pdf PDF p. 38, 110
      //     Document: MPC5565RM File: e200_references/chips/MPC5565 Microcontroller Reference Manual [MPC5565RM].pdf PDF p. 38, 110
      //     Revision: Rev. 2 File: e200_references/chips/MPC5565 Microcontroller Reference Manual [MPC5565RM].pdf PDF p. 38, 110
      //     Date: 05/2012 on the file cover. The cited page footer does File: e200_references/chips/MPC5565 Microcontroller Reference Manual [MPC5565RM].pdf PDF p. 38, 110
      //     not repeat the revision or the date. File: e200_references/chips/MPC5565 Microcontroller Reference Manual [MPC5565RM].pdf PDF p. 38, 110
      //     Section: 1.2 Features File: e200_references/chips/MPC5565 Microcontroller Reference Manual [MPC5565RM].pdf PDF p. 38, 110
      //     Page: 1-3 File: e200_references/chips/MPC5565 Microcontroller Reference Manual [MPC5565RM].pdf PDF p. 38, 110
      //     PDF Page: 38 File: e200_references/chips/MPC5565 Microcontroller Reference Manual [MPC5565RM].pdf PDF p. 38, 110
      //     High-performance e200z6 core processor, with VLE File: e200_references/chips/MPC5565 Microcontroller Reference Manual [MPC5565RM].pdf PDF p. 38, 110
      //     enhancements. Original publisher: Freescale Semiconductor. File: e200_references/chips/MPC5565 Microcontroller Reference Manual [MPC5565RM].pdf PDF p. 38, 110
      //     The file cover is the Rev. 1.1, 05/2012 set, and it names File: e200_references/chips/MPC5565 Microcontroller Reference Manual [MPC5565RM].pdf PDF p. 38, 110
      //     the manual inside as Rev. 2. File: e200_references/chips/MPC5565 Microcontroller Reference Manual [MPC5565RM].pdf PDF p. 38, 110
      //     Section: 3.1.3 Features File: e200_references/chips/MPC5565 Microcontroller Reference Manual [MPC5565RM].pdf PDF p. 38, 110
      //     Page: 3-3 File: e200_references/chips/MPC5565 Microcontroller Reference Manual [MPC5565RM].pdf PDF p. 38, 110
      //     PDF Page: 110 File: e200_references/chips/MPC5565 Microcontroller Reference Manual [MPC5565RM].pdf PDF p. 38, 110
      //     The e200z6 core implements the VLE APU. File: e200_references/chips/MPC5565 Microcontroller Reference Manual [MPC5565RM].pdf PDF p. 38, 110
      // File: e200_references/chips/MPC5565 Microcontroller Reference Manual [MPC5565RM].pdf PDF p. 38, 110
      // Applicability: File: e200_references/chips/MPC5565 Microcontroller Reference Manual [MPC5565RM].pdf PDF p. 38, 110
      //   Chip: MPC5565 File: e200_references/chips/MPC5565 Microcontroller Reference Manual [MPC5565RM].pdf PDF p. 38, 110
      //   Silicon: unavailable File: e200_references/chips/MPC5565 Microcontroller Reference Manual [MPC5565RM].pdf PDF p. 38, 110
      //   Core: e200z6 with VLE. Compiler spelling e200z6vle. File: e200_references/chips/MPC5565 Microcontroller Reference Manual [MPC5565RM].pdf PDF p. 38, 110
      //   Restrictions: The manual does not print e200z6vle. This alias File: e200_references/chips/MPC5565 Microcontroller Reference Manual [MPC5565RM].pdf PDF p. 38, 110
      //   is not the e200z6 model used where VLE is absent. File: e200_references/chips/MPC5565 Microcontroller Reference Manual [MPC5565RM].pdf PDF p. 38, 110
      // File: e200_references/chips/MPC5565 Microcontroller Reference Manual [MPC5565RM].pdf PDF p. 38, 110
      // Errata: File: e200_references/chips/MPC5565 Microcontroller Reference Manual [MPC5565RM].pdf PDF p. 38, 110
      //   UNAVAILABLE. No MPC5565 mask-set errata file is in File: e200_references/chips/MPC5565 Microcontroller Reference Manual [MPC5565RM].pdf PDF p. 38, 110
      //   e200_references/chips/. File: e200_references/chips/MPC5565 Microcontroller Reference Manual [MPC5565RM].pdf PDF p. 38, 110
      // File: e200_references/chips/MPC5565 Microcontroller Reference Manual [MPC5565RM].pdf PDF p. 38, 110
      // Reference Assessment: File: e200_references/chips/MPC5565 Microcontroller Reference Manual [MPC5565RM].pdf PDF p. 38, 110
      //   SINGLE_VERIFIED File: e200_references/chips/MPC5565 Microcontroller Reference Manual [MPC5565RM].pdf PDF p. 38, 110
      // File: e200_references/chips/MPC5565 Microcontroller Reference Manual [MPC5565RM].pdf PDF p. 38, 110
      // Verification: File: e200_references/chips/MPC5565 Microcontroller Reference Manual [MPC5565RM].pdf PDF p. 38, 110
      //   clang/test/Driver/ppc-e200-silicon-aliases.c checks this alias. File: e200_references/chips/MPC5565 Microcontroller Reference Manual [MPC5565RM].pdf PDF p. 38, 110
      //   This commit did not run that test. File: e200_references/chips/MPC5565 Microcontroller Reference Manual [MPC5565RM].pdf PDF p. 38, 110
      // File: e200_references/chips/MPC5565 Microcontroller Reference Manual [MPC5565RM].pdf PDF p. 38, 110
      // Functional Safety: File: e200_references/chips/MPC5565 Microcontroller Reference Manual [MPC5565RM].pdf PDF p. 38, 110
      //   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/chips/MPC5565 Microcontroller Reference Manual [MPC5565RM].pdf PDF p. 38, 110
      //   Evidence: Device-to-core configuration traceability. File: e200_references/chips/MPC5565 Microcontroller Reference Manual [MPC5565RM].pdf PDF p. 38, 110
      //   Review: AI-assisted reference check only. Independent human File: e200_references/chips/MPC5565 Microcontroller Reference Manual [MPC5565RM].pdf PDF p. 38, 110
      //   review is outstanding. File: e200_references/chips/MPC5565 Microcontroller Reference Manual [MPC5565RM].pdf PDF p. 38, 110
      .Case("mpc5565", "e200z6vle")
      // The name spc564a80 selects the compiler model e200z448n3. The File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74, 67
      // manual's core section gives the SPC564A80 that exact core. An File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74, 67
      // earlier overview also calls the host processor an e200z4. File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74, 67
      // File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74, 67
      // Requirements: File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74, 67
      //   MISSING - Derived device-specific requirement requires formal File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74, 67
      //   allocation. File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74, 67
      // File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74, 67
      // References: File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74, 67
      //   STMicroelectronics: File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74, 67
      //     e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74, 67
      //     Document: RM0029 File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74, 67
      //     Revision: Doc ID 15177 Rev 8 File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74, 67
      //     Date: September 2013 File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74, 67
      //     Section: 1.4.2 e200z4 core File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74, 67
      //     Page: 74/1740 File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74, 67
      //     PDF Page: 74 File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74, 67
      //     SPC564A74xx and SPC564A80xx devices have an e200z448n3 core. File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74, 67
      //     Section: 1.1 The SPC564A74xx, SPC564A80xx Microcontroller Family File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74, 67
      //     Page: 67/1740 File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74, 67
      //     PDF Page: 67 File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74, 67
      //     The host processor is called an e200z4 on that page. File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74, 67
      // File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74, 67
      // Applicability: File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74, 67
      //   Chip: SPC564A80 File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74, 67
      //   Silicon: unavailable File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74, 67
      //   Core: e200z448n3 File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74, 67
      //   Restrictions: Section 1.4.2 also names the SPC564A74xx. This File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74, 67
      //   alias is only spc564a80. The cited pages do not name a File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74, 67
      //   silicon mask. File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74, 67
      // File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74, 67
      // Errata: File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74, 67
      //   UNAVAILABLE. No SPC564A80 mask-set errata file is in File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74, 67
      //   e200_references/chips/. File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74, 67
      // File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74, 67
      // Reference Assessment: File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74, 67
      //   SINGLE_VERIFIED File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74, 67
      // File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74, 67
      // Verification: File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74, 67
      //   clang/test/Driver/ppc-e200-silicon-aliases.c checks this alias. File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74, 67
      //   This commit did not run that test. File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74, 67
      // File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74, 67
      // Functional Safety: File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74, 67
      //   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74, 67
      //   Evidence: Device-to-core configuration traceability. File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74, 67
      //   Review: AI-assisted reference check only. Independent human File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74, 67
      //   review is outstanding. File: e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf PDF p. 74, 67
      .Case("spc564a80", "e200z448n3")
      // The name mpc5644a selects the compiler model e200z448n3. The File: e200_references/chips/MPC5644A Microcontroller Reference Manual [MPC5644ARM].pdf PDF p. 33
      // manual's core section says MPC5644A devices have that core. File: e200_references/chips/MPC5644A Microcontroller Reference Manual [MPC5644ARM].pdf PDF p. 33
      // The title page also lists the MPC5643A, and this name does not File: e200_references/chips/MPC5644A Microcontroller Reference Manual [MPC5644ARM].pdf PDF p. 33
      // select that part. File: e200_references/chips/MPC5644A Microcontroller Reference Manual [MPC5644ARM].pdf PDF p. 33
      // File: e200_references/chips/MPC5644A Microcontroller Reference Manual [MPC5644ARM].pdf PDF p. 33
      // Requirements: File: e200_references/chips/MPC5644A Microcontroller Reference Manual [MPC5644ARM].pdf PDF p. 33
      //   MISSING - Derived device-specific requirement requires formal File: e200_references/chips/MPC5644A Microcontroller Reference Manual [MPC5644ARM].pdf PDF p. 33
      //   allocation. File: e200_references/chips/MPC5644A Microcontroller Reference Manual [MPC5644ARM].pdf PDF p. 33
      // File: e200_references/chips/MPC5644A Microcontroller Reference Manual [MPC5644ARM].pdf PDF p. 33
      // References: File: e200_references/chips/MPC5644A Microcontroller Reference Manual [MPC5644ARM].pdf PDF p. 33
      //   NXP: File: e200_references/chips/MPC5644A Microcontroller Reference Manual [MPC5644ARM].pdf PDF p. 33
      //     e200_references/chips/MPC5644A Microcontroller Reference Manual [MPC5644ARM].pdf File: e200_references/chips/MPC5644A Microcontroller Reference Manual [MPC5644ARM].pdf PDF p. 33
      //     Document: MPC5644ARM File: e200_references/chips/MPC5644A Microcontroller Reference Manual [MPC5644ARM].pdf PDF p. 33
      //     Revision: Rev. 6 File: e200_references/chips/MPC5644A Microcontroller Reference Manual [MPC5644ARM].pdf PDF p. 33
      //     Date: 16 Jan 2012 File: e200_references/chips/MPC5644A Microcontroller Reference Manual [MPC5644ARM].pdf PDF p. 33
      //     Section: 1.4.2 e200z4 core File: e200_references/chips/MPC5644A Microcontroller Reference Manual [MPC5644ARM].pdf PDF p. 33
      //     Page: 33 File: e200_references/chips/MPC5644A Microcontroller Reference Manual [MPC5644ARM].pdf PDF p. 33
      //     PDF Page: 33 File: e200_references/chips/MPC5644A Microcontroller Reference Manual [MPC5644ARM].pdf PDF p. 33
      //     MPC5644A devices have a high performance e200z448n3 core. File: e200_references/chips/MPC5644A Microcontroller Reference Manual [MPC5644ARM].pdf PDF p. 33
      //     Original publisher: Freescale Semiconductor. File: e200_references/chips/MPC5644A Microcontroller Reference Manual [MPC5644ARM].pdf PDF p. 33
      // File: e200_references/chips/MPC5644A Microcontroller Reference Manual [MPC5644ARM].pdf PDF p. 33
      // Applicability: File: e200_references/chips/MPC5644A Microcontroller Reference Manual [MPC5644ARM].pdf PDF p. 33
      //   Chip: MPC5644A File: e200_references/chips/MPC5644A Microcontroller Reference Manual [MPC5644ARM].pdf PDF p. 33
      //   Silicon: unavailable File: e200_references/chips/MPC5644A Microcontroller Reference Manual [MPC5644ARM].pdf PDF p. 33
      //   Core: e200z448n3 File: e200_references/chips/MPC5644A Microcontroller Reference Manual [MPC5644ARM].pdf PDF p. 33
      //   Restrictions: The title page also names the MPC5643A. This File: e200_references/chips/MPC5644A Microcontroller Reference Manual [MPC5644ARM].pdf PDF p. 33
      //   alias is only mpc5644a. The cited page does not name a File: e200_references/chips/MPC5644A Microcontroller Reference Manual [MPC5644ARM].pdf PDF p. 33
      //   silicon mask. File: e200_references/chips/MPC5644A Microcontroller Reference Manual [MPC5644ARM].pdf PDF p. 33
      // File: e200_references/chips/MPC5644A Microcontroller Reference Manual [MPC5644ARM].pdf PDF p. 33
      // Errata: File: e200_references/chips/MPC5644A Microcontroller Reference Manual [MPC5644ARM].pdf PDF p. 33
      //   UNAVAILABLE. No MPC5644A mask-set errata file is in File: e200_references/chips/MPC5644A Microcontroller Reference Manual [MPC5644ARM].pdf PDF p. 33
      //   e200_references/chips/. File: e200_references/chips/MPC5644A Microcontroller Reference Manual [MPC5644ARM].pdf PDF p. 33
      // File: e200_references/chips/MPC5644A Microcontroller Reference Manual [MPC5644ARM].pdf PDF p. 33
      // Reference Assessment: File: e200_references/chips/MPC5644A Microcontroller Reference Manual [MPC5644ARM].pdf PDF p. 33
      //   SINGLE_VERIFIED File: e200_references/chips/MPC5644A Microcontroller Reference Manual [MPC5644ARM].pdf PDF p. 33
      // File: e200_references/chips/MPC5644A Microcontroller Reference Manual [MPC5644ARM].pdf PDF p. 33
      // Verification: File: e200_references/chips/MPC5644A Microcontroller Reference Manual [MPC5644ARM].pdf PDF p. 33
      //   clang/test/Driver/ppc-e200-silicon-aliases.c checks this alias. File: e200_references/chips/MPC5644A Microcontroller Reference Manual [MPC5644ARM].pdf PDF p. 33
      //   This commit did not run that test. File: e200_references/chips/MPC5644A Microcontroller Reference Manual [MPC5644ARM].pdf PDF p. 33
      // File: e200_references/chips/MPC5644A Microcontroller Reference Manual [MPC5644ARM].pdf PDF p. 33
      // Functional Safety: File: e200_references/chips/MPC5644A Microcontroller Reference Manual [MPC5644ARM].pdf PDF p. 33
      //   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/chips/MPC5644A Microcontroller Reference Manual [MPC5644ARM].pdf PDF p. 33
      //   Evidence: Device-to-core configuration traceability. File: e200_references/chips/MPC5644A Microcontroller Reference Manual [MPC5644ARM].pdf PDF p. 33
      //   Review: AI-assisted reference check only. Independent human File: e200_references/chips/MPC5644A Microcontroller Reference Manual [MPC5644ARM].pdf PDF p. 33
      //   review is outstanding. File: e200_references/chips/MPC5644A Microcontroller Reference Manual [MPC5644ARM].pdf PDF p. 33
      .Case("mpc5644a", "e200z448n3")
      // The name spc58nh92 selects the compiler model e200z4256n3. The File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      // H-line datasheet lists this orderable and calls the main CPUs File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      // e200z4. The H-line reference manual does not print SPC58NH92; File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      // for SPC58xHx it prints e200z4256 in the core table and File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      // e200z4256n3 in the following text. File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      // File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      // Requirements: File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      //   MISSING - Derived device-specific requirement requires formal File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      //   allocation. File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      // File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      // References: File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      //   STMicroelectronics: File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      //     e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      //     Document: DS12304 File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      //     Revision: Rev 5 File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      //     Date: June 2021 File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      //     Section: 2.3 Features File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      //     Page: 12/147 File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      //     PDF Page: 12 File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      //     SPC58EHx and SPC58NHx have three main e200z4 CPU complexes, File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      //     one with a lockstep checker. File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      //     Page: 2/147 File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      //     PDF Page: 2 File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      //     The package table lists the orderable SPC58NH92. File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      //     e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      //     Document: RM0452 File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      //     Revision: Rev 4 File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      //     Date: June 2021 File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      //     Section: 2.1 SPC58xHx microcontroller File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      //     Page: 58/3897 File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      //     PDF Page: 58 File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      //     The core table prints Main Core_0, Core_1, and Core_2 as File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      //     e200z4256, and Checker Core_2s as e200z4246. The next File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      //     paragraph says the processing shell is dual e200z4256n3 File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      //     CPUs and the streaming shell includes an e200z4256n3 CPU. File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      //     This manual does not print the orderable SPC58NH92. File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      // File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      // Applicability: File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      //   Chip: SPC58NH92 File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      //   Silicon: unavailable File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      //   Core: e200z4256n3 for the main cores named in RM0452 prose. File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      //   Restrictions: The datasheet that names this orderable prints File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      //   e200z4, not e200z4256n3. The reference manual prints the File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      //   family name SPC58xHx. The checker core in that table is File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      //   e200z4246, and this alias does not select the checker. File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      // File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      // Errata: File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      //   UNAVAILABLE. No SPC58NH92 mask-set errata file is in File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      //   e200_references/chips/. File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      // File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      // Reference Assessment: File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      //   SINGLE_PARTIAL File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      // File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      // Verification: File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      //   clang/test/Driver/ppc-e200-silicon-aliases.c checks this alias. File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      //   This commit did not run that test. File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      // File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      // Functional Safety: File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      //   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      //   Evidence: Device-to-core configuration traceability. File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      //   Review: AI-assisted reference check only. Independent human File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      //   review is outstanding. File: e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf PDF p. 12, 2; e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf PDF p. 58
      .Case("spc58nh92", "e200z4256n3")
      // The name spc56el60 selects the compiler model e200z4d. The File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 69, 164, 71
      // feature summary lists an e200z4d dual core, and the lockstep File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 69, 164, 71
      // section says both cores execute the same commands. The core File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 69, 164, 71
      // section also says this core supports the Power Architecture File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 69, 164, 71
      // instruction set and variable-length encoding. File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 69, 164, 71
      // File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 69, 164, 71
      // Requirements: File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 69, 164, 71
      //   MISSING - Derived device-specific requirement requires formal File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 69, 164, 71
      //   allocation. File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 69, 164, 71
      // File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 69, 164, 71
      // References: File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 69, 164, 71
      //   STMicroelectronics: File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 69, 164, 71
      //     e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 69, 164, 71
      //     Document: RM0032 File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 69, 164, 71
      //     Revision: DocID15265 Rev 13 File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 69, 164, 71
      //     Date: February 2014 File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 69, 164, 71
      //     Section: 2.4 Feature summary File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 69, 164, 71
      //     Page: 69/1454 File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 69, 164, 71
      //     PDF Page: 69 File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 69, 164, 71
      //     High-performance e200z4d dual core, with variable-length File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 69, 164, 71
      //     encoding, and lockstep mode. File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 69, 164, 71
      //     Section: 5.2 Lock Step Mode (LSM) File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 69, 164, 71
      //     Page: 164/1454 File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 69, 164, 71
      //     PDF Page: 164 File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 69, 164, 71
      //     Both cores execute the same commands in lockstep. The File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 69, 164, 71
      //     paragraph names SPC56ELxx. The document title is SPC56EL60. File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 69, 164, 71
      //     Section: 2.5.1 High-performance e200z4d core File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 69, 164, 71
      //     Page: 71/1454 File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 69, 164, 71
      //     PDF Page: 71 File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 69, 164, 71
      //     Full support for the Power Architecture instruction set and File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 69, 164, 71
      //     variable-length encoding. File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 69, 164, 71
      // File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 69, 164, 71
      // Applicability: File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 69, 164, 71
      //   Chip: SPC56EL60 File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 69, 164, 71
      //   Silicon: unavailable File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 69, 164, 71
      //   Core: e200z4d File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 69, 164, 71
      //   Restrictions: Section 5.2 describes the family SPC56ELxx. The File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 69, 164, 71
      //   cited pages do not name a silicon mask. Lockstep mode runs File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 69, 164, 71
      //   one instruction stream on both cores. File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 69, 164, 71
      // File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 69, 164, 71
      // Errata: File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 69, 164, 71
      //   UNAVAILABLE. No SPC56EL60 mask-set errata file is in File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 69, 164, 71
      //   e200_references/chips/. File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 69, 164, 71
      // File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 69, 164, 71
      // Reference Assessment: File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 69, 164, 71
      //   SINGLE_VERIFIED File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 69, 164, 71
      // File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 69, 164, 71
      // Verification: File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 69, 164, 71
      //   clang/test/Driver/ppc-e200-silicon-aliases.c checks this alias. File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 69, 164, 71
      //   This commit did not run that test. File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 69, 164, 71
      // File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 69, 164, 71
      // Functional Safety: File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 69, 164, 71
      //   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 69, 164, 71
      //   Evidence: Device-to-core configuration traceability. File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 69, 164, 71
      //   Review: AI-assisted reference check only. Independent human File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 69, 164, 71
      //   review is outstanding. File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf PDF p. 69, 164, 71
      .Case("spc56el60", "e200z4d")
      // The name mpc5777c selects the compiler model e200z759n3. Table File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187
      // 6-1 says Core0 and Core1 are that core, and the checker core is File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187
      // an e200z758 in delayed lockstep with Core1. This alias names the File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187
      // computational cores and does not select the checker. File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187
      // File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187
      // Requirements: File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187
      //   MISSING - Derived device-specific requirement requires formal File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187
      //   allocation. File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187
      // File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187
      // References: File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187
      //   NXP: File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187
      //     e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187
      //     Document: MPC5777CRM File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187
      //     Revision: Rev. 8 File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187
      //     Date: 11/2016 on the cited page. The file cover is the File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187
      //     Rev. 8.1, 09/2018 set. That set also contains addendum File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187
      //     MPC5777CRMAD, Rev. 2, 09/2018. File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187
      //     Section: 6.1 Core complex, Table 6-1 File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187
      //     Page: 169 File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187
      //     PDF Page: 187 File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187
      //     Core0 and Core1 are e200z759n3. The checker core is e200z758. File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187
      //     The addendum contents list names this chapter and does not File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187
      //     print a different core type. File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187
      // File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187
      // Applicability: File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187
      //   Chip: MPC5777C File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187
      //   Silicon: unavailable File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187
      //   Core: e200z759n3 on Core0 and Core1. Checker core e200z758. File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187
      //   Restrictions: This alias does not select the checker core. File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187
      //   The cited page does not name a silicon mask. File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187
      // File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187
      // Errata: File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187
      //   NONE_IDENTIFIED. Mask-set reports MPC5777C_2N45H Rev. 13, File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187
      //   6 June 2025, and MPC5777C_3N45H Rev. 13, 6 June 2025, do not File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187
      //   mention e200z759n3 or e200z758. This check searched those File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187
      //   texts for the core names. File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187
      // File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187
      // Reference Assessment: File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187
      //   SINGLE_VERIFIED File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187
      // File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187
      // Verification: File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187
      //   clang/test/Driver/ppc-e200-silicon-aliases.c checks this alias. File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187
      //   This commit did not run that test. File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187
      // File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187
      // Functional Safety: File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187
      //   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187
      //   Evidence: Device-to-core configuration traceability. File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187
      //   Review: AI-assisted reference check only. Independent human File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187
      //   review is outstanding. File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187
      .Case("mpc5777c", "e200z759n3")
      // The name mpc5676r selects the compiler model e200z760. The File: e200_references/chips/MPC5676R Microcontroller Reference Manual [MPC5676RRM].pdf PDF p. 23, 27
      // manual says this chip has two identical e200z7 cores with the File: e200_references/chips/MPC5676R Microcontroller Reference Manual [MPC5676RRM].pdf PDF p. 23, 27
      // signal processing extension. It does not print e200z760 or SPE2. File: e200_references/chips/MPC5676R Microcontroller Reference Manual [MPC5676RRM].pdf PDF p. 23, 27
      // File: e200_references/chips/MPC5676R Microcontroller Reference Manual [MPC5676RRM].pdf PDF p. 23, 27
      // Requirements: File: e200_references/chips/MPC5676R Microcontroller Reference Manual [MPC5676RRM].pdf PDF p. 23, 27
      //   MISSING - Derived device-specific requirement requires formal File: e200_references/chips/MPC5676R Microcontroller Reference Manual [MPC5676RRM].pdf PDF p. 23, 27
      //   allocation. File: e200_references/chips/MPC5676R Microcontroller Reference Manual [MPC5676RRM].pdf PDF p. 23, 27
      // File: e200_references/chips/MPC5676R Microcontroller Reference Manual [MPC5676RRM].pdf PDF p. 23, 27
      // References: File: e200_references/chips/MPC5676R Microcontroller Reference Manual [MPC5676RRM].pdf PDF p. 23, 27
      //   NXP: File: e200_references/chips/MPC5676R Microcontroller Reference Manual [MPC5676RRM].pdf PDF p. 23, 27
      //     e200_references/chips/MPC5676R Microcontroller Reference Manual [MPC5676RRM].pdf File: e200_references/chips/MPC5676R Microcontroller Reference Manual [MPC5676RRM].pdf PDF p. 23, 27
      //     Document: MPC5676RRM File: e200_references/chips/MPC5676R Microcontroller Reference Manual [MPC5676RRM].pdf PDF p. 23, 27
      //     Revision: Rev 5 File: e200_references/chips/MPC5676R Microcontroller Reference Manual [MPC5676RRM].pdf PDF p. 23, 27
      //     Date: 9/2012 on the cover. The cited page footer repeats File: e200_references/chips/MPC5676R Microcontroller Reference Manual [MPC5676RRM].pdf PDF p. 23, 27
      //     Rev 5 and does not repeat the date. File: e200_references/chips/MPC5676R Microcontroller Reference Manual [MPC5676RRM].pdf PDF p. 23, 27
      //     Section: Chapter 1, Device Overview File: e200_references/chips/MPC5676R Microcontroller Reference Manual [MPC5676RRM].pdf PDF p. 23, 27
      //     Page: 1-1 File: e200_references/chips/MPC5676R Microcontroller Reference Manual [MPC5676RRM].pdf PDF p. 23, 27
      //     PDF Page: 23 File: e200_references/chips/MPC5676R Microcontroller Reference Manual [MPC5676RRM].pdf PDF p. 23, 27
      //     Two e200z7 host processor cores. They support the standard File: e200_references/chips/MPC5676R Microcontroller Reference Manual [MPC5676RRM].pdf PDF p. 23, 27
      //     Power Architecture instruction set, VLE, and additional DSP File: e200_references/chips/MPC5676R Microcontroller Reference Manual [MPC5676RRM].pdf PDF p. 23, 27
      //     instructions. File: e200_references/chips/MPC5676R Microcontroller Reference Manual [MPC5676RRM].pdf PDF p. 23, 27
      //     Section: 1.7 Features Summary File: e200_references/chips/MPC5676R Microcontroller Reference Manual [MPC5676RRM].pdf PDF p. 23, 27
      //     Page: 1-5 File: e200_references/chips/MPC5676R Microcontroller Reference Manual [MPC5676RRM].pdf PDF p. 23, 27
      //     PDF Page: 27 File: e200_references/chips/MPC5676R Microcontroller Reference Manual [MPC5676RRM].pdf PDF p. 23, 27
      //     Two identical e200z7 CPU core complexes, each with signal File: e200_references/chips/MPC5676R Microcontroller Reference Manual [MPC5676RRM].pdf PDF p. 23, 27
      //     processing extension (SPE) instruction support. File: e200_references/chips/MPC5676R Microcontroller Reference Manual [MPC5676RRM].pdf PDF p. 23, 27
      //     Original publisher: Freescale Semiconductor. File: e200_references/chips/MPC5676R Microcontroller Reference Manual [MPC5676RRM].pdf PDF p. 23, 27
      // File: e200_references/chips/MPC5676R Microcontroller Reference Manual [MPC5676RRM].pdf PDF p. 23, 27
      // Applicability: File: e200_references/chips/MPC5676R Microcontroller Reference Manual [MPC5676RRM].pdf PDF p. 23, 27
      //   Chip: MPC5676R File: e200_references/chips/MPC5676R Microcontroller Reference Manual [MPC5676RRM].pdf PDF p. 23, 27
      //   Silicon: unavailable File: e200_references/chips/MPC5676R Microcontroller Reference Manual [MPC5676RRM].pdf PDF p. 23, 27
      //   Core: e200z7 with SPE. Compiler spelling e200z760. File: e200_references/chips/MPC5676R Microcontroller Reference Manual [MPC5676RRM].pdf PDF p. 23, 27
      //   Restrictions: The manual does not print e200z760 or SPE2. File: e200_references/chips/MPC5676R Microcontroller Reference Manual [MPC5676RRM].pdf PDF p. 23, 27
      //   The title page lists only the MPC5676R. File: e200_references/chips/MPC5676R Microcontroller Reference Manual [MPC5676RRM].pdf PDF p. 23, 27
      // File: e200_references/chips/MPC5676R Microcontroller Reference Manual [MPC5676RRM].pdf PDF p. 23, 27
      // Errata: File: e200_references/chips/MPC5676R Microcontroller Reference Manual [MPC5676RRM].pdf PDF p. 23, 27
      //   UNAVAILABLE. No MPC5676R mask-set errata file is in File: e200_references/chips/MPC5676R Microcontroller Reference Manual [MPC5676RRM].pdf PDF p. 23, 27
      //   e200_references/chips/. File: e200_references/chips/MPC5676R Microcontroller Reference Manual [MPC5676RRM].pdf PDF p. 23, 27
      // File: e200_references/chips/MPC5676R Microcontroller Reference Manual [MPC5676RRM].pdf PDF p. 23, 27
      // Reference Assessment: File: e200_references/chips/MPC5676R Microcontroller Reference Manual [MPC5676RRM].pdf PDF p. 23, 27
      //   SINGLE_PARTIAL File: e200_references/chips/MPC5676R Microcontroller Reference Manual [MPC5676RRM].pdf PDF p. 23, 27
      // File: e200_references/chips/MPC5676R Microcontroller Reference Manual [MPC5676RRM].pdf PDF p. 23, 27
      // Verification: File: e200_references/chips/MPC5676R Microcontroller Reference Manual [MPC5676RRM].pdf PDF p. 23, 27
      //   clang/test/Driver/ppc-e200-silicon-aliases.c checks this alias. File: e200_references/chips/MPC5676R Microcontroller Reference Manual [MPC5676RRM].pdf PDF p. 23, 27
      //   This commit did not run that test. File: e200_references/chips/MPC5676R Microcontroller Reference Manual [MPC5676RRM].pdf PDF p. 23, 27
      // File: e200_references/chips/MPC5676R Microcontroller Reference Manual [MPC5676RRM].pdf PDF p. 23, 27
      // Functional Safety: File: e200_references/chips/MPC5676R Microcontroller Reference Manual [MPC5676RRM].pdf PDF p. 23, 27
      //   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/chips/MPC5676R Microcontroller Reference Manual [MPC5676RRM].pdf PDF p. 23, 27
      //   Evidence: Device-to-core configuration traceability. File: e200_references/chips/MPC5676R Microcontroller Reference Manual [MPC5676RRM].pdf PDF p. 23, 27
      //   Review: AI-assisted reference check only. Independent human File: e200_references/chips/MPC5676R Microcontroller Reference Manual [MPC5676RRM].pdf PDF p. 23, 27
      //   review is outstanding. File: e200_references/chips/MPC5676R Microcontroller Reference Manual [MPC5676RRM].pdf PDF p. 23, 27
      .Case("mpc5676r", "e200z760")
      // The name s32r372 selects the compiler model e200z7260n3. The File: none. No architecture PDF defines this object.
      // data sheet and safety manual named for this part are not in the File: none. No architecture PDF defines this object.
      // reference collection, so this check cannot confirm the core. File: none. No architecture PDF defines this object.
      // The S32R274 manual is a different part and is not used here. File: none. No architecture PDF defines this object.
      // File: none. No architecture PDF defines this object.
      // Requirements: File: none. No architecture PDF defines this object.
      //   MISSING - Derived device-specific requirement requires formal File: none. No architecture PDF defines this object.
      //   allocation. File: none. No architecture PDF defines this object.
      // File: none. No architecture PDF defines this object.
      // References: File: none. No architecture PDF defines this object.
      //   NXP: File: none. No architecture PDF defines this object.
      //     SOURCE_MISSING. The previous comment named an S32R372 data File: none. No architecture PDF defines this object.
      //     sheet, Rev. 4, 08/2018, Table 1, and safety manual File: none. No architecture PDF defines this object.
      //     S32R372SM, Rev. 3.1, 08/2018, section 5.6.4. Neither file is File: none. No architecture PDF defines this object.
      //     in e200_references/chips/. Those revision, date, table, and File: none. No architecture PDF defines this object.
      //     section values were not re-established. The manufacturer File: none. No architecture PDF defines this object.
      //     was not confirmed from a file in this collection. File: none. No architecture PDF defines this object.
      // File: none. No architecture PDF defines this object.
      // Applicability: File: none. No architecture PDF defines this object.
      //   Chip: S32R372 File: none. No architecture PDF defines this object.
      //   Silicon: unavailable File: none. No architecture PDF defines this object.
      //   Core: e200z7260n3 in the source mapping. Not confirmed from a File: none. No architecture PDF defines this object.
      //   chip manual in this collection. File: none. No architecture PDF defines this object.
      //   Restrictions: S32R274 is a different part. Its manual is not File: none. No architecture PDF defines this object.
      //   evidence for this alias. File: none. No architecture PDF defines this object.
      // File: none. No architecture PDF defines this object.
      // Errata: File: none. No architecture PDF defines this object.
      //   UNAVAILABLE. No S32R372 mask-set errata file is in File: none. No architecture PDF defines this object.
      //   e200_references/chips/. File: none. No architecture PDF defines this object.
      // File: none. No architecture PDF defines this object.
      // Reference Assessment: File: none. No architecture PDF defines this object.
      //   SOURCE_MISSING File: none. No architecture PDF defines this object.
      // File: none. No architecture PDF defines this object.
      // Verification: File: none. No architecture PDF defines this object.
      //   clang/test/Driver/s32r-cpu.c checks this alias. This commit File: none. No architecture PDF defines this object.
      //   did not run that test. File: none. No architecture PDF defines this object.
      // File: none. No architecture PDF defines this object.
      // Functional Safety: File: none. No architecture PDF defines this object.
      //   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
      //   Evidence: Device-to-core configuration traceability. File: none. No architecture PDF defines this object.
      //   Review: AI-assisted reference check only. Independent human File: none. No architecture PDF defines this object.
      //   review is outstanding. File: none. No architecture PDF defines this object.
      .Case("s32r372", "e200z7260n3")
      // The name mpc5748g is not rewritten to one core in this function. File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      // The manual says this device has two e200z4204n3 cores and one File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      // e200z210n3 core. The rejection text is in ambiguousE200CPU. File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      // File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      // Requirements: File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      //   SRS207 File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      //   IRS052 File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      // File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      // References: File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      //   NXP: File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      //     e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      //     Document: MPC5748GRM File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      //     Revision: Rev. 7.1 File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      //     Date: 01/2019 File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      //     Section: 58.1 Overview of the e200z210n3 and e200z4204n3 cores File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      //     Page: 2867 File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      //     PDF Page: 2867 File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      //     This device uses two e200z4204n3 cores and one e200z210n3 File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      //     core. The page says "this device" and does not repeat the File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      //     orderable MPC5748G. The title page says the manual also File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      //     supports MPC5747C, MPC5748C, MPC5746G, and MPC5747G. File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      // File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      // Applicability: File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      //   Chip: MPC5748G File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      //   Silicon: unavailable File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      //   Core: two e200z4204n3 and one e200z210n3. This function does File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      //   not select either spelling. File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      //   Restrictions: The cited page does not name the orderable, and File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      //   it does not number the cores. The title page lists other File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      //   orderables. File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      // File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      // Errata: File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      //   UNAVAILABLE. No MPC5748G mask-set errata file is in File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      //   e200_references/chips/. File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      // File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      // Reference Assessment: File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      //   SINGLE_PARTIAL File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      // File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      // Verification: File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      //   clang/test/Driver/ppc-e200-ambiguous.c and File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      //   clang/test/Driver/ppc-mpc5748g.c check that this name is File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      //   rejected. This commit did not run those tests. File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      // File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      // Functional Safety: File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      //   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      //   Evidence: Device-to-core configuration traceability. File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      //   Review: AI-assisted reference check only. Independent human File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      //   review is outstanding. File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      // Records the e200 behavior covered by PPCTargetParser.
      // [Req: SRS207]
      // [Req: IRS052]
      // The name mpc5746c is not rewritten to one core in this function. File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      // Table 2-1 calls the main core e200z420n3 and the peripheral core File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      // e200z210n3. Section 61.1 calls those cores one e200z4204n3 and one File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      // e200z210n3, which is the spelling in the rejection text. File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      // File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      // Requirements: File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //   MISSING - Derived device-specific requirement requires formal File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //   allocation. File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      // File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      // References: File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //   NXP: File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //     e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //     Document: MPC5746CRM File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //     Revision: Rev. 6.1 File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //     Date: 01/2019 File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //     Section: 2.1 Introduction, Table 2-1 File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //     Page: 103 File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //     PDF Page: 103 File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //     The page names the MPC5746C. Core0 is e200z420n3. Core1 is File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //     e200z210n3. File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //     Section: 61.1 Overview of the e200z210n3 and e200z4204n3 cores File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //     Page: 2411 File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //     PDF Page: 2411 File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //     This device uses one e200z4204n3 core and one e200z210n3 File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //     core. The title page also lists MPC5744B, MPC5745B, File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //     MPC5746B, MPC5744C, and MPC5745C. File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      // File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      // Applicability: File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //   Chip: MPC5746C File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //   Silicon: unavailable File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //   Core: Table 2-1 says e200z420n3 and e200z210n3. Section 61.1 File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //   says e200z4204n3 and e200z210n3. This function selects neither. File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //   Restrictions: The two sections do not use the same main-core File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //   spelling. The cited pages do not name a silicon mask. File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      // File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      // Errata: File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //   UNAVAILABLE. No MPC5746C mask-set errata file is in File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //   e200_references/chips/. File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      // File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      // Reference Assessment: File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //   SOURCE_CONFLICT File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      // File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      // Verification: File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //   clang/test/Driver/ppc-e200-ambiguous.c checks that this name is File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //   rejected. This commit did not run that test. File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      // File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      // Functional Safety: File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //   Evidence: Device-to-core configuration traceability. File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //   Review: AI-assisted reference check only. Independent human File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //   review is outstanding. File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      .Case("ppc970", "970")
      .Case("G5", "g5")
      .Case("ppca2", "a2")
      .Case("power4", "pwr4")
      .Case("power5", "pwr5")
      .Case("power5x", "pwr5x")
      .Case("power5+", "pwr5+")
      .Case("power6", "pwr6")
      .Case("power6x", "pwr6x")
      .Case("power7", "pwr7")
      .Case("power8", "pwr8")
      .Case("power9", "pwr9")
      .Case("power10", "pwr10")
      .Case("power11", "pwr11")
      .Cases({"powerpc", "powerpc32"}, "ppc")
      .Case("powerpc64", "ppc64")
      .Case("powerpc64le", "ppc64le")
      .Default(CPUName);
}

// This function accepts the cover spelling e200z760n3 as the e200z760 model.
// e200z760RM says the manual supports e200z760n3. The compiler token is e200z760.
// Any other spelling, including e200z7, is returned unchanged.
//
// Requirements:
//   SRS213
//   IRS057
//
// References:
//   Freescale:
//     e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf
//     e200z760RM, Rev. 2, 06/2012
//     Title page
//     PDF p. 1
//     Supports e200z760n3
//
// Applicability:
//   Core token: e200z760. Manual support name: e200z760n3.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   IMPLEMENTATION_DERIVED
//
// Verification:
//   The title page was read.
//   This header commit did not run llvm-lit.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: CPU-name traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines exact E 200 z 760 Spelling for the e200 target.
StringRef exactE200z760Spelling(StringRef CPU) {
  // e200z760RM, Rev. 2, cover (PDF page 1): the manual supports e200z760n3.
  // That cover name and e200z760 are one processor. The comparison is the
  // whole string, so e200z7, e200z759, e200z4, and e200z760n3 with any extra
  // or missing character stay as they were written.
  if (CPU == "e200z760n3")
    return "e200z760";
  return CPU;
}

// This function rejects family names and device names that are not one core.
// AN4802 Table 3 prints e200z420n3 apart from e200z4201n3 and e200z4204n3.
// The e200z7 entry is the family rejection. Each other row was not re-opened here.
//
// Requirements:
//   SRS217
//
// References:
//   Freescale:
//     e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
//     AN4802, Rev 0, 10/2013
//     Table 3, p. 4
//     PDF p. 4
//     e200z420n3, e200z4201n3, and e200z4204n3 are different rows
//
// Applicability:
//   Rejected spellings. Exact processor models are not in this table.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_PARTIAL
//
// Verification:
//   AN4802 page 4 was read. The other rejection rows were not re-opened.
//   This header commit did not run llvm-lit.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Rejected-name traceability.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines ambiguous E 200 CPU for the e200 target.
const E200AmbiguousCPU *ambiguousE200CPU(StringRef CPU) {
  // Whole-string match. e200z446n3, e200z759n3 and e200z760 are processors
  // and are not in this table. e200z4RM Rev. 0 supports e200z446n3. The
  // e200z7 manuals in this tree are e200z759n3CRM and e200z760RM. MPC5777C
  // and MPC5777M are different parts; the M data sheet names more than one
  // application-core architecture.
  // Reference:
  //   Document: Qorivva MPC57xx e200zx Core Differences
  //   Document ID: AN4802 Rev. 0
  //   File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  //   Table: Table 2 (MPC57xx core summary)
  //   Behavior: Heterogeneous parts and family names do not select one ISA.
  static const E200AmbiguousCPU Table[] = {
      {"e200z4", "specify an exact supported e200z4 processor variant",
       "supported variants: e200z4201n3, e200z4204n3, e200z4251n3, "
       "e200z4256n3, e200z425n3, e200z446n3, e200z448n3, e200z4d"},
      {"e200z7", "specify an exact supported e200z7 processor variant",
       "supported variants: e200z710n3, e200z7260n3, e200z759n3, e200z760"},
      // The name e200z420 is rejected because it does not say which File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      // core. AN4802 Table 2 shows e200z420n3 on the MPC5744K, a File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      // different spelling from e200z4201n3 and e200z4204n3. The note's File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      // S32R274 Core_0 label was not checked, because that manual does File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      // not open. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      // File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      // Requirements: File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //   SRS207 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      // File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      // References: File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //   NXP: File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //     e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //     Document: AN4802 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //     Revision: Rev 0 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //     Date: 10/2013 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //     Section: 1.1 MPC57xx core instantiations, Table 2 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //     Page: 2 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //     PDF Page: 2 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //     MPC5744K revision 1, marked with footnote 3, has Core 0 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //     e200z420n3. MPC5744P revision 1 has Core 0 e200z4201n3. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //     MPC5748G revision 1 has Core 0 and Core 1 e200z4204n3. The File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //     table does not name the S32R274. Original publisher: File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //     Freescale Semiconductor. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //     e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //     Document: S32R274RM File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //     Revision: unavailable File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //     Date: unavailable File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //     Section: unavailable File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //     Page: unavailable File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //     PDF Page: unavailable File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //     pdftotext reports a broken file and cannot read a page. The File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //     previous comment named Rev. 4, 05/2018, section 13.2 and File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //     Table 13-1. Those values were not re-established. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      // File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      // Applicability: File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //   Chip: S32R274 in the diagnostic text. AN4802 instead names File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //   the MPC5744K, MPC5744P, and MPC5748G for these spellings. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //   Silicon: unavailable for the S32R274 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //   Core: the note lists e200z4201n3 and e200z4204n3. AN4802 also File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //   shows e200z420n3 on the MPC5744K. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //   Restrictions: The S32R274 Core_0 label is not confirmed. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      // File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      // Errata: File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //   UNAVAILABLE. No readable S32R274 mask-set errata file is in File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //   e200_references/chips/. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      // File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      // Reference Assessment: File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //   SOURCE_MISSING File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      // File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      // Verification: File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //   No driver test that names -mcpu=e200z420 was found in the File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //   files searched. This commit did not run the driver tests. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      // File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      // Functional Safety: File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //   Evidence: Device-to-core configuration traceability. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //   Review: AI-assisted reference check only. Independent human File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //   review is outstanding. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      // Records the e200 behavior covered by PPCTargetParser.
      // [Req: SRS207]

      {"e200z420", "specify an exact supported e200z420 processor variant",
       "supported variants: e200z4201n3 (S32R274 Core_0), e200z4204n3"},
      {"e200z4201", "the exact name is e200z4201n3",
       "supported variants: e200z4201n3"},
      {"e200z7260", "the exact name is e200z7260n3",
       "supported variants: e200z7260n3"},
      // The name s32r274 is rejected because the diagnostic says it has File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      // more than one programmable core. The S32R274 reference manual File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      // in this collection does not open, so the core list was not File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      // checked against a readable page. File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      // File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      // Requirements: File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //   MISSING - Derived device-specific requirement requires formal File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //   allocation. File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      // File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      // References: File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //   NXP: File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //     e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //     Document: S32R274RM File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //     Revision: unavailable File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //     Date: unavailable File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //     Section: unavailable File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //     Page: unavailable File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //     PDF Page: unavailable File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //     pdftotext reports a broken file and cannot read a page. An File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //     earlier comment names Rev. 4, 05/2018, section 13.2 and File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //     Table 13-1. Those values were not re-established. The File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //     manufacturer was not confirmed from a readable file. File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      // File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      // Applicability: File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //   Chip: S32R274 File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //   Silicon: unavailable File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //   Core: the diagnostic names e200z7260n3, e200z4201n3, and File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //   e200z419. None of those names was confirmed from a readable File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //   page of this manual. File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //   Restrictions: S32R372 is a different part. File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      // File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      // Errata: File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //   UNAVAILABLE. No readable S32R274 mask-set errata file is in File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //   e200_references/chips/. File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      // File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      // Reference Assessment: File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //   SOURCE_MISSING File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      // File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      // Verification: File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //   clang/test/Driver/s32r-cpu.c checks that this name is File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //   rejected. This commit did not run that test. File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      // File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      // Functional Safety: File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //   Evidence: Device-to-core configuration traceability. File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //   Review: AI-assisted reference check only. Independent human File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //   review is outstanding. File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      {"s32r274",
       "microcontroller 's32r274' contains multiple programmable CPU "
       "architectures; select an exact CPU implementation using -mcpu=",
       "supported variants: e200z7260n3 (Core_1 and Core_2), e200z4201n3 "
       "(Core_0); e200z419 is the Core_0 lockstep checker and is not a "
       "compiler target"},
      // The name e200z419 is rejected as the S32R274 lockstep checker. File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      // The S32R274 reference manual in this collection does not open, File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      // so that checker role was not checked against a readable page. File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      // File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      // Requirements: File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //   MISSING - Derived device-specific requirement requires formal File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //   allocation. File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      // File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      // References: File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //   NXP: File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //     e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //     Document: S32R274RM File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //     Revision: unavailable File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //     Date: unavailable File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //     Section: unavailable File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //     Page: unavailable File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //     PDF Page: unavailable File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //     pdftotext reports a broken file and cannot read a page. The File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //     manufacturer was not confirmed from a readable file. File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      // File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      // Applicability: File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //   Chip: S32R274 File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //   Silicon: unavailable File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //   Core: e200z419 in the diagnostic text. Not confirmed from a File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //   readable page. File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //   Restrictions: This row does not make e200z419 a compiler File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //   target. File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      // File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      // Errata: File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //   UNAVAILABLE. No readable S32R274 mask-set errata file is in File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //   e200_references/chips/. File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      // File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      // Reference Assessment: File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //   SOURCE_MISSING File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      // File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      // Verification: File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //   clang/test/Driver/s32r-cpu.c checks this name. This commit File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //   did not run that test. File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      // File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      // Functional Safety: File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //   Evidence: Device-to-core configuration traceability. File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //   Review: AI-assisted reference check only. Independent human File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      //   review is outstanding. File: e200_references/chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf PDF p. unavailable
      {"e200z419",
       "CPU 'e200z419' is the S32R274 Core_0 lockstep checker and is not an "
       "independently programmable compiler target",
       "use -mcpu=e200z4201n3 for S32R274 Core_0"},
      {"e200z759", "the exact name is e200z759n3",
       "supported variants: e200z759n3"},
      // The name mpc5748g is rejected, and the note names two core File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      // spellings. Section 58.1 says this device has two e200z4204n3 File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      // cores and one e200z210n3 core, and it does not number them. File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      // File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      // Requirements: File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      //   SRS207 File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      //   IRS052 File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      // File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      // References: File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      //   NXP: File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      //     e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      //     Document: MPC5748GRM File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      //     Revision: Rev. 7.1 File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      //     Date: 01/2019 File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      //     Section: 58.1 Overview of the e200z210n3 and e200z4204n3 cores File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      //     Page: 2867 File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      //     PDF Page: 2867 File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      //     This device uses two e200z4204n3 cores and one e200z210n3 File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      //     core. The page says "this device" and does not repeat the File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      //     orderable. The title page also lists MPC5747C, MPC5748C, File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      //     MPC5746G, and MPC5747G. File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      // File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      // Applicability: File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      //   Chip: MPC5748G File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      //   Silicon: unavailable File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      //   Core: two e200z4204n3 and one e200z210n3. The note's Core 0/1 File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      //   and Core 2 labels are not on the cited page. File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      //   Restrictions: The cited page does not name the orderable. File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      // File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      // Errata: File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      //   UNAVAILABLE. No MPC5748G mask-set errata file is in File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      //   e200_references/chips/. File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      // File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      // Reference Assessment: File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      //   SINGLE_PARTIAL File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      // File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      // Verification: File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      //   clang/test/Driver/ppc-e200-ambiguous.c checks this note. This File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      //   commit did not run that test. File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      // File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      // Functional Safety: File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      //   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      //   Evidence: Device-to-core configuration traceability. File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      //   Review: AI-assisted reference check only. Independent human File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      //   review is outstanding. File: e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf PDF p. 2867
      {"mpc5748g",
       "microcontroller 'mpc5748g' contains multiple programmable CPU "
       "architectures; select an exact CPU implementation using -mcpu=",
       "supported variants: e200z4204n3 (Core 0/1), e200z210n3 (Core 2)"},
      // The name mpc5746c is rejected, and the note names e200z4204n3 File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      // and e200z210n3. Table 2-1 instead calls the main core File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      // e200z420n3, while section 61.1 uses the note's spelling. File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      // File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      // Requirements: File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //   MISSING - Derived device-specific requirement requires formal File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //   allocation. File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      // File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      // References: File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //   NXP: File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //     e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //     Document: MPC5746CRM File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //     Revision: Rev. 6.1 File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //     Date: 01/2019 File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //     Section: 2.1 Introduction, Table 2-1 File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //     Page: 103 File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //     PDF Page: 103 File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //     The page names the MPC5746C. Core0 is e200z420n3. Core1 is File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //     e200z210n3. File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //     Section: 61.1 Overview of the e200z210n3 and e200z4204n3 cores File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //     Page: 2411 File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //     PDF Page: 2411 File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //     This device uses one e200z4204n3 core and one e200z210n3 File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //     core. File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      // File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      // Applicability: File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //   Chip: MPC5746C File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //   Silicon: unavailable File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //   Core: the note matches section 61.1. Table 2-1 prints File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //   e200z420n3 for the main core. File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //   Restrictions: The two sections do not use the same main-core File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //   spelling. The code was not changed. File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      // File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      // Errata: File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //   UNAVAILABLE. No MPC5746C mask-set errata file is in File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //   e200_references/chips/. File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      // File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      // Reference Assessment: File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //   SOURCE_CONFLICT File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      // File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      // Verification: File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //   clang/test/Driver/ppc-e200-ambiguous.c checks this note. This File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //   commit did not run that test. File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      // File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      // Functional Safety: File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //   Evidence: Device-to-core configuration traceability. File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //   Review: AI-assisted reference check only. Independent human File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      //   review is outstanding. File: e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf PDF p. 103, 2411
      {"mpc5746c",
       "microcontroller 'mpc5746c' contains multiple programmable CPU "
       "architectures; select an exact CPU implementation using -mcpu=",
       "supported variants: e200z4204n3, e200z210n3"},
      // The name mpc5777 is rejected because the C and M parts use File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      // different cores. The C manual lists e200z759n3 computational File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      // cores. The M manual's Table 7-1 lists e200z710n3 main cores and File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      // an e200z425Bn3 peripheral core. File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      // File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      // Requirements: File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //   SRS238 File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      // File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      // References: File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //   NXP: File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //     e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //     Document: MPC5777CRM File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //     Revision: Rev. 8 File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //     Date: 11/2016 on the cited page File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //     Section: 6.1 Core complex, Table 6-1 File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //     Page: 169 File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //     PDF Page: 187 File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //     Core0 and Core1 are e200z759n3. The checker core is e200z758. File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //     e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //     Document: MPC5777MRM File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //     Revision: Rev. 4 on the cited pages. The file cover is the File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //     Rev. 4.3, 01/2017 set. PDF pages 2 through 56 are Rev. 4.3 File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //     front matter and do not name these cores. File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //     Date: 04/2015 on the cited pages File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //     Section: 7.2 Core modules, Table 7-1 File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //     Page: 195 File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //     PDF Page: 251 File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //     Main Core_0 and Main Core_1 are e200z710n3. Checker Core_0s File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //     is e200z709. Peripheral Core_2 is e200z425Bn3. File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //     Section: 2.1 MPC5777M microcontroller, Table 2-1 File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //     Page: 115 File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //     PDF Page: 171 File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //     The same Rev. 4 manual prints Core0 and Core1 as e200z710, File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //     the checker as e200z709, and Core2 as e200z425. File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      // File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      // Applicability: File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //   Chip: MPC5777C and MPC5777M File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //   Silicon: unavailable File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //   Core: e200z759n3 on the C part. e200z710n3 and e200z425Bn3 on File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //   the M part in Table 7-1. File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //   Restrictions: Table 2-1 of the M manual drops the n3 and B File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //   suffixes. This row does not select either part. File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      // File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      // Errata: File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //   NOT_ASSESSED. The MPC5777C mask-set reports were not searched File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //   again for this comparison. No MPC5777M mask-set errata file File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //   was checked for this row. File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      // File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      // Reference Assessment: File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //   MULTI_VERIFIED File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      // File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      // Verification: File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //   clang/test/Driver/ppc-e200-ambiguous.c checks this note. This File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //   commit did not run that test. File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      // File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      // Functional Safety: File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //   Evidence: Device-to-core configuration traceability. File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //   Review: AI-assisted reference check only. Independent human File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //   review is outstanding. File: e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf PDF p. 187; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      // Records the e200 behavior covered by PPCTargetParser.
      // [Req: SRS238]

      {"mpc5777", "MPC5777C and MPC5777M are different parts",
       "supported variants: mpc5777c (application cores are e200z759n3); "
       "mpc5777m does not name one instruction set"},
      // The name mpc5777m is rejected, and the note names e200z710n3 File: e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      // and e200z425Bn3. Table 7-1 uses those names for the main cores File: e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      // and the peripheral core. Table 2-1 prints e200z710 and e200z425, File: e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      // and the pages searched do not show e200z720n3. File: e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      // File: e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      // Requirements: File: e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //   SRS238 File: e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      // File: e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      // References: File: e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //   NXP: File: e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //     e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf File: e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //     Document: MPC5777MRM File: e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //     Revision: Rev. 4 on the cited pages. The file cover is the File: e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //     Rev. 4.3, 01/2017 set. File: e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //     Date: 04/2015 on the cited pages File: e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //     Section: 7.2 Core modules, Table 7-1 File: e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //     Page: 195 File: e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //     PDF Page: 251 File: e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //     Main Core_0 and Main Core_1 are e200z710n3. Peripheral File: e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //     Core_2 is e200z425Bn3. Checker Core_0s is e200z709. File: e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //     Section: 2.1 MPC5777M microcontroller, Table 2-1 File: e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //     Page: 115 File: e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //     PDF Page: 171 File: e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //     Core0 and Core1 are printed as e200z710. Core2 is printed File: e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //     as e200z425. File: e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      // File: e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      // Applicability: File: e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //   Chip: MPC5777M File: e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //   Silicon: unavailable File: e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //   Core: e200z710n3 and e200z425Bn3 in Table 7-1. The note also File: e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //   says preproduction e200z720n3 is out of scope. File: e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //   Restrictions: Table 2-1 drops the n3 and B suffixes. A search File: e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //   of PDF pages 1 through 1200 did not find e200z720n3. That File: e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //   search did not cover the rest of the file. File: e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      // File: e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      // Errata: File: e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //   UNAVAILABLE. No MPC5777M mask-set errata file is in File: e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //   e200_references/chips/. File: e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      // File: e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      // Reference Assessment: File: e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //   SINGLE_PARTIAL File: e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      // File: e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      // Verification: File: e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //   clang/test/Driver/ppc-e200-ambiguous.c checks this name. This File: e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //   commit did not run that test. File: e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      // File: e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      // Functional Safety: File: e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //   Evidence: Device-to-core configuration traceability. File: e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //   Review: AI-assisted reference check only. Independent human File: e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      //   review is outstanding. File: e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251, 171
      // Records the e200 behavior covered by PPCTargetParser.
      // [Req: SRS238]

      {"mpc5777m",
       "microcontroller 'mpc5777m' contains multiple programmable CPU "
       "architectures; select an exact CPU implementation using -mcpu=",
       "supported production cores: e200z710n3 (application), e200z425Bn3 "
       "(I/O); preproduction e200z720n3 is out of scope"},
      // The name e200z720n3 is rejected as out of scope. Table 2 says File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      // MPC5777M revision 1 uses that core for Core 0 and Core 1, and File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      // footnote 3 says that revision is not intended for production. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      // Table 3 prints the same revision as 1.0, and prints revision File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      // 2.0 Core 0 and Core 1 as e200z710n3. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      // File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      // Requirements: File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //   SRS238 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      // File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      // References: File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //   NXP: File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //     e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //     Document: AN4802 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //     Revision: Rev 0 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //     Date: 10/2013 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //     Section: 1.1 MPC57xx core instantiations, Table 2 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //     Page: 2 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //     PDF Page: 2 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //     MPC5777M revision 1, marked with footnote 3, has Core 0 and File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //     Core 1 as e200z720n3. The lock-step core on that row is File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //     Core 0 (e200z719). Footnote 3 says this revision is not File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //     intended for production. Original publisher: Freescale File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //     Semiconductor. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //     Section: 2 Differences between MPC57xx e200zx cores, Table 3 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //     Page: 4 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //     PDF Page: 4 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //     MPC5777M 1.0 Core 0/1 is e200z720n3. MPC5777M 2.0 Core 0/1 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //     is e200z710n3. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      // File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      // Applicability: File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //   Chip: MPC5777M File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //   Silicon: revision 1 / 1.0. Footnote 3 says it is not intended File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //   for production. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //   Core: e200z720n3 on Core 0 and Core 1 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //   Restrictions: This row does not make e200z720n3 a compiler File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //   target. The revision 2 row of Table 2 uses e200z710n3 instead. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      // File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      // Errata: File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //   UNAVAILABLE. No MPC5777M mask-set errata file is in File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //   e200_references/chips/. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      // File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      // Reference Assessment: File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //   SINGLE_VERIFIED File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      // File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      // Verification: File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //   clang/test/Driver/ppc-e200-ambiguous.c checks this name. This File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //   commit did not run that test. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      // File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      // Functional Safety: File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //   Evidence: Device-to-core configuration traceability. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //   Review: AI-assisted reference check only. Independent human File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //   review is outstanding. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      // Records the e200 behavior covered by PPCTargetParser.
      // [Req: SRS238]

      {"e200z720n3",
       "CPU 'e200z720n3' is the preproduction MPC5777M revision 1.0 "
       "application core (AN4802 Table 2) and is out of scope",
       "use -mcpu=e200z710n3 for production MPC5777M revision 2.0"},

      // The name e200z709 is rejected because it is the lock-step File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251
      // checker, not an independent core. AN4802 Table 2 puts e200z709 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251
      // on the MPC5777M revision 2 lock-step column for Core 0. The File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251
      // MPC5777M manual's Table 7-1 also calls Checker Core_0s an File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251
      // e200z709 in lock step with Main Core_0. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251
      // File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251
      // Requirements: File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251
      //   SRS238 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251
      // File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251
      // References: File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251
      //   NXP: File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251
      //     e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251
      //     Document: AN4802 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251
      //     Revision: Rev 0 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251
      //     Date: 10/2013 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251
      //     Section: 1.1 MPC57xx core instantiations File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251
      //     Page: 2 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251
      //     PDF Page: 2 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251
      //     The lock-step core cannot be used as an independent core. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251
      //     Table 2, same page: MPC5777M revision 2 lock-step column is File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251
      //     Core 0 (e200z709). Table 3, printed page 4, PDF page 4, File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251
      //     prints MPC5777M 2.0 Core 0/1 as e200z710n3. Original File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251
      //     publisher: Freescale Semiconductor. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251
      //     e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251
      //     Document: MPC5777MRM File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251
      //     Revision: Rev. 4 on the cited page. The file cover is the File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251
      //     Rev. 4.3, 01/2017 set. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251
      //     Date: 04/2015 on the cited page File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251
      //     Section: 7.2 Core modules, Table 7-1 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251
      //     Page: 195 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251
      //     PDF Page: 251 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251
      //     Checker Core_0s uses an e200z709 core and, when enabled, File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251
      //     runs in lock step with Main Core_0. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251
      // File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251
      // Applicability: File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251
      //   Chip: MPC5777M File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251
      //   Silicon: revision 2 / 2.0 in AN4802. The cited manual page File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251
      //   does not repeat that revision. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251
      //   Core: e200z709 lock-step checker for Core 0 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251
      //   Restrictions: This row does not make e200z709 a compiler File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251
      //   target. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251
      // File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251
      // Errata: File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251
      //   UNAVAILABLE. No MPC5777M mask-set errata file is in File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251
      //   e200_references/chips/. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251
      // File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251
      // Reference Assessment: File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251
      //   MULTI_VERIFIED File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251
      // File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251
      // Verification: File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251
      //   clang/test/Driver/ppc-e200-ambiguous.c checks this name. This File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251
      //   commit did not run that test. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251
      // File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251
      // Functional Safety: File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251
      //   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251
      //   Evidence: Device-to-core configuration traceability. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251
      //   Review: AI-assisted reference check only. Independent human File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251
      //   review is outstanding. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2; e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf PDF p. 251
      // Records the e200 behavior covered by PPCTargetParser.
      // [Req: SRS238]

      {"e200z709",
       "CPU 'e200z709' is the MPC5777M revision 2.0 lockstep checker and is "
       "not an independently programmable compiler target",
       "use -mcpu=e200z710n3 for the application cores"},
      // The name e200z719 is rejected as the preproduction lock-step File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      // checker. AN4802 Table 2 says MPC5777M revision 1, which footnote File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      // 3 says is not intended for production, has lock-step Core 0 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      // (e200z719). Table 3 prints that device revision as 1.0 for the File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      // e200z720n3 cores and does not repeat this checker name. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      // File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      // Requirements: File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //   SRS238 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      // File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      // References: File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //   NXP: File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //     e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //     Document: AN4802 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //     Revision: Rev 0 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //     Date: 10/2013 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //     Section: 1.1 MPC57xx core instantiations, Table 2 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //     Page: 2 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //     PDF Page: 2 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //     MPC5777M revision 1, marked with footnote 3, lists the File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //     lock-step core as Core 0 (e200z719). Footnote 3 says this File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //     revision is not intended for production. Section 1.1 says File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //     the lock-step core cannot be used as an independent core. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //     Original publisher: Freescale Semiconductor. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //     Section: 2 Differences between MPC57xx e200zx cores, Table 3 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //     Page: 4 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //     PDF Page: 4 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //     MPC5777M 1.0 Core 0/1 is e200z720n3. That table does not File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //     print e200z719. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      // File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      // Applicability: File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //   Chip: MPC5777M File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //   Silicon: revision 1 / 1.0. Footnote 3 says it is not intended File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //   for production. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //   Core: e200z719 lock-step checker for Core 0 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //   Restrictions: This row does not make e200z719 a compiler File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //   target. Table 3 does not print this name. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      // File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      // Errata: File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //   UNAVAILABLE. No MPC5777M mask-set errata file is in File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //   e200_references/chips/. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      // File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      // Reference Assessment: File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //   SINGLE_VERIFIED File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      // File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      // Verification: File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //   clang/test/Driver/ppc-e200-ambiguous.c checks this name. This File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //   commit did not run that test. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      // File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      // Functional Safety: File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //   Evidence: Device-to-core configuration traceability. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //   Review: AI-assisted reference check only. Independent human File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      //   review is outstanding. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 2, 4
      // Records the e200 behavior covered by PPCTargetParser.
      // [Req: SRS238]

      {"e200z719",
       "CPU 'e200z719' is the preproduction MPC5777M revision 1.0 lockstep "
       "checker and is out of scope",
       "use -mcpu=e200z710n3 for production MPC5777M revision 2.0"},
  };
  for (const E200AmbiguousCPU &Row : Table)
    if (Row.Name == CPU)
      return &Row;
  return nullptr;
}

void fillValidCPUList(SmallVectorImpl<StringRef> &Values) {
  for (const auto &C : PPCCPUInfo)
    Values.emplace_back(C.Name);
}

void fillValidTuneCPUList(SmallVectorImpl<StringRef> &Values) {
  for (const auto &C : PPCCPUInfo)
    Values.emplace_back(C.Name);
}

bool isValidCPU(StringRef CPU) {
  // Adds the e200 behavior in isValidCPU.
  const CPUInfo *Info = getCPUInfoByName(exactE200z760Spelling(CPU));
  if (!Info)
    return false;
  return true;
}

StringRef getNormalizedPPCTargetCPU(const Triple &T, StringRef CPUName) {
  if (!CPUName.empty()) {
    if (CPUName == "native") {
      StringRef CPU = sys::getHostCPUName();
      if (!CPU.empty() && CPU != "generic")
        return CPU;
    }

    // normalizeCPUName is the high-level rewriter (power7, mpc5744p). The
    // e200z760 cover spelling is an exact full-string match after that, not
    // a case in that rewriter.
    // [Req: SRS213]
    // [Req: IRS057]

    // Adds the e200 behavior in getNormalizedPPCTargetCPU.
    // [Req: SRS213]
    // [Req: IRS057]
    StringRef CPU = exactE200z760Spelling(normalizeCPUName(CPUName));
    if (CPU != "generic" && CPU != "native")
      return CPU;
  }

  // LLVM may default to generating code for the native CPU, but, like gcc, we
  // default to a more generic option for each architecture. (except on AIX)
  if (T.isOSAIX())
    return "pwr7";
  else if (T.getArch() == Triple::ppc64le)
    return "ppc64le";
  else if (T.getArch() == Triple::ppc64)
    return "ppc64";

  return "ppc";
}

StringRef getNormalizedPPCTuneCPU(const Triple &T, StringRef CPUName) {
  return getNormalizedPPCTargetCPU(T, CPUName);
}

std::optional<StringMap<bool>> getPPCDefaultTargetFeatures(const Triple &T,
                                                           StringRef CPU) {
  // The feature table names the one e200z760 model, not the cover spelling.
  // [Req: SRS213]
  // [Req: IRS057]

  // Adds the e200 behavior in getPPCDefaultTargetFeatures.
  // [Req: SRS213]
  // [Req: IRS057]
  CPU = exactE200z760Spelling(CPU);
  std::optional<StringMap<bool>> FeaturesOpt = getCPUDefaultTargetFeatures(
      CPU, BasicFeatureStrTab, BasicPPCSubTypeKV, BasicPPCFeatureKV);

  if (!FeaturesOpt.has_value())
    return std::nullopt;

  StringMap<bool> Features = FeaturesOpt.value();
  // FIXME: We need to check for the processor model 8548, since the backend
  // does not support this processor. When this processor model is implemented
  // within the backend, the following code can be removed.
  if (CPU == "8548")
    Features["spe"] = true;

  // The target feature `quadword-atomics` is only supported for 64-bit
  // POWER8 and above.
  if (!T.isArch64Bit()) {
    auto It = Features.find("quadword-atomics");
    if (It != Features.end())
      It->second = false;
  }
  return Features;
}

bool isValidFeatureName(StringRef Name) {
  return findInBasicSubtargetKV(Name, BasicFeatureStrTab,
                                ArrayRef(BasicPPCFeatureKV));
}

bool canDisableFeatureOnAIX(StringRef Name) {
  return llvm::StringSwitch<bool>(Name)
#define PPC_AIX_CLONES_FEATURE(FEATURE_NAME, _, CAN_DISABLE, ___)              \
  .Case(FEATURE_NAME, CAN_DISABLE)
#include "llvm/TargetParser/PPCTargetParser.def"
      .Default(false);
}

} // namespace PPC
} // namespace llvm
