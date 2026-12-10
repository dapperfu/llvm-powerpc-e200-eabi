/* Records the e200 behavior covered by startup.
 * [Req: SRS227]
 */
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

	/* MC_ME starts at 0xFFFB8000. The printed offsets are 4h,
	 * 1C8h, 1E8h, 1CAh, and 1ECh. MPC5748G.h revision 4.0.00
	 * was not opened. The instructions were not changed.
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
	 *     Section: Table 3-5 Peripheral Bridge A memory map
	 *     Page: 132
	 *     PDF Page: 132
	 *     0xFFFB8000 through 0xFFFBBFFF is 16 KB MC_ME.
	 *     chips/MPC5748G Reference Manual [MPC5748GRM].pdf
	 *     Document: MPC5748G Reference Manual
	 *     Revision: Rev. 7.1
	 *     Date: 01/2019
	 *     Section: 38.3.2 Mode Control Register (MC_ME_MCTL)
	 *     Page: 1096
	 *     PDF Page: 1096
	 *     Address is FFFB_8000h base + 4h offset.
	 *     chips/MPC5748G Reference Manual [MPC5748GRM].pdf
	 *     Document: MPC5748G Reference Manual
	 *     Revision: Rev. 7.1
	 *     Date: 01/2019
	 *     Section: 38.3.91 Core2 Control Register (MC_ME_CCTL2)
	 *     Page: 1211
	 *     PDF Page: 1211
	 *     Address is base + 1C8h offset.
	 *     chips/MPC5748G Reference Manual [MPC5748GRM].pdf
	 *     Document: MPC5748G Reference Manual
	 *     Revision: Rev. 7.1
	 *     Date: 01/2019
	 *     Section: 38.3.94 CORE2 Address Register (MC_ME_CADDR2)
	 *     Page: 1216
	 *     PDF Page: 1216
	 *     Address is base + 1E8h offset.
	 *     chips/MPC5748G Reference Manual [MPC5748GRM].pdf
	 *     Document: MPC5748G Reference Manual
	 *     Revision: Rev. 7.1
	 *     Date: 01/2019
	 *     Section: 38.3.92 Core3 Control Register (MC_ME_CCTL3)
	 *     Page: 1213
	 *     PDF Page: 1213
	 *     Address is base + 1CAh offset.
	 *     chips/MPC5748G Reference Manual [MPC5748GRM].pdf
	 *     Document: MPC5748G Reference Manual
	 *     Revision: Rev. 7.1
	 *     Date: 01/2019
	 *     Section: 38.3.95 CORE3 Address Register (MC_ME_CADDR3)
	 *     Page: 1217
	 *     PDF Page: 1217
	 *     Address is base + 1ECh offset.
	 *
	 * Applicability:
	 *   Chip: MPC5748G
	 *   Silicon: unavailable
	 *   Core: These registers are named Core2 and Core3.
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
	/* 0xFFFB is the high half of the MC_ME base. Table 3-5
	 * starts MC_ME at 0xFFFB8000. The immediate was not
	 * changed.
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
	 *     Section: Table 3-5 Peripheral Bridge A memory map
	 *     Page: 132
	 *     PDF Page: 132
	 *     0xFFFB8000 through 0xFFFBBFFF is 16 KB MC_ME.
	 *
	 * Applicability:
	 *   Chip: MPC5748G
	 *   Silicon: unavailable
	 *   Core: The row does not name a core.
	 *   Restrictions: The immediate stays 0xFFFB.
	 *
	 * Errata:
	 *   UNAVAILABLE. No mask-set errata file was opened.
	 *
	 * Reference Assessment:
	 *   SINGLE_VERIFIED
	 *
	 * Verification:
	 *   The immediate was not changed. This commit did not
	 *   run a test.
	 *
	 * Functional Safety:
	 *   Objective: ASIL-D / SIL 4 tool qualification support.
	 *   Evidence: Device-to-core configuration traceability.
	 *   Review: AI-assisted reference check only. Independent human
	 *   review is outstanding.
	 */
	e_lis 3, 0xFFFB
	/* 0x8000 is the low half of the MC_ME base. Table 3-5
	 * starts MC_ME at 0xFFFB8000. The immediate was not
	 * changed.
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
	 *     Section: Table 3-5 Peripheral Bridge A memory map
	 *     Page: 132
	 *     PDF Page: 132
	 *     0xFFFB8000 through 0xFFFBBFFF is 16 KB MC_ME.
	 *
	 * Applicability:
	 *   Chip: MPC5748G
	 *   Silicon: unavailable
	 *   Core: The row does not name a core.
	 *   Restrictions: The immediate stays 0x8000.
	 *
	 * Errata:
	 *   UNAVAILABLE. No mask-set errata file was opened.
	 *
	 * Reference Assessment:
	 *   SINGLE_VERIFIED
	 *
	 * Verification:
	 *   The immediate was not changed. This commit did not
	 *   run a test.
	 *
	 * Functional Safety:
	 *   Objective: ASIL-D / SIL 4 tool qualification support.
	 *   Evidence: Device-to-core configuration traceability.
	 *   Review: AI-assisted reference check only. Independent human
	 *   review is outstanding.
	 */
	e_or2i 3, 0x8000
	/* 0x00FE is written to CCTL2. Section 38.3.91 names the
	 * SAFE, DRUN, and RUNx bits and does not print 0x00FE.
	 * The immediate was not changed.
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
	 *     Section: 38.3.91 Core2 Control Register (MC_ME_CCTL2)
	 *     Page: 1211
	 *     PDF Page: 1211
	 *     The page names STOP0, RUN3, RUN2, RUN1, RUN0, DRUN,
	 *     and SAFE. It does not print 0x00FE.
	 *
	 * Applicability:
	 *   Chip: MPC5748G
	 *   Silicon: unavailable
	 *   Core: The register is named Core2.
	 *   Restrictions: The immediate stays 0x00FE.
	 *
	 * Errata:
	 *   UNAVAILABLE. No mask-set errata file was opened.
	 *
	 * Reference Assessment:
	 *   SINGLE_PARTIAL
	 *
	 * Verification:
	 *   The immediate was not changed. This commit did not
	 *   run a test.
	 *
	 * Functional Safety:
	 *   Objective: ASIL-D / SIL 4 tool qualification support.
	 *   Evidence: Device-to-core configuration traceability.
	 *   Review: AI-assisted reference check only. Independent human
	 *   review is outstanding.
	 */
	e_li 4, 0x00FE
	/* 456 is the CCTL2 offset. Section 38.3.91 prints base +
	 * 1C8h. The displacement was not changed.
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
	 *     Section: 38.3.91 Core2 Control Register (MC_ME_CCTL2)
	 *     Page: 1211
	 *     PDF Page: 1211
	 *     Address is FFFB_8000h base + 1C8h offset.
	 *
	 * Applicability:
	 *   Chip: MPC5748G
	 *   Silicon: unavailable
	 *   Core: The register is named Core2.
	 *   Restrictions: The displacement stays 456.
	 *
	 * Errata:
	 *   UNAVAILABLE. No mask-set errata file was opened.
	 *
	 * Reference Assessment:
	 *   SINGLE_VERIFIED
	 *
	 * Verification:
	 *   The displacement was not changed. This commit did not
	 *   run a test.
	 *
	 * Functional Safety:
	 *   Objective: ASIL-D / SIL 4 tool qualification support.
	 *   Evidence: Device-to-core configuration traceability.
	 *   Review: AI-assisted reference check only. Independent human
	 *   review is outstanding.
	 */
	e_sth 4, 456(3)
	e_lis 4, core1_entry@h
	e_or2i 4, core1_entry@l
	/* The immediate is 1. Section 38.3.94 prints RMC bit 31
	 * as 1 when Z4B is reset on the next mode change. The
	 * immediate was not changed.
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
	 *     Section: 38.3.94 CORE2 Address Register (MC_ME_CADDR2)
	 *     Page: 1216
	 *     PDF Page: 1216
	 *     RMC bit 31 equal to 1 resets Z4B on the next mode
	 *     change that runs the core. Equal to 0 does not.
	 *
	 * Applicability:
	 *   Chip: MPC5748G
	 *   Silicon: unavailable
	 *   Core: The field description names Z4B.
	 *   Restrictions: The immediate stays 1.
	 *
	 * Errata:
	 *   UNAVAILABLE. No mask-set errata file was opened.
	 *
	 * Reference Assessment:
	 *   SINGLE_VERIFIED
	 *
	 * Verification:
	 *   The immediate was not changed. This commit did not
	 *   run a test.
	 *
	 * Functional Safety:
	 *   Objective: ASIL-D / SIL 4 tool qualification support.
	 *   Evidence: Device-to-core configuration traceability.
	 *   Review: AI-assisted reference check only. Independent human
	 *   review is outstanding.
	 */
	e_add16i 4, 4, 1
	/* 488 is the CADDR2 offset. Section 38.3.94 prints base +
	 * 1E8h. The displacement was not changed.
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
	 *     Section: 38.3.94 CORE2 Address Register (MC_ME_CADDR2)
	 *     Page: 1216
	 *     PDF Page: 1216
	 *     Address is FFFB_8000h base + 1E8h offset.
	 *
	 * Applicability:
	 *   Chip: MPC5748G
	 *   Silicon: unavailable
	 *   Core: The register is named Core2.
	 *   Restrictions: The displacement stays 488.
	 *
	 * Errata:
	 *   UNAVAILABLE. No mask-set errata file was opened.
	 *
	 * Reference Assessment:
	 *   SINGLE_VERIFIED
	 *
	 * Verification:
	 *   The displacement was not changed. This commit did not
	 *   run a test.
	 *
	 * Functional Safety:
	 *   Objective: ASIL-D / SIL 4 tool qualification support.
	 *   Evidence: Device-to-core configuration traceability.
	 *   Review: AI-assisted reference check only. Independent human
	 *   review is outstanding.
	 */
	e_stw 4, 488(3)
	/* 0x00FE is written to CCTL3. Section 38.3.92 names the
	 * SAFE, DRUN, and RUNx bits and does not print 0x00FE.
	 * The immediate was not changed.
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
	 *     Section: 38.3.92 Core3 Control Register (MC_ME_CCTL3)
	 *     Page: 1213
	 *     PDF Page: 1213
	 *     The page names the SAFE, DRUN, RUNx, STOP0, and
	 *     STANDBY0 bits of MC_ME_CCTL3. It does not print
	 *     0x00FE.
	 *
	 * Applicability:
	 *   Chip: MPC5748G
	 *   Silicon: unavailable
	 *   Core: The register is named Core3.
	 *   Restrictions: The immediate stays 0x00FE.
	 *
	 * Errata:
	 *   UNAVAILABLE. No mask-set errata file was opened.
	 *
	 * Reference Assessment:
	 *   SINGLE_PARTIAL
	 *
	 * Verification:
	 *   The immediate was not changed. This commit did not
	 *   run a test.
	 *
	 * Functional Safety:
	 *   Objective: ASIL-D / SIL 4 tool qualification support.
	 *   Evidence: Device-to-core configuration traceability.
	 *   Review: AI-assisted reference check only. Independent human
	 *   review is outstanding.
	 */
	e_li 4, 0x00FE
	/* 458 is the CCTL3 offset. Section 38.3.92 prints base +
	 * 1CAh. The displacement was not changed.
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
	 *     Section: 38.3.92 Core3 Control Register (MC_ME_CCTL3)
	 *     Page: 1213
	 *     PDF Page: 1213
	 *     Address is FFFB_8000h base + 1CAh offset.
	 *
	 * Applicability:
	 *   Chip: MPC5748G
	 *   Silicon: unavailable
	 *   Core: The register is named Core3.
	 *   Restrictions: The displacement stays 458.
	 *
	 * Errata:
	 *   UNAVAILABLE. No mask-set errata file was opened.
	 *
	 * Reference Assessment:
	 *   SINGLE_VERIFIED
	 *
	 * Verification:
	 *   The displacement was not changed. This commit did not
	 *   run a test.
	 *
	 * Functional Safety:
	 *   Objective: ASIL-D / SIL 4 tool qualification support.
	 *   Evidence: Device-to-core configuration traceability.
	 *   Review: AI-assisted reference check only. Independent human
	 *   review is outstanding.
	 */
	e_sth 4, 458(3)
	e_lis 4, core2_entry@h
	e_or2i 4, core2_entry@l
	/* The immediate is 1. Section 38.3.95 prints RMC bit 31
	 * as 1 when Z2 is reset on the next mode change. The
	 * immediate was not changed.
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
	 *     Section: 38.3.95 CORE3 Address Register (MC_ME_CADDR3)
	 *     Page: 1217
	 *     PDF Page: 1217
	 *     RMC bit 31 equal to 1 resets Z2 on the next mode
	 *     change that runs the core. Equal to 0 does not.
	 *
	 * Applicability:
	 *   Chip: MPC5748G
	 *   Silicon: unavailable
	 *   Core: The field description names Z2.
	 *   Restrictions: The immediate stays 1.
	 *
	 * Errata:
	 *   UNAVAILABLE. No mask-set errata file was opened.
	 *
	 * Reference Assessment:
	 *   SINGLE_VERIFIED
	 *
	 * Verification:
	 *   The immediate was not changed. This commit did not
	 *   run a test.
	 *
	 * Functional Safety:
	 *   Objective: ASIL-D / SIL 4 tool qualification support.
	 *   Evidence: Device-to-core configuration traceability.
	 *   Review: AI-assisted reference check only. Independent human
	 *   review is outstanding.
	 */
	e_add16i 4, 4, 1
	/* 492 is the CADDR3 offset. Section 38.3.95 prints base +
	 * 1ECh. The displacement was not changed.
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
	 *     Section: 38.3.95 CORE3 Address Register (MC_ME_CADDR3)
	 *     Page: 1217
	 *     PDF Page: 1217
	 *     Address is FFFB_8000h base + 1ECh offset.
	 *
	 * Applicability:
	 *   Chip: MPC5748G
	 *   Silicon: unavailable
	 *   Core: The register is named Core3.
	 *   Restrictions: The displacement stays 492.
	 *
	 * Errata:
	 *   UNAVAILABLE. No mask-set errata file was opened.
	 *
	 * Reference Assessment:
	 *   SINGLE_VERIFIED
	 *
	 * Verification:
	 *   The displacement was not changed. This commit did not
	 *   run a test.
	 *
	 * Functional Safety:
	 *   Objective: ASIL-D / SIL 4 tool qualification support.
	 *   Evidence: Device-to-core configuration traceability.
	 *   Review: AI-assisted reference check only. Independent human
	 *   review is outstanding.
	 */
	e_stw 4, 492(3)
	/* Displacement 4 is the MC_ME_MCTL offset. Section 38.3.2
	 * prints base + 4h. The displacement was not changed.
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
	 *     Section: 38.3.2 Mode Control Register (MC_ME_MCTL)
	 *     Page: 1096
	 *     PDF Page: 1096
	 *     Address: FFFB_8000h base + 4h offset = FFFB_8004h.
	 *
	 * Applicability:
	 *   Chip: MPC5748G
	 *   Silicon: unavailable
	 *   Core: The register does not name a core.
	 *   Restrictions: The displacement stays 4.
	 *
	 * Errata:
	 *   UNAVAILABLE. No mask-set errata file was opened.
	 *
	 * Reference Assessment:
	 *   SINGLE_VERIFIED
	 *
	 * Verification:
	 *   The displacement was not changed. This commit did not
	 *   run a test.
	 *
	 * Functional Safety:
	 *   Objective: ASIL-D / SIL 4 tool qualification support.
	 *   Evidence: Device-to-core configuration traceability.
	 *   Review: AI-assisted reference check only. Independent human
	 *   review is outstanding.
	 */
	e_lwz 5, 4(3)
	/* The shift count is 16. Section 38.3.2 prints the
	 * control key at bits 16-31 and does not print a shift
	 * count. The count was not changed.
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
	 *     Section: 38.3.2 Mode Control Register (MC_ME_MCTL)
	 *     Page: 1097
	 *     PDF Page: 1097
	 *     Bits 16-31 are the control key. KEY is 0x5AF0 and
	 *     the inverted key is 0xA50F.
	 *
	 * Applicability:
	 *   Chip: MPC5748G
	 *   Silicon: unavailable
	 *   Core: The register does not name a core.
	 *   Restrictions: The count stays 16.
	 *
	 * Errata:
	 *   UNAVAILABLE. No mask-set errata file was opened.
	 *
	 * Reference Assessment:
	 *   SINGLE_PARTIAL
	 *
	 * Verification:
	 *   The count was not changed. This commit did not run a
	 *   test.
	 *
	 * Functional Safety:
	 *   Objective: ASIL-D / SIL 4 tool qualification support.
	 *   Evidence: Device-to-core configuration traceability.
	 *   Review: AI-assisted reference check only. Independent human
	 *   review is outstanding.
	 */
	e_srwi 6, 5, 16
	/* The left-shift count is 16. Section 38.3.2 prints the
	 * control key at bits 16-31 and does not print a shift
	 * count. The count was not changed.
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
	 *     Section: 38.3.2 Mode Control Register (MC_ME_MCTL)
	 *     Page: 1097
	 *     PDF Page: 1097
	 *     Bits 16-31 are the control key.
	 *
	 * Applicability:
	 *   Chip: MPC5748G
	 *   Silicon: unavailable
	 *   Core: The register does not name a core.
	 *   Restrictions: The count stays 16.
	 *
	 * Errata:
	 *   UNAVAILABLE. No mask-set errata file was opened.
	 *
	 * Reference Assessment:
	 *   SINGLE_PARTIAL
	 *
	 * Verification:
	 *   The count was not changed. This commit did not run a
	 *   test.
	 *
	 * Functional Safety:
	 *   Objective: ASIL-D / SIL 4 tool qualification support.
	 *   Evidence: Device-to-core configuration traceability.
	 *   Review: AI-assisted reference check only. Independent human
	 *   review is outstanding.
	 */
	e_slwi 6, 6, 16
	/* 0x5AF0 is the MC_ME_MCTL key. Section 38.3.2 prints
	 * KEY 0x5AF0. The immediate was not changed.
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
	 *     Section: 38.3.2 Mode Control Register (MC_ME_MCTL)
	 *     Page: 1096
	 *     PDF Page: 1096
	 *     KEY is 0101101011110000 (0x5AF0).
	 *
	 * Applicability:
	 *   Chip: MPC5748G
	 *   Silicon: unavailable
	 *   Core: The register does not name a core.
	 *   Restrictions: The immediate stays 0x5AF0.
	 *
	 * Errata:
	 *   UNAVAILABLE. No mask-set errata file was opened.
	 *
	 * Reference Assessment:
	 *   SINGLE_VERIFIED
	 *
	 * Verification:
	 *   The immediate was not changed. This commit did not
	 *   run a test.
	 *
	 * Functional Safety:
	 *   Objective: ASIL-D / SIL 4 tool qualification support.
	 *   Evidence: Device-to-core configuration traceability.
	 *   Review: AI-assisted reference check only. Independent human
	 *   review is outstanding.
	 */
	e_or2i 6, 0x5AF0
	/* Displacement 4 is the MC_ME_MCTL offset. Section 38.3.2
	 * prints base + 4h. The displacement was not changed.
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
	 *     Section: 38.3.2 Mode Control Register (MC_ME_MCTL)
	 *     Page: 1096
	 *     PDF Page: 1096
	 *     Address: FFFB_8000h base + 4h offset = FFFB_8004h.
	 *
	 * Applicability:
	 *   Chip: MPC5748G
	 *   Silicon: unavailable
	 *   Core: The register does not name a core.
	 *   Restrictions: The displacement stays 4.
	 *
	 * Errata:
	 *   UNAVAILABLE. No mask-set errata file was opened.
	 *
	 * Reference Assessment:
	 *   SINGLE_VERIFIED
	 *
	 * Verification:
	 *   The displacement was not changed. This commit did not
	 *   run a test.
	 *
	 * Functional Safety:
	 *   Objective: ASIL-D / SIL 4 tool qualification support.
	 *   Evidence: Device-to-core configuration traceability.
	 *   Review: AI-assisted reference check only. Independent human
	 *   review is outstanding.
	 */
	e_stw 6, 4(3)
	/* The second right-shift count is 16. Section 38.3.2
	 * prints the control key at bits 16-31 and does not print
	 * a shift count. The count was not changed.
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
	 *     Section: 38.3.2 Mode Control Register (MC_ME_MCTL)
	 *     Page: 1097
	 *     PDF Page: 1097
	 *     Bits 16-31 are the control key.
	 *
	 * Applicability:
	 *   Chip: MPC5748G
	 *   Silicon: unavailable
	 *   Core: The register does not name a core.
	 *   Restrictions: The count stays 16.
	 *
	 * Errata:
	 *   UNAVAILABLE. No mask-set errata file was opened.
	 *
	 * Reference Assessment:
	 *   SINGLE_PARTIAL
	 *
	 * Verification:
	 *   The count was not changed. This commit did not run a
	 *   test.
	 *
	 * Functional Safety:
	 *   Objective: ASIL-D / SIL 4 tool qualification support.
	 *   Evidence: Device-to-core configuration traceability.
	 *   Review: AI-assisted reference check only. Independent human
	 *   review is outstanding.
	 */
	e_srwi 6, 5, 16
	/* The second left-shift count is 16. Section 38.3.2
	 * prints the control key at bits 16-31 and does not print
	 * a shift count. The count was not changed.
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
	 *     Section: 38.3.2 Mode Control Register (MC_ME_MCTL)
	 *     Page: 1097
	 *     PDF Page: 1097
	 *     Bits 16-31 are the control key.
	 *
	 * Applicability:
	 *   Chip: MPC5748G
	 *   Silicon: unavailable
	 *   Core: The register does not name a core.
	 *   Restrictions: The count stays 16.
	 *
	 * Errata:
	 *   UNAVAILABLE. No mask-set errata file was opened.
	 *
	 * Reference Assessment:
	 *   SINGLE_PARTIAL
	 *
	 * Verification:
	 *   The count was not changed. This commit did not run a
	 *   test.
	 *
	 * Functional Safety:
	 *   Objective: ASIL-D / SIL 4 tool qualification support.
	 *   Evidence: Device-to-core configuration traceability.
	 *   Review: AI-assisted reference check only. Independent human
	 *   review is outstanding.
	 */
	e_slwi 6, 6, 16
	/* 0xA50F is the inverted MC_ME_MCTL key. Section 38.3.2
	 * prints INVERTED KEY 0xA50F. The immediate was not
	 * changed.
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
	 *     Section: 38.3.2 Mode Control Register (MC_ME_MCTL)
	 *     Page: 1096
	 *     PDF Page: 1096
	 *     INVERTED KEY is 1010010100001111 (0xA50F).
	 *
	 * Applicability:
	 *   Chip: MPC5748G
	 *   Silicon: unavailable
	 *   Core: The register does not name a core.
	 *   Restrictions: The immediate stays 0xA50F.
	 *
	 * Errata:
	 *   UNAVAILABLE. No mask-set errata file was opened.
	 *
	 * Reference Assessment:
	 *   SINGLE_VERIFIED
	 *
	 * Verification:
	 *   The immediate was not changed. This commit did not
	 *   run a test.
	 *
	 * Functional Safety:
	 *   Objective: ASIL-D / SIL 4 tool qualification support.
	 *   Evidence: Device-to-core configuration traceability.
	 *   Review: AI-assisted reference check only. Independent human
	 *   review is outstanding.
	 */
	e_or2i 6, 0xA50F
	/* Displacement 4 is the MC_ME_MCTL offset. Section 38.3.2
	 * prints base + 4h. The displacement was not changed.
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
	 *     Section: 38.3.2 Mode Control Register (MC_ME_MCTL)
	 *     Page: 1096
	 *     PDF Page: 1096
	 *     Address: FFFB_8000h base + 4h offset = FFFB_8004h.
	 *
	 * Applicability:
	 *   Chip: MPC5748G
	 *   Silicon: unavailable
	 *   Core: The register does not name a core.
	 *   Restrictions: The displacement stays 4.
	 *
	 * Errata:
	 *   UNAVAILABLE. No mask-set errata file was opened.
	 *
	 * Reference Assessment:
	 *   SINGLE_VERIFIED
	 *
	 * Verification:
	 *   The displacement was not changed. This commit did not
	 *   run a test.
	 *
	 * Functional Safety:
	 *   Objective: ASIL-D / SIL 4 tool qualification support.
	 *   Evidence: Device-to-core configuration traceability.
	 *   Review: AI-assisted reference check only. Independent human
	 *   review is outstanding.
	 */
	e_stw 6, 4(3)
#endif

	e_lis 13, _SDA_BASE_@h
	e_or2i 13, _SDA_BASE_@l
	e_lis 1, _stack@h
	e_or2i 1, _stack@l
	e_bl MAIN
hang:
	e_b hang
