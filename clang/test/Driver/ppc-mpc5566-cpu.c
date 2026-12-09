// This driver test selects e200z6vle for -mcpu=mpc5566 and for
// -mcpu=e200z6vle, leaves VLE off until -mvle, and defines
// __PPCE200Z6__ and __SPE__. MPC5566RM Table 1-1 names the MPC5566
// core e200z6 and sets Variable Length Encoding to Y, and section
// 3.4 says the device supports e200z6 instructions, the SPE APU, and
// VLE, citing the addendum e200z6 with VLE. Section 3.5 says that
// alternate encoding is selected by a page attribute, the cited pages
// do not print the spelling e200z6vle, and they do not name a silicon
// revision.
//
// Requirements:
//   MISSING - Derived device-specific requirement requires formal
//   allocation.
//
// References:
//   NXP:
//     chips/MPC5566 Microcontroller Reference Manual [MPC5566RM].pdf
//     Document: MPC5566RM
//     Revision: Rev. 2, inside the Rev. 2.1, 05/2012 set
//     Date: 05/2012 on the set cover; the cited pages do not print a
//     date
//     Section: 1.4 Table 1-1; 3.4 External References; 3.5 Power
//     Architecture Instruction Extensions - VLE
//     Page: 1-11, 3-34
//     PDF Page: 68, 169
//     Table 1-1 lists the MPC5566 PowerPC core as e200z6 and VLE as
//     Y. Section 3.4 names the SPE APU and the addendum e200z6 with
//     VLE. Section 3.5 says a page attribute selects the alternate
//     encoding. These pages do not name a silicon revision. The
//     cited pages name Freescale as the publisher. The set cover
//     names Freescale. Legacy Freescale is recorded as NXP.
//
// Applicability:
//   Chip: MPC5566
//   Silicon: unavailable
//   Core: e200z6
//   Restrictions: The check lines are unchanged. e200z6vle is the
//   compiler spelling. The MPC5674F sentences below are not this
//   citation.
//
// Errata:
//   UNAVAILABLE. chips/MPC5566 Rev 0 Chip Errata [MPC5566_REV0].pdf
//   is in the collection and was not opened for this comment.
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

// This driver test selects e200z760 for -mcpu=mpc5674f and for
// -mcpu=e200z760. MPC5674FRM Table 1-1 lists the MPC5674F core as z7
// and VLE as Yes, chapter 12 is titled Core (e200z7) Overview, and
// section 12.4 refers to the z760n3 core reference manual. AN4341
// says the e200z7 core can be found on the MPC5674F, the e200z760RM
// cover names e200z760n3 and not this device, and none of these
// pages print the spelling e200z760 or a silicon mask.
//
// Requirements:
//   MISSING - Derived device-specific requirement requires formal
//   allocation. SSS067 names the e200z760 and names no
//   microcontroller.
//
// References:
//   NXP:
//     chips/MPC5674F Microcontroller Reference Manual Rev 7
//     [MPC5674FRM].pdf
//     Document: MPC5674FRM
//     Revision: Rev. 7
//     Date: Feb 2015
//     Section: 1.1.1 Table 1-1; 12.1 Overview; 12.4 MMU
//     Page: 1-1, 12-1, 12-12
//     PDF Page: 48, 398, 409
//     Table 1-1 lists the MPC5674F core as z7 and VLE as Yes. The
//     overview calls it the e200z7 core. Section 12.1 says the
//     device is a dual-issue 32-bit Power Book E design with 64-bit
//     GPRs. Section 12.4 says to refer to the z760n3 core reference
//     manual. These pages do not print e200z760 and do not name a
//     silicon revision. The cited pages name Freescale as the
//     publisher. Legacy Freescale is recorded as NXP.
//     cores/Using the Performance Monitor Unit on the e200z760n3
//     Power Architecture Core [AN4341].pdf
//     Document: AN4341
//     Revision: Rev. 1
//     Date: 08/2011
//     Section: 1 Introduction
//     Page: 1
//     PDF Page: 1
//     The note says the e200z7 core can be found on devices such as
//     the MPC5674F. Its title is the e200z760n3 performance monitor.
//     This is a core note beside MPC5674FRM.
//     cores/e200z760n3 Power Architecture Core Reference Manual
//     [e200z760RM].pdf
//     Document: e200z760RM
//     Revision: Rev. 2
//     Date: 06/2012
//     Section: cover
//     Page: 1
//     PDF Page: 1
//     The cover supports e200z760n3. It does not name the MPC5674F.
//
// Applicability:
//   Chip: MPC5674F
//   Silicon: unavailable
//   Core: e200z760
//   Restrictions: The check lines are unchanged. The manual prints
//   z7, e200z7, and e200z760n3, not the compiler spelling e200z760.
//
// Errata:
//   UNAVAILABLE. No MPC5674F mask-set errata file was opened for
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

// RUN: %clang -### -c --target=powerpc-unknown-eabi -mcpu=e200z6vle %s 2>&1 \
// RUN:   | FileCheck %s --check-prefix=Z6VLE
// RUN: %clang -### -c --target=powerpc-unknown-eabi -mcpu=mpc5566 %s 2>&1 \
// RUN:   | FileCheck %s --check-prefix=Z6VLE
// Z6VLE: "-target-cpu" "e200z6vle"
// Z6VLE-NOT: "-target-feature" "+vle"
// Z6VLE: "-mfloat-abi" "hard"

// RUN: %clang -### -c --target=powerpc-unknown-eabi -mcpu=mpc5566 -mvle %s \
// RUN:   2>&1 | FileCheck %s --check-prefix=VLE
// VLE: "-target-cpu" "e200z6vle"
// VLE: "-target-feature" "+vle"

// RUN: %clang -E -dM --target=powerpc-unknown-eabi -mcpu=mpc5566 %s \
// RUN:   | FileCheck %s --check-prefix=Z6MACRO \
// RUN:       --implicit-check-not=#define\ __VLE__ \
// RUN:       --implicit-check-not=#define\ __SPE2__ \
// RUN:       --implicit-check-not=#define\ __PPCE200Z6VLE__
// RUN: %clang -E -dM --target=powerpc-unknown-eabi -mcpu=e200z6vle %s \
// RUN:   | FileCheck %s --check-prefix=Z6MACRO \
// RUN:       --implicit-check-not=#define\ __VLE__ \
// RUN:       --implicit-check-not=#define\ __SPE2__ \
// RUN:       --implicit-check-not=#define\ __PPCE200Z6VLE__
// Z6MACRO: #define __PPCE200Z6__ 1
// Z6MACRO: #define __SPE__ 1

// RUN: %clang -### -c --target=powerpc-unknown-eabi -mcpu=e200z760 %s 2>&1 \
// RUN:   | FileCheck %s --check-prefix=Z760
// RUN: %clang -### -c --target=powerpc-unknown-eabi -mcpu=mpc5674f %s 2>&1 \
// RUN:   | FileCheck %s --check-prefix=Z760
// Z760: "-target-cpu" "e200z760"

// RUN: %clang -E -dM --target=powerpc-unknown-eabi -mcpu=mpc5674f %s \
// RUN:   | FileCheck %s --check-prefix=Z760MACRO \
// RUN:       --implicit-check-not=#define\ __PPCE200Z7__ \
// RUN:       --implicit-check-not=#define\ __SPE2__
// Z760MACRO: #define __SPE__ 1
// Z760MACRO: #define __VLE__ 1
