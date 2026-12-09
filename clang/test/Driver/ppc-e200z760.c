// This driver test selects one e200z760 processor for e200z760 and
// e200z760n3, and a different processor for e200z759n3. The
// e200z760RM Rev. 2 cover supports e200z760n3 and does not print the
// unsuffixed spelling e200z760. e200z759n3CRM section 1.1 names the
// e200z759n3, and neither cover names a microcontroller.
// Verifies: IRS057
// Verifies: IRS058
//
// Requirements:
//   IRS057.
//   IRS058.
//
// References:
//   NXP:
//     cores/e200z760n3 Power Architecture Core Reference Manual
//     [e200z760RM].pdf
//     Document: e200z760RM
//     Revision: Rev. 2
//     Date: 06/2012
//     Section: cover
//     Page: unavailable
//     PDF Page: 1
//     The cover says it supports e200z760n3. It does not print the
//     spelling e200z760 and it does not name a microcontroller.
//     PDF page 2 names Freescale as the publisher. This is a core
//     manual, and it is the authority for this core name.
//     cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf
//     Document: e200z759n3CRM
//     Revision: Rev. 2
//     Date: January 2015
//     Section: 1.1 Overview of the e200z759n3
//     Page: 23
//     PDF Page: 21
//     Section 1.1 names the e200z759n3. The cover supports
//     e200z759n3 and names no microcontroller. The cited page names
//     Freescale as the publisher. This is a core manual, and it is
//     the authority for this core name.
//
// Applicability:
//   Chip: unavailable
//   Silicon: unavailable
//   Core: e200z760n3 and e200z759n3
//   Restrictions: The check lines are unchanged. The cover does
//   not print the compiler spelling e200z760. SRS213, SRS214,
//   STD091, and STD092 ask for every tool or a processor list, and
//   this file only checks the driver.
//
// Errata:
//   N/A. The cited covers name no microcontroller.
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

// RUN: %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=e200z760 2>&1 \
// RUN:   | FileCheck %s --check-prefix=Z760
// RUN: %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=e200z760n3 2>&1 \
// RUN:   | FileCheck %s --check-prefix=Z760
// RUN: %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=e200z759n3 2>&1 \
// RUN:   | FileCheck %s --check-prefix=Z759
// RUN: %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=e200z446n3 2>&1 \
// RUN:   | FileCheck %s --check-prefix=Z4

// Z760: "-target-cpu" "e200z760"
// Z760-NOT: "-target-cpu" "e200z760n3"
// Z760-NOT: "-target-cpu" "e200z759n3"
// Z760: "-mfloat-abi" "hard"
// Z759: "-target-cpu" "e200z759n3"
// Z759-NOT: "-target-cpu" "e200z760"
// Z759: "-mfloat-abi" "hard"
// Z4: "-target-cpu" "e200z446n3"
// Z4-NOT: "-target-cpu" "e200z760"
// Z4-NOT: "-target-cpu" "e200z759n3"

// A shorter spelling is not the e200z759n3, and the family name is not the
// e200z760. Neither request may leave an output file.
// RUN: not %clang -c --target=powerpc-unknown-eabi %s -mcpu=e200z759 -o %t759.o
// RUN: not test -f %t759.o
// RUN: not %clang -c --target=powerpc-unknown-eabi %s -mcpu=e200z7 -o %t7.o
// RUN: not test -f %t7.o
