//===-- PPCScheduleE200z6.td - e200z6 Scheduling Definitions -*- tablegen -*-===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//
//
// The e200z6 schedule header says the MPC5566 uses the same
// seven-stage pipeline as the e200z6. MPC5566RM section 1.5.1
// says the device uses the e200z6 core and that the CPU uses a
// seven-stage pipeline. That section does not say one
// instruction issues per cycle, and it does not name a silicon
// mask.
//
// Requirements:
//   MISSING - Derived device-specific requirement requires formal
//   allocation.
//
// References:
//   NXP:
//     chips/MPC5566 Microcontroller Reference Manual [MPC5566RM].pdf
//     Document: MPC5566RM
//     Revision: Rev. 2 on the cited page. The set cover says
//     Rev. 2.1, 05/2012.
//     Date: 05/2012 on the set cover
//     Section: 1.5.1 e200z6 Core Overview
//     Page: 1-12
//     PDF Page: 69
//     The device uses the e200z6 core. The e200z6 CPU uses a
//     seven-stage pipeline. The page does not say one
//     instruction issues per cycle and does not name a silicon
//     revision. The cited page names Freescale as the publisher.
//
// Applicability:
//   Chip: MPC5566
//   Silicon: unavailable
//   Core: e200z6
//   Restrictions: The itinerary lines are unchanged. Section
//   1.5.1 does not state issue width.
//
// Errata:
//   UNAVAILABLE. The MPC5566 Rev 0 errata file was not opened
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
// A stage length of 1 with a larger OperandCycles entry is a pipelined
// instruction: the unit can accept another instruction on the next cycle,
// and PPCInstrInfo::getInstrLatency reads the operand cycle. A stage as
// long as the latency is a blocking instruction (the manual's "blocking"
// rows). Where a table prints a range, the stage uses the high end.
//
//===----------------------------------------------------------------------===//

// Chapter 7: one integer pipe, one load/store pipe, one branch, and the SPE
// and embedded floating-point pipes. IssueWidth below is 1.
// The integer unit runs add, logical, compare, shift, rotate, multiply,
// and divide instructions.
// Reference Part Number: e200z6RM
// Reference Location: Section 7.1, page 7-2; Section 7.2.3.1, page 7-10
// Reference Revision: Rev. 0, 6/2004
// Defines the E200Z6_EU scheduling model.
def E200Z6_EU  : FuncUnit;
// The load/store unit runs loads, stores, SPE vector loads and stores,
// and the cache and TLB instructions.
// Reference Part Number: e200z6RM
// Reference Location: Section 7.1, page 7-2; Section 7.2.3.4, page 7-11
// Reference Revision: Rev. 0, 6/2004
// Defines the E200Z6_LSU scheduling model.
def E200Z6_LSU : FuncUnit;
// The branch unit resolves branch predictions and updates LR and CTR.
// Reference Part Number: e200z6RM
// Reference Location: Section 7.1, page 7-2; Section 7.2.3.5, page 7-11
// Reference Revision: Rev. 0, 6/2004
// Defines the E200Z6_BU scheduling model.
def E200Z6_BU  : FuncUnit;
// One unit stands for the embedded scalar and vector floating-point units.
// Reference Part Number: e200z6RM
// Reference Location: Section 7.1, Figure 7-1, pages 7-1 and 7-2
// Engineering Note: The manual shows two units; this model merges them
// into one. Issue is one instruction per cycle either way.
// Defines the E200Z6_FPU scheduling model.
def E200Z6_FPU : FuncUnit;
// The SPE unit runs the 64-bit SIMD integer instructions; SPE loads and
// stores go to the load/store unit.
// Reference Part Number: e200z6RM
// Reference Location: Section 7.1, page 7-2; Section 7.2.3.2, page 7-11
// Reference Revision: Rev. 0, 6/2004
// Defines the E200Z6_SPE scheduling model.
def E200Z6_SPE : FuncUnit;

