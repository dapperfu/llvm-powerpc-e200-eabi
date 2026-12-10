//===-- PPCScheduleE200z4201.td - e200z4201n3 Scheduling -*- tablegen -*-===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//
//
// The schedule header says the e200z4201n3 is the safety core
// of the S32R274. The S32R274 manual in e200_references does
// not open, so that integration and the pipeline tables were
// not re-read. AN4802 Table 3 lists this core for MPC5744P
// revision 1.0 and the MPC5775K, and that page does not name
// the S32R274.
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
//     The MPC5744P revision 1.0 Core 0 row and the MPC5775K
//     Core 0 row list e200z4201n3. The page does not name the
//     S32R274. Revision cells are not silicon masks. The page
//     names Freescale as the publisher. This note does not
//     replace a chip manual.
//
// Applicability:
//   Chip: unavailable. The previous header named the S32R274.
//   AN4802 names MPC5744P revision 1.0 and the MPC5775K. No
//   MPC5775K manual is in e200_references/chips.
//   Silicon: unavailable
//   Core: e200z4201n3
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

// Integer unit 0: simple integer, compare and CR operations.
// Reference Part Number: e200z4RM
// Reference Location: Section 4.8, page 4-20
// Reference Revision: Rev. 0, 10/2009
// Engineering Note: Section 4.8 covers the e200z446n3; the e200z4201n3 is
// assumed to match.
// FIXME: Authoritative core reference required.
// Defines the E200Z4201_EU0 scheduling model.
def E200Z4201_EU0 : FuncUnit;
// Integer unit 1: also the only multiply and divide unit.
// Reference Part Number: e200z4RM
// Reference Location: Section 1.4, page 1-12
// Reference Revision: Rev. 0, 10/2009
// Engineering Note: e200z4RM puts the divider in integer unit 1 on the
// e200z446n3.
// No authorized reference says the multiplier is single.
// FIXME: Authoritative core reference required.
// Defines the multiply and divide in this e200 schedule.
def E200Z4201_EU1 : FuncUnit; // multiply and divide
// The core has a single load/store unit.
// Reference Part Number: e200z4RM
// Reference Location: Section 4.1, page 4-1
// Reference Revision: Rev. 0, 10/2009
// Engineering Note: Section 4.1 covers the e200z446n3; the e200z4201n3 is
// assumed to match.
// FIXME: Authoritative core reference required.
// Defines the E200Z4201_LSU scheduling model.
def E200Z4201_LSU : FuncUnit;
// The branch unit executes branches and exception returns.
// Reference Part Number: e200z4RM
// Reference Location: Section 4.8, page 4-20
// Reference Revision: Rev. 0, 10/2009
// Engineering Note: Section 4.8 covers the e200z446n3; the e200z4201n3 is
// assumed to match.
// FIXME: Authoritative core reference required.
// Defines the E200Z4201_BU scheduling model.
def E200Z4201_BU  : FuncUnit;
// One scalar floating-point unit: two FP ops never issue together.
// Reference Part Number: e200z4RM
// Reference Location: Section 4.8, page 4-20
// Reference Revision: Rev. 0, 10/2009
// Engineering Note: Section 4.8 lists dual scalar FP units on the e200z446n3.
// One unit
// for the e200z4201n3 is not in an authorized core reference.
// FIXME: Authoritative core reference required.
// Defines the E200Z4201_FPU scheduling model.
def E200Z4201_FPU : FuncUnit;

