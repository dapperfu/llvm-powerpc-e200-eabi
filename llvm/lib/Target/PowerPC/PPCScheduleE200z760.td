//===-- PPCScheduleE200z760.td - e200z760 Scheduling Defs ---*- tablegen -*-===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//
//
// Itinerary for the e200z760n3. e200z760RM, Rev. 2: table 4-1 (dual issue),
// tables 4-2, 4-3, and 4-4 (Book E timing), section 4.2.3 (embedded floating
// point), and section 6.3 (SPE timing, tables 6-14 through 6-25). Table 4-4
// lists Book E mnemonics and does not list ev* forms. SPE timing is section
// 6.3, which table 4-3 points at.
//
// A stage length of 1 with a larger OperandCycles entry is a pipelined
// instruction. A stage as long as the latency is a blocking instruction.
// Where a table prints a range, the stage uses the high end.
//
//===----------------------------------------------------------------------===//

// Table 4-1: two integer units, one of which multiplies and divides; one
// load/store unit; one branch unit; scalar and vector floating point, which
// do not issue in the same cycle; vector integer (SPE).
// First of two integer execution units. Two units let most instructions
// dual issue.
// Reference Part Number: e200z760RM
// Reference Location: Section 4.1, page 4-3
// Reference Revision: Rev. 2, 06/2012
// Defines the E200Z760_EU0 scheduling model.
def E200Z760_EU0 : FuncUnit;
// Second integer execution unit. The model runs multiply and divide only
// here.
// Reference Part Number: e200z760RM
// Reference Location: Section 4.1, page 4-3
// Engineering Note: The manual has one blocking divide unit but does not
// say which unit multiplies; tying multiply to EU1 is a model choice.
// Defines the multiply and divide in this e200 schedule.
def E200Z760_EU1 : FuncUnit; // multiply and divide
// The single load/store unit.
// Reference Part Number: e200z760RM
// Reference Location: Section 4.1, page 4-3
// Reference Revision: Rev. 2, 06/2012
// Defines the E200Z760_LSU scheduling model.
def E200Z760_LSU : FuncUnit;
// Branch unit, with a 32-entry branch target buffer and a 3-entry return
// stack.
// Reference Part Number: e200z760RM
// Reference Location: Section 4.1.3, page 4-3
// Reference Revision: Rev. 2, 06/2012
// Defines the E200Z760_BU scheduling model.
def E200Z760_BU  : FuncUnit;
// One unit for scalar and vector EFPU floating point.
// Reference Part Number: e200z760RM
// Reference Location: Section 4.1, Table 4-1, page 4-3
// Engineering Note: Table 4-1 does not let scalar and vector float issue in
// the same cycle, so the model shares one unit.
// Defines the E200Z760_FPU scheduling model.
def E200Z760_FPU : FuncUnit;
// Vector integer (SPE) unit.
// Reference Part Number: e200z760RM
// Reference Location: Section 4.2, page 4-4
// Reference Revision: Rev. 2, 06/2012
// Defines the E200Z760_SPE scheduling model.
def E200Z760_SPE : FuncUnit;

