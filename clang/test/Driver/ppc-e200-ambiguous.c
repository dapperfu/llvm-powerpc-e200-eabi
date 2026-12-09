// This driver test rejects the unsuffixed names e200z4, e200z7, and
// e200z759. The e200z4RM Rev. 0 cover supports e200z446n3 and names no
// microcontroller, and MPC5777MRM section 15.1 names e200z710n3 without
// printing device revision 2.0. The e200z759n3 and e200z760 covers name
// those cores, and the e200z7260n3 entry in the e200z7 note was not
// re-established because the S32R274 PDF does not open.
// Verifies: SRS207
// Verifies: SRS217
//
// Requirements:
//   SRS207, SRS217.
//
// References:
//   NXP:
//     cores/e200z4 Power Architecture Core Reference Manual
//     [e200z4RM].pdf
//     Document: e200z4RM
//     Revision: Rev. 0
//     Date: 10/2009
//     Section: cover
//     Page: 1
//     PDF Page: 1
//     The cover supports e200z446n3 and names no microcontroller.
//     This is the core manual for that sentence, not a chip
//     substitute. The cover names Freescale as the publisher.
//     Legacy Freescale is recorded as NXP.
//     chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf
//     Document: MPC5777MRM
//     Revision: Rev. 4, 04/2015, inside the Rev. 4.3, 01/2017 set
//     Date: 04/2015 on the cited page; set date 01/2017
//     Section: 15.1 Overview of the e200z710n3 core
//     Page: 551
//     PDF Page: 607
//     The page names e200z710n3. It does not print device revision
//     2.0. Other "revision 2.0" text in this set is the M_TTCAN IP
//     and the AMBA specification, not this core. The cited page
//     names NXP as the publisher.
//     cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf
//     Document: e200z759n3CRM
//     Revision: Rev. 2
//     Date: January 2015
//     Section: cover
//     Page: 1
//     PDF Page: 1
//     The cover supports e200z759n3 and names no microcontroller.
//     cores/e200z760n3 Power Architecture Core Reference Manual
//     [e200z760RM].pdf
//     Document: e200z760RM
//     Revision: Rev. 2
//     Date: 06/2012
//     Section: cover
//     Page: 1
//     PDF Page: 1
//     The cover supports e200z760n3. It does not print the spelling
//     e200z760 and it does not name a microcontroller.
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
//   Chip: MPC5777M for the e200z710n3 sentence. The e200z4RM,
//   e200z759n3, and e200z760 covers name no microcontroller.
//   Silicon: unavailable
//   Core: e200z446n3, e200z710n3, e200z759n3, e200z760n3
//   Restrictions: The check lines are unchanged. The e200z7260n3
//   name in the e200z7 note is not this citation.
//
// Errata:
//   UNAVAILABLE. No mask-set errata file was opened for this
//   comment.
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

// RUN: not %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=e200z4 \
// RUN:   2>&1 | FileCheck %s --check-prefix=Z4
// RUN: not %clang -c --target=powerpc-unknown-eabi %s -mcpu=e200z4 -o %t.o
// RUN: not test -f %t.o
// Z4: error: CPU 'e200z4' is ambiguous
// Z4: note: specify an exact supported e200z4 processor variant
// Z4: note: supported variants: e200z4201n3, e200z4204n3, e200z4251n3, e200z4256n3, e200z425n3, e200z446n3, e200z448n3, e200z4d

// RUN: not %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=e200z7 \
// RUN:   2>&1 | FileCheck %s --check-prefix=Z7
// Z7: error: CPU 'e200z7' is ambiguous
// Z7: note: specify an exact supported e200z7 processor variant
// Z7: note: supported variants: e200z710n3, e200z7260n3, e200z759n3, e200z760

// RUN: not %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=e200z759 \
// RUN:   2>&1 | FileCheck %s --check-prefix=Z759
// Z759: error: CPU 'e200z759' is ambiguous
// Z759: note: the exact name is e200z759n3
// Z759: note: supported variants: e200z759n3

