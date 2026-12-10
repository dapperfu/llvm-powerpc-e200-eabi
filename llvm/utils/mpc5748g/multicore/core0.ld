/* Describes the e200 memory image produced by this linker script.
 * [Req: SRS226]
 * [Req: IRS060]
 */
/* The Core 0 comment attributes seven 256 KB blocks from
 * 0x01000000 to this core, and calls private SRAM the Table 4
 * window at 0x40000000 less a 4 KB shared slice. Table 2 prints
 * those seven blocks, through 0x011BFFFF, as available and does
 * not name a core. Table 4 starts RAM at 0x40000000 and does not
 * print a 4 KB slice, and section 58.1 counts two e200z4204n3
 * cores and one e200z210n3 without numbering them.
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
 *     Section: Table 2 MPC5748G Family Comparison - NVM Memory Map 1
 *     Page: 7
 *     PDF Page: 7
 *     Seven 256 KB code blocks run from 0x01000000 through
 *     0x011BFFFF and are available in the MPC5748 column.
 *     The cover prints Document Number MPC5748G, not
 *     MPC5748GDS.
 *     Section: Table 4 MPC5748G Family Comparison - RAM Memory Map
 *     Page: 8
 *     PDF Page: 8
 *     RAM for the MPC5748G column starts at 0x40000000. No
 *     4 KB shared slice is printed.
 *     chips/MPC5748G Reference Manual [MPC5748GRM].pdf
 *     Document: MPC5748G Reference Manual
 *     Revision: Rev. 7.1
 *     Date: 01/2019
 *     Section: 58.1 Overview of the e200z210n3 and e200z4204n3 cores
 *     Page: 2867
 *     PDF Page: 2867
 *     This device uses two e200z4204n3 cores and one
 *     e200z210n3 core. The page does not number a Core 0.
 *
 * Applicability:
 *   Chip: MPC5748G. Table 2 heads the column MPC5748.
 *   Silicon: unavailable
 *   Core: The manual counts two e200z4204n3 cores and one
 *   e200z210n3 core and does not number them.
 *   Restrictions: No address or size was changed.
 *
 * Errata:
 *   UNAVAILABLE. No mask-set errata file was opened.
 *
 * Reference Assessment:
 *   SINGLE_PARTIAL
 *
 * Verification:
 *   No memory region, address, or section command was changed.
 *   This commit did not run a test.
 *
 * Functional Safety:
 *   Objective: ASIL-D / SIL 4 tool qualification support.
 *   Evidence: Device-to-core configuration traceability.
 *   Review: AI-assisted reference check only. Independent human
 *   review is outstanding.
 */

OUTPUT_FORMAT(elf32-powerpc)
OUTPUT_ARCH(powerpc)
ENTRY(_start)

/* __STACK_SIZE is 4096. Table 2, Table 4, and section
 * 58.1 do not print that stack size. The assignment was not
 * changed.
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
 *     Section: Table 2 NVM Memory Map 1; Table 4 RAM Memory Map
 *     Page: 7, 8
 *     PDF Page: 7, 8
 *     These tables print flash blocks and RAM windows. They
 *     do not print 4096.
 *     chips/MPC5748G Reference Manual [MPC5748GRM].pdf
 *     Document: MPC5748G Reference Manual
 *     Revision: Rev. 7.1
 *     Date: 01/2019
 *     Section: 58.1 Overview of the e200z210n3 and e200z4204n3 cores
 *     Page: 2867
 *     PDF Page: 2867
 *     This page counts the cores and does not print a stack
 *     size.
 *
 * Applicability:
 *   Chip: MPC5748G
 *   Silicon: unavailable
 *   Core: Two e200z4204n3 cores and one e200z210n3 core, not
 *   numbered on the opened page.
 *   Restrictions: The symbol stays 4096.
 *
 * Errata:
 *   UNAVAILABLE. No mask-set errata file was opened.
 *
 * Reference Assessment:
 *   SINGLE_PARTIAL
 *
 * Verification:
 *   The assignment was not changed. This commit did not run a
 *   test.
 *
 * Functional Safety:
 *   Objective: ASIL-D / SIL 4 tool qualification support.
 *   Evidence: Device-to-core configuration traceability.
 *   Review: AI-assisted reference check only. Independent human
 *   review is outstanding.
 */
