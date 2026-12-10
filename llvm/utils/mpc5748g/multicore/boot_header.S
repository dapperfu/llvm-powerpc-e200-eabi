/* Records the e200 behavior covered by boot header.
 * [Req: IRS060]
 */
/* Table 57-3 searches 00FA_0000h, and Table 57-4 puts the
 * CPU reset vectors at offsets 04h, 10h, and 14h. Table 57-5
 * prints 005Ah and three CPU enable bits, not 0x005A000B.
 * Table 57-7 calls CPU0 an e200z420, and section 58.1 does
 * not number Core 0.
 *
 * Requirements:
 *   MISSING - Derived device-specific requirement requires formal
 *   allocation.
 *
 * References:
 *   NXP:
 *     chips/MPC5748G Reference Manual [MPC5748GRM].pdf
 *     Document: MPC5748G Reference Manual
 *     Revision: Rev. 7.1
 *     Date: 01/2019
 *     Section: Table 57-3 Locations of boot headers
 *     Page: 2840
 *     PDF Page: 2840
 *     Search order 9 is a 16 KB code flash block at
 *     00FA_0000h.
 *     chips/MPC5748G Reference Manual [MPC5748GRM].pdf
 *     Document: MPC5748G Reference Manual
 *     Revision: Rev. 7.1
 *     Date: 01/2019
 *     Section: Table 57-4 Boot header structure
 *     Page: 2841
 *     PDF Page: 2841
 *     Offset 04h is the CPU2 reset vector, 10h is CPU0, and
 *     14h is CPU1.
 *     chips/MPC5748G Reference Manual [MPC5748GRM].pdf
 *     Document: MPC5748G Reference Manual
 *     Revision: Rev. 7.1
 *     Date: 01/2019
 *     Section: Table 57-5 Boot header configuration
 *     Page: 2841
 *     PDF Page: 2841
 *     The first halfword is 005Ah. Bits 28, 30, and 31 are
 *     CPU1, CPU0, and CPU2. The page does not print
 *     0x005A000B.
 *     chips/MPC5748G Reference Manual [MPC5748GRM].pdf
 *     Document: MPC5748G Reference Manual
 *     Revision: Rev. 7.1
 *     Date: 01/2019
 *     Section: Table 57-7 MPC5748G core to BAF CPUn relationships
 *     Page: 2842
 *     PDF Page: 2842
 *     CPU0 is e200z420 (Z4a), CPU1 is e200z420 (Z4b), and
 *     CPU2 is e200z210 (Z2).
 *     chips/MPC5748G Reference Manual [MPC5748GRM].pdf
 *     Document: MPC5748G Reference Manual
 *     Revision: Rev. 7.1
 *     Date: 01/2019
 *     Section: 58.1 Overview of the e200z210n3 and e200z4204n3 cores
 *     Page: 2867
 *     PDF Page: 2867
 *     Two e200z4204n3 cores and one e200z210n3 core. The page
 *     does not number Core 0.
 *
 * Applicability:
 *   Chip: MPC5748G
 *   Silicon: unavailable
 *   Core: Table 57-7 names CPU0 as e200z420 (Z4a).
 *   Restrictions: No instruction or constant was changed.
 *
 * Errata:
 *   UNAVAILABLE. No mask-set errata file was opened.
 *
 * Reference Assessment:
 *   SINGLE_PARTIAL
 *
 * Verification:
 *   No instruction or constant was changed. This commit did
 *   not run a test.
 *
 * Functional Safety:
 *   Objective: ASIL-D / SIL 4 tool qualification support.
 *   Evidence: Device-to-core configuration traceability.
 *   Review: AI-assisted reference check only. Independent human
 *   review is outstanding.
 */

	.section .rchw, "a", @progbits
	.globl RCHW1
