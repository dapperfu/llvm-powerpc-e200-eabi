# One VLE return, so the image is a real instruction stream for either
# MPC5748G processor.
# Implements: SRS208
	.text
	.globl _start
_start:
	se_blr