// Table 7-1 (Book E), tables 7-2 through 7-6 (SPE and embedded floating
// point), and table 7-7 (per mnemonic). Operand cycles are the result
// latency, then one cycle per source.
// Defines the reference Location: Section 7.7, Table 7-1, page 7-23; Table 7-7, page 7-33 in this e200 schedule.
def PPCE200Z6Itineraries : ProcessorItineraries<
  [E200Z6_EU, E200Z6_LSU, E200Z6_BU, E200Z6_FPU, E200Z6_SPE], [], [
  // Table 7-1: integer arithmetic, logical, shift, rotate, compare, and CR
  // logical are latency 1, throughput 1.
  // add, and, or, neg, extsb, and the other simple integer ops: latency 1,
  // throughput 1.
  // Reference Part Number: e200z6RM
  // Reference Location: Section 7.7, Table 7-1, page 7-23; Table 7-7, page 7-33
  // Reference Revision: Rev. 0, 6/2004
  InstrItinData<IIC_IntSimple,     [InstrStage<1, [E200Z6_EU]>],
                                 [1, 1, 1]>,
  // addc, adde, andi., cntlzw, rlwinm, slw, srw, and similar ops: latency 1,
  // throughput 1.
  // Reference Part Number: e200z6RM
  // Reference Location: Table 7-1, page 7-23; Table 7-7, pages 7-33 to 7-36
  // Reference Revision: Rev. 0, 6/2004
  InstrItinData<IIC_IntGeneral,    [InstrStage<1, [E200Z6_EU]>],
                                 [1, 1, 1]>,
  // cmp, cmpi, cmpl, and cmpli: latency 1, throughput 1.
  // Reference Part Number: e200z6RM
  // Reference Location: Section 7.7, Table 7-1, page 7-23; Table 7-7, page 7-33
  // Reference Revision: Rev. 0, 6/2004
  InstrItinData<IIC_IntCompare,    [InstrStage<1, [E200Z6_EU]>],
                                 [1, 1, 1]>,
  // rlwimi: latency 1, throughput 1.
  // Reference Part Number: e200z6RM
  // Reference Location: Section 7.7, Table 7-1, page 7-23; Table 7-7, page 7-35
  // Reference Revision: Rev. 0, 6/2004
  InstrItinData<IIC_IntRotate,     [InstrStage<1, [E200Z6_EU]>],
                                 [1, 1, 1]>,
  // sraw and srawi: latency 1, throughput 1.
  // Reference Part Number: e200z6RM
  // Reference Location: Section 7.7, Table 7-1, page 7-23; Table 7-7, page 7-35
  // Reference Revision: Rev. 0, 6/2004
  InstrItinData<IIC_IntShift,      [InstrStage<1, [E200Z6_EU]>],
                                 [1, 1, 1]>,
  // isel: latency 1.
  // Reference Part Number: e200z6RM
  // Reference Location: Section 7.7, Table 7-7, page 7-34
  // Reference Revision: Rev. 0, 6/2004
  InstrItinData<IIC_IntISEL,       [InstrStage<1, [E200Z6_EU]>],
                                 [1, 1, 1, 1]>,
  // crand, cror, crxor, and the other CR logical ops: latency 1,
  // throughput 1.
  // Reference Part Number: e200z6RM
  // Reference Location: Section 7.7, Table 7-1, page 7-23; Table 7-7, page 7-33
  // Reference Revision: Rev. 0, 6/2004
  InstrItinData<IIC_BrCR,          [InstrStage<1, [E200Z6_EU]>],
                                 [1, 1, 1]>,
  // mcrf: latency 1, throughput 1.
  // Reference Part Number: e200z6RM
  // Reference Location: Section 7.7, Table 7-1, page 7-23; Table 7-7, page 7-34
  // Reference Revision: Rev. 0, 6/2004
  InstrItinData<IIC_BrMCR,         [InstrStage<1, [E200Z6_EU]>],
                                 [1, 1, 1]>,
  // mcrxr, mtcrf, and mtocrf: latency 1, the mtcr value of Table 7-1.
  // Reference Part Number: e200z6RM
  // Reference Location: Section 7.7, Table 7-1, page 7-23; Table 7-7, page 7-34
  // Reference Revision: Rev. 0, 6/2004
  // FIXME: Table 7-7 gives mtcrf latency 2, so the two tables disagree.
  InstrItinData<IIC_BrMCRX,        [InstrStage<1, [E200Z6_EU]>],
                                 [1, 1, 1]>,
  // Table 7-1: integer multiply latency 3, throughput 1.
  // mulhw and mullw: latency 3, throughput 1.
  // Reference Part Number: e200z6RM
  // Reference Location: Section 7.2.3.1, page 7-11; Table 7-1, page 7-23
  // Reference Revision: Rev. 0, 6/2004
  InstrItinData<IIC_IntMulHW,      [InstrStage<1, [E200Z6_EU]>],
                                 [3, 1, 1]>,
  // mulhwu: latency 3, throughput 1.
  // Reference Part Number: e200z6RM
  // Reference Location: Section 7.2.3.1, page 7-11; Table 7-1, page 7-23
  // Reference Revision: Rev. 0, 6/2004
  InstrItinData<IIC_IntMulHWU,     [InstrStage<1, [E200Z6_EU]>],
                                 [3, 1, 1]>,
  // mulli: latency 3, throughput 1.
  // Reference Part Number: e200z6RM
  // Reference Location: Section 7.2.3.1, page 7-11; Table 7-1, page 7-23
  // Reference Revision: Rev. 0, 6/2004
  InstrItinData<IIC_IntMulLI,      [InstrStage<1, [E200Z6_EU]>],
                                 [3, 1, 1]>,
  // No e200z6 instruction uses this doubleword multiply class.
  // Reference Part Number: e200z6RM
  // Reference Location: Section 7.7, Table 7-1, page 7-23
  // Engineering Note: Table 7-1 and Table 7-7 list no doubleword multiply;
  // the entry copies the word multiply latency of 3.
  InstrItinData<IIC_IntMulHD,      [InstrStage<1, [E200Z6_EU]>],
                                 [3, 1, 1]>,
  // Table 7-1 and table 7-7: integer divide 6-16, blocking. The high end
  // is the stage length.
  // divw and divwu take 6 to 16 cycles and block the integer unit.
  // Reference Part Number: e200z6RM
  // Reference Location: Section 7.2.3.1, page 7-11; Table 7-1, page 7-23
  // Engineering Note: One itinerary holds one value, so the stage uses the
  // 16-cycle worst case.
  InstrItinData<IIC_IntDivW,       [InstrStage<16, [E200Z6_EU]>],
                                 [16, 1, 1]>,
  // No e200z6 instruction uses this doubleword divide class.
  // Reference Part Number: e200z6RM
  // Reference Location: Section 7.2.3.1, page 7-11; Table 7-1, page 7-23
  // Engineering Note: Chapter 7 lists no doubleword divide; the entry copies
  // the 16-cycle word divide worst case.
  InstrItinData<IIC_IntDivD,       [InstrStage<16, [E200Z6_EU]>],
                                 [16, 1, 1]>,
  // Table 7-1: tw/twi latency 4 when the trap is taken.
  // tw and twi: latency 4 when the trap is taken.
  // Reference Part Number: e200z6RM
  // Reference Location: Section 7.7, Table 7-1, page 7-23; Table 7-7, page 7-36
  // Engineering Note: No time is given for a trap not taken, and Table 7-1
  // gives no throughput, so the stage also uses 4.
  InstrItinData<IIC_IntTrapW,      [InstrStage<4, [E200Z6_EU]>],
                                 [4, 1, 1]>,
  // No e200z6 instruction uses this doubleword trap class.
  // Reference Part Number: e200z6RM
  // Reference Location: Section 7.7, Table 7-1, page 7-23
  // Engineering Note: td and tdi are not listed; the entry copies the tw
  // trap-taken latency of 4.
  InstrItinData<IIC_IntTrapD,      [InstrStage<4, [E200Z6_EU]>],
                                 [4, 1, 1]>,
  // Table 7-1: branch latency 3, and the branch lookahead makes the common
  // path 1. MispredictPenalty carries the 3.
  // Branches take 3 cycles, or 1 when the BTB fetches the target early.
  // This entry uses 1; MispredictPenalty carries the 3.
  // Reference Part Number: e200z6RM
  // Reference Location: Table 7-1, page 7-23; Section 7.3.3, page 7-13
  // Engineering Note: Correctly predicted taken branches are the common case
  // in loops, which the BTB targets.
  // FIXME: rfci, rfdi, and sc also use this class; Table 7-7 gives them 4.
  InstrItinData<IIC_BrB,           [InstrStage<1, [E200Z6_BU]>],
                                 [1, 1]>,
  // Table 7-1: loads and stores (other than multiple) latency 3, throughput 1.
  // lbz, lhz, lwz and the indexed and byte-reversed forms, and SPE vector
  // loads: latency 3, throughput 1 for aligned operands.
  // Reference Part Number: e200z6RM
  // Reference Location: Section 7.2.3.4; Tables 7-1 and 7-3, pages 7-11 to 7-27
  // Reference Revision: Rev. 0, 6/2004
  // FIXME: mbar also uses this class; Table 7-7 gives it 1 plus sync time.
  InstrItinData<IIC_LdStLoad,      [InstrStage<1, [E200Z6_LSU]>],
                                 [3, 1, 1]>,
  // lha and lhax: latency 3, throughput 1 for aligned operands.
  // Reference Part Number: e200z6RM
  // Reference Location: Section 7.2.3.4, page 7-11; Table 7-1, page 7-23
  // Reference Revision: Rev. 0, 6/2004
  InstrItinData<IIC_LdStLHA,       [InstrStage<1, [E200Z6_LSU]>],
                                 [3, 1, 1]>,
  // lwarx: latency 3, throughput 1.
  // Reference Part Number: e200z6RM
  // Reference Location: Table 7-1, page 7-23; Table 7-7, page 7-34
  // Reference Revision: Rev. 0, 6/2004
  InstrItinData<IIC_LdStLWARX,     [InstrStage<1, [E200Z6_LSU]>],
                                 [3, 1, 1]>,
  // lbzu, lhzu, and lwzu: load data latency 3, throughput 1, aligned.
  // Reference Part Number: e200z6RM
  // Reference Location: Table 7-1, page 7-23; Table 7-7, page 7-34
  // Engineering Note: The updated base register gets cycle 1; chapter 7
  // gives no separate time for it.
  InstrItinData<IIC_LdStLoadUpd,   [InstrStage<1, [E200Z6_LSU]>],
                                 [3, 1, 1, 1]>,
  // lbzux, lhzux, and lwzux: load data latency 3, throughput 1, aligned.
  // Reference Part Number: e200z6RM
  // Reference Location: Table 7-1, page 7-23; Table 7-7, page 7-34
  // Engineering Note: The updated base register gets cycle 1; chapter 7
  // gives no separate time for it.
  InstrItinData<IIC_LdStLoadUpdX,  [InstrStage<1, [E200Z6_LSU]>],
                                 [3, 1, 1, 1]>,
  // lhau: load data latency 3, throughput 1, aligned.
  // Reference Part Number: e200z6RM
  // Reference Location: Table 7-1, page 7-23; Table 7-7, page 7-34
  // Engineering Note: The updated base register gets cycle 1; chapter 7
  // gives no separate time for it.
  InstrItinData<IIC_LdStLHAU,      [InstrStage<1, [E200Z6_LSU]>],
                                 [3, 1, 1, 1]>,
  // lhaux: load data latency 3, throughput 1, aligned.
  // Reference Part Number: e200z6RM
  // Reference Location: Table 7-1, page 7-23; Table 7-7, page 7-34
  // Engineering Note: The updated base register gets cycle 1; chapter 7
  // gives no separate time for it.
  InstrItinData<IIC_LdStLHAUX,     [InstrStage<1, [E200Z6_LSU]>],
                                 [3, 1, 1, 1]>,
  // stb, sth, stw and the indexed and byte-reversed forms, and SPE vector
  // stores: latency 3, throughput 1 for aligned operands.
  // Reference Part Number: e200z6RM
  // Reference Location: Section 7.2.3.4; Tables 7-1 and 7-3, pages 7-11 to 7-27
  // Engineering Note: A store writes no GPR, so the first operand cycle
  // carries the table value of 3.
  InstrItinData<IIC_LdStStore,     [InstrStage<1, [E200Z6_LSU]>],
                                 [3, 1, 1, 1]>,
  // stwcx.: latency 3, throughput 1.
  // Reference Part Number: e200z6RM
  // Reference Location: Table 7-1, page 7-23; Table 7-7, page 7-36
  // Engineering Note: A store writes no GPR, so the first operand cycle
  // carries the table value of 3.
  InstrItinData<IIC_LdStSTWCX,     [InstrStage<1, [E200Z6_LSU]>],
                                 [3, 1, 1, 1]>,
  // stbu, sthu, and stwu: latency 3, throughput 1, aligned.
  // Reference Part Number: e200z6RM
  // Reference Location: Table 7-1, page 7-23; Table 7-7, pages 7-35 to 7-36
  // Engineering Note: The 3 is given to the updated base register; chapter
  // 7 gives no separate time for the update.
  InstrItinData<IIC_LdStSTU,       [InstrStage<1, [E200Z6_LSU]>],
                                 [3, 1, 1, 1]>,
  // stbux, sthux, and stwux: latency 3, throughput 1, aligned.
  // Reference Part Number: e200z6RM
  // Reference Location: Table 7-1, page 7-23; Table 7-7, pages 7-35 to 7-36
  // Engineering Note: The 3 is given to the updated base register; chapter
  // 7 gives no separate time for the update.
  InstrItinData<IIC_LdStSTUX,      [InstrStage<1, [E200Z6_LSU]>],
                                 [3, 1, 1, 1]>,
  // Table 7-1 prints load/store multiple as 3+n/2. The 3 is the same load
  // latency; n is the word count, which one itinerary cannot vary. The n/2
  // term is left off this class.
  // lmw and stmw take 3 + n/2 cycles at most, n the word count. This
  // entry keeps the 3.
  // Reference Part Number: e200z6RM
  // Reference Location: Table 7-1, page 7-23; Table 7-7, pages 7-34 and 7-36
  // Engineering Note: An itinerary cannot vary with n, so the n/2 term and
  // the 1 + n/2 throughput are left out.
  InstrItinData<IIC_LdStLMW,       [InstrStage<1, [E200Z6_LSU]>],
                                 [3, 1, 1]>,
  // dcbf, dcbi, dcbst, dcbt, dcbtst, and dcbz run in the load/store unit.
  // Reference Part Number: e200z6RM
  // Reference Location: Section 7.2.3.4, page 7-11
  // Engineering Note: Chapter 7 gives no latency for cache instructions;
  // the load latency of 3 is used.
  InstrItinData<IIC_LdStDCBF,      [InstrStage<1, [E200Z6_LSU]>],
                                 [3, 1, 1]>,
  // No instruction uses this class; dcbi is in IIC_LdStDCBF.
  // Reference Part Number: e200z6RM
  // Reference Location: Section 7.2.3.4, page 7-11
  // Engineering Note: Chapter 7 gives no latency for cache instructions;
  // the load latency of 3 is used.
  InstrItinData<IIC_LdStDCBI,      [InstrStage<1, [E200Z6_LSU]>],
                                 [3, 1, 1]>,
  // icbi runs in the load/store unit.
  // Reference Part Number: e200z6RM
  // Reference Location: Section 7.2.3.4, page 7-11
  // Engineering Note: Chapter 7 gives no latency for cache instructions;
  // the load latency of 3 is used.
  InstrItinData<IIC_LdStICBI,      [InstrStage<1, [E200Z6_LSU]>],
                                 [3, 1, 1]>,
  // msync: latency 1 plus synchronization time; it is dispatch and
  // completion serialized.
  // Reference Part Number: e200z6RM
  // Reference Location: Section 7.7, Table 7-7, page 7-34
  // Engineering Note: The added synchronization time is not modeled.
  InstrItinData<IIC_LdStSync,      [InstrStage<1, [E200Z6_LSU]>],
                                 [1]>,
  // Table 7-1: mfspr/mfmsr of an internal register, mfcr, and mtcr are
  // latency 1. Debug and optional-unit SPR moves are latency 3 and are not
  // a separate itinerary class from the internal moves.
  // mfcr: latency 1, throughput 1.
  // Reference Part Number: e200z6RM
  // Reference Location: Section 7.7, Table 7-1, page 7-23; Table 7-7, page 7-34
  // Reference Revision: Rev. 0, 6/2004
  InstrItinData<IIC_SprMFCR,       [InstrStage<1, [E200Z6_EU]>],
                                 [1, 1]>,
  // mfocrf has no row in chapter 7.
  // Reference Part Number: e200z6RM
  // Reference Location: Section 7.7, Table 7-1, page 7-23
  // Engineering Note: The entry uses the mfcr latency of 1.
  InstrItinData<IIC_SprMFCRF,      [InstrStage<1, [E200Z6_EU]>],
                                 [1, 1]>,
  // mfmsr: latency 1, throughput 1.
  // Reference Part Number: e200z6RM
  // Reference Location: Section 7.7, Table 7-1, page 7-23; Table 7-7, page 7-34
  // Reference Revision: Rev. 0, 6/2004
  InstrItinData<IIC_SprMFMSR,      [InstrStage<1, [E200Z6_EU]>],
                                 [1, 1]>,
  // mfspr, mflr, and mfctr of internal SPRs: latency 1, throughput 1.
  // Reference Part Number: e200z6RM
  // Reference Location: Table 7-1, page 7-23; Table 7-7, page 7-34
  // Engineering Note: Debug and optional-unit SPRs take 3 plus serialization;
  // the class cannot tell them apart, so 1 is used.
  InstrItinData<IIC_SprMFSPR,      [InstrStage<1, [E200Z6_EU]>],
                                 [1, 1]>,
  // mftb has no row in chapter 7.
  // Reference Part Number: e200z6RM
  // Reference Location: Section 7.7, Table 7-1, page 7-23
  // Engineering Note: The time base is an internal non-debug SPR, so the
  // mfspr latency of 1 is used.
  InstrItinData<IIC_SprMFTB,       [InstrStage<1, [E200Z6_EU]>],
                                 [1, 1]>,
  // mtspr, mtlr, and mtctr of internal SPRs: latency 1, throughput 1.
  // Reference Part Number: e200z6RM
  // Reference Location: Table 7-1, page 7-23; Table 7-7, page 7-35
  // Engineering Note: Debug and optional-unit SPRs take 3 plus serialization;
  // the class cannot tell them apart, so 1 is used.
  InstrItinData<IIC_SprMTSPR,      [InstrStage<1, [E200Z6_EU]>],
                                 [1, 1]>,
  // Table 7-1: mtmsr, wrtee, and wrteei are latency 4, serialized.
  // mtmsr, wrtee, and wrteei: latency 4, throughput 4, completion
  // serialized.
  // Reference Part Number: e200z6RM
  // Reference Location: Table 7-1, page 7-23; Table 7-7, pages 7-34 and 7-36
  // Engineering Note: The extra serialization cycles ('&') are not modeled.
  InstrItinData<IIC_SprMTMSR,      [InstrStage<4, [E200Z6_EU]>],
                                 [4, 1]>,
  // Table 7-1: rfi, rfci, and rfdi are latency 4. sc is latency 4.
  // rfi and its VLE forms: latency 4.
  // Reference Part Number: e200z6RM
  // Reference Location: Table 7-1, page 7-23; Table 7-7, page 7-35
  // Reference Revision: Rev. 0, 6/2004
  InstrItinData<IIC_SprRFI,        [InstrStage<4, [E200Z6_BU]>],
                                 [4]>,
  // se_sc and e_sc: latency 4, the sc value of Table 7-7.
  // Reference Part Number: e200z6RM
  // Reference Location: Table 7-1, page 7-23; Table 7-7, page 7-35
  // Engineering Note: The VLE addendum gives no timing, so the Book E value
  // is assumed.
  // FIXME: The Book E sc uses IIC_BrB, not this class.
  InstrItinData<IIC_SprSC,         [InstrStage<4, [E200Z6_BU]>],
                                 [4]>,
  // Table 7-6: scalar embedded floating point latency 3, throughput 1.
  // efsdiv is 12, blocking. The eight EB689 multiply-adds are not in this
  // table; they use the same scalar floating-point latency.
  // efsmul, efsnabs, and efsneg: latency 3, throughput 1.
  // Reference Part Number: e200z6RM
  // Reference Location: Section 7.7.1.5, Table 7-6, page 7-32
  // Reference Revision: Rev. 0, 6/2004
  InstrItinData<IIC_FPGeneral,     [InstrStage<1, [E200Z6_FPU]>],
                                 [3, 1, 1]>,
  // efsabs, efssub, the efs conversions, and the evfscmp compares:
  // latency 3, throughput 1.
  // Reference Part Number: e200z6RM
  // Reference Location: Tables 7-5 and 7-6, pages 7-31 and 7-32
  // Reference Revision: Rev. 0, 6/2004
  InstrItinData<IIC_FPSGeneral,    [InstrStage<1, [E200Z6_FPU]>],
                                 [3, 1, 1]>,
  // No e200z6 instruction uses this class; the core has only
  // single-precision embedded floating point.
  // Reference Part Number: e200z6RM
  // Reference Location: Section 7.1, page 7-2; Table 7-6, page 7-32
  // Engineering Note: The entry copies the scalar single-precision latency
  // of 3.
  InstrItinData<IIC_FPDGeneral,    [InstrStage<1, [E200Z6_FPU]>],
                                 [3, 1, 1]>,
  // efsadd: latency 3, throughput 1.
  // Reference Part Number: e200z6RM
  // Reference Location: Section 7.7.1.5, Table 7-6, page 7-32
  // Reference Revision: Rev. 0, 6/2004
  InstrItinData<IIC_FPAddSub,      [InstrStage<1, [E200Z6_FPU]>],
                                 [3, 1, 1]>,
  // efscmp and efstst compares: latency 3, throughput 1.
  // Reference Part Number: e200z6RM
  // Reference Location: Section 7.7.1.5, Table 7-6, page 7-32
  // Reference Revision: Rev. 0, 6/2004
  InstrItinData<IIC_FPCompare,     [InstrStage<1, [E200Z6_FPU]>],
                                 [3, 1, 1]>,
  // efsmadd, efsmsub, efsnmadd, and efsnmsub: latency 3, throughput 1.
  // Reference Part Number: e200z6RM
  // Reference Location: Section 7.7.1.5, Table 7-6, page 7-32
  // Engineering Note: Table 7-6 has no row for them; the scalar latency is
  // assumed.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_FPFused,       [InstrStage<1, [E200Z6_FPU]>],
                                 [3, 1, 1, 1]>,
  // No e200z6 instruction uses this class; efsdiv and evfsdiv use
  // IIC_FPDivD.
  // Reference Part Number: e200z6RM
  // Reference Location: Section 7.7.1.5, Table 7-6, page 7-32
  // Engineering Note: The entry copies the efsdiv latency of 12.
  InstrItinData<IIC_FPDivS,        [InstrStage<12, [E200Z6_FPU]>],
                                 [12, 1, 1]>,
  // efsdiv and evfsdiv: latency 12, throughput 12, blocking.
  // Reference Part Number: e200z6RM
  // Reference Location: Tables 7-5 and 7-6, pages 7-31 and 7-32
  // Reference Revision: Rev. 0, 6/2004
  InstrItinData<IIC_FPDivD,        [InstrStage<12, [E200Z6_FPU]>],
                                 [12, 1, 1]>,
  // Table 7-2: simple SPE integer (absolute, add, logical, shift, merge)
  // latency 1, throughput 1. Table 7-5: vector floating point latency 3,
  // throughput 1, except evfsdiv which is IIC_FPDivD above.
  // SPE simple integer ops (evabs, evaddw, evand, evmergehi, evrlw, evsel):
  // latency 1, throughput 1.
  // Reference Part Number: e200z6RM
  // Reference Location: Section 7.7.1.1, Table 7-2, pages 7-24 and 7-25
  // Reference Revision: Rev. 0, 6/2004
  // FIXME: evfsabs, evfsnabs, evfsneg, and evfstst* also use this class;
  // Table 7-5 gives them latency 3.
  InstrItinData<IIC_VecGeneral,    [InstrStage<1, [E200Z6_SPE]>],
                                 [1, 1, 1]>,
  // No e200z6 instruction uses this class.
  // Reference Part Number: e200z6RM
  // Reference Location: Section 7.7.1.1, Table 7-2, pages 7-24 and 7-25
  // Engineering Note: The entry copies the SPE simple integer latency of 1.
  InstrItinData<IIC_VecPerm,       [InstrStage<1, [E200Z6_SPE]>],
                                 [1, 1, 1]>,
  // No e200z6 instruction uses this class. The evfs vector float ops use
  // IIC_VecComplex, IIC_VecGeneral, IIC_FPSGeneral, and IIC_FPDivD.
  // Reference Part Number: e200z6RM
  // Reference Location: Section 7.7.1.4, Table 7-5, page 7-31
  // Engineering Note: The entry copies the Table 7-5 latency of 3.
  InstrItinData<IIC_VecFP,         [InstrStage<1, [E200Z6_FPU]>],
                                 [3, 1, 1]>,
  // No e200z6 instruction uses this class; evfscmpeq, evfscmpgt, and
  // evfscmplt use IIC_FPSGeneral.
  // Reference Part Number: e200z6RM
  // Reference Location: Section 7.7.1.4, Table 7-5, page 7-31
  // Engineering Note: The entry copies the Table 7-5 latency of 3.
  InstrItinData<IIC_VecFPCompare,  [InstrStage<1, [E200Z6_FPU]>],
                                 [3, 1, 1]>,
  // Table 7-4: SPE multiply and MAC latency 3, throughput 1. evdivws and
  // evdivwu in the same table are 12-32 and data-dependent. They share
  // IIC_VecComplex with the multiplies, so this class follows the multiply
  // row. Table 7-3: SPE loads and stores are the load/store classes above.
  // SPE multiply and multiply-accumulate, and evfsadd, evfsmul, evfssub,
  // and the evfs conversions: latency 3, throughput 1.
  // Reference Part Number: e200z6RM
  // Reference Location: Tables 7-4 and 7-5, pages 7-27 to 7-31
  // Reference Revision: Rev. 0, 6/2004
  // FIXME: evdivws and evdivwu (12 to 32, blocking), and the 1-cycle
  // evaddsmiaaw and evsubfsmiaaw families and evmra, are modeled as 3.
  InstrItinData<IIC_VecComplex,    [InstrStage<1, [E200Z6_SPE]>],
                                 [3, 1, 1]>
]>;

