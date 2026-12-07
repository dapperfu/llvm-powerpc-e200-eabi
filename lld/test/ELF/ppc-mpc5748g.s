# The toolchain ships no MPC5748G image description. Objects do not record
# a processor name, and a link of the two configurations is a standard
# PowerPC ELF link when the objects do not define the same global.
# Verifies: SRS222
# Verifies: SRS223
# Verifies: STD100
# Verifies: STD101

# RUN: not test -e %S/../../../llvm/utils/mpc5748g

# RUN: llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z4204n3 -filetype=obj %s -o %t420.o
# RUN: llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z210n3 -filetype=obj %s -o %t210.o
# RUN: llvm-readobj -S %t420.o | FileCheck %s --check-prefix=NOCPU
# RUN: llvm-readobj -S %t210.o | FileCheck %s --check-prefix=NOCPU
# NOCPU-NOT: .e200.cpu

# RUN: echo '.text; .globl core_z4; core_z4: se_blr' | llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z4204n3 -filetype=obj -o %t.z4.o
# RUN: echo '.text; .globl core_z2; core_z2: se_blr' | llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z210n3 -filetype=obj -o %t.z2.o
# RUN: ld.lld -m elf32ppc -e core_z4 %t.z4.o %t.z2.o -o %t.mix
# RUN: test -f %t.mix

	.text
	.globl from_z4
from_z4:
	se_blr
	.globl from_z2
from_z2:
	se_blr
