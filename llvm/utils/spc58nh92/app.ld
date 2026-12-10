/* Describes the e200 memory image produced by this linker script.
 */
/* The opening comment says the SPC58NH92 lockstep application
 * core is an e200z4256n3. RM0452 describes the SPC58xHx and
 * says one e200z4256n3 is paired with a safety checker in
 * delayed lock-step, while DS12304 lists the SPC58NH92
 * orderable and says e200z4. Table 5 calls 0x40000000 System
 * RAM, Table 8 puts processor local RAM at 0x50000000, and
 * Table 127 searches first at 0x00FC0000, the start of code
 * flash block 0.
 *
 * Requirements:
 *   MISSING - Derived device-specific requirement requires formal
 *   allocation.
 *
 * References:
 *   STMicroelectronics:
 *     chips/SPC58 H Line Reference Manual [RM0452].pdf
 *     Document: RM0452
 *     Revision: Rev 4
 *     Date: June 2021
 *     Section: 2.1.2 Core features
 *     Page: 58
 *     PDF Page: 58
 *     One e200z4256n3 in the processing shell is paired with a
 *     safety checker in delayed lock-step. The cover and this
 *     page name SPC58xHx and do not print SPC58NH92. The page
 *     prints www.st.com on the manual cover.
 *     Section: 5 Table 5 Overview Memory Map
 *     Page: 76
 *     PDF Page: 76
 *     0x40000000 through 0x407FFFFF is System RAM. Processor
 *     local RAM is 0x50000000 through 0x5FFFFFFF. The old
 *     comment called 0x40000000 processor local RAM.
 *     Section: 5.1 Table 6 Flash memory map
 *     Page: 77
 *     PDF Page: 77
 *     0x00FC0000 through 0x00FC3FFF is 16 KB Code Flash block0.
 *     Section: 8.3.12 Table 127 SSCM boot record search
 *     Page: 312
 *     PDF Page: 312
 *     The first search address is 0x00FC0000, Flash 16 KB Code
 *     Block 0, parameter RCHW_LOC_0. The manual does not
 *     discuss ELF files.
 *     chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf
 *     Document: DS12304
 *     Revision: Rev 5
 *     Date: June 2021
 *     Section: Features; ordering information
 *     Page: 1, 2
 *     PDF Page: 1, 2
 *     The features list says high performance e200z4 triple
 *     core. The ordering table includes SPC58NH92. It does not
 *     print e200z4256n3.
 *
 * Applicability:
 *   Chip: SPC58xHx in RM0452. DS12304 lists the SPC58NH92
 *   orderable.
 *   Silicon: unavailable
 *   Core: e200z4256n3 on the RM0452 pages. DS12304 says e200z4.
 *   Restrictions: No memory address or size was changed. The
 *   manual does not say the checker has no separate ELF.
 *
 * Errata:
 *   UNAVAILABLE. No SPC58xHx mask-set errata file was opened
 *   for this comment.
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
/* __SRAM_BASE_ADDR is 0x40000000. Table 5 starts the
 * System RAM region at that address and ends it at
 * 0x407FFFFF. Table 7 marks 0x40000000 through
 * 0x40017FFF Reserved, and the next printed row, System
 * RAM 0, starts at 0x40028000. The address was not changed.
 *
 * Requirements:
 *   MISSING - Derived device-specific requirement requires formal
 *   allocation.
 *
 * References:
 *   STMicroelectronics:
 *     chips/SPC58 H Line Reference Manual [RM0452].pdf
 *     Document: RM0452
 *     Revision: Rev 4
 *     Date: June 2021
 *     Section: 5 Table 5 Overview Memory Map
 *     Page: 76
 *     PDF Page: 76
 *     0x40000000 through 0x407FFFFF is System RAM.
 *     Section: 5.2 Table 7 System and stand-by RAM memory map
 *     Page: 79
 *     PDF Page: 79
 *     0x40000000 through 0x40017FFF is Reserved. System RAM 0
 *     is printed at 0x40028000. These pages name SPC58xHx.
 *
 * Applicability:
 *   Chip: SPC58xHx in RM0452. DS12304 lists SPC58NH92 and was
 *   not used for this address.
 *   Silicon: unavailable
 *   Core: e200z4256n3 is the application core named above.
 *   Restrictions: The symbol stays 0x40000000.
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
__SRAM_BASE_ADDR = 0x40000000;
/* __SRAM_SIZE is 0x80000, which is 512 KB. Table 76 gives
 * SPC58NH92 two 256 KB system RAM blocks, PRAMC_0 and
 * PRAMC_1, and a 1088 KB system SRAM total on the features
 * list. No opened row is one 512 KB region, and the size was
 * not changed.
 *
 * Requirements:
 *   MISSING - Derived device-specific requirement requires formal
 *   allocation.
 *
 * References:
 *   STMicroelectronics:
 *     chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf
 *     Document: DS12304
 *     Revision: Rev 5
 *     Date: June 2021
 *     Section: Table 2 Features list
 *     Page: 8
 *     PDF Page: 8
 *     System SRAM is 1088 KB, including 256 KB of standby RAM,
 *     for SPC58EHx and SPC58NHx.
 *     Section: Table 76 RAM Options triple core
 *     Page: 136
 *     PDF Page: 136
 *     SPC58NH92 PRAMC_0 is 256 KB at 0x40028000 through
 *     0x40067FFF. PRAMC_1 is 256 KB at 0x40068000 through
 *     0x400A7FFF. The total printed for that column is 1280 KB,
 *     including tightly coupled memory.
 *     chips/SPC58 H Line Reference Manual [RM0452].pdf
 *     Document: RM0452
 *     Revision: Rev 4
 *     Date: June 2021
 *     Section: 5.2 Table 7 System and stand-by RAM memory map
 *     Page: 79
 *     PDF Page: 79
 *     The same two 256 KB addresses are printed for SPC58xHx.
 *     This page does not print SPC58NH92.
 *
 * Applicability:
 *   Chip: SPC58NH92 in DS12304 Table 76. RM0452 describes
 *   SPC58xHx.
 *   Silicon: unavailable
 *   Core: e200z4256n3 is the application core named above.
 *   Restrictions: The symbol stays 0x80000.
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
__SRAM_SIZE = 0x80000;
/* app_entry is 0x01000000. That address is the start of a
 * 128 KB code flash block on the SPC58xH92 column and in
 * RM0452 Table 6, where it is block8. Table 127 searches
 * this address fourth, after 0x00FC0000. The assignment was
 * not changed.
 *
 * Requirements:
 *   MISSING - Derived device-specific requirement requires formal
 *   allocation.
 *
 * References:
 *   STMicroelectronics:
 *     chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf
 *     Document: DS12304
 *     Revision: Rev 5
 *     Date: June 2021
 *     Section: Table 74 Code Flash Options FOTA; Table 75 Code Flash Options contiguous
 *     Page: 133, 135
 *     PDF Page: 133, 135
 *     The SPC58xH92 column prints 128 KB from 0x01000000
 *     through 0x0101FFFF. The column header is SPC58xH92,
 *     not the orderable SPC58NH92.
 *     chips/SPC58 H Line Reference Manual [RM0452].pdf
 *     Document: RM0452
 *     Revision: Rev 4
 *     Date: June 2021
 *     Section: 5.1 Table 6 Flash memory map
 *     Page: 77
 *     PDF Page: 77
 *     0x01000000 through 0x0101FFFF is 128 KB Code Flash
 *     block8. This page names SPC58xHx.
 *     Section: 8.3.12 Table 127 SSCM boot record search
 *     Page: 312
 *     PDF Page: 312
 *     Search order 4 is 0x01000000, Flash 128 KB Code Block 0.
 *
 * Applicability:
 *   Chip: SPC58xH92 column in DS12304. RM0452 describes
 *   SPC58xHx.
 *   Silicon: unavailable
 *   Core: e200z4256n3 is the application core named above.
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
    /* flash_rchw starts at 0x00FC0000. Table 6 and the
     * SPC58xH92 flash column call that address the start of a
     * 16 KB code flash block, and Table 127 searches it first.
     * The origin was not changed.
     *
     * Requirements:
     *   MISSING - Derived device-specific requirement requires formal
     *   allocation.
     *
     * References:
     *   STMicroelectronics:
     *     chips/SPC58 H Line Reference Manual [RM0452].pdf
     *     Document: RM0452
     *     Revision: Rev 4
     *     Date: June 2021
     *     Section: 5.1 Table 6 Flash memory map
     *     Page: 77
     *     PDF Page: 77
     *     0x00FC0000 through 0x00FC3FFF is 16 KB Code Flash
     *     block0. This page names SPC58xHx.
     *     Section: 8.3.12 Table 127 SSCM boot record search
     *     Page: 312
     *     PDF Page: 312
     *     Search order 0 is 0x00FC0000, Flash 16 KB Code Block 0,
     *     parameter RCHW_LOC_0.
     *     chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf
     *     Document: DS12304
     *     Revision: Rev 5
     *     Date: June 2021
     *     Section: Table 74 Code Flash Options FOTA
     *     Page: 133
     *     PDF Page: 133
     *     The SPC58xH92 column prints 16 KB from 0x00FC0000
     *     through 0x00FC3FFF.
     *
     * Applicability:
     *   Chip: SPC58xHx in RM0452. The DS12304 column is
     *   SPC58xH92.
     *   Silicon: unavailable
     *   Core: e200z4256n3 is the application core named above.
     *   Restrictions: The origin stays 0x00FC0000.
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
    /* flash_rchw LENGTH is 0x8. Table 126 prints a boot-record
     * tag at offset 0x0 and the application start address at
     * offset 0x4. It does not print a record length of 8. The
     * length was not changed.
     *
     * Requirements:
     *   MISSING - Derived device-specific requirement requires formal
     *   allocation.
     *
     * References:
     *   STMicroelectronics:
     *     chips/SPC58 H Line Reference Manual [RM0452].pdf
     *     Document: RM0452
     *     Revision: Rev 4
     *     Date: June 2021
     *     Section: 8.3.12.2.2 Table 126 Boot record structure searched by the SSCM
     *     Page: 312
     *     PDF Page: 312
     *     Offset 0x0 is the SSCM boot record tag 0x5A, with a
     *     reserved field on the same row. Offset 0x4 is the
     *     application start address. This page names the SPC58
     *     manual and does not print SPC58NH92.
     *
     * Applicability:
     *   Chip: SPC58xHx in RM0452.
     *   Silicon: unavailable
     *   Core: e200z4256n3 is the application core named above.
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
    flash_rchw : ORIGIN = 0x00FC0000, LENGTH = 0x8
    /* m_text starts at 0x01000000. That address is the start of
     * 128 KB Code Flash block8 in RM0452 Table 6 and of a 128 KB
     * block in the SPC58xH92 column. The origin was not changed.
     *
     * Requirements:
     *   MISSING - Derived device-specific requirement requires formal
     *   allocation.
     *
     * References:
     *   STMicroelectronics:
     *     chips/SPC58 H Line Reference Manual [RM0452].pdf
     *     Document: RM0452
     *     Revision: Rev 4
     *     Date: June 2021
     *     Section: 5.1 Table 6 Flash memory map
     *     Page: 77
     *     PDF Page: 77
     *     0x01000000 through 0x0101FFFF is 128 KB Code Flash
     *     block8. This page names SPC58xHx.
     *     chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf
     *     Document: DS12304
     *     Revision: Rev 5
     *     Date: June 2021
     *     Section: Table 75 Code Flash Options contiguous
     *     Page: 135
     *     PDF Page: 135
     *     The SPC58xH92 column prints 128 KB from 0x01000000
     *     through 0x0101FFFF.
     *
     * Applicability:
     *   Chip: SPC58xHx in RM0452. The DS12304 column is
     *   SPC58xH92.
     *   Silicon: unavailable
     *   Core: e200z4256n3 is the application core named above.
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
    /* m_text LENGTH is 0x200000. From 0x01000000 through
     * 0x011FFFFF, Table 6 and the SPC58xH92 column print
     * contiguous code flash, and the last 256 KB is in another
     * RWW partition. The length was not changed.
     *
     * Requirements:
     *   MISSING - Derived device-specific requirement requires formal
     *   allocation.
     *
     * References:
     *   STMicroelectronics:
     *     chips/SPC58 H Line Reference Manual [RM0452].pdf
     *     Document: RM0452
     *     Revision: Rev 4
     *     Date: June 2021
     *     Section: 5.1 Table 6 Flash memory map
     *     Page: 77, 78
     *     PDF Page: 77, 78
     *     Code flash rows run from 0x01000000 through
     *     0x011BFFFF in partition 0-1, then 0x011C0000 through
     *     0x011FFFFF is 256 KB in partition 0-4. This page names
     *     SPC58xHx.
     *     chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf
     *     Document: DS12304
     *     Revision: Rev 5
     *     Date: June 2021
     *     Section: Table 75 Code Flash Options contiguous
     *     Page: 135
     *     PDF Page: 135
     *     The SPC58xH92 column prints those same rows, including
     *     256 KB from 0x011C0000 through 0x011FFFFF.
     *
     * Applicability:
     *   Chip: SPC58xHx in RM0452. The DS12304 column is
     *   SPC58xH92.
     *   Silicon: unavailable
     *   Core: e200z4256n3 is the application core named above.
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
    /* m_data starts at 0x40000000. Table 5 starts System RAM
     * there, and Table 7 marks 0x40000000 through 0x40017FFF
     * Reserved. Table 76 starts SPC58NH92 PRAMC_0 at
     * 0x40028000. The origin was not changed.
     *
     * Requirements:
     *   MISSING - Derived device-specific requirement requires formal
     *   allocation.
     *
     * References:
     *   STMicroelectronics:
     *     chips/SPC58 H Line Reference Manual [RM0452].pdf
     *     Document: RM0452
     *     Revision: Rev 4
     *     Date: June 2021
     *     Section: 5 Table 5 Overview Memory Map
     *     Page: 76
     *     PDF Page: 76
     *     0x40000000 through 0x407FFFFF is System RAM.
     *     Section: 5.2 Table 7 System and stand-by RAM memory map
     *     Page: 79
     *     PDF Page: 79
     *     0x40000000 through 0x40017FFF is Reserved.
     *     chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf
     *     Document: DS12304
     *     Revision: Rev 5
     *     Date: June 2021
     *     Section: Table 76 RAM Options triple core
     *     Page: 136
     *     PDF Page: 136
     *     SPC58NH92 PRAMC_0 starts at 0x40028000.
     *
     * Applicability:
     *   Chip: SPC58xHx in RM0452. DS12304 Table 76 names
     *   SPC58NH92.
     *   Silicon: unavailable
     *   Core: e200z4256n3 is the application core named above.
     *   Restrictions: The origin stays 0x40000000.
     *
     * Errata:
     *   UNAVAILABLE. No mask-set errata file was opened.
     *
     * Reference Assessment:
     *   IMPLEMENTATION_MISMATCH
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
    /* m_data LENGTH is 0x80000, which is 512 KB. Table 76
     * gives SPC58NH92 two 256 KB system RAM blocks and a
     * 1088 KB system SRAM total on the features list. No opened
     * row is one 512 KB region. The length was not changed.
     *
     * Requirements:
     *   MISSING - Derived device-specific requirement requires formal
     *   allocation.
     *
     * References:
     *   STMicroelectronics:
     *     chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf
     *     Document: DS12304
     *     Revision: Rev 5
     *     Date: June 2021
     *     Section: Table 76 RAM Options triple core
     *     Page: 136
     *     PDF Page: 136
     *     SPC58NH92 PRAMC_0 and PRAMC_1 are each 256 KB.
     *     Section: Table 2 Features list
     *     Page: 8
     *     PDF Page: 8
     *     System SRAM is 1088 KB, including 256 KB of standby
     *     RAM, for SPC58EHx and SPC58NHx.
     *     chips/SPC58 H Line Reference Manual [RM0452].pdf
     *     Document: RM0452
     *     Revision: Rev 4
     *     Date: June 2021
     *     Section: 5.2 Table 7 System and stand-by RAM memory map
     *     Page: 79
     *     PDF Page: 79
     *     System RAM 0 and System RAM 1 are each 256 KB for
     *     SPC58xHx. This page does not print SPC58NH92.
     *
     * Applicability:
     *   Chip: SPC58NH92 in DS12304 Table 76. RM0452 describes
     *   SPC58xHx.
     *   Silicon: unavailable
     *   Core: e200z4256n3 is the application core named above.
     *   Restrictions: The length stays 0x80000.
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
    m_data : ORIGIN = 0x40000000, LENGTH = 0x80000
}

SECTIONS
{
    .rchw : {
        KEEP(*(.rchw))
    } > flash_rchw

    INCLUDE "sections.ldinc"

    ASSERT(ADDR(.startup) == app_entry, "application entry")
}
