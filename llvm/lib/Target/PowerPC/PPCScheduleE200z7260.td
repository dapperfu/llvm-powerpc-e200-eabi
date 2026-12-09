//===-- PPCScheduleE200z7260.td - e200z7260n3 Scheduling -*- tablegen -*-===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//
//
// Scheduling for the e200z7260n3 computation core of the S32R274.
//
// Reference:
//   reference/chips/S32R274/S32R274-Series-Reference-Manual-4.pdf
//   Document: S32R274 Reference Manual
//   Revision: Rev. 4, 05/2018
//   Chapter: 13 (Core Complex Overview), 15 (e200z7260n3), 20 (SPE 2.1)
//   Section: 13.4 (ten-stage pipeline, four execution stages)
//            15.1 (dual-issue; most integer instructions take one clock;
//                  single-cycle branches in many cases; divide blocks)
//   Table: Table 13-1 (dual issue; 3-cycle load latency; 64-bit GPR file)
//          Table 20-14 through Table 20-21 (simple SPE integer latency 1,
//          throughput 1)
//
// Table 15-4 is introduced as the e200z7260n3 dual-issue matrix, but its
// printed title still names e200z425n3/e200z720n3. Those cores are not in
// this device. The column text is not used as a latency. This model is not
// PPCE200Z760Model: the e200z760 is a different core (Book E plus VLE, its
// own pipeline chapter).
//
// Multiply, SPE MAC, and vector floating-point latencies are not taken from
// another core. CompleteModel stays 0 until a table that names this core
// prints those numbers.
//
//===----------------------------------------------------------------------===//

// First of two integer units. Two units are how the model dual issues. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
// Reference Part Number: AN4802 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
// Reference Location: Section 2.1, Table 3, page 4 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
// Reference Revision: Rev 0, 10/2013 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
// FIXME: Authoritative core reference required. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
def E200Z7260_EU0 : FuncUnit;
// Second of two integer units. Two units are how the model dual issues. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
// Reference Part Number: AN4802 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
// Reference Location: Section 2.1, Table 3, page 4 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
// Reference Revision: Rev 0, 10/2013 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
// FIXME: Authoritative core reference required. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
def E200Z7260_EU1 : FuncUnit;
// Load/store unit. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
// Reference Part Number: AN4802 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
// Reference Location: Section 2.1, Table 3, page 4 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
// Reference Revision: Rev 0, 10/2013 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
// FIXME: Authoritative core reference required. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
def E200Z7260_LSU : FuncUnit;
// Branch unit. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
// Reference Part Number: AN4802 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
// Reference Location: Section 2.1, Table 3, page 4 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
// Reference Revision: Rev 0, 10/2013 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
// FIXME: Authoritative core reference required. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
def E200Z7260_BU  : FuncUnit;
// SPE2 vector unit. AN4802 lists SPE2 for this core. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
// Reference Part Number: AN4802 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
// Reference Location: Section 2.1, Table 3, page 4 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
// Reference Revision: Rev 0, 10/2013 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
def E200Z7260_SPE : FuncUnit;

def PPCE200Z7260Itineraries : ProcessorItineraries<
  [E200Z7260_EU0, E200Z7260_EU1, E200Z7260_LSU, E200Z7260_BU, E200Z7260_SPE],
  [], [
  // Section 15.1: most integer instructions execute in a single clock.
  // Single-cycle integer operation: latency 1. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Part Number: AN4802 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Location: Section 2.1, Table 3, page 4 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Revision: Rev 0, 10/2013 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  InstrItinData<IIC_IntSimple,     [InstrStage<1, [E200Z7260_EU0, E200Z7260_EU1]>],
                                 [1, 1, 1]>,
  // Single-cycle integer operation: latency 1. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Part Number: AN4802 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Location: Section 2.1, Table 3, page 4 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Revision: Rev 0, 10/2013 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  InstrItinData<IIC_IntGeneral,    [InstrStage<1, [E200Z7260_EU0, E200Z7260_EU1]>],
                                 [1, 1, 1]>,
  // Single-cycle integer operation: latency 1. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Part Number: AN4802 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Location: Section 2.1, Table 3, page 4 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Revision: Rev 0, 10/2013 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  InstrItinData<IIC_IntCompare,    [InstrStage<1, [E200Z7260_EU0, E200Z7260_EU1]>],
                                 [1, 1, 1]>,
  // Single-cycle integer operation: latency 1. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Part Number: AN4802 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Location: Section 2.1, Table 3, page 4 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Revision: Rev 0, 10/2013 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  InstrItinData<IIC_IntRotate,     [InstrStage<1, [E200Z7260_EU0, E200Z7260_EU1]>],
                                 [1, 1, 1]>,
  // Single-cycle integer operation: latency 1. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Part Number: AN4802 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Location: Section 2.1, Table 3, page 4 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Revision: Rev 0, 10/2013 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  InstrItinData<IIC_IntShift,      [InstrStage<1, [E200Z7260_EU0, E200Z7260_EU1]>],
                                 [1, 1, 1]>,
  // Single-cycle integer operation: latency 1. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Part Number: AN4802 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Location: Section 2.1, Table 3, page 4 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Revision: Rev 0, 10/2013 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  InstrItinData<IIC_IntISEL,       [InstrStage<1, [E200Z7260_EU0, E200Z7260_EU1]>],
                                 [1, 1, 1, 1]>,
  // Branch: latency 1, the best case. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Part Number: AN4802 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Location: Section 2.1, Table 3, page 4 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Revision: Rev 0, 10/2013 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  InstrItinData<IIC_BrB,           [InstrStage<1, [E200Z7260_BU]>],
                                 [1, 1]>,
  // Table 13-1: load/store unit, 3-cycle load latency, fully pipelined.
  // Load/store: latency 3, fully pipelined. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Part Number: AN4802 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Location: Section 2.1, Table 3, page 4 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Revision: Rev 0, 10/2013 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  InstrItinData<IIC_LdStLoad,      [InstrStage<1, [E200Z7260_LSU]>],
                                 [3, 1, 1]>,
  // Load/store: latency 3, fully pipelined. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Part Number: AN4802 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Location: Section 2.1, Table 3, page 4 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Revision: Rev 0, 10/2013 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  InstrItinData<IIC_LdStLHA,       [InstrStage<1, [E200Z7260_LSU]>],
                                 [3, 1, 1]>,
  // Load/store: latency 3, fully pipelined. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Part Number: AN4802 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Location: Section 2.1, Table 3, page 4 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Revision: Rev 0, 10/2013 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  InstrItinData<IIC_LdStLWARX,     [InstrStage<1, [E200Z7260_LSU]>],
                                 [3, 1, 1]>,
  // Load/store: latency 3, fully pipelined. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Part Number: AN4802 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Location: Section 2.1, Table 3, page 4 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Revision: Rev 0, 10/2013 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  InstrItinData<IIC_LdStLoadUpd,   [InstrStage<1, [E200Z7260_LSU]>],
                                 [3, 1, 1, 1]>,
  // Load/store: latency 3, fully pipelined. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Part Number: AN4802 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Location: Section 2.1, Table 3, page 4 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Revision: Rev 0, 10/2013 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  InstrItinData<IIC_LdStLoadUpdX,  [InstrStage<1, [E200Z7260_LSU]>],
                                 [3, 1, 1, 1]>,
  // Load/store: latency 3, fully pipelined. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Part Number: AN4802 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Location: Section 2.1, Table 3, page 4 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Revision: Rev 0, 10/2013 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  InstrItinData<IIC_LdStLHAU,      [InstrStage<1, [E200Z7260_LSU]>],
                                 [3, 1, 1, 1]>,
  // Load/store: latency 3, fully pipelined. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Part Number: AN4802 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Location: Section 2.1, Table 3, page 4 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Revision: Rev 0, 10/2013 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  InstrItinData<IIC_LdStLHAUX,     [InstrStage<1, [E200Z7260_LSU]>],
                                 [3, 1, 1, 1]>,
  // Load/store: latency 3, fully pipelined. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Part Number: AN4802 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Location: Section 2.1, Table 3, page 4 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Revision: Rev 0, 10/2013 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  InstrItinData<IIC_LdStStore,     [InstrStage<1, [E200Z7260_LSU]>],
                                 [3, 1, 1, 1]>,
  // Load/store: latency 3, fully pipelined. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Part Number: AN4802 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Location: Section 2.1, Table 3, page 4 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Revision: Rev 0, 10/2013 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  InstrItinData<IIC_LdStSTWCX,     [InstrStage<1, [E200Z7260_LSU]>],
                                 [3, 1, 1, 1]>,
  // Load/store: latency 3, fully pipelined. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Part Number: AN4802 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Location: Section 2.1, Table 3, page 4 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Revision: Rev 0, 10/2013 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  InstrItinData<IIC_LdStSTU,       [InstrStage<1, [E200Z7260_LSU]>],
                                 [3, 1, 1, 1]>,
  InstrItinData<IIC_LdStSTUX,      [InstrStage<1, [E200Z7260_LSU]>],
                                 [3, 1, 1, 1]>,
  // Chapter 20, Tables 20-14 through 20-21: simple SPE integer latency 1.
  InstrItinData<IIC_VecGeneral,    [InstrStage<1, [E200Z7260_SPE]>],
                                 [1, 1, 1]>,
  InstrItinData<IIC_VecPerm,       [InstrStage<1, [E200Z7260_SPE]>],
                                 [1, 1, 1]>
]>;

def PPCE200Z7260Model : SchedMachineModel {
  let IssueWidth = 2;  // Table 13-1 and section 15.1.
  let LoadLatency = 3; // Table 13-1.
  let CompleteModel = 0;
  let Itineraries = PPCE200Z7260Itineraries;
}
