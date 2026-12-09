// Silicon aliases that name one instruction set rewrite to that core.

// RUN: %clang -### -c --target=powerpc-unknown-eabi -mcpu=e200z0h %s 2>&1 \
// RUN:   | FileCheck %s --check-prefix=Z0H
// Table 2-1 prints e200z0h for the MPC5607B. This page names
// Freescale Semiconductor and Rev. 7.1. The RUN line stays as written.
//
// Requirements:
//   MISSING - Derived device-specific requirement requires formal
//   allocation.
//
// References:
//   Freescale Semiconductor:
//     chips/MPC5607B Microcontroller Reference Manual [MPC5607BRM].pdf
//     Document: MPC5607B Microcontroller Reference Manual
//     Revision: Rev. 7.1
//     Date: not printed on this page
//     Section: 2.2 MPC5607B device comparison, Table 2-1
//     Page: 33
//     PDF Page: 44
//     The CPU row is e200z0h. The same page says the host core
//     only implements the VLE APU.
//
// Applicability:
//   Chip: MPC5607B
//   Silicon: unavailable
//   Core: e200z0h
//   Restrictions: The RUN line stays as written.
//
// Errata:
//   UNAVAILABLE. No mask-set errata file was opened.
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The RUN line was not changed. This commit did not run a test.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Device-to-core configuration traceability.
//   Review: AI-assisted reference check only. Independent human
//   review is outstanding.
// RUN: %clang -### -c --target=powerpc-unknown-eabi -mcpu=mpc5607b %s 2>&1 \
// RUN:   | FileCheck %s --check-prefix=Z0H
// Table 5 prints e200z0h on the SPC560B50 columns. The cover
// prints www.st.com, DocID14629 Rev 9, and July 2015. The RUN
// line stays as written.
//
// Requirements:
//   MISSING - Derived device-specific requirement requires formal
//   allocation.
//
// References:
//   STMicroelectronics:
//     chips/SPC560B40x SPC560B50x SPC560C40x SPC560C50x Reference Manual [RM0017].pdf
//     Document: RM0017
//     Revision: DocID14629 Rev 9
//     Date: July 2015
//     Section: Table 5, SPC560Bx and SPC560Cx device comparison
//     Page: not printed in the extracted table page
//     PDF Page: 47
//     The CPU row is e200z0h, and the columns include
//     SPC560B50L1, SPC560B50L3, SPC560B50L5, and SPC560B50B2.
//     The cover, PDF page 1, prints www.st.com.
//
// Applicability:
//   Chip: SPC560B50
//   Silicon: unavailable
//   Core: e200z0h
//   Restrictions: The RUN line stays as written.
//
// Errata:
//   UNAVAILABLE. No mask-set errata file was opened.
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The RUN line was not changed. This commit did not run a test.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Device-to-core configuration traceability.
//   Review: AI-assisted reference check only. Independent human
//   review is outstanding.
// RUN: %clang -### -c --target=powerpc-unknown-eabi -mcpu=spc560b50 %s 2>&1 \
// RUN:   | FileCheck %s --check-prefix=Z0H
// Table 1-1 prints a 32-bit e200z0h for the MPC5604P. This page
// names Freescale Semiconductor and Rev. 6. The RUN line stays
// as written.
//
// Requirements:
//   MISSING - Derived device-specific requirement requires formal
//   allocation.
//
// References:
//   Freescale Semiconductor:
//     chips/MPC5604P Microcontroller Reference Manual [MPC560XPRM].pdf
//     Document: MPC5604P Microcontroller Reference Manual
//     Revision: Rev. 6
//     Date: not printed on this page
//     Section: 1.3 Features, Table 1-1
//     Page: 23
//     PDF Page: 25
//     The processor-core row is 32-bit e200z0h, and the
//     instruction set is VLE. Section 1.1 on PDF page 23,
//     printed page 21, calls the core the Harvard-bus e200z0.
//
// Applicability:
//   Chip: MPC5604P
//   Silicon: unavailable
//   Core: e200z0h
//   Restrictions: The RUN line stays as written.
//
// Errata:
//   UNAVAILABLE. No mask-set errata file was opened.
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The RUN line was not changed. This commit did not run a test.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Device-to-core configuration traceability.
//   Review: AI-assisted reference check only. Independent human
//   review is outstanding.
// RUN: %clang -### -c --target=powerpc-unknown-eabi -mcpu=mpc5604p %s 2>&1 \
// RUN:   | FileCheck %s --check-prefix=Z0H
// Z0H: "-target-cpu" "e200z0h"
// Z0H: "-mfloat-abi" "soft"

