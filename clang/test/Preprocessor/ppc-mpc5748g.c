/// Predefined macros for the MPC5748G configurations.
/// Endianness is not recorded in reference/chips/MPC5748G/MPC5748G.md.
/// Section 58.1 names the cores and does not print instruction
/// endianness. The test checks that neither endian macro is
/// predefined. Those checks were not changed.
///
/// Requirements:
///   MISSING - Derived device-specific requirement requires formal
///   allocation.
///
/// References:
///   NXP:
///     chips/MPC5748G Reference Manual [MPC5748GRM].pdf
///     Document: MPC5748G Reference Manual
///     Revision: Rev. 7.1
///     Date: 01/2019
///     Section: 58.1 Overview of the e200z210n3 and e200z4204n3 cores
///     Page: 2867
///     PDF Page: 2867
///     The page names two e200z4204n3 cores and one e200z210n3
///     core. It does not print instruction endianness.
///
/// Applicability:
///   Chip: MPC5748G
///   Silicon: unavailable
///   Core: e200z4204n3 and e200z210n3, as named on the page
///   Restrictions: The checks stay as written.
///
/// Errata:
///   UNAVAILABLE. No mask-set errata file was opened.
///
/// Reference Assessment:
///   SINGLE_PARTIAL
///
/// Verification:
///   The checks were not changed. This commit did not run the
///   test.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Device-to-core configuration traceability.
///   Review: AI-assisted reference check only. Independent human
///   review is outstanding.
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
