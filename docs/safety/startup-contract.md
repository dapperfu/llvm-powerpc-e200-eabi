# Start-up contract

This document states the machine state that compiled code assumes at entry to `main`. It is the start-up contract required by SRS142, including the embedded floating-point clause of IRS045. It is not the rest of the safety manual.

`docs/safety/startup.S` is written only from this contract. It is not taken from another toolchain's start-up file.

## Stack pointer

r1 is the stack pointer. The Power Architecture 32-bit Application Binary Interface Supplement 1.0, Embedded, requires the stack pointer to point at the lowest allocated valid stack frame and to remain quadword aligned, which is 16 bytes. The same supplement's frame contains the back-chain word and the link-register save word, padded out to that 16-byte alignment, and a function saves the link register before it calls another function.

The word at r1 is the back chain. The back chain of the first frame is 0, as the e500 Application Binary Interface User's Guide, section 2.6.2, Figure 2-31, shows for the initial stack. The next word, at r1+4, is the link-register save word. The stack grows toward lower addresses. IRS032 states the same growth, back chain, and link-register word, and states 8-byte alignment as PPCEABI requires.

PPCEABI Version 1.0, "The Stack Frame", requires the stack pointer (GPR1) to maintain 8-byte alignment. A 16-byte aligned r1 satisfies that rule. `llvm/lib/Target/PowerPC/PPCSubtarget.h` `getPlatformStackAlignment()` returns 16 bytes, and `getRedZoneSize()` returns 0 for PPC32 SVR4. The e500 guide, section 2.6.2, says that data in the stack segment at addresses below the stack pointer contains undefined values. Compiled code has no red zone. An r1 that is only 8-byte aligned does not match the frames this compiler emits.

The link defines `__stack_top` as the address one past the high end of the stack region, aligned to 16 bytes. The start-up file subtracts 32 to form the first frame. Thirty-two is a multiple of 16. Offsets 8 through 20 of that frame stay available as the parameter area. The start-up keeps the constructor cursor in r24 and r25, which callees preserve, and stores the incoming values of those registers in the frame.

## Small-data base registers

r13 holds `_SDA_BASE_`. The embedded supplement loads r13 with `_SDA_BASE_`, the base of `.sdata` and `.sbss`, and points to section 4.8 for the small-data layout. PPCEABI Version 1.0 uses GPR13 with `_SDA_BASE_` for `.sdata` and `.sbss`.

r2 holds `_SDA2_BASE_`. PPCEABI loads `_SDA2_BASE_` into GPR2 for `.sdata2` and `.sbss2`. If the executable contains neither `.sdata2` nor `.sbss2`, PPCEABI requires the static linker to set `_SDA2_BASE_` to 0.

The start-up file loads both registers from those linker symbols before it calls any function. SRS119 requires the linker to define the symbols as the ABI specifies. `lld/ELF/Writer.cpp` currently defines `_SDA_BASE_` as 0 and states that the small data area is unsupported. This contract states the register values the ABI requires. It does not change the linker.

## Machine state register

SPEPEM Rev. 0, section 2.2.3.4, defines `MSR[SPV]` (`MSR[38]`), formerly called `MSR[SPE]`, as the SPE and embedded floating-point available bit. If it is 0, an SPE or embedded floating-point instruction takes the unavailable interrupt. The e200z4 core reference manual still calls that bit `MSR[SPE]`.

In the 32-bit MSR image that `mfmsr` writes, bit 38 is bit 6, mask `0x02000000`. VLEPEM lists `mfmsr`, `e_or2is`, and `mtmsr`. `e_or2is` of `0x0200` ors that mask into the register.

If the image executes an SPE or embedded floating-point instruction, this bit is 1 before that instruction runs. IRS045 requires only this bit, beyond the core's reset MSR, for compiled code that uses those instructions. No other MSR bit is required. A soft-float image does not execute those instructions and does not require the bit; the three instructions that set it are then omitted.

`mfmsr` and `mtmsr` are privileged. IRS044 allows a privileged instruction only from assembly written by the user. The compiler does not emit them. The start-up file is that assembly.

## Initialised data and zeroed data

Bytes in `.data`, `.sdata`, and `.sdata2` have their initial values. Bytes in `.bss`, `.sbss`, and `.sbss2` are zero. The contract names no flash address and no memory map.

The link provides `__bss_start` as the first byte of the zeroed sections and `_end` as one past the last byte of those sections. The start-up stores 0 through that half-open range. `lld/ELF/Writer.cpp` defines `__bss_start` and `_end` when the link has no `SECTIONS` command. A linker script that lays out the sections provides the same two symbols and includes `.bss`, `.sbss`, and `.sbss2` in that range.

The link provides `__data_start` and `__data_end` as the run-time range of the initialised sections, and `__data_load_start` as the load address of the first byte of that image. The start-up copies from the load address only when `__data_load_start` differs from `__data_start`. When the image is already at its run-time address, the two symbols are equal and the start-up copies nothing. The symbols are weak, so a link that does not define them leaves them at 0, the addresses compare equal, and the copy is skipped.

## Constructors

Each function pointer in `.init_array` has been called, in ascending address order, before `main`. The link defines `__init_array_start` as the first pointer and `__init_array_end` as one past the last. `lld/ELF/Writer.cpp` defines that pair around the `.init_array` output section.

PPCEABI Version 1.0, "Process Initialization", says an EABI-conforming entity has no process-initialization requirement. The calls are the C++ constructor rule of this toolchain, not an EABI process-initialization requirement. The Itanium C++ ABI is not in `e200_references`.

`compiler-rt/lib/builtins/crtbegin.c` is the toolchain file for this section. Compiled with `CRT_HAS_INITFINI_ARRAY`, it contributes its `__do_init` pointer to `.init_array` and does not iterate the section. The start-up file performs the calls. Compiled without that macro, `crtbegin.c` walks `.ctors` from the `.init` section instead, and that build does not satisfy this contract.

## No operating system

PPCEABI Version 1.0, "Operating System Interface", says an EABI-conforming entity has no operating-system interface. Compiled code assumes no operating system and no file system. The start-up calls `main` with r3 and r4 clear, so a definition `int main(int, char **)` sees an empty argument list. After `main` returns, the start-up branches to itself. It does not call an exit function.

## Check against the e500 ABI user's guide

SSS013 names PPCEABI and the 32-bit embedded supplement. The e500 Application Binary Interface User's Guide, Rev. 1.0, 3/2003, is a check, not a third authority.

Section 2.6.1, Table 2-13, matches the two allocated documents on r1: the initial stack pointer is aligned to a 16-byte boundary and points at a word containing a null pointer. The same table assigns r3 through r7 from an `exec` system call (argument count, argument vector, environment vector, auxiliary vector, and a termination function). Section 2.6.2 then describes that auxiliary vector. PPCEABI excludes an operating-system interface, so this contract does not adopt r3 through r7, the auxiliary vector, or any other operating-system value. The guide says registers other than the ones it lists are unspecified and that a program which needs a specific value must set it during process initialization. That is why the start-up file itself loads r2 and r13.

Section 2.6.1 also sets SPEFSCR to 0 (round-to-nearest, status clear, floating-point exceptions disabled). IRS045 names only the MSR enable bit. This contract does not add an SPEFSCR requirement. Reset leaves that register at 0, and no register other than r1, r2, r13, and MSR bit 38 is required to differ from the core's reset state.

Section 2.6.2 matches the allocated documents on the rest of the stack: the first back chain is 0, and addresses below the stack pointer are undefined. The guide gives the initial stack no fixed address. This contract does not add one.
