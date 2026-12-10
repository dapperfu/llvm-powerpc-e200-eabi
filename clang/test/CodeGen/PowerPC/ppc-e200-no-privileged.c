// REQUIRES: powerpc-registered-target
// RUN: %clang -S -O2 --target=powerpc-unknown-eabi -mcpu=e200z4251n3 %s -o - \
// RUN:   | FileCheck %s
// RUN: %clang -S -O0 --target=powerpc-unknown-eabi -mcpu=e200z4251n3 %s -o - \
// RUN:   | FileCheck %s

// C code that uses calls, switches, atomics, volatile accesses, floating
// point, 64-bit arithmetic, variable arguments and large frames produces no
// privileged instruction (MSR, SPR, TLB, cache-management or interrupt
// return instructions).

#include <stdarg.h>
volatile int reg;
int counter;
// Defines wide for the e200 target.
long long wide(long long a, long long b) { return a / b + (a << 7); }
// Defines flt for the e200 target.
float flt(float a, int i) { return a * (float)i; }
// Defines sum for the e200 target.
int sum(int n, ...) {
  va_list ap; int s = 0;
  va_start(ap, n);
  for (int i = 0; i < n; ++i) s += va_arg(ap, int);
  va_end(ap);
  return s;
}
// Defines sw for the e200 target.
int sw(int x) {
  switch (x) { case 0: return 3; case 1: return 9; case 2: return 27;
               case 3: return 81; case 4: return 243; default: return -1; }
}
// Defines big for the e200 target.
int big(int i) { char buf[4096]; buf[i] = 1; reg = buf[i ^ 1]; return buf[3]; }
// Defines atom for the e200 target.
int atom(void) { return __atomic_fetch_add(&counter, 1, __ATOMIC_SEQ_CST); }

// CHECK-NOT: {{[[:space:]](mtmsr|mfmsr|wrtee|wrteei|mtspr|mfspr|rfi|se_rfi|rfci|se_rfci|rfdi|se_rfdi|rfmci|se_rfmci|tlb[a-z]*|dcbi|iccci|dci|ici|mtdcr|mfdcr|mtpmr|mfpmr)[[:space:]]}}

// Records the e200 behavior covered by ppc-e200-no-privileged.
// [Req: IRS044]
