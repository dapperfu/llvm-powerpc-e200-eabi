# REQUIRES: ppc
## Verifies: IRS042
## The link map is a text file that lists, in address order, each output
## section with its run address (VMA), load address (LMA) and size, each
## contributing input section with its file, and each global symbol.

# RUN: rm -rf %t && split-file %s %t && cd %t
# RUN: llvm-mc -filetype=obj -triple=powerpc-unknown-eabi -mcpu=e200z4251n3 a.s -o a.o
# RUN: llvm-mc -filetype=obj -triple=powerpc-unknown-eabi -mcpu=e200z4251n3 b.s -o b.o
# RUN: ld.lld -m elf32ppc -T lds -Map=out.map a.o b.o -o out
# RUN: FileCheck %s --strict-whitespace < out.map

# CHECK:      VMA      LMA     Size Align Out     In      Symbol
# CHECK-NEXT:        0        0     1000     1 . = 0x1000
# CHECK-NEXT:     1000     1000        6     4 .text
# CHECK-NEXT:     1000     1000        2     4         a.o:(.text)
# CHECK-NEXT:     1000     1000        0     1                 start
# CHECK-NEXT:     1004     1004        2     4         b.o:(.text)
# CHECK-NEXT:     1004     1004        0     1                 helper
# CHECK-NEXT: 40000000     1008        4     1 .data
# CHECK-NEXT: 40000000     1008        4     1         b.o:(.data)
# CHECK-NEXT: 40000000     1008        0     1                 counter

#--- a.s
.text
.globl start
start:
  se_blr

#--- b.s
.text
.globl helper
helper:
  se_blr
.data
.globl counter
counter:
  .long 0

#--- lds
SECTIONS {
  . = 0x1000;
  .text : { *(.text) }
  .data 0x40000000 : AT(0x1008) { *(.data) }
}
