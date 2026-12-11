# REQUIRES: ppc
## Verifies: SRS128
## The linker reports an error for an undefined strong reference and for a
## duplicate strong definition. A weak undefined reference is not an error.

# RUN: rm -rf %t && split-file %s %t && cd %t
# RUN: llvm-mc -filetype=obj -triple=powerpc-unknown-eabi -mcpu=e200z4251n3 a.s -o a.o
# RUN: llvm-mc -filetype=obj -triple=powerpc-unknown-eabi -mcpu=e200z4251n3 b.s -o b.o
# RUN: llvm-mc -filetype=obj -triple=powerpc-unknown-eabi -mcpu=e200z4251n3 weak.s -o weak.o
# RUN: not ld.lld -m elf32ppc a.o -o out 2>&1 | FileCheck %s --check-prefix=UNDEF
# RUN: not ld.lld -m elf32ppc a.o b.o b.o -o out 2>&1 | FileCheck %s --check-prefix=DUP
# RUN: ld.lld -m elf32ppc weak.o -o out2

# UNDEF: error: undefined symbol: missing

# DUP: error: duplicate symbol: missing

#--- a.s
.text
.globl _start
_start:
  e_bl missing

#--- b.s
.text
.globl missing
missing:
  se_blr

#--- weak.s
.text
.weak missing
.globl _start
_start:
  .long missing
