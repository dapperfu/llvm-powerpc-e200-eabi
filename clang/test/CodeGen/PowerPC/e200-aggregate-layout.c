// REQUIRES: powerpc-registered-target
// RUN: %clang --target=powerpc-unknown-eabi -mcpu=e200z4251n3 --no-default-config \
// RUN:   -fsyntax-only -Xclang -verify %s
// RUN: %clang --target=powerpc-unknown-eabi -mcpu=e200z4251n3 --no-default-config \
// RUN:   -O1 -S -emit-llvm -o - %s | FileCheck %s
//
// Structures, unions, arrays and bit-fields follow the SVR4 PowerPC ABI as
// amended by the EABI: members at offsets rounded to their alignment, the
// aggregate aligned to its most aligned member and padded to a multiple of
// it, bit-fields allocated from the most significant bit of their unit,
// a zero-width bit-field moving to the next unit, and a bit-field never
// crossing a boundary of its declared type.
/* Verifies: IRS030 */
// expected-no-diagnostics
#include <stddef.h>

struct a { char c; double d; short s; };
_Static_assert(offsetof(struct a, d) == 8, "");
_Static_assert(offsetof(struct a, s) == 16, "");
_Static_assert(sizeof(struct a) == 24 && _Alignof(struct a) == 8, "");

struct e { char c[3]; };
_Static_assert(sizeof(struct e) == 3 && _Alignof(struct e) == 1, "");

union u { char c[5]; int i; };
_Static_assert(sizeof(union u) == 8 && _Alignof(union u) == 4, "");

struct arr { short s; int v[2]; };
_Static_assert(offsetof(struct arr, v) == 4 && sizeof(struct arr) == 12, "");

struct b { unsigned a : 3; unsigned b : 7; unsigned char c; };
_Static_assert(sizeof(struct b) == 4 && offsetof(struct b, c) == 2, "");

struct z { char c; int : 0; char d; };
_Static_assert(offsetof(struct z, d) == 4 && sizeof(struct z) == 5, "");

struct x { unsigned char p : 6; unsigned char q : 4; };
_Static_assert(sizeof(struct x) == 2, "q does not cross a char boundary");

// The first bit-field is in the most significant bits of the first byte.
// CHECK-LABEL: define{{.*}} i32 @first_byte()
// CHECK: ret i32 224
int first_byte(void) {
  union { struct b s; unsigned char by[4]; } v = {{0}};
  v.s.a = 7;
  return v.by[0];
}
