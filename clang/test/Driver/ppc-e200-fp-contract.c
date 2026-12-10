// For the e200z4251n3 the driver turns floating-point contraction off unless
// an option asks for it, so a*b+c is not fused into efsmadd by default.
// Other processors keep the baseline default.

// RUN: %clang -### -c --target=powerpc-unknown-eabi -mcpu=e200z4251n3 %s 2>&1 \
// RUN:   | FileCheck %s --check-prefix=OFF
// RUN: %clang -### -c --target=powerpc-unknown-eabi -mcpu=mpc5744p %s 2>&1 \
// RUN:   | FileCheck %s --check-prefix=OFF
// OFF: "-ffp-contract=off"

// RUN: %clang -### -c --target=powerpc-unknown-eabi -mcpu=e200z4251n3 \
// RUN:   -ffp-contract=on %s 2>&1 | FileCheck %s --check-prefix=ON
// RUN: %clang -### -c --target=powerpc-unknown-eabi -mcpu=e500 %s 2>&1 \
// RUN:   | FileCheck %s --check-prefix=ON
// ON: "-ffp-contract=on"

// RUN: %clang -### -c --target=powerpc-unknown-eabi -mcpu=e200z4251n3 \
// RUN:   -ffast-math %s 2>&1 | FileCheck %s --check-prefix=FAST
// FAST: "-ffp-contract=fast"

// REQUIRES: powerpc-registered-target
// RUN: %clang -S -O2 --target=powerpc-unknown-eabi -mcpu=e200z4251n3 %s -o - \
// RUN:   | FileCheck %s --check-prefix=ASM
// ASM-LABEL: madd:
// ASM-NOT: efsmadd
// ASM: efsmul
// ASM: efsadd
// Defines madd for the e200 target.
float madd(float a, float b, float c) { return a * b + c; }

// Records the e200 behavior covered by ppc-e200-fp-contract.
// [Req: SRS084]
