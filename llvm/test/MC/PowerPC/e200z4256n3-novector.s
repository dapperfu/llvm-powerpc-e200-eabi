# Scalar-only EFPU2: SPE vector forms are unavailable.
# RUN: not llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z4256n3 %s 2>&1 \
# RUN:   | FileCheck %s
# RUN: not llvm-mc -triple=powerpc-unknown-eabi -mcpu=spc58nh92 %s 2>&1 \
# RUN:   | FileCheck %s

# CHECK: error:

        evaddw 2, 3, 4