__STACK_SIZE = 4096;
/* core0_entry is 0x01000000. Table 2 and Table 3-2 start
 * 256 KB code flash block 0 at that address and do not name
 * a core. The assignment was not changed.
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
 *     Section: Table 2 NVM Memory Map 1
 *     Page: 7
 *     PDF Page: 7
 *     0x01000000 through 0x0103FFFF is 256 KB code flash
 *     block 0, available in the MPC5748 column.
 *     chips/MPC5748G Reference Manual [MPC5748GRM].pdf
 *     Document: MPC5748G Reference Manual
 *     Revision: Rev. 7.1
 *     Date: 01/2019
 *     Section: Table 3-2 NVM memory map
 *     Page: 127
 *     PDF Page: 127
 *     0x01000000 through 0x0103FFFF is 256 KB code flash.
 *     The row does not name Core 0.
 *
 * Applicability:
 *   Chip: MPC5748G
 *   Silicon: unavailable
 *   Core: Section 58.1 does not number this address to a core.
 *   Restrictions: The symbol stays 0x01000000.
 *
 * Errata:
 *   UNAVAILABLE. No mask-set errata file was opened.
 *
 * Reference Assessment:
 *   SINGLE_PARTIAL
 *
 * Verification:
 *   The assignment was not changed. This commit did not run a
 *   test.
 *
 * Functional Safety:
 *   Objective: ASIL-D / SIL 4 tool qualification support.
 *   Evidence: Device-to-core configuration traceability.
 *   Review: AI-assisted reference check only. Independent human
 *   review is outstanding.
 */
core0_entry = 0x01000000;
/* core1_entry is 0x011C0000. Table 2 and Table 3-2 start
 * 256 KB code flash block 7 at that address and do not name
 * a core. The assignment was not changed.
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
 *     Section: Table 2 NVM Memory Map 1
 *     Page: 7
 *     PDF Page: 7
 *     0x011C0000 through 0x011FFFFF is 256 KB code flash
 *     block 7, available in the MPC5748 column.
 *     chips/MPC5748G Reference Manual [MPC5748GRM].pdf
 *     Document: MPC5748G Reference Manual
 *     Revision: Rev. 7.1
 *     Date: 01/2019
 *     Section: Table 3-2 NVM memory map
 *     Page: 127
 *     PDF Page: 127
 *     The same 256 KB row is printed. It does not name Core 1.
 *
 * Applicability:
 *   Chip: MPC5748G
 *   Silicon: unavailable
 *   Core: The opened rows do not number this address to a core.
 *   Restrictions: The symbol stays 0x011C0000.
 *
 * Errata:
 *   UNAVAILABLE. No mask-set errata file was opened.
 *
 * Reference Assessment:
 *   SINGLE_PARTIAL
 *
 * Verification:
 *   The assignment was not changed. This commit did not run a
 *   test.
 *
 * Functional Safety:
 *   Objective: ASIL-D / SIL 4 tool qualification support.
 *   Evidence: Device-to-core configuration traceability.
 *   Review: AI-assisted reference check only. Independent human
 *   review is outstanding.
 */
core1_entry = 0x011C0000;
/* core2_entry is 0x01380000. Table 2 prints 256 KB code
 * flash block 14 there and marks it available in the MPC5748
 * column. Table 3-2 prints the same row and does not name a
 * core. The assignment was not changed.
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
 *     Section: Table 2 NVM Memory Map 1
 *     Page: 7
 *     PDF Page: 7
 *     0x01380000 through 0x013BFFFF is flash block 14.
 *     The MPC5746 and MPC5747 columns say not available.
 *     The MPC5748 column says available.
 *     chips/MPC5748G Reference Manual [MPC5748GRM].pdf
 *     Document: MPC5748G Reference Manual
 *     Revision: Rev. 7.1
 *     Date: 01/2019
 *     Section: Table 3-2 NVM memory map
 *     Page: 127
 *     PDF Page: 127
 *     0x01380000 through 0x013BFFFF is 256 KB code flash.
 *     The row does not name Core 2.
 *
 * Applicability:
 *   Chip: MPC5748G. The data-sheet column is MPC5748.
 *   Silicon: unavailable
 *   Core: The opened rows do not number this address to a core.
 *   Restrictions: The symbol stays 0x01380000.
 *
 * Errata:
 *   UNAVAILABLE. No mask-set errata file was opened.
 *
 * Reference Assessment:
 *   SINGLE_PARTIAL
 *
 * Verification:
 *   The assignment was not changed. This commit did not run a
 *   test.
 *
 * Functional Safety:
 *   Objective: ASIL-D / SIL 4 tool qualification support.
 *   Evidence: Device-to-core configuration traceability.
 *   Review: AI-assisted reference check only. Independent human
 *   review is outstanding.
 */
