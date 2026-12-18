/*
 * Purpose: Check the e200 predefines that select VLE sources and the floating-point layout.
 * Rationale: compiler-rt savegpr.S and EWL choose VLE code from __VLE__. Scalar embedded floating point has no FPRs and the SPE long double.
 * Reference: e200_references/instructions/AN4802.pdf, Table 3
 */

// RUN: %clang -E -dM --target=powerpc-unknown-eabi -mcpu=e200z0 %s | FileCheck --check-prefix=VLE %s
// RUN: %clang -E -dM --target=powerpc-unknown-eabi -mcpu=e200z760 %s | FileCheck --check-prefix=VLE %s
// VLE: #define __PPC_VLE__ 1
// VLE: #define __VLE__ 1

// RUN: %clang -E -dM --target=powerpc-unknown-eabi -mcpu=e200z760 -mno-vle %s | FileCheck --check-prefix=BOOKE %s
// RUN: %clang -E -dM --target=powerpc-unknown-eabi -mcpu=e200z6 %s | FileCheck --check-prefix=BOOKE %s
// BOOKE-NOT: __VLE__

// RUN: %clang -E -dM --target=powerpc-unknown-eabi -mcpu=e200z4201n3 %s | FileCheck --check-prefix=SCALAR %s
// RUN: %clang -E -dM --target=powerpc-unknown-eabi -mcpu=e200z7260n3 %s | FileCheck --check-prefix=SCALAR %s
// SCALAR-NOT: __SPE__
// SCALAR: #define __LDBL_MANT_DIG__ 53
// SCALAR: #define __NO_FPRS__ 1