//===----------------------------------------------------------------------===//
// e200z6 machine model. Single issue (e200z6RM chapter 7; MPC5566RM 1.5.1).

// PPCE200Z6Model is the scheduling model.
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
// Defines the reference Location: Section 7.1, page 7-2; Section 7.2.3, page 7-10 in this e200 schedule.
def PPCE200Z6Model : SchedMachineModel {
  // The core dispatches one instruction per cycle, with no parallel issue.
  // Reference Part Number: e200z6RM
  // Reference Location: Section 7.1, page 7-2; Section 7.2.3, page 7-10
  // Reference Revision: Rev. 0, 6/2004
  let IssueWidth = 1;
  // Loads free of data dependencies have latency 3.
  // Reference Part Number: e200z6RM
  // Reference Location: Section 7.2.3.4, page 7-11; Table 7-1, page 7-23
  // Reference Revision: Rev. 0, 6/2004
  let LoadLatency = 3;       // Table 7-1.
  // A taken branch with no prediction takes 3 cycles to refill the
  // pipeline.
  // Reference Part Number: e200z6RM
  // Reference Location: Section 7.3.3, page 7-13; Table 7-1, page 7-23
  // Engineering Note: The manual gives no separate mispredict cost, so this
  // refill time is used.
  let MispredictPenalty = 3; // Table 7-1 branch latency. The common path is 1.
  // Chapter 7 does not give timing for every instruction, so the model is
  // not complete.
  // Reference Part Number: e200z6RM
  // Reference Location: Section 7.7, page 7-22
  // Engineering Note: isync and tlbsync classes have no entry and use LLVM
  // defaults.
  let CompleteModel = 0;
  let Itineraries = PPCE200Z6Itineraries;
}
