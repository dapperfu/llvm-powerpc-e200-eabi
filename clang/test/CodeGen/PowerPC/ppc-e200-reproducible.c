// REQUIRES: powerpc-registered-target
// Two compilations of the same input in different directories, with the
// directory mapped away, give bit-identical objects.

// RUN: rm -rf %t && mkdir -p %t/a %t/b
// RUN: cp %S/ppc-e200-no-privileged.c %t/a/x.c
// RUN: cp %S/ppc-e200-no-privileged.c %t/b/x.c
// RUN: cd %t/a && %clang -c -O2 -g --target=powerpc-unknown-eabi \
// RUN:   -mcpu=e200z4251n3 -ffile-prefix-map=%t/a=/src x.c -o %t/a.o
// RUN: cd %t/b && env TZ=UTC-5 %clang -c -O2 -g --target=powerpc-unknown-eabi \
// RUN:   -mcpu=e200z4251n3 -ffile-prefix-map=%t/b=/src x.c -o %t/b.o
// RUN: cmp %t/a.o %t/b.o

// Records the e200 behavior covered by ppc-e200-reproducible.
// [Req: SRS156]
