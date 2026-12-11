# REQUIRES: ppc
## Verifies: SRS125
## With --gc-sections the linker removes input sections that are not reachable
## from the entry point or from a kept section, and keeps every reachable one,
## including through a VLE branch and a data reference. Without the option
## nothing is removed.

# RUN: rm -rf %t && split-file %s %t && cd %t
# RUN: llvm-mc -filetype=obj -triple=powerpc-unknown-eabi -mcpu=e200z4251n3 a.s -o a.o
# RUN: ld.lld -m elf32ppc -T lds --gc-sections -e start a.o -o gc
# RUN: llvm-nm gc | FileCheck %s --check-prefix=GC
# RUN: ld.lld -m elf32ppc -T lds -e start a.o -o nogc
# RUN: llvm-nm nogc | FileCheck %s --check-prefix=NOGC

# GC-DAG: T called
# GC-DAG: R kept_root
# GC-DAG: R ref_from_kept
# GC-DAG: T start
# GC-NOT: dead

# NOGC: dead

#--- a.s
.section .text.start,"ax"
.globl start
start:
  e_bl called
  se_blr
.section .text.called,"ax"
.globl called
called:
  se_blr
.section .text.dead,"ax"
.globl dead
dead:
  se_blr
.section .rodata.kept,"a"
.globl kept_root
kept_root:
  .long ref_from_kept
.section .rodata.ref,"a"
.globl ref_from_kept
ref_from_kept:
  .long 0

#--- lds
SECTIONS {
  . = 0x1000;
  .text : { *(.text*) }
  .rodata : { KEEP(*(.rodata.kept)) *(.rodata*) }
}