// RUN: %clang -### -c --target=powerpc-unknown-eabi -mcpu=e200z0 %s 2>&1 \
// RUN:   | FileCheck %s --check-prefix=Z0
// Z0: "-target-cpu" "e200z0"
// Z0: "-mfloat-abi" "soft"

// RUN: %clang -E -dM --target=powerpc-unknown-eabi -mcpu=e200z0h %s \
// RUN:   | FileCheck %s --check-prefix=Z0MACRO
// Z0MACRO: #define __PPCE200Z0__ 1
// Z0MACRO: #define __VLE__ 1

// RUN: %clang -### -c --target=powerpc-unknown-eabi -mcpu=e200z4256n3 %s 2>&1 \
// RUN:   | FileCheck %s --check-prefix=Z4256
// The data sheet lists SPC58NH92 orderables. RM0452 section
// 2.1.2 names an e200z4256n3 on a page that says SPC58xHx.
// The RUN line stays as written.
//
// Requirements:
//   MISSING - Derived device-specific requirement requires formal
//   allocation.
//
// References:
//   STMicroelectronics:
//     chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf
//     Document: DS12304
//     Revision: Rev 5
//     Date: June 2021
//     Section: ordering table
//     Page: 2
//     PDF Page: 2
//     The table lists SPC58NH92E5, SPC58NH92E7, SPC58NH92C3,
//     and SPC58NH92C5. The cover prints www.st.com.
//   STMicroelectronics:
//     chips/SPC58 H Line Reference Manual [RM0452].pdf
//     Document: RM0452
//     Revision: Rev 4
//     Date: not printed on this page
//     Section: 2.1.2 Core features
//     Page: 58
//     PDF Page: 58
//     The processing shell consists of dual e200z4256n3 CPUs.
//     The page names SPC58xHx, not SPC58NH92.
//
// Applicability:
//   Chip: SPC58NH92 on the data sheet; SPC58xHx on the manual page
//   Silicon: unavailable
//   Core: e200z4256n3 on the manual page
//   Restrictions: The RUN line stays as written.
//
// Errata:
//   UNAVAILABLE. No mask-set errata file was opened.
//
// Reference Assessment:
//   SINGLE_PARTIAL
//
// Verification:
//   The RUN line was not changed. This commit did not run a test.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Device-to-core configuration traceability.
//   Review: AI-assisted reference check only. Independent human
//   review is outstanding.
// RUN: %clang -### -c --target=powerpc-unknown-eabi -mcpu=spc58nh92 %s 2>&1 \
// RUN:   | FileCheck %s --check-prefix=Z4256
// Z4256: "-target-cpu" "e200z4256n3"

