# Reference:
#   Document: SPC56EL60 Reference Manual
#   Document ID: RM0032
#   File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf
#   Expected behavior: e200z4d has SPE 1.1, not SPE2.

# RUN: not llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z4d %s 2>&1 \
# RUN:   | FileCheck %s

# CHECK: instruction use requires an option to be enabled

        evaddd 2, 3, 4