core2_entry = 0x01380000;
/* __SRAM_BASE_ADDR is 0x40000000. Table 4 and Table 3-1
 * start system RAM at that address. The assignment was not
 * changed.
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
 *     The MPC5748G column starts at 0x40000000 with an 8 KB
 *     row through 0x40001FFF.
 *     chips/MPC5748G Reference Manual [MPC5748GRM].pdf
 *     Document: MPC5748G Reference Manual
 *     Revision: Rev. 7.1
 *     Date: 01/2019
 *     Section: Table 3-1 System memory map
 *     Page: 125
 *     PDF Page: 125
 *     0x40000000 through 0x400BFFFF is 768 KB system RAM.
 *
 * Applicability:
 *   Chip: MPC5748G
 *   Silicon: unavailable
 *   Core: The RAM row does not name a core.
 *   Restrictions: The symbol stays 0x40000000.
 *
 * Errata:
 *   UNAVAILABLE. No mask-set errata file was opened.
 *
 * Reference Assessment:
 *   SINGLE_VERIFIED
 *
 * Verification:
 *   The assignment was not changed. This commit did not run a
 *   test.
 *
 * Functional Safety:
 *   Objective: ASIL-D / SIL 4 tool qualification support.
 *   Evidence: Device-to-core configuration traceability.
 *   Review: AI-assisted reference check only. Independent human
 *   review is outstanding.
 */
__SRAM_BASE_ADDR = 0x40000000;
/* __SRAM_SIZE is 0x3F000. Table 3-1 prints 768 KB of system
 * RAM from 0x40000000 through 0x400BFFFF. The first four
 * Table 4 rows sum to 256 KB through 0x4003FFFF. No opened
 * row is 0x3F000. The assignment was not changed.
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
 *     Section: Table 3-1 System memory map
 *     Page: 125
 *     PDF Page: 125
 *     0x40000000 through 0x400BFFFF is 768 KB system RAM.
 *     chips/MPC5748G Microcontroller Data Sheet [MPC5748G].pdf
 *     Document: MPC5748G
 *     Revision: Rev. 6
 *     Date: 11/2018
 *     Section: Table 4 RAM Memory Map
 *     Page: 8
 *     PDF Page: 8
 *     The MPC5748G rows are 8 KB, 56 KB, 64 KB, and 128 KB
 *     from 0x40000000 through 0x4003FFFF, then 256 KB rows.
 *     None of those sizes is 0x3F000.
 *
 * Applicability:
 *   Chip: MPC5748G
 *   Silicon: unavailable
 *   Core: The RAM rows do not name a core.
 *   Restrictions: The symbol stays 0x3F000.
 *
 * Errata:
 *   UNAVAILABLE. No mask-set errata file was opened.
 *
 * Reference Assessment:
 *   IMPLEMENTATION_MISMATCH
 *
 * Verification:
 *   The assignment was not changed. This commit did not run a
 *   test.
 *
 * Functional Safety:
 *   Objective: ASIL-D / SIL 4 tool qualification support.
 *   Evidence: Device-to-core configuration traceability.
 *   Review: AI-assisted reference check only. Independent human
 *   review is outstanding.
 */
__SRAM_SIZE = 0x3F000;
/* __SHARED_BASE is 0x4003F000. Table 4 prints a 128 KB row
 * from 0x40020000 through 0x4003FFFF and does not print
 * 0x4003F000. The assignment was not changed.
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
 *     0x40020000 through 0x4003FFFF is 128 KB and available
 *     in the MPC5748G column. The next row starts at
 *     0x40040000.
 *     chips/MPC5748G Reference Manual [MPC5748GRM].pdf
 *     Document: MPC5748G Reference Manual
 *     Revision: Rev. 7.1
 *     Date: 01/2019
 *     Section: Table 3-1 System memory map
 *     Page: 125
 *     PDF Page: 125
 *     System RAM runs from 0x40000000 through 0x400BFFFF.
 *     0x4003F000 is not printed as its own address.
 *
 * Applicability:
 *   Chip: MPC5748G
 *   Silicon: unavailable
 *   Core: The RAM rows do not name a core.
 *   Restrictions: The symbol stays 0x4003F000.
 *
 * Errata:
 *   UNAVAILABLE. No mask-set errata file was opened.
 *
 * Reference Assessment:
 *   SINGLE_PARTIAL
 *
 * Verification:
 *   The assignment was not changed. This commit did not run a
 *   test.
 *
 * Functional Safety:
 *   Objective: ASIL-D / SIL 4 tool qualification support.
 *   Evidence: Device-to-core configuration traceability.
 *   Review: AI-assisted reference check only. Independent human
 *   review is outstanding.
 */
