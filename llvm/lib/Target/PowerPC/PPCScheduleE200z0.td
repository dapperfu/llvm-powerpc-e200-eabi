//===-- PPCScheduleE200z0.td - e200z0 / e200z0h Scheduling -*- tablegen -*-===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//
//
// Scheduling for the e200z0 and e200z0h cores from e200z0CORERM, Rev. 0
// (4/2008), chapter 4. Both cores are single-issue. The manual prints the
// same cycle numbers for both. The e200z0h branch target buffer, 4-entry
// instruction buffer, and split buses have no separate latency table.
//
// Conservative ends of documented ranges: multiply 1-4 clocks uses 4;
// divide 5-34 clocks uses 34. A taken branch with no prediction refills in
// 2 cycles. Load latency is 1 cycle.
//
//===----------------------------------------------------------------------===//

// The integer unit runs adds, subtracts, compares, shifts, rotates, File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 66 and 67
// multiplies and divides. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 66 and 67
// Reference Part Number: e200z0CORERM File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 66 and 67
// Reference Location: Section 4.2.1, pages 4-4 and 4-5 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 66 and 67
// Reference Revision: Rev. 0, 4/2008 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 66 and 67
// Defines the integer unit in this e200 schedule.
def E200Z0_IU : FuncUnit; // Integer unit
// The load/store unit moves data between the GPRs and memory. Loads and File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 67
// stores are pipelined at up to one per cycle. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 67
// Reference Part Number: e200z0CORERM File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 67
// Reference Location: Section 4.2.2, page 4-5 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 67
// Reference Revision: Rev. 0, 4/2008 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 67
// Defines the E200Z0_LSU scheduling model.
def E200Z0_LSU : FuncUnit; // Load/store unit
// The branch unit resolves branches. On the e200z0h it also has a File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 66
// single-entry branch target buffer. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 66
// Reference Part Number: e200z0CORERM File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 66
// Reference Location: Section 4.1.3, page 4-4 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 66
// Reference Revision: Rev. 0, 4/2008 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 66
// Defines the branch unit in this e200 schedule.
def E200Z0_BU : FuncUnit; // Branch unit

