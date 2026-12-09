//===-- PPCScheduleE200z448.td - e200z448n3 Scheduling -*- tablegen -*-===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//
//
// Machine model for the e200z448n3 of SPC564A80 (RM0029). The manual
// documents dual issue and one load-to-use bubble. Full per-instruction
// latency tables are not applied here. CompleteModel stays 0.
//
// This is not PPCE200Z4Model (MPC5744P e200z4251n3).
//
//===----------------------------------------------------------------------===//

def PPCE200Z448Model : SchedMachineModel {
  // Two instructions can issue per cycle.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 1.1, page 1-1
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Section 1.1 covers the e200z446n3; the e200z448n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  let IssueWidth = 2;
  // Loads have 2-cycle latency: one load-to-use bubble.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 1.4, page 1-12
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Section 1.4 covers the e200z446n3; the e200z448n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  let LoadLatency = 2; // one load-to-use bubble
  let CompleteModel = 0;
}
