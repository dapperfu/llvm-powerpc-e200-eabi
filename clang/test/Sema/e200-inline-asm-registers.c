// Verifies: SRS111
// Inline assembly register names, constraints and clobbers are checked
// against the selected processor. The e200z4251n3 has GPRs, CR fields, LR,
// CTR and SPE but no floating-point or vector registers, so f31, v3, vs1 and
// the "f", "d" and "v" constraints are errors, as is a GPR beyond r31. A
// classic core with AltiVec keeps its FPR and vector names.

// RUN: %clang_cc1 -triple powerpc-unknown-eabi -target-cpu e200z4251n3 -fsyntax-only -verify=e200 %s
// RUN: %clang_cc1 -triple powerpc-unknown-linux-gnu -target-cpu 970 -target-feature +altivec -fsyntax-only -verify=classic %s

void clobbers(void) {
  __asm__ volatile("" ::: "r31", "cr2", "lr", "ctr", "memory");
  __asm__ volatile("" ::: "f31"); // e200-error {{unknown register name 'f31' in asm}}
  __asm__ volatile("" ::: "v3");  // e200-error {{unknown register name 'v3' in asm}}
  __asm__ volatile("" ::: "vs1"); // e200-error {{unknown register name 'vs1' in asm}} classic-error {{unknown register name 'vs1' in asm}}
  __asm__ volatile("" ::: "r40"); // e200-error {{unknown register name 'r40' in asm}} classic-error {{unknown register name 'r40' in asm}}
  __asm__ volatile("" ::: "spefscr"); // classic-error {{unknown register name 'spefscr' in asm}}
}

void constraints(double x, float y, int i) {
  __asm__ volatile("" :: "r"(i));
  __asm__ volatile("" :: "d"(x)); // e200-error {{invalid input constraint 'd' in asm}}
  __asm__ volatile("" :: "f"(y)); // e200-error {{invalid input constraint 'f' in asm}}
}

register int good __asm__("r14");
register int bad __asm__("f14"); // e200-error {{unknown register name 'f14' in asm}}