// Defines the PPCE200Z0Itineraries scheduling model.
def PPCE200Z0Itineraries : ProcessorItineraries<
  [E200Z0_IU, E200Z0_LSU, E200Z0_BU], [], [
  // Simple integer operations take 1 cycle with a throughput of 1. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Part Number: e200z0CORERM File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Location: Section 4.7, Table 4-2, page 4-19 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Revision: Rev. 0, 4/2008 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  InstrItinData<IIC_IntSimple,     [InstrStage<1, [E200Z0_IU]>],
                                 [1, 1, 1]>,
  // Other single-cycle integer forms, such as carrying adds and File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // cntlzw, take 1 cycle with a throughput of 1. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Part Number: e200z0CORERM File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Location: Section 4.7, Table 4-2, page 4-19 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Revision: Rev. 0, 4/2008 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  InstrItinData<IIC_IntGeneral,    [InstrStage<1, [E200Z0_IU]>],
                                 [1, 1, 1]>,
  // Integer compares take 1 cycle with a throughput of 1. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Part Number: e200z0CORERM File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Location: Section 4.7, Table 4-2, page 4-19 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Revision: Rev. 0, 4/2008 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  InstrItinData<IIC_IntCompare,    [InstrStage<1, [E200Z0_IU]>],
                                 [1, 1, 1]>,
  // Rotates take 1 cycle with a throughput of 1. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Part Number: e200z0CORERM File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Location: Section 4.7, Table 4-2, page 4-19 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Revision: Rev. 0, 4/2008 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  InstrItinData<IIC_IntRotate,     [InstrStage<1, [E200Z0_IU]>],
                                 [1, 1, 1]>,
  // Shifts take 1 cycle with a throughput of 1. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Part Number: e200z0CORERM File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Location: Section 4.7, Table 4-2, page 4-19 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Revision: Rev. 0, 4/2008 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  InstrItinData<IIC_IntShift,      [InstrStage<1, [E200Z0_IU]>],
                                 [1, 1, 1]>,
  // isel comes from the e200 ISEL APU. Table 4-2 has no isel row. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Part Number: e200z0CORERM File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Location: Section 3.7.1, page 3-3; Table 4-2, page 4-19 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Revision: Rev. 0, 4/2008 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Engineering Note: 1 cycle is assumed from the simple integer row. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  InstrItinData<IIC_IntISEL,       [InstrStage<1, [E200Z0_IU]>],
                                 [1, 1, 1, 1]>,
  // Condition register logical operations take 1 cycle. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Part Number: e200z0CORERM File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Location: Section 4.7, Table 4-2, page 4-19 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Revision: Rev. 0, 4/2008 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  InstrItinData<IIC_BrCR,          [InstrStage<1, [E200Z0_IU]>],
                                 [1, 1, 1]>,
  // mcrf takes 1 cycle with a throughput of 1. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Part Number: e200z0CORERM File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Location: Section 4.7, Table 4-2, page 4-19 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Revision: Rev. 0, 4/2008 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  InstrItinData<IIC_BrMCR,         [InstrStage<1, [E200Z0_IU]>],
                                 [1, 1, 1]>,
  // mtcrf (mtcr) takes 1 cycle. mcrxr has no Table 4-2 row and is File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 76
  // completion serialized, which this entry does not model. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 76
  // Reference Part Number: e200z0CORERM File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 76
  // Reference Location: Table 4-2, page 4-19; Section 4.5.1, page 4-14 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 76
  // Reference Revision: Rev. 0, 4/2008 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 76
  // Engineering Note: mcrxr reuses the 1-cycle mtcr timing. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 76
  InstrItinData<IIC_BrMCRX,        [InstrStage<1, [E200Z0_IU]>],
                                 [1, 1, 1]>,
  // Multiplies take 1 to 4 cycles depending on the data, and File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 66 and 67
  // they block other instructions while they run. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 66 and 67
  // Reference Part Number: e200z0CORERM File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 66 and 67
  // Reference Location: Table 4-2, page 4-19; Section 4.2.1, page 4-5 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 66 and 67
  // Reference Revision: Rev. 0, 4/2008 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 66 and 67
  // Engineering Note: LLVM uses the 4-cycle worst case for latency and File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 66 and 67
  // unit occupancy. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 66 and 67
  InstrItinData<IIC_IntMulHW,      [InstrStage<4, [E200Z0_IU]>],
                                 [4, 1, 1]>,
  // Multiplies take 1 to 4 cycles depending on the data, and File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 66 and 67
  // they block other instructions while they run. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 66 and 67
  // Reference Part Number: e200z0CORERM File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 66 and 67
  // Reference Location: Table 4-2, page 4-19; Section 4.2.1, page 4-5 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 66 and 67
  // Reference Revision: Rev. 0, 4/2008 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 66 and 67
  // Engineering Note: LLVM uses the 4-cycle worst case for latency and File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 66 and 67
  // unit occupancy. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 66 and 67
  InstrItinData<IIC_IntMulHWU,     [InstrStage<4, [E200Z0_IU]>],
                                 [4, 1, 1]>,
  // Multiplies take 1 to 4 cycles depending on the data, and File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 66 and 67
  // they block other instructions while they run. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 66 and 67
  // Reference Part Number: e200z0CORERM File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 66 and 67
  // Reference Location: Table 4-2, page 4-19; Section 4.2.1, page 4-5 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 66 and 67
  // Reference Revision: Rev. 0, 4/2008 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 66 and 67
  // Engineering Note: LLVM uses the 4-cycle worst case for latency and File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 66 and 67
  // unit occupancy. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 66 and 67
  InstrItinData<IIC_IntMulLI,      [InstrStage<4, [E200Z0_IU]>],
                                 [4, 1, 1]>,
  // Divides take 5 to 34 cycles depending on the data, and they File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 66 and 67
  // block the rest of the pipeline while they run. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 66 and 67
  // Reference Part Number: e200z0CORERM File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 66 and 67
  // Reference Location: Table 4-2, page 4-19; Section 4.2.1, page 4-5 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 66 and 67
  // Reference Revision: Rev. 0, 4/2008 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 66 and 67
  // Engineering Note: LLVM uses the 34-cycle worst case for latency and File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 66 and 67
  // unit occupancy. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 66 and 67
  InstrItinData<IIC_IntDivW,       [InstrStage<34, [E200Z0_IU]>],
                                 [34, 1, 1]>,
  // A taken tw trap costs 3 cycles. The manual gives no time for a File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // trap that is not taken. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Part Number: e200z0CORERM File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Location: Section 4.7, Table 4-2, page 4-19 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Revision: Rev. 0, 4/2008 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Engineering Note: the 1-cycle entry assumes the trap is not taken. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  InstrItinData<IIC_IntTrapW,      [InstrStage<1, [E200Z0_IU]>],
                                 [1, 1, 1]>,
  // Branches take 2 cycles when taken and 1 when not taken. On the File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 73
  // e200z0h a BTB hit can make a taken branch take 1 cycle. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 73
  // Reference Part Number: e200z0CORERM File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 73
  // Reference Location: Table 4-2, page 4-19; Section 4.3.5, page 4-11 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 73
  // Reference Revision: Rev. 0, 4/2008 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 73
  // Engineering Note: the entry uses the 1-cycle cost; MispredictPenalty File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 73
  // carries the taken refill. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 73
  InstrItinData<IIC_BrB,           [InstrStage<1, [E200Z0_BU]>],
                                 [1, 1]>,
  // Loads take 1 cycle with a throughput of 1. A load that feeds the File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 67
  // address of the next load or store adds a 1-cycle stall, which File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 67
  // this entry does not model. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 67
  // Reference Part Number: e200z0CORERM File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 67
  // Reference Location: Table 4-2, page 4-19; Section 4.2.2, page 4-5 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 67
  // Reference Revision: Rev. 0, 4/2008 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 67
  InstrItinData<IIC_LdStLoad,      [InstrStage<1, [E200Z0_LSU]>],
                                 [1, 1, 1]>,
  // Algebraic halfword loads take the 1-cycle load timing. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Part Number: e200z0CORERM File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Location: Section 4.7, Table 4-2, page 4-19 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Revision: Rev. 0, 4/2008 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  InstrItinData<IIC_LdStLHA,       [InstrStage<1, [E200Z0_LSU]>],
                                 [1, 1, 1]>,
  // lwarx takes the 1-cycle load timing. Its address must be word File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 56
  // aligned or it takes an alignment interrupt. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 56
  // Reference Part Number: e200z0CORERM File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 56
  // Reference Location: Table 4-2, page 4-19; Section 3.4, page 3-2 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 56
  // Reference Revision: Rev. 0, 4/2008 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 56
  // Engineering Note: Table 4-2 does not name lwarx; it is treated as a File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 56
  // non-multiple load. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 56
  InstrItinData<IIC_LdStLWARX,     [InstrStage<1, [E200Z0_LSU]>],
                                 [1, 1, 1]>,
  // Loads with update take the 1-cycle load timing. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Part Number: e200z0CORERM File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Location: Section 4.7, Table 4-2, page 4-19 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Revision: Rev. 0, 4/2008 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Engineering Note: the base-register update is assumed to take 1 cycle. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  InstrItinData<IIC_LdStLoadUpd,   [InstrStage<1, [E200Z0_LSU]>],
                                 [1, 1, 1, 1]>,
  // Indexed loads with update take the 1-cycle load timing. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Part Number: e200z0CORERM File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Location: Section 4.7, Table 4-2, page 4-19 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Revision: Rev. 0, 4/2008 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Engineering Note: the base-register update is assumed to take 1 cycle. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  InstrItinData<IIC_LdStLoadUpdX,  [InstrStage<1, [E200Z0_LSU]>],
                                 [1, 1, 1, 1]>,
  // Algebraic halfword loads with update take the 1-cycle load timing. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Part Number: e200z0CORERM File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Location: Section 4.7, Table 4-2, page 4-19 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Revision: Rev. 0, 4/2008 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Engineering Note: the base-register update is assumed to take 1 cycle. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  InstrItinData<IIC_LdStLHAU,      [InstrStage<1, [E200Z0_LSU]>],
                                 [1, 1, 1, 1]>,
  // Indexed algebraic halfword loads with update take the 1-cycle load timing. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Part Number: e200z0CORERM File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Location: Section 4.7, Table 4-2, page 4-19 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Revision: Rev. 0, 4/2008 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Engineering Note: the base-register update is assumed to take 1 cycle. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  InstrItinData<IIC_LdStLHAUX,     [InstrStage<1, [E200Z0_LSU]>],
                                 [1, 1, 1, 1]>,
  // Stores take 1 cycle with a throughput of 1. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Part Number: e200z0CORERM File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Location: Section 4.7, Table 4-2, page 4-19 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Revision: Rev. 0, 4/2008 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  InstrItinData<IIC_LdStStore,     [InstrStage<1, [E200Z0_LSU]>],
                                 [1, 1, 1, 1]>,
  // stwcx. takes the 1-cycle store timing. With no reservation it File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 56
  // does no access and acts as a no-op. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 56
  // Reference Part Number: e200z0CORERM File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 56
  // Reference Location: Table 4-2, page 4-19; Section 3.4, page 3-2 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 56
  // Reference Revision: Rev. 0, 4/2008 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 56
  // Engineering Note: Table 4-2 does not name stwcx.; it is treated as a File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 56
  // non-multiple store. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 56
  InstrItinData<IIC_LdStSTWCX,     [InstrStage<1, [E200Z0_LSU]>],
                                 [1, 1, 1, 1]>,
  // Stores with update take the 1-cycle store timing. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Part Number: e200z0CORERM File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Location: Section 4.7, Table 4-2, page 4-19 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Revision: Rev. 0, 4/2008 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Engineering Note: the base-register update is assumed to take 1 cycle. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  InstrItinData<IIC_LdStSTU,       [InstrStage<1, [E200Z0_LSU]>],
                                 [1, 1, 1, 1]>,
  // Indexed stores with update take the 1-cycle store timing. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Part Number: e200z0CORERM File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Location: Section 4.7, Table 4-2, page 4-19 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Revision: Rev. 0, 4/2008 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Engineering Note: the base-register update is assumed to take 1 cycle. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  InstrItinData<IIC_LdStSTUX,      [InstrStage<1, [E200Z0_LSU]>],
                                 [1, 1, 1, 1]>,
  // Load and store multiple take 1+n cycles, where n is the number of File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // registers moved. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Part Number: e200z0CORERM File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Location: Section 4.7, Table 4-2, page 4-19 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Revision: Rev. 0, 4/2008 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // FIXME: The itinerary models 1 cycle and does not scale with n. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  InstrItinData<IIC_LdStLMW,       [InstrStage<1, [E200Z0_LSU]>],
                                 [1, 1, 1]>,
  // Cache management instructions such as dcbf, dcbt and dcbtst are File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 55
  // not supported and execute as no-ops. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 55
  // Reference Part Number: e200z0CORERM File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 55
  // Reference Location: Section 3.2, Table 3-2, page 3-1 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 55
  // Reference Revision: Rev. 0, 4/2008 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 55
  // Engineering Note: 1 cycle is assumed for the no-op. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 55
  InstrItinData<IIC_LdStDCBF,      [InstrStage<1, [E200Z0_LSU]>],
                                 [1, 1, 1]>,
  // dcbi is a privileged no-op. No instruction in this backend uses File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 55
  // this class. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 55
  // Reference Part Number: e200z0CORERM File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 55
  // Reference Location: Section 3.2, Table 3-2, page 3-1 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 55
  // Reference Revision: Rev. 0, 4/2008 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 55
  // Engineering Note: 1 cycle is assumed for the no-op. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 55
  InstrItinData<IIC_LdStDCBI,      [InstrStage<1, [E200Z0_LSU]>],
                                 [1, 1, 1]>,
  // icbi is not supported and executes as a no-op. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 55
  // Reference Part Number: e200z0CORERM File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 55
  // Reference Location: Section 3.2, Table 3-2, page 3-1 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 55
  // Reference Revision: Rev. 0, 4/2008 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 55
  // Engineering Note: 1 cycle is assumed for the no-op. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 55
  InstrItinData<IIC_LdStICBI,      [InstrStage<1, [E200Z0_LSU]>],
                                 [1, 1, 1]>,
  // msync waits for all earlier instructions and memory accesses to File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 77
  // finish, and mbar behaves the same. Its cost depends on what is File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 77
  // still outstanding. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 77
  // Reference Part Number: e200z0CORERM File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 77
  // Reference Location: Section 3.4, page 3-2; Section 4.5.2, page 4-15 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 77
  // Reference Revision: Rev. 0, 4/2008 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 77
  // Engineering Note: the 1-cycle entry is a lower bound. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 77
  InstrItinData<IIC_LdStSync,      [InstrStage<1, [E200Z0_LSU]>],
                                 [1]>,
  // mfcr takes 1 cycle with a throughput of 1. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Part Number: e200z0CORERM File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Location: Section 4.7, Table 4-2, page 4-19 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Revision: Rev. 0, 4/2008 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  InstrItinData<IIC_SprMFCR,       [InstrStage<1, [E200Z0_IU]>],
                                 [1, 1]>,
  // mfocrf uses the 1-cycle mfcr timing. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Part Number: e200z0CORERM File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Location: Section 4.7, Table 4-2, page 4-19 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Revision: Rev. 0, 4/2008 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Engineering Note: e200z0CORERM does not mention mfocrf. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // FIXME: Authoritative core reference required. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  InstrItinData<IIC_SprMFCRF,      [InstrStage<1, [E200Z0_IU]>],
                                 [1, 1]>,
  // mfmsr takes 1 cycle with a throughput of 1. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Part Number: e200z0CORERM File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Location: Section 4.7, Table 4-2, page 4-19 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Revision: Rev. 0, 4/2008 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  InstrItinData<IIC_SprMFMSR,      [InstrStage<1, [E200Z0_IU]>],
                                 [1, 1]>,
  // mfspr of an internal, non-debug SPR takes 1 cycle. Debug and File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 76
  // optional-unit SPRs take 2 cycles plus serialization, which this File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 76
  // entry does not model. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 76
  // Reference Part Number: e200z0CORERM File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 76
  // Reference Location: Section 4.7, Table 4-2, page 4-19 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 76
  // Reference Revision: Rev. 0, 4/2008 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 76
  InstrItinData<IIC_SprMFSPR,      [InstrStage<1, [E200Z0_IU]>],
                                 [1, 1]>,
  // The e200z0 has no time base. TBL and TBU are unimplemented SPRs, File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 60
  // so a time base read takes an exception. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 60
  // Reference Part Number: e200z0CORERM File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 60
  // Reference Location: Section 3.8, Table 3-3, page 3-6 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 60
  // Reference Revision: Rev. 0, 4/2008 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 60
  // Engineering Note: the 1-cycle entry is a placeholder. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 60
  InstrItinData<IIC_SprMFTB,       [InstrStage<1, [E200Z0_IU]>],
                                 [1, 1]>,
  // Most mtspr instructions act like single-cycle instructions. Debug File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // SPR writes take 2 cycles plus serialization, which this entry File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // does not model. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Part Number: e200z0CORERM File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Location: Section 4.3.8, page 4-13; Table 4-2, page 4-19 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Revision: Rev. 0, 4/2008 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  InstrItinData<IIC_SprMTSPR,      [InstrStage<1, [E200Z0_IU]>],
                                 [1, 1]>,
  // mtmsr, wrtee and wrteei take 2 cycles plus serialization. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 76
  // Reference Part Number: e200z0CORERM File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 76
  // Reference Location: Section 4.7, Table 4-2, page 4-19 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 76
  // Reference Revision: Rev. 0, 4/2008 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 76
  // FIXME: The itinerary models 1 cycle. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 76
  InstrItinData<IIC_SprMTMSR,      [InstrStage<1, [E200Z0_IU]>],
                                 [1, 1]>,
  // isync and se_isync are refetch serialized: they force a pipeline File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 77
  // refill after they complete. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 77
  // Reference Part Number: e200z0CORERM File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 77
  // Reference Location: Section 4.5.3, page 4-15 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 77
  // Reference Revision: Rev. 0, 4/2008 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 77
  // Engineering Note: the 1-cycle entry is a lower bound. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 77
  InstrItinData<IIC_SprISYNC,      [InstrStage<1, [E200Z0_IU]>],
                                 [1]>,
  // se_rfi, se_rfci and se_rfdi take 3 cycles. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Part Number: e200z0CORERM File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Location: Section 4.7, Table 4-2, page 4-19 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Revision: Rev. 0, 4/2008 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // FIXME: The itinerary models 1 cycle. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  InstrItinData<IIC_SprRFI,        [InstrStage<1, [E200Z0_BU]>],
                                 [1]>,
  // se_sc takes 3 cycles. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Part Number: e200z0CORERM File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Location: Section 4.7, Table 4-2, page 4-19 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Revision: Rev. 0, 4/2008 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // FIXME: The itinerary models 1 cycle. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  InstrItinData<IIC_SprSC,         [InstrStage<1, [E200Z0_BU]>],
                                 [1]>
]>;

