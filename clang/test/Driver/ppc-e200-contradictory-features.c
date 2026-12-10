// This driver test rejects -mno-vle, -maltivec, -mvsx, -mspe2, and a
// 64-bit target for the e200z4251n3, and it accepts -mvle together
// with soft-float, longcall, and isel. MPC5744PRM section 14.2 says
// the e200z4251n3 is a 32-bit Power VLE design and that the base
// PowerISA 2.06 fixed-length set is not directly supported. The cited
// pages list EFPU2 and an LSP APU, do not name AltiVec, VSX, or SPE,
// and do not name a silicon revision.
// [Req: SRS007]
// [Req: SRS107]
//
// Requirements:
//   SRS007, SRS107.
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
//     Section 14.2 says the fixed-length PowerISA 2.06 set is not
//     directly supported and the GPRs are 32-bit. Section 14.3 lists
//     EFPU2 and an LSP APU among key features. These pages do not
//     name AltiVec, VSX, or SPE, and they do not name a silicon
//     revision. The cited pages name NXP as the publisher.
//
// Applicability:
//   Chip: MPC5744P
//   Silicon: unavailable
//   Core: e200z4251n3
//   Restrictions: The check lines are unchanged. The e500 line in
//   this file is not this citation.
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

// RUN: not %clang -c --target=powerpc-unknown-eabi -mcpu=e200z4251n3 -mno-vle \
// RUN:   %s -o /dev/null 2>&1 | FileCheck %s --check-prefix=NOVLE
// NOVLE: error: option '-mno-vle' cannot be specified with '-mcpu=e200z4251n3'

// RUN: not %clang -c --target=powerpc-unknown-eabi -mcpu=e200z4251n3 -maltivec \
// RUN:   %s -o /dev/null 2>&1 | FileCheck %s --check-prefix=ALTIVEC
// ALTIVEC: error: option '-maltivec' cannot be specified with '-mcpu=e200z4251n3'

// RUN: not %clang -c --target=powerpc-unknown-eabi -mcpu=mpc5744p -mvsx \
// RUN:   %s -o /dev/null 2>&1 | FileCheck %s --check-prefix=VSX
// VSX: error: option '-mvsx' cannot be specified with '-mcpu=e200z4251n3'

// RUN: not %clang -c --target=powerpc-unknown-eabi -mcpu=e200z4251n3 -mspe2 \
// RUN:   %s -o /dev/null 2>&1 | FileCheck %s --check-prefix=SPE2
// SPE2: error: option '-mspe2' cannot be specified with '-mcpu=e200z4251n3'

// RUN: not %clang -c --target=powerpc-unknown-eabi -mcpu=e200z4251n3 -m64 \
// RUN:   %s -o /dev/null 2>&1 | FileCheck %s --check-prefix=M64
// M64: error: option '-mcpu=e200z4251n3' cannot be specified on this target

// RUN: %clang -c --target=powerpc-unknown-eabi -mcpu=e200z4251n3 -mvle \
// RUN:   -msoft-float -mlongcall -misel %s -o /dev/null
// RUN: %clang -c --target=powerpc-unknown-eabi -mcpu=e500 -maltivec %s -o /dev/null

// REQUIRES: powerpc-registered-target
int x;

// Records the e200 behavior covered by ppc-e200-contradictory-features.
// [Req: SRS007]
// [Req: SRS107]