RCHW1:
/* RCHW1 is 0x005A000B. Table 57-5 prints 005Ah in the
 * first halfword and CPU1, CPU0, and CPU2 at bits 28, 30,
 * and 31. The page does not print 0x005A000B. The word was
 * not changed.
 *
 * Requirements:
 *   MISSING - Derived device-specific requirement requires formal
 *   allocation.
 *
 * References:
 *   NXP:
 *     chips/MPC5748G Reference Manual [MPC5748GRM].pdf
 *     Document: MPC5748G Reference Manual
 *     Revision: Rev. 7.1
 *     Date: 01/2019
 *     Section: Table 57-5 Boot header configuration
 *     Page: 2841
 *     PDF Page: 2841
 *     Offset 00h begins with 005Ah. Bits 16 through 27 and
 *     bit 29 are shown as 0. Bit 28 is CPU1, bit 30 is CPU0,
 *     and bit 31 is CPU2.
 *
 * Applicability:
 *   Chip: MPC5748G
 *   Silicon: unavailable
 *   Core: The configuration field names CPU0, CPU1, and CPU2.
 *   Restrictions: The word stays 0x005A000B.
 *
 * Errata:
 *   UNAVAILABLE. No mask-set errata file was opened.
 *
 * Reference Assessment:
 *   SINGLE_PARTIAL
 *
 * Verification:
 *   The word was not changed. This commit did not run a test.
 *
 * Functional Safety:
 *   Objective: ASIL-D / SIL 4 tool qualification support.
 *   Evidence: Device-to-core configuration traceability.
 *   Review: AI-assisted reference check only. Independent human
 *   review is outstanding.
 */
	.long 0x005A000B

	.section .cpu2_reset, "a", @progbits
/* This word is the CPU2 reset vector. Table 57-4 puts that
 * vector at offset 04h and does not name core2_entry. The
 * word was not changed.
 *
 * Requirements:
 *   MISSING - Derived device-specific requirement requires formal
 *   allocation.
 *
 * References:
 *   NXP:
 *     chips/MPC5748G Reference Manual [MPC5748GRM].pdf
 *     Document: MPC5748G Reference Manual
 *     Revision: Rev. 7.1
 *     Date: 01/2019
 *     Section: Table 57-4 Boot header structure
 *     Page: 2841
 *     PDF Page: 2841
 *     Offset 04h is the CPU2 reset vector.
 *     chips/MPC5748G Reference Manual [MPC5748GRM].pdf
 *     Document: MPC5748G Reference Manual
 *     Revision: Rev. 7.1
 *     Date: 01/2019
 *     Section: Table 57-7 MPC5748G core to BAF CPUn relationships
 *     Page: 2842
 *     PDF Page: 2842
 *     CPU2 is e200z210 (Z2).
 *
 * Applicability:
 *   Chip: MPC5748G
 *   Silicon: unavailable
 *   Core: Table 57-7 names CPU2 as e200z210 (Z2).
 *   Restrictions: The stored symbol stays core2_entry.
 *
 * Errata:
 *   UNAVAILABLE. No mask-set errata file was opened.
 *
 * Reference Assessment:
 *   SINGLE_PARTIAL
 *
 * Verification:
 *   The word was not changed. This commit did not run a test.
 *
 * Functional Safety:
 *   Objective: ASIL-D / SIL 4 tool qualification support.
 *   Evidence: Device-to-core configuration traceability.
 *   Review: AI-assisted reference check only. Independent human
 *   review is outstanding.
 */
	.long core2_entry

	.section .cpu0_reset, "a", @progbits
/* This word is the CPU0 reset vector. Table 57-4 puts that
 * vector at offset 10h and does not name core0_entry. The
 * word was not changed.
 *
 * Requirements:
 *   MISSING - Derived device-specific requirement requires formal
 *   allocation.
 *
 * References:
 *   NXP:
 *     chips/MPC5748G Reference Manual [MPC5748GRM].pdf
 *     Document: MPC5748G Reference Manual
 *     Revision: Rev. 7.1
 *     Date: 01/2019
 *     Section: Table 57-4 Boot header structure
 *     Page: 2841
 *     PDF Page: 2841
 *     Offset 10h is the CPU0 reset vector.
 *     chips/MPC5748G Reference Manual [MPC5748GRM].pdf
 *     Document: MPC5748G Reference Manual
 *     Revision: Rev. 7.1
 *     Date: 01/2019
 *     Section: Table 57-7 MPC5748G core to BAF CPUn relationships
 *     Page: 2842
 *     PDF Page: 2842
 *     CPU0 is e200z420 (Z4a).
 *
 * Applicability:
 *   Chip: MPC5748G
 *   Silicon: unavailable
 *   Core: Table 57-7 names CPU0 as e200z420 (Z4a).
 *   Restrictions: The stored symbol stays core0_entry.
 *
 * Errata:
 *   UNAVAILABLE. No mask-set errata file was opened.
 *
 * Reference Assessment:
 *   SINGLE_PARTIAL
 *
 * Verification:
 *   The word was not changed. This commit did not run a test.
 *
 * Functional Safety:
 *   Objective: ASIL-D / SIL 4 tool qualification support.
 *   Evidence: Device-to-core configuration traceability.
 *   Review: AI-assisted reference check only. Independent human
 *   review is outstanding.
 */
	.long core0_entry

	.section .cpu1_reset, "a", @progbits
