/* MPC5744P lockstep application core e200z4251n3.
   Memory map: MPC5744PRM Rev. 6.1 Table 2-6 (addendum overview).
   Boot sector RCHW at 0x00FA0000 (boot location 2). Code in large flash
   at 0x01000000. System RAM 0x40000000, 384 KB. Lockstep checker has no
   separate ELF. */

OUTPUT_FORMAT(elf32-powerpc)
OUTPUT_ARCH(powerpc)
ENTRY(_start)

__STACK_SIZE = 4096;
__SRAM_BASE_ADDR = 0x40000000;
__SRAM_SIZE = 0x60000;
app_entry = 0x01000000;

MEMORY
{
    flash_rchw : ORIGIN = 0x00FA0000, LENGTH = 0x8
    m_text : ORIGIN = 0x01000000, LENGTH = 0x200000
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
