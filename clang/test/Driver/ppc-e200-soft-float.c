// -msoft-float for the e200z4251n3 turns off hard float, so the back end emits
// no embedded floating-point instruction.

// RUN: %clang -### -c --target=powerpc-unknown-eabi -mcpu=e200z4251n3 \
// RUN:   -msoft-float %s 2>&1 | FileCheck %s
// CHECK: "-target-feature" "-hard-float"
// CHECK: "-mfloat-abi" "soft"

// Records the e200 behavior covered by ppc-e200-soft-float.
// [Req: SRS083]
