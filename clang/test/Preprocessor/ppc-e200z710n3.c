// e200z710n3 begins with e200z7; that family macro must not be defined.
// MPC5777MRM Rev. 4.3 Chapter 15: VLE + scalar EFPU2; no SPE.
// Section 15.1 prints VLE and an EFPU2 for single-precision
// operations in the GPRs. The page footer prints Rev. 4, not
// 4.3, and does not print scalar or no SPE. The checks were
// not changed.
//
// Requirements:
//   MISSING - Derived device-specific requirement requires formal
//   allocation.
//
// References:
//   NXP:
//     chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf
//     Document: MPC5777M Reference Manual
//     Revision: Rev. 4
//     Date: 04/2015
//     Section: 15.1 Overview of the e200z710n3 core
//     Page: 551
//     PDF Page: 607
//     The core is a Power ISA 2.06 VLE design. An EFPU2
//     supports single-precision operations in the GPRs. The
//     filename says Rev 4.3. This page footer says Rev. 4.
//
// Applicability:
//   Chip: MPC5777M
//   Silicon: unavailable
//   Core: e200z710n3
//   Restrictions: The checks stay as written.
//
// Errata:
//   UNAVAILABLE. No mask-set errata file was opened.
//
// Reference Assessment:
//   SINGLE_PARTIAL
//
// Verification:
//   The checks were not changed. This commit did not run the
//   test.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Device-to-core configuration traceability.
//   Review: AI-assisted reference check only. Independent human
//   review is outstanding.
// Records the e200 behavior covered by ppc-e200z710n3.
// [Req: SRS232]
// [Req: SRS233]

// RUN: %clang_cc1 -E -dM -ffreestanding -triple=powerpc-unknown-eabi \
// RUN:   -target-cpu e200z710n3 < /dev/null | \
// RUN:   FileCheck %s \
// RUN:     --implicit-check-not=#define\ __PPCE200Z7__ \
// RUN:     --implicit-check-not=#define\ __SPE__

// CHECK: #define __NO_FPRS__ 1
// CHECK: #define __PPCVLE__ 1
// CHECK: #define __VLE__ 1