// Defines the PPCE200Z760Itineraries scheduling model.
def PPCE200Z760Itineraries : ProcessorItineraries<
  [E200Z760_EU0, E200Z760_EU1, E200Z760_LSU, E200Z760_BU, E200Z760_FPU,
   E200Z760_SPE], [], [
  // Table 4-3: integer, compare, and CR logical are latency 1, throughput 1.
  // Simple integer operations: latency 1, throughput 1.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.7, Table 4-3, page 4-20
  // Reference Revision: Rev. 2, 06/2012
  InstrItinData<IIC_IntSimple,     [InstrStage<1, [E200Z760_EU0, E200Z760_EU1]>],
                                 [1, 1, 1]>,
  // Integer add, subtract and logical: latency 1, throughput 1.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.7, Table 4-3, page 4-20
  // Reference Revision: Rev. 2, 06/2012
  InstrItinData<IIC_IntGeneral,    [InstrStage<1, [E200Z760_EU0, E200Z760_EU1]>],
                                 [1, 1, 1]>,
  // Integer compare: latency 1, throughput 1.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.7, Table 4-3, page 4-20
  // Reference Revision: Rev. 2, 06/2012
  InstrItinData<IIC_IntCompare,    [InstrStage<1, [E200Z760_EU0, E200Z760_EU1]>],
                                 [1, 1, 1]>,
  // Integer rotate: latency 1, throughput 1.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.7, Table 4-3, page 4-20
  // Reference Revision: Rev. 2, 06/2012
  InstrItinData<IIC_IntRotate,     [InstrStage<1, [E200Z760_EU0, E200Z760_EU1]>],
                                 [1, 1, 1]>,
  // Integer shift: latency 1, throughput 1.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.7, Table 4-3, page 4-20
  // Reference Revision: Rev. 2, 06/2012
  InstrItinData<IIC_IntShift,      [InstrStage<1, [E200Z760_EU0, E200Z760_EU1]>],
                                 [1, 1, 1]>,
  // isel: latency 1, either integer unit.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.7, Table 4-4, page 4-22
  // Reference Revision: Rev. 2, 06/2012
  InstrItinData<IIC_IntISEL,       [InstrStage<1, [E200Z760_EU0, E200Z760_EU1]>],
                                 [1, 1, 1, 1]>,
  // CR logical: latency 1, throughput 1.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.7, Table 4-3, page 4-20
  // Reference Revision: Rev. 2, 06/2012
  InstrItinData<IIC_BrCR,          [InstrStage<1, [E200Z760_EU0, E200Z760_EU1]>],
                                 [1, 1, 1]>,
  // mcrf: latency 1, throughput 1.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.7, Table 4-3, page 4-20
  // Reference Revision: Rev. 2, 06/2012
  InstrItinData<IIC_BrMCR,         [InstrStage<1, [E200Z760_EU0, E200Z760_EU1]>],
                                 [1, 1, 1]>,
  // mtcrf, mtocrf and mcrxr share this class at latency 1.
  // FIXME: Table 4-4 gives mtcrf latency 2; Table 4-3 gives mtcr latency 1.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.7, Tables 4-3 and 4-4, pages 4-20 to 4-23
  // Reference Revision: Rev. 2, 06/2012
  InstrItinData<IIC_BrMCRX,        [InstrStage<1, [E200Z760_EU0, E200Z760_EU1]>],
                                 [1, 1, 1]>,
  // Section 4.2.1 and table 4-3: multiply result latency 3, throughput 1.
  // A record-form CR is latency 4. Record and non-record forms share this
  // class, which uses the result latency.
  // Multiply: result latency 3, throughput 1. Record-form CR is ready at 4.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.7, Table 4-3, page 4-20
  // Reference Revision: Rev. 2, 06/2012
  InstrItinData<IIC_IntMulHW,      [InstrStage<1, [E200Z760_EU1]>],
                                 [3, 1, 1]>,
  // Multiply: result latency 3, throughput 1. Record-form CR is ready at 4.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.7, Table 4-3, page 4-20
  // Reference Revision: Rev. 2, 06/2012
  InstrItinData<IIC_IntMulHWU,     [InstrStage<1, [E200Z760_EU1]>],
                                 [3, 1, 1]>,
  // Multiply: result latency 3, throughput 1. Record-form CR is ready at 4.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.7, Table 4-3, page 4-20
  // Reference Revision: Rev. 2, 06/2012
  InstrItinData<IIC_IntMulLI,      [InstrStage<1, [E200Z760_EU1]>],
                                 [3, 1, 1]>,
  // 64-bit multiply class. It copies the word multiply row.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.7, Table 4-3, page 4-20
  // Engineering Note: Table 4-4 lists no 64-bit multiply, so this entry
  // should not be reached on this core.
  InstrItinData<IIC_IntMulHD,      [InstrStage<1, [E200Z760_EU1]>],
                                 [3, 1, 1]>,
  // Section 4.2.1 and table 4-3: integer divide 4-15, blocking. The high
  // end is the stage length.
  // divw and divwu: 4 to 15 cycles, blocking. The stage uses the worst case.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.2.1, page 4-4; Table 4-3, page 4-20
  // Engineering Note: Using 15 for a data-dependent range is a model choice.
  InstrItinData<IIC_IntDivW,       [InstrStage<15, [E200Z760_EU1]>],
                                 [15, 1, 1]>,
  // 64-bit divide class. It copies the word divide worst case.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.7, Table 4-3, page 4-20
  // Engineering Note: Table 4-4 lists no 64-bit divide, so this entry
  // should not be reached on this core.
  InstrItinData<IIC_IntDivD,       [InstrStage<15, [E200Z760_EU1]>],
                                 [15, 1, 1]>,
  // Table 4-3: tw/twi latency 4 when the trap is taken.
  // tw and twi: latency 4 when the trap is taken.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.7, Table 4-3, page 4-20
  // Engineering Note: No not-taken time is printed; the model uses 4 always.
  InstrItinData<IIC_IntTrapW,      [InstrStage<4, [E200Z760_EU0, E200Z760_EU1]>],
                                 [4, 1, 1]>,
  // td and tdi class. It copies the tw row.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.7, Table 4-3, page 4-20
  // Engineering Note: td and tdi are 64-bit traps that Table 4-4 does not
  // list for this core.
  InstrItinData<IIC_IntTrapD,      [InstrStage<4, [E200Z760_EU0, E200Z760_EU1]>],
                                 [4, 1, 1]>,
  // Table 4-3: branch 6/4/1. The common path is 1. MispredictPenalty is the
  // worst case, 6.
  // Branch: 6/4/1 cycles. Correct lookahead gives 1, which the model uses.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.7, Table 4-3, page 4-20
  // Engineering Note: The 6-cycle mispredict is in MispredictPenalty.
  InstrItinData<IIC_BrB,           [InstrStage<1, [E200Z760_BU]>],
                                 [1, 1]>,
  // Section 4.2.2 and table 4-3: loads and stores latency 3, throughput 1.
  // Table 6-25 gives the same 3/1 for every ev load and ev store.
  // Loads: latency 3, throughput 1.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.2.2, page 4-4; Table 4-3, page 4-20
  // Reference Revision: Rev. 2, 06/2012
  InstrItinData<IIC_LdStLoad,      [InstrStage<1, [E200Z760_LSU]>],
                                 [3, 1, 1]>,
  // Algebraic halfword loads: latency 3, throughput 1.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.2.2, page 4-4; Table 4-4, page 4-22
  // Reference Revision: Rev. 2, 06/2012
  InstrItinData<IIC_LdStLHA,       [InstrStage<1, [E200Z760_LSU]>],
                                 [3, 1, 1]>,
  // Load and reserve: latency 3, throughput 1.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.2.2, page 4-4; Table 4-4, page 4-22
  // Reference Revision: Rev. 2, 06/2012
  InstrItinData<IIC_LdStLWARX,     [InstrStage<1, [E200Z760_LSU]>],
                                 [3, 1, 1]>,
  // Loads with update: latency 3, throughput 1.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.2.2, page 4-4; Table 4-4, page 4-22
  // Engineering Note: The update result uses cycle 1; the manual gives no
  // separate timing for it.
  InstrItinData<IIC_LdStLoadUpd,   [InstrStage<1, [E200Z760_LSU]>],
                                 [3, 1, 1, 1]>,
  // Indexed loads with update: latency 3, throughput 1.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.2.2, page 4-4; Table 4-4, page 4-22
  // Engineering Note: The update result uses cycle 1; the manual gives no
  // separate timing for it.
  InstrItinData<IIC_LdStLoadUpdX,  [InstrStage<1, [E200Z760_LSU]>],
                                 [3, 1, 1, 1]>,
  // lhau: latency 3, throughput 1.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.2.2, page 4-4; Table 4-4, page 4-22
  // Engineering Note: The update result uses cycle 1; the manual gives no
  // separate timing for it.
  InstrItinData<IIC_LdStLHAU,      [InstrStage<1, [E200Z760_LSU]>],
                                 [3, 1, 1, 1]>,
  // lhaux: latency 3, throughput 1.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.2.2, page 4-4; Table 4-4, page 4-22
  // Engineering Note: The update result uses cycle 1; the manual gives no
  // separate timing for it.
  InstrItinData<IIC_LdStLHAUX,     [InstrStage<1, [E200Z760_LSU]>],
                                 [3, 1, 1, 1]>,
  // Stores: latency 3, throughput 1.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.2.2, page 4-4; Table 4-3, page 4-20
  // Reference Revision: Rev. 2, 06/2012
  InstrItinData<IIC_LdStStore,     [InstrStage<1, [E200Z760_LSU]>],
                                 [3, 1, 1, 1]>,
  // Store conditional: latency 3, throughput 1.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.2.2, page 4-4; Table 4-4, page 4-23 and 4-24
  // Reference Revision: Rev. 2, 06/2012
  InstrItinData<IIC_LdStSTWCX,     [InstrStage<1, [E200Z760_LSU]>],
                                 [3, 1, 1, 1]>,
  // Stores with update: latency 3, throughput 1.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.2.2, page 4-4; Table 4-4, page 4-23 and 4-24
  // Reference Revision: Rev. 2, 06/2012
  InstrItinData<IIC_LdStSTU,       [InstrStage<1, [E200Z760_LSU]>],
                                 [3, 1, 1, 1]>,
  // Indexed stores with update: latency 3, throughput 1.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.2.2, page 4-4; Table 4-4, page 4-24
  // Reference Revision: Rev. 2, 06/2012
  InstrItinData<IIC_LdStSTUX,      [InstrStage<1, [E200Z760_LSU]>],
                                 [3, 1, 1, 1]>,
  // Table 4-3 prints load/store multiple as 3+n/2. The 3 is the load
  // latency; n is the word count, which one itinerary cannot vary.
  // lmw and stmw: 3 + n/2 cycles for n words. The model keeps the fixed 3.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.7, Table 4-3, page 4-20
  // Engineering Note: One itinerary cannot vary with n, so the n/2 part is
  // not modeled.
  InstrItinData<IIC_LdStLMW,       [InstrStage<1, [E200Z760_LSU]>],
                                 [3, 1, 1]>,
  // Cache block operation class. Latency 3 copies the load row.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.7, Tables 4-3 and 4-4, pages 4-20 to 4-24
  // Engineering Note: Neither table lists cache block instructions.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStDCBF,      [InstrStage<1, [E200Z760_LSU]>],
                                 [3, 1, 1]>,
  // Cache block operation class. Latency 3 copies the load row.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.7, Tables 4-3 and 4-4, pages 4-20 to 4-24
  // Engineering Note: Neither table lists cache block instructions.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStDCBI,      [InstrStage<1, [E200Z760_LSU]>],
                                 [3, 1, 1]>,
  // Cache block operation class. Latency 3 copies the load row.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.7, Tables 4-3 and 4-4, pages 4-20 to 4-24
  // Engineering Note: Neither table lists cache block instructions.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_LdStICBI,      [InstrStage<1, [E200Z760_LSU]>],
                                 [3, 1, 1]>,
  // msync: latency 1 plus synchronization time, completion serialized.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.7, Table 4-4, page 4-23
  // Engineering Note: The model has no way to add the variable sync time.
  InstrItinData<IIC_LdStSync,      [InstrStage<1, [E200Z760_LSU]>],
                                 [1]>,
  // Table 4-3: mfspr/mfmsr of an internal register, mfcr, and mtcr are
  // latency 1. Debug SPR moves are latency 4, serialized (IIC_SprM*PMR).
  // mfcr: latency 1.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.7, Table 4-3, page 4-20
  // Reference Revision: Rev. 2, 06/2012
  InstrItinData<IIC_SprMFCR,       [InstrStage<1, [E200Z760_EU0, E200Z760_EU1]>],
                                 [1, 1]>,
  // mfocrf class. It copies the mfcr latency 1.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.7, Table 4-3, page 4-20
  // Engineering Note: Neither timing table lists mfocrf.
  // FIXME: Authoritative core reference required.
  InstrItinData<IIC_SprMFCRF,      [InstrStage<1, [E200Z760_EU0, E200Z760_EU1]>],
                                 [1, 1]>,
  // mfmsr: latency 1.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.7, Table 4-3, page 4-20
  // Reference Revision: Rev. 2, 06/2012
  InstrItinData<IIC_SprMFMSR,      [InstrStage<1, [E200Z760_EU0, E200Z760_EU1]>],
                                 [1, 1]>,
  // mfspr of an internal, non-debug SPR: latency 1.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.7, Table 4-3, page 4-20
  // Reference Revision: Rev. 2, 06/2012
  InstrItinData<IIC_SprMFSPR,      [InstrStage<1, [E200Z760_EU0, E200Z760_EU1]>],
                                 [1, 1]>,
  // Time base read: latency 1, the internal SPR row.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.7, Table 4-3, page 4-20
  // Engineering Note: Table 4-4 has no mftb; the class follows mfspr.
  InstrItinData<IIC_SprMFTB,       [InstrStage<1, [E200Z760_EU0, E200Z760_EU1]>],
                                 [1, 1]>,
  // mtspr of a non-debug SPR other than MSR, HID0 and HID1: latency 1.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.7, Table 4-4, page 4-23
  // Reference Revision: Rev. 2, 06/2012
  InstrItinData<IIC_SprMTSPR,      [InstrStage<1, [E200Z760_EU0, E200Z760_EU1]>],
                                 [1, 1]>,
  // mfpmr reads a performance monitor register. Latency 4 is borrowed
  // from the debug and optional-unit SPR row.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.7, Table 4-3, page 4-20
  // Engineering Note: Neither timing table lists mfpmr.
  // Reference Part Number: AN4341
  // Reference Location: Section 3, page 3
  // Reference Revision: Rev. 1, 08/2011
  InstrItinData<IIC_SprMFPMR,      [InstrStage<4, [E200Z760_EU0, E200Z760_EU1]>],
                                 [4, 1]>,
  // mtpmr writes a performance monitor register. Latency 4 is borrowed
  // from the debug and optional-unit SPR row.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.7, Table 4-3, page 4-20
  // Engineering Note: Neither timing table lists mtpmr.
  // Reference Part Number: AN4341
  // Reference Location: Section 3, page 3
  // Reference Revision: Rev. 1, 08/2011
  InstrItinData<IIC_SprMTPMR,      [InstrStage<4, [E200Z760_EU0, E200Z760_EU1]>],
                                 [4, 1]>,
  // Table 4-3: mtmsr, wrtee, and wrteei are latency 6, serialized.
  // mtmsr, wrtee and wrteei: latency 6, completion serialized.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.7, Table 4-3, page 4-20
  // Reference Revision: Rev. 2, 06/2012
  InstrItinData<IIC_SprMTMSR,      [InstrStage<6, [E200Z760_EU0, E200Z760_EU1]>],
                                 [6, 1]>,
  // Table 4-3: rfi, rfci, rfdi, and rfmci are latency 6. sc is latency 4.
  // rfi, rfci, rfdi and rfmci: latency 6, refetch serialized.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.7, Table 4-3, page 4-20
  // Reference Revision: Rev. 2, 06/2012
  InstrItinData<IIC_SprRFI,        [InstrStage<6, [E200Z760_BU]>],
                                 [6]>,
  // sc: latency 4, refetch serialized.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.7, Table 4-3, page 4-20
  // Reference Revision: Rev. 2, 06/2012
  InstrItinData<IIC_SprSC,         [InstrStage<4, [E200Z760_BU]>],
                                 [4]>,
  // Section 4.2.3: EFPU add, subtract, compare, multiply, and MAC are
  // latency 4, throughput 1. Divide and square root are latency 9, blocking.
  // Table 4-3 has no floating-point row; 4.2.3 is the pipeline section that
  // states these numbers.
  // EFPU add, subtract, compare and multiply: latency 4, throughput 1.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.2.3, pages 4-4 and 4-5
  // Reference Revision: Rev. 2, 06/2012
  InstrItinData<IIC_FPGeneral,     [InstrStage<1, [E200Z760_FPU]>],
                                 [4, 1, 1]>,
  // EFPU add, subtract, compare and multiply: latency 4, throughput 1.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.2.3, pages 4-4 and 4-5
  // Reference Revision: Rev. 2, 06/2012
  InstrItinData<IIC_FPSGeneral,    [InstrStage<1, [E200Z760_FPU]>],
                                 [4, 1, 1]>,
  // EFPU add, subtract, compare and multiply: latency 4, throughput 1.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.2.3, pages 4-4 and 4-5
  // Reference Revision: Rev. 2, 06/2012
  InstrItinData<IIC_FPDGeneral,    [InstrStage<1, [E200Z760_FPU]>],
                                 [4, 1, 1]>,
  // EFPU add, subtract, compare and multiply: latency 4, throughput 1.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.2.3, pages 4-4 and 4-5
  // Reference Revision: Rev. 2, 06/2012
  InstrItinData<IIC_FPAddSub,      [InstrStage<1, [E200Z760_FPU]>],
                                 [4, 1, 1]>,
  // EFPU add, subtract, compare and multiply: latency 4, throughput 1.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.2.3, pages 4-4 and 4-5
  // Reference Revision: Rev. 2, 06/2012
  InstrItinData<IIC_FPCompare,     [InstrStage<1, [E200Z760_FPU]>],
                                 [4, 1, 1]>,
  // EFPU multiply-accumulate: latency 4, throughput 1.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.2.3, pages 4-4 and 4-5
  // Reference Revision: Rev. 2, 06/2012
  InstrItinData<IIC_FPFused,       [InstrStage<1, [E200Z760_FPU]>],
                                 [4, 1, 1, 1]>,
  // Classic single divide class. It copies the EFPU divide latency 9.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.2.3, pages 4-4 and 4-5
  // Engineering Note: Only fdivs uses this class, and this core has no
  // classic FPU, so the entry should not be reached.
  InstrItinData<IIC_FPDivS,        [InstrStage<9, [E200Z760_FPU]>],
                                 [9, 1, 1]>,
  // EFPU divide: latency 9, blocking.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.2.3, pages 4-4 and 4-5
  // Reference Revision: Rev. 2, 06/2012
  InstrItinData<IIC_FPDivD,        [InstrStage<9, [E200Z760_FPU]>],
                                 [9, 1, 1]>,
  // EFPU square root: latency 9, blocking.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.2.3, pages 4-4 and 4-5
  // Reference Revision: Rev. 2, 06/2012
  InstrItinData<IIC_FPSqrtS,       [InstrStage<9, [E200Z760_FPU]>],
                                 [9, 1]>,
  // Classic double square root class. It copies the EFPU value 9.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.2.3, pages 4-4 and 4-5
  // Engineering Note: Only fsqrt and VSX forms use this class; this core
  // has neither, so the entry should not be reached.
  InstrItinData<IIC_FPSqrtD,       [InstrStage<9, [E200Z760_FPU]>],
                                 [9, 1]>,
  // Section 6.3, tables 6-14 and 6-16 through 6-21 and 6-24: simple vector
  // integer, logical, shift, compare, select, and data arrangement are
  // latency 1, throughput 1. SPE2 multiply and dot-product definitions are
  // tagged IIC_VecGeneral in PPCInstrSPE2.td. Tables 6-22 and 6-23 give
  // those forms latency 4. This class stays at 1 because that is the simple
  // integer row, and one class cannot also be the multiply row.
  // Simple SPE integer, logical, shift, compare, select and merge: latency 1,
  // throughput 1.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 6.3, Tables 6-14 and 6-16 to 6-21
  // Reference Revision: Rev. 2, 06/2012
  InstrItinData<IIC_VecGeneral,    [InstrStage<1, [E200Z760_SPE]>],
                                 [1, 1, 1]>,
  // Vector permute class. It copies the SPE data arrangement latency 1.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 6.3.7, Table 6-21, pages 6-36 to 6-38
  // Engineering Note: No SPE definition uses this class today.
  InstrItinData<IIC_VecPerm,       [InstrStage<1, [E200Z760_SPE]>],
                                 [1, 1, 1]>,
  // AltiVec/VSX vector float class. It copies the EFPU latency 4.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.2.3, pages 4-4 and 4-5
  // Engineering Note: SPE vector float uses other classes, so this entry
  // should not be reached on this core.
  InstrItinData<IIC_VecFP,         [InstrStage<1, [E200Z760_FPU]>],
                                 [4, 1, 1]>,
  // AltiVec/VSX vector float class. It copies the EFPU latency 4.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.2.3, pages 4-4 and 4-5
  // Engineering Note: SPE vector float uses other classes, so this entry
  // should not be reached on this core.
  InstrItinData<IIC_VecFPCompare,  [InstrStage<1, [E200Z760_FPU]>],
                                 [4, 1, 1]>,
  // Table 6-22: SPE multiply and MAC latency 4, throughput 1. Section 4.2.3
  // gives the same latency to vector floating-point arithmetic that uses
  // this class. Table 6-15: evdivws, evdivwu, evdivwsf, evdivwuf, evdivs,
  // and evdivu are 12-32, data-dependent, and blocking. They share
  // IIC_VecComplex, so this class follows the multiply row.
  // SPE multiply, MAC and dot product, and vector float add and multiply:
  // latency 4, throughput 1.
  // FIXME: evdiv* (12-32, blocking) and evmra/evmar (1) share this class.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 6.3, Tables 6-15, 6-22 to 6-24
  // Reference Revision: Rev. 2, 06/2012
  InstrItinData<IIC_VecComplex,    [InstrStage<1, [E200Z760_SPE]>],
                                 [4, 1, 1]>
]>;

//===----------------------------------------------------------------------===//
// e200z760 machine model. Dual issue (table 4-1).

// PPCE200Z760Model is the scheduling model.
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
// Defines the table 4-1 in this e200 schedule.
def PPCE200Z760Model : SchedMachineModel {
  // Dual issue: two instructions per cycle.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.1, Table 4-1, page 4-3
  // Reference Revision: Rev. 2, 06/2012
  let IssueWidth = 2;        // Table 4-1.
  // Load latency 3.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.2.2, page 4-4
  // Reference Revision: Rev. 2, 06/2012
  let LoadLatency = 3;       // Section 4.2.2 and table 4-3.
  // Worst-case mispredicted branch: 6 cycles.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.7, Table 4-3, page 4-20
  // Reference Revision: Rev. 2, 06/2012
  let MispredictPenalty = 6; // Table 4-3 worst-case branch. The common path is 1.
  // Marked incomplete: several classes have no printed timing.
  // Reference Part Number: e200z760RM
  // Reference Location: Section 4.7, Tables 4-3 and 4-4
  // Engineering Note: Cache block, mfocrf and 64-bit classes are placeholders.
  let CompleteModel = 0;
  let Itineraries = PPCE200Z760Itineraries;
}