__SHARED_BASE = 0x4003F000;
/* __SHARED_SIZE is 0x1000. Table 4 and Table 3-1 do not
 * print a 4 KB shared slice. The assignment was not changed.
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
 *     The printed RAM rows are 8 KB, 56 KB, 64 KB, 128 KB,
 *     and 256 KB. None is 4 KB.
 *     chips/MPC5748G Reference Manual [MPC5748GRM].pdf
 *     Document: MPC5748G Reference Manual
 *     Revision: Rev. 7.1
 *     Date: 01/2019
 *     Section: Table 3-1 System memory map
 *     Page: 125
 *     PDF Page: 125
 *     System RAM is one 768 KB row. It does not print a 4 KB
 *     shared size.
 *
 * Applicability:
 *   Chip: MPC5748G
 *   Silicon: unavailable
 *   Core: The RAM rows do not name a core.
 *   Restrictions: The symbol stays 0x1000.
 *
 * Errata:
 *   UNAVAILABLE. No mask-set errata file was opened.
 *
 * Reference Assessment:
 *   SINGLE_PARTIAL
 *
 * Verification:
 *   The assignment was not changed. This commit did not run a
 *   test.
 *
 * Functional Safety:
 *   Objective: ASIL-D / SIL 4 tool qualification support.
 *   Evidence: Device-to-core configuration traceability.
 *   Review: AI-assisted reference check only. Independent human
 *   review is outstanding.
 */
__SHARED_SIZE = 0x1000;

