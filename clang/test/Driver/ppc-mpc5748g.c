// This driver test selects e200z4204n3 with a hard float ABI and
// e200z210n3 with a soft float ABI, rejects hardware float on
// e200z210n3, and rejects the spellings mpc5748g, e200z2, e200Z4,
// and MPC5748C. MPC5748GRM section 58.1 says this device uses two
// e200z4204n3 cores and one e200z210n3 core, all 32-bit PowerISA
// 2.06 VLE, and it does not state floating-point hardware. AN4802
// Table 3 prints MPC5748G revision 1.0 Core 2 as e200z210n3 with
// Floating Point No and prints e200z4204n3 with Floating Point
// Scalar, and neither document names a silicon mask or those
// rejected spellings.
// Records the e200 behavior covered by ppc-mpc5748g.
// [Req: IRS052]
// [Req: IRS053]
// [Req: IRS054]
// [Req: SRS221]
// [Req: SRS207]
//
// Requirements:
//   IRS052, IRS053, IRS054, SRS221, SRS207.
//
// References:
//   NXP:
//     chips/MPC5748G Reference Manual [MPC5748GRM].pdf
//     Document: MPC5748GRM
//     Revision: Rev. 7.1
//     Date: 01/2019
//     Section: 58.1 Overview of the e200z210n3 and e200z4204n3 cores
//     Page: 2867
//     PDF Page: 2867
//     This device uses two e200z4204n3 cores and one e200z210n3
//     core. All cores are 32-bit PowerISA 2.06 VLE with 32-bit
//     GPRs. The page does not state floating-point hardware and
//     does not name a silicon revision. The cover says the manual
//     supports MPC5747C, MPC5748C, MPC5746G, MPC5747G, and
//     MPC5748G. The cited page names NXP as the publisher.
//     cores/MPC57xx e200zx Core Differences [AN4802].pdf
//     Document: AN4802
//     Revision: Rev 0
//     Date: 10/2013
//     Section: 2.1 Table 3
//     Page: 3, 4
//     PDF Page: 3, 4
//     Core 2 is e200z210n3 with Floating Point No. The e200z4204n3
//     row prints Floating Point Scalar. Book E is No on both rows.
//     Revision 1.0 in the table is not a silicon mask. The pages
//     name Freescale as the publisher. This file is a core note
//     beside MPC5748GRM.
//
// Applicability:
//   Chip: MPC5748G
//   Silicon: unavailable
//   Core: e200z4204n3 and e200z210n3
//   Restrictions: The check lines are unchanged. The e200z446n3
//   line is not an MPC5748G core. The cover lists MPC5748C as a
//   device this manual supports. The test rejects that spelling
//   as a processor name.
//
// Errata:
//   UNAVAILABLE. No MPC5748G mask-set errata file was opened
//   for this comment.
//
// Reference Assessment:
//   SINGLE_PARTIAL
//
// Verification:
//   The expectations in this file are unchanged. This commit did
//   not run the test.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Device-to-core configuration traceability.
//   Review: AI-assisted reference check only. Independent human
//   review is outstanding.

// RUN: %clang -target powerpc-unknown-eabi -mcpu=e200z4204n3 -### %s 2>&1 \
// RUN:   | FileCheck %s --check-prefix=Z420
// Z420: "-target-cpu" "e200z4204n3"
// Z420: "-mfloat-abi" "hard"

// RUN: %clang -target powerpc-unknown-eabi -mcpu=e200z210n3 -### %s 2>&1 \
// RUN:   | FileCheck %s --check-prefix=Z210
// Z210: "-target-cpu" "e200z210n3"
// Z210: "-mfloat-abi" "soft"

// RUN: %clang -target powerpc-unknown-eabi -mcpu=e200z446n3 -### %s 2>&1 \
// RUN:   | FileCheck %s --check-prefix=BASE
// BASE: "-target-cpu" "e200z446n3"
// BASE-NOT: e200z4204n3

// RUN: not %clang -target powerpc-unknown-eabi -mcpu=e200z210n3 -mhard-float \
// RUN:   -c %s -o %t.hard.o 2>&1 | FileCheck %s --check-prefix=HARD
// RUN: not test -f %t.hard.o
// HARD: not allowed with '-mcpu=e200z210n3'

// RUN: not %clang -target powerpc-unknown-eabi -mcpu=e200z210n3 \
// RUN:   -mfloat-abi=hard -c %s -o %t.abi.o 2>&1 | FileCheck %s --check-prefix=ABI
// RUN: not test -f %t.abi.o
// ABI: not allowed with '-mcpu=e200z210n3'

// RUN: not %clang -target powerpc-unknown-eabi -mcpu=mpc5748g -c %s -o %t.dev.o
// RUN: not test -f %t.dev.o
// RUN: not %clang -target powerpc-unknown-eabi -mcpu=e200z2 -c %s -o %t.z2.o
// RUN: not test -f %t.z2.o
// RUN: not %clang -target powerpc-unknown-eabi -mcpu=e200Z4 -c %s -o %t.Z4.o
// RUN: not test -f %t.Z4.o
// Table 1 lists MPC5748C in the MPC5748G family comparison. The
// reference-manual cover says that manual supports MPC5748C.
// This RUN rejects that spelling and stays as written.
//
// Requirements:
//   MISSING - Derived device-specific requirement requires formal
//   allocation.
//
// References:
//   NXP:
//     chips/MPC5748G Microcontroller Data Sheet [MPC5748G].pdf
//     Document: MPC5748G Microcontroller Data Sheet
//     Revision: Rev. 6
//     Date: 11/2018
//     Section: Table 1, MPC5748G Family Comparison
//     Page: 5
//     PDF Page: 5
//     The MPC5748C column is in the same family table as
//     MPC5748G. Section 3.1 names MPC5748G as the device
//     number for the orderable-part search.
//   NXP:
//     chips/MPC5748G Reference Manual [MPC5748GRM].pdf
//     Document: MPC5748G Reference Manual
//     Revision: Rev. 7.1
//     Date: 01/2019
//     Section: cover
//     Page: cover, unnumbered
//     PDF Page: 1
//     The cover supports MPC5747C, MPC5748C, MPC5746G,
//     MPC5747G, and MPC5748G.
//
// Applicability:
//   Chip: MPC5748C, listed with MPC5748G
//   Silicon: unavailable
//   Core: Table 1 prints e200z4 and e200z2 for this column
//   Restrictions: The RUN line stays as written.
//
// Errata:
//   UNAVAILABLE. No mask-set errata file was opened.
//
// Reference Assessment:
//   SINGLE_PARTIAL
//
// Verification:
//   The RUN line was not changed. This commit did not run a test.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Device-to-core configuration traceability.
//   Review: AI-assisted reference check only. Independent human
//   review is outstanding.
// RUN: not %clang -target powerpc-unknown-eabi -mcpu=MPC5748C -c %s -o %t.sis.o
// RUN: not test -f %t.sis.o
