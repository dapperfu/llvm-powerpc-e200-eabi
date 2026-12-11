# REQUIRES: ppc
## Verifies: SRS123
## The linker reports an error when the contents assigned to a memory region
## exceed its length, and links when they fit exactly.

# RUN: rm -rf %t && split-file %s %t && cd %t
# RUN: llvm-mc -filetype=obj -triple=powerpc-unknown-eabi -mcpu=e200z4251n3 a.s -o a.o
# RUN: ld.lld -m elf32ppc -T fit.lds a.o -o fit
# RUN: not ld.lld -m elf32ppc -T over.lds a.o -o over 2>&1 | FileCheck %s

# CHECK: error: section '.text' will not fit in region 'FLASH': overflowed by 1 bytes

#--- a.s
.text
.globl _start
_start:
  .space 16

#--- fit.lds
MEMORY { FLASH (rx) : ORIGIN = 0x1000, LENGTH = 16 }
SECTIONS { .text : { *(.text) } > FLASH }

#--- over.lds
MEMORY { FLASH (rx) : ORIGIN = 0x1000, LENGTH = 15 }
SECTIONS { .text : { *(.text) } > FLASH }
