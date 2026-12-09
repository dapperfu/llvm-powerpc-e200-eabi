// S32R274 requires an explicit core. S32R372 selects e200z7260n3.
// Reference: S32R274RM Rev. 4, 05/2018, Table 13-1 and section 13.2.

// RUN: not %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=s32r274 \
// RUN:   2>&1 | FileCheck %s --check-prefix=CHIP
// CHIP: error: CPU 's32r274' is ambiguous
// CHIP: multiple programmable CPU architectures
// CHIP: e200z7260n3 (Core_1 and Core_2), e200z4201n3 (Core_0)

// RUN: %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=s32r372 \
// RUN:   2>&1 | FileCheck %s --check-prefix=ALIAS
// ALIAS: "-target-cpu" "e200z7260n3"

// RUN: %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=e200z7260n3 \
// RUN:   2>&1 | FileCheck %s --check-prefix=Z7
// Z7: "-target-cpu" "e200z7260n3"

// RUN: %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=e200z4201n3 \
// RUN:   2>&1 | FileCheck %s --check-prefix=Z4
// Z4: "-target-cpu" "e200z4201n3"

// RUN: not %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=e200z419 \
// RUN:   2>&1 | FileCheck %s --check-prefix=CHECKER
// CHECKER: error: CPU 'e200z419' is ambiguous
// CHECKER: lockstep checker

// RUN: not %clang -c --target=powerpc-unknown-eabi -mcpu=e200z4201n3 -mno-vle \
// RUN:   %s -o /dev/null 2>&1 | FileCheck %s --check-prefix=NOVLE
// NOVLE: error: option '-mno-vle' cannot be specified with '-mcpu=e200z4201n3'
// RUN: not %clang -c --target=powerpc-unknown-eabi -mcpu=e200z7260n3 -mno-vle \
// RUN:   %s -o /dev/null 2>&1 | FileCheck %s --check-prefix=Z7NOVLE
// Z7NOVLE: error: option '-mno-vle' cannot be specified with '-mcpu=e200z7260n3'

// RUN: %clang -### -c --target=powerpc-unknown-eabi %s \
// RUN:   -mcpu=e200z7260n3 -mspe2 2>&1 | FileCheck %s --check-prefix=SPEOK
// SPEOK: "-target-cpu" "e200z7260n3"
// SPEOK: "-target-feature" "+spe2"
// RUN: not %clang -c --target=powerpc-unknown-eabi -mcpu=e200z4201n3 -mspe2 \
// RUN:   %s -o /dev/null 2>&1 | FileCheck %s --check-prefix=NOSPE2
// NOSPE2: error: option '-mspe2' cannot be specified with '-mcpu=e200z4201n3'
