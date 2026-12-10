//===-- PPCScheduleE200z4204.td - e200z4204n3 Scheduling -*- tablegen -*-===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//
//
// The PPCE200Z4204Model header says the MPC5748G and the
// MPC5746C use an e200z4204n3 that is dual issue.
// MPC5748GRM section 58.1 says this device uses two
// e200z4204n3 cores and that the z4204n3 core is dual issue.
// MPC5746CRM section 61.1 says this device uses one
// e200z4204n3 core and that the z4204n3 core is dual issue,
// and neither page numbers that core as Core 0/1.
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
//     This device uses two e200z4204n3 cores. The z4204n3
//     core is dual issue. The page does not number the cores
//     Core 0 and Core 1 and does not name a silicon revision.
//     The cited page names NXP as the publisher.
//     chips/MPC5746C Reference Manual [MPC5746CRM].pdf
//     Document: MPC5746CRM
//     Revision: Rev. 6.1
//     Date: 01/2019
//     Section: 61.1 Overview of the e200z210n3 and
//     e200z4204n3 cores
//     Page: 2411
//     PDF Page: 2411
//     This device uses one e200z4204n3 core. The z4204n3
//     core is dual issue. The page does not number that core
//     Core 0 or Core 1 and does not name a silicon revision.
//     The cited page names NXP as the publisher. The set
//     cover also lists MPC5744B, MPC5745B, MPC5746B,
//     MPC5744C, and MPC5745C.
//     cores/MPC57xx e200zx Core Differences [AN4802].pdf
//     Document: AN4802
//     Revision: Rev 0
//     Date: 10/2013
//     Section: Table 3
//     Page: 4
//     PDF Page: 4
//     The MPC5748G revision 1.0 row lists e200z4204n3 and
//     Dual. The core-number cell is split across lines, so it
//     is not cited as Core 0/1. Revision 1.0 is not a silicon
//     mask. The page names Freescale as the publisher. This
//     is a core note beside the chip manuals.
//
// Applicability:
//   Chip: MPC5748G and MPC5746C
//   Silicon: unavailable
//   Core: e200z4204n3
//   Restrictions: The model lines are unchanged. The chip
//   pages do not print a per-instruction latency table.
//
// Errata:
//   UNAVAILABLE. No mask-set errata file was opened for this
//   comment.
//
// Reference Assessment:
//   SINGLE_PARTIAL
//
// Verification:
//   The model lines are unchanged. This commit did not run a test.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Device-to-core configuration traceability.
//   Review: AI-assisted reference check only. Independent human
//   review is outstanding.
//
//===----------------------------------------------------------------------===//

// PPCE200Z4204Model is the scheduling model.
// This model records issue width. It is not a cycle-accurate latency table.
// CompleteModel stays as written. The latency numbers were not re-read from a manual in this pass.
//
// Requirements:
//   N/A - Internal LLVM implementation detail.
//
// References:
//   None.
//
// Applicability:
//   Internal scheduling model.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   IMPLEMENTATION_DERIVED
//
// Verification:
//   The model definition was read. llvm-lit was not run.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Model classification.
//   Review: AI-assisted reference check only. Independent review outstanding.
// Defines the PPCE200Z4204Model scheduling model.
def PPCE200Z4204Model : SchedMachineModel {
  // IssueWidth is 2. Section 58.1 says the z4204n3 core is
  // dual-issue. AN4802 prints the MPC5748G row as
  // e200z4204n3 and Dual.
  //
  // Requirements:
  //   MISSING - Derived device-specific requirement requires formal
  //   allocation.
  //
  // References:
  //   NXP:
  //     chips/MPC5748G Reference Manual [MPC5748GRM].pdf
  //     Document: MPC5748G Reference Manual
  //     Revision: Rev. 7.1
  //     Date: 01/2019
  //     Section: 58.1 Overview of the e200z210n3 and e200z4204n3 cores
  //     Page: 2867
  //     PDF Page: 2867
  //     The z4204n3 core is a dual-issue core. This device
  //     uses two of those cores.
  //     cores/MPC57xx e200zx Core Differences [AN4802].pdf
  //     Document: AN4802
  //     Revision: Rev 0
  //     Date: 10/2013
  //     Section: Table 3
  //     Page: 4
  //     PDF Page: 4
  //     The MPC5748G revision 1.0 row lists e200z4204n3 and
  //     Dual. The footer names Freescale Semiconductor.
  //     The 1.0 value is that table column, not a silicon mask.
  //
  // Applicability:
  //   Chip: MPC5748G
  //   Silicon: unavailable
  //   Core: e200z4204n3
  //   Restrictions: IssueWidth stays 2.
  //
  // Errata:
  //   UNAVAILABLE. No mask-set errata file was opened.
  //
  // Reference Assessment:
  //   SINGLE_VERIFIED
  //
  // Verification:
  //   IssueWidth was not changed. This commit did not run a
  //   test.
  //
  // Functional Safety:
  //   Objective: ASIL-D / SIL 4 tool qualification support.
  //   Evidence: Device-to-core configuration traceability.
  //   Review: AI-assisted reference check only. Independent human
  //   review is outstanding.
  //
  let IssueWidth = 2;
  let CompleteModel = 0;
}