/* This word is the CPU1 reset vector. Table 57-4 puts that
 * vector at offset 14h and does not name core1_entry. The
 * word was not changed.
 *
 * Requirements:
 *   MISSING - Derived device-specific requirement requires formal
 *   allocation.
 *
 * References:
 *   NXP:
 *     chips/MPC5748G Reference Manual [MPC5748GRM].pdf
 *     Document: MPC5748G Reference Manual
 *     Revision: Rev. 7.1
 *     Date: 01/2019
 *     Section: Table 57-4 Boot header structure
 *     Page: 2841
 *     PDF Page: 2841
 *     Offset 14h is the CPU1 reset vector.
 *     chips/MPC5748G Reference Manual [MPC5748GRM].pdf
 *     Document: MPC5748G Reference Manual
 *     Revision: Rev. 7.1
 *     Date: 01/2019
 *     Section: Table 57-7 MPC5748G core to BAF CPUn relationships
 *     Page: 2842
 *     PDF Page: 2842
 *     CPU1 is e200z420 (Z4b).
 *
 * Applicability:
 *   Chip: MPC5748G
 *   Silicon: unavailable
 *   Core: Table 57-7 names CPU1 as e200z420 (Z4b).
 *   Restrictions: The stored symbol stays core1_entry.
 *
 * Errata:
 *   UNAVAILABLE. No mask-set errata file was opened.
 *
 * Reference Assessment:
 *   SINGLE_PARTIAL
 *
 * Verification:
 *   The word was not changed. This commit did not run a test.
 *
 * Functional Safety:
 *   Objective: ASIL-D / SIL 4 tool qualification support.
 *   Evidence: Device-to-core configuration traceability.
 *   Review: AI-assisted reference check only. Independent human
 *   review is outstanding.
 */
	.long core1_entry

	.section .shared, "aw", @nobits
/* The shared reservation is 0x1000. Table 4 prints RAM
 * sizes of 8 KB, 56 KB, 64 KB, 128 KB, and 256 KB, and does
 * not print 4 KB. The reservation was not changed.
 *
 * Requirements:
 *   MISSING - Derived device-specific requirement requires formal
 *   allocation.
 *
 * References:
 *   NXP:
 *     chips/MPC5748G Microcontroller Data Sheet [MPC5748G].pdf
 *     Document: MPC5748G
 *     Revision: Rev. 6
 *     Date: 11/2018
 *     Section: Table 4 RAM Memory Map
 *     Page: 8
 *     PDF Page: 8
 *     The printed RAM sizes are 8 KB, 56 KB, 64 KB, 128 KB,
 *     and 256 KB.
 *
 * Applicability:
 *   Chip: MPC5748G
 *   Silicon: unavailable
 *   Core: The RAM rows do not name a core.
 *   Restrictions: The reservation stays 0x1000.
 *
 * Errata:
 *   UNAVAILABLE. No mask-set errata file was opened.
 *
 * Reference Assessment:
 *   SINGLE_PARTIAL
 *
 * Verification:
 *   The reservation was not changed. This commit did not run
 *   a test.
 *
 * Functional Safety:
 *   Objective: ASIL-D / SIL 4 tool qualification support.
 *   Evidence: Device-to-core configuration traceability.
 *   Review: AI-assisted reference check only. Independent human
 *   review is outstanding.
 */
	.space 0x1000
