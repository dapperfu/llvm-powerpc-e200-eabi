# The e200z4251n3 is accepted by the code generator, the assembler and the
# disassembler of a default build.

# RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=help < /dev/null 2>&1 \
# RUN:   | FileCheck %s --check-prefix=LLC
# LLC: e200z4251n3

# RUN: llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z4251n3 -filetype=obj %s -o %t.o
# RUN: llvm-objdump -d --mcpu=e200z4251n3 %t.o | FileCheck %s --check-prefix=DIS
# RUN: llvm-objdump -d %t.o | FileCheck %s --check-prefix=DIS
# DIS: se_add 3, 4
# DIS: e_add16i 3, 3, 1

	se_add 3, 4
	e_add16i 3, 3, 1

# Records the e200 behavior covered by req-tools-cpu.
# [Req: SRS008]