// RUN: %clang -### -c --target=powerpc-unknown-eabi -mcpu=e200z448n3 %s 2>&1 \
// RUN:   | FileCheck %s --check-prefix=Z448
// Section 1.4.2 says the SPC564A80xx devices have an e200z448n3
// core. The cover prints www.st.com and Doc ID 15177 Rev 8.
// The RUN line stays as written.
//
// Requirements:
//   MISSING - Derived device-specific requirement requires formal
//   allocation.
//
// References:
//   STMicroelectronics:
//     chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf
//     Document: RM0029
//     Revision: Doc ID 15177 Rev 8
//     Date: September 2013
//     Section: 1.4.2 e200z4 core
//     Page: 74
//     PDF Page: 74
//     SPC564A74xx and SPC564A80xx devices have a high
//     performance e200z448n3 core. The cover prints www.st.com.
//
// Applicability:
//   Chip: SPC564A80
//   Silicon: unavailable
//   Core: e200z448n3
//   Restrictions: The RUN line stays as written.
//
// Errata:
//   UNAVAILABLE. No mask-set errata file was opened.
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The RUN line was not changed. This commit did not run a test.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Device-to-core configuration traceability.
//   Review: AI-assisted reference check only. Independent human
//   review is outstanding.
// RUN: %clang -### -c --target=powerpc-unknown-eabi -mcpu=spc564a80 %s 2>&1 \
// RUN:   | FileCheck %s --check-prefix=Z448
// Section 1.4.2 says MPC5644A devices have an e200z448n3 core.
// This page names Freescale Semiconductor and Rev. 6. The RUN
// line stays as written.
//
// Requirements:
//   MISSING - Derived device-specific requirement requires formal
//   allocation.
//
// References:
//   Freescale Semiconductor:
//     chips/MPC5644A Microcontroller Reference Manual [MPC5644ARM].pdf
//     Document: MPC5644A Microcontroller Reference Manual
//     Revision: Rev. 6
//     Date: not printed on this page
//     Section: 1.4.2 e200z4 core
//     Page: 33
//     PDF Page: 33
//     MPC5644A devices have a high performance e200z448n3
//     core processor.
//
// Applicability:
//   Chip: MPC5644A
//   Silicon: unavailable
//   Core: e200z448n3
//   Restrictions: The RUN line stays as written.
//
// Errata:
//   UNAVAILABLE. No mask-set errata file was opened.
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The RUN line was not changed. This commit did not run a test.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Device-to-core configuration traceability.
//   Review: AI-assisted reference check only. Independent human
//   review is outstanding.
// RUN: %clang -### -c --target=powerpc-unknown-eabi -mcpu=mpc5644a %s 2>&1 \
// RUN:   | FileCheck %s --check-prefix=Z448
// Z448: "-target-cpu" "e200z448n3"

// RUN: %clang -### -c --target=powerpc-unknown-eabi -mcpu=e200z448n3 -mvle %s \
// RUN:   2>&1 | FileCheck %s --check-prefix=Z448VLE
// Z448VLE: "-target-cpu" "e200z448n3"
// Z448VLE: "-target-feature" "+vle"

