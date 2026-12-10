//===-- PPCScheduleE200z4256.td - e200z4256n3 Scheduling -*- tablegen -*-===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//
//
// The PPCE200Z4256Model header says this schedule is the
// e200z4256n3 of the SPC58NH92. RM0452 section 14.1 says the
// e200z4256n3 is a dual-issue Power VLE design, and section
// 14.3 says those cores use a five-stage instruction pipeline.
// DS12304 lists the SPC58NH92 orderables and says e200z4, and
// the opened RM0452 pages name SPC58xHx and do not print
// SPC58NH92.
//
// Requirements:
//   MISSING - Derived device-specific requirement requires formal
//   allocation.
//
// References:
//   STMicroelectronics:
//     chips/SPC58 H Line Reference Manual [RM0452].pdf
//     Document: RM0452
//     Revision: Rev 4
//     Date: June 2021
//     Section: 14.1 Overview of the e200z4256n3, e200z4246
//     cores
//     Page: 425
//     PDF Page: 425
//     The e200z4256n3 and e200z4246 are dual-issue 32-bit
//     Power VLE designs. The cover names SPC58xHx. These
//     opened pages do not print SPC58NH92 or a silicon
//     revision. The cover prints www.st.com.
//     Section: 14.3 Microarchitecture summary
//     Page: 427
//     PDF Page: 427
//     The e200z4256n3 and e200z4246 use a five-stage
//     instruction pipeline with two execution stages. The
//     chapter header says e200z4d.
//     chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf
//     Document: DS12304
//     Revision: Rev 5
//     Date: June 2021
//     Section: Features; ordering information
//     Page: 1, 2
//     PDF Page: 1, 2
//     The features list says high performance e200z4 triple
//     core, with VLE and floating point. The ordering table
//     includes SPC58NH92. It does not print e200z4256n3. The
//     cover prints www.st.com.
//
// Applicability:
//   Chip: SPC58xHx. DS12304 lists the SPC58NH92 orderable.
//   Silicon: unavailable
//   Core: e200z4256n3
//   Restrictions: The model lines are unchanged. The opened
//   pages do not print a per-instruction latency table.
//
// Errata:
//   UNAVAILABLE. No SPC58xHx mask-set errata file was opened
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

// PPCE200Z4256Model is the scheduling model.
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
// Defines the PPCE200Z4256Model scheduling model.
def PPCE200Z4256Model : SchedMachineModel {
  // Two instructions can issue per cycle.
  // FIXME: Authoritative core reference required.
  let IssueWidth = 2;
  let CompleteModel = 0;
}
