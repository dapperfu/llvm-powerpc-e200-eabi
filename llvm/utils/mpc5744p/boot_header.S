/* Reset Configuration Half-Word for MPC5744P boot location 2 (0x00FA0000).
   MPC5744PRM Rev. 6: BOOT_ID 0x5A, VLE bit set; start address at offset 4. */

	.section .rchw, "a", @progbits
	.globl RCHW
RCHW:
	.short 0x015A
	.short 0
	.long app_entry