// Table 1-1 prints e200z6 for the MPC5553 column, and section
// 1.5.1 says the MPC5553 uses the e200z6 core. This page names
// Freescale Semiconductor. The RUN line stays as written.
//
// Requirements:
//   MISSING - Derived device-specific requirement requires formal
//   allocation.
//
// References:
//   Freescale Semiconductor:
//     chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf
//     Document: MPC5553/MPC5554 Microcontroller Reference Manual
//     Revision: Rev. 5
//     Date: not printed on this page
//     Section: 1.4 Table 1-1, and 1.5.1 e200z6 Core Overview
//     Page: 1-12 and 1-13
//     PDF Page: 33 and 34
//     The MPC5553 column is e200z6. Section 1.5.1 says the
//     MPC5553 and MPC5554 use the e200z6 core. Table 1-1
//     prints Variable Length Instruction Support No for MPC5553.
//
// Applicability:
//   Chip: MPC5553
//   Silicon: unavailable
//   Core: e200z6
//   Restrictions: The RUN line stays as written.
//
// Errata:
//   UNAVAILABLE. No mask-set errata file was opened.
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The RUN line was not changed. This commit did not run a test.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Device-to-core configuration traceability.
//   Review: AI-assisted reference check only. Independent human
//   review is outstanding.
// RUN: %clang -### -c --target=powerpc-unknown-eabi -mcpu=mpc5553 %s 2>&1 \
// RUN:   | FileCheck %s --check-prefix=Z6
// Table 1-1 prints e200z6 for the MPC5554 column, and section
// 1.5.1 says the MPC5554 uses the e200z6 core. This page names
// Freescale Semiconductor. The RUN line stays as written.
//
// Requirements:
//   MISSING - Derived device-specific requirement requires formal
//   allocation.
//
// References:
//   Freescale Semiconductor:
//     chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf
//     Document: MPC5553/MPC5554 Microcontroller Reference Manual
//     Revision: Rev. 5
//     Date: not printed on this page
//     Section: 1.4 Table 1-1, and 1.5.1 e200z6 Core Overview
//     Page: 1-12 and 1-13
//     PDF Page: 33 and 34
//     The MPC5554 column is e200z6. Section 1.5.1 says the
//     MPC5553 and MPC5554 use the e200z6 core. Table 1-1
//     prints Variable Length Instruction Support No for MPC5554.
//
// Applicability:
//   Chip: MPC5554
//   Silicon: unavailable
//   Core: e200z6
//   Restrictions: The RUN line stays as written.
//
// Errata:
//   UNAVAILABLE. No mask-set errata file was opened.
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The RUN line was not changed. This commit did not run a test.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Device-to-core configuration traceability.
//   Review: AI-assisted reference check only. Independent human
//   review is outstanding.
// RUN: %clang -### -c --target=powerpc-unknown-eabi -mcpu=mpc5554 %s 2>&1 \
// RUN:   | FileCheck %s --check-prefix=Z6
// Z6: "-target-cpu" "e200z6"

// The core table prints e200z759n3 for Core0 and Core1. This
// page names NXP Semiconductors and Rev. 8, 11/2016. The RUN
// line stays as written.
//
// Requirements:
//   MISSING - Derived device-specific requirement requires formal
//   allocation.
//
// References:
//   NXP:
//     chips/MPC5777C Reference Manual [MPC5777CRM].pdf
//     Document: MPC5777C Reference Manual
//     Revision: Rev. 8
//     Date: 11/2016
//     Section: e200z7 Core Complex Overview
//     Page: 169
//     PDF Page: 187
//     Core0 and Core1 are e200z759n3. The checker core on the
//     same table is e200z758.
//
// Applicability:
//   Chip: MPC5777C
//   Silicon: unavailable
//   Core: e200z759n3
//   Restrictions: The RUN line stays as written.
//
// Errata:
//   UNAVAILABLE. No mask-set errata file was opened.
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The RUN line was not changed. This commit did not run a test.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Device-to-core configuration traceability.
//   Review: AI-assisted reference check only. Independent human
//   review is outstanding.
// RUN: %clang -### -c --target=powerpc-unknown-eabi -mcpu=mpc5777c %s 2>&1 \
// RUN:   | FileCheck %s --check-prefix=Z759
// Z759: "-target-cpu" "e200z759n3"

// Section 1.2.2 names the e200z3 core processor. This page names
// Freescale Semiconductor and Rev. 2. The RUN line stays as written.
//
// Requirements:
//   MISSING - Derived device-specific requirement requires formal
//   allocation.
//
// References:
//   Freescale Semiconductor:
//     chips/MPC5534 Microcontroller Reference Manual [MPC5534RM].pdf
//     Document: MPC5534 Microcontroller Reference Manual
//     Revision: Rev. 2
//     Date: not printed on this page
//     Section: 1.2.2 e200z3 Core Processor
//     Page: 1-6
//     PDF Page: 59
//     The section heading is e200z3 Core Processor.
//
// Applicability:
//   Chip: MPC5534
//   Silicon: unavailable
//   Core: e200z3
//   Restrictions: The RUN line stays as written.
//
// Errata:
//   UNAVAILABLE. No mask-set errata file was opened.
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The RUN line was not changed. This commit did not run a test.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Device-to-core configuration traceability.
//   Review: AI-assisted reference check only. Independent human
//   review is outstanding.
// RUN: %clang -### -c --target=powerpc-unknown-eabi -mcpu=mpc5534 %s 2>&1 \
// RUN:   | FileCheck %s --check-prefix=Z3
// Z3: "-target-cpu" "e200z3"

