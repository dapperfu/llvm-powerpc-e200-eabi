# RUN: llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z4251n3 -filetype=obj -g %s -o %t.o
# RUN: llvm-dwarfdump --debug-line %t.o | FileCheck %s
# RUN: llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z4251n3 -filetype=obj %s -o %t.nog.o
# RUN: llvm-readobj -S %t.nog.o | FileCheck %s --check-prefix=NOG
#
# On request (-g), the assembler generates a line table for an assembly
# source that maps each instruction to its source line; without -g there is
# no line table.
#
# Verifies: SRS048

# CHECK:      name: "e200-asm-debug-line.s"
# CHECK:      0x0000000000000000 [[#@LINE+10]] 0 1 0 0 0 is_stmt
# CHECK-NEXT: 0x0000000000000002 [[#@LINE+11]] 0 1 0 0 0 is_stmt
# CHECK-NEXT: 0x0000000000000006 [[#@LINE+11]] 0 1 0 0 0 is_stmt
# CHECK-NEXT: 0x0000000000000008 [[#@LINE+10]] 0 1 0 0 0 is_stmt end_sequence

# NOG-NOT:    .debug_line

  .text
  .globl f
f:
  se_li 3, 1

  e_li 4, 2
  se_blr
