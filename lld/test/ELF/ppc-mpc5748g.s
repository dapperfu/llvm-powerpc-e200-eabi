# The two MPC5748G configurations are not linked together.
# A build with no full core name produces no image.
# Verifies: SRS208
# Verifies: SRS210
# Verifies: STD086
# Verifies: STD088

# RUN: llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z4204n3 -filetype=obj %s -o %t420.o
# RUN: llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z210n3 -filetype=obj %s -o %t210.o
# RUN: ld.lld -m elf32ppc -e _start %t420.o -o %t420
# RUN: not ld.lld -m elf32ppc -e _start %t420.o %t210.o -o %t.mix
# RUN: not test -f %t.mix

# RUN: rm -rf %t && mkdir %t
# RUN: not make -f %S/../../../llvm/utils/mpc5748g/image.mk -C %t image
# RUN: not test -f %t/image.elf
# RUN: not make -f %S/../../../llvm/utils/mpc5748g/image.mk -C %t E200_CPU= image
# RUN: not test -f %t/image.elf
# RUN: not make -f %S/../../../llvm/utils/mpc5748g/image.mk -C %t E200_CPU=e200z4 image
# RUN: not test -f %t/image.elf
# RUN: make -f %S/../../../llvm/utils/mpc5748g/image.mk -C %t E200_CPU=e200z4204n3 MC=llvm-mc LD=ld.lld image
# RUN: test -f %t/image.elf
# RUN: rm -f %t/image.elf %t/start.o
# RUN: make -f %S/../../../llvm/utils/mpc5748g/image.mk -C %t E200_CPU=e200z210n3 MC=llvm-mc LD=ld.lld image
# RUN: test -f %t/image.elf

# RUN: not cmake -S %S/../../../llvm/utils/mpc5748g -B %t/unset
# RUN: not cmake -S %S/../../../llvm/utils/mpc5748g -B %t/empty -DE200_CPU=
# RUN: not cmake -S %S/../../../llvm/utils/mpc5748g -B %t/z4 -DE200_CPU=e200z4 -DMC=llvm-mc -DLD=ld.lld
# RUN: not test -f %t/z4/image.elf
# RUN: cmake -S %S/../../../llvm/utils/mpc5748g -B %t/ok -DE200_CPU=e200z4204n3 -DMC=llvm-mc -DLD=ld.lld
# RUN: cmake --build %t/ok
# RUN: test -f %t/ok/image.elf
# RUN: cmake -S %S/../../../llvm/utils/mpc5748g -B %t/ok2 -DE200_CPU=e200z210n3 -DMC=llvm-mc -DLD=ld.lld
# RUN: cmake --build %t/ok2
# RUN: test -f %t/ok2/image.elf

	.text
	.globl _start
_start:
