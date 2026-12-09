//===-- PPCScheduleE200z710.td - e200z710n3 Scheduling -*- tablegen -*-===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//
//
// Scheduling for the e200z710n3 of MPC5777M revision 2.0.
//
// Reference:
//   Document: MPC5777M Reference Manual
//   Document ID: MPC5777MRM Rev. 4.3
//   File: e200_references/chips/MPC5777M Reference Manual Rev 4.3
//         [MPC5777MRM].pdf
//   Chapter: 15 (Core description — e200z710n3)
//   Section: 15.1 (single-issue), 15.4 Table 15-3 (class cycle counts),
//            Table 15-6 (EFPU scalar timing)
//   Document: Qorivva MPC57xx e200zx Core Differences
//   Document ID: AN4802 Rev. 0
//   File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
//   Table: Table 3 — e200z710n3 Single Issue (must not use e200z720 dual-issue)
//
// Implements: SRS233
//
//===----------------------------------------------------------------------===//

// The single integer execution unit. AN4802 lists this core as single issue. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
// Reference Part Number: AN4802 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
// Reference Location: Section 2.1, Table 3, page 4 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
// Reference Revision: Rev 0, 10/2013 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
def E200Z710_EU  : FuncUnit; // Integer execution unit (single-issue)
// Load/store unit. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
// Reference Part Number: AN4802 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
// Reference Location: Section 2.1, Table 3, page 4 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
// Reference Revision: Rev 0, 10/2013 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
// FIXME: Authoritative core reference required. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
def E200Z710_LSU : FuncUnit; // Load/store unit
// Branch control unit. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
// Reference Part Number: AN4802 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
// Reference Location: Section 2.1, Table 3, page 4 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
// Reference Revision: Rev 0, 10/2013 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
// FIXME: Authoritative core reference required. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
def E200Z710_BU  : FuncUnit; // Branch unit
// Scalar EFPU2 floating-point unit. AN4802 lists scalar floating point. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
// Reference Part Number: AN4802 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
// Reference Location: Section 2.1, Table 3, page 4 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
// Reference Revision: Rev 0, 10/2013 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
def E200Z710_FPU : FuncUnit; // EFPU2 scalar

