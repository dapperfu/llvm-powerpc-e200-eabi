/* Describes the e200 memory image produced by this linker script.
 * [Req: SRS226]
 */
/* Core 2 is not a number in section 58.1. Table 2 prints eight
 * 256 KB rows from 0x01380000 through block 21, and the printed
 * start of block 19 is 0x14C0000. Table 4 prints 256 KB at
 * 0x40080000.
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
 *     Blocks 14 through 21 are each 256 KB and available in
 *     the MPC5748 column. Block 14 starts at 0x01380000.
 *     Block 21 ends at 0x0157FFFF. Block 19 is printed as
 *     starting at 0x14C0000. The footer names MPC5748G,
 *     not MPC5748GDS.
 *     chips/MPC5748G Microcontroller Data Sheet [MPC5748G].pdf
 *     Document: MPC5748G
 *     Revision: Rev. 6
 *     Date: 11/2018
 *     Section: Table 4 RAM Memory Map
 *     Page: 8
 *     PDF Page: 8
 *     0x40080000 through 0x400BFFFF is 256 KB, available in
 *     the MPC5748G column.
 *     chips/MPC5748G Reference Manual [MPC5748GRM].pdf
 *     Document: MPC5748G Reference Manual
 *     Revision: Rev. 7.1
 *     Date: 01/2019
 *     Section: 58.1 Overview of the e200z210n3 and e200z4204n3 cores
 *     Page: 2867
 *     PDF Page: 2867
 *     Two e200z4204n3 cores and one e200z210n3 core. The page
 *     does not number Core 2.
 *
 * Applicability:
 *   Chip: MPC5748G
 *   Silicon: unavailable
 *   Core: Section 58.1 does not number Core 2.
 *   Restrictions: No address or size in this file was changed.
 *
 * Errata:
 *   UNAVAILABLE. No mask-set errata file was opened.
 *
 * Reference Assessment:
 *   SINGLE_PARTIAL
 *
 * Verification:
 *   No linker line was changed. This commit did not run a test.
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

/* __STACK_SIZE is 4096. Table 2, Table 4, and section 58.1
 * do not print 4096. The assignment was not changed.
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
 *     The opened flash rows do not print a stack size.
 *     chips/MPC5748G Microcontroller Data Sheet [MPC5748G].pdf
 *     Document: MPC5748G
 *     Revision: Rev. 6
 *     Date: 11/2018
 *     Section: Table 4 RAM Memory Map
 *     Page: 8
 *     PDF Page: 8
 *     The opened RAM rows do not print 4096.
 *     chips/MPC5748G Reference Manual [MPC5748GRM].pdf
 *     Document: MPC5748G Reference Manual
 *     Revision: Rev. 7.1
 *     Date: 01/2019
 *     Section: 58.1 Overview of the e200z210n3 and e200z4204n3 cores
 *     Page: 2867
 *     PDF Page: 2867
 *     The core overview does not print a stack size.
 *
 * Applicability:
 *   Chip: MPC5748G
 *   Silicon: unavailable
 *   Core: Section 58.1 does not number Core 2.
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
/* core2_entry is 0x01380000. Table 2 starts 256 KB code
 * flash block 14 at that address and does not name Core 2.
 * The assignment was not changed.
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
 *     0x01380000 through 0x013BFFFF is 256 KB code flash
 *     block 14, available in the MPC5748 column.
 *     chips/MPC5748G Reference Manual [MPC5748GRM].pdf
 *     Document: MPC5748G Reference Manual
 *     Revision: Rev. 7.1
 *     Date: 01/2019
 *     Section: 58.1 Overview of the e200z210n3 and e200z4204n3 cores
 *     Page: 2867
 *     PDF Page: 2867
 *     The page does not number Core 2.
 *
 * Applicability:
 *   Chip: MPC5748G
 *   Silicon: unavailable
 *   Core: Section 58.1 does not number Core 2.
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
/* __SRAM_BASE_ADDR is 0x40080000. Table 4 starts a 256 KB
 * RAM row at that address. The row does not name a core.
 * The assignment was not changed.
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
 *     0x40080000 through 0x400BFFFF is 256 KB, available in
 *     the MPC5748G column.
 *
 * Applicability:
 *   Chip: MPC5748G
 *   Silicon: unavailable
 *   Core: The RAM row does not name a core.
 *   Restrictions: The symbol stays 0x40080000.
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
__SRAM_BASE_ADDR = 0x40080000;
/* __SRAM_SIZE is 0x40000. Table 4 prints 256 KB for the
 * row that starts at 0x40080000. The assignment was not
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
 *     0x40080000 through 0x400BFFFF is 256 KB, available in
 *     the MPC5748G column.
 *
 * Applicability:
 *   Chip: MPC5748G
 *   Silicon: unavailable
 *   Core: The RAM row does not name a core.
 *   Restrictions: The symbol stays 0x40000.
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
__SRAM_SIZE = 0x40000;

MEMORY
{
    /* m_text starts at 0x01380000. Table 2 prints that
     * address as 256 KB code flash block 14. The row does not
     * name a core. The origin was not changed.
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
     *     0x01380000 through 0x013BFFFF is 256 KB code flash
     *     block 14, available in the MPC5748 column.
     *
     * Applicability:
     *   Chip: MPC5748G
     *   Silicon: unavailable
     *   Core: The flash row does not name a core.
     *   Restrictions: The origin stays 0x01380000.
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
    /* m_text LENGTH is 0x200000. Table 2 prints eight 256 KB
     * rows from block 14 through block 21. No row prints
     * 0x200000, and block 19 starts in print at 0x14C0000.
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
     *     Block 14 starts at 0x01380000. Block 21 ends at
     *     0x0157FFFF. Each of blocks 14 through 21 is 256 KB.
     *     Block 19 is printed as starting at 0x14C0000.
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
     *   Restrictions: The length stays 0x200000.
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
    m_text : ORIGIN = 0x01380000, LENGTH = 0x200000
    /* m_data starts at 0x40080000. Table 4 starts a 256 KB
     * RAM row at that address. The row does not name a core.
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
     *     0x40080000 through 0x400BFFFF is 256 KB, available in
     *     the MPC5748G column.
     *
     * Applicability:
     *   Chip: MPC5748G
     *   Silicon: unavailable
     *   Core: The RAM row does not name a core.
     *   Restrictions: The origin stays 0x40080000.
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
    /* m_data LENGTH is 0x40000. Table 4 prints 256 KB for
     * the row that starts at 0x40080000. The length was not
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
     *     0x40080000 through 0x400BFFFF is 256 KB, available in
     *     the MPC5748G column.
     *
     * Applicability:
     *   Chip: MPC5748G
     *   Silicon: unavailable
     *   Core: The RAM row does not name a core.
     *   Restrictions: The length stays 0x40000.
     *
     * Errata:
     *   UNAVAILABLE. No mask-set errata file was opened.
     *
     * Reference Assessment:
     *   SINGLE_VERIFIED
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
    m_data : ORIGIN = 0x40080000, LENGTH = 0x40000
}

SECTIONS
{
    INCLUDE "sections.ldinc"
    ASSERT(ADDR(.startup) == core2_entry, "core 2 entry")
}
