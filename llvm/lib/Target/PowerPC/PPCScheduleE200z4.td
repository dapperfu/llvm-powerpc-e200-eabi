//===-- PPCScheduleE200z4.td - e200z4251n3 Scheduling Defs -*- tablegen -*-===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//
//
// The PPCE200Z4Model header says this schedule is the
// e200z4251n3, the core of the MPC5744P. MPC5744PRM section
// 14.2 says Main Core_0 uses an e200z4251n3 core and that the
// core is dual issue, and section 15.3 says two execution
// units allow dual issue of most instructions. Section 14.4
// says the core uses a five-stage pipeline, and the timing
// tables named in the old header were not re-read.
//
// Requirements:
//   MISSING - Derived device-specific requirement requires formal
//   allocation.
//
// References:
//   NXP:
//     chips/MPC5744P Reference Manual [MPC5744PRM].pdf
//     Document: MPC5744PRM
//     Revision: Rev. 6
//     Date: 06/2016
//     Section: 14.2 Overview of e200z4251n3 and e200z424 cores
//     Page: 355
//     PDF Page: 717
//     Main Core_0 uses an e200z4251n3 core. The e200z4251n3
//     and e200z424 are dual-issue 32-bit Power VLE designs.
//     The checker is e200z424. The page does not name a
//     silicon revision. The cited page names NXP as the
//     publisher.
//     Section: 14.4 Microarchitecture summary
//     Page: 357
//     PDF Page: 719
//     The e200z4251n3 and e200z424 use a five-stage
//     instruction pipeline with two execution stages.
//     Section: 15.3 Dual-issue operation; Table 15-2
//     Page: 371
//     PDF Page: 733
//     Two execution units allow dual issue of most
//     instructions. One load/store unit is provided. One
//     integer multiply and divide unit is provided.
//
// Applicability:
//   Chip: MPC5744P
//   Silicon: unavailable
//   Core: e200z4251n3
//   Restrictions: The itinerary lines are unchanged. Tables
//   15-3 through 15-6 were not re-read.
//
// Errata:
//   UNAVAILABLE. No MPC5744P mask-set errata file was opened
//   for this comment.
//
// Reference Assessment:
//   SINGLE_PARTIAL
//
// Verification:
//   The itinerary lines are unchanged. This commit did not run
//   a test.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Device-to-core configuration traceability.
//   Review: AI-assisted reference check only. Independent human
//   review is outstanding.
//
//===----------------------------------------------------------------------===//
// The core issues up to two instructions per cycle, in order (15.3). Table
// 15-2: two integer execution units, of which only the second multiplies and
// divides (14.4.2); one load/store unit; one branch unit; one embedded
// floating-point unit. A divide blocks the units until it finishes.
// Integer unit 0: simple integer, compare and CR operations.
// Reference Part Number: e200z4RM
// Reference Location: Section 4.8, page 4-20
// Reference Revision: Rev. 0, 10/2009
// Engineering Note: Section 4.8 covers the e200z446n3; the e200z4251n3 is
// assumed to match.
// FIXME: Authoritative core reference required.
// Defines the integer execution unit 0 in this e200 schedule.
// [Req: SRS011]
def E200Z4_EU0 : FuncUnit; // Integer execution unit 0
// Integer unit 1: also the only multiply and divide unit.
// Reference Part Number: e200z4RM
// Reference Location: Section 1.4, page 1-12
// Reference Revision: Rev. 0, 10/2009
// Engineering Note: e200z4RM puts the divider in integer unit 1 on the
// e200z446n3.
// No authorized reference says the multiplier is single.
// FIXME: Authoritative core reference required.
// Defines the integer execution unit 1, with multiply and divide in this e200 schedule.
// [Req: SRS011]
def E200Z4_EU1 : FuncUnit; // Integer execution unit 1, with multiply and divide
// The core has a single load/store unit.
// Reference Part Number: e200z4RM
// Reference Location: Section 4.1, page 4-1
// Reference Revision: Rev. 0, 10/2009
// Engineering Note: Section 4.1 covers the e200z446n3; the e200z4251n3 is
// assumed to match.
// FIXME: Authoritative core reference required.
// Defines the E200Z4_LSU scheduling model.
// [Req: SRS011]
def E200Z4_LSU : FuncUnit; // Load/store unit
// The branch unit executes branches and exception returns.
// Reference Part Number: e200z4RM
// Reference Location: Section 4.8, page 4-20
// Reference Revision: Rev. 0, 10/2009
// Engineering Note: Section 4.8 covers the e200z446n3; the e200z4251n3 is
// assumed to match.
// FIXME: Authoritative core reference required.
// Defines the branch unit in this e200 schedule.
// [Req: SRS011]
def E200Z4_BU  : FuncUnit; // Branch unit
// One scalar floating-point unit: two FP ops never issue together.
// Reference Part Number: e200z4RM
// Reference Location: Section 4.8, page 4-20
// Reference Revision: Rev. 0, 10/2009
// Engineering Note: Section 4.8 lists dual scalar FP units on the e200z446n3.
// One unit
// for the e200z4251n3 is not in an authorized core reference.
// FIXME: Authoritative core reference required.
// Defines the E200Z4_FPU scheduling model.
// [Req: SRS011]
def E200Z4_FPU : FuncUnit; // EFPU2

