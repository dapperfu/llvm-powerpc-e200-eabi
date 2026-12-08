# RUN: llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z448n3 -show-encoding %s \
# RUN:   | FileCheck %s
# RUN: llvm-mc -triple=powerpc-unknown-eabi -mcpu=spc564a80 -show-encoding %s \
# RUN:   | FileCheck %s

# CHECK: efsadd 2, 3, 4
        efsadd 2, 3, 4
# CHECK: evaddw 2, 3, 4
        evaddw 2, 3, 4
# CHECK: blr
        blr
