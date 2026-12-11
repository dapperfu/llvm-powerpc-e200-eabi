# REQUIRES: ppc
## Verifies: SRS115
## The linker accepts relocatable objects and archives, including sections
## that carry the VLE flag (SHF_PPC_VLE), and keeps that flag on the output.

# RUN: rm -rf %t && split-file %s %t && cd %t
# RUN: llvm-mc -filetype=obj -triple=powerpc-unknown-eabi -mcpu=e200z4251n3 main.s -o main.o
# RUN: llvm-mc -filetype=obj -triple=powerpc-unknown-eabi -mcpu=e200z4251n3 lib.s -o lib.o
# RUN: llvm-ar rcs lib.a lib.o
# RUN: ld.lld -m elf32ppc -T lds -e start main.o lib.a -o out
# RUN: llvm-readelf -S -s out | FileCheck %s

# CHECK:      .text_vle PROGBITS 00010000 {{.*}} AXV
# CHECK-DAG:  FUNC GLOBAL DEFAULT {{.*}} start
# CHECK-DAG:  FUNC GLOBAL DEFAULT {{.*}} helper

#--- main.s
.section .text_vle,"axv",@progbits
.globl start
.type start,@function
start:
  e_bl helper
  se_blr

#--- lib.s
.section .text_vle,"axv",@progbits
.globl helper
.type helper,@function
helper:
  se_blr

#--- lds
SECTIONS {
  . = 0x10000;
  .text_vle : { *(.text_vle) }
}
