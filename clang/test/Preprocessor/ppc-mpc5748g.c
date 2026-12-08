/// Predefined macros for the MPC5748G configurations.
/// Endianness is not recorded in reference/chips/MPC5748G/MPC5748G.md.
/// Verifies: IRS055
/// Verifies: IRS056
/// Verifies: STD084

// RUN: %clang_cc1 -E -dM -ffreestanding -triple=powerpc-unknown-eabi \
// RUN:   -target-cpu e200z4204n3 < /dev/null | \
// RUN:   FileCheck %s -match-full-lines --check-prefix=Z420 \
// RUN:     --implicit-check-not=__powerpc64__ --implicit-check-not=__ALTIVEC__ \
// RUN:     --implicit-check-not=__SPE__ --implicit-check-not=_SOFT_FLOAT \
// RUN:     --implicit-check-not=__BIG_ENDIAN__ \
// RUN:     --implicit-check-not=__LITTLE_ENDIAN__ \
// RUN:     --implicit-check-not=__PPCE200Z4__
// RUN: %clang_cc1 -E -dM -ffreestanding -triple=powerpc-unknown-eabi \
// RUN:   -target-cpu e200z210n3 < /dev/null | \
// RUN:   FileCheck %s -match-full-lines --check-prefixes=Z420,SOFT \
// RUN:     --implicit-check-not=__powerpc64__ --implicit-check-not=__ALTIVEC__ \
// RUN:     --implicit-check-not=__SPE__ --implicit-check-not=__BIG_ENDIAN__ \
// RUN:     --implicit-check-not=__LITTLE_ENDIAN__ \
// RUN:     --implicit-check-not=__PPCE200Z2__

// SOFT: #define _SOFT_FLOAT 1
// Z420: #define __ELF__ 1
// Z420: #define __NO_FPRS__ 1
// Z420: #define __PPC__ 1
// Z420: #define __VLE__ 1
// Z420: #define __powerpc__ 1
