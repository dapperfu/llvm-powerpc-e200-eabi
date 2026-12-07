/* Implements: SRS226 */
/* Core 2. MPC5748GDS Rev. 6 Table 2, the last eight 256 KB blocks from 0x01380000.
   SRAM is the Table 4 window at 0x40080000, 256 KB. */

OUTPUT_FORMAT(elf32-powerpc)
OUTPUT_ARCH(powerpc)
ENTRY(_start)

__STACK_SIZE = 4096;
core2_entry = 0x01380000;
__SRAM_BASE_ADDR = 0x40080000;
__SRAM_SIZE = 0x40000;

MEMORY
{
    m_text : ORIGIN = 0x01380000, LENGTH = 0x200000
    m_data : ORIGIN = 0x40080000, LENGTH = 0x40000
}

SECTIONS
{
    INCLUDE "sections.ldinc"
    ASSERT(ADDR(.startup) == core2_entry, "core 2 entry")
}
