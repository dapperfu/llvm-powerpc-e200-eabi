/// e200 cores and the PowerPC Variable-Length Encoding (VLE) option.

// RUN: %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=e200z1 2>&1 | \
// RUN:   FileCheck %s --check-prefixes=Z1,SOFT
// RUN: %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=e200z3 2>&1 | \
// RUN:   FileCheck %s --check-prefixes=Z3,HARD
// RUN: %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=e200z446n3 2>&1 | \
// RUN:   FileCheck %s --check-prefixes=Z4,HARD
// RUN: %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=e200z4251n3 \
// RUN:   2>&1 | FileCheck %s --check-prefixes=Z4251N3,HARD
// RUN: %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=e200z6 2>&1 | \
// RUN:   FileCheck %s --check-prefixes=Z6,HARD

// Z1: "-target-cpu" "e200z1"
// Z3: "-target-cpu" "e200z3"
// Z4: "-target-cpu" "e200z446n3"
// Z4251N3: "-target-cpu" "e200z4251n3"
// Z6: "-target-cpu" "e200z6"

// This driver test selects e200z1 with the soft-float feature. e200z1RM
// Table 3-1 lists floating-point instructions as unsupported, and the
// cover says the manual supports e200z1. The table names the e200 core
// rather than the token e200z1, and the page does not name a silicon
// mask.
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
//   Restrictions: The check lines are unchanged. The other cores in
//   this file are not this citation.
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
// SOFT: "-target-feature" "-hard-float"
// SOFT-SAME: "-msoft-float" "-mfloat-abi" "soft"
// HARD: "-mfloat-abi" "hard"

/// An explicit float ABI still wins.
// RUN: %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=e200z446n3 \
// RUN:   -msoft-float 2>&1 | FileCheck %s --check-prefix=SOFT

// RUN: %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=e200z446n3 -mvle \
// RUN:   2>&1 | FileCheck %s --check-prefix=VLE
// RUN: %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=e200z446n3 -mvle \
// RUN:   -mno-vle 2>&1 | FileCheck %s --check-prefix=NOVLE
// VLE: "-target-feature" "+vle"
// NOVLE: "-target-feature" "-vle"

// The PowerPC EABI targets link with ld.lld and compiler-rt, so no GNU
// toolchain is needed.
// RUN: %clang -### --target=powerpc-unknown-eabi -mcpu=e200z446n3 -mvle %s \
// RUN:   --sysroot= 2>&1 | FileCheck %s --check-prefix=LINK
// LINK-NOT: "-fno-integrated-as"
// LINK: "{{[^"]*}}ld.lld{{(\.exe)?}}" "-Bstatic" "-m" "elf32ppc"
// LINK-SAME: "{{[^"]*}}libclang_rt.builtins.a"
// LINK-NOT: libgcc
// Records the e200 behavior covered by ppc-e200.
// [Req: IRS002]
// [Req: IRS003]
// [Req: IRS004]