// Table 14-5. Simple integer may issue on either unit. Multiply and divide
// are excluded from both issue slots at once, so they occupy EU1 only.
// Defines the engineering Note: Table 4-3 covers the e200z446n3; the e200z4201n3 is in this e200 schedule.
def PPCE200Z4201Itineraries : ProcessorItineraries<
  [E200Z4201_EU0, E200Z4201_EU1, E200Z4201_LSU, E200Z4201_BU, E200Z4201_FPU],
  [], [
  // Simple integer ops: 1-cycle latency, 1 per cycle, on either integer unit.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-3, page 4-21
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 4-3 covers the e200z446n3; the e200z4201n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_IntSimple,     [InstrStage<1, [E200Z4201_EU0, E200Z4201_EU1]>],
                                 [1, 1, 1]>,
  // General integer ops: 1-cycle latency, 1 per cycle, on either integer unit.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-3, page 4-21
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 4-3 covers the e200z446n3; the e200z4201n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_IntGeneral,    [InstrStage<1, [E200Z4201_EU0, E200Z4201_EU1]>],
                                 [1, 1, 1]>,
  // Integer compare ops: 1-cycle latency, 1 per cycle, on either integer unit.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-3, page 4-21
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 4-3 covers the e200z446n3; the e200z4201n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_IntCompare,    [InstrStage<1, [E200Z4201_EU0, E200Z4201_EU1]>],
                                 [1, 1, 1]>,
  // Rotate ops: 1-cycle latency, 1 per cycle, on either integer unit.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-3, page 4-21
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 4-3 covers the e200z446n3; the e200z4201n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_IntRotate,     [InstrStage<1, [E200Z4201_EU0, E200Z4201_EU1]>],
                                 [1, 1, 1]>,
  // Shift ops: 1-cycle latency, 1 per cycle, on either integer unit.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-3, page 4-21
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 4-3 covers the e200z446n3; the e200z4201n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_IntShift,      [InstrStage<1, [E200Z4201_EU0, E200Z4201_EU1]>],
                                 [1, 1, 1]>,
  // isel: 1-cycle latency on either integer unit.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-4, page 4-23
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 4-4 covers the e200z446n3; the e200z4201n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_IntISEL,       [InstrStage<1, [E200Z4201_EU0, E200Z4201_EU1]>],
                                 [1, 1, 1, 1]>,
  // CR logical ops: 1-cycle latency, 1 per cycle.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-3, page 4-21
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 4-3 covers the e200z446n3; the e200z4201n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_BrCR,          [InstrStage<1, [E200Z4201_EU0, E200Z4201_EU1]>],
                                 [1, 1, 1]>,
  // mcrf: 1-cycle latency, 1 per cycle.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-3, page 4-21
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 4-3 covers the e200z446n3; the e200z4201n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_BrMCR,         [InstrStage<1, [E200Z4201_EU0, E200Z4201_EU1]>],
                                 [1, 1, 1]>,
  // mcrxr and mtcrf: modeled with 1-cycle latency.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-4, page 4-24
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 4-4 gives mcrxr 1 and mtcrf 2 on the e200z446n3.
  // FIXME: mtcrf latency 2 is not modeled.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_BrMCRX,        [InstrStage<1, [E200Z4201_EU0, E200Z4201_EU1]>],
                                 [1, 1, 1]>,
  // mulhw: 2-cycle latency, 1 per cycle, integer unit 1 only.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-3, page 4-21
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 4-3 covers the e200z446n3; the e200z4201n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_IntMulHW,      [InstrStage<1, [E200Z4201_EU1]>],
                                 [2, 1, 1]>,
  // mulhwu: 2-cycle latency, 1 per cycle, integer unit 1 only.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-3, page 4-21
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 4-3 covers the e200z446n3; the e200z4201n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_IntMulHWU,     [InstrStage<1, [E200Z4201_EU1]>],
                                 [2, 1, 1]>,
  // mulli, e_mulli, e_mull2i: 2-cycle latency, 1 per cycle, integer unit 1
  // only.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-3, page 4-21
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 4-3 covers the e200z446n3; the e200z4201n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_IntMulLI,      [InstrStage<1, [E200Z4201_EU1]>],
                                 [2, 1, 1]>,
  // Divide takes 4 to 14 cycles by data and blocks the unit.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-3, page 4-21
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: The model uses 14, the worst case, for latency and
  // occupancy.
  // Table 4-3 covers the e200z446n3; the e200z4201n3 is assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_IntDivW,       [InstrStage<14, [E200Z4201_EU1]>],
                                 [14, 1, 1]>,
  // tw, twi: 4 cycles when the trap is taken.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-3, page 4-21
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: The model charges the taken time to every trap.
  // Table 4-3 covers the e200z446n3; the e200z4201n3 is assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_IntTrapW,      [InstrStage<4, [E200Z4201_EU0, E200Z4201_EU1]>],
                                 [4, 1, 1]>,
  // Branches take 3, 2 or 1 cycles by prediction; the model uses 1.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-3, page 4-21
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: 1 is the correctly predicted case; MispredictPenalty
  // holds 3.
  // Table 4-3 covers the e200z446n3; the e200z4201n3 is assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_BrB,           [InstrStage<1, [E200Z4201_BU]>],
                                 [1, 1]>,
  // Loads: 2-cycle latency, 1 per cycle, when aligned.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-3, page 4-21
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 4-3 covers the e200z446n3; the e200z4201n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStLoad,      [InstrStage<1, [E200Z4201_LSU]>],
                                 [2, 1, 1]>,
  // lha and similar loads: 2-cycle latency when aligned.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-4, page 4-23
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 4-4 covers the e200z446n3; the e200z4201n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStLHA,       [InstrStage<1, [E200Z4201_LSU]>],
                                 [2, 1, 1]>,
  // lbarx, lharx, lwarx: 2-cycle latency.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-4, page 4-23
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 4-4 covers the e200z446n3; the e200z4201n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStLWARX,     [InstrStage<1, [E200Z4201_LSU]>],
                                 [2, 1, 1]>,
  // Loads with update: 2-cycle latency when aligned.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-4, page 4-23
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 4-4 covers the e200z446n3; the e200z4201n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStLoadUpd,   [InstrStage<1, [E200Z4201_LSU]>],
                                 [2, 1, 1, 1]>,
  // Indexed loads with update: 2-cycle latency when aligned.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-4, page 4-23
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 4-4 covers the e200z446n3; the e200z4201n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStLoadUpdX,  [InstrStage<1, [E200Z4201_LSU]>],
                                 [2, 1, 1, 1]>,
  // lhau: 2-cycle latency when aligned.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-4, page 4-23
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 4-4 covers the e200z446n3; the e200z4201n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStLHAU,      [InstrStage<1, [E200Z4201_LSU]>],
                                 [2, 1, 1, 1]>,
  // lhaux: 2-cycle latency when aligned.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-4, page 4-23
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 4-4 covers the e200z446n3; the e200z4201n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStLHAUX,     [InstrStage<1, [E200Z4201_LSU]>],
                                 [2, 1, 1, 1]>,
  // Stores: 2-cycle latency, 1 per cycle, when aligned.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-3, page 4-21
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 4-3 covers the e200z446n3; the e200z4201n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStStore,     [InstrStage<1, [E200Z4201_LSU]>],
                                 [2, 1, 1, 1]>,
  // stbcx., sthcx., stwcx.: 2-cycle latency.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-4, page 4-25
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 4-4 covers the e200z446n3; the e200z4201n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStSTWCX,     [InstrStage<1, [E200Z4201_LSU]>],
                                 [2, 1, 1, 1]>,
  // e_stbu, e_sthu, e_stwu: 2-cycle latency when aligned.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-4, page 4-25
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 4-4 covers the e200z446n3; the e200z4201n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStSTU,       [InstrStage<1, [E200Z4201_LSU]>],
                                 [2, 1, 1, 1]>,
  // stbux, sthux, stwux: 2-cycle latency when aligned.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-4, page 4-25
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 4-4 covers the e200z446n3; the e200z4201n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStSTUX,      [InstrStage<1, [E200Z4201_LSU]>],
                                 [2, 1, 1, 1]>,
  // lmw/stmw take 2 + n/2 cycles; the model uses the fixed 2.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-3, page 4-21
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: One itinerary cannot vary n, so this undercounts.
  // Table 4-3 covers the e200z446n3; the e200z4201n3 is assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStLMW,       [InstrStage<1, [E200Z4201_LSU]>],
                                 [2, 1, 1]>,
  // dcbf, dcbst, dcbt and other data cache ops: 1 cycle.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStDCBF,      [InstrStage<1, [E200Z4201_LSU]>],
                                 [1, 1, 1]>,
  // No instruction in this backend uses IIC_LdStDCBI.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStDCBI,      [InstrStage<1, [E200Z4201_LSU]>],
                                 [1, 1, 1]>,
  // icbi: modeled as 1 cycle.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStICBI,      [InstrStage<1, [E200Z4201_LSU]>],
                                 [1, 1, 1]>,
  // msync: 1 cycle plus synchronization; the wait is not modeled.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-4, page 4-24
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 4-4 covers the e200z446n3; the e200z4201n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStSync,      [InstrStage<1, [E200Z4201_LSU]>],
                                 [1]>,
  // mfcr: 1-cycle latency.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-3, page 4-21
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 4-3 covers the e200z446n3; the e200z4201n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_SprMFCR,       [InstrStage<1, [E200Z4201_EU0, E200Z4201_EU1]>],
                                 [1, 1]>,
  // mfocrf: modeled like mfcr, 1 cycle.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-3, page 4-21
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: e200z4RM lists mfcr, not mfocrf; equal timing is assumed.
  // Table 4-3 covers the e200z446n3; the e200z4201n3 is assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_SprMFCRF,      [InstrStage<1, [E200Z4201_EU0, E200Z4201_EU1]>],
                                 [1, 1]>,
  // mfmsr: 1-cycle latency.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-3, page 4-21
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 4-3 covers the e200z446n3; the e200z4201n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_SprMFMSR,      [InstrStage<1, [E200Z4201_EU0, E200Z4201_EU1]>],
                                 [1, 1]>,
  // mfspr: 1 cycle for internal SPRs; debug SPRs take 4.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-3, page 4-21
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: The model uses the internal-SPR time for every mfspr.
  // Table 4-3 covers the e200z446n3; the e200z4201n3 is assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_SprMFSPR,      [InstrStage<1, [E200Z4201_EU0, E200Z4201_EU1]>],
                                 [1, 1]>,
  // mtspr: 1 cycle for internal SPRs; debug SPRs take 4.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-4, page 4-24
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: The model uses the internal-SPR time for every mtspr.
  // Table 4-4 covers the e200z446n3; the e200z4201n3 is assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_SprMTSPR,      [InstrStage<1, [E200Z4201_EU0, E200Z4201_EU1]>],
                                 [1, 1]>,
  // mfpmr: modeled as an optional-unit register move, 4 cycles.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-3, page 4-21
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: e200z4RM does not list mfpmr; the optional-unit SPR time
  // is used.
  // Table 4-3 covers the e200z446n3; the e200z4201n3 is assumed to match.
  // Placing it on EU0 only is an LLVM choice.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_SprMFPMR,      [InstrStage<4, [E200Z4201_EU0]>],
                                 [4, 1]>,
  // mtpmr: modeled as an optional-unit register move, 4 cycles.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-3, page 4-21
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: e200z4RM does not list mtpmr; the optional-unit SPR time
  // is used.
  // Table 4-3 covers the e200z446n3; the e200z4201n3 is assumed to match.
  // Placing it on EU0 only is an LLVM choice.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_SprMTPMR,      [InstrStage<4, [E200Z4201_EU0]>],
                                 [4, 1]>,
  // mtmsr, wrtee, wrteei: 3 cycles plus serialization.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-3, page 4-21
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 4-3 covers the e200z446n3; the e200z4201n3 is
  // assumed to match.
  // Placing it on EU0 only is an LLVM choice.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_SprMTMSR,      [InstrStage<3, [E200Z4201_EU0]>],
                                 [3, 1]>,
  // isync, se_isync: modeled as 6 cycles, then refetch.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-4, page 4-23
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: e200z4RM gives isync 3 plus sync on the e200z446n3. The
  // value 6 is
  // not in an authorized core reference.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_SprISYNC,      [InstrStage<6, [E200Z4201_EU0]>],
                                 [6]>,
  // rfi, rfci, rfdi, rfmci: 3 cycles, then refetch.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-3, page 4-21
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 4-3 covers the e200z446n3; the e200z4201n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_SprRFI,        [InstrStage<3, [E200Z4201_BU]>],
                                 [3]>,
  // sc: 4 cycles, then refetch.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-3, page 4-21
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 4-3 covers the e200z446n3; the e200z4201n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_SprSC,         [InstrStage<4, [E200Z4201_BU]>],
                                 [4]>,
  // efsmul, efsneg, efsnabs: 2-cycle latency, 1 per cycle.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 6.5.2, Table 6-14, page 6-113
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 6-14 covers the e200z446n3; the e200z4201n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_FPGeneral,     [InstrStage<1, [E200Z4201_FPU]>],
                                 [2, 1, 1]>,
  // efsabs, efsmax, efsmin, conversions: 2-cycle latency, 1 per cycle.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 6.5.2, Table 6-14, page 6-112
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 6-14 covers the e200z446n3; the e200z4201n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_FPSGeneral,    [InstrStage<1, [E200Z4201_FPU]>],
                                 [2, 1, 1]>,
  // efsadd, efssub: 2-cycle latency, 1 per cycle.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 6.5.2, Table 6-14, page 6-112
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 6-14 covers the e200z446n3; the e200z4201n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_FPAddSub,      [InstrStage<1, [E200Z4201_FPU]>],
                                 [2, 1, 1]>,
  // efscmpeq, efscmpgt, efscmplt: 2-cycle latency, 1 per cycle.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 6.5.2, Table 6-14, page 6-113
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 6-14 covers the e200z446n3; the e200z4201n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_FPCompare,     [InstrStage<1, [E200Z4201_FPU]>],
                                 [2, 1, 1]>,
  // efsmadd family: 2-cycle latency; rD is also a source.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 6.5.2, Table 6-14, page 6-113
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Full rate needs a new rD in back-to-back ops; not
  // modeled.
  // Table 6-14 covers the e200z446n3; the e200z4201n3 is assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_FPFused,       [InstrStage<1, [E200Z4201_FPU]>],
                                 [2, 1, 1, 1]>,
  // Single-precision divide row: 13 cycles, blocking.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 6.5.2, Table 6-14, page 6-113
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: efsdiv uses IIC_FPDivD, which has no row here, so this
  // row does
  // not time efsdiv.
  // Table 6-14 covers the e200z446n3; the e200z4201n3 is assumed to match.
  // FIXME: Add an IIC_FPDivD row so efsdiv gets this timing.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_FPDivS,        [InstrStage<13, [E200Z4201_FPU]>],
                                 [13, 1, 1]>,
  // efssqrt: 11 cycles, blocking.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 6.5.2, Table 6-14, page 6-113
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 6-14 covers the e200z446n3; the e200z4201n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_FPSqrtS,       [InstrStage<11, [E200Z4201_FPU]>],
                                 [11, 1]>
]>;

// PPCE200Z4201Model is the scheduling model.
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
// Defines the table 13-1, dual issue in this e200 schedule.
def PPCE200Z4201Model : SchedMachineModel {
  // Two instructions can issue per cycle.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  let IssueWidth = 2;        // Table 13-1, dual issue.
  // Loads have 2-cycle latency: one load-to-use bubble.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 1.4, page 1-12
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Section 1.4 covers the e200z446n3; the e200z4201n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  let LoadLatency = 2;       // Table 13-1 and Table 14-5.
  // A mispredicted branch costs at most 3 cycles.
  // Reference Part Number: e200z4RM
  // Reference Location: Section 4.9, Table 4-3, page 4-21
  // Reference Revision: Rev. 0, 10/2009
  // Engineering Note: Table 4-3 covers the e200z446n3; the e200z4201n3 is
  // assumed to match.
  // FIXME: Authoritative core reference required.
  let MispredictPenalty = 3; // Table 14-5 worst-case mispredicted branch.
  let CompleteModel = 0;
  let Itineraries = PPCE200Z4201Itineraries;
}
