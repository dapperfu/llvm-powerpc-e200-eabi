// The e200z4251n3 is VLE only and has only the features its processor model
// implies; an option that disables VLE, enables an absent feature or selects
// a 64-bit target is an error. Options that only choose code generation stay
// accepted. Another processor keeps the baseline behaviour.

// RUN: not %clang -c --target=powerpc-unknown-eabi -mcpu=e200z4251n3 -mno-vle \
// RUN:   %s -o /dev/null 2>&1 | FileCheck %s --check-prefix=NOVLE
// NOVLE: error: option '-mno-vle' cannot be specified with '-mcpu=e200z4251n3'

// RUN: not %clang -c --target=powerpc-unknown-eabi -mcpu=e200z4251n3 -maltivec \
// RUN:   %s -o /dev/null 2>&1 | FileCheck %s --check-prefix=ALTIVEC
// ALTIVEC: error: option '-maltivec' cannot be specified with '-mcpu=e200z4251n3'

// RUN: not %clang -c --target=powerpc-unknown-eabi -mcpu=mpc5744p -mvsx \
// RUN:   %s -o /dev/null 2>&1 | FileCheck %s --check-prefix=VSX
// VSX: error: option '-mvsx' cannot be specified with '-mcpu=e200z4251n3'

// RUN: not %clang -c --target=powerpc-unknown-eabi -mcpu=e200z4251n3 -mspe2 \
// RUN:   %s -o /dev/null 2>&1 | FileCheck %s --check-prefix=SPE2
// SPE2: error: option '-mspe2' cannot be specified with '-mcpu=e200z4251n3'

// RUN: not %clang -c --target=powerpc-unknown-eabi -mcpu=e200z4251n3 -m64 \
// RUN:   %s -o /dev/null 2>&1 | FileCheck %s --check-prefix=M64
// M64: error: option '-mcpu=e200z4251n3' cannot be specified on this target

// RUN: %clang -c --target=powerpc-unknown-eabi -mcpu=e200z4251n3 -mvle \
// RUN:   -msoft-float -mlongcall -misel %s -o /dev/null
// RUN: %clang -c --target=powerpc-unknown-eabi -mcpu=e500 -maltivec %s -o /dev/null

// REQUIRES: powerpc-registered-target
int x;

// Verifies: SRS007
// Verifies: SRS107
