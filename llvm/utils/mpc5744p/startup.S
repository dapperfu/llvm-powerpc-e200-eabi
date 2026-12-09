/* Startup is for the MPC5744P lockstep application core.
 * Section 14.1 says Main Core_0 uses an e200z4251n3 and
 * Checker Core_0s, an e200z424, runs in lock step with it.
 * No address in this file was changed.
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
 *     Section: 14.1 Introduction
 *     Page: 355
 *     PDF Page: 717
 *     Main Core_0 uses an e200z4251n3 core. Checker Core_0s
 *     is an e200z424 and operates in lock step with Main
 *     Core_0. The chapter title on this page says e200z4d.
 *
 * Applicability:
 *   Chip: MPC5744P
 *   Silicon: unavailable
 *   Core: e200z4251n3. Checker e200z424.
 *   Restrictions: No instruction was changed.
 *
 * Errata:
 *   UNAVAILABLE. No mask-set errata file was opened.
 *
 * Reference Assessment:
 *   SINGLE_VERIFIED
 *
 * Verification:
 *   No instruction was changed. This commit did not run a test.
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

	e_lis 13, _SDA_BASE_@h
	e_or2i 13, _SDA_BASE_@l
	e_lis 1, _stack@h
	e_or2i 1, _stack@l
	e_bl main
hang:
	e_b hang
