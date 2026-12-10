//===-- PPCScheduleE200z448.td - e200z448n3 Scheduling -*- tablegen -*-===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//
//
// The PPCE200Z448Model header says this schedule is the
// e200z448n3 of the SPC564A80. RM0029 section 1.4.2 says
// SPC564A74xx and SPC564A80xx devices have an e200z448n3 core
// that is dual issue, with 64-bit GPRs, VLE, an SPE APU, and
// single-precision floating point in scalar and vector forms.
// That page does not print a load-to-use bubble, SPE 1.1,
// EFPU2, or a silicon mask.
//
// Requirements:
//   MISSING - Derived device-specific requirement requires formal
//   allocation.
//
// References:
//   STMicroelectronics:
//     chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf
//     Document: RM0029
//     Revision: Doc ID 15177 Rev 8
//     Date: September 2013
//     Section: 1.4.2 e200z4 core
//     Page: 74
//     PDF Page: 74
//     SPC564A74xx and SPC564A80xx devices have an e200z448n3
//     core. The list says dual issue, variable-length encoding,
//     thirty-two 64-bit GPRs, an SPE APU, and single-precision
//     floating point, scalar and vector. The page does not print
//     SPE 1.1, EFPU2, a load-to-use bubble, or a silicon
//     revision. The cover prints www.st.com.
//
// Applicability:
//   Chip: SPC564A74xx and SPC564A80xx
//   Silicon: unavailable
//   Core: e200z448n3
//   Restrictions: The model lines are unchanged. Section 1.4.2
//   does not state a load latency.
//
// Errata:
//   UNAVAILABLE. No SPC564A80 mask-set errata file was opened
//   for this comment.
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

// PPCE200Z448Model is the scheduling model.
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
// Defines the engineering Note: Section 1.1 covers the e200z446n3; the e200z448n3 is in this e200 schedule.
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
