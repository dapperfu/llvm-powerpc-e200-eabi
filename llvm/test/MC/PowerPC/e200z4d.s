# Reference:
#   Document: SPC56EL60 Reference Manual
#   Document ID: RM0032
#   File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf
#   Section: High-performance e200z4d core
#   Expected behavior: Book E encodings assemble under -mcpu=e200z4d.

# RUN: llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z4d --show-encoding %s \
# RUN:   | FileCheck %s

# CHECK: addi 3, 4, 5 # encoding: [0x38,0x64,0x00,0x05]
        addi 3, 4, 5
