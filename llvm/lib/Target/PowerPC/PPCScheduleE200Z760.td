//===-- PPCScheduleE200Z760.td - e200z760 Scheduling Defs -*- tablegen -*-===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//
//
// Purpose: Schedule e200z760 from the latencies e200z760RM Rev. 2 prints.
// Rationale: SRS277 names PPCE200Z760Model. A class is listed only when chapter 4, 5.5, or 6.3 prints one latency for every instruction that uses that class.
// Assumptions: Section 1.1 is dual-issue and in order. Each published class with throughput 1 has its own unit so a second instruction from another class can issue. A printed range uses its upper bound. A footnote digit concatenated by text extraction is not part of the cycle count.
// Constraints: Load-multiple and store-multiple timing is 3+n/2, so IIC_LdStLMW is omitted. mfspr and mtspr mix internal latency 1 with debug latency 4, so those classes are omitted. IIC_VecGeneral and IIC_VecComplex mix single-precision latency 4 with SPE integer operations, so they are omitted. sc shares IIC_BrB with the branch and rfi rows, so this model does not give sc its own latency of 4. mbar shares IIC_LdStLoad. CompleteModel stays 0. No SPE 2.1 mnemonic is given a latency here, because chapter 6 does not publish opcode bits for those mnemonics.
// Reference: e200_references/cores/e200z760n3.pdf, section 1.1, Table 4-3 printed p. 4-20, Table 4-4 printed pp. 4-21 to 4-24, Tables 5-13 and 5-14
// Reference: Req: SRS277, plans/2026-12-10_e200z760n3-core.md

// One unit per published class. These are not named pipes from the manual.
def Z760_IU : FuncUnit;
def Z760_BU : FuncUnit;
def Z760_LSU : FuncUnit;
def Z760_MU : FuncUnit;
def Z760_EFPU : FuncUnit;

