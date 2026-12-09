/* The opening comment says the MPC5744P reset
 * configuration half-word is for boot location 2 at
 * 0x00FA0000. Section 56.4.5.2 says BOOT_ID 0x5A marks a
 * bootable sector, describes a VLE flag, and takes the
 * application start address from offset 0x04. Table 2-9
 * calls 0x00FA0000 boot location 2 and does not print RCHW.
 *
 * Requirements:
 *   MISSING - Derived device-specific requirement requires formal
 *   allocation.
 *
 * References:
 *   NXP:
 *     chips/MPC5744P Reference Manual [MPC5744PRM].pdf
 *     Document: MPC5744P Reference Manual
 *     Revision: Rev. 6 on the half-word page. Addendum Rev. 2
 *     on the flash map.
 *     Date: 06/2016 on the half-word page. 10/2017 on the
 *     flash map.
 *     Section: 56.4.5.2 Reset Configuration Half-Word
 *     Page: 2233
 *     PDF Page: 2595
 *     BOOT_ID 0x5A means the sector is bootable. A flag
 *     indicates VLE code. A valid BOOT_ID boots from offset
 *     0x04.
 *     Section: 2.3.1.3 Table 2-9 Flash memory map
 *     Page: 85
 *     PDF Page: 86
 *     0x00FA0000 through 0x00FAFFFF is 64 KB high flash
 *     memory block 0, boot location 2. This row does not
 *     print RCHW.
 *
 * Applicability:
 *   Chip: MPC5744P
 *   Silicon: unavailable
 *   Core: e200z4251n3 is the application core named by the
 *   linker comment.
 *   Restrictions: No half-word or address in this file was
 *   changed.
 *
 * Errata:
 *   UNAVAILABLE. No mask-set errata file was opened.
 *
 * Reference Assessment:
 *   SINGLE_PARTIAL
 *
 * Verification:
 *   No instruction or data directive was changed. This commit
 *   did not run a test.
 *
 * Functional Safety:
 *   Objective: ASIL-D / SIL 4 tool qualification support.
 *   Evidence: Device-to-core configuration traceability.
 *   Review: AI-assisted reference check only. Independent human
 *   review is outstanding.
 */

	.section .rchw, "a", @progbits
	.globl RCHW
RCHW:
	.short 0x015A
	.short 0
	.long app_entry
