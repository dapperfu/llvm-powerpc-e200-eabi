//===-- PPCScheduleE200z210.td - e200z210n3 Scheduling -*- tablegen -*-===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//
//
// The PPCE200Z210Model header says the MPC5748G and the
// MPC5746C use an e200z210n3 that is single issue.
// MPC5748GRM section 58.1 and MPC5746CRM section 61.1
// each say this device uses one e200z210n3 core and that the
// z210n3 core is single issue. AN4802 Table 3 prints Core 2
// for the MPC5748G revision 1.0 row, and the chip pages do
// not number that core.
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
//     This device uses one e200z210n3 core. The z210n3 core
//     is single issue. The page does not number it Core 2
//     and does not name a silicon revision. The cited page
//     names NXP as the publisher.
//     chips/MPC5746C Reference Manual [MPC5746CRM].pdf
//     Document: MPC5746CRM
//     Revision: Rev. 6.1
//     Date: 01/2019
//     Section: 61.1 Overview of the e200z210n3 and
//     e200z4204n3 cores
//     Page: 2411
//     PDF Page: 2411
//     This device uses one e200z210n3 core. The z210n3 core
//     is single issue. The page does not number it Core 2
//     and does not name a silicon revision. The cited page
//     names NXP as the publisher.
//     cores/MPC57xx e200zx Core Differences [AN4802].pdf
//     Document: AN4802
//     Revision: Rev 0
//     Date: 10/2013
//     Section: Table 3
//     Page: 3
//     PDF Page: 3
//     The MPC5748G revision 1.0 Core 2 row lists e200z210n3
//     and Single. Revision 1.0 is not a silicon mask. The
//     page does not print an MPC5746C row for this core. The
//     page names Freescale as the publisher. This is a core
//     note beside the chip manuals.
//
// Applicability:
//   Chip: MPC5748G and MPC5746C
//   Silicon: unavailable
//   Core: e200z210n3
//   Restrictions: The model lines are unchanged.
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

// PPCE200Z210Model is the scheduling model.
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
// Defines the PPCE200Z210Model scheduling model.
def PPCE200Z210Model : SchedMachineModel {
  // IssueWidth is 1. Section 58.1 says the z210n3 core is
  // single-issue. AN4802 prints the MPC5748G Core 2 row as
  // e200z210n3 and Single.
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
  //     The z210n3 core is a single-issue core. The page does
  //     not number Core 2.
  //     cores/MPC57xx e200zx Core Differences [AN4802].pdf
  //     Document: AN4802
  //     Revision: Rev 0
  //     Date: 10/2013
  //     Section: Table 3
  //     Page: 3
  //     PDF Page: 3
  //     The MPC5748G revision 1.0 Core 2 row lists e200z210n3
  //     and Single. The footer names Freescale Semiconductor.
  //     The 1.0 value is that table column, not a silicon mask.
  //
  // Applicability:
  //   Chip: MPC5748G
  //   Silicon: unavailable
  //   Core: AN4802 names Core 2 as e200z210n3.
  //   Restrictions: IssueWidth stays 1.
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
  let IssueWidth = 1;
  // No authorized document gives instruction timing for the File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 3
  // e200z210n3, so this model has no latency data. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 3
  // Reference Part Number: AN4802 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 3
  // Reference Location: Section 2.1, Table 3, page 3 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 3
  // Reference Revision: Rev 0, 10/2013 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 3
  // Engineering Note: e200z0 timing is not reused for this core. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 3
  // FIXME: Authoritative core reference required. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 3
  let CompleteModel = 0;
}
