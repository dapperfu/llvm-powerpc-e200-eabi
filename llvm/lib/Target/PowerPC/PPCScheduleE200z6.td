//===-- PPCScheduleE200z6.td - e200z6 Scheduling Definitions -*- tablegen -*-===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//
//
// Itinerary for the e200z6 pipeline. e200z6RM, Rev. 0, chapter 7: one issue
// per cycle, seven stages. MPC5566RM, Rev. 2, section 1.5.1 uses that same
// pipeline. e200z6 and e200z6vle share this model. The VLE addendum
// (e200z6RMAD1) has no pipeline chapter.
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
// The integer unit runs add, logical, compare, shift, rotate, multiply, File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
// and divide instructions. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
// Reference Part Number: e200z6RM File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
// Reference Location: Section 7.1, page 7-2; Section 7.2.3.1, page 7-10 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
// Reference Revision: Rev. 0, 6/2004 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
def E200Z6_EU  : FuncUnit;
// The load/store unit runs loads, stores, SPE vector loads and stores, File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
// and the cache and TLB instructions. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
// Reference Part Number: e200z6RM File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
// Reference Location: Section 7.1, page 7-2; Section 7.2.3.4, page 7-11 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
// Reference Revision: Rev. 0, 6/2004 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
def E200Z6_LSU : FuncUnit;
// The branch unit resolves branch predictions and updates LR and CTR. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
// Reference Part Number: e200z6RM File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
// Reference Location: Section 7.1, page 7-2; Section 7.2.3.5, page 7-11 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
// Reference Revision: Rev. 0, 6/2004 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
def E200Z6_BU  : FuncUnit;
// One unit stands for the embedded scalar and vector floating-point units. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
// Reference Part Number: e200z6RM File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
// Reference Location: Section 7.1, Figure 7-1, pages 7-1 and 7-2 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
// Engineering Note: The manual shows two units; this model merges them File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
// into one. Issue is one instruction per cycle either way. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
def E200Z6_FPU : FuncUnit;
// The SPE unit runs the 64-bit SIMD integer instructions; SPE loads and File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
// stores go to the load/store unit. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
// Reference Part Number: e200z6RM File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
// Reference Location: Section 7.1, page 7-2; Section 7.2.3.2, page 7-11 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
// Reference Revision: Rev. 0, 6/2004 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
def E200Z6_SPE : FuncUnit;

