# REQUIRES: ppc
## Verifies: IRS008
## The linker accepts the elf32ppc emulation, a script given with -T, a map
## file given with -Map, the entry symbol given with -e, and --gc-sections.

# RUN: rm -rf %t && split-file %s %t && cd %t
# RUN: llvm-mc -filetype=obj -triple=powerpc-unknown-eabi -mcpu=e200z4251n3 a.s -o a.o
# RUN: ld.lld -m elf32ppc -T lds -Map=out.map -e start --gc-sections a.o -o out
# RUN: llvm-readelf -h -S out | FileCheck %s --check-prefix=ELF
# RUN: llvm-nm out | FileCheck %s --check-prefix=NM
# RUN: FileCheck %s --check-prefix=MAP < out.map

# ELF:     Class: ELF32
# ELF:     Machine: PowerPC
# ELF:     Entry point address: 0x10004
# ELF:     .text PROGBITS 00010000

# NM:     T start
# NM-NOT: unused

# MAP:      VMA LMA Size Align Out In Symbol
# MAP-NEXT: 0 0 10000 1 . = 0x10000
# MAP-NEXT: 10000 10000 6 1 .text
# MAP-NEXT: 10000 10000 6 1 a.o:(.text.keep)
# MAP-NEXT: 10004 10004 0 1 start
# MAP-NOT:  .text.unused

#--- a.s
.section .text.keep,"ax"
  e_li 3, 0
.globl start
start:
  se_blr
.section .text.unused,"ax"
.globl unused
unused:
  se_blr

#--- lds
SECTIONS {
  . = 0x10000;
  .text : { *(.text*) }
}
