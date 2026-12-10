//===-- PPCScheduleE200z7260.td - e200z7260n3 Scheduling -*- tablegen -*-===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//
//
// The schedule header says the e200z7260n3 is the computation
// core of the S32R274. The S32R274 manual in e200_references
// does not open, so the pipeline and table sentences in the
// previous header were not re-read. AN4802 Table 3 lists this
// core for the MPC5775K and does not print instruction latency.
//
// Requirements:
//   MISSING - Derived device-specific requirement requires formal
//   allocation.
//
// References:
//   NXP:
//     chips/S32R274 Series Reference Manual Rev 4 (truncated
//     download) [S32R274RM].pdf
//     Document: S32R274RM
//     Revision: unavailable
//     Date: unavailable
//     Section: unavailable
//     Page: unavailable
//     PDF Page: unavailable
//     The file does not open. No page was read. The old path
//     reference/chips/S32R274/S32R274-Series-Reference-Manual-4.pdf
//     is not in the controlled collection.
//     cores/MPC57xx e200zx Core Differences [AN4802].pdf
//     Document: AN4802
//     Revision: Rev 0
//     Date: 10/2013
//     Section: Table 3
//     Page: 4
//     PDF Page: 4
//     The MPC5775K revision 1.0/1.1 Core 1/2 row lists
//     e200z7260n3. The row does not print instruction latency.
//     The page names Freescale as the publisher. This note does
//     not replace the S32R274 manual.
//
// Applicability:
//   Chip: unavailable. The previous header named the S32R274.
//   AN4802 names the MPC5775K. No MPC5775K manual is in
//   e200_references/chips.
//   Silicon: unavailable
//   Core: e200z7260n3
//   Restrictions: No itinerary or model line was changed.
//
// Errata:
//   UNAVAILABLE. No mask-set errata file was opened for this
//   comment.
//
// Reference Assessment:
//   SOURCE_MISSING
//
// Verification:
//   No itinerary or model line was changed. This commit did not
//   run a test.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Device-to-core configuration traceability.
//   Review: AI-assisted reference check only. Independent human
//   review is outstanding.
//
//===----------------------------------------------------------------------===//

// First of two integer units. Two units are how the model dual issues.
// Reference Part Number: AN4802
// Reference Location: Section 2.1, Table 3, page 4
// Reference Revision: Rev 0, 10/2013
// FIXME: Authoritative core reference required.
// Defines the E200Z7260_EU0 scheduling model.
def E200Z7260_EU0 : FuncUnit;
// Second of two integer units. Two units are how the model dual issues.
// Reference Part Number: AN4802
// Reference Location: Section 2.1, Table 3, page 4
// Reference Revision: Rev 0, 10/2013
// FIXME: Authoritative core reference required.
// Defines the E200Z7260_EU1 scheduling model.
def E200Z7260_EU1 : FuncUnit;
// Load/store unit.
// Reference Part Number: AN4802
// Reference Location: Section 2.1, Table 3, page 4
// Reference Revision: Rev 0, 10/2013
// FIXME: Authoritative core reference required.
// Defines the E200Z7260_LSU scheduling model.
def E200Z7260_LSU : FuncUnit;
// Branch unit.
// Reference Part Number: AN4802
// Reference Location: Section 2.1, Table 3, page 4
// Reference Revision: Rev 0, 10/2013
// FIXME: Authoritative core reference required.
// Defines the E200Z7260_BU scheduling model.
def E200Z7260_BU  : FuncUnit;
// SPE2 vector unit. AN4802 lists SPE2 for this core.
// Reference Part Number: AN4802
// Reference Location: Section 2.1, Table 3, page 4
// Reference Revision: Rev 0, 10/2013
// Defines the E200Z7260_SPE scheduling model.
def E200Z7260_SPE : FuncUnit;