// The features list prints an e200z6 core and VLE enhancements.
// It does not print the spelling e200z6vle. The RUN line stays
// as written.
//
// Requirements:
//   MISSING - Derived device-specific requirement requires formal
//   allocation.
//
// References:
//   Freescale Semiconductor:
//     chips/MPC5565 Microcontroller Reference Manual [MPC5565RM].pdf
//     Document: MPC5565 Microcontroller Reference Manual
//     Revision: Rev. 1.0
//     Date: not printed on this page
//     Section: features list
//     Page: 1-3
//     PDF Page: 38
//     High-performance e200z6 core processor. Freescale
//     Variable Length Encoding (VLE) enhancements.
//
// Applicability:
//   Chip: MPC5565
//   Silicon: unavailable
//   Core: e200z6 with VLE. The check expects e200z6vle.
//   Restrictions: The RUN line stays as written.
//
// Errata:
//   UNAVAILABLE. No mask-set errata file was opened.
//
// Reference Assessment:
//   SINGLE_PARTIAL
//
// Verification:
//   The RUN line was not changed. This commit did not run a test.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Device-to-core configuration traceability.
//   Review: AI-assisted reference check only. Independent human
//   review is outstanding.
// RUN: %clang -### -c --target=powerpc-unknown-eabi -mcpu=mpc5565 %s 2>&1 \
// RUN:   | FileCheck %s --check-prefix=Z6VLE
// Table 1-1 prints e200z6 and VLE Y for the MPC5566 column.
// It does not print the spelling e200z6vle. The RUN line stays
// as written.
//
// Requirements:
//   MISSING - Derived device-specific requirement requires formal
//   allocation.
//
// References:
//   Freescale Semiconductor:
//     chips/MPC5566 Microcontroller Reference Manual [MPC5566RM].pdf
//     Document: MPC5566 Microcontroller Reference Manual
//     Revision: Rev. 2
//     Date: not printed on this page
//     Section: 1.4 Table 1-1, MPC5554 and MPC5566 Comparison
//     Page: 1-11
//     PDF Page: 68
//     The MPC5566 column is PowerPC core e200z6 and Variable
//     Length Encoding (VLE) Y.
//
// Applicability:
//   Chip: MPC5566
//   Silicon: unavailable
//   Core: e200z6 with VLE. The check expects e200z6vle.
//   Restrictions: The RUN line stays as written.
//
// Errata:
//   UNAVAILABLE. No mask-set errata file was opened.
//
// Reference Assessment:
//   SINGLE_PARTIAL
//
// Verification:
//   The RUN line was not changed. This commit did not run a test.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Device-to-core configuration traceability.
//   Review: AI-assisted reference check only. Independent human
//   review is outstanding.
// RUN: %clang -### -c --target=powerpc-unknown-eabi -mcpu=mpc5566 %s 2>&1 \
// RUN:   | FileCheck %s --check-prefix=Z6VLE
// Z6VLE: "-target-cpu" "e200z6vle"

