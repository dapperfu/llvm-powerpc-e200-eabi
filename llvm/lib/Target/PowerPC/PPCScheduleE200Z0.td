//===-- PPCScheduleE200Z0.td - e200z0 Scheduling Defs -----*- tablegen -*-===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//
//
// Purpose: Schedule e200z0 and e200z0h with the cycle counts their manual prints.
// Rationale: The capability row names PPCE200Z0Model, and a missing model would leave the compiler on NoSchedModel.
// Assumptions: One execute unit stands for the single-issue in-order pipeline. A published range uses its upper bound because multiply and divide block the pipe for a data-dependent time.
// Constraints: Load-multiple and store-multiple timing is 1+n, which is not a constant, so those classes are omitted. CompleteModel stays 0. The taken-branch latency is 2. The e200z0h prefetch case of 1 is not a second model.
// Reference: e200_references/cores/E200Z0.pdf, Table 4-2, printed p. 4-19, PDF p. 81
// Reference: Req: SRS256, plans/2026-12-10_e200z0-core.md
// Reference: Req: SRS263, plans/2026-12-10_e200z0-core.md
// Reference: Req: SRS264, plans/2026-12-10_e200z0-core.md

def Z0_EX : FuncUnit;

def PPCE200Z0Itineraries : ProcessorItineraries<[Z0_EX], [], [
  // Integer add, subtract, shift, rotate, logical, and cntlzw. Latency 1.
  InstrItinData<IIC_IntSimple,  [InstrStage<1, [Z0_EX]>], [1, 1, 1]>,
  InstrItinData<IIC_IntGeneral, [InstrStage<1, [Z0_EX]>], [1, 1, 1]>,
  InstrItinData<IIC_IntRotate,  [InstrStage<1, [Z0_EX]>], [1, 1, 1]>,
  InstrItinData<IIC_IntShift,   [InstrStage<1, [Z0_EX]>], [1, 1, 1]>,
  // Integer compare. Latency 1.
  InstrItinData<IIC_IntCompare, [InstrStage<1, [Z0_EX]>], [1, 1, 1]>,
  // Taken branch. Table 4-2 prints 2/1 for taken/not taken. The model uses 2.
  InstrItinData<IIC_BrB,        [InstrStage<2, [Z0_EX]>], [2, 1]>,
  // CR logical operations, including mcrf. Latency 1.
  InstrItinData<IIC_BrCR,       [InstrStage<1, [Z0_EX]>], [1, 1, 1]>,
  InstrItinData<IIC_BrMCR,      [InstrStage<1, [Z0_EX]>], [1, 1]>,
  InstrItinData<IIC_BrMCRX,     [InstrStage<1, [Z0_EX]>], [1, 1]>,
  // Multiply blocks the pipe. The table prints 1-4, so the model uses 4.
  InstrItinData<IIC_IntMulHW,   [InstrStage<4, [Z0_EX]>], [4, 1, 1]>,
  InstrItinData<IIC_IntMulHWU,  [InstrStage<4, [Z0_EX]>], [4, 1, 1]>,
  InstrItinData<IIC_IntMulLI,   [InstrStage<4, [Z0_EX]>], [4, 1, 1]>,
  // Divide blocks the pipe. The table prints 5-34, so the model uses 34.
  InstrItinData<IIC_IntDivW,    [InstrStage<34, [Z0_EX]>], [34, 1, 1]>,
  // Non-multiple loads and stores. Latency 1. Misaligned accesses are Table 4-3.
  InstrItinData<IIC_LdStLoad,    [InstrStage<1, [Z0_EX]>], [1, 1]>,
  InstrItinData<IIC_LdStLoadUpd, [InstrStage<1, [Z0_EX]>], [1, 1]>,
  InstrItinData<IIC_LdStLHA,     [InstrStage<1, [Z0_EX]>], [1, 1]>,
  InstrItinData<IIC_LdStLWARX,   [InstrStage<1, [Z0_EX]>], [1, 1]>,
  InstrItinData<IIC_LdStStore,   [InstrStage<1, [Z0_EX]>], [1, 1]>,
  InstrItinData<IIC_LdStSTU,     [InstrStage<1, [Z0_EX]>], [1, 1]>,
  InstrItinData<IIC_LdStSTWCX,   [InstrStage<1, [Z0_EX]>], [1, 1]>,
  // mtmsr, wrtee, and wrteei. Latency 2.
  InstrItinData<IIC_SprMTMSR,   [InstrStage<2, [Z0_EX]>], [2, 1]>,
  // mfspr and mfmsr for an internal SPR. Debug SPR access is the table's 2& row.
  InstrItinData<IIC_SprMFSPR,   [InstrStage<1, [Z0_EX]>], [1, 1]>,
  InstrItinData<IIC_SprMFMSR,   [InstrStage<1, [Z0_EX]>], [1, 1]>,
  // mtspr. The table gives this row as 2&.
  InstrItinData<IIC_SprMTSPR,   [InstrStage<2, [Z0_EX]>], [2, 1]>,
  // mfcr and mtcr. Latency 1.
  InstrItinData<IIC_SprMFCR,    [InstrStage<1, [Z0_EX]>], [1, 1]>,
  // se_rfi, se_rfci, and se_rfdi. Latency 3. Throughput is blank in the table.
  InstrItinData<IIC_SprRFI,     [InstrStage<3, [Z0_EX]>], [3, 1]>,
  // tw. Latency 3.
  InstrItinData<IIC_IntTrapW,   [InstrStage<3, [Z0_EX]>], [3, 1]>
]>;

def PPCE200Z0Model : SchedMachineModel {
  let IssueWidth = 1;        // Section 1.1: single issue.
  let MicroOpBufferSize = 0; // Section 1.1.1: in-order execution.
  let LoadLatency = 1;       // Table 4-2: non-multiple load latency 1.
  let CompleteModel = 0;
  let Itineraries = PPCE200Z0Itineraries;
}
