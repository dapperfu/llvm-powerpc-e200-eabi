/* The opening comment says the SPC58NH92 reset
 * configuration half-word sits at code flash block 0,
 * 0x00FC0000. RM0452 says BOOT_ID 0x5A marks a bootable
 * sector, describes a VLE flag, and takes the application
 * start address from offset 0x04. DS12304 lists the
 * SPC58NH92 orderable, and these RM0452 pages do not print it.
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
 *     Section: 61.3.5.2 Reset Configuration Half-Word
 *     Page: 3084
 *     PDF Page: 3084
 *     BOOT_ID 0x5A means the sector is bootable. A flag
 *     indicates VLE code, and it must be 1 when the device
 *     supports only VLE. Other bits are reserved.
 *     Section: 61.3.5.2 Figure 1996
 *     Page: 3085
 *     PDF Page: 3085
 *     A valid BOOT_ID boots from the application start address
 *     at offset 0x04.
 *     Section: 8.3.12 Table 127 SSCM boot record search
 *     Page: 312
 *     PDF Page: 312
 *     The first search address is 0x00FC0000, Flash 16 KB Code
 *     Block 0.
 *     chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf
 *     Document: DS12304
 *     Revision: Rev 5
 *     Date: June 2021
 *     Section: Ordering information
 *     Page: 2
 *     PDF Page: 2
 *     The ordering table includes SPC58NH92. It does not print
 *     the reset configuration half-word.
 *
 * Applicability:
 *   Chip: SPC58xHx in RM0452. DS12304 lists SPC58NH92.
 *   Silicon: unavailable
 *   Core: e200z4256n3 is the lockstep application core named
 *   by the linker comment.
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
	/* 0x015A sets VLE and BOOT_ID 0x5A. Figure 1996 numbers
	 * the half-word from bit 0 at the left through bit 15.
	 * Bit 7 is VLE and bits 8 through 15 are BOOT_ID. The
	 * half-word was not changed.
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
	 *     Section: 61.3.5.2 Figure 1996 Reset Configuration Half-Word
	 *     Page: 3085
	 *     PDF Page: 3085
	 *     Bit 7 is VLE. Bits 8 through 15 are BOOT_ID. Section
	 *     61.3.5.2 on page 3084 says BOOT_ID 0x5A is bootable
	 *     and the VLE flag is 1 when the device supports only
	 *     VLE. This page does not print SPC58NH92.
	 *
	 * Applicability:
	 *   Chip: SPC58xHx in RM0452.
	 *   Silicon: unavailable
	 *   Core: e200z4256n3 is the lockstep application core named
	 *   by the linker comment.
	 *   Restrictions: The half-word stays 0x015A.
	 *
	 * Errata:
	 *   UNAVAILABLE. No mask-set errata file was opened.
	 *
	 * Reference Assessment:
	 *   SINGLE_VERIFIED
	 *
	 * Verification:
	 *   The half-word was not changed. This commit did not run a
	 *   test.
	 *
	 * Functional Safety:
	 *   Objective: ASIL-D / SIL 4 tool qualification support.
	 *   Evidence: Device-to-core configuration traceability.
	 *   Review: AI-assisted reference check only. Independent human
	 *   review is outstanding.
	 */
	.short 0x015A
	.short 0
	/* app_entry is stored at offset 0x04. Section 61.3.5.2
	 * boots from the application start address at that offset
	 * after a valid BOOT_ID. The directive was not changed.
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
	 *     Section: 61.3.5.2 Reset Configuration Half-Word
	 *     Page: 3085
	 *     PDF Page: 3085
	 *     A valid BOOT_ID boots from the application start
	 *     address at offset 0x04 in the boot sector.
	 *     Section: 8.3.12.2.2 Table 126 Boot record structure
	 *     Page: 312
	 *     PDF Page: 312
	 *     Offset 0x4 is the application start address. This
	 *     page does not print SPC58NH92.
	 *
	 * Applicability:
	 *   Chip: SPC58xHx in RM0452.
	 *   Silicon: unavailable
	 *   Core: e200z4256n3 is the lockstep application core named
	 *   by the linker comment.
	 *   Restrictions: The directive stays .long app_entry.
	 *
	 * Errata:
	 *   UNAVAILABLE. No mask-set errata file was opened.
	 *
	 * Reference Assessment:
	 *   SINGLE_VERIFIED
	 *
	 * Verification:
	 *   The directive was not changed. This commit did not run a
	 *   test.
	 *
	 * Functional Safety:
	 *   Objective: ASIL-D / SIL 4 tool qualification support.
	 *   Evidence: Device-to-core configuration traceability.
	 *   Review: AI-assisted reference check only. Independent human
	 *   review is outstanding.
	 */
	.long app_entry
