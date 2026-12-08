// MPC5566RM, Rev. 2, Table 1-1 names the core e200z6 and sets VLE to yes.
// Section 3.4 cites the addendum "e200z6 with VLE". e200z6vle is that
// compiler spelling. Book E is the default; -mvle selects VLE.
// MPC5674F is the existing e200z760 (AN4341; e200z760RM cover). The device
// name is not a second processor.

// RUN: %clang -### -c --target=powerpc-unknown-eabi -mcpu=e200z6vle %s 2>&1 \
// RUN:   | FileCheck %s --check-prefix=Z6VLE
// RUN: %clang -### -c --target=powerpc-unknown-eabi -mcpu=mpc5566 %s 2>&1 \
// RUN:   | FileCheck %s --check-prefix=Z6VLE
// Z6VLE: "-target-cpu" "e200z6vle"
// Z6VLE-NOT: "-target-feature" "+vle"
// Z6VLE: "-mfloat-abi" "hard"

// RUN: %clang -### -c --target=powerpc-unknown-eabi -mcpu=mpc5566 -mvle %s \
// RUN:   2>&1 | FileCheck %s --check-prefix=VLE
// VLE: "-target-cpu" "e200z6vle"
// VLE: "-target-feature" "+vle"

// RUN: %clang -E -dM --target=powerpc-unknown-eabi -mcpu=mpc5566 %s \
// RUN:   | FileCheck %s --check-prefix=Z6MACRO \
// RUN:       --implicit-check-not=#define\ __VLE__ \
// RUN:       --implicit-check-not=#define\ __SPE2__ \
// RUN:       --implicit-check-not=#define\ __PPCE200Z6VLE__
// RUN: %clang -E -dM --target=powerpc-unknown-eabi -mcpu=e200z6vle %s \
// RUN:   | FileCheck %s --check-prefix=Z6MACRO \
// RUN:       --implicit-check-not=#define\ __VLE__ \
// RUN:       --implicit-check-not=#define\ __SPE2__ \
// RUN:       --implicit-check-not=#define\ __PPCE200Z6VLE__
// Z6MACRO: #define __PPCE200Z6__ 1
// Z6MACRO: #define __SPE__ 1

// RUN: %clang -### -c --target=powerpc-unknown-eabi -mcpu=e200z760 %s 2>&1 \
// RUN:   | FileCheck %s --check-prefix=Z760
// RUN: %clang -### -c --target=powerpc-unknown-eabi -mcpu=mpc5674f %s 2>&1 \
// RUN:   | FileCheck %s --check-prefix=Z760
// Z760: "-target-cpu" "e200z760"

// RUN: %clang -E -dM --target=powerpc-unknown-eabi -mcpu=mpc5674f %s \
// RUN:   | FileCheck %s --check-prefix=Z760MACRO \
// RUN:       --implicit-check-not=#define\ __PPCE200Z7__ \
// RUN:       --implicit-check-not=#define\ __SPE2__
// Z760MACRO: #define __SPE__ 1
// Z760MACRO: #define __VLE__ 1
