# Reference:
#   Document: Qorivva MPC57xx e200zx Core Differences
#   Document ID: AN4802 Rev. 0
#   File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
#   Table: Table 3
#   Expected behavior: VLE-only MPC5748G/MPC5746C cores reject SPE2.

# RUN: not llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z4204n3 %s 2>&1 \
# RUN:   | FileCheck %s
# RUN: not llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z210n3 %s 2>&1 \
# RUN:   | FileCheck %s
# RUN: not llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z0h %s 2>&1 \
# RUN:   | FileCheck %s

# CHECK: instruction use requires an option to be enabled

        evaddd 2, 3, 4