// PPCE200Z0Model is the scheduling model.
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
// Shared by e200z0 and e200z0h: chapter 4 prints the same cycle numbers.
// Defines the PPCE200Z0Model scheduling model.
def PPCE200Z0Model : SchedMachineModel {
  // The core decodes and issues at most one instruction per cycle. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 66
  // Reference Part Number: e200z0CORERM File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 66
  // Reference Location: Section 4.1, page 4-1; Section 4.1.4, page 4-4 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 66
  // Reference Revision: Rev. 0, 4/2008 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 66
  let IssueWidth = 1;
  // A load has 1-cycle latency, and a dependent ALU instruction gets File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 67
  // its data with no stall. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 67
  // Reference Part Number: e200z0CORERM File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 67
  // Reference Location: Section 4.2.2, page 4-5 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 67
  // Reference Revision: Rev. 0, 4/2008 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 67
  let LoadLatency = 1;
  // A taken branch with no prediction needs 2 cycles to refill the File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // pipeline. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Part Number: e200z0CORERM File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Location: Section 4.3.5, page 4-11 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Revision: Rev. 0, 4/2008 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Engineering Note: LLVM uses the refill time as the mispredict penalty. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  let MispredictPenalty = 2;
  // Table 4-2 gives times for instruction classes, not for every File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // instruction. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Part Number: e200z0CORERM File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Location: Section 4.7, Table 4-2, page 4-19 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Reference Revision: Rev. 0, 4/2008 File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  // Engineering Note: the itinerary does not cover every LLVM class. File: e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf PDF p. 81
  let CompleteModel = 0;
  let Itineraries = PPCE200Z0Itineraries;
}
