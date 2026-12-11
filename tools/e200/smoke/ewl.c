/*
 * Purpose: Give each VLE hard-float target a C program that calls printf and sqrt.
 * Rationale: Those calls have to come from the variant's EWL C99 and math libraries, which is the acceptance for delivering EWL with the toolchain.
 * Assumptions: The default clang config supplies the EWL headers and __PPC_EABI__, and -lc pulls libc99, libm, and librt. The program provides _start because the package has no crt0.
 * Constraints: Semihosting is the only extra library. One translation unit.
 * Reference: [Req: SRS231], plans/20261211_111737_working-target-runtimes.md
 * Reference: [Req: SRS283], plans/20261211_111737_working-target-runtimes.md
 * Reference: [Req: STD200], plans/20261211_111737_working-target-runtimes.md
 */

#include <math.h>
#include <stdio.h>

int main(void) { return printf("%d\n", (int)sqrt(4.0)) > 0 ? 0 : 1; }

void _start(void) { (void)main(); }
