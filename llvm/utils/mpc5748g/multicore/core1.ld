/* Implements: SRS226 */
/* Core 1. MPC5748GDS Rev. 6 Table 2, seven 256 KB blocks from 0x011C0000.
   SRAM is the Table 4 window at 0x40040000, 256 KB. */

OUTPUT_FORMAT(elf32-powerpc)
OUTPUT_ARCH(powerpc)
ENTRY(_start)

__STACK_SIZE = 4096;
core1_entry = 0x011C0000;
__SRAM_BASE_ADDR = 0x40040000;
__SRAM_SIZE = 0x40000;

MEMORY
{
    m_text : ORIGIN = 0x011C0000, LENGTH = 0x1C0000
    m_data : ORIGIN = 0x40040000, LENGTH = 0x40000
}

SECTIONS
{
    INCLUDE "sections.ldinc"
    ASSERT(ADDR(.startup) == core1_entry, "core 1 entry")
}
