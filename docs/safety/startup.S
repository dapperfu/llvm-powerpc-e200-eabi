/*
 * Purpose: Establish the machine state that compiled code assumes at entry to main.
 * Rationale: The instructions are the VLE forms named by the start-up contract, so the file can be read from that document alone.
 * Assumptions: The link defines the symbols the contract names, and __stack_top is 16-byte aligned.
 * Constraints: No device address, no operating-system argument vector, and no instruction copied from another toolchain's start-up file. A soft-float image omits the three instructions that set MSR bit 38.
 * Reference: Req: SRS142, IRS045, /keg/cursor/.cursor/plans/startup_and_stack_use_ffadfe5b.plan.md
 * Reference: docs/safety/startup-contract.md
 * Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, mfmsr, mtmsr, e_or2is, e_lis, e_add16i, e_lwz, e_lbz, e_stw, e_stb, se_cmpl, se_bc, se_b, se_mflr, se_mtctr, se_bctrl, se_li, e_bl
 */

.section .text, "ax", @progbits
.globl _start
.type _start, @function
.align 4

.weak __data_start
.weak __data_end
.weak __data_load_start

_start:
	# MSR[SPV], also called MSR[SPE]. Bit 38 is bit 6 of the 32-bit MSR image.
	# Omit these three instructions when the image does not execute an SPE
	# or embedded floating-point instruction.
	mfmsr 3
	e_or2is 3, 0x0200
	mtmsr 3

	# r1 points at a 32-byte frame. The word at r1 is a zero back chain.
	e_lis 1, __stack_top@ha
	e_add16i 1, 1, __stack_top@l
	e_add16i 1, 1, -32
	e_lis 7, 0
	e_stw 7, 0(1)
	e_stw 7, 4(1)
	e_stw 24, 24(1)
	e_stw 25, 28(1)

	# r13 is _SDA_BASE_. r2 is _SDA2_BASE_, which the linker sets to 0 when
	# .sdata2 and .sbss2 are absent.
	e_lis 13, _SDA_BASE_@ha
	e_add16i 13, 13, _SDA_BASE_@l
	e_lis 2, _SDA2_BASE_@ha
	e_add16i 2, 2, _SDA2_BASE_@l

	# Zero .bss, .sbss, and .sbss2, from __bss_start up to _end.
	e_lis 3, __bss_start@ha
	e_add16i 3, 3, __bss_start@l
	e_lis 4, _end@ha
	e_add16i 4, 4, _end@l
	e_lis 7, 0
.Lbss:
	se_cmpl 3, 4
	se_bc 0, 0, .Lbss_done
	e_stb 7, 0(3)
	e_add16i 3, 3, 1
	se_b .Lbss
.Lbss_done:

	# Copy initialised data only when its load address differs from its
	# run-time address. Equal or undefined weak symbols skip the copy.
	e_lis 3, __data_start@ha
	e_add16i 3, 3, __data_start@l
	e_lis 4, __data_load_start@ha
	e_add16i 4, 4, __data_load_start@l
	se_cmpl 3, 4
	se_bc 1, 2, .Ldata_done
	e_lis 5, __data_end@ha
	e_add16i 5, 5, __data_end@l
.Ldata:
	se_cmpl 3, 5
	se_bc 0, 0, .Ldata_done
	e_lbz 7, 0(4)
	e_stb 7, 0(3)
	e_add16i 3, 3, 1
	e_add16i 4, 4, 1
	se_b .Ldata
.Ldata_done:

	# Call each .init_array pointer, in order. r24 and r25 are preserved
	# by the callees. The link-register save word at 4(r1) belongs to them.
	e_lis 24, __init_array_start@ha
	e_add16i 24, 24, __init_array_start@l
	e_lis 25, __init_array_end@ha
	e_add16i 25, 25, __init_array_end@l
.Linit:
	se_cmpl 24, 25
	se_bc 0, 0, .Linit_done
	e_lwz 3, 0(24)
	se_mtctr 3
	se_bctrl
	e_add16i 24, 24, 4
	se_b .Linit
.Linit_done:

	# No operating system, so the argument count and argument vector are empty.
	se_li 3, 0
	se_li 4, 0
	e_bl main
.Lhalt:
	se_b .Lhalt

.size _start, . - _start
