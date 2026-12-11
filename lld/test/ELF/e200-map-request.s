# REQUIRES: ppc
## Verifies: SRS126
## The linker writes a map only on request (-Map). The map gives the address
## and size of every output section, every input section and every global
## symbol, including one defined by the script.

# RUN: rm -rf %t && mkdir %t && split-file %s %t && cd %t
# RUN: llvm-mc -filetype=obj -triple=powerpc-unknown-eabi -mcpu=e200z4251n3 a.s -o a.o
# RUN: ld.lld -m elf32ppc -T lds a.o -o plain
# RUN: ls | FileCheck %s --check-prefix=NOMAP
# RUN: ld.lld -m elf32ppc -T lds -Map out.map a.o -o out
# RUN: FileCheck %s < out.map

# NOMAP-NOT: .map

# CHECK:      2000 2000 8 4 .text
# CHECK-NEXT: 2000 2000 6 4 a.o:(.text)
# CHECK-NEXT: 2000 2000 0 1 f1
# CHECK-NEXT: 2004 2004 0 1 f2
# CHECK-NEXT: 2006 2006 2 1 a.o:(.text.extra)
# CHECK-NEXT: 2006 2006 0 1 f3
# CHECK-NEXT: 2008 2008 4 1 .rodata
# CHECK-NEXT: 2008 2008 4 1 a.o:(.rodata)
# CHECK-NEXT: 2008 2008 0 1 table
# CHECK-NEXT: 200c 200c 0 1 __end = .

#--- a.s
.text
.globl f1, f2
f1:
  e_li 3, 0
f2:
  se_blr
.section .text.extra,"ax"
.globl f3
f3:
  se_blr
.section .rodata,"a"
.globl table
table:
  .long 0

#--- lds
SECTIONS {
  . = 0x2000;
  .text : { *(.text) *(.text.*) }
  .rodata : { *(.rodata) }
  __end = .;
}