// Operand cycles are [latency of each result, 1 for each source]: the manual
// gives one latency per instruction and the core forwards every result.
// Defines the engineering Note: Table 4-3 covers the e200z446n3; the e200z4251n3 is in this e200 schedule.
// [Req: SRS011]
def PPCE200Z4Itineraries : ProcessorItineraries<
  [E200Z4_EU0, E200Z4_EU1, E200Z4_LSU, E200Z4_BU, E200Z4_FPU], [], [
  // Simple integer ops: 1-cycle latency, 1 per cycle, on either integer unit.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-3, page 4-21
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 4-3 covers the e200z446n3; the e200z4251n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_IntSimple,     [InstrStage<1, [E200Z4_EU0, E200Z4_EU1]>],
                                 [1, 1, 1]>,
  // General integer ops: 1-cycle latency, 1 per cycle, on either integer unit.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-3, page 4-21
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 4-3 covers the e200z446n3; the e200z4251n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_IntGeneral,    [InstrStage<1, [E200Z4_EU0, E200Z4_EU1]>],
                                 [1, 1, 1]>,
  // Integer compare ops: 1-cycle latency, 1 per cycle, on either integer unit.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-3, page 4-21
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 4-3 covers the e200z446n3; the e200z4251n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_IntCompare,    [InstrStage<1, [E200Z4_EU0, E200Z4_EU1]>],
                                 [1, 1, 1]>,
  // Rotate ops: 1-cycle latency, 1 per cycle, on either integer unit.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-3, page 4-21
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 4-3 covers the e200z446n3; the e200z4251n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_IntRotate,     [InstrStage<1, [E200Z4_EU0, E200Z4_EU1]>],
                                 [1, 1, 1]>,
  // Shift ops: 1-cycle latency, 1 per cycle, on either integer unit.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-3, page 4-21
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 4-3 covers the e200z446n3; the e200z4251n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_IntShift,      [InstrStage<1, [E200Z4_EU0, E200Z4_EU1]>],
                                 [1, 1, 1]>,
  // isel: 1-cycle latency on either integer unit.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-4, page 4-23
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 4-4 covers the e200z446n3; the e200z4251n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_IntISEL,       [InstrStage<1, [E200Z4_EU0, E200Z4_EU1]>],
                                 [1, 1, 1, 1]>,
  // CR logical ops: 1-cycle latency, 1 per cycle.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-3, page 4-21
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 4-3 covers the e200z446n3; the e200z4251n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_BrCR,          [InstrStage<1, [E200Z4_EU0, E200Z4_EU1]>],
                                 [1, 1, 1]>,
  // mcrf: 1-cycle latency, 1 per cycle.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-3, page 4-21
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 4-3 covers the e200z446n3; the e200z4251n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_BrMCR,         [InstrStage<1, [E200Z4_EU0, E200Z4_EU1]>],
                                 [1, 1, 1]>,
  // mcrxr and mtcrf: modeled with 1-cycle latency.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-4, page 4-24
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 4-4 gives mcrxr 1 and mtcrf 2 on the e200z446n3.
  // FIXME: mtcrf latency 2 is not modeled.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_BrMCRX,        [InstrStage<1, [E200Z4_EU0, E200Z4_EU1]>],
                                 [1, 1, 1]>,
  // mulhw: 2-cycle latency, 1 per cycle, integer unit 1 only.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-3, page 4-21
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 4-3 covers the e200z446n3; the e200z4251n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_IntMulHW,      [InstrStage<1, [E200Z4_EU1]>],
                                 [2, 1, 1]>, // multiply: latency 2, throughput 1
  // mulhwu: 2-cycle latency, 1 per cycle, integer unit 1 only.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-3, page 4-21
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 4-3 covers the e200z446n3; the e200z4251n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_IntMulHWU,     [InstrStage<1, [E200Z4_EU1]>],
                                 [2, 1, 1]>, // multiply: latency 2, throughput 1
  // mulli, e_mulli, e_mull2i: 2-cycle latency, 1 per cycle, integer unit 1
  // only.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-3, page 4-21
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 4-3 covers the e200z446n3; the e200z4251n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_IntMulLI,      [InstrStage<1, [E200Z4_EU1]>],
                                 [2, 1, 1]>, // multiply: latency 2, throughput 1
  // Divide takes 4 to 14 cycles by data and blocks the unit.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-3, page 4-21
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: The model uses 14, the worst case, for latency and
  // occupancy.
  // Table 4-3 covers the e200z446n3; the e200z4251n3 is assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_IntDivW,       [InstrStage<14, [E200Z4_EU1]>],
                                 [14, 1, 1]>, // divide: 4-14, blocking
  // tw, twi: 4 cycles when the trap is taken.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-3, page 4-21
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: The model charges the taken time to every trap.
  // Table 4-3 covers the e200z446n3; the e200z4251n3 is assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_IntTrapW,      [InstrStage<4, [E200Z4_EU0, E200Z4_EU1]>],
                                 [4, 1, 1]>, // trap taken
  // Branches take 3, 2 or 1 cycles by prediction; the model uses 1.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-3, page 4-21
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: 1 is the correctly predicted case; MispredictPenalty
  // holds 3.
  // Table 4-3 covers the e200z446n3; the e200z4251n3 is assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_BrB,           [InstrStage<1, [E200Z4_BU]>],
                                 [1, 1]>, // 3/2/1 by prediction; see MispredictPenalty
  // Loads: 2-cycle latency, 1 per cycle, when aligned.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-3, page 4-21
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 4-3 covers the e200z446n3; the e200z4251n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStLoad,      [InstrStage<1, [E200Z4_LSU]>],
                                 [2, 1, 1]>, // loads: latency 2, throughput 1
  // lha and similar loads: 2-cycle latency when aligned.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-4, page 4-23
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 4-4 covers the e200z446n3; the e200z4251n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStLHA,       [InstrStage<1, [E200Z4_LSU]>],
                                 [2, 1, 1]>, // loads: latency 2, throughput 1
  // lbarx, lharx, lwarx: 2-cycle latency.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-4, page 4-23
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 4-4 covers the e200z446n3; the e200z4251n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStLWARX,     [InstrStage<1, [E200Z4_LSU]>],
                                 [2, 1, 1]>, // loads: latency 2, throughput 1
  // Loads with update: 2-cycle latency when aligned.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-4, page 4-23
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 4-4 covers the e200z446n3; the e200z4251n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStLoadUpd,   [InstrStage<1, [E200Z4_LSU]>],
                                 [2, 1, 1, 1]>,
  // Indexed loads with update: 2-cycle latency when aligned.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-4, page 4-23
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 4-4 covers the e200z446n3; the e200z4251n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStLoadUpdX,  [InstrStage<1, [E200Z4_LSU]>],
                                 [2, 1, 1, 1]>,
  // lhau: 2-cycle latency when aligned.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-4, page 4-23
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 4-4 covers the e200z446n3; the e200z4251n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStLHAU,      [InstrStage<1, [E200Z4_LSU]>],
                                 [2, 1, 1, 1]>,
  // lhaux: 2-cycle latency when aligned.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-4, page 4-23
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 4-4 covers the e200z446n3; the e200z4251n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStLHAUX,     [InstrStage<1, [E200Z4_LSU]>],
                                 [2, 1, 1, 1]>,
  // Stores: 2-cycle latency, 1 per cycle, when aligned.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-3, page 4-21
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 4-3 covers the e200z446n3; the e200z4251n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStStore,     [InstrStage<1, [E200Z4_LSU]>],
                                 [2, 1, 1, 1]>, // stores: latency 2, throughput 1
  // stbcx., sthcx., stwcx.: 2-cycle latency.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-4, page 4-25
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 4-4 covers the e200z446n3; the e200z4251n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStSTWCX,     [InstrStage<1, [E200Z4_LSU]>],
                                 [2, 1, 1, 1]>, // stores: latency 2, throughput 1
  // e_stbu, e_sthu, e_stwu: modeled with 1-cycle latency.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-4, page 4-25
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 4-4 gives 2 for stbu, sthu and stwu on the
  // e200z446n3.
  // FIXME: Store-with-update latency 2 is not modeled.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStSTU,       [InstrStage<1, [E200Z4_LSU]>],
                                 [1, 1, 1, 1]>,
  // stbux, sthux, stwux: modeled with 1-cycle latency.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-4, page 4-25
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 4-4 gives 2 for stbux, sthux and stwux on the
  // e200z446n3.
  // FIXME: Store-with-update latency 2 is not modeled.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStSTUX,      [InstrStage<1, [E200Z4_LSU]>],
                                 [1, 1, 1, 1]>,
  // lmw/stmw take 2 + n/2 cycles (issue 1 + n/2) for n words.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-3, page 4-21
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: The model fixes n = 30: occupancy 16, latency 17. n = 32
  // gives 17
  // and 18.
  // Table 4-3 covers the e200z446n3; the e200z4251n3 is assumed to match.
  // FIXME: Authoritative core reference required.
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
  // msync: 1 cycle plus synchronization; the wait is not modeled.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-4, page 4-24
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 4-4 covers the e200z446n3; the e200z4251n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStSync,      [InstrStage<1, [E200Z4_LSU]>],
                                 [1]>, // msync, mbar: plus synchronization
  // mfcr: 1-cycle latency.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-3, page 4-21
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 4-3 covers the e200z446n3; the e200z4251n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_SprMFCR,       [InstrStage<1, [E200Z4_EU0, E200Z4_EU1]>],
                                 [1, 1]>,
  // mfocrf: modeled like mfcr, 1 cycle.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-3, page 4-21
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: e200z4RM lists mfcr, not mfocrf; equal timing is assumed.
  // Table 4-3 covers the e200z446n3; the e200z4251n3 is assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_SprMFCRF,      [InstrStage<1, [E200Z4_EU0, E200Z4_EU1]>],
                                 [1, 1]>,
  // mfmsr: 1-cycle latency.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-3, page 4-21
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 4-3 covers the e200z446n3; the e200z4251n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_SprMFMSR,      [InstrStage<1, [E200Z4_EU0, E200Z4_EU1]>],
                                 [1, 1]>,
  // mfspr: 1 cycle for internal SPRs; debug SPRs take 4.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-3, page 4-21
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: The model uses the internal-SPR time for every mfspr.
  // Table 4-3 covers the e200z446n3; the e200z4251n3 is assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_SprMFSPR,      [InstrStage<1, [E200Z4_EU0, E200Z4_EU1]>],
                                 [1, 1]>,
  // mftb: modeled as an internal SPR read, 1 cycle.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-3, page 4-21
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: e200z4RM has no mftb row; the internal mfspr time is
  // assumed.
  // Table 4-3 covers the e200z446n3; the e200z4251n3 is assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_SprMFTB,       [InstrStage<1, [E200Z4_EU0, E200Z4_EU1]>],
                                 [1, 1]>,
  // mtspr: 1 cycle for internal SPRs; debug SPRs take 4.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-4, page 4-24
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: The model uses the internal-SPR time for every mtspr.
  // Table 4-4 covers the e200z446n3; the e200z4251n3 is assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_SprMTSPR,      [InstrStage<1, [E200Z4_EU0, E200Z4_EU1]>],
                                 [1, 1]>,
  // mfpmr: modeled as an optional-unit register move, 4 cycles.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-3, page 4-21
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: e200z4RM does not list mfpmr; the optional-unit SPR time
  // is used.
  // Table 4-3 covers the e200z446n3; the e200z4251n3 is assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_SprMFPMR,      [InstrStage<4, [E200Z4_EU0, E200Z4_EU1]>],
                                 [4, 1]>, // optional unit registers: 4, serialized
  // mtpmr: modeled as an optional-unit register move, 4 cycles.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-3, page 4-21
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: e200z4RM does not list mtpmr; the optional-unit SPR time
  // is used.
  // Table 4-3 covers the e200z446n3; the e200z4251n3 is assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_SprMTPMR,      [InstrStage<4, [E200Z4_EU0, E200Z4_EU1]>],
                                 [4, 1]>, // optional unit registers: 4, serialized
  // mtmsr, wrtee, wrteei: 3 cycles plus serialization.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-3, page 4-21
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 4-3 covers the e200z446n3; the e200z4251n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_SprMTMSR,      [InstrStage<3, [E200Z4_EU0, E200Z4_EU1]>],
                                 [3, 1]>, // mtmsr, wrtee, wrteei: 3, serialized
  // isync, se_isync: modeled as 6 cycles, then refetch.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-4, page 4-23
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: e200z4RM gives isync 3 plus sync on the e200z446n3. The
  // value 6 is
  // not in an authorized core reference.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_SprISYNC,      [InstrStage<6, [E200Z4_EU0, E200Z4_EU1]>],
                                 [6]>, // refetch
  // rfi, rfci, rfdi, rfmci: 3 cycles, then refetch.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-3, page 4-21
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 4-3 covers the e200z446n3; the e200z4251n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_SprRFI,        [InstrStage<3, [E200Z4_BU]>],
                                 [3]>,
  // sc: 4 cycles, then refetch.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-3, page 4-21
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 4-3 covers the e200z446n3; the e200z4251n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_SprSC,         [InstrStage<4, [E200Z4_BU]>],
                                 [4]>,
  // efsmul, efsneg, efsnabs: 2-cycle latency, 1 per cycle.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 6.5.2, Table 6-14, page 6-113
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 6-14 covers the e200z446n3; the e200z4251n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_FPGeneral,     [InstrStage<1, [E200Z4_FPU]>],
                                 [2, 1, 1]>, // efs*: latency 2, throughput 1
  // efsabs, efsmax, efsmin, conversions: 2-cycle latency, 1 per cycle.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 6.5.2, Table 6-14, page 6-112
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 6-14 covers the e200z446n3; the e200z4251n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_FPSGeneral,    [InstrStage<1, [E200Z4_FPU]>],
                                 [2, 1, 1]>, // efs*: latency 2, throughput 1
  // efd* double-precision ops: modeled as 2 cycles, 1 per cycle.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_FPDGeneral,    [InstrStage<1, [E200Z4_FPU]>],
                                 [2, 1, 1]>, // efs*: latency 2, throughput 1
  // efsadd, efssub: 2-cycle latency, 1 per cycle.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 6.5.2, Table 6-14, page 6-112
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 6-14 covers the e200z446n3; the e200z4251n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_FPAddSub,      [InstrStage<1, [E200Z4_FPU]>],
                                 [2, 1, 1]>, // efs*: latency 2, throughput 1
  // efscmpeq, efscmpgt, efscmplt: 2-cycle latency, 1 per cycle.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 6.5.2, Table 6-14, page 6-113
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 6-14 covers the e200z446n3; the e200z4251n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_FPCompare,     [InstrStage<1, [E200Z4_FPU]>],
                                 [2, 1, 1]>, // efs*: latency 2, throughput 1
  // efsmadd family: 2-cycle latency; rD is also a source.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 6.5.2, Table 6-14, page 6-113
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Full rate needs a new rD in back-to-back ops; not
  // modeled.
  // Table 6-14 covers the e200z446n3; the e200z4251n3 is assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_FPFused,       [InstrStage<1, [E200Z4_FPU]>],
                                 [2, 1, 1, 1]>, // efsmadd family; rD is also a source
  // Single-precision divide row: 13 cycles, blocking.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 6.5.2, Table 6-14, page 6-113
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: efsdiv uses IIC_FPDivD in this backend; this row matches
  // it.
  // Table 6-14 covers the e200z446n3; the e200z4251n3 is assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_FPDivS,        [InstrStage<13, [E200Z4_FPU]>],
                                 [13, 1, 1]>, // efsdiv: blocking
  // efsdiv: 13 cycles, blocking, no overlap with the next op.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 6.5.2, Table 6-14, page 6-113
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 6-14 covers the e200z446n3; the e200z4251n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_FPDivD,        [InstrStage<13, [E200Z4_FPU]>],
                                 [13, 1, 1]>, // efsdiv: blocking
  // efssqrt: 11 cycles, blocking.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 6.5.2, Table 6-14, page 6-113
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 6-14 covers the e200z446n3; the e200z4251n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_FPSqrtS,       [InstrStage<11, [E200Z4_FPU]>],
                                 [11, 1]> // efssqrt: blocking
]>;

// ===---------------------------------------------------------------------===//
// e200z4251n3 machine model for scheduling and other instruction cost
// heuristics.

// PPCE200Z4Model is the scheduling model.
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
// [Req: SRS011]

// Defines the dual issue (15.3) in this e200 schedule.
// [Req: SRS011]
def PPCE200Z4Model : SchedMachineModel {
  // Two instructions can issue per cycle.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  let IssueWidth = 2;        // Dual issue (15.3).
  // Loads have 2-cycle latency: one load-to-use bubble.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 1.4, page 1-12
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Section 1.4 covers the e200z446n3; the e200z4251n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  let LoadLatency = 2;       // Table 15-3. Overridden by OperandCycles when
                             // the itineraries are queried.
  // A mispredicted branch costs at most 3 cycles.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-3, page 4-21
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 4-3 covers the e200z446n3; the e200z4251n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  let MispredictPenalty = 3; // Table 15-3: worst-case mispredicted branch.

  let CompleteModel = 0;

  let Itineraries = PPCE200Z4Itineraries;
}
