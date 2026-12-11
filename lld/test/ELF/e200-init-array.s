# REQUIRES: ppc
## Verifies: SRS131
## The linker collects .init_array and .fini_array entries from several
## objects into contiguous arrays in priority order (lower number first,
## entries without a priority last) and defines the bounding symbols
## __init_array_start/end and __fini_array_start/end.

# RUN: rm -rf %t && split-file %s %t && cd %t
# RUN: llvm-mc -filetype=obj -triple=powerpc-unknown-eabi -mcpu=e200z4251n3 a.s -o a.o
# RUN: llvm-mc -filetype=obj -triple=powerpc-unknown-eabi -mcpu=e200z4251n3 b.s -o b.o
# RUN: ld.lld -m elf32ppc a.o b.o -o out
# RUN: llvm-readelf -S -s out | FileCheck %s --check-prefix=SYM
# RUN: llvm-objdump -s -j .init_array -j .fini_array out | FileCheck %s

## Each entry holds its own priority so that the order can be read back.
# CHECK:      Contents of section .init_array:
# CHECK-NEXT: 00000065 000000c8 0000ffff 0000ffff
# CHECK:      Contents of section .fini_array:
# CHECK-NEXT: 00000066 0000ffff

## The bounding symbols enclose exactly the 16 and 8 bytes of the arrays.
# SYM:     .init_array INIT_ARRAY 10020104 {{[0-9a-f]+}} 000010
# SYM:     .fini_array FINI_ARRAY 10020114 {{[0-9a-f]+}} 000008
# SYM-DAG: 10020104 {{.*}} __init_array_start
# SYM-DAG: 10020114 {{.*}} __init_array_end
# SYM-DAG: 10020114 {{.*}} __fini_array_start
# SYM-DAG: 1002011c {{.*}} __fini_array_end

#--- a.s
.globl _start
_start:
  .long __init_array_start, __init_array_end
  .long __fini_array_start, __fini_array_end
.section .init_array,"aw",@init_array
  .long 0xffff
.section .init_array.200,"aw",@init_array
  .long 200
.section .fini_array,"aw",@fini_array
  .long 0xffff

#--- b.s
.section .init_array.101,"aw",@init_array
  .long 101
.section .init_array,"aw",@init_array
  .long 0xffff
.section .fini_array.102,"aw",@fini_array
  .long 102
