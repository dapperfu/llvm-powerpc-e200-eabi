/* SPC58NH92 lockstep application core e200z4256n3.
   Memory map: RM0452 Rev. 4 Table 6 (code flash) and system map
   (processor local RAM at 0x40000000). RCHW at the start of code flash
   block0 (0x00FC0000). Lockstep checker has no separate ELF. */

OUTPUT_FORMAT(elf32-powerpc)
OUTPUT_ARCH(powerpc)
ENTRY(_start)

__STACK_SIZE = 4096;
__SRAM_BASE_ADDR = 0x40000000;
__SRAM_SIZE = 0x80000;
app_entry = 0x01000000;

MEMORY
{
    flash_rchw : ORIGIN = 0x00FC0000, LENGTH = 0x8
    m_text : ORIGIN = 0x01000000, LENGTH = 0x200000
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
