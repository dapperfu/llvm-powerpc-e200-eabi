# The e200z425n3 is a processor. VLE is part of the core, so e_add16i needs
# no separate -mattr=+vle. SPE is not a feature of this core (AN4658, as
# recorded in SSS001). The e200z4 family model and the e200z4251n3 are
# different processors.
# Records the e200 behavior covered by e200z425n3.
# [Req: SRS180]

# RUN: llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z425n3 -show-encoding %s \
# RUN:   | FileCheck %s
# RUN: llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z425n3 -filetype=obj %s \
# RUN:   -o %t.o
# RUN: llvm-objdump -d --mcpu=e200z425n3 --no-show-raw-insn %t.o \
# RUN:   | FileCheck %s --check-prefix=DIS

# CHECK: e_add16i 3, 3, 1
# DIS: e_add16i 3, 3, 1
e_add16i 3, 3, 1

# RUN: echo 'evaddw 3, 4, 5' | not llvm-mc -triple=powerpc-unknown-eabi \
# RUN:   -mcpu=e200z425n3 2>&1 | FileCheck %s --check-prefix=NOSPE
# RUN: echo 'evcmpeqd %cr0, %r3, %r4' | not llvm-mc -triple=powerpc-unknown-eabi \
# RUN:   -mcpu=e200z425n3 2>&1 | FileCheck %s --check-prefix=NOSPE
# NOSPE: instruction use requires an option to be enabled

# RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=help < /dev/null 2>&1 \
# RUN:   | FileCheck %s --check-prefix=HELP
# HELP-DAG: e200z425n3
# HELP-DAG: e200z4251n3
# HELP-DAG: {{ e200z446n3 - Select the e200z446n3 processor}}