MEMORY
{
    /* flash_rchw starts at 0x00FA0000. Table 3 calls that
     * address the start of 16 KB data flash, and Table 3-2
     * calls it 16 KB code flash. The origin was not changed.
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
     *     Section: Table 3 NVM Memory Map 2
     *     Page: 8
     *     PDF Page: 8
     *     0x00FA0000 through 0x00FA3FFF is 16 KB data flash,
     *     available in the MPC5748G column.
     *     chips/MPC5748G Reference Manual [MPC5748GRM].pdf
     *     Document: MPC5748G Reference Manual
     *     Revision: Rev. 7.1
     *     Date: 01/2019
     *     Section: Table 3-2 NVM memory map
     *     Page: 126
     *     PDF Page: 126
     *     The same range is 16 KB code flash. Neither row
     *     prints RCHW.
     *
     * Applicability:
     *   Chip: MPC5748G
     *   Silicon: unavailable
     *   Core: The flash row does not name a core.
     *   Restrictions: The origin stays 0x00FA0000.
     *
     * Errata:
     *   UNAVAILABLE. No mask-set errata file was opened.
     *
     * Reference Assessment:
     *   SINGLE_PARTIAL
     *
     * Verification:
     *   The origin was not changed. This commit did not run a
     *   test.
     *
     * Functional Safety:
     *   Objective: ASIL-D / SIL 4 tool qualification support.
     *   Evidence: Device-to-core configuration traceability.
     *   Review: AI-assisted reference check only. Independent human
     *   review is outstanding.
     */
    /* flash_rchw LENGTH is 0x4. The block that starts at
     * 0x00FA0000 is 16 KB on Table 3 and Table 3-2. Neither
     * page prints a length of 4. The length was not changed.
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
     *     Section: Table 3 NVM Memory Map 2
     *     Page: 8
     *     PDF Page: 8
     *     0x00FA0000 through 0x00FA3FFF is 16 KB.
     *     chips/MPC5748G Reference Manual [MPC5748GRM].pdf
     *     Document: MPC5748G Reference Manual
     *     Revision: Rev. 7.1
     *     Date: 01/2019
     *     Section: Table 3-2 NVM memory map
     *     Page: 126
     *     PDF Page: 126
     *     The allocated size and block size are 16 KB.
     *
     * Applicability:
     *   Chip: MPC5748G
     *   Silicon: unavailable
     *   Core: The flash row does not name a core.
     *   Restrictions: The length stays 0x4.
     *
     * Errata:
     *   UNAVAILABLE. No mask-set errata file was opened.
     *
     * Reference Assessment:
     *   SINGLE_PARTIAL
     *
     * Verification:
     *   The length was not changed. This commit did not run a
     *   test.
     *
     * Functional Safety:
     *   Objective: ASIL-D / SIL 4 tool qualification support.
     *   Evidence: Device-to-core configuration traceability.
     *   Review: AI-assisted reference check only. Independent human
     *   review is outstanding.
     */
    flash_rchw : ORIGIN = 0x00FA0000, LENGTH = 0x4
    /* cpu2_reset_vec starts at 0x00FA0004. That address is
     * inside the 16 KB block at 0x00FA0000 and is not printed
     * as its own row. The origin was not changed.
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
     *     Section: Table 3-2 NVM memory map
     *     Page: 126
     *     PDF Page: 126
     *     0x00FA0000 through 0x00FA3FFF is one 16 KB code
     *     flash block. 0x00FA0004 is not a printed start
     *     address, and the row does not name CPU2.
     *     chips/MPC5748G Microcontroller Data Sheet [MPC5748G].pdf
     *     Document: MPC5748G
     *     Revision: Rev. 6
     *     Date: 11/2018
     *     Section: Table 3 NVM Memory Map 2
     *     Page: 8
     *     PDF Page: 8
     *     The same range is one 16 KB data flash row.
     *
     * Applicability:
     *   Chip: MPC5748G
     *   Silicon: unavailable
     *   Core: Section 58.1 does not number a CPU2.
     *   Restrictions: The origin stays 0x00FA0004.
     *
     * Errata:
     *   UNAVAILABLE. No mask-set errata file was opened.
     *
     * Reference Assessment:
     *   SINGLE_PARTIAL
     *
     * Verification:
     *   The origin was not changed. This commit did not run a
     *   test.
     *
     * Functional Safety:
     *   Objective: ASIL-D / SIL 4 tool qualification support.
     *   Evidence: Device-to-core configuration traceability.
     *   Review: AI-assisted reference check only. Independent human
     *   review is outstanding.
     */
    /* cpu2_reset_vec LENGTH is 0x4. The block containing
     * 0x00FA0004 is 16 KB, and no opened page prints a length
     * of 4 at that address. The length was not changed.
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
     *     Section: Table 3-2 NVM memory map
     *     Page: 126
     *     PDF Page: 126
     *     The block size at 0x00FA0000 is 16 KB.
     *     chips/MPC5748G Microcontroller Data Sheet [MPC5748G].pdf
     *     Document: MPC5748G
     *     Revision: Rev. 6
     *     Date: 11/2018
     *     Section: Table 3 NVM Memory Map 2
     *     Page: 8
     *     PDF Page: 8
     *     The same row is 16 KB. It does not print 0x4.
     *
     * Applicability:
     *   Chip: MPC5748G
     *   Silicon: unavailable
     *   Core: The flash row does not name CPU2.
     *   Restrictions: The length stays 0x4.
     *
     * Errata:
     *   UNAVAILABLE. No mask-set errata file was opened.
     *
     * Reference Assessment:
     *   SINGLE_PARTIAL
     *
     * Verification:
     *   The length was not changed. This commit did not run a
     *   test.
     *
     * Functional Safety:
     *   Objective: ASIL-D / SIL 4 tool qualification support.
     *   Evidence: Device-to-core configuration traceability.
     *   Review: AI-assisted reference check only. Independent human
     *   review is outstanding.
     */
    cpu2_reset_vec : ORIGIN = 0x00FA0004, LENGTH = 0x4
    /* cpu0_reset_vec starts at 0x00FA0010. That address is
     * inside the 16 KB block at 0x00FA0000 and is not printed
     * as its own row. The origin was not changed.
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
     *     Section: Table 3-2 NVM memory map
     *     Page: 126
     *     PDF Page: 126
     *     0x00FA0000 through 0x00FA3FFF is one 16 KB code
     *     flash block. 0x00FA0010 is not a printed start
     *     address, and the row does not name CPU0.
     *     chips/MPC5748G Microcontroller Data Sheet [MPC5748G].pdf
     *     Document: MPC5748G
     *     Revision: Rev. 6
     *     Date: 11/2018
     *     Section: Table 3 NVM Memory Map 2
     *     Page: 8
     *     PDF Page: 8
     *     The same range is one 16 KB data flash row.
     *
     * Applicability:
     *   Chip: MPC5748G
     *   Silicon: unavailable
     *   Core: Section 58.1 does not number a CPU0.
     *   Restrictions: The origin stays 0x00FA0010.
     *
     * Errata:
     *   UNAVAILABLE. No mask-set errata file was opened.
     *
     * Reference Assessment:
     *   SINGLE_PARTIAL
     *
     * Verification:
     *   The origin was not changed. This commit did not run a
     *   test.
     *
     * Functional Safety:
     *   Objective: ASIL-D / SIL 4 tool qualification support.
     *   Evidence: Device-to-core configuration traceability.
     *   Review: AI-assisted reference check only. Independent human
     *   review is outstanding.
     */
    /* cpu0_reset_vec LENGTH is 0x4. The block containing
     * 0x00FA0010 is 16 KB, and no opened page prints a length
     * of 4 at that address. The length was not changed.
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
     *     Section: Table 3-2 NVM memory map
     *     Page: 126
     *     PDF Page: 126
     *     The block size at 0x00FA0000 is 16 KB.
     *     chips/MPC5748G Microcontroller Data Sheet [MPC5748G].pdf
     *     Document: MPC5748G
     *     Revision: Rev. 6
     *     Date: 11/2018
     *     Section: Table 3 NVM Memory Map 2
     *     Page: 8
     *     PDF Page: 8
     *     The same row is 16 KB. It does not print 0x4.
     *
     * Applicability:
     *   Chip: MPC5748G
     *   Silicon: unavailable
     *   Core: The flash row does not name CPU0.
     *   Restrictions: The length stays 0x4.
     *
     * Errata:
     *   UNAVAILABLE. No mask-set errata file was opened.
     *
     * Reference Assessment:
     *   SINGLE_PARTIAL
     *
     * Verification:
     *   The length was not changed. This commit did not run a
     *   test.
     *
     * Functional Safety:
     *   Objective: ASIL-D / SIL 4 tool qualification support.
     *   Evidence: Device-to-core configuration traceability.
     *   Review: AI-assisted reference check only. Independent human
     *   review is outstanding.
     */
    cpu0_reset_vec : ORIGIN = 0x00FA0010, LENGTH = 0x4
    /* cpu1_reset_vec starts at 0x00FA0014. That address is
     * inside the 16 KB block at 0x00FA0000 and is not printed
     * as its own row. The origin was not changed.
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
     *     Section: Table 3-2 NVM memory map
     *     Page: 126
     *     PDF Page: 126
     *     0x00FA0000 through 0x00FA3FFF is one 16 KB code
     *     flash block. 0x00FA0014 is not a printed start
     *     address, and the row does not name CPU1.
     *     chips/MPC5748G Microcontroller Data Sheet [MPC5748G].pdf
     *     Document: MPC5748G
     *     Revision: Rev. 6
     *     Date: 11/2018
     *     Section: Table 3 NVM Memory Map 2
     *     Page: 8
     *     PDF Page: 8
     *     The same range is one 16 KB data flash row.
     *
     * Applicability:
     *   Chip: MPC5748G
     *   Silicon: unavailable
     *   Core: Section 58.1 does not number a CPU1.
     *   Restrictions: The origin stays 0x00FA0014.
     *
     * Errata:
     *   UNAVAILABLE. No mask-set errata file was opened.
     *
     * Reference Assessment:
     *   SINGLE_PARTIAL
     *
     * Verification:
     *   The origin was not changed. This commit did not run a
     *   test.
     *
     * Functional Safety:
     *   Objective: ASIL-D / SIL 4 tool qualification support.
     *   Evidence: Device-to-core configuration traceability.
     *   Review: AI-assisted reference check only. Independent human
     *   review is outstanding.
     */
    /* cpu1_reset_vec LENGTH is 0x4. The block containing
     * 0x00FA0014 is 16 KB, and no opened page prints a length
     * of 4 at that address. The length was not changed.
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
     *     Section: Table 3-2 NVM memory map
     *     Page: 126
     *     PDF Page: 126
     *     The block size at 0x00FA0000 is 16 KB.
     *     chips/MPC5748G Microcontroller Data Sheet [MPC5748G].pdf
     *     Document: MPC5748G
     *     Revision: Rev. 6
     *     Date: 11/2018
     *     Section: Table 3 NVM Memory Map 2
     *     Page: 8
     *     PDF Page: 8
     *     The same row is 16 KB. It does not print 0x4.
     *
     * Applicability:
     *   Chip: MPC5748G
     *   Silicon: unavailable
     *   Core: The flash row does not name CPU1.
     *   Restrictions: The length stays 0x4.
     *
     * Errata:
     *   UNAVAILABLE. No mask-set errata file was opened.
     *
     * Reference Assessment:
     *   SINGLE_PARTIAL
     *
     * Verification:
     *   The length was not changed. This commit did not run a
     *   test.
     *
     * Functional Safety:
     *   Objective: ASIL-D / SIL 4 tool qualification support.
     *   Evidence: Device-to-core configuration traceability.
     *   Review: AI-assisted reference check only. Independent human
     *   review is outstanding.
     */
    cpu1_reset_vec : ORIGIN = 0x00FA0014, LENGTH = 0x4
    /* m_text starts at 0x01000000. Table 2 prints that
     * address as 256 KB code flash block 0, and Table 3-1
     * starts large flash there. Neither row names Core 0.
     * The origin was not changed.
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
     *     Section: Table 2 NVM Memory Map 1
     *     Page: 7
     *     PDF Page: 7
     *     0x01000000 through 0x0103FFFF is 256 KB code flash
     *     block 0, available in the MPC5748 column.
     *     chips/MPC5748G Reference Manual [MPC5748GRM].pdf
     *     Document: MPC5748G Reference Manual
     *     Revision: Rev. 7.1
     *     Date: 01/2019
     *     Section: Table 3-1 System memory map
     *     Page: 125
     *     PDF Page: 125
     *     0x01000000 starts the 5632 KB large flash range.
     *
     * Applicability:
     *   Chip: MPC5748G
     *   Silicon: unavailable
     *   Core: The flash row does not name a core.
     *   Restrictions: The origin stays 0x01000000.
     *
     * Errata:
     *   UNAVAILABLE. No mask-set errata file was opened.
     *
     * Reference Assessment:
     *   SINGLE_VERIFIED
     *
     * Verification:
     *   The origin was not changed. This commit did not run a
     *   test.
     *
     * Functional Safety:
     *   Objective: ASIL-D / SIL 4 tool qualification support.
     *   Evidence: Device-to-core configuration traceability.
     *   Review: AI-assisted reference check only. Independent human
     *   review is outstanding.
     */
    /* m_text LENGTH is 0x1C0000. Table 2 prints seven 256 KB
     * blocks from 0x01000000 through 0x011BFFFF, and Table 3-1
     * sizes all large flash as 5632 KB. No row prints 0x1C0000.
     * The length was not changed.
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
     *     Section: Table 2 NVM Memory Map 1
     *     Page: 7
     *     PDF Page: 7
     *     Blocks 0 through 6 are each 256 KB and end at
     *     0x011BFFFF. The next row starts at 0x011C0000.
     *     chips/MPC5748G Reference Manual [MPC5748GRM].pdf
     *     Document: MPC5748G Reference Manual
     *     Revision: Rev. 7.1
     *     Date: 01/2019
     *     Section: Table 3-1 System memory map
     *     Page: 125
     *     PDF Page: 125
     *     Large flash is 5632 KB, through 0x0157FFFF.
     *
     * Applicability:
     *   Chip: MPC5748G
     *   Silicon: unavailable
     *   Core: The flash rows do not name a core.
     *   Restrictions: The length stays 0x1C0000.
     *
     * Errata:
     *   UNAVAILABLE. No mask-set errata file was opened.
     *
     * Reference Assessment:
     *   SINGLE_PARTIAL
     *
     * Verification:
     *   The length was not changed. This commit did not run a
     *   test.
     *
     * Functional Safety:
     *   Objective: ASIL-D / SIL 4 tool qualification support.
     *   Evidence: Device-to-core configuration traceability.
     *   Review: AI-assisted reference check only. Independent human
     *   review is outstanding.
     */
    m_text : ORIGIN = 0x01000000, LENGTH = 0x1C0000
    /* m_data starts at 0x40000000. Table 4 and Table 3-1
     * both start system RAM at that address. Neither row
     * names Core 0. The origin was not changed.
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
     *     The first RAM row is 0x40000000 through 0x40001FFF,
     *     8 KB, available in the MPC5748G column.
     *     chips/MPC5748G Reference Manual [MPC5748GRM].pdf
     *     Document: MPC5748G Reference Manual
     *     Revision: Rev. 7.1
     *     Date: 01/2019
     *     Section: Table 3-1 System memory map
     *     Page: 125
     *     PDF Page: 125
     *     0x40000000 through 0x400BFFFF is 768 KB system RAM.
     *
     * Applicability:
     *   Chip: MPC5748G
     *   Silicon: unavailable
     *   Core: The RAM row does not name a core.
     *   Restrictions: The origin stays 0x40000000.
     *
     * Errata:
     *   UNAVAILABLE. No mask-set errata file was opened.
     *
     * Reference Assessment:
     *   SINGLE_VERIFIED
     *
     * Verification:
     *   The origin was not changed. This commit did not run a
     *   test.
     *
     * Functional Safety:
     *   Objective: ASIL-D / SIL 4 tool qualification support.
     *   Evidence: Device-to-core configuration traceability.
     *   Review: AI-assisted reference check only. Independent human
     *   review is outstanding.
     */
    /* m_data LENGTH is 0x3F000. Table 3-1 prints 768 KB of
     * system RAM, and Table 4 prints 8, 56, 64, 128, and 256 KB
     * rows. No opened row is 0x3F000. The length was not changed.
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
     *     The MPC5748G rows through 0x400BFFFF are 8 KB, 56 KB,
     *     64 KB, 128 KB, 256 KB, and 256 KB.
     *     chips/MPC5748G Reference Manual [MPC5748GRM].pdf
     *     Document: MPC5748G Reference Manual
     *     Revision: Rev. 7.1
     *     Date: 01/2019
     *     Section: Table 3-1 System memory map
     *     Page: 125
     *     PDF Page: 125
     *     System RAM is 768 KB, 0x40000000 through 0x400BFFFF.
     *
     * Applicability:
     *   Chip: MPC5748G
     *   Silicon: unavailable
     *   Core: The RAM row does not name a core.
     *   Restrictions: The length stays 0x3F000.
     *
     * Errata:
     *   UNAVAILABLE. No mask-set errata file was opened.
     *
     * Reference Assessment:
     *   IMPLEMENTATION_MISMATCH
     *
     * Verification:
     *   The length was not changed. This commit did not run a
     *   test.
     *
     * Functional Safety:
     *   Objective: ASIL-D / SIL 4 tool qualification support.
     *   Evidence: Device-to-core configuration traceability.
     *   Review: AI-assisted reference check only. Independent human
     *   review is outstanding.
     */
    m_data : ORIGIN = 0x40000000, LENGTH = 0x3F000
    /* m_shared starts at 0x4003F000. Table 4 prints 128 KB
     * from 0x40020000 through 0x4003FFFF, and the next row
     * starts at 0x40040000. 0x4003F000 is not a printed start.
     * The origin was not changed.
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
     *     0x40020000 through 0x4003FFFF is 128 KB. The following
     *     row is 0x40040000 through 0x4007FFFF.
     *     chips/MPC5748G Reference Manual [MPC5748GRM].pdf
     *     Document: MPC5748G Reference Manual
     *     Revision: Rev. 7.1
     *     Date: 01/2019
     *     Section: Table 3-1 System memory map
     *     Page: 125
     *     PDF Page: 125
     *     System RAM is one range through 0x400BFFFF.
     *
     * Applicability:
     *   Chip: MPC5748G
     *   Silicon: unavailable
     *   Core: The RAM row does not name a core.
     *   Restrictions: The origin stays 0x4003F000.
     *
     * Errata:
     *   UNAVAILABLE. No mask-set errata file was opened.
     *
     * Reference Assessment:
     *   SINGLE_PARTIAL
     *
     * Verification:
     *   The origin was not changed. This commit did not run a
     *   test.
     *
     * Functional Safety:
     *   Objective: ASIL-D / SIL 4 tool qualification support.
     *   Evidence: Device-to-core configuration traceability.
     *   Review: AI-assisted reference check only. Independent human
     *   review is outstanding.
     */
    /* m_shared LENGTH is 0x1000. Table 4 row sizes are 8 KB,
     * 56 KB, 64 KB, 128 KB, and 256 KB, and Table 3-1 is one
     * 768 KB row. Neither page prints 4 KB. The length was
     * not changed.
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
     *     The printed RAM sizes are 8 KB, 56 KB, 64 KB,
     *     128 KB, and 256 KB.
     *     chips/MPC5748G Reference Manual [MPC5748GRM].pdf
     *     Document: MPC5748G Reference Manual
     *     Revision: Rev. 7.1
     *     Date: 01/2019
     *     Section: Table 3-1 System memory map
     *     Page: 125
     *     PDF Page: 125
     *     System RAM is one 768 KB row.
     *
     * Applicability:
     *   Chip: MPC5748G
     *   Silicon: unavailable
     *   Core: The RAM row does not name a core.
     *   Restrictions: The length stays 0x1000.
     *
     * Errata:
     *   UNAVAILABLE. No mask-set errata file was opened.
     *
     * Reference Assessment:
     *   SINGLE_PARTIAL
     *
     * Verification:
     *   The length was not changed. This commit did not run a
     *   test.
     *
     * Functional Safety:
     *   Objective: ASIL-D / SIL 4 tool qualification support.
     *   Evidence: Device-to-core configuration traceability.
     *   Review: AI-assisted reference check only. Independent human
     *   review is outstanding.
     */
    m_shared : ORIGIN = 0x4003F000, LENGTH = 0x1000
}

SECTIONS
{
    .rchw : {
        KEEP(*(.rchw))
    } > flash_rchw

    .cpu2_reset : {
        KEEP(*(.cpu2_reset))
    } > cpu2_reset_vec

    .cpu0_reset : {
        KEEP(*(.cpu0_reset))
    } > cpu0_reset_vec

    .cpu1_reset : {
        KEEP(*(.cpu1_reset))
    } > cpu1_reset_vec

    INCLUDE "sections.ldinc"

    .shared 0x4003F000 : {
        KEEP(*(.shared))
    } > m_shared

    ASSERT(ADDR(.startup) == core0_entry, "core 0 entry")
    ASSERT(ADDR(.shared) == 0x4003F000, "shared window")
    ASSERT(SIZEOF(.shared) == 0x1000, "shared size")
    ASSERT(__SRAM_BASE_ADDR + __SRAM_SIZE == __SHARED_BASE, "shared follows private SRAM")
}
