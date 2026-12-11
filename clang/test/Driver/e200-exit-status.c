// Verifies: IRS009
// The compiler driver exits with status 0 when it completes without error
// and with a nonzero status otherwise. The other tools are checked in
// lld/test/ELF/e200-tool-exit-status.s.

// RUN: rm -rf %t && mkdir %t
// RUN: %clang --target=powerpc-unknown-eabi -mcpu=e200z4251n3 -c %s -o %t/good.o
// RUN: not %clang --target=powerpc-unknown-eabi -mcpu=e200z4251n3 -c -DBAD %s -o %t/bad.o
// RUN: not %clang --target=powerpc-unknown-eabi -mcpu=e200z4251n3 -c %t/missing.c -o %t/missing.o
// RUN: not %clang --target=powerpc-unknown-eabi -mcpu=e200z4251n3 -fno-such-option -c %s -o %t/opt.o

int f(void) { return 0; }

#ifdef BAD
int g(void) { return undeclared; }
#endif
