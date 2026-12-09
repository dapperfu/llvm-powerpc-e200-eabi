/* Startup is for the SPC58NH92 lockstep application core.
 * RM0452 says one e200z4256n3 in the processing shell is
 * paired with a safety checker in delayed lock-step, and
 * DS12304 lists SPC58NH92 as an e200z4 device. No address
 * in this file was changed.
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
 *     One e200z4256n3 is paired with a safety checker in
 *     delayed lock-step. This page names SPC58xHx and does
 *     not print SPC58NH92.
 *     chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf
 *     Document: DS12304
 *     Revision: Rev 5
 *     Date: June 2021
 *     Section: Features; ordering information
 *     Page: 1, 2
 *     PDF Page: 1, 2
 *     The features list says e200z4. The ordering table
 *     includes SPC58NH92.
 *
 * Applicability:
 *   Chip: SPC58xHx in RM0452. DS12304 lists SPC58NH92.
 *   Silicon: unavailable
 *   Core: e200z4256n3 on the RM0452 page. DS12304 says e200z4.
 *   Restrictions: No instruction was changed.
 *
 * Errata:
 *   UNAVAILABLE. No mask-set errata file was opened.
 *
 * Reference Assessment:
 *   SINGLE_PARTIAL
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
