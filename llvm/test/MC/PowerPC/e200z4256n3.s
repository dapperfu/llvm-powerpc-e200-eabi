# RUN: llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z4256n3 -show-encoding %s \
# RUN:   | FileCheck %s
# RUN: llvm-mc -triple=powerpc-unknown-eabi -mcpu=spc58nh92 -show-encoding %s \
# RUN:   | FileCheck %s

# CHECK: efsadd 2, 3, 4
        efsadd 2, 3, 4
# CHECK: se_blr
        se_blr
