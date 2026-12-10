/// Predefined macros for e200 cores and PowerPC Variable-Length Encoding (VLE).
/// The macro names follow NXP GCC 4.9.4 for compatibility.

// RUN: %clang_cc1 -E -dM -ffreestanding -triple=powerpc-unknown-eabi \
// RUN:   -target-cpu e200z1 < /dev/null | \
// RUN:   FileCheck %s -match-full-lines --check-prefixes=SOFT,E200,Z1 \
// RUN:     --implicit-check-not=__SPE__ --implicit-check-not=VLE__
// RUN: %clang_cc1 -E -dM -ffreestanding -triple=powerpc-unknown-eabi \
// RUN:   -target-cpu e200z3 < /dev/null | \
// RUN:   FileCheck %s -match-full-lines --check-prefixes=E200,Z3,SPE \
// RUN:     --implicit-check-not=_SOFT_FLOAT --implicit-check-not=VLE__
// RUN: %clang_cc1 -E -dM -ffreestanding -triple=powerpc-unknown-eabi \
// RUN:   -target-cpu e200z446n3 < /dev/null | \
// RUN:   FileCheck %s -match-full-lines --check-prefixes=E200,Z4,SPE \
// RUN:     --implicit-check-not=_SOFT_FLOAT --implicit-check-not=VLE__
// This preprocessor test selects e200z4251n3 and expects VLE without
// __SPE__. MPC5744PRM section 14.2 says the e200z4251n3 is a Power
// VLE design and that the fixed-length instruction set is not
// directly supported, and section 14.3 lists EFPU2. Those pages do
// not name SPE or a silicon mask.
//
// Requirements:
//   MISSING - Derived device-specific requirement requires formal
//   allocation.
//
// References:
//   NXP:
//     chips/MPC5744P Reference Manual [MPC5744PRM].pdf
//     Document: MPC5744PRM
//     Revision: Rev. 6, 06/2016, inside the Rev. 6.1, 10/2017 set
//     Date: 06/2016 on the cited pages; set date 10/2017
//     Section: 14.2 Overview of e200z4251n3 and e200z424 cores;
//     14.3 Features
//     Page: 355, 356
//     PDF Page: 717, 718
//     Section 14.2 says the e200z4251n3 is a 32-bit Power VLE
//     design and that the base PowerISA 2.06 fixed-length
//     instruction set is not directly supported. Section 14.3 lists
//     an embedded floating-point APU, EFPU2, for single-precision
//     operations. These pages do not name SPE. The cited pages name
//     NXP as the publisher.
//
// Applicability:
//   Chip: MPC5744P
//   Silicon: unavailable
//   Core: e200z4251n3
//   Restrictions: The check lines are unchanged. The pages do not
//   print __PPCE200Z4__.
//
// Errata:
//   UNAVAILABLE. No MPC5744P mask-set errata file was opened for
//   this comment.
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
// RUN: %clang_cc1 -E -dM -ffreestanding -triple=powerpc-unknown-eabi \
// RUN:   -target-cpu e200z4251n3 < /dev/null | \
// RUN:   FileCheck %s -match-full-lines --check-prefixes=E200,Z4,VLE \
// RUN:     --implicit-check-not=_SOFT_FLOAT --implicit-check-not=__SPE__ \
// RUN:     --implicit-check-not=__PPCE200Z4251N3__
// RUN: %clang_cc1 -E -dM -ffreestanding -triple=powerpc-unknown-eabi \
// RUN:   -target-cpu e200z6 < /dev/null | \
// RUN:   FileCheck %s -match-full-lines --check-prefixes=E200,Z6,SPE \
// RUN:     --implicit-check-not=_SOFT_FLOAT --implicit-check-not=VLE__
// RUN: %clang_cc1 -E -dM -ffreestanding -triple=powerpc-unknown-eabi \
// RUN:   -target-cpu e200z446n3 -target-feature +vle < /dev/null | \
// RUN:   FileCheck %s -match-full-lines --check-prefixes=E200,Z4,VLE,SPE \
// RUN:     --implicit-check-not=_SOFT_FLOAT