// Table 7-1 (Book E), tables 7-2 through 7-6 (SPE and embedded floating
// point), and table 7-7 (per mnemonic). Operand cycles are the result
// latency, then one cycle per source.
def PPCE200Z6Itineraries : ProcessorItineraries<
  [E200Z6_EU, E200Z6_LSU, E200Z6_BU, E200Z6_FPU, E200Z6_SPE], [], [
  // Table 7-1: integer arithmetic, logical, shift, rotate, compare, and CR
  // logical are latency 1, throughput 1.
  // add, and, or, neg, extsb, and the other simple integer ops: latency 1, File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // throughput 1. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // Reference Part Number: e200z6RM File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // Reference Location: Section 7.7, Table 7-1, page 7-23; Table 7-7, page 7-33 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // Reference Revision: Rev. 0, 6/2004 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  InstrItinData<IIC_IntSimple,     [InstrStage<1, [E200Z6_EU]>],
                                 [1, 1, 1]>,
  // addc, adde, andi., cntlzw, rlwinm, slw, srw, and similar ops: latency 1, File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // throughput 1. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // Reference Part Number: e200z6RM File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // Reference Location: Table 7-1, page 7-23; Table 7-7, pages 7-33 to 7-36 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // Reference Revision: Rev. 0, 6/2004 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  InstrItinData<IIC_IntGeneral,    [InstrStage<1, [E200Z6_EU]>],
                                 [1, 1, 1]>,
  // cmp, cmpi, cmpl, and cmpli: latency 1, throughput 1. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // Reference Part Number: e200z6RM File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // Reference Location: Section 7.7, Table 7-1, page 7-23; Table 7-7, page 7-33 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // Reference Revision: Rev. 0, 6/2004 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  InstrItinData<IIC_IntCompare,    [InstrStage<1, [E200Z6_EU]>],
                                 [1, 1, 1]>,
  // rlwimi: latency 1, throughput 1. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // Reference Part Number: e200z6RM File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // Reference Location: Section 7.7, Table 7-1, page 7-23; Table 7-7, page 7-35 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // Reference Revision: Rev. 0, 6/2004 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  InstrItinData<IIC_IntRotate,     [InstrStage<1, [E200Z6_EU]>],
                                 [1, 1, 1]>,
  // sraw and srawi: latency 1, throughput 1. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // Reference Part Number: e200z6RM File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // Reference Location: Section 7.7, Table 7-1, page 7-23; Table 7-7, page 7-35 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // Reference Revision: Rev. 0, 6/2004 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  InstrItinData<IIC_IntShift,      [InstrStage<1, [E200Z6_EU]>],
                                 [1, 1, 1]>,
  // isel: latency 1. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // Reference Part Number: e200z6RM File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // Reference Location: Section 7.7, Table 7-7, page 7-34 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // Reference Revision: Rev. 0, 6/2004 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  InstrItinData<IIC_IntISEL,       [InstrStage<1, [E200Z6_EU]>],
                                 [1, 1, 1, 1]>,
  // crand, cror, crxor, and the other CR logical ops: latency 1, File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // throughput 1. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // Reference Part Number: e200z6RM File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // Reference Location: Section 7.7, Table 7-1, page 7-23; Table 7-7, page 7-33 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // Reference Revision: Rev. 0, 6/2004 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  InstrItinData<IIC_BrCR,          [InstrStage<1, [E200Z6_EU]>],
                                 [1, 1, 1]>,
  // mcrf: latency 1, throughput 1. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // Reference Part Number: e200z6RM File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // Reference Location: Section 7.7, Table 7-1, page 7-23; Table 7-7, page 7-34 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // Reference Revision: Rev. 0, 6/2004 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  InstrItinData<IIC_BrMCR,         [InstrStage<1, [E200Z6_EU]>],
                                 [1, 1, 1]>,
  // mcrxr, mtcrf, and mtocrf: latency 1, the mtcr value of Table 7-1. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // Reference Part Number: e200z6RM File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // Reference Location: Section 7.7, Table 7-1, page 7-23; Table 7-7, page 7-34 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // Reference Revision: Rev. 0, 6/2004 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // FIXME: Table 7-7 gives mtcrf latency 2, so the two tables disagree. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  InstrItinData<IIC_BrMCRX,        [InstrStage<1, [E200Z6_EU]>],
                                 [1, 1, 1]>,
  // Table 7-1: integer multiply latency 3, throughput 1.
  // mulhw and mullw: latency 3, throughput 1. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // Reference Part Number: e200z6RM File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // Reference Location: Section 7.2.3.1, page 7-11; Table 7-1, page 7-23 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // Reference Revision: Rev. 0, 6/2004 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  InstrItinData<IIC_IntMulHW,      [InstrStage<1, [E200Z6_EU]>],
                                 [3, 1, 1]>,
  // mulhwu: latency 3, throughput 1. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // Reference Part Number: e200z6RM File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // Reference Location: Section 7.2.3.1, page 7-11; Table 7-1, page 7-23 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // Reference Revision: Rev. 0, 6/2004 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  InstrItinData<IIC_IntMulHWU,     [InstrStage<1, [E200Z6_EU]>],
                                 [3, 1, 1]>,
  // mulli: latency 3, throughput 1. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // Reference Part Number: e200z6RM File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // Reference Location: Section 7.2.3.1, page 7-11; Table 7-1, page 7-23 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // Reference Revision: Rev. 0, 6/2004 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  InstrItinData<IIC_IntMulLI,      [InstrStage<1, [E200Z6_EU]>],
                                 [3, 1, 1]>,
  // No e200z6 instruction uses this doubleword multiply class. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // Reference Part Number: e200z6RM File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // Reference Location: Section 7.7, Table 7-1, page 7-23 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // Engineering Note: Table 7-1 and Table 7-7 list no doubleword multiply; File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // the entry copies the word multiply latency of 3. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  InstrItinData<IIC_IntMulHD,      [InstrStage<1, [E200Z6_EU]>],
                                 [3, 1, 1]>,
  // Table 7-1 and table 7-7: integer divide 6-16, blocking. The high end
  // is the stage length.
  // divw and divwu take 6 to 16 cycles and block the integer unit. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
  // Reference Part Number: e200z6RM File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
  // Reference Location: Section 7.2.3.1, page 7-11; Table 7-1, page 7-23 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
  // Engineering Note: One itinerary holds one value, so the stage uses the File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
  // 16-cycle worst case. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
  InstrItinData<IIC_IntDivW,       [InstrStage<16, [E200Z6_EU]>],
                                 [16, 1, 1]>,
  // No e200z6 instruction uses this doubleword divide class. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
  // Reference Part Number: e200z6RM File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
  // Reference Location: Section 7.2.3.1, page 7-11; Table 7-1, page 7-23 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
  // Engineering Note: Chapter 7 lists no doubleword divide; the entry copies File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
  // the 16-cycle word divide worst case. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
  InstrItinData<IIC_IntDivD,       [InstrStage<16, [E200Z6_EU]>],
                                 [16, 1, 1]>,
  // Table 7-1: tw/twi latency 4 when the trap is taken.
  // tw and twi: latency 4 when the trap is taken. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // Reference Part Number: e200z6RM File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // Reference Location: Section 7.7, Table 7-1, page 7-23; Table 7-7, page 7-36 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // Engineering Note: No time is given for a trap not taken, and Table 7-1 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // gives no throughput, so the stage also uses 4. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  InstrItinData<IIC_IntTrapW,      [InstrStage<4, [E200Z6_EU]>],
                                 [4, 1, 1]>,
  // No e200z6 instruction uses this doubleword trap class. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // Reference Part Number: e200z6RM File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // Reference Location: Section 7.7, Table 7-1, page 7-23 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // Engineering Note: td and tdi are not listed; the entry copies the tw File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // trap-taken latency of 4. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  InstrItinData<IIC_IntTrapD,      [InstrStage<4, [E200Z6_EU]>],
                                 [4, 1, 1]>,
  // Table 7-1: branch latency 3, and the branch lookahead makes the common
  // path 1. MispredictPenalty carries the 3.
  // Branches take 3 cycles, or 1 when the BTB fetches the target early. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
  // This entry uses 1; MispredictPenalty carries the 3. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
  // Reference Part Number: e200z6RM File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
  // Reference Location: Table 7-1, page 7-23; Section 7.3.3, page 7-13 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
  // Engineering Note: Correctly predicted taken branches are the common case File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
  // in loops, which the BTB targets. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
  // FIXME: rfci, rfdi, and sc also use this class; Table 7-7 gives them 4. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
  InstrItinData<IIC_BrB,           [InstrStage<1, [E200Z6_BU]>],
                                 [1, 1]>,
  // Table 7-1: loads and stores (other than multiple) latency 3, throughput 1.
  // lbz, lhz, lwz and the indexed and byte-reversed forms, and SPE vector File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
  // loads: latency 3, throughput 1 for aligned operands. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
  // Reference Part Number: e200z6RM File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
  // Reference Location: Section 7.2.3.4; Tables 7-1 and 7-3, pages 7-11 to 7-27 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
  // Reference Revision: Rev. 0, 6/2004 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
  // FIXME: mbar also uses this class; Table 7-7 gives it 1 plus sync time. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
  InstrItinData<IIC_LdStLoad,      [InstrStage<1, [E200Z6_LSU]>],
                                 [3, 1, 1]>,
  // lha and lhax: latency 3, throughput 1 for aligned operands. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
  // Reference Part Number: e200z6RM File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
  // Reference Location: Section 7.2.3.4, page 7-11; Table 7-1, page 7-23 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
  // Reference Revision: Rev. 0, 6/2004 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
  InstrItinData<IIC_LdStLHA,       [InstrStage<1, [E200Z6_LSU]>],
                                 [3, 1, 1]>,
  // lwarx: latency 3, throughput 1. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // Reference Part Number: e200z6RM File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // Reference Location: Table 7-1, page 7-23; Table 7-7, page 7-34 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // Reference Revision: Rev. 0, 6/2004 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  InstrItinData<IIC_LdStLWARX,     [InstrStage<1, [E200Z6_LSU]>],
                                 [3, 1, 1]>,
  // lbzu, lhzu, and lwzu: load data latency 3, throughput 1, aligned. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // Reference Part Number: e200z6RM File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // Reference Location: Table 7-1, page 7-23; Table 7-7, page 7-34 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // Engineering Note: The updated base register gets cycle 1; chapter 7 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // gives no separate time for it. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  InstrItinData<IIC_LdStLoadUpd,   [InstrStage<1, [E200Z6_LSU]>],
                                 [3, 1, 1, 1]>,
  // lbzux, lhzux, and lwzux: load data latency 3, throughput 1, aligned. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // Reference Part Number: e200z6RM File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // Reference Location: Table 7-1, page 7-23; Table 7-7, page 7-34 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // Engineering Note: The updated base register gets cycle 1; chapter 7 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // gives no separate time for it. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  InstrItinData<IIC_LdStLoadUpdX,  [InstrStage<1, [E200Z6_LSU]>],
                                 [3, 1, 1, 1]>,
  // lhau: load data latency 3, throughput 1, aligned. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // Reference Part Number: e200z6RM File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // Reference Location: Table 7-1, page 7-23; Table 7-7, page 7-34 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // Engineering Note: The updated base register gets cycle 1; chapter 7 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // gives no separate time for it. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  InstrItinData<IIC_LdStLHAU,      [InstrStage<1, [E200Z6_LSU]>],
                                 [3, 1, 1, 1]>,
  // lhaux: load data latency 3, throughput 1, aligned. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // Reference Part Number: e200z6RM File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // Reference Location: Table 7-1, page 7-23; Table 7-7, page 7-34 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // Engineering Note: The updated base register gets cycle 1; chapter 7 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  // gives no separate time for it. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 239, 251, 254 to 255, 263 to 264
  InstrItinData<IIC_LdStLHAUX,     [InstrStage<1, [E200Z6_LSU]>],
                                 [3, 1, 1, 1]>,
  // stb, sth, stw and the indexed and byte-reversed forms, and SPE vector File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
  // stores: latency 3, throughput 1 for aligned operands. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
  // Reference Part Number: e200z6RM File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
  // Reference Location: Section 7.2.3.4; Tables 7-1 and 7-3, pages 7-11 to 7-27 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
  // Engineering Note: A store writes no GPR, so the first operand cycle File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
  // carries the table value of 3. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
  InstrItinData<IIC_LdStStore,     [InstrStage<1, [E200Z6_LSU]>],
                                 [3, 1, 1, 1]>,
  // stwcx.: latency 3, throughput 1. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 251, 264
  // Reference Part Number: e200z6RM File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 251, 264
  // Reference Location: Table 7-1, page 7-23; Table 7-7, page 7-36 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 251, 264
  // Engineering Note: A store writes no GPR, so the first operand cycle File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 251, 264
  // carries the table value of 3. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 251, 264
  InstrItinData<IIC_LdStSTWCX,     [InstrStage<1, [E200Z6_LSU]>],
                                 [3, 1, 1, 1]>,
  // stbu, sthu, and stwu: latency 3, throughput 1, aligned. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 251, 263 to 264
  // Reference Part Number: e200z6RM File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 251, 263 to 264
  // Reference Location: Table 7-1, page 7-23; Table 7-7, pages 7-35 to 7-36 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 251, 263 to 264
  // Engineering Note: The 3 is given to the updated base register; chapter File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 251, 263 to 264
  // 7 gives no separate time for the update. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 251, 263 to 264
  InstrItinData<IIC_LdStSTU,       [InstrStage<1, [E200Z6_LSU]>],
                                 [3, 1, 1, 1]>,
  // stbux, sthux, and stwux: latency 3, throughput 1, aligned. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 251, 263 to 264
  // Reference Part Number: e200z6RM File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 251, 263 to 264
  // Reference Location: Table 7-1, page 7-23; Table 7-7, pages 7-35 to 7-36 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 251, 263 to 264
  // Engineering Note: The 3 is given to the updated base register; chapter File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 251, 263 to 264
  // 7 gives no separate time for the update. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf PDF p. 251, 263 to 264
  InstrItinData<IIC_LdStSTUX,      [InstrStage<1, [E200Z6_LSU]>],
                                 [3, 1, 1, 1]>,
  // Table 7-1 prints load/store multiple as 3+n/2. The 3 is the same load
  // latency; n is the word count, which one itinerary cannot vary. The n/2
  // term is left off this class.
  // lmw and stmw take 3 + n/2 cycles at most, n the word count. This File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
  // entry keeps the 3. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
  // Reference Part Number: e200z6RM File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
  // Reference Location: Table 7-1, page 7-23; Table 7-7, pages 7-34 and 7-36 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
  // Engineering Note: An itinerary cannot vary with n, so the n/2 term and File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
  // the 1 + n/2 throughput are left out. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
  InstrItinData<IIC_LdStLMW,       [InstrStage<1, [E200Z6_LSU]>],
                                 [3, 1, 1]>,
  // dcbf, dcbi, dcbst, dcbt, dcbtst, and dcbz run in the load/store unit. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
  // Reference Part Number: e200z6RM File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
  // Reference Location: Section 7.2.3.4, page 7-11 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
  // Engineering Note: Chapter 7 gives no latency for cache instructions; File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
  // the load latency of 3 is used. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
  InstrItinData<IIC_LdStDCBF,      [InstrStage<1, [E200Z6_LSU]>],
                                 [3, 1, 1]>,
  // No instruction uses this class; dcbi is in IIC_LdStDCBF. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
  // Reference Part Number: e200z6RM File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
  // Reference Location: Section 7.2.3.4, page 7-11 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
  // Engineering Note: Chapter 7 gives no latency for cache instructions; File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
  // the load latency of 3 is used. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
  InstrItinData<IIC_LdStDCBI,      [InstrStage<1, [E200Z6_LSU]>],
                                 [3, 1, 1]>,
  // icbi runs in the load/store unit. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
  // Reference Part Number: e200z6RM File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
  // Reference Location: Section 7.2.3.4, page 7-11 File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
  // Engineering Note: Chapter 7 gives no latency for cache instructions; File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
  // the load latency of 3 is used. File: e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf
  InstrItinData<IIC_LdStICBI,      [InstrStage<1, [E200Z6_LSU]>],
                                 [3, 1, 1]>,
  // Chapter 7 has no separate msync row.
  InstrItinData<IIC_LdStSync,      [InstrStage<1, [E200Z6_LSU]>],
                                 [1]>,
  // Table 7-1: mfspr/mfmsr of an internal register, mfcr, and mtcr are
  // latency 1. Debug and optional-unit SPR moves are latency 3 and are not
  // a separate itinerary class from the internal moves.
  InstrItinData<IIC_SprMFCR,       [InstrStage<1, [E200Z6_EU]>],
                                 [1, 1]>,
  InstrItinData<IIC_SprMFCRF,      [InstrStage<1, [E200Z6_EU]>],
                                 [1, 1]>,
  InstrItinData<IIC_SprMFMSR,      [InstrStage<1, [E200Z6_EU]>],
                                 [1, 1]>,
  InstrItinData<IIC_SprMFSPR,      [InstrStage<1, [E200Z6_EU]>],
                                 [1, 1]>,
  InstrItinData<IIC_SprMFTB,       [InstrStage<1, [E200Z6_EU]>],
                                 [1, 1]>,
  InstrItinData<IIC_SprMTSPR,      [InstrStage<1, [E200Z6_EU]>],
                                 [1, 1]>,
  // Table 7-1: mtmsr, wrtee, and wrteei are latency 4, serialized.
  InstrItinData<IIC_SprMTMSR,      [InstrStage<4, [E200Z6_EU]>],
                                 [4, 1]>,
  // Table 7-1: rfi, rfci, and rfdi are latency 4. sc is latency 4.
  InstrItinData<IIC_SprRFI,        [InstrStage<4, [E200Z6_BU]>],
                                 [4]>,
  InstrItinData<IIC_SprSC,         [InstrStage<4, [E200Z6_BU]>],
                                 [4]>,
  // Table 7-6: scalar embedded floating point latency 3, throughput 1.
  // efsdiv is 12, blocking. The eight EB689 multiply-adds are not in this
  // table; they use the same scalar floating-point latency.
  InstrItinData<IIC_FPGeneral,     [InstrStage<1, [E200Z6_FPU]>],
                                 [3, 1, 1]>,
  InstrItinData<IIC_FPSGeneral,    [InstrStage<1, [E200Z6_FPU]>],
                                 [3, 1, 1]>,
  InstrItinData<IIC_FPDGeneral,    [InstrStage<1, [E200Z6_FPU]>],
                                 [3, 1, 1]>,
  InstrItinData<IIC_FPAddSub,      [InstrStage<1, [E200Z6_FPU]>],
                                 [3, 1, 1]>,
  InstrItinData<IIC_FPCompare,     [InstrStage<1, [E200Z6_FPU]>],
                                 [3, 1, 1]>,
  InstrItinData<IIC_FPFused,       [InstrStage<1, [E200Z6_FPU]>],
                                 [3, 1, 1, 1]>,
  InstrItinData<IIC_FPDivS,        [InstrStage<12, [E200Z6_FPU]>],
                                 [12, 1, 1]>,
  InstrItinData<IIC_FPDivD,        [InstrStage<12, [E200Z6_FPU]>],
                                 [12, 1, 1]>,
  // Table 7-2: simple SPE integer (absolute, add, logical, shift, merge)
  // latency 1, throughput 1. Table 7-5: vector floating point latency 3,
  // throughput 1, except evfsdiv which is IIC_FPDivD above.
  InstrItinData<IIC_VecGeneral,    [InstrStage<1, [E200Z6_SPE]>],
                                 [1, 1, 1]>,
  InstrItinData<IIC_VecPerm,       [InstrStage<1, [E200Z6_SPE]>],
                                 [1, 1, 1]>,
  InstrItinData<IIC_VecFP,         [InstrStage<1, [E200Z6_FPU]>],
                                 [3, 1, 1]>,
  InstrItinData<IIC_VecFPCompare,  [InstrStage<1, [E200Z6_FPU]>],
                                 [3, 1, 1]>,
  // Table 7-4: SPE multiply and MAC latency 3, throughput 1. evdivws and
  // evdivwu in the same table are 12-32 and data-dependent. They share
  // IIC_VecComplex with the multiplies, so this class follows the multiply
  // row. Table 7-3: SPE loads and stores are the load/store classes above.
  InstrItinData<IIC_VecComplex,    [InstrStage<1, [E200Z6_SPE]>],
                                 [3, 1, 1]>
]>;

//===----------------------------------------------------------------------===//
// e200z6 machine model. Single issue (e200z6RM chapter 7; MPC5566RM 1.5.1).

def PPCE200Z6Model : SchedMachineModel {
  let IssueWidth = 1;
  let LoadLatency = 3;       // Table 7-1.
  let MispredictPenalty = 3; // Table 7-1 branch latency. The common path is 1.
  let CompleteModel = 0;
  let Itineraries = PPCE200Z6Itineraries;
}
