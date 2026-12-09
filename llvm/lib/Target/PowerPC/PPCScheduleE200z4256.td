//===-- PPCScheduleE200z4256.td - e200z4256n3 Scheduling -*- tablegen -*-===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//
//
// Machine model for the e200z4256n3 of SPC58NH92 (RM0452). The manual
// documents dual issue and a five-stage pipeline. It does not print per-
// instruction latency tables. IssueWidth is taken from that text. Latencies
// are not invented. CompleteModel stays 0.
//
// This is not PPCE200Z4Model (MPC5744P e200z4251n3).
//
//===----------------------------------------------------------------------===//

def PPCE200Z4256Model : SchedMachineModel {
  // Two instructions can issue per cycle.
  // FIXME: Authoritative core reference required.
  let IssueWidth = 2;
  let CompleteModel = 0;
}
