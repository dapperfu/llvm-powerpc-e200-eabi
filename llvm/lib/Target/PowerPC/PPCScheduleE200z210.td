//===-- PPCScheduleE200z210.td - e200z210n3 Scheduling -*- tablegen -*-===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//
//
// EDUCATED GUESS (not cycle-accurate; CompleteModel = 0):
//   Document: Qorivva MPC57xx e200zx Core Differences
//   Document ID: AN4802 Rev. 0
//   File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
//   Table: Table 3 (e200zx cores instruction differences)
//   Behavior: MPC5748G / MPC5746C Core 2 e200z210n3 is Single Issue.
//   No per-instruction latency table for this exact core is in
//   e200_references/. IssueWidth = 1 is taken from that Single Issue cell
//   only. Latencies are not invented.
//
//===----------------------------------------------------------------------===//

def PPCE200Z210Model : SchedMachineModel {
  // AN4802 lists the MPC5748G Core 2 e200z210n3 as single issue. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 3
  // Reference Part Number: AN4802 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 3
  // Reference Location: Section 2.1, Table 3, page 3 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 3
  // Reference Revision: Rev 0, 10/2013 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf PDF p. 3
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
