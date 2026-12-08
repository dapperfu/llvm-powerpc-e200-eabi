# Family names are rejected by llvm-mc, llc and llvm-objdump with the same note.
# e200z4RM Rev. 0 supports e200z446n3.

# RUN: not llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z4 %s 2>&1 | \
# RUN:   FileCheck %s --check-prefix=Z4
# RUN: echo 'define void @f() { ret void }' | not llc \
# RUN:   -mtriple=powerpc-unknown-eabi -mcpu=e200z4 -o /dev/null 2>&1 | \
# RUN:   FileCheck %s --check-prefix=Z4
# Z4: error: CPU 'e200z4' is ambiguous
# Z4: note: specify an exact supported e200z4 processor variant
# Z4: note: supported variants: e200z4204n3, e200z4251n3, e200z4256n3, e200z425n3, e200z446n3, e200z448n3

# RUN: llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z446n3 -filetype=obj %s \
# RUN:   -o %t.o
# RUN: not llvm-objdump -d --mcpu=e200z4 %t.o 2>&1 | FileCheck %s --check-prefix=Z4
# RUN: not llvm-objdump -d --mcpu=e200z7 %t.o 2>&1 | FileCheck %s --check-prefix=Z7
# RUN: not llvm-objdump -d --mcpu=mpc5777 %t.o 2>&1 | FileCheck %s --check-prefix=C5777
# RUN: not llvm-objdump -d --mcpu=mpc5777m %t.o 2>&1 | FileCheck %s --check-prefix=M5777
# Z7: error: CPU 'e200z7' is ambiguous
# Z7: note: supported variants: e200z759n3, e200z760
# C5777: error: CPU 'mpc5777' is ambiguous
# M5777: error: CPU 'mpc5777m' is ambiguous

blr
