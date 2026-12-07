// The full core names do not take the six-character family macro. e200z760
// and e200z759n3 both begin with e200z7; that prefix is not these cores.
// e200z760RM, Rev. 2, cover (PDF page 1). e200z759n3CRM, Rev. 2, chapter 1
// (printed page 23, PDF page 21).
// Verifies: SRS213
// Verifies: SRS214
// Verifies: SRS217

// RUN: %clang_cc1 -E -dM -ffreestanding -triple=powerpc-unknown-eabi \
// RUN:   -target-cpu e200z760 < /dev/null | \
// RUN:   FileCheck %s --check-prefixes=COMMON,VLE,SPE \
// RUN:     --implicit-check-not=#define\ __PPCE200Z7__ \
// RUN:     --implicit-check-not=#define\ __PPCE200Z4__
// RUN: %clang_cc1 -E -dM -ffreestanding -triple=powerpc-unknown-eabi \
// RUN:   -target-cpu e200z760n3 < /dev/null | \
// RUN:   FileCheck %s --check-prefixes=COMMON,VLE,SPE \
// RUN:     --implicit-check-not=#define\ __PPCE200Z7__ \
// RUN:     --implicit-check-not=#define\ __PPCE200Z4__
// RUN: %clang_cc1 -E -dM -ffreestanding -triple=powerpc-unknown-eabi \
// RUN:   -target-cpu e200z759n3 < /dev/null | \
// RUN:   FileCheck %s --check-prefixes=COMMON,VLE,SPE \
// RUN:     --implicit-check-not=#define\ __PPCE200Z7__ \
// RUN:     --implicit-check-not=#define\ __PPCE200Z4__

// COMMON: #define __NO_FPRS__ 1
// COMMON: #define __NO_LWSYNC__ 1
// VLE: #define __PPCVLE__ 1
// SPE: #define __SPE__ 1
// VLE: #define __VLE__ 1
