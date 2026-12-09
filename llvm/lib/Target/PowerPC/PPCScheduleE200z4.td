//===-- PPCScheduleE200z4.td - e200z4251n3 Scheduling Defs -*- tablegen -*-===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//
//
// This file defines the itinerary class data for the e200z4251n3, the core
// of the MPC5744P.
//
// All information is derived from the "MPC5744P Reference Manual", Rev. 6,
// 06/2016: 14.4 (microarchitecture), 15.3 and Table 15-2 (dual issue), and
// 15.4 with Tables 15-3 to 15-6 (instruction timing).
//
//===----------------------------------------------------------------------===//
// The core issues up to two instructions per cycle, in order (15.3). Table
// 15-2: two integer execution units, of which only the second multiplies and
// divides (14.4.2); one load/store unit; one branch unit; one embedded
// floating-point unit. A divide blocks the units until it finishes.
// Integer unit 0: simple integer, compare and CR operations. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
// Reference Part Number: e200z4RM File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
// Reference Location: Section 4.8, page 4-20 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
// Reference Revision: Rev. 0, 10/2009 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
// Engineering Note: Section 4.8 covers the e200z446n3; the e200z4251n3 is File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
// assumed to match. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
// FIXME: Authoritative core reference required. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
def E200Z4_EU0 : FuncUnit; // Integer execution unit 0
// Integer unit 1: also the only multiply and divide unit. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
// Reference Part Number: e200z4RM File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
// Reference Location: Section 1.4, page 1-12 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
// Reference Revision: Rev. 0, 10/2009 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
// Engineering Note: e200z4RM puts the divider in integer unit 1 on the File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
// e200z446n3. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
// No authorized reference says the multiplier is single. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
// FIXME: Authoritative core reference required. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
def E200Z4_EU1 : FuncUnit; // Integer execution unit 1, with multiply and divide
// The core has a single load/store unit. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
// Reference Part Number: e200z4RM File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
// Reference Location: Section 4.1, page 4-1 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
// Reference Revision: Rev. 0, 10/2009 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
// Engineering Note: Section 4.1 covers the e200z446n3; the e200z4251n3 is File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
// assumed to match. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
// FIXME: Authoritative core reference required. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
def E200Z4_LSU : FuncUnit; // Load/store unit
// The branch unit executes branches and exception returns. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
// Reference Part Number: e200z4RM File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
// Reference Location: Section 4.8, page 4-20 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
// Reference Revision: Rev. 0, 10/2009 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
// Engineering Note: Section 4.8 covers the e200z446n3; the e200z4251n3 is File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
// assumed to match. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
// FIXME: Authoritative core reference required. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
def E200Z4_BU  : FuncUnit; // Branch unit
// One scalar floating-point unit: two FP ops never issue together. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
// Reference Part Number: e200z4RM File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
// Reference Location: Section 4.8, page 4-20 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
// Reference Revision: Rev. 0, 10/2009 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
// Engineering Note: Section 4.8 lists dual scalar FP units on the e200z446n3. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
// One unit File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
// for the e200z4251n3 is not in an authorized core reference. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
// FIXME: Authoritative core reference required. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
def E200Z4_FPU : FuncUnit; // EFPU2

// Operand cycles are [latency of each result, 1 for each source]: the manual
// gives one latency per instruction and the core forwards every result.
def PPCE200Z4Itineraries : ProcessorItineraries<
  [E200Z4_EU0, E200Z4_EU1, E200Z4_LSU, E200Z4_BU, E200Z4_FPU], [], [
  // Simple integer ops: 1-cycle latency, 1 per cycle, on either integer unit. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Part Number: e200z4RM File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Location: Section 4.9, Table 4-3, page 4-21 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Revision: Rev. 0, 10/2009 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Engineering Note: Table 4-3 covers the e200z446n3; the e200z4251n3 is File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // assumed to match. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  InstrItinData<IIC_IntSimple,     [InstrStage<1, [E200Z4_EU0, E200Z4_EU1]>],
                                 [1, 1, 1]>,
  // General integer ops: 1-cycle latency, 1 per cycle, on either integer unit. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Part Number: e200z4RM File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Location: Section 4.9, Table 4-3, page 4-21 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Revision: Rev. 0, 10/2009 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Engineering Note: Table 4-3 covers the e200z446n3; the e200z4251n3 is File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // assumed to match. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  InstrItinData<IIC_IntGeneral,    [InstrStage<1, [E200Z4_EU0, E200Z4_EU1]>],
                                 [1, 1, 1]>,
  // Integer compare ops: 1-cycle latency, 1 per cycle, on either integer unit. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Part Number: e200z4RM File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Location: Section 4.9, Table 4-3, page 4-21 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Revision: Rev. 0, 10/2009 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Engineering Note: Table 4-3 covers the e200z446n3; the e200z4251n3 is File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // assumed to match. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  InstrItinData<IIC_IntCompare,    [InstrStage<1, [E200Z4_EU0, E200Z4_EU1]>],
                                 [1, 1, 1]>,
  // Rotate ops: 1-cycle latency, 1 per cycle, on either integer unit. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Part Number: e200z4RM File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Location: Section 4.9, Table 4-3, page 4-21 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Revision: Rev. 0, 10/2009 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Engineering Note: Table 4-3 covers the e200z446n3; the e200z4251n3 is File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // assumed to match. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  InstrItinData<IIC_IntRotate,     [InstrStage<1, [E200Z4_EU0, E200Z4_EU1]>],
                                 [1, 1, 1]>,
  // Shift ops: 1-cycle latency, 1 per cycle, on either integer unit. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Part Number: e200z4RM File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Location: Section 4.9, Table 4-3, page 4-21 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Revision: Rev. 0, 10/2009 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Engineering Note: Table 4-3 covers the e200z446n3; the e200z4251n3 is File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // assumed to match. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  InstrItinData<IIC_IntShift,      [InstrStage<1, [E200Z4_EU0, E200Z4_EU1]>],
                                 [1, 1, 1]>,
  // isel: 1-cycle latency on either integer unit. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Part Number: e200z4RM File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Location: Section 4.9, Table 4-4, page 4-23 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Revision: Rev. 0, 10/2009 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Engineering Note: Table 4-4 covers the e200z446n3; the e200z4251n3 is File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // assumed to match. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  InstrItinData<IIC_IntISEL,       [InstrStage<1, [E200Z4_EU0, E200Z4_EU1]>],
                                 [1, 1, 1, 1]>,
  // CR logical ops: 1-cycle latency, 1 per cycle. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Part Number: e200z4RM File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Location: Section 4.9, Table 4-3, page 4-21 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Revision: Rev. 0, 10/2009 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Engineering Note: Table 4-3 covers the e200z446n3; the e200z4251n3 is File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // assumed to match. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  InstrItinData<IIC_BrCR,          [InstrStage<1, [E200Z4_EU0, E200Z4_EU1]>],
                                 [1, 1, 1]>,
  // mcrf: 1-cycle latency, 1 per cycle. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Part Number: e200z4RM File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Location: Section 4.9, Table 4-3, page 4-21 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Revision: Rev. 0, 10/2009 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Engineering Note: Table 4-3 covers the e200z446n3; the e200z4251n3 is File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // assumed to match. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  InstrItinData<IIC_BrMCR,         [InstrStage<1, [E200Z4_EU0, E200Z4_EU1]>],
                                 [1, 1, 1]>,
  // mcrxr and mtcrf: modeled with 1-cycle latency. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Part Number: e200z4RM File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Location: Section 4.9, Table 4-4, page 4-24 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Revision: Rev. 0, 10/2009 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Engineering Note: Table 4-4 gives mcrxr 1 and mtcrf 2 on the e200z446n3. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // FIXME: mtcrf latency 2 is not modeled. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  InstrItinData<IIC_BrMCRX,        [InstrStage<1, [E200Z4_EU0, E200Z4_EU1]>],
                                 [1, 1, 1]>,
  // mulhw: 2-cycle latency, 1 per cycle, integer unit 1 only. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Part Number: e200z4RM File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Location: Section 4.9, Table 4-3, page 4-21 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Revision: Rev. 0, 10/2009 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Engineering Note: Table 4-3 covers the e200z446n3; the e200z4251n3 is File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // assumed to match. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  InstrItinData<IIC_IntMulHW,      [InstrStage<1, [E200Z4_EU1]>],
                                 [2, 1, 1]>, // multiply: latency 2, throughput 1
  // mulhwu: 2-cycle latency, 1 per cycle, integer unit 1 only. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Part Number: e200z4RM File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Location: Section 4.9, Table 4-3, page 4-21 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Revision: Rev. 0, 10/2009 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Engineering Note: Table 4-3 covers the e200z446n3; the e200z4251n3 is File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // assumed to match. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  InstrItinData<IIC_IntMulHWU,     [InstrStage<1, [E200Z4_EU1]>],
                                 [2, 1, 1]>, // multiply: latency 2, throughput 1
  // mulli, e_mulli, e_mull2i: 2-cycle latency, 1 per cycle, integer unit 1 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // only. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Part Number: e200z4RM File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Location: Section 4.9, Table 4-3, page 4-21 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Revision: Rev. 0, 10/2009 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Engineering Note: Table 4-3 covers the e200z446n3; the e200z4251n3 is File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // assumed to match. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  InstrItinData<IIC_IntMulLI,      [InstrStage<1, [E200Z4_EU1]>],
                                 [2, 1, 1]>, // multiply: latency 2, throughput 1
  // Divide takes 4 to 14 cycles by data and blocks the unit. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Part Number: e200z4RM File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Location: Section 4.9, Table 4-3, page 4-21 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Revision: Rev. 0, 10/2009 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Engineering Note: The model uses 14, the worst case, for latency and File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // occupancy. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Table 4-3 covers the e200z446n3; the e200z4251n3 is assumed to match. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  InstrItinData<IIC_IntDivW,       [InstrStage<14, [E200Z4_EU1]>],
                                 [14, 1, 1]>, // divide: 4-14, blocking
  // tw, twi: 4 cycles when the trap is taken. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Part Number: e200z4RM File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Location: Section 4.9, Table 4-3, page 4-21 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Revision: Rev. 0, 10/2009 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Engineering Note: The model charges the taken time to every trap. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Table 4-3 covers the e200z446n3; the e200z4251n3 is assumed to match. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  InstrItinData<IIC_IntTrapW,      [InstrStage<4, [E200Z4_EU0, E200Z4_EU1]>],
                                 [4, 1, 1]>, // trap taken
  // Branches take 3, 2 or 1 cycles by prediction; the model uses 1. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Part Number: e200z4RM File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Location: Section 4.9, Table 4-3, page 4-21 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Revision: Rev. 0, 10/2009 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Engineering Note: 1 is the correctly predicted case; MispredictPenalty File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // holds 3. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Table 4-3 covers the e200z446n3; the e200z4251n3 is assumed to match. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  InstrItinData<IIC_BrB,           [InstrStage<1, [E200Z4_BU]>],
                                 [1, 1]>, // 3/2/1 by prediction; see MispredictPenalty
  // Loads: 2-cycle latency, 1 per cycle, when aligned. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Part Number: e200z4RM File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Location: Section 4.9, Table 4-3, page 4-21 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Revision: Rev. 0, 10/2009 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Engineering Note: Table 4-3 covers the e200z446n3; the e200z4251n3 is File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // assumed to match. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  InstrItinData<IIC_LdStLoad,      [InstrStage<1, [E200Z4_LSU]>],
                                 [2, 1, 1]>, // loads: latency 2, throughput 1
  // lha and similar loads: 2-cycle latency when aligned. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Part Number: e200z4RM File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Location: Section 4.9, Table 4-4, page 4-23 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Revision: Rev. 0, 10/2009 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Engineering Note: Table 4-4 covers the e200z446n3; the e200z4251n3 is File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // assumed to match. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  InstrItinData<IIC_LdStLHA,       [InstrStage<1, [E200Z4_LSU]>],
                                 [2, 1, 1]>, // loads: latency 2, throughput 1
  // lbarx, lharx, lwarx: 2-cycle latency. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Part Number: e200z4RM File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Location: Section 4.9, Table 4-4, page 4-23 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Revision: Rev. 0, 10/2009 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Engineering Note: Table 4-4 covers the e200z446n3; the e200z4251n3 is File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // assumed to match. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  InstrItinData<IIC_LdStLWARX,     [InstrStage<1, [E200Z4_LSU]>],
                                 [2, 1, 1]>, // loads: latency 2, throughput 1
  // Loads with update: 2-cycle latency when aligned. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Part Number: e200z4RM File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Location: Section 4.9, Table 4-4, page 4-23 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Revision: Rev. 0, 10/2009 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Engineering Note: Table 4-4 covers the e200z446n3; the e200z4251n3 is File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // assumed to match. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  InstrItinData<IIC_LdStLoadUpd,   [InstrStage<1, [E200Z4_LSU]>],
                                 [2, 1, 1, 1]>,
  // Indexed loads with update: 2-cycle latency when aligned. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Part Number: e200z4RM File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Location: Section 4.9, Table 4-4, page 4-23 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Revision: Rev. 0, 10/2009 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Engineering Note: Table 4-4 covers the e200z446n3; the e200z4251n3 is File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // assumed to match. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  InstrItinData<IIC_LdStLoadUpdX,  [InstrStage<1, [E200Z4_LSU]>],
                                 [2, 1, 1, 1]>,
  // lhau: 2-cycle latency when aligned. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Part Number: e200z4RM File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Location: Section 4.9, Table 4-4, page 4-23 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Revision: Rev. 0, 10/2009 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Engineering Note: Table 4-4 covers the e200z446n3; the e200z4251n3 is File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // assumed to match. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  InstrItinData<IIC_LdStLHAU,      [InstrStage<1, [E200Z4_LSU]>],
                                 [2, 1, 1, 1]>,
  // lhaux: 2-cycle latency when aligned. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Part Number: e200z4RM File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Location: Section 4.9, Table 4-4, page 4-23 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Revision: Rev. 0, 10/2009 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Engineering Note: Table 4-4 covers the e200z446n3; the e200z4251n3 is File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // assumed to match. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  InstrItinData<IIC_LdStLHAUX,     [InstrStage<1, [E200Z4_LSU]>],
                                 [2, 1, 1, 1]>,
  // Stores: 2-cycle latency, 1 per cycle, when aligned. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Part Number: e200z4RM File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Location: Section 4.9, Table 4-3, page 4-21 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Revision: Rev. 0, 10/2009 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Engineering Note: Table 4-3 covers the e200z446n3; the e200z4251n3 is File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // assumed to match. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  InstrItinData<IIC_LdStStore,     [InstrStage<1, [E200Z4_LSU]>],
                                 [2, 1, 1, 1]>, // stores: latency 2, throughput 1
  // stbcx., sthcx., stwcx.: 2-cycle latency. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Part Number: e200z4RM File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Location: Section 4.9, Table 4-4, page 4-25 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Revision: Rev. 0, 10/2009 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Engineering Note: Table 4-4 covers the e200z446n3; the e200z4251n3 is File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // assumed to match. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  InstrItinData<IIC_LdStSTWCX,     [InstrStage<1, [E200Z4_LSU]>],
                                 [2, 1, 1, 1]>, // stores: latency 2, throughput 1
  // e_stbu, e_sthu, e_stwu: modeled with 1-cycle latency. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Part Number: e200z4RM File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Location: Section 4.9, Table 4-4, page 4-25 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Revision: Rev. 0, 10/2009 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Engineering Note: Table 4-4 gives 2 for stbu, sthu and stwu on the File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // e200z446n3. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // FIXME: Store-with-update latency 2 is not modeled. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  InstrItinData<IIC_LdStSTU,       [InstrStage<1, [E200Z4_LSU]>],
                                 [1, 1, 1, 1]>,
  // stbux, sthux, stwux: modeled with 1-cycle latency. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Part Number: e200z4RM File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Location: Section 4.9, Table 4-4, page 4-25 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Revision: Rev. 0, 10/2009 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Engineering Note: Table 4-4 gives 2 for stbux, sthux and stwux on the File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // e200z446n3. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // FIXME: Store-with-update latency 2 is not modeled. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  InstrItinData<IIC_LdStSTUX,      [InstrStage<1, [E200Z4_LSU]>],
                                 [1, 1, 1, 1]>,
  // lmw/stmw take 2 + n/2 cycles (issue 1 + n/2) for n words. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Part Number: e200z4RM File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Location: Section 4.9, Table 4-3, page 4-21 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Revision: Rev. 0, 10/2009 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Engineering Note: The model fixes n = 30: occupancy 16, latency 17. n = 32 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // gives 17 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // and 18. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Table 4-3 covers the e200z446n3; the e200z4251n3 is assumed to match. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  InstrItinData<IIC_LdStLMW,       [InstrStage<16, [E200Z4_LSU]>],
                                 [17, 1, 1]>, // 2 + n/2, at most 32 words
  // dcbf, dcbst, dcbt and other data cache ops: 1 cycle.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStDCBF,      [InstrStage<1, [E200Z4_LSU]>],
                                 [1, 1, 1]>,
  // No instruction in this backend uses IIC_LdStDCBI.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStDCBI,      [InstrStage<1, [E200Z4_LSU]>],
                                 [1, 1, 1]>,
  // icbi: modeled as 1 cycle.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStICBI,      [InstrStage<1, [E200Z4_LSU]>],
                                 [1, 1, 1]>,
  // msync: 1 cycle plus synchronization; the wait is not modeled. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Part Number: e200z4RM File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Location: Section 4.9, Table 4-4, page 4-24 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Revision: Rev. 0, 10/2009 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Engineering Note: Table 4-4 covers the e200z446n3; the e200z4251n3 is File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // assumed to match. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  InstrItinData<IIC_LdStSync,      [InstrStage<1, [E200Z4_LSU]>],
                                 [1]>, // msync, mbar: plus synchronization
  // mfcr: 1-cycle latency. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Part Number: e200z4RM File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Location: Section 4.9, Table 4-3, page 4-21 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Revision: Rev. 0, 10/2009 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Engineering Note: Table 4-3 covers the e200z446n3; the e200z4251n3 is File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // assumed to match. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  InstrItinData<IIC_SprMFCR,       [InstrStage<1, [E200Z4_EU0, E200Z4_EU1]>],
                                 [1, 1]>,
  // mfocrf: modeled like mfcr, 1 cycle. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Part Number: e200z4RM File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Location: Section 4.9, Table 4-3, page 4-21 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Revision: Rev. 0, 10/2009 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Engineering Note: e200z4RM lists mfcr, not mfocrf; equal timing is assumed. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Table 4-3 covers the e200z446n3; the e200z4251n3 is assumed to match. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  InstrItinData<IIC_SprMFCRF,      [InstrStage<1, [E200Z4_EU0, E200Z4_EU1]>],
                                 [1, 1]>,
  // mfmsr: 1-cycle latency. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Part Number: e200z4RM File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Location: Section 4.9, Table 4-3, page 4-21 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Revision: Rev. 0, 10/2009 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Engineering Note: Table 4-3 covers the e200z446n3; the e200z4251n3 is File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // assumed to match. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  InstrItinData<IIC_SprMFMSR,      [InstrStage<1, [E200Z4_EU0, E200Z4_EU1]>],
                                 [1, 1]>,
  // mfspr: 1 cycle for internal SPRs; debug SPRs take 4. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Part Number: e200z4RM File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Location: Section 4.9, Table 4-3, page 4-21 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Revision: Rev. 0, 10/2009 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Engineering Note: The model uses the internal-SPR time for every mfspr. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Table 4-3 covers the e200z446n3; the e200z4251n3 is assumed to match. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  InstrItinData<IIC_SprMFSPR,      [InstrStage<1, [E200Z4_EU0, E200Z4_EU1]>],
                                 [1, 1]>,
  // mftb: modeled as an internal SPR read, 1 cycle. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Part Number: e200z4RM File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Location: Section 4.9, Table 4-3, page 4-21 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Revision: Rev. 0, 10/2009 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Engineering Note: e200z4RM has no mftb row; the internal mfspr time is File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // assumed. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Table 4-3 covers the e200z446n3; the e200z4251n3 is assumed to match. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  InstrItinData<IIC_SprMFTB,       [InstrStage<1, [E200Z4_EU0, E200Z4_EU1]>],
                                 [1, 1]>,
  // mtspr: 1 cycle for internal SPRs; debug SPRs take 4. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Part Number: e200z4RM File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Location: Section 4.9, Table 4-4, page 4-24 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Revision: Rev. 0, 10/2009 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Engineering Note: The model uses the internal-SPR time for every mtspr. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Table 4-4 covers the e200z446n3; the e200z4251n3 is assumed to match. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  InstrItinData<IIC_SprMTSPR,      [InstrStage<1, [E200Z4_EU0, E200Z4_EU1]>],
                                 [1, 1]>,
  // mfpmr: modeled as an optional-unit register move, 4 cycles. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Part Number: e200z4RM File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Location: Section 4.9, Table 4-3, page 4-21 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Revision: Rev. 0, 10/2009 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Engineering Note: e200z4RM does not list mfpmr; the optional-unit SPR time File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // is used. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Table 4-3 covers the e200z446n3; the e200z4251n3 is assumed to match. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  InstrItinData<IIC_SprMFPMR,      [InstrStage<4, [E200Z4_EU0, E200Z4_EU1]>],
                                 [4, 1]>, // optional unit registers: 4, serialized
  // mtpmr: modeled as an optional-unit register move, 4 cycles. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Part Number: e200z4RM File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Location: Section 4.9, Table 4-3, page 4-21 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Revision: Rev. 0, 10/2009 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Engineering Note: e200z4RM does not list mtpmr; the optional-unit SPR time File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // is used. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Table 4-3 covers the e200z446n3; the e200z4251n3 is assumed to match. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  InstrItinData<IIC_SprMTPMR,      [InstrStage<4, [E200Z4_EU0, E200Z4_EU1]>],
                                 [4, 1]>, // optional unit registers: 4, serialized
  // mtmsr, wrtee, wrteei: 3 cycles plus serialization. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Part Number: e200z4RM File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Location: Section 4.9, Table 4-3, page 4-21 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Revision: Rev. 0, 10/2009 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Engineering Note: Table 4-3 covers the e200z446n3; the e200z4251n3 is File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // assumed to match. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  InstrItinData<IIC_SprMTMSR,      [InstrStage<3, [E200Z4_EU0, E200Z4_EU1]>],
                                 [3, 1]>, // mtmsr, wrtee, wrteei: 3, serialized
  // isync, se_isync: modeled as 6 cycles, then refetch. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Part Number: e200z4RM File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Location: Section 4.9, Table 4-4, page 4-23 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Revision: Rev. 0, 10/2009 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Engineering Note: e200z4RM gives isync 3 plus sync on the e200z446n3. The File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // value 6 is File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // not in an authorized core reference. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  InstrItinData<IIC_SprISYNC,      [InstrStage<6, [E200Z4_EU0, E200Z4_EU1]>],
                                 [6]>, // refetch
  // rfi, rfci, rfdi, rfmci: 3 cycles, then refetch. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Part Number: e200z4RM File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Location: Section 4.9, Table 4-3, page 4-21 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Revision: Rev. 0, 10/2009 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Engineering Note: Table 4-3 covers the e200z446n3; the e200z4251n3 is File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // assumed to match. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  InstrItinData<IIC_SprRFI,        [InstrStage<3, [E200Z4_BU]>],
                                 [3]>,
  // sc: 4 cycles, then refetch. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Part Number: e200z4RM File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Location: Section 4.9, Table 4-3, page 4-21 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Revision: Rev. 0, 10/2009 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Engineering Note: Table 4-3 covers the e200z446n3; the e200z4251n3 is File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // assumed to match. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  InstrItinData<IIC_SprSC,         [InstrStage<4, [E200Z4_BU]>],
                                 [4]>,
  // efsmul, efsneg, efsnabs: 2-cycle latency, 1 per cycle. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Part Number: e200z4RM File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Location: Section 6.5.2, Table 6-14, page 6-113 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Revision: Rev. 0, 10/2009 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Engineering Note: Table 6-14 covers the e200z446n3; the e200z4251n3 is File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // assumed to match. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  InstrItinData<IIC_FPGeneral,     [InstrStage<1, [E200Z4_FPU]>],
                                 [2, 1, 1]>, // efs*: latency 2, throughput 1
  // efsabs, efsmax, efsmin, conversions: 2-cycle latency, 1 per cycle. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Part Number: e200z4RM File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Location: Section 6.5.2, Table 6-14, page 6-112 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Revision: Rev. 0, 10/2009 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Engineering Note: Table 6-14 covers the e200z446n3; the e200z4251n3 is File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // assumed to match. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  InstrItinData<IIC_FPSGeneral,    [InstrStage<1, [E200Z4_FPU]>],
                                 [2, 1, 1]>, // efs*: latency 2, throughput 1
  InstrItinData<IIC_FPDGeneral,    [InstrStage<1, [E200Z4_FPU]>],
                                 [2, 1, 1]>, // efs*: latency 2, throughput 1
  // efsadd, efssub: 2-cycle latency, 1 per cycle. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Part Number: e200z4RM File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Location: Section 6.5.2, Table 6-14, page 6-112 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Reference Revision: Rev. 0, 10/2009 File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // Engineering Note: Table 6-14 covers the e200z446n3; the e200z4251n3 is File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // assumed to match. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf
  InstrItinData<IIC_FPAddSub,      [InstrStage<1, [E200Z4_FPU]>],
                                 [2, 1, 1]>, // efs*: latency 2, throughput 1
  InstrItinData<IIC_FPCompare,     [InstrStage<1, [E200Z4_FPU]>],
                                 [2, 1, 1]>, // efs*: latency 2, throughput 1
  InstrItinData<IIC_FPFused,       [InstrStage<1, [E200Z4_FPU]>],
                                 [2, 1, 1, 1]>, // efsmadd family; rD is also a source
  InstrItinData<IIC_FPDivS,        [InstrStage<13, [E200Z4_FPU]>],
                                 [13, 1, 1]>, // efsdiv: blocking
  InstrItinData<IIC_FPDivD,        [InstrStage<13, [E200Z4_FPU]>],
                                 [13, 1, 1]>, // efsdiv: blocking
  InstrItinData<IIC_FPSqrtS,       [InstrStage<11, [E200Z4_FPU]>],
                                 [11, 1]> // efssqrt: blocking
]>;

// ===---------------------------------------------------------------------===//
// e200z4251n3 machine model for scheduling and other instruction cost
// heuristics.

// Implements: SRS011
def PPCE200Z4Model : SchedMachineModel {
  let IssueWidth = 2;        // Dual issue (15.3).
  let LoadLatency = 2;       // Table 15-3. Overridden by OperandCycles when
                             // the itineraries are queried.
  let MispredictPenalty = 3; // Table 15-3: worst-case mispredicted branch.

  let CompleteModel = 0;

  let Itineraries = PPCE200Z4Itineraries;
}