// This driver test rejects mpc5777, and the note says MPC5777C and
// MPC5777M are different parts. MPC5777CRM section 6.1 Table 6-1
// names two e200z759n3 computational cores and an e200z758 checker.
// MPC5777MRM section 7.2 Table 7-1 names two e200z710n3 main cores,
// an e200z709 checker, and an e200z425Bn3 peripheral core, and
// neither page names a silicon mask.
// Verifies: SRS234
//
// Requirements:
//   SRS234.
//
// References:
//   NXP:
//     chips/MPC5777C Reference Manual [MPC5777CRM].pdf
//     Document: MPC5777CRM
//     Revision: Rev. 8, 11/2016, inside the Rev. 8.1, 09/2018 set
//     Date: 11/2016 on the cited page; set date 09/2018
//     Section: 6.1 Core complex, Table 6-1
//     Page: 169
//     PDF Page: 187
//     Table 6-1 lists Core0 and Core1 as e200z759n3 computational
//     cores and the checker core as e200z758 in delayed lockstep
//     with Core1. The page does not name a silicon revision. The
//     cited page names NXP as the publisher. The set cover is
//     MPC5777CRM, Rev. 8.1, 09/2018.
//     chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf
//     Document: MPC5777MRM
//     Revision: Rev. 4, 04/2015, inside the Rev. 4.3, 01/2017 set
//     Date: 04/2015 on the cited page; set date 01/2017
//     Section: 7.2 Core modules, Table 7-1
//     Page: 195
//     PDF Page: 251
//     Table 7-1 lists Main Core_0 and Main Core_1 as e200z710n3,
//     Checker Core_0s as e200z709, and Peripheral Core_2 as
//     e200z425Bn3. The page does not name a silicon revision. The
//     cited page names NXP as the publisher.
//
// Applicability:
//   Chip: MPC5777C and MPC5777M
//   Silicon: unavailable
//   Core: e200z759n3 and e200z758 on MPC5777C; e200z710n3, e200z709,
//   and e200z425Bn3 on MPC5777M
//   Restrictions: The check lines are unchanged.
//
// Errata:
//   UNAVAILABLE. No MPC5777C or MPC5777M mask-set errata file was
//   opened for this comment.
//
// Reference Assessment:
//   MULTI_VERIFIED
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
//
// RUN: not %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=mpc5777 \
// RUN:   2>&1 | FileCheck %s --check-prefix=C5777
// C5777: error: CPU 'mpc5777' is ambiguous
// C5777: note: MPC5777C and MPC5777M are different parts
// C5777: note: supported variants: mpc5777c (application cores are e200z759n3); mpc5777m does not name one instruction set

// This driver test rejects mpc5777m, and the note names e200z710n3
// and e200z425Bn3. MPC5777MRM section 7.2 Table 7-1 says the two
// main cores use e200z710n3 and Peripheral Core_2 uses e200z425Bn3.
// The same table names Checker Core_0s as e200z709, and the page
// does not name a silicon mask.
// Verifies: SRS234
// Verifies: SRS238
//
// Requirements:
//   SRS234.
//   SRS238.
//
// References:
//   NXP:
//     chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf
//     Document: MPC5777MRM
//     Revision: Rev. 4, 04/2015, inside the Rev. 4.3, 01/2017 set
//     Date: 04/2015 on the cited page; set date 01/2017
//     Section: 7.2 Core modules, Table 7-1
//     Page: 195
//     PDF Page: 251
//     Main Core_0 and Main Core_1 use an e200z710n3. Checker
//     Core_0s uses an e200z709 in lock step with Main Core_0.
//     Peripheral Core_2 employs an e200z425Bn3. The page does not
//     name a silicon revision. The cited page names NXP as the
//     publisher.
//
// Applicability:
//   Chip: MPC5777M
//   Silicon: unavailable
//   Core: e200z710n3 and e200z425Bn3
//   Restrictions: The check lines are unchanged. The note does
//   not list the e200z709 checker.
//
// Errata:
//   UNAVAILABLE. No MPC5777M mask-set errata file was opened for
//   this comment.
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
//
// RUN: not %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=mpc5777m \
// RUN:   2>&1 | FileCheck %s --check-prefix=M5777
// M5777: error: CPU 'mpc5777m' is ambiguous
// M5777: note: microcontroller 'mpc5777m' contains multiple programmable CPU architectures
// M5777: note: supported production cores: e200z710n3 (application), e200z425Bn3