// This preprocessor test expects soft-float macros for e200z1.
// e200z1RM Table 3-1 lists floating-point instructions as
// unsupported, and the cover says the manual supports e200z1. The
// table names the e200 core rather than the token e200z1, and the
// page does not name a silicon mask.
//
// Requirements:
//   MISSING - Derived device-specific requirement requires formal
//   allocation.
//
// References:
//   NXP:
//     cores/e200z1 Power Architecture Core Reference Manual
//     [e200z1RM].pdf
//     Document: e200z1RM
//     Revision: Rev. 0
//     Date: 09/2008
//     Section: Table 3-1 List of Unsupported Instructions
//     Page: 3-1
//     PDF Page: 55
//     The page says the e200 core does not support the instructions
//     in Table 3-1, and that table lists floating-point
//     instructions. The cover supports e200z1 and names no
//     microcontroller. The cited page names Freescale as the
//     publisher. This is a core manual, and it is the authority for
//     this sentence.
//
// Applicability:
//   Chip: unavailable
//   Silicon: unavailable
//   Core: e200z1
//   Restrictions: The check lines are unchanged.
//
// Errata:
//   N/A. The cited cover names no microcontroller.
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
// SOFT: #define _SOFT_DOUBLE 1
// SOFT: #define _SOFT_FLOAT 1
// E200: #define __NO_FPRS__ 1
// This preprocessor test defines __NO_LWSYNC__ for these cores.
// e200z4RM section 3.6 describes msync and does not name lwsync.
// The manual does not contain the string lwsync, the cover supports
// e200z446n3 rather than the token e200z4, and the page does not
// name a silicon mask.
//
// Requirements:
//   MISSING - Derived device-specific requirement requires formal
//   allocation.
//
// References:
//   NXP:
//     cores/e200z4 Power Architecture Core Reference Manual
//     [e200z4RM].pdf
//     Document: e200z4RM
//     Revision: Rev. 0
//     Date: 10/2009
//     Section: 3.6 Memory Synchronization and Reservation
//     Instructions
//     Page: 3-3
//     PDF Page: 95
//     Section 3.6 says the msync instruction provides a
//     synchronization function and a memory barrier function. The
//     opened manual does not contain the string lwsync. The cover
//     supports e200z446n3 and names no microcontroller. The cited
//     page names Freescale as the publisher. This is a core manual,
//     and it is the authority for this example.
//
// Applicability:
//   Chip: unavailable
//   Silicon: unavailable
//   Core: e200z446n3, the core the cover supports
//   Restrictions: The check lines are unchanged. The other cores
//   in this file are not this citation.
//
// Errata:
//   N/A. The cited cover names no microcontroller.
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
// E200: #define __NO_LWSYNC__ 1
// Z1: #define __PPCE200Z1__ 1
// Z3: #define __PPCE200Z3__ 1
// Z4: #define __PPCE200Z4__ 1
// Z6: #define __PPCE200Z6__ 1
// VLE: #define __PPCVLE__ 1
// SPE: #define __SPE__ 1
// VLE: #define __VLE__ 1

/// VLE code is big-endian only: fetching VLE instructions from a little-endian
/// page is an instruction storage interrupt (VLEPEM Rev. 0, 2.5.5).
// RUN: not %clang_cc1 -E -triple=powerpcle-unknown-eabi -target-cpu e200z446n3 \
// RUN:   -target-feature +vle < /dev/null 2>&1 | \
// RUN:   FileCheck %s --check-prefix=LE-VLE
// RUN: not %clang_cc1 -E -triple=powerpcle-unknown-eabi \
// RUN:   -target-cpu e200z4251n3 < /dev/null 2>&1 | \
// RUN:   FileCheck %s --check-prefix=LE-CPU
// LE-VLE: error: option '-mvle' cannot be specified on this target
// LE-CPU: error: option '-mcpu=e200z4251n3' cannot be specified on this target
// Records the e200 behavior covered by ppc-e200.
// [Req: IRS011]
// [Req: SRS104]
