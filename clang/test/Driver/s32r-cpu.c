// This driver test treats s32r274 as ambiguous, selects e200z7260n3
// for s32r372, and checks VLE and SPE2 options for e200z7260n3 and
// e200z4201n3. The S32R274 reference manual in the collection does
// not open, so those core assignments were not re-established. The
// old Table 13-1 citation is not repeated, and no requirement UID
// exists for this device.
//
// Requirements:
//   MISSING - Derived device-specific requirement requires formal
//   allocation.
//
// References:
//   NXP:
//     chips/S32R274 Series Reference Manual Rev 4 (truncated
//     download) [S32R274RM].pdf
//     Document: S32R274RM
//     Revision: unavailable
//     Date: unavailable
//     Section: unavailable
//     Page: unavailable
//     PDF Page: unavailable
//     pdftotext reports no trailer dictionary and a null pages
//     object. No page was read. The filename says the download is
//     truncated.
//
// Applicability:
//   Chip: S32R274
//   Silicon: unavailable
//   Core: e200z7260n3
//   Restrictions: The check lines are unchanged. The s32r372,
//   e200z4201n3, and e200z419 lines were not re-established from
//   a page.
//
// Errata:
//   UNAVAILABLE. No S32R274 mask-set errata file was opened for
//   this comment.
//
// Reference Assessment:
//   SOURCE_MISSING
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

// RUN: not %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=s32r274 \
// RUN:   2>&1 | FileCheck %s --check-prefix=CHIP
// CHIP: error: CPU 's32r274' is ambiguous
// CHIP: multiple programmable CPU architectures
// CHIP: e200z7260n3 (Core_1 and Core_2), e200z4201n3 (Core_0)

// RUN: %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=s32r372 \
// RUN:   2>&1 | FileCheck %s --check-prefix=ALIAS
// ALIAS: "-target-cpu" "e200z7260n3"

// RUN: %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=e200z7260n3 \
// RUN:   2>&1 | FileCheck %s --check-prefix=Z7
// Z7: "-target-cpu" "e200z7260n3"

// RUN: %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=e200z4201n3 \
// RUN:   2>&1 | FileCheck %s --check-prefix=Z4
// Z4: "-target-cpu" "e200z4201n3"

// RUN: not %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=e200z419 \
// RUN:   2>&1 | FileCheck %s --check-prefix=CHECKER
// CHECKER: error: CPU 'e200z419' is ambiguous
// CHECKER: lockstep checker

// RUN: not %clang -c --target=powerpc-unknown-eabi -mcpu=e200z4201n3 -mno-vle \
// RUN:   %s -o /dev/null 2>&1 | FileCheck %s --check-prefix=NOVLE
// NOVLE: error: option '-mno-vle' cannot be specified with '-mcpu=e200z4201n3'
// RUN: not %clang -c --target=powerpc-unknown-eabi -mcpu=e200z7260n3 -mno-vle \
// RUN:   %s -o /dev/null 2>&1 | FileCheck %s --check-prefix=Z7NOVLE
// Z7NOVLE: error: option '-mno-vle' cannot be specified with '-mcpu=e200z7260n3'

// RUN: %clang -### -c --target=powerpc-unknown-eabi %s \
// RUN:   -mcpu=e200z7260n3 -mspe2 2>&1 | FileCheck %s --check-prefix=SPEOK
// SPEOK: "-target-cpu" "e200z7260n3"
// SPEOK: "-target-feature" "+spe2"
// RUN: not %clang -c --target=powerpc-unknown-eabi -mcpu=e200z4201n3 -mspe2 \
// RUN:   %s -o /dev/null 2>&1 | FileCheck %s --check-prefix=NOSPE2
// NOSPE2: error: option '-mspe2' cannot be specified with '-mcpu=e200z4201n3'
