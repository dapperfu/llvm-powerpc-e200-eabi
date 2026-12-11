// REQUIRES: powerpc-registered-target
// RUN: %clang --target=powerpc-unknown-eabi -mcpu=e200z4251n3 --no-default-config \
// RUN:   -fsyntax-only -Xclang -verify %s
// RUN: %clang --target=powerpc-unknown-eabi -mcpu=e200z4251n3 --no-default-config \
// RUN:   -dM -E %s | FileCheck %s
//
// Sizes and alignments of the C types, plain char unsigned, binary32 and
// binary64 floating types, big-endian byte order.
/* Verifies: IRS028 */
// expected-no-diagnostics

#define CHECK(T, S, A)                                                       \
  _Static_assert(sizeof(T) == (S), #T " size");                             \
  _Static_assert(_Alignof(T) == (A), #T " alignment")
CHECK(char, 1, 1);
CHECK(short, 2, 2);
CHECK(int, 4, 4);
CHECK(long, 4, 4);
CHECK(void *, 4, 4);
CHECK(long long, 8, 8);
CHECK(float, 4, 4);
CHECK(double, 8, 8);
_Static_assert((char)-1 > 0, "plain char is unsigned");

// CHECK-DAG: #define __CHAR_UNSIGNED__ 1
// CHECK-DAG: #define __BIG_ENDIAN__ 1
// CHECK-DAG: #define __FLT_MANT_DIG__ 24
// CHECK-DAG: #define __FLT_MAX_EXP__ 128
// CHECK-DAG: #define __DBL_MANT_DIG__ 53
// CHECK-DAG: #define __DBL_MAX_EXP__ 1024