// This driver test rejects e200z720n3, and the diagnostic says
// preproduction MPC5777M revision 1.0 is out of scope. AN4802 Table 2
// marks the MPC5777M revision 1 row with footnote 3, which says that
// revision is not intended for production, and Table 3 prints
// revision 1.0 Core 0/1 as e200z720n3. MPC5777MRM Appendix A records
// that the core name e200z720n3 was changed to e200z710n3, and these
// pages do not name a silicon mask.
// Verifies: SRS234
//
// Requirements:
//   SRS234.
//
// References:
//   NXP:
//     chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf
//     Document: MPC5777MRM
//     Revision: Rev. 4, 04/2015, inside the Rev. 4.3, 01/2017 set
//     Date: 04/2015 on the cited pages; set date 01/2017
//     Section: Appendix A.1 General changes; A.13
//     Calibration_and_Debug changes
//     Page: 4645, 4649
//     PDF Page: 4701, 4705
//     A.1 says the name e200z720n3 was added in a core debug
//     chapter. A.13 says that core name was changed to e200z710n3.
//     These pages do not say revision 1.0 and do not name a silicon
//     revision. The cited pages name NXP as the publisher.
//     cores/MPC57xx e200zx Core Differences [AN4802].pdf
//     Document: AN4802
//     Revision: Rev 0
//     Date: 10/2013
//     Section: 1.1 Table 2; 2.1 Table 3
//     Page: 2, 4
//     PDF Page: 2, 4
//     The MPC5777M revision cell on Table 2 extracts as 13, and
//     footnote 3 says this revision is not intended for production.
//     That row names e200z720n3. Table 3 prints revision 1.0 Core
//     0/1 as e200z720n3 and revision 2.0 Core 0/1 as e200z710n3.
//     Revision 1.0 in the table is not a silicon mask. The pages
//     name Freescale as the publisher. This is a core note beside
//     MPC5777MRM.
//
// Applicability:
//   Chip: MPC5777M
//   Silicon: unavailable
//   Core: e200z720n3
//   Restrictions: The check lines are unchanged. The lock-step
//   name e200z719 on the same AN4802 row is not this citation.
//
// Errata:
//   UNAVAILABLE. No MPC5777M mask-set errata file was opened for
//   this comment.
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
// RUN: not %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=e200z720n3 \
// RUN:   2>&1 | FileCheck %s --check-prefix=Z720
// RUN: not %clang -c --target=powerpc-unknown-eabi %s -mcpu=e200z720n3 -o %t.z720.o
// RUN: not test -f %t.z720.o
// Z720: error: CPU 'e200z720n3' is ambiguous
// Z720: preproduction MPC5777M revision 1.0
// Z720: out of scope

// This driver test accepts e200z425Bn3. MPC5777MRM section 7.2
// Table 7-1 says Peripheral Core_2 employs an e200z425Bn3 and is
// generally used to control I/O modules. AN4802 Table 2 lists that
// core on the MPC5777M revision 2 row, these pages do not name a
// silicon mask, and LSPAPURM was not opened for this comment.
// Verifies: SRS238
//
// Requirements:
//   SRS238.
//
// References:
//   NXP:
//     chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf
//     Document: MPC5777MRM
//     Revision: Rev. 4, 04/2015, inside the Rev. 4.3, 01/2017 set
//     Date: 04/2015 on the cited page; set date 01/2017
//     Section: 7.2 Core modules, Table 7-1
//     Page: 195
//     PDF Page: 251
//     Peripheral Core_2 employs an e200z425Bn3 and is generally
//     used to control various I/O modules. The page does not name
//     a silicon revision. The cited page names NXP as the
//     publisher.
//     cores/MPC57xx e200zx Core Differences [AN4802].pdf
//     Document: AN4802
//     Revision: Rev 0
//     Date: 10/2013
//     Section: 1.1 Table 2
//     Page: 2, 3
//     PDF Page: 2, 3
//     The MPC5777M revision 2 row lists e200z425Bn3 in the Core 2
//     column with footnote 4. Footnote 4 says that core is the
//     initial default boot core that executes code from the Boot
//     Assist Flash. Revision 2 in the table is not a silicon mask.
//     The pages name Freescale as the publisher. This is a core
//     note beside MPC5777MRM.
//
// Applicability:
//   Chip: MPC5777M
//   Silicon: unavailable
//   Core: e200z425Bn3
//   Restrictions: The check lines are unchanged.
//   instructions/LSPAPURM.pdf is in the collection and was not
//   opened, so it is not the authority for this sentence.
//
// Errata:
//   UNAVAILABLE. No MPC5777M mask-set errata file was opened for
//   this comment.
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
// RUN: %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=e200z425Bn3 \
// RUN:   2>&1 | FileCheck %s --check-prefix=Z425B
// Z425B: "-cc1"
// Z425B-SAME: "-target-cpu" "e200z425Bn3"