def PPCE200Z760Itineraries : ProcessorItineraries<
  [Z760_IU, Z760_BU, Z760_LSU, Z760_MU, Z760_EFPU], [], [
  // Integer add, subtract, shift, rotate, logical, cntlzw, and isel.
  // Table 4-3: latency 1, throughput 1.
  InstrItinData<IIC_IntSimple,  [InstrStage<1, [Z760_IU]>], [1, 1, 1]>,
  InstrItinData<IIC_IntGeneral, [InstrStage<1, [Z760_IU]>], [1, 1, 1]>,
  InstrItinData<IIC_IntRotate,  [InstrStage<1, [Z760_IU]>], [1, 1, 1]>,
  InstrItinData<IIC_IntShift,   [InstrStage<1, [Z760_IU]>], [1, 1, 1]>,
  InstrItinData<IIC_IntCompare, [InstrStage<1, [Z760_IU]>], [1, 1, 1]>,
  InstrItinData<IIC_IntISEL,    [InstrStage<1, [Z760_IU]>], [1, 1, 1, 1]>,
  // Branch row is 6/4/1. The model uses the mispredict latency 6.
  // rfci, rfdi, and rfmci are also IIC_BrB and Table 4-3 prints 6 for them.
  InstrItinData<IIC_BrB,        [InstrStage<6, [Z760_BU]>], [6, 1]>,
  // CR logical operations and mcrf. Latency 1, throughput 1.
  InstrItinData<IIC_BrCR,       [InstrStage<1, [Z760_IU]>], [1, 1, 1]>,
  InstrItinData<IIC_BrMCR,      [InstrStage<1, [Z760_IU]>], [1, 1]>,
  // mtcrf. Table 4-4 prints 2. The class row "mfcr, mtcr" prints 1.
  InstrItinData<IIC_BrMCRX,     [InstrStage<1, [Z760_IU]>], [2, 1]>,
  // Multiply. Table 4-3 prints 3/4 and throughput 1. Record form is 4.
  InstrItinData<IIC_IntMulHW,   [InstrStage<1, [Z760_MU]>], [4, 1, 1]>,
  InstrItinData<IIC_IntMulHWU,  [InstrStage<1, [Z760_MU]>], [4, 1, 1]>,
  InstrItinData<IIC_IntMulLI,   [InstrStage<1, [Z760_MU]>], [4, 1, 1]>,
  // Divide is not pipelined. Table 4-3 prints 4-15 and says it blocks
  // other instructions. A stage lists alternative units, so each unit is its
  // own overlapping stage. The model uses the upper bound, 15.
  InstrItinData<IIC_IntDivW,    [InstrStage<15, [Z760_IU], 0>,
                                 InstrStage<15, [Z760_BU], 0>,
                                 InstrStage<15, [Z760_LSU], 0>,
                                 InstrStage<15, [Z760_MU], 0>,
                                 InstrStage<15, [Z760_EFPU]>],
                                 [15, 1, 1]>,
  // Non-multiple loads and stores. Latency 3, throughput 1.
  // Table 4-4's "33" is latency 3 plus the alignment footnote.
  InstrItinData<IIC_LdStLoad,    [InstrStage<1, [Z760_LSU]>], [3, 1]>,
  InstrItinData<IIC_LdStLoadUpd, [InstrStage<1, [Z760_LSU]>], [3, 1]>,
  InstrItinData<IIC_LdStLHA,     [InstrStage<1, [Z760_LSU]>], [3, 1]>,
  InstrItinData<IIC_LdStLWARX,   [InstrStage<1, [Z760_LSU]>], [3, 1]>,
  InstrItinData<IIC_LdStStore,   [InstrStage<1, [Z760_LSU]>], [3, 1]>,
  InstrItinData<IIC_LdStSTU,     [InstrStage<1, [Z760_LSU]>], [3, 1]>,
  InstrItinData<IIC_LdStSTWCX,   [InstrStage<1, [Z760_LSU]>], [3, 1]>,
  // msync. Table 4-4 prints 1 plus the synchronization footnote.
  InstrItinData<IIC_LdStSync,    [InstrStage<1, [Z760_IU]>], [1, 1]>,
  // mtmsr, wrtee, and wrteei. Latency 6, throughput 6.
  InstrItinData<IIC_SprMTMSR,    [InstrStage<6, [Z760_IU]>], [6, 1]>,
  // mfcr. Latency 1. mfmsr for the internal SPR. Latency 1.
  InstrItinData<IIC_SprMFCR,     [InstrStage<1, [Z760_IU]>], [1, 1]>,
  InstrItinData<IIC_SprMFMSR,    [InstrStage<1, [Z760_IU]>], [1, 1]>,
  // rfi. rfci, rfdi, and rfmci use IIC_BrB above. Latency 6.
  InstrItinData<IIC_SprRFI,      [InstrStage<6, [Z760_BU]>], [6, 1]>,
  // isync. Table 4-4 prints 6 plus the synchronization footnote.
  InstrItinData<IIC_SprISYNC,    [InstrStage<6, [Z760_IU]>], [6, 1]>,
  // tw and twi. Table 4-3 prints 4 for a taken trap.
  InstrItinData<IIC_IntTrapW,    [InstrStage<4, [Z760_IU]>], [4, 1]>,
  // EFPU scalar single precision. Tables 5-13 and 5-14: latency 4, throughput 1.
  InstrItinData<IIC_FPGeneral,   [InstrStage<1, [Z760_EFPU]>], [4, 1, 1]>,
  InstrItinData<IIC_FPSGeneral,  [InstrStage<1, [Z760_EFPU]>], [4, 1, 1]>,
  InstrItinData<IIC_FPAddSub,    [InstrStage<1, [Z760_EFPU]>], [4, 1, 1]>,
  InstrItinData<IIC_FPCompare,   [InstrStage<1, [Z760_EFPU]>], [4, 1, 1]>,
  InstrItinData<IIC_FPFused,     [InstrStage<1, [Z760_EFPU]>], [4, 1, 1]>,
  // efsdiv and evfsdiv. Latency 13, throughput 13.
  InstrItinData<IIC_FPDivD,      [InstrStage<13, [Z760_EFPU]>], [13, 1, 1]>,
  // efssqrt and evfssqrt. Latency 15, throughput 15.
  // Chapter 5 vector single precision uses IIC_FPSGeneral, whose latency is 4.
  InstrItinData<IIC_FPSqrtS,     [InstrStage<15, [Z760_EFPU]>], [15, 1, 1]>
]>;

def PPCE200Z760Model : SchedMachineModel {
  let IssueWidth = 2;        // Section 1.1: dual issue.
  let MicroOpBufferSize = 0; // Section 1.1: in-order execution.
  let LoadLatency = 3;       // Table 4-3: non-multiple load latency 3.
  let CompleteModel = 0;
  let Itineraries = PPCE200Z760Itineraries;
}
