/* Implements: SRS226 */
/* Implements: IRS060 */
/* Core 0. MPC5748GDS Rev. 6 Table 2, seven 256 KB blocks from 0x01000000.
   Private SRAM is the Table 4 window 0x40000000 less the 4 KB shared slice. */

OUTPUT_FORMAT(elf32-powerpc)
OUTPUT_ARCH(powerpc)
ENTRY(_start)

__STACK_SIZE = 4096;
core0_entry = 0x01000000;
core1_entry = 0x011C0000;
core2_entry = 0x01380000;
__SRAM_BASE_ADDR = 0x40000000;
__SRAM_SIZE = 0x3F000;
__SHARED_BASE = 0x4003F000;
__SHARED_SIZE = 0x1000;

MEMORY
{
    flash_rchw : ORIGIN = 0x00FA0000, LENGTH = 0x4
    cpu2_reset_vec : ORIGIN = 0x00FA0004, LENGTH = 0x4
    cpu0_reset_vec : ORIGIN = 0x00FA0010, LENGTH = 0x4
    cpu1_reset_vec : ORIGIN = 0x00FA0014, LENGTH = 0x4
    m_text : ORIGIN = 0x01000000, LENGTH = 0x1C0000
    m_data : ORIGIN = 0x40000000, LENGTH = 0x3F000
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
