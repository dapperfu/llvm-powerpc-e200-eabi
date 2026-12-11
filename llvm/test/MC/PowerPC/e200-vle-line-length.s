# Purpose: Check the VLE line-table minimum instruction length.
# Rationale: SRS149 requires a length of 2 so a 16-bit instruction keeps its own address.
# Reference: Req: SRS149, plans/20261210_213234_e200-all-llvm-tools.md

# RUN: llvm-mc -triple powerpc-unknown-eabi -mcpu=e200z0 -g -filetype=obj %s -o %t.vle
# RUN: llvm-dwarfdump --debug-line %t.vle | FileCheck %s --check-prefix=VLE
# RUN: llvm-mc -triple powerpc-unknown-eabi -mcpu=e200z6 -g -filetype=obj %s -o %t.z6
# RUN: llvm-dwarfdump --debug-line %t.z6 | FileCheck %s --check-prefix=Z6

# VLE: min_inst_length: 2
# Z6: min_inst_length: 4

addi 3, 3, 1
