/*
 * Purpose: Give every working target a freestanding program that needs a compiler-rt helper.
 * Rationale: A 64-bit divide is lowered to a helper the builtins archive must provide, so a successful link shows that archive is the one the driver selected.
 * Assumptions: The program is linked with -nostdlib and -rtlib=compiler-rt, and it provides its own _start.
 * Constraints: No C library and no default config. One translation unit.
 * Reference: [Req: SRS283], plans/20261211_111737_working-target-runtimes.md
 * Reference: [Req: STD200], plans/20261211_111737_working-target-runtimes.md
 */

long long split(long long a, long long b) { return a / b; }

void _start(void) { (void)split(1, 1); }
