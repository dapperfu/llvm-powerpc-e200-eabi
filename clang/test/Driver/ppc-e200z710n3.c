// This driver test checks that -mcpu=e200z710n3 selects e200z710n3
// with a hard float ABI, and not e200z720n3 or e200z759n3.
// MPC5777MRM section 15.1 says the e200z710n3 is a single-issue
// 32-bit Power ISA 2.06 VLE design with 32-bit GPRs and an EFPU2
// APU. The cited page does not print a silicon revision or the
// revision 2.0 named in SRS232, and AN4802 is not the authority
// for this sentence.
// Records the e200 behavior covered by ppc-e200z710n3.
// [Req: SRS232]
//
// Requirements:
//   SRS232.
//
// References:
//   NXP:
//     chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf
//     Document: MPC5777MRM
//     Revision: Rev. 4, 04/2015, inside the Rev. 4.3, 01/2017 set
//     Date: 04/2015 on the cited page; set date 01/2017
//     Section: 15.1 Overview of the e200z710n3 core
//     Page: 551
//     PDF Page: 607
//     The page prints e200z710n3, VLE, 32-bit GPRs, and EFPU2.
//     It does not print revision 2.0 and does not name a silicon
//     revision. The cited page names NXP as the publisher.
//
// Applicability:
//   Chip: MPC5777M
//   Silicon: unavailable
//   Core: e200z710n3
//   Restrictions: The check lines are unchanged. This file does
//   not compare the other processors named by SRS235 and does not
//   run the standalone tools named by STD111.
//
// Errata:
//   UNAVAILABLE. No MPC5777M mask-set errata file was opened
//   for this comment.
//
// Reference Assessment:
//   SINGLE_VERIFIED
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

// RUN: %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=e200z710n3 2>&1 \
// RUN:   | FileCheck %s --check-prefix=Z710
// Z710: "-target-cpu" "e200z710n3"
// Z710-NOT: "-target-cpu" "e200z720n3"
// Z710-NOT: "-target-cpu" "e200z759n3"
// Z710: "-mfloat-abi" "hard"
