// IRS049 macros for the e200z425n3. The name begins with e200z4; that prefix
// is not this core.
// Records the e200 behavior covered by ppc-e200z425n3.
// [Req: IRS049]
// [Req: SRS180]

// RUN: %clang_cc1 -E -dM -ffreestanding -triple=powerpc-unknown-eabi \
// RUN:   -target-cpu e200z425n3 < /dev/null | \
// RUN:   FileCheck %s --check-prefixes=COMMON,VLE \
// RUN:     --implicit-check-not=#define\ __PPCE200Z4__ \
// RUN:     --implicit-check-not=#define\ __SPE__ \
// RUN:     --implicit-check-not=#define\ __ALTIVEC__ \
// RUN:     --implicit-check-not=#define\ __powerpc64__ \
// RUN:     --implicit-check-not=#define\ _SOFT_FLOAT
// RUN: %clang_cc1 -E -dM -ffreestanding -triple=powerpc-unknown-eabi \
// RUN:   -target-cpu e200z425n3 -target-feature -hard-float < /dev/null | \
// RUN:   FileCheck %s --check-prefixes=COMMON,SOFT,VLE \
// RUN:     --implicit-check-not=#define\ __PPCE200Z4__ \
// RUN:     --implicit-check-not=#define\ __SPE__

// SOFT: #define _SOFT_FLOAT 1
// COMMON: #define __BIG_ENDIAN__ 1
// COMMON: #define __ELF__ 1
// COMMON: #define __NO_FPRS__ 1
// VLE: #define __PPCVLE__ 1
// COMMON: #define __PPC__ 1
// VLE: #define __VLE__ 1
// COMMON: #define __powerpc__ 1
