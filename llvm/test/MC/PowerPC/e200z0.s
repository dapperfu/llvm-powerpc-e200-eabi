# RUN: llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z0 -filetype=obj %s -o - \
# RUN:   | llvm-objdump -d - | FileCheck %s
# RUN: llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z0h -filetype=obj %s -o - \
# RUN:   | llvm-objdump -d - | FileCheck %s
# RUN: llvm-mc -triple=powerpc-unknown-eabi -mcpu=mpc5607b -filetype=obj %s -o - \
# RUN:   | llvm-objdump -d - | FileCheck %s

# CHECK: se_blr

        se_blr