// Operand cycles are [latency of each result, 1 for each source]: Table 15-3
// gives one latency per class; the core forwards results.
def PPCE200Z710Itineraries : ProcessorItineraries<
  [E200Z710_EU, E200Z710_LSU, E200Z710_BU, E200Z710_FPU], [], [
  // Simple integer operations use latency 1, throughput 1. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Part Number: AN4802 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Location: Section 2.1, Table 3, page 4 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Revision: Rev 0, 10/2013 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  InstrItinData<IIC_IntSimple,     [InstrStage<1, [E200Z710_EU]>],
                                 [1, 1, 1]>,
  // Integer add, subtract and logical use latency 1, throughput 1. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Part Number: AN4802 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Location: Section 2.1, Table 3, page 4 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Revision: Rev 0, 10/2013 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  InstrItinData<IIC_IntGeneral,    [InstrStage<1, [E200Z710_EU]>],
                                 [1, 1, 1]>,
  // Integer compare use latency 1, throughput 1. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Part Number: AN4802 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Location: Section 2.1, Table 3, page 4 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Revision: Rev 0, 10/2013 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  InstrItinData<IIC_IntCompare,    [InstrStage<1, [E200Z710_EU]>],
                                 [1, 1, 1]>,
  // Integer rotate use latency 1, throughput 1. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Part Number: AN4802 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Location: Section 2.1, Table 3, page 4 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Revision: Rev 0, 10/2013 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  InstrItinData<IIC_IntRotate,     [InstrStage<1, [E200Z710_EU]>],
                                 [1, 1, 1]>,
  // Integer shift use latency 1, throughput 1. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Part Number: AN4802 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Location: Section 2.1, Table 3, page 4 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Revision: Rev 0, 10/2013 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  InstrItinData<IIC_IntShift,      [InstrStage<1, [E200Z710_EU]>],
                                 [1, 1, 1]>,
  // isel uses latency 1. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Part Number: AN4802 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Location: Section 2.1, Table 3, page 4 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Revision: Rev 0, 10/2013 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  InstrItinData<IIC_IntISEL,       [InstrStage<1, [E200Z710_EU]>],
                                 [1, 1, 1, 1]>,
  // CR logical uses latency 1, throughput 1. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Part Number: AN4802 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Location: Section 2.1, Table 3, page 4 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Revision: Rev 0, 10/2013 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  InstrItinData<IIC_BrCR,          [InstrStage<1, [E200Z710_EU]>],
                                 [1, 1, 1]>,
  // e_mcrf uses latency 1, throughput 1. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Part Number: AN4802 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Location: Section 2.1, Table 3, page 4 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Revision: Rev 0, 10/2013 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  InstrItinData<IIC_BrMCR,         [InstrStage<1, [E200Z710_EU]>],
                                 [1, 1, 1]>,
  // mtcrf, mtocrf and mcrxr use latency 1. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // FIXME: The chip tables give mtcr 1 but mtcrf 2. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Part Number: AN4802 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Location: Section 2.1, Table 3, page 4 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Revision: Rev 0, 10/2013 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  InstrItinData<IIC_BrMCRX,        [InstrStage<1, [E200Z710_EU]>],
                                 [1, 1, 1]>,
  // Table 15-3: multiply latency 2/3, throughput 1
  // Multiply uses result latency 2 (non-saturating), throughput 1. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Part Number: AN4802 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Location: Section 2.1, Table 3, page 4 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Revision: Rev 0, 10/2013 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  InstrItinData<IIC_IntMulHW,      [InstrStage<1, [E200Z710_EU]>],
                                 [2, 1, 1]>,
  // Multiply uses result latency 2 (non-saturating), throughput 1. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Part Number: AN4802 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Location: Section 2.1, Table 3, page 4 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Revision: Rev 0, 10/2013 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  InstrItinData<IIC_IntMulHWU,     [InstrStage<1, [E200Z710_EU]>],
                                 [2, 1, 1]>,
  // Multiply uses result latency 2 (non-saturating), throughput 1. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Part Number: AN4802 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Location: Section 2.1, Table 3, page 4 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Revision: Rev 0, 10/2013 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  InstrItinData<IIC_IntMulLI,      [InstrStage<1, [E200Z710_EU]>],
                                 [2, 1, 1]>,
  // Table 15-3: divide 4-15, blocking; use upper bound
  // Divide takes 4 to 15 cycles and blocks; the stage uses 15. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Part Number: AN4802 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Location: Section 2.1, Table 3, page 4 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Revision: Rev 0, 10/2013 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  InstrItinData<IIC_IntDivW,       [InstrStage<15, [E200Z710_EU]>],
                                 [15, 1, 1]>,
  // tw uses latency 4 when the trap is taken. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Part Number: AN4802 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Location: Section 2.1, Table 3, page 4 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Revision: Rev 0, 10/2013 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  InstrItinData<IIC_IntTrapW,      [InstrStage<4, [E200Z710_EU]>],
                                 [4, 1, 1]>,
  // Branches use 1, the correct-lookahead case of 6/4/1. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Part Number: AN4802 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Location: Section 2.1, Table 3, page 4 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Revision: Rev 0, 10/2013 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  InstrItinData<IIC_BrB,           [InstrStage<1, [E200Z710_BU]>],
                                 [1, 1]>,
  // Table 15-3: loads (non-multiple) latency 3, throughput 1
  // Loads use latency 3, throughput 1. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Part Number: AN4802 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Location: Section 2.1, Table 3, page 4 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Revision: Rev 0, 10/2013 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  InstrItinData<IIC_LdStLoad,      [InstrStage<1, [E200Z710_LSU]>],
                                 [3, 1, 1]>,
  // Algebraic halfword loads use latency 3. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Part Number: AN4802 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Location: Section 2.1, Table 3, page 4 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Revision: Rev 0, 10/2013 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  InstrItinData<IIC_LdStLHA,       [InstrStage<1, [E200Z710_LSU]>],
                                 [3, 1, 1]>,
  // Load and reserve uses latency 3. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Part Number: AN4802 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Location: Section 2.1, Table 3, page 4 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Revision: Rev 0, 10/2013 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  InstrItinData<IIC_LdStLWARX,     [InstrStage<1, [E200Z710_LSU]>],
                                 [3, 1, 1]>,
  // Loads with update use latency 3; the update uses 1. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Part Number: AN4802 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Location: Section 2.1, Table 3, page 4 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Revision: Rev 0, 10/2013 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  InstrItinData<IIC_LdStLoadUpd,   [InstrStage<1, [E200Z710_LSU]>],
                                 [3, 1, 1, 1]>,
  // Indexed loads with update use latency 3. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Part Number: AN4802 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Location: Section 2.1, Table 3, page 4 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // Reference Revision: Rev 0, 10/2013 File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  // FIXME: Authoritative core reference required. File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
  InstrItinData<IIC_LdStLoadUpdX,  [InstrStage<1, [E200Z710_LSU]>],
                                 [3, 1, 1, 1]>,
  InstrItinData<IIC_LdStLHAU,      [InstrStage<1, [E200Z710_LSU]>],
                                 [3, 1, 1, 1]>,
  InstrItinData<IIC_LdStLHAUX,     [InstrStage<1, [E200Z710_LSU]>],
                                 [3, 1, 1, 1]>,
  InstrItinData<IIC_LdStStore,     [InstrStage<1, [E200Z710_LSU]>],
                                 [3, 1, 1, 1]>,
  InstrItinData<IIC_LdStSTWCX,     [InstrStage<1, [E200Z710_LSU]>],
                                 [3, 1, 1, 1]>,
  InstrItinData<IIC_LdStSTU,       [InstrStage<1, [E200Z710_LSU]>],
                                 [3, 1, 1, 1]>,
  InstrItinData<IIC_LdStSTUX,      [InstrStage<1, [E200Z710_LSU]>],
                                 [3, 1, 1, 1]>,
  InstrItinData<IIC_LdStLMW,       [InstrStage<16, [E200Z710_LSU]>],
                                 [17, 1, 1]>,
  InstrItinData<IIC_LdStDCBF,      [InstrStage<1, [E200Z710_LSU]>],
                                 [1, 1, 1]>,
  InstrItinData<IIC_LdStDCBI,      [InstrStage<1, [E200Z710_LSU]>],
                                 [1, 1, 1]>,
  InstrItinData<IIC_LdStICBI,      [InstrStage<1, [E200Z710_LSU]>],
                                 [1, 1, 1]>,
  InstrItinData<IIC_LdStSync,      [InstrStage<1, [E200Z710_LSU]>],
                                 [1]>,
  InstrItinData<IIC_SprMFCR,       [InstrStage<1, [E200Z710_EU]>],
                                 [1, 1]>,
  InstrItinData<IIC_SprMFCRF,      [InstrStage<1, [E200Z710_EU]>],
                                 [1, 1]>,
  InstrItinData<IIC_SprMFMSR,      [InstrStage<1, [E200Z710_EU]>],
                                 [1, 1]>,
  InstrItinData<IIC_SprMFSPR,      [InstrStage<1, [E200Z710_EU]>],
                                 [1, 1]>,
  InstrItinData<IIC_SprMFTB,       [InstrStage<1, [E200Z710_EU]>],
                                 [1, 1]>,
  InstrItinData<IIC_SprMTSPR,      [InstrStage<1, [E200Z710_EU]>],
                                 [1, 1]>,
  InstrItinData<IIC_SprMFPMR,      [InstrStage<4, [E200Z710_EU]>],
                                 [4, 1]>,
  InstrItinData<IIC_SprMTPMR,      [InstrStage<4, [E200Z710_EU]>],
                                 [4, 1]>,
  // Table 15-3: mtmsr, wrtee, wrteei latency 6
  InstrItinData<IIC_SprMTMSR,      [InstrStage<6, [E200Z710_EU]>],
                                 [6, 1]>,
  InstrItinData<IIC_SprISYNC,      [InstrStage<6, [E200Z710_EU]>],
                                 [6]>,
  InstrItinData<IIC_SprRFI,        [InstrStage<6, [E200Z710_BU]>],
                                 [6]>,
  InstrItinData<IIC_SprSC,         [InstrStage<4, [E200Z710_BU]>],
                                 [4]>,
  // Table 15-6: efs* latency 4, throughput 1; efsdiv blocking 13
  InstrItinData<IIC_FPGeneral,     [InstrStage<1, [E200Z710_FPU]>],
                                 [4, 1, 1]>,
  InstrItinData<IIC_FPSGeneral,    [InstrStage<1, [E200Z710_FPU]>],
                                 [4, 1, 1]>,
  InstrItinData<IIC_FPDGeneral,    [InstrStage<1, [E200Z710_FPU]>],
                                 [4, 1, 1]>,
  InstrItinData<IIC_FPAddSub,      [InstrStage<1, [E200Z710_FPU]>],
                                 [4, 1, 1]>,
  InstrItinData<IIC_FPCompare,     [InstrStage<1, [E200Z710_FPU]>],
                                 [4, 1, 1]>,
  InstrItinData<IIC_FPFused,       [InstrStage<1, [E200Z710_FPU]>],
                                 [4, 1, 1, 1]>,
  InstrItinData<IIC_FPDivS,        [InstrStage<13, [E200Z710_FPU]>],
                                 [13, 1, 1]>,
  InstrItinData<IIC_FPDivD,        [InstrStage<13, [E200Z710_FPU]>],
                                 [13, 1, 1]>,
  InstrItinData<IIC_FPSqrtS,       [InstrStage<13, [E200Z710_FPU]>],
                                 [13, 1]>
]>;

// Implements: SRS233
def PPCE200Z710Model : SchedMachineModel {
  let IssueWidth = 1;        // 15.1 / AN4802 Table 3 Single Issue
  let LoadLatency = 3;       // Table 15-3 loads (non-multiple)
  let MispredictPenalty = 6; // Table 15-3 worst-case mispredicted branch

  let CompleteModel = 0;

  let Itineraries = PPCE200Z710Itineraries;
}
