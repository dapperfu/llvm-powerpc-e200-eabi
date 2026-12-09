// e200z710n3 begins with e200z7; that family macro must not be defined.
// MPC5777MRM Rev. 4.3 Chapter 15: VLE + scalar EFPU2; no SPE.
// Verifies: SRS232
// Verifies: SRS233

// RUN: %clang_cc1 -E -dM -ffreestanding -triple=powerpc-unknown-eabi \
// RUN:   -target-cpu e200z710n3 < /dev/null | \
// RUN:   FileCheck %s \
// RUN:     --implicit-check-not=#define\ __PPCE200Z7__ \
// RUN:     --implicit-check-not=#define\ __SPE__

// CHECK: #define __NO_FPRS__ 1
// CHECK: #define __PPCVLE__ 1
// CHECK: #define __VLE__ 1
