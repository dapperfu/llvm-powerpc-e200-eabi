// This driver test checks that -mcpu=e200z425n3 and -mcpu=mpc5743r
// both select e200z425n3, distinct from e200z4251n3 and e200z446n3,
// and that -mno-vle and -mspe2 are rejected. MPC5746RRM section 7.1
// says Main Core_0 and Main Core_1 use an e200z425n3 and Checker
// Core_0s is an e200z424 in lockstep, and Table 2-1 names an MPC5743R
// column whose footnote 1 limits Core 1 to BAF at start-up. Section
// 8.1 describes that core as 32-bit PowerISA 2.06 VLE with EFPU2 and
// an LSP APU, does not say the fixed-length set is unsupported, does
// not mention SPE, and AN4658 is not in e200_references/chips/.
// Verifies: IRS047
// Verifies: IRS048
// Verifies: SRS180
// Verifies: SRS182
//
// Requirements:
//   IRS047, IRS048, SRS180, SRS182.
//
// References:
//   NXP:
//     chips/MPC5746RRM.pdf
//     Document: MPC5746RRM
//     Revision: Rev. 6, 03/2016, inside the Rev. 6.2, 06/2017 set
//     Date: 03/2016 on the cited pages; set date 06/2017
//     Section: 2.8 Table 2-1; 7.1 Introduction; 8.1 Overview of the
//     e200z425n3 core
//     Page: 102-103, 149, 157
//     PDF Page: 699-700, 746, 754
//     Table 2-1 has an MPC5743R column. The main-core cell extracts
//     as 11, and footnote 1 says Core 0 plus the lock-step core are
//     supported and Core 1 is used for BAF at start-up only. Section
//     7.1 names e200z425n3 for both main cores and e200z424 for
//     Checker Core_0s. Section 8.1 prints VLE, EFPU2, and an LSP APU.
//     These pages do not name a silicon revision. The Rev. 6 pages
//     name Freescale as the publisher. The set cover names NXP.
//     AN4658 is not in the controlled collection.
//
// Applicability:
//   Chip: MPC5743R
//   Silicon: unavailable
//   Core: e200z425n3
//   Restrictions: The FileCheck lines are unchanged. The checker
//   core on these pages is e200z424, not the name this test selects.
//
// Errata:
//   UNAVAILABLE. No MPC5743R or MPC5746R mask-set errata file is
//   in e200_references/chips/.
//
// Reference Assessment:
//   SINGLE_PARTIAL
//
// Verification:
//   The FileCheck expectations in this file are unchanged. This
//   commit did not run the test.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Device-to-core configuration traceability.
//   Review: AI-assisted reference check only. Independent human
//   review is outstanding.

// RUN: %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=e200z425n3 \
// RUN:   2>&1 | FileCheck %s --check-prefix=Z425
// RUN: %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=mpc5743r \
// RUN:   2>&1 | FileCheck %s --check-prefix=Z425
// RUN: %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=e200z4251n3 \
// RUN:   2>&1 | FileCheck %s --check-prefix=Z4251
// RUN: %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=e200z446n3 \
// RUN:   2>&1 | FileCheck %s --check-prefix=Z4

// Z425: "-target-cpu" "e200z425n3"
// Z425-NOT: "-target-cpu" "e200z4251n3"
// Z425-NOT: "-target-cpu" "e200z446n3"
// Z425: "-mfloat-abi" "hard"
// Z4251: "-target-cpu" "e200z4251n3"
// Z4251-NOT: "-target-cpu" "e200z425n3"
// Z4: "-target-cpu" "e200z446n3"
// Z4-NOT: "-target-cpu" "e200z425n3"

// Both spellings produce the same assembly.
// RUN: %clang -S -O2 --target=powerpc-unknown-eabi -mcpu=e200z425n3 %s \
// RUN:   -o %t425.s
// RUN: %clang -S -O2 --target=powerpc-unknown-eabi -mcpu=mpc5743r %s \
// RUN:   -o %t5743.s
// RUN: diff %t425.s %t5743.s

// -mvle is accepted. -mno-vle is rejected, as is a feature this core lacks.
// RUN: %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=e200z425n3 \
// RUN:   -mvle 2>&1 | FileCheck %s --check-prefix=Z425
// RUN: not %clang -c --target=powerpc-unknown-eabi %s -mcpu=e200z425n3 \
// RUN:   -mno-vle -o %t.novle.o 2>&1 | FileCheck %s --check-prefix=NOVLE
// RUN: not test -f %t.novle.o
// RUN: not %clang -c --target=powerpc-unknown-eabi %s -mcpu=mpc5743r \
// RUN:   -mspe2 -o %t.spe.o 2>&1 | FileCheck %s --check-prefix=SPE
// RUN: not test -f %t.spe.o
// NOVLE: error: option '-mno-vle' cannot be specified with '-mcpu=e200z425n3'
// SPE: error: option '-mspe2' cannot be specified with '-mcpu=e200z425n3'
