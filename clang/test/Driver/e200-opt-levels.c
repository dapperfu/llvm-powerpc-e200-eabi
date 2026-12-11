// REQUIRES: powerpc-registered-target
// The driver accepts -O0, -O1, -O2, -O3, -Os and -Oz and each sets the
// optimisation level of the compilation.
/* Verifies: IRS006 */

// RUN: %clang --target=powerpc-unknown-eabi -mcpu=e200z4251n3 --no-default-config -O0 -S -emit-llvm -o - %s | FileCheck %s --check-prefix=O0
// RUN: %clang --target=powerpc-unknown-eabi -mcpu=e200z4251n3 --no-default-config -O1 -S -emit-llvm -o - %s | FileCheck %s --check-prefix=OPT
// RUN: %clang --target=powerpc-unknown-eabi -mcpu=e200z4251n3 --no-default-config -O2 -S -emit-llvm -o - %s | FileCheck %s --check-prefix=OPT
// RUN: %clang --target=powerpc-unknown-eabi -mcpu=e200z4251n3 --no-default-config -O3 -S -emit-llvm -o - %s | FileCheck %s --check-prefix=OPT
// RUN: %clang --target=powerpc-unknown-eabi -mcpu=e200z4251n3 --no-default-config -Os -S -emit-llvm -o - %s | FileCheck %s --check-prefixes=OPT,OS
// RUN: %clang --target=powerpc-unknown-eabi -mcpu=e200z4251n3 --no-default-config -Oz -S -emit-llvm -o - %s | FileCheck %s --check-prefixes=OPT,OZ
// RUN: %clang --target=powerpc-unknown-eabi -mcpu=e200z4251n3 --no-default-config -O0 -### -c %s 2>&1 | FileCheck %s --check-prefix=CC1 -DO=-O0
// RUN: %clang --target=powerpc-unknown-eabi -mcpu=e200z4251n3 --no-default-config -O3 -### -c %s 2>&1 | FileCheck %s --check-prefix=CC1 -DO=-O3
// RUN: %clang --target=powerpc-unknown-eabi -mcpu=e200z4251n3 --no-default-config -Os -### -c %s 2>&1 | FileCheck %s --check-prefix=CC1 -DO=-Os
// RUN: %clang --target=powerpc-unknown-eabi -mcpu=e200z4251n3 --no-default-config -Oz -### -c %s 2>&1 | FileCheck %s --check-prefix=CC1 -DO=-Oz

// CC1: "-cc1"{{.*}} "[[O]]"
// O0: define{{.*}} i32 @f({{.*}}) [[A:#[0-9]+]]
// O0: alloca
// O0: attributes [[A]] = {{{.*}}optnone
// OPT: define{{.*}} i32 @f(
// OPT-NOT: alloca
// OPT: ret i32 %
// OS: attributes #{{[0-9]+}} = {{{.*}}optsize
// OZ: attributes #{{[0-9]+}} = {{{.*}}minsize
int f(int a) { return a + 1; }
