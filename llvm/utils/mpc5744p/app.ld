/* Describes the e200 memory image produced by this linker script.
 */
/* The opening comment says the MPC5744P lockstep
 * application core is an e200z4251n3. Section 14.1 says
 * Main Core_0 uses that core and Checker Core_0s runs in
 * lock step with it. Addendum Table 2-6 starts large flash
 * at 0x01000000 and system RAM at 0x40000000 for 384 KB,
 * and Table 2-9 calls 0x00FA0000 boot location 2.
 *
 * Requirements:
 *   MISSING - Derived device-specific requirement requires formal
 *   allocation.
 *
 * References:
 *   NXP:
 *     chips/MPC5744P Reference Manual [MPC5744PRM].pdf
 *     Document: MPC5744P Reference Manual
 *     Revision: Rev. 6, 06/2016, on the core page. The memory
 *     tables are in the addendum, Rev. 2, 10/2017.
 *     Date: 06/2016 on the core page. 10/2017 on the addendum
 *     pages.
 *     Section: 14.1 Introduction
 *     Page: 355
 *     PDF Page: 717
 *     Main Core_0 uses an e200z4251n3 core. Checker Core_0s
 *     operates in lock step with Main Core_0. The manual does
 *     not discuss ELF files.
 *     Section: 2.3.1 Table 2-6 Overview memory map
 *     Page: 77, 78
 *     PDF Page: 78, 79
 *     Large flash starts at 0x01000000. System RAM is
 *     0x40000000 through 0x4005FFFF, 384 KB. These pages do
 *     not print Rev. 6.1. They print Addendum Rev. 2.
 *     Section: 2.3.1.3 Table 2-9 Flash memory map
 *     Page: 85
 *     PDF Page: 86
 *     0x00FA0000 through 0x00FAFFFF is 64 KB high flash
 *     memory block 0, boot location 2. This row does not
 *     print RCHW.
 *
 * Applicability:
 *   Chip: MPC5744P
 *   Silicon: unavailable
 *   Core: e200z4251n3, with checker e200z424 named in the
 *   same overview.
 *   Restrictions: No memory address or size was changed.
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

__STACK_SIZE = 4096;
/* __SRAM_BASE_ADDR is 0x40000000. Table 2-10 starts
 * MPC5744P system RAM at that address. The assignment was
 * not changed.
 *
 * Requirements:
 *   MISSING - Derived device-specific requirement requires formal
 *   allocation.
 *
 * References:
 *   NXP:
 *     chips/MPC5744P Reference Manual [MPC5744PRM].pdf
 *     Document: MPC5744P Reference Manual Addendum
 *     Revision: Rev. 2
 *     Date: 10/2017
 *     Section: 2.3.1.3 Table 2-10 RAM memory map
 *     Page: 87
 *     PDF Page: 88
 *     0x40000000 through 0x4001FFFF is 128 KB of system RAM
 *     on MPC5744P. The following rows continue that RAM.
 *     Section: 2.3.1 Table 2-6 Overview memory map
 *     Page: 78
 *     PDF Page: 79
 *     System RAM is listed at 0x40000000.
 *
 * Applicability:
 *   Chip: MPC5744P
 *   Silicon: unavailable
 *   Core: e200z4251n3 is the application core named above.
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
/* __SRAM_SIZE is 0x60000, which is 384 KB. Table 2-10
 * gives MPC5744P four system RAM rows that end at
 * 0x4005FFFF, and Table 2-6 prints 384 KB. The assignment
 * was not changed.
 *
 * Requirements:
 *   MISSING - Derived device-specific requirement requires formal
 *   allocation.
 *
 * References:
 *   NXP:
 *     chips/MPC5744P Reference Manual [MPC5744PRM].pdf
 *     Document: MPC5744P Reference Manual Addendum
 *     Revision: Rev. 2
 *     Date: 10/2017
 *     Section: 2.3.1.3 Table 2-10 RAM memory map
 *     Page: 87
 *     PDF Page: 88
 *     The MPC5744P rows are 128 KB, 64 KB, 64 KB, and 128 KB,
 *     from 0x40000000 through 0x4005FFFF. The next row,
 *     0x40060000, is reserved.
 *     Section: 2.3.1 Table 2-6 Overview memory map
 *     Page: 78
 *     PDF Page: 79
 *     System RAM is 0x40000000 through 0x4005FFFF, 384 KB.
 *
 * Applicability:
 *   Chip: MPC5744P
 *   Silicon: unavailable
 *   Core: e200z4251n3 is the application core named above.
 *   Restrictions: The symbol stays 0x60000.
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
__SRAM_SIZE = 0x60000;
/* app_entry is 0x01000000. Table 2-6 starts large flash
 * there, and Table 2-9 calls that address 256 KB flash
 * memory block 0, boot location 4. The assignment was not
 * changed.
 *
 * Requirements:
 *   MISSING - Derived device-specific requirement requires formal
 *   allocation.
 *
 * References:
 *   NXP:
 *     chips/MPC5744P Reference Manual [MPC5744PRM].pdf
 *     Document: MPC5744P Reference Manual Addendum
 *     Revision: Rev. 2
 *     Date: 10/2017
 *     Section: 2.3.1 Table 2-6 Overview memory map
 *     Page: 77
 *     PDF Page: 78
 *     Large flash memory blocks start at 0x01000000. The used
 *     size column prints 2048 KB.
 *     Section: 2.3.1.3 Table 2-9 Flash memory map
 *     Page: 85
 *     PDF Page: 86
 *     0x01000000 through 0x0103FFFF is 256 KB flash memory
 *     block 0, boot location 4.
 *
 * Applicability:
 *   Chip: MPC5744P
 *   Silicon: unavailable
 *   Core: e200z4251n3 is the application core named above.
 *   Restrictions: The symbol stays 0x01000000.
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
app_entry = 0x01000000;

MEMORY
{
    /* flash_rchw starts at 0x00FA0000. Table 2-9 calls that
     * address 64 KB high flash memory block 0, boot location 2.
     * The row does not print RCHW. The origin was not changed.
     *
     * Requirements:
     *   MISSING - Derived device-specific requirement requires formal
     *   allocation.
     *
     * References:
     *   NXP:
     *     chips/MPC5744P Reference Manual [MPC5744PRM].pdf
     *     Document: MPC5744P Reference Manual Addendum
     *     Revision: Rev. 2
     *     Date: 10/2017
     *     Section: 2.3.1.3 Table 2-9 Flash memory map
     *     Page: 85
     *     PDF Page: 86
     *     0x00FA0000 through 0x00FAFFFF is 64 KB high flash
     *     memory block 0, boot location 2.
     *
     * Applicability:
     *   Chip: MPC5744P
     *   Silicon: unavailable
     *   Core: e200z4251n3 is the application core named above.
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
    /* flash_rchw LENGTH is 0x8. Section 56.4.5.2 puts the
     * reset configuration half-word at offset 0 and the
     * application start address at offset 4. It does not print a
     * length of 8. The length was not changed.
     *
     * Requirements:
     *   MISSING - Derived device-specific requirement requires formal
     *   allocation.
     *
     * References:
     *   NXP:
     *     chips/MPC5744P Reference Manual [MPC5744PRM].pdf
     *     Document: MPC5744P Reference Manual
     *     Revision: Rev. 6
     *     Date: 06/2016
     *     Section: 56.4.5.2 Reset Configuration Half-Word
     *     Page: 2233
     *     PDF Page: 2595
     *     The half-word is at offset 00h. A valid BOOT_ID boots
     *     from the application start address at offset 04h.
     *
     * Applicability:
     *   Chip: MPC5744P
     *   Silicon: unavailable
     *   Core: e200z4251n3 is the application core named above.
     *   Restrictions: The length stays 0x8.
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
    flash_rchw : ORIGIN = 0x00FA0000, LENGTH = 0x8
    /* m_text starts at 0x01000000. Table 2-6 starts large
     * flash there, and Table 2-9 calls the first block 256 KB
     * flash memory block 0. The origin was not changed.
     *
     * Requirements:
     *   MISSING - Derived device-specific requirement requires formal
     *   allocation.
     *
     * References:
     *   NXP:
     *     chips/MPC5744P Reference Manual [MPC5744PRM].pdf
     *     Document: MPC5744P Reference Manual Addendum
     *     Revision: Rev. 2
     *     Date: 10/2017
     *     Section: 2.3.1 Table 2-6 Overview memory map
     *     Page: 77
     *     PDF Page: 78
     *     Large flash memory blocks start at 0x01000000.
     *     Section: 2.3.1.3 Table 2-9 Flash memory map
     *     Page: 85
     *     PDF Page: 86
     *     0x01000000 through 0x0103FFFF is 256 KB flash memory
     *     block 0, boot location 4.
     *
     * Applicability:
     *   Chip: MPC5744P
     *   Silicon: unavailable
     *   Core: e200z4251n3 is the application core named above.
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
    /* m_text LENGTH is 0x200000, which is 2048 KB. Table 2-6
     * prints that as the used size of large flash. The allocated
     * size on the same row is 16 MB. The length was not changed.
     *
     * Requirements:
     *   MISSING - Derived device-specific requirement requires formal
     *   allocation.
     *
     * References:
     *   NXP:
     *     chips/MPC5744P Reference Manual [MPC5744PRM].pdf
     *     Document: MPC5744P Reference Manual Addendum
     *     Revision: Rev. 2
     *     Date: 10/2017
     *     Section: 2.3.1 Table 2-6 Overview memory map
     *     Page: 77
     *     PDF Page: 78
     *     Large flash at 0x01000000 through 0x01FFFFFF has
     *     allocated size 16 MB and used size 2048 KB.
     *
     * Applicability:
     *   Chip: MPC5744P
     *   Silicon: unavailable
     *   Core: e200z4251n3 is the application core named above.
     *   Restrictions: The length stays 0x200000.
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
    m_text : ORIGIN = 0x01000000, LENGTH = 0x200000
    /* m_data starts at 0x40000000. Table 2-10 starts
     * MPC5744P system RAM at that address, and Table 2-6 lists
     * the same start. The origin was not changed.
     *
     * Requirements:
     *   MISSING - Derived device-specific requirement requires formal
     *   allocation.
     *
     * References:
     *   NXP:
     *     chips/MPC5744P Reference Manual [MPC5744PRM].pdf
     *     Document: MPC5744P Reference Manual Addendum
     *     Revision: Rev. 2
     *     Date: 10/2017
     *     Section: 2.3.1.3 Table 2-10 RAM memory map
     *     Page: 87
     *     PDF Page: 88
     *     0x40000000 through 0x4001FFFF is the first system RAM
     *     row on MPC5744P.
     *     Section: 2.3.1 Table 2-6 Overview memory map
     *     Page: 78
     *     PDF Page: 79
     *     System RAM is listed at 0x40000000.
     *
     * Applicability:
     *   Chip: MPC5744P
     *   Silicon: unavailable
     *   Core: e200z4251n3 is the application core named above.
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
    /* m_data LENGTH is 0x60000, which is 384 KB. Table 2-10
     * gives MPC5744P system RAM through 0x4005FFFF, and Table
     * 2-6 prints 384 KB. The length was not changed.
     *
     * Requirements:
     *   MISSING - Derived device-specific requirement requires formal
     *   allocation.
     *
     * References:
     *   NXP:
     *     chips/MPC5744P Reference Manual [MPC5744PRM].pdf
     *     Document: MPC5744P Reference Manual Addendum
     *     Revision: Rev. 2
     *     Date: 10/2017
     *     Section: 2.3.1.3 Table 2-10 RAM memory map
     *     Page: 87
     *     PDF Page: 88
     *     The MPC5744P system RAM rows end at 0x4005FFFF. The
     *     next address, 0x40060000, is reserved.
     *     Section: 2.3.1 Table 2-6 Overview memory map
     *     Page: 78
     *     PDF Page: 79
     *     System RAM is 0x40000000 through 0x4005FFFF, 384 KB.
     *
     * Applicability:
     *   Chip: MPC5744P
     *   Silicon: unavailable
     *   Core: e200z4251n3 is the application core named above.
     *   Restrictions: The length stays 0x60000.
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
    m_data : ORIGIN = 0x40000000, LENGTH = 0x60000
}

SECTIONS
{
    .rchw : {
        KEEP(*(.rchw))
    } > flash_rchw

    INCLUDE "sections.ldinc"

    ASSERT(ADDR(.startup) == app_entry, "application entry")
}