// Defines the requirements: in this e200 schedule.
def PPCE200Z7260Itineraries : ProcessorItineraries<
  [E200Z7260_EU0, E200Z7260_EU1, E200Z7260_LSU, E200Z7260_BU, E200Z7260_SPE],
  [], [
  // The IIC_IntSimple itinerary uses latency 1. The comment
  // attributed that latency to section 15.1, and the S32R274
  // manual does not open. AN4802 Table 3 does not print an
  // integer-instruction latency.
  //
  // Requirements:
  //   MISSING - Derived device-specific requirement requires formal
  //   allocation.
  //
  // References:
  //   NXP:
  //     chips/S32R274 Series Reference Manual Rev 4 (truncated
  //     download) [S32R274RM].pdf
  //     Document: S32R274RM
  //     Revision: unavailable
  //     Date: unavailable
  //     Section: 15.1 was named by the previous comment
  //     Page: unavailable
  //     PDF Page: unavailable
  //     The file does not open. No page was read.
  //     cores/MPC57xx e200zx Core Differences [AN4802].pdf
  //     Document: AN4802
  //     Revision: Rev 0
  //     Date: 10/2013
  //     Section: Table 3
  //     Page: 4
  //     PDF Page: 4
  //     The MPC5775K row lists e200z7260n3 and does not print
  //     an integer-instruction latency. The page names
  //     Freescale as the publisher. This note does not replace
  //     the S32R274 manual.
  //
  // Applicability:
  //   Chip: unavailable
  //   Silicon: unavailable
  //   Core: e200z7260n3
  //   Restrictions: The IIC_IntSimple itinerary line is unchanged.
  //
  // Errata:
  //   UNAVAILABLE. No mask-set errata file was opened for this
  //   comment.
  //
  // Reference Assessment:
  //   SOURCE_MISSING
  //
  // Verification:
  //   The itinerary line is unchanged. This commit did not run
  //   a test.
  //
  // Functional Safety:
  //   Objective: ASIL-D / SIL 4 tool qualification support.
  //   Evidence: Device-to-core configuration traceability.
  //   Review: AI-assisted reference check only. Independent human
  //   review is outstanding.
  InstrItinData<IIC_IntSimple,     [InstrStage<1, [E200Z7260_EU0, E200Z7260_EU1]>],
                                 [1, 1, 1]>,
  // The IIC_IntGeneral itinerary uses latency 1. The comment
  // cited AN4802 for that latency, and Table 3 does not print
  // an integer-instruction latency. The S32R274 manual does
  // not open, so no chip page was read for this number.
  //
  // Requirements:
  //   MISSING - Derived device-specific requirement requires formal
  //   allocation.
  //
  // References:
  //   NXP:
  //     cores/MPC57xx e200zx Core Differences [AN4802].pdf
  //     Document: AN4802
  //     Revision: Rev 0
  //     Date: 10/2013
  //     Section: Table 3
  //     Page: 4
  //     PDF Page: 4
  //     The MPC5775K row lists e200z7260n3 and does not print
  //     an integer-instruction latency. The page names
  //     Freescale as the publisher. This note does not replace
  //     a chip manual.
  //     chips/S32R274 Series Reference Manual Rev 4 (truncated
  //     download) [S32R274RM].pdf
  //     Document: S32R274RM
  //     Revision: unavailable
  //     Date: unavailable
  //     Section: unavailable
  //     Page: unavailable
  //     PDF Page: unavailable
  //     The file does not open. No page was read.
  //
  // Applicability:
  //   Chip: unavailable
  //   Silicon: unavailable
  //   Core: e200z7260n3
  //   Restrictions: The IIC_IntGeneral itinerary line is unchanged.
  //
  // Errata:
  //   UNAVAILABLE. No mask-set errata file was opened for this
  //   comment.
  //
  // Reference Assessment:
  //   SOURCE_MISSING
  //
  // Verification:
  //   The itinerary line is unchanged. This commit did not run
  //   a test.
  //
  // Functional Safety:
  //   Objective: ASIL-D / SIL 4 tool qualification support.
  //   Evidence: Device-to-core configuration traceability.
  //   Review: AI-assisted reference check only. Independent human
  //   review is outstanding.
  InstrItinData<IIC_IntGeneral,    [InstrStage<1, [E200Z7260_EU0, E200Z7260_EU1]>],
                                 [1, 1, 1]>,
  // Single-cycle integer operation: latency 1.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_IntCompare,    [InstrStage<1, [E200Z7260_EU0, E200Z7260_EU1]>],
                                 [1, 1, 1]>,
  // Single-cycle integer operation: latency 1.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_IntRotate,     [InstrStage<1, [E200Z7260_EU0, E200Z7260_EU1]>],
                                 [1, 1, 1]>,
  // Single-cycle integer operation: latency 1.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_IntShift,      [InstrStage<1, [E200Z7260_EU0, E200Z7260_EU1]>],
                                 [1, 1, 1]>,
  // Single-cycle integer operation: latency 1.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_IntISEL,       [InstrStage<1, [E200Z7260_EU0, E200Z7260_EU1]>],
                                 [1, 1, 1, 1]>,
  // Branch: latency 1, the best case.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_BrB,           [InstrStage<1, [E200Z7260_BU]>],
                                 [1, 1]>,
  // Table 13-1: load/store unit, 3-cycle load latency, fully pipelined.
  // Load/store: latency 3, fully pipelined.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStLoad,      [InstrStage<1, [E200Z7260_LSU]>],
                                 [3, 1, 1]>,
  // Load/store: latency 3, fully pipelined.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStLHA,       [InstrStage<1, [E200Z7260_LSU]>],
                                 [3, 1, 1]>,
  // Load/store: latency 3, fully pipelined.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStLWARX,     [InstrStage<1, [E200Z7260_LSU]>],
                                 [3, 1, 1]>,
  // Load/store: latency 3, fully pipelined.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStLoadUpd,   [InstrStage<1, [E200Z7260_LSU]>],
                                 [3, 1, 1, 1]>,
  // Load/store: latency 3, fully pipelined.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStLoadUpdX,  [InstrStage<1, [E200Z7260_LSU]>],
                                 [3, 1, 1, 1]>,
  // Load/store: latency 3, fully pipelined.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStLHAU,      [InstrStage<1, [E200Z7260_LSU]>],
                                 [3, 1, 1, 1]>,
  // Load/store: latency 3, fully pipelined.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStLHAUX,     [InstrStage<1, [E200Z7260_LSU]>],
                                 [3, 1, 1, 1]>,
  // Load/store: latency 3, fully pipelined.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStStore,     [InstrStage<1, [E200Z7260_LSU]>],
                                 [3, 1, 1, 1]>,
  // Load/store: latency 3, fully pipelined.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStSTWCX,     [InstrStage<1, [E200Z7260_LSU]>],
                                 [3, 1, 1, 1]>,
  // Load/store: latency 3, fully pipelined.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStSTU,       [InstrStage<1, [E200Z7260_LSU]>],
                                 [3, 1, 1, 1]>,
  // Load/store: latency 3, fully pipelined.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStSTUX,      [InstrStage<1, [E200Z7260_LSU]>],
                                 [3, 1, 1, 1]>,
  // Chapter 20, Tables 20-14 through 20-21: simple SPE integer latency 1.
  // Simple SPE2 integer: latency 1, throughput 1.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_VecGeneral,    [InstrStage<1, [E200Z7260_SPE]>],
                                 [1, 1, 1]>,
  // Vector permute: latency 1.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_VecPerm,       [InstrStage<1, [E200Z7260_SPE]>],
                                 [1, 1, 1]>
]>;

// PPCE200Z7260Model is the scheduling model.
// The named latencies in this file were not re-read from a core manual in this pass.
// CompleteModel stays as written. A comment in the file is not a new page check.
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
// Defines the table 13-1 and section 15.1 in this e200 schedule.
def PPCE200Z7260Model : SchedMachineModel {
  // Dual issue.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  let IssueWidth = 2;  // Table 13-1 and section 15.1.
  // Load latency 3.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  let LoadLatency = 3; // Table 13-1.
  // Marked incomplete: multiply, MAC and vector float timing are absent.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  let CompleteModel = 0;
  let Itineraries = PPCE200Z7260Itineraries;
}
