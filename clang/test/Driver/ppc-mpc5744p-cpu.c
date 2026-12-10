// This driver test checks that -mcpu=mpc5744p and -mcpu=e200z4251n3
// both select e200z4251n3, and that the dump defines __VLE__ and
// __PPCE200Z4__. MPC5744PRM section 14.1 says Main Core_0 uses an
// e200z4251n3 and Checker Core_0s is an e200z424 in lockstep, and
// section 14.2 says those cores are Power VLE designs whose
// fixed-length PowerISA 2.06 set is not directly supported. The
// cited page does not print __PPCE200Z4__ and does not name a
// silicon revision.
// Records the e200 behavior covered by ppc-mpc5744p-cpu.
// [Req: IRS002]
//
// Requirements:
//   IRS002.
//
// References:
//   NXP:
//     chips/MPC5744P Reference Manual [MPC5744PRM].pdf
//     Document: MPC5744PRM
//     Revision: Rev. 6, 06/2016, inside the Rev. 6.1, 10/2017 set
//     Date: 06/2016 on the cited page; set date 10/2017
//     Section: 14.1 Introduction; 14.2 Overview of e200z4251n3 and
//     e200z424 cores
//     Page: 355
//     PDF Page: 717
//     Main Core_0 uses an e200z4251n3. Checker Core_0s is an
//     e200z424 in lockstep with Main Core_0. Section 14.2 says the
//     base PowerISA 2.06 fixed-length 32-bit instruction set is not
//     directly supported. The page does not name a silicon revision.
//     The cited page names NXP as the publisher.
//
// Applicability:
//   Chip: MPC5744P
//   Silicon: unavailable
//   Core: e200z4251n3
//   Restrictions: The check lines are unchanged. The checker core
//   on this page is e200z424, not the name this test selects.
//
// Errata:
//   UNAVAILABLE. No MPC5744P mask-set errata file was opened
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

// RUN: %clang -### -c --target=powerpc-unknown-eabi -mcpu=e200z4251n3 %s 2>&1 \
// RUN:   | FileCheck %s
// RUN: %clang -### -c --target=powerpc-unknown-eabi -mcpu=mpc5744p %s 2>&1 \
// RUN:   | FileCheck %s
// CHECK: "-target-cpu" "e200z4251n3"

// RUN: %clang -E -dM --target=powerpc-unknown-eabi -mcpu=mpc5744p %s \
// RUN:   | FileCheck %s --check-prefix=MACRO
// MACRO: #define __PPCE200Z4__ 1
// MACRO: #define __VLE__ 1

// Records the e200 behavior covered by ppc-mpc5744p-cpu.
// [Req: IRS002]