// This driver test rejects e200z709 as a lock-step checker and
// rejects e200z719 as out of scope. MPC5777MRM section 7.2 says
// Checker Core_0s uses an e200z709 in lock step with Main Core_0,
// and AN4802 says a lock-step core cannot be used as an independent
// core. Table 2 names e200z719 as the lock-step core on the
// MPC5777M revision 1 row, which footnote 3 says is not intended
// for production, and these pages do not name a silicon mask.
// Verifies: SRS234
//
// Requirements:
//   SRS234.
//
// References:
//   NXP:
//     chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf
//     Document: MPC5777MRM
//     Revision: Rev. 4, 04/2015, inside the Rev. 4.3, 01/2017 set
//     Date: 04/2015 on the cited page; set date 01/2017
//     Section: 7.2 Core modules, Table 7-1
//     Page: 195
//     PDF Page: 251
//     Checker Core_0s uses an e200z709, a true subset of the
//     e200z710n3, in lock step with Main Core_0. The page does not
//     name e200z719 and does not name a silicon revision. The
//     cited page names NXP as the publisher.
//     cores/MPC57xx e200zx Core Differences [AN4802].pdf
//     Document: AN4802
//     Revision: Rev 0
//     Date: 10/2013
//     Section: 1.1 Table 2
//     Page: 2
//     PDF Page: 2
//     The prose says a lock-step core cannot be used as an
//     independent core. The MPC5777M revision 2 row names Core 0
//     (e200z709). The revision 1 row names Core 0 (e200z719), and
//     footnote 3 says that revision is not intended for production.
//     The page names Freescale as the publisher. This is a core
//     note beside MPC5777MRM.
//
// Applicability:
//   Chip: MPC5777M
//   Silicon: unavailable
//   Core: e200z709 and e200z719
//   Restrictions: The check lines are unchanged. The cited
//   MPC5777MRM page prints e200z709, not a longer n3 spelling.
//
// Errata:
//   UNAVAILABLE. No MPC5777M mask-set errata file was opened for
//   this comment.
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
// RUN: not %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=e200z709 \
// RUN:   2>&1 | FileCheck %s --check-prefix=Z709
// Z709: error: CPU 'e200z709' is ambiguous
// Z709: lockstep checker
// RUN: not %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=e200z719 \
// RUN:   2>&1 | FileCheck %s --check-prefix=Z719
// Z719: error: CPU 'e200z719' is ambiguous
// Z719: out of scope

