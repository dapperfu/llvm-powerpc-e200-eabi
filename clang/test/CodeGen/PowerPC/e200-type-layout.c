// REQUIRES: powerpc-registered-target
// RUN: %clang --target=powerpc-unknown-eabi -mcpu=e200z4251n3 --no-default-config \
// RUN:   -fsyntax-only -Xclang -verify %s
//
// Scalars, enumerations, arrays, structures, unions and bit-fields have the
// sizes and alignments of the IRS binary interface.
/* Verifies: SRS094 */
// expected-no-diagnostics
#include <stddef.h>

#define L(T, S, A) _Static_assert(sizeof(T) == (S) && _Alignof(T) == (A), #T)
L(_Bool, 1, 1);
L(char, 1, 1);
L(short, 2, 2);
L(int, 4, 4);
L(long, 4, 4);
L(long long, 8, 8);
L(float, 4, 4);
L(double, 8, 8);
L(void *, 4, 4);
L(void (*)(void), 4, 4);

enum small { S0, S1 };
enum big { B0 = 0x7fffffff };
L(enum small, 4, 4);
L(enum big, 4, 4);

L(short[3], 6, 2);
L(double[2], 16, 8);

struct s { char c; long long v; };
L(struct s, 16, 8);
union un { short s; char c[3]; };
L(union un, 4, 2);
struct bf { int a : 1; char b; };
L(struct bf, 4, 4);
_Static_assert(offsetof(struct bf, b) == 1, "");