// The overview calls the core an e200z7. A later note names
// the e200z760n3 reference manual. The RUN line stays as written.
//
// Requirements:
//   MISSING - Derived device-specific requirement requires formal
//   allocation.
//
// References:
//   Freescale Semiconductor:
//     chips/MPC5674F Microcontroller Reference Manual Rev 7 [MPC5674FRM].pdf
//     Document: MPC5674F Microcontroller Reference Manual
//     Revision: Rev. 7
//     Date: not printed on the overview page
//     Section: device overview, and the IPROT note
//     Page: 1-1 and 12-16
//     PDF Page: 48 and 413
//     The e200z7 core of the MPC5674F. The IPROT note says
//     protection is described in the e200z760n3 reference manual.
//
// Applicability:
//   Chip: MPC5674F
//   Silicon: unavailable
//   Core: e200z7 on the overview. The check expects e200z760.
//   Restrictions: The RUN line stays as written.
//
// Errata:
//   UNAVAILABLE. No mask-set errata file was opened.
//
// Reference Assessment:
//   SINGLE_PARTIAL
//
// Verification:
//   The RUN line was not changed. This commit did not run a test.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Device-to-core configuration traceability.
//   Review: AI-assisted reference check only. Independent human
//   review is outstanding.
// RUN: %clang -### -c --target=powerpc-unknown-eabi -mcpu=mpc5674f %s 2>&1 \
// RUN:   | FileCheck %s --check-prefix=Z760
// The opened pages call the host cores e200z7. A text search
// of this manual found no e200z760. The RUN line stays as written.
//
// Requirements:
//   MISSING - Derived device-specific requirement requires formal
//   allocation.
//
// References:
//   Freescale Semiconductor:
//     chips/MPC5676R Microcontroller Reference Manual [MPC5676RRM].pdf
//     Document: MPC5676R Microcontroller Reference Manual
//     Revision: Rev 5
//     Date: not printed on these pages
//     Section: device overview and feature list
//     Page: 1-1 and 1-5
//     PDF Page: 23 and 27
//     The two e200z7 host processor cores of the MPC5676R.
//     The feature list repeats two e200z7 CPU core complexes.
//
// Applicability:
//   Chip: MPC5676R
//   Silicon: unavailable
//   Core: e200z7 on these pages. The check expects e200z760.
//   Restrictions: The RUN line stays as written.
//
// Errata:
//   UNAVAILABLE. No mask-set errata file was opened.
//
// Reference Assessment:
//   SINGLE_PARTIAL
//
// Verification:
//   The RUN line was not changed. This commit did not run a test.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Device-to-core configuration traceability.
//   Review: AI-assisted reference check only. Independent human
//   review is outstanding.
// RUN: %clang -### -c --target=powerpc-unknown-eabi -mcpu=mpc5676r %s 2>&1 \
// RUN:   | FileCheck %s --check-prefix=Z760
// Z760: "-target-cpu" "e200z760"

// Section 2.4 prints a high-performance e200z4d dual core. The
// cover names the SPC56EL60 family and prints www.st.com.
// The RUN line stays as written.
//
// Requirements:
//   MISSING - Derived device-specific requirement requires formal
//   allocation.
//
// References:
//   STMicroelectronics:
//     chips/SPC56EL60 Reference Manual [RM0032].pdf
//     Document: RM0032
//     Revision: DocID15265 Rev 13
//     Date: February 2014
//     Section: 2.4 Feature summary
//     Page: 69
//     PDF Page: 69
//     High-performance e200z4d dual core. The cover, PDF page 1,
//     is titled SPC56EL60 32-bit MCU family and prints www.st.com.
//
// Applicability:
//   Chip: SPC56EL60
//   Silicon: unavailable
//   Core: e200z4d
//   Restrictions: The RUN line stays as written.
//
// Errata:
//   UNAVAILABLE. No mask-set errata file was opened.
//
// Reference Assessment:
//   SINGLE_VERIFIED
//
// Verification:
//   The RUN line was not changed. This commit did not run a test.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Device-to-core configuration traceability.
//   Review: AI-assisted reference check only. Independent human
//   review is outstanding.
// RUN: %clang -### -c --target=powerpc-unknown-eabi -mcpu=spc56el60 %s 2>&1 \
// RUN:   | FileCheck %s --check-prefix=Z4D
// RUN: %clang -### -c --target=powerpc-unknown-eabi -mcpu=e200z4d %s 2>&1 \
// RUN:   | FileCheck %s --check-prefix=Z4D
// Z4D: "-target-cpu" "e200z4d"
