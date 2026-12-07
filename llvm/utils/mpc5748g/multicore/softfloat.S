/* Stub so the core 2 image can resolve the soft-float add. The other images
   do not call it, and --gc-sections drops it there. */

	.text
	.globl __addsf3
__addsf3:
	se_blr
