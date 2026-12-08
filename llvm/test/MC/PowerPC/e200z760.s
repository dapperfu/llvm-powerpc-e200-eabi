# The e200z760 and the e200z759n3 are separate processors. e200z760 and
# e200z760n3 are one core (e200z760RM, Rev. 2, cover, PDF page 1). The match
# is the whole string: e200z7 and e200z759 do not select either core, and
# e200z4 is unchanged.
# VLE is part of each named core (e200z760RM printed page 1-2, PDF page 45;
# e200z759n3CRM printed pages 23-24, PDF pages 21-22). The e200z4 and e200z7
# family models do not imply VLE.
# SPE 2.1 is the e200z760 only (e200z760RM printed page 6-1, PDF page 274).
# The e200z759n3 is SPE 1.1 (e200z759n3CRM printed page 261, PDF page 259).
# Verifies: SRS213
# Verifies: SRS214
# Verifies: SRS215
# Verifies: SRS216
# Verifies: STD091
# Verifies: STD092
# Verifies: STD093
# Verifies: STD094

# RUN: llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z760 -show-encoding %s \
# RUN:   | FileCheck %s
# RUN: llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z760n3 -show-encoding %s \
# RUN:   | FileCheck %s
# RUN: llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z759n3 -show-encoding %s \
# RUN:   | FileCheck %s
# RUN: llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z760 -filetype=obj %s \
# RUN:   -o %t760.o
# RUN: llvm-objdump -d --mcpu=e200z760 --no-show-raw-insn %t760.o \
# RUN:   | FileCheck %s --check-prefix=DIS
# RUN: llvm-objdump -d --mcpu=e200z760n3 --no-show-raw-insn %t760.o \
# RUN:   | FileCheck %s --check-prefix=DIS
# RUN: llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z759n3 -filetype=obj %s \
# RUN:   -o %t759.o
# RUN: llvm-objdump -d --mcpu=e200z759n3 --no-show-raw-insn %t759.o \
# RUN:   | FileCheck %s --check-prefix=DIS

# SPE 1.1 on both cores, including r31 of the 32-register file
# (e200z760RM printed page 6-2, PDF page 275; e200z759n3CRM printed page 24,
# PDF page 22).
# CHECK: evaddw 31, 30, 31
# DIS: evaddw 31, 30, 31
evaddw 31, 30, 31

# VLE category, without a separate -mattr=+vle.
# CHECK: e_add16i 3, 3, 1
# DIS: e_add16i 3, 3, 1
e_add16i 3, 3, 1

# The e200z4 family model does not imply VLE. The full names are not that model.
# RUN: echo 'e_add16i 3, 3, 1' | not llvm-mc -triple=powerpc-unknown-eabi \
# RUN:   -mcpu=e200z446n3 2>&1 | FileCheck %s --check-prefix=NOVLE
# NOVLE: instruction use requires an option to be enabled

# e200z7 and e200z759 are not processors. The tools exit before writing a file.
# The e200z760 name is not treated as e200z7.
# Verifies: SRS217
# Verifies: IRS059
# Verifies: STD095
# RUN: not llc -mtriple=powerpc-unknown-eabi -mcpu=e200z7 -o %t.z7.s \
# RUN:   %S/../../CodeGen/PowerPC/e200z760.ll
# RUN: not test -f %t.z7.s
# RUN: not llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z7 -filetype=obj \
# RUN:   %s -o %t.z7.o
# RUN: not test -f %t.z7.o
# RUN: not llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z759 -filetype=obj \
# RUN:   %s -o %t.z759.o
# RUN: not test -f %t.z759.o
# RUN: llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z760 -filetype=obj %s \
# RUN:   -o %t.keep.o
# RUN: not llvm-objdump -d --mcpu=e200z7 %t.keep.o
# RUN: not llvm-objdump -d --mcpu=e200z759 %t.keep.o
# RUN: llvm-objdump -d --mcpu=e200z760 --no-show-raw-insn %t.keep.o \
# RUN:   | FileCheck %s --check-prefix=DIS

# SPE 2.1 assembles on the e200z760 and is rejected on the e200z759n3 and
# on the e200z4.
# RUN: echo 'evcmpeqd %cr0, %r3, %r4' | llvm-mc -triple=powerpc-unknown-eabi \
# RUN:   -mcpu=e200z760 -show-encoding 2>&1 | FileCheck %s --check-prefix=SPE2
# RUN: echo 'evcmpeqd %cr0, %r3, %r4' | llvm-mc -triple=powerpc-unknown-eabi \
# RUN:   -mcpu=e200z760n3 -show-encoding 2>&1 | FileCheck %s --check-prefix=SPE2
# RUN: echo 'evcmpeqd %cr0, %r3, %r4' | llvm-mc -triple=powerpc-unknown-eabi \
# RUN:   -mcpu=mpc5674f -show-encoding 2>&1 | FileCheck %s --check-prefix=SPE2
# RUN: echo 'evcmpeqd %cr0, %r3, %r4' | not llvm-mc -triple=powerpc-unknown-eabi \
# RUN:   -mcpu=e200z759n3 2>&1 | FileCheck %s --check-prefix=NOSPE2
# RUN: echo 'evcmpeqd %cr0, %r3, %r4' | not llvm-mc -triple=powerpc-unknown-eabi \
# RUN:   -mcpu=e200z446n3 2>&1 | FileCheck %s --check-prefix=NOSPE2
# SPE2: evcmpeqd 0, 3, 4
# NOSPE2: instruction use requires an option to be enabled

# SPE2PIM page 3-743 prints evrnd and evrndwh for the one instruction evrndw.
# RUN: echo 'evrnd %r3, %r4' | llvm-mc -triple=powerpc-unknown-eabi \
# RUN:   -mcpu=e200z760 2>&1 | FileCheck %s --check-prefix=RND
# RUN: echo 'evrndwh %r3, %r4' | llvm-mc -triple=powerpc-unknown-eabi \
# RUN:   -mcpu=e200z760 2>&1 | FileCheck %s --check-prefix=RND
# RND: evrndw 3, 4

# One processor in the CPU list. The cover spelling is not a second entry,
# and the e200z4 family model remains.
# RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=help < /dev/null 2>&1 \
# RUN:   | FileCheck %s --check-prefix=HELP \
# RUN:       --implicit-check-not=e200z760n3
# HELP-DAG: e200z760
# HELP-DAG: e200z759n3
# HELP-DAG: {{ e200z446n3 - Select the e200z446n3 processor}}
