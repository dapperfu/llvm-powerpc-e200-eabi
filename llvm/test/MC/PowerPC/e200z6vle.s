# MPC5566RM, Rev. 2, Table 1-1 names the core e200z6 and sets VLE to yes.
# The addendum title is "e200z6 with VLE" (e200z6RMAD1). e200z6vle is that
# compiler spelling. mpc5566 selects it. Book E is the default instruction
# set. Erratum e779 (MPC55660CE) adds the eight EB689 multiply-adds. SPE2
# is absent (MPC5566RM 3.3.6). The Rev. 0 e200z6 model has no multiply-add.

# RUN: llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z6vle -show-encoding %s \
# RUN:   | FileCheck %s
# RUN: llvm-mc -triple=powerpc-unknown-eabi -mcpu=mpc5566 -show-encoding %s \
# RUN:   | FileCheck %s

# CHECK: efsadd 3, 4, 5
efsadd 3, 4, 5
# CHECK: efsmadd 5, 3, 4
efsmadd 5, 3, 4
# CHECK: evfsnmsub 5, 3, 4
evfsnmsub 5, 3, 4

# VLE stays off until -mvle. SPE2, EFPU2, and double precision stay off.
# RUN: echo 'e_add16i 3, 3, 1' | not llvm-mc -triple=powerpc-unknown-eabi \
# RUN:   -mcpu=e200z6vle 2>&1 | FileCheck %s --check-prefix=OFF
# RUN: echo 'e_add16i 3, 3, 1' | llvm-mc -triple=powerpc-unknown-eabi \
# RUN:   -mcpu=mpc5566 -mattr=+vle -show-encoding 2>&1 \
# RUN:   | FileCheck %s --check-prefix=VLE
# RUN: echo 'evcmpeqd %cr0, %r3, %r4' | not llvm-mc -triple=powerpc-unknown-eabi \
# RUN:   -mcpu=mpc5566 2>&1 | FileCheck %s --check-prefix=OFF
# RUN: echo 'efsmax 3, 4, 5' | not llvm-mc -triple=powerpc-unknown-eabi \
# RUN:   -mcpu=e200z6vle 2>&1 | FileCheck %s --check-prefix=OFF
# RUN: echo 'efdadd 3, 4, 5' | not llvm-mc -triple=powerpc-unknown-eabi \
# RUN:   -mcpu=e200z6vle 2>&1 | FileCheck %s --check-prefix=OFF
# RUN: echo 'efsmadd 5, 3, 4' | not llvm-mc -triple=powerpc-unknown-eabi \
# RUN:   -mcpu=e200z6 2>&1 | FileCheck %s --check-prefix=OFF
# OFF: instruction use requires an option to be enabled
# VLE: e_add16i 3, 3, 1

# One processor. The device name is not a second entry.
# RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=help < /dev/null 2>&1 \
# RUN:   | FileCheck %s --check-prefix=HELP \
# RUN:       --implicit-check-not=mpc5566 --implicit-check-not=mpc5674f
# HELP-DAG: e200z6vle
# HELP-DAG: e200z6
