# RUN: llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z4251n3 -filetype=obj %s -o %t.o
# RUN: llvm-objdump -d -t %t.o | FileCheck %s
#
# "#" starts a comment that runs to the end of the line, ";" separates two
# statements on one line, and a name followed by ":" is a label, also when
# an instruction follows it on the same line.
#
# Verifies: IRS018

# The instruction after "#" is a comment and is not assembled.
# CHECK-DAG:  00000000 l{{.*}}.text{{.*}} first
# CHECK-DAG:  00000004 l{{.*}}.text{{.*}} second
# CHECK:      0: 48 13 se_li 3, 1
# CHECK-NEXT: 2: 48 24 se_li 4, 2
# CHECK-EMPTY:
# CHECK-NEXT: 00000004 <second>:
# CHECK-NEXT: 4: 00 04 se_blr
# CHECK-NOT:  se_li 5

first: se_li 3, 1 ; se_li 4, 2 # se_li 5, 3
second:
  se_blr # trailing comment
