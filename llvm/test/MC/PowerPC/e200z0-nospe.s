# Soft-float VLE cores reject SPE encodings.
# RUN: not llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z0 %s 2>&1 \
# RUN:   | FileCheck %s
# RUN: not llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z0h %s 2>&1 \
# RUN:   | FileCheck %s

# CHECK: instruction use requires an option to be enabled

        efsadd 2, 3, 4
