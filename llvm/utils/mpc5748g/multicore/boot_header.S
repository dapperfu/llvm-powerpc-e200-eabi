/* Implements: IRS060 */
/* Boot header for the core 0 image. The reset words are the linker origins.
   The archived flashrchw.c stored 0x005A000B at 0x00FA0000 when all three
   TURN_ON_CPU macros were set. */

	.section .rchw, "a", @progbits
	.globl RCHW1
RCHW1:
	.long 0x005A000B

	.section .cpu2_reset, "a", @progbits
	.long core2_entry

	.section .cpu0_reset, "a", @progbits
	.long core0_entry

	.section .cpu1_reset, "a", @progbits
	.long core1_entry

	.section .shared, "aw", @nobits
	.space 0x1000
