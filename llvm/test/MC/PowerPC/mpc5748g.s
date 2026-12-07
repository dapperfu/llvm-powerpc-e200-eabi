# MPC5748G configurations. No mnemonic is assembled: reference/MPC5748G.md
# has not recorded the implemented-instruction list. The generic e200z4
# model keeps the meaning the baseline of this tree gives it.
# Verifies: SRS203
# Verifies: SRS204
# Verifies: SRS205
# Verifies: SRS206
# Verifies: SRS207
# Verifies: SRS209
# Verifies: SRS211
# Verifies: IRS054
# Verifies: STD081
# Verifies: STD082
# Verifies: STD083
# Verifies: STD085
# Verifies: STD089

# RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=help < /dev/null 2>&1 \
# RUN:   | FileCheck %s --check-prefix=HELP
# HELP-DAG: e200z4204n3
# HELP-DAG: e200z210n3
# HELP-DAG: {{ e200z4 - Select the e200z4 processor}}

# A label is accepted. The object records the processor.
# RUN: llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z4204n3 -filetype=obj %s -o %t420.o
# RUN: llvm-readobj -S %t420.o | FileCheck %s --check-prefix=SEC
# RUN: llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z210n3 -filetype=obj %s -o %t210.o
# RUN: llvm-readobj -S %t210.o | FileCheck %s --check-prefix=SEC
# SEC: Name: .e200.cpu

# SPE, Book E, and an e200z4 mnemonic are not recorded for either core.
# RUN: echo 'evaddw 3, 4, 5' | not llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z4204n3 -filetype=obj -o %t.ev.o 2>&1 | FileCheck %s --check-prefix=NOINSN
# RUN: not test -f %t.ev.o
# RUN: echo 'wrteei 0' | not llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z4204n3 -filetype=obj -o %t.wr.o 2>&1 | FileCheck %s --check-prefix=NOINSN
# RUN: not test -f %t.wr.o
# RUN: echo 'e_add16i 3, 3, 1' | not llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z210n3 -filetype=obj -o %t.ea.o 2>&1 | FileCheck %s --check-prefix=NOINSN
# RUN: not test -f %t.ea.o
# NOINSN: no instruction is recorded for this processor

# Family names are not processors. The tools exit before writing a file.
# The baseline e200z4 name is not in this list.
# RUN: not llc -mtriple=powerpc-unknown-eabi -mcpu=e200z2 -o %t.z2.s %S/../../CodeGen/PowerPC/mpc5748g-empty.ll
# RUN: not test -f %t.z2.s
# RUN: not llc -mtriple=powerpc-unknown-eabi -mcpu=e200z420 -o %t.z420.s %S/../../CodeGen/PowerPC/mpc5748g-empty.ll
# RUN: not test -f %t.z420.s
# RUN: not llc -mtriple=powerpc-unknown-eabi -mcpu=e200z210 -o %t.z210.s %S/../../CodeGen/PowerPC/mpc5748g-empty.ll
# RUN: not test -f %t.z210.s
# RUN: not llc -mtriple=powerpc-unknown-eabi -mcpu=e200Z4 -o %t.Z4.s %S/../../CodeGen/PowerPC/mpc5748g-empty.ll
# RUN: not test -f %t.Z4.s
# RUN: not llc -mtriple=powerpc-unknown-eabi -mcpu=e200Z2 -o %t.Z2.s %S/../../CodeGen/PowerPC/mpc5748g-empty.ll
# RUN: not test -f %t.Z2.s
# RUN: not llc -mtriple=powerpc-unknown-eabi -mcpu=mpc5748g -o %t.dev.s %S/../../CodeGen/PowerPC/mpc5748g-empty.ll
# RUN: not test -f %t.dev.s
# RUN: not llvm-mc -triple=powerpc-unknown-eabi -mcpu=mpc5748g -filetype=obj %s -o %t.dev.o
# RUN: not test -f %t.dev.o
# RUN: not llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z2 -filetype=obj %s -o %t.mc.o
# RUN: not test -f %t.mc.o
# RUN: not llvm-objdump -d --mcpu=e200Z4 %t420.o
# RUN: not llvm-objdump -d --mcpu=hsm %t420.o
# RUN: not llvm-objdump -d --mcpu=MPC5746G %t420.o

# The baseline e200z4 model still assembles its Book E return. It is not
# rewritten to an MPC5748G configuration.
# RUN: echo 'blr' | llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z4 -filetype=obj -o %t.z4.o
# RUN: llvm-objdump -d --mcpu=e200z4 %t.z4.o | FileCheck %s --check-prefix=BASE
# BASE: blr

	.text
	.globl _start
_start:
