// For the e200z4251n3 the default DWARF version is 4; options still select
// version 5, and other processors keep the baseline default.

// RUN: %clang -### -c -g --target=powerpc-unknown-eabi -mcpu=e200z4251n3 %s 2>&1 \
// RUN:   | FileCheck %s --check-prefix=V4
// RUN: %clang -### -c -g --target=powerpc-unknown-eabi -mcpu=mpc5744p %s 2>&1 \
// RUN:   | FileCheck %s --check-prefix=V4
// V4: "-dwarf-version=4"

// RUN: %clang -### -c -gdwarf-5 --target=powerpc-unknown-eabi -mcpu=e200z4251n3 \
// RUN:   %s 2>&1 | FileCheck %s --check-prefix=V5
// RUN: %clang -### -c -g -fdebug-default-version=5 --target=powerpc-unknown-eabi \
// RUN:   -mcpu=e200z4251n3 %s 2>&1 | FileCheck %s --check-prefix=V5
// RUN: %clang -### -c -g --target=powerpc-unknown-eabi -mcpu=e500 %s 2>&1 \
// RUN:   | FileCheck %s --check-prefix=V5
// V5: "-dwarf-version=5"

// Records the e200 behavior covered by ppc-e200-dwarf-version.
// [Req: IRS036]
