// Verifies: SRS162
// The compiler and the integrated assembler report a malformed source as an
// error: they exit nonzero without crashing ("not" fails the test on a
// signal) and write no output file. The linker and binary utilities are
// checked in lld/test/ELF/e200-malformed-input.test.

// RUN: rm -rf %t && split-file %s %t && cd %t
// RUN: not %clang --target=powerpc-unknown-eabi -mcpu=e200z4251n3 -c trunc.c -o trunc.o 2>&1 | FileCheck %s
// RUN: not ls trunc.o
// RUN: not %clang --target=powerpc-unknown-eabi -mcpu=e200z4251n3 -c binary.c -o binary.o 2>&1 | FileCheck %s
// RUN: not ls binary.o
// RUN: not %clang --target=powerpc-unknown-eabi -mcpu=e200z4251n3 -c junk.s -o junk.o 2>&1 | FileCheck %s
// RUN: not ls junk.o

// CHECK: error:

//--- trunc.c
int f(void) { return 1

//--- binary.c
int x = "\x01;
@@@ ### $$$

//--- junk.s
.globl f
f:
  e_li 3,
  .section
