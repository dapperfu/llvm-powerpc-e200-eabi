/* Implements: SRS227 */
/* Section 58.1 describes two e200z4204n3 cores and one
 * e200z210n3 core, and it does not number Core 0. The opened
 * RAM table does not print a shared window for one core to
 * start the other two. The startup text was not changed.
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
 *     Section: 58.1 Overview of the e200z210n3 and e200z4204n3 cores
 *     Page: 2867
 *     PDF Page: 2867
 *     Two e200z4204n3 cores at up to 160 MHz and one
 *     e200z210n3 core at up to 80 MHz.
 *     chips/MPC5748G Microcontroller Data Sheet [MPC5748G].pdf
 *     Document: MPC5748G
 *     Revision: Rev. 6
 *     Date: 11/2018
 *     Section: Table 4 RAM Memory Map
 *     Page: 8
 *     PDF Page: 8
 *     The RAM rows do not name a shared window or Core 0.
 *
 * Applicability:
 *   Chip: MPC5748G
 *   Silicon: unavailable
 *   Core: Section 58.1 does not number Core 0.
 *   Restrictions: No instruction was changed.
 *
 * Errata:
 *   UNAVAILABLE. No mask-set errata file was opened.
 *
 * Reference Assessment:
 *   SINGLE_PARTIAL
 *
 * Verification:
 *   No instruction was changed. This commit did not run a
 *   test.
 *
 * Functional Safety:
 *   Objective: ASIL-D / SIL 4 tool qualification support.
 *   Evidence: Device-to-core configuration traceability.
 *   Review: AI-assisted reference check only. Independent human
 *   review is outstanding.
 */

	.section .startup, "ax", @progbits
	.globl _start
_start:
	e_li 0, 0
	e_li 1, 0
	e_li 2, 0
	e_li 3, 0
	e_li 4, 0
	e_li 5, 0
	e_li 6, 0
	e_li 7, 0
	e_li 8, 0
	e_li 9, 0
	e_li 10, 0
	e_li 11, 0
	e_li 12, 0
	e_li 13, 0
	e_li 14, 0
	e_li 15, 0
	e_li 16, 0
	e_li 17, 0
	e_li 18, 0
	e_li 19, 0
	e_li 20, 0
	e_li 21, 0
	e_li 22, 0
	e_li 23, 0
	e_li 24, 0
	e_li 25, 0
	e_li 26, 0
	e_li 27, 0
	e_li 28, 0
	e_li 29, 0
	e_li 30, 0
	e_li 31, 0

	e_lis 3, __SRAM_SIZE@h
	e_or2i 3, __SRAM_SIZE@l
	e_srwi 3, 3, 7
	se_mtctr 3
	e_lis 5, __SRAM_BASE_ADDR@h
	e_or2i 5, __SRAM_BASE_ADDR@l
sram_fill:
	e_stmw 0, 0(5)
	e_addi 5, 5, 128
	e_bdnz sram_fill

	e_lis 3, __DATA_SIZE@ha
	e_or2i 3, __DATA_SIZE@l
	e_cmp16i 3, 0
	e_beq sdata_copy
	se_mtctr 3
	e_lis 10, __DATA_ROM_ADDR@h
	e_or2i 10, __DATA_ROM_ADDR@l
	e_subi 10, 10, 1
	e_lis 5, __DATA_SRAM_ADDR@h
	e_or2i 5, __DATA_SRAM_ADDR@l
	e_subi 5, 5, 1
data_copy:
	e_lbzu 4, 1(10)
	e_stbu 4, 1(5)
	e_bdnz data_copy

sdata_copy:
	e_lis 3, __SDATA_SIZE@ha
	e_or2i 3, __SDATA_SIZE@l
	e_cmp16i 3, 0
	e_beq bss_clear
	se_mtctr 3
	e_lis 10, __SDATA_ROM_ADDR@h
	e_or2i 10, __SDATA_ROM_ADDR@l
	e_subi 10, 10, 1
	e_lis 5, __SDATA_SRAM_ADDR@h
	e_or2i 5, __SDATA_SRAM_ADDR@l
	e_subi 5, 5, 1
sdata_loop:
	e_lbzu 4, 1(10)
	e_stbu 4, 1(5)
	e_bdnz sdata_loop

bss_clear:
	e_lis 3, __BSS_SIZE@ha
	e_or2i 3, __BSS_SIZE@l
	e_cmp16i 3, 0
	e_beq bss_done
	se_mtctr 3
	e_lis 5, __BSS_START@h
	e_or2i 5, __BSS_START@l
	e_subi 5, 5, 1
	e_li 4, 0
bss_loop:
	e_stbu 4, 1(5)
	e_bdnz bss_loop
bss_done:

#ifdef RELEASE_CORES
	e_lis 3, __SHARED_SIZE@h
	e_or2i 3, __SHARED_SIZE@l
	e_srwi 3, 3, 7
	se_mtctr 3
	e_lis 5, __SHARED_BASE@h
	e_or2i 5, __SHARED_BASE@l
shared_fill:
	e_stmw 0, 0(5)
	e_addi 5, 5, 128
	e_bdnz shared_fill

	/* MC_ME at 0xFFFB8000. Offsets are from MPC5748G.h revision 4.0.00
	   in the archived examples: MCTL 4, CCTL[2] 456, CADDR[2] 488,
	   CCTL[3] 458, CADDR[3] 492. */
	e_lis 3, 0xFFFB
	e_or2i 3, 0x8000
	e_li 4, 0x00FE
	e_sth 4, 456(3)
	e_lis 4, core1_entry@h
	e_or2i 4, core1_entry@l
	e_add16i 4, 4, 1
	e_stw 4, 488(3)
	e_li 4, 0x00FE
	e_sth 4, 458(3)
	e_lis 4, core2_entry@h
	e_or2i 4, core2_entry@l
	e_add16i 4, 4, 1
	e_stw 4, 492(3)
	e_lwz 5, 4(3)
	e_srwi 6, 5, 16
	e_slwi 6, 6, 16
	e_or2i 6, 0x5AF0
	e_stw 6, 4(3)
	e_srwi 6, 5, 16
	e_slwi 6, 6, 16
	e_or2i 6, 0xA50F
	e_stw 6, 4(3)
#endif

	e_lis 13, _SDA_BASE_@h
	e_or2i 13, _SDA_BASE_@l
	e_lis 1, _stack@h
	e_or2i 1, _stack@l
	e_bl MAIN
hang:
	e_b hang