// This driver test rejects mpc5748g, and the note names e200z4204n3
// for Core 0/1 and e200z210n3 for Core 2. MPC5748GRM section 58.1
// says this device uses two e200z4204n3 cores and one e200z210n3
// core. AN4802 Table 2 lists those cores in the Core 0, Core 1, and
// Core 2 columns, and neither page names a silicon mask.
// Verifies: SRS207
// Verifies: IRS054
//
// Requirements:
//   SRS207, IRS054.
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
//     core. The page does not name a silicon revision. The cited
//     page names NXP as the publisher.
//     cores/MPC57xx e200zx Core Differences [AN4802].pdf
//     Document: AN4802
//     Revision: Rev 0
//     Date: 10/2013
//     Section: 1.1 Table 2
//     Page: 2
//     PDF Page: 2
//     The MPC5748G revision 1 row lists e200z4204n3, e200z4204n3,
//     and e200z210n3. Footnote 4 on the Core 0 cell says that core
//     is the initial default boot core. The row has no lock-step
//     core. Revision 1 is not a silicon mask. The page names
//     Freescale as the publisher. This is a core note beside
//     MPC5748GRM.
//
// Applicability:
//   Chip: MPC5748G
//   Silicon: unavailable
//   Core: e200z4204n3 and e200z210n3
//   Restrictions: The check lines are unchanged.
//
// Errata:
//   UNAVAILABLE. No MPC5748G mask-set errata file was opened for
//   this comment.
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
//
// RUN: not %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=mpc5748g \
// RUN:   2>&1 | FileCheck %s --check-prefix=G5748
// G5748: error: CPU 'mpc5748g' is ambiguous
// G5748: note: microcontroller 'mpc5748g' contains multiple programmable CPU architectures
// G5748: note: supported variants: e200z4204n3 (Core 0/1), e200z210n3 (Core 2)

// This driver test rejects mpc5746c, and the note names e200z4204n3
// and e200z210n3. MPC5746CRM section 61.1 says this device uses one
// e200z4204n3 core and one e200z210n3 core. Table 2-1 prints the main
// core as e200z420n3, and neither page names a silicon mask.
//
// Requirements:
//   MISSING - Derived device-specific requirement requires formal
//   allocation.
//
// References:
//   NXP:
//     chips/MPC5746C Reference Manual [MPC5746CRM].pdf
//     Document: MPC5746CRM
//     Revision: Rev. 6.1
//     Date: 01/2019
//     Section: 61.1 Overview of the e200z210n3 and e200z4204n3
//     cores; Table 2-1 Processor cores
//     Page: 2411, 103
//     PDF Page: 2411, 103
//     Section 61.1 says this device uses one e200z4204n3 core and
//     one e200z210n3 core. Table 2-1 lists Main Core 0 as e200z420n3
//     and the peripheral core as e200z210n3. These pages do not name
//     a silicon revision. The cited pages name NXP as the publisher.
//     The cover says the manual supports MPC5746C.
//
// Applicability:
//   Chip: MPC5746C
//   Silicon: unavailable
//   Core: e200z4204n3 and e200z210n3
//   Restrictions: The check lines are unchanged. Table 2-1 prints
//   the shorter token e200z420n3.
//
// Errata:
//   UNAVAILABLE. No MPC5746C mask-set errata file was opened for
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
//
// RUN: not %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=mpc5746c \
// RUN:   2>&1 | FileCheck %s --check-prefix=C5746
// C5746: error: CPU 'mpc5746c' is ambiguous
// C5746: note: microcontroller 'mpc5746c' contains multiple programmable CPU architectures
// C5746: note: supported variants: e200z4204n3, e200z210n3

// This driver test accepts e200z446n3. The e200z4RM Rev. 0 cover
// supports that core and names no microcontroller. The cover is the
// authority for this core name, and it does not name a silicon
// revision.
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
//     Section: cover
//     Page: 1
//     PDF Page: 1
//     The cover supports e200z446n3 and names no microcontroller.
//     This is the core manual for that sentence, not a chip
//     substitute. The cover names Freescale as the publisher.
//     Legacy Freescale is recorded as NXP.
//
// Applicability:
//   Chip: unavailable
//   Silicon: unavailable
//   Core: e200z446n3
//   Restrictions: The check lines are unchanged. No chip manual
//   names this core on the cited cover.
//
// Errata:
//   N/A. The cited cover names no microcontroller, so no mask-set
//   errata was in scope for this comment.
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
// RUN: %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=e200z446n3 \
// RUN:   2>&1 | FileCheck %s --check-prefix=EXACT
// EXACT: "-target-cpu" "e200z446n3"
