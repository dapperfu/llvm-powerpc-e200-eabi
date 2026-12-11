// REQUIRES: powerpc-registered-target
// RUN: %clang --target=powerpc-unknown-eabi -mcpu=e200z4251n3 --no-default-config \
// RUN:   -ffreestanding -nostdlibinc -std=c17 -fsyntax-only -Xclang -verify %s
//
// The toolchain supplies every header that ISO/IEC 9899:2018 requires of a
// freestanding implementation, with the values of the target.
/* Verifies: SRS114 */
// expected-no-diagnostics
#include <float.h>
#include <iso646.h>
#include <limits.h>
#include <stdalign.h>
#include <stdarg.h>
#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>
#include <stdnoreturn.h>

_Static_assert(CHAR_BIT == 8 && CHAR_MIN == 0 && CHAR_MAX == 255, "");
_Static_assert(SHRT_MAX == 32767 && INT_MAX == 2147483647, "");
_Static_assert(LONG_MAX == 2147483647L && LLONG_MAX == 9223372036854775807LL, "");
_Static_assert(FLT_MANT_DIG == 24 && DBL_MANT_DIG == 53 && FLT_RADIX == 2, "");
_Static_assert(sizeof(size_t) == 4 && sizeof(ptrdiff_t) == 4, "");
_Static_assert(SIZE_MAX == 4294967295U && PTRDIFF_MAX == 2147483647, "");
_Static_assert(sizeof(int8_t) == 1 && sizeof(int16_t) == 2, "");
_Static_assert(sizeof(int32_t) == 4 && sizeof(int64_t) == 8, "");
_Static_assert(INTPTR_MAX == 2147483647 && UINTPTR_MAX == 4294967295U, "");
_Static_assert(alignof(max_align_t) == 8, "");
_Static_assert(offsetof(struct { char c; int i; }, i) == 4, "");
_Static_assert(true and not false, "");
noreturn void stop(void);
int sum(int n, ...) {
  va_list ap;
  int s;
  va_start(ap, n);
  s = va_arg(ap, int);
  va_end(ap);
  return s;
}
