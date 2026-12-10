//===-- PPCScheduleE200z710.td - e200z710n3 Scheduling -*- tablegen -*-===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//
//
// The PPCE200Z710Model header says this schedule is the
// e200z710n3 of MPC5777M revision 2.0. MPC5777MRM section
// 15.1 says the e200z710n3 is a single-issue 32-bit Power ISA
// 2.06 VLE design, and Table 7-1 says Main Core_0 and Main
// Core_1 use that core. Section 15.1 does not print device
// revision 2.0, and the AN4802 revision cell 2.0 is not a
// silicon mask.
//
// Requirements:
//   SRS233: The software shall schedule for a single-issue
//   pipeline and shall not apply the dual-issue characteristics
//   of the preproduction e200z720n3.
//
// References:
//   NXP:
//     chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf
//     Document: MPC5777MRM
//     Revision: Rev. 4.3 on the set cover. The cited pages
//     say Rev. 4, 04/2015.
//     Date: 01/2017 on the set cover
//     Section: 7.2 Table 7-1
//     Page: 195
//     PDF Page: 251
//     Main Core_0 and Main Core_1 use an e200z710n3 core.
//     The page does not print device revision 2.0. The cited
//     page names NXP as the publisher.
//     Section: 15.1 Overview of the e200z710n3 core
//     Page: 551
//     PDF Page: 607
//     The e200z710n3 is a single-issue 32-bit Power ISA 2.06
//     VLE design with 32-bit GPRs. The page does not print
//     device revision 2.0 or a silicon revision.
//     cores/MPC57xx e200zx Core Differences [AN4802].pdf
//     Document: AN4802
//     Revision: Rev 0
//     Date: 10/2013
//     Section: Table 3
//     Page: 4
//     PDF Page: 4
//     The MPC5777M revision 2.0 Core 0/1 row lists e200z710n3
//     and Single. The revision cell is not a silicon mask.
//     The page names Freescale as the publisher. This is a
//     core note beside MPC5777MRM.
//
// Applicability:
//   Chip: MPC5777M
//   Silicon: unavailable
//   Core: e200z710n3
//   Restrictions: The model lines are unchanged. Section 15.1
//   does not state device revision 2.0.
//
// Errata:
//   UNAVAILABLE. No MPC5777M mask-set errata file was opened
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

// The single integer execution unit. AN4802 lists this core as single issue.
// Reference Part Number: AN4802
// Reference Location: Section 2.1, Table 3, page 4
// Reference Revision: Rev 0, 10/2013
// Defines the integer execution unit (single-issue) in this e200 schedule.
// [Req: SRS233]
def E200Z710_EU  : FuncUnit; // Integer execution unit (single-issue)
// Load/store unit.
// Reference Part Number: AN4802
// Reference Location: Section 2.1, Table 3, page 4
// Reference Revision: Rev 0, 10/2013
// FIXME: Authoritative core reference required.
// Defines the E200Z710_LSU scheduling model.
// [Req: SRS233]
def E200Z710_LSU : FuncUnit; // Load/store unit
// Branch control unit.
// Reference Part Number: AN4802
// Reference Location: Section 2.1, Table 3, page 4
// Reference Revision: Rev 0, 10/2013
// FIXME: Authoritative core reference required.
// Defines the branch unit in this e200 schedule.
// [Req: SRS233]
def E200Z710_BU  : FuncUnit; // Branch unit
// Scalar EFPU2 floating-point unit. AN4802 lists scalar floating point.
// Reference Part Number: AN4802
// Reference Location: Section 2.1, Table 3, page 4
// Reference Revision: Rev 0, 10/2013
// Defines the eFPU2 scalar in this e200 schedule.
// [Req: SRS233]
def E200Z710_FPU : FuncUnit; // EFPU2 scalar

