// REQUIRES: powerpc-registered-target
// The assembly the compiler writes for the e200z4251n3 assembles again
// without any diagnostic, at each optimisation level.

// RUN: %clang -S -O0 --target=powerpc-unknown-eabi -mcpu=e200z4251n3 -g \
// RUN:   %S/ppc-e200-no-privileged.c -o %t0.s
// RUN: %clang -c --target=powerpc-unknown-eabi -mcpu=e200z4251n3 %t0.s \
// RUN:   -o %t0.o 2>&1 | count 0
// RUN: %clang -S -O2 --target=powerpc-unknown-eabi -mcpu=e200z4251n3 \
// RUN:   %S/ppc-e200-no-privileged.c -o %t2.s
// RUN: %clang -c --target=powerpc-unknown-eabi -mcpu=e200z4251n3 %t2.s \
// RUN:   -o %t2.o 2>&1 | count 0
// RUN: %clang -S -Os --target=powerpc-unknown-eabi -mcpu=e200z4251n3 \
// RUN:   %S/ppc-e200-no-privileged.c -o %ts.s
// RUN: %clang -c --target=powerpc-unknown-eabi -mcpu=e200z4251n3 %ts.s \
// RUN:   -o %ts.o 2>&1 | count 0

// Records the e200 behavior covered by ppc-e200-asm-output.
// [Req: IRS019]
