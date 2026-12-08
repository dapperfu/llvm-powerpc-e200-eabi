/* Reset Configuration Half-Word for SPC58NH92 code flash block0 (0x00FC0000).
   RM0452: BOOT_ID 0x5A, VLE bit set; start address at offset 4. */

	.section .rchw, "a", @progbits
	.globl RCHW
RCHW:
	.short 0x015A
	.short 0
	.long app_entry
