//===-- PPCScheduleE200z4204.td - e200z4204n3 Scheduling -*- tablegen -*-===//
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
//   Behavior: MPC5748G / MPC5746C Core 0/1 e200z4204n3 is Dual Issue.
//   No per-instruction latency table for this exact core is in
//   e200_references/. IssueWidth = 2 is taken from that Dual Issue cell
//   only. Latencies are not invented.
//
// This is not PPCE200Z4Model (e200z4251n3) and not PPCE200Z4256Model.
//
//===----------------------------------------------------------------------===//

def PPCE200Z4204Model : SchedMachineModel {
  // Two instructions can issue per cycle.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  let IssueWidth = 2;
  let CompleteModel = 0;
}