// Operand cycles are [latency of each result, 1 for each source]: Table 15-3
// gives one latency per class; the core forwards results.
// Defines the PPCE200Z710Itineraries scheduling model.
// [Req: SRS233]
def PPCE200Z710Itineraries : ProcessorItineraries<
  [E200Z710_EU, E200Z710_LSU, E200Z710_BU, E200Z710_FPU], [], [
  // Simple integer operations use latency 1, throughput 1.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_IntSimple,     [InstrStage<1, [E200Z710_EU]>],
                                 [1, 1, 1]>,
  // Integer add, subtract and logical use latency 1, throughput 1.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_IntGeneral,    [InstrStage<1, [E200Z710_EU]>],
                                 [1, 1, 1]>,
  // Integer compare use latency 1, throughput 1.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_IntCompare,    [InstrStage<1, [E200Z710_EU]>],
                                 [1, 1, 1]>,
  // Integer rotate use latency 1, throughput 1.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_IntRotate,     [InstrStage<1, [E200Z710_EU]>],
                                 [1, 1, 1]>,
  // Integer shift use latency 1, throughput 1.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_IntShift,      [InstrStage<1, [E200Z710_EU]>],
                                 [1, 1, 1]>,
  // isel uses latency 1.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_IntISEL,       [InstrStage<1, [E200Z710_EU]>],
                                 [1, 1, 1, 1]>,
  // CR logical uses latency 1, throughput 1.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_BrCR,          [InstrStage<1, [E200Z710_EU]>],
                                 [1, 1, 1]>,
  // e_mcrf uses latency 1, throughput 1.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_BrMCR,         [InstrStage<1, [E200Z710_EU]>],
                                 [1, 1, 1]>,
  // mtcrf, mtocrf and mcrxr use latency 1.
  // FIXME: The chip tables give mtcr 1 but mtcrf 2.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_BrMCRX,        [InstrStage<1, [E200Z710_EU]>],
                                 [1, 1, 1]>,
  // Table 15-3: multiply latency 2/3, throughput 1
  // Multiply uses result latency 2 (non-saturating), throughput 1.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_IntMulHW,      [InstrStage<1, [E200Z710_EU]>],
                                 [2, 1, 1]>,
  // Multiply uses result latency 2 (non-saturating), throughput 1.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_IntMulHWU,     [InstrStage<1, [E200Z710_EU]>],
                                 [2, 1, 1]>,
  // Multiply uses result latency 2 (non-saturating), throughput 1.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_IntMulLI,      [InstrStage<1, [E200Z710_EU]>],
                                 [2, 1, 1]>,
  // Table 15-3: divide 4-15, blocking; use upper bound
  // Divide takes 4 to 15 cycles and blocks; the stage uses 15.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_IntDivW,       [InstrStage<15, [E200Z710_EU]>],
                                 [15, 1, 1]>,
  // tw uses latency 4 when the trap is taken.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_IntTrapW,      [InstrStage<4, [E200Z710_EU]>],
                                 [4, 1, 1]>,
  // Branches use 1, the correct-lookahead case of 6/4/1.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_BrB,           [InstrStage<1, [E200Z710_BU]>],
                                 [1, 1]>,
  // Table 15-3: loads (non-multiple) latency 3, throughput 1
  // Loads use latency 3, throughput 1.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStLoad,      [InstrStage<1, [E200Z710_LSU]>],
                                 [3, 1, 1]>,
  // Algebraic halfword loads use latency 3.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStLHA,       [InstrStage<1, [E200Z710_LSU]>],
                                 [3, 1, 1]>,
  // Load and reserve uses latency 3.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStLWARX,     [InstrStage<1, [E200Z710_LSU]>],
                                 [3, 1, 1]>,
  // Loads with update use latency 3; the update uses 1.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStLoadUpd,   [InstrStage<1, [E200Z710_LSU]>],
                                 [3, 1, 1, 1]>,
  // Indexed loads with update use latency 3.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStLoadUpdX,  [InstrStage<1, [E200Z710_LSU]>],
                                 [3, 1, 1, 1]>,
  // lhau uses latency 3; the update uses 1.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStLHAU,      [InstrStage<1, [E200Z710_LSU]>],
                                 [3, 1, 1, 1]>,
  // lhaux uses latency 3; the update uses 1.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStLHAUX,     [InstrStage<1, [E200Z710_LSU]>],
                                 [3, 1, 1, 1]>,
  // Stores use latency 3, throughput 1.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStStore,     [InstrStage<1, [E200Z710_LSU]>],
                                 [3, 1, 1, 1]>,
  // Store conditional uses latency 3.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStSTWCX,     [InstrStage<1, [E200Z710_LSU]>],
                                 [3, 1, 1, 1]>,
  // Stores with update use latency 3.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStSTU,       [InstrStage<1, [E200Z710_LSU]>],
                                 [3, 1, 1, 1]>,
  // Indexed stores with update use latency 3.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStSTUX,      [InstrStage<1, [E200Z710_LSU]>],
                                 [3, 1, 1, 1]>,
  // e_lmw and e_stmw: stage 16 and latency 17.
  // FIXME: Not derivable from the chip table's 4 + n/2.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStLMW,       [InstrStage<16, [E200Z710_LSU]>],
                                 [17, 1, 1]>,
  // Cache block operations use latency 1.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStDCBF,      [InstrStage<1, [E200Z710_LSU]>],
                                 [1, 1, 1]>,
  // Cache block operations use latency 1.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStDCBI,      [InstrStage<1, [E200Z710_LSU]>],
                                 [1, 1, 1]>,
  // Cache block operations use latency 1.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStICBI,      [InstrStage<1, [E200Z710_LSU]>],
                                 [1, 1, 1]>,
  // msync uses latency 1 plus sync time; the model has only the 1.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStSync,      [InstrStage<1, [E200Z710_LSU]>],
                                 [1]>,
  // mfcr uses latency 1.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_SprMFCR,       [InstrStage<1, [E200Z710_EU]>],
                                 [1, 1]>,
  // mfocrf copies the mfcr latency 1.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_SprMFCRF,      [InstrStage<1, [E200Z710_EU]>],
                                 [1, 1]>,
  // mfmsr uses latency 1.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_SprMFMSR,      [InstrStage<1, [E200Z710_EU]>],
                                 [1, 1]>,
  // mfspr of an internal, non-debug SPR uses latency 1.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_SprMFSPR,      [InstrStage<1, [E200Z710_EU]>],
                                 [1, 1]>,
  // Time base reads copy the internal SPR latency 1.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_SprMFTB,       [InstrStage<1, [E200Z710_EU]>],
                                 [1, 1]>,
  // mtspr of a non-debug SPR uses latency 1.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_SprMTSPR,      [InstrStage<1, [E200Z710_EU]>],
                                 [1, 1]>,
  // mfpmr copies the debug SPR latency 4.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_SprMFPMR,      [InstrStage<4, [E200Z710_EU]>],
                                 [4, 1]>,
  // mtpmr copies the debug SPR latency 4.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_SprMTPMR,      [InstrStage<4, [E200Z710_EU]>],
                                 [4, 1]>,
  // Table 15-3: mtmsr, wrtee, wrteei latency 6
  // mtmsr, wrtee and wrteei use latency 6.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_SprMTMSR,      [InstrStage<6, [E200Z710_EU]>],
                                 [6, 1]>,
  // se_isync uses latency 6 plus sync time.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_SprISYNC,      [InstrStage<6, [E200Z710_EU]>],
                                 [6]>,
  // se_rfi, se_rfci, se_rfdi and se_rfmci use latency 6.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_SprRFI,        [InstrStage<6, [E200Z710_BU]>],
                                 [6]>,
  // se_sc and e_sc use latency 4.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_SprSC,         [InstrStage<4, [E200Z710_BU]>],
                                 [4]>,
  // Table 15-6: efs* latency 4, throughput 1; efsdiv blocking 13
  // EFPU single-precision operations use latency 4, throughput 1.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_FPGeneral,     [InstrStage<1, [E200Z710_FPU]>],
                                 [4, 1, 1]>,
  // EFPU single-precision operations use latency 4, throughput 1.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_FPSGeneral,    [InstrStage<1, [E200Z710_FPU]>],
                                 [4, 1, 1]>,
  // EFPU single-precision operations use latency 4, throughput 1.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_FPDGeneral,    [InstrStage<1, [E200Z710_FPU]>],
                                 [4, 1, 1]>,
  // EFPU single-precision operations use latency 4, throughput 1.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_FPAddSub,      [InstrStage<1, [E200Z710_FPU]>],
                                 [4, 1, 1]>,
  // EFPU single-precision operations use latency 4, throughput 1.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_FPCompare,     [InstrStage<1, [E200Z710_FPU]>],
                                 [4, 1, 1]>,
  // efsmadd and related forms use latency 4.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_FPFused,       [InstrStage<1, [E200Z710_FPU]>],
                                 [4, 1, 1, 1]>,
  // Classic single divide class; it copies the efsdiv value 13.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_FPDivS,        [InstrStage<13, [E200Z710_FPU]>],
                                 [13, 1, 1]>,
  // efsdiv uses latency 13 and blocks.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_FPDivD,        [InstrStage<13, [E200Z710_FPU]>],
                                 [13, 1, 1]>,
  // efssqrt: stage and latency 13.
  // FIXME: The chip table gives efssqrt 15, not 13.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_FPSqrtS,       [InstrStage<13, [E200Z710_FPU]>],
                                 [13, 1]>
]>;

// PPCE200Z710Model is the scheduling model.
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
// [Req: SRS233]

// Defines the PPCE200Z710Model scheduling model.
// [Req: SRS233]
def PPCE200Z710Model : SchedMachineModel {
  // Single issue.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  let IssueWidth = 1;        // 15.1 / AN4802 Table 3 Single Issue
  // Load latency 3.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  let LoadLatency = 3;       // Table 15-3 loads (non-multiple)
  // Worst-case mispredicted branch: 6 cycles.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  let MispredictPenalty = 6; // Table 15-3 worst-case mispredicted branch

  // Marked incomplete: no authorized core timing exists for this core.
  // Reference Part Number: AN4802
  // Reference Location: Section 2.1, Table 3, page 4
  // Reference Revision: Rev 0, 10/2013
  // FIXME: Authoritative core reference required.
  let CompleteModel = 0;

  let Itineraries = PPCE200Z710Itineraries;
}
