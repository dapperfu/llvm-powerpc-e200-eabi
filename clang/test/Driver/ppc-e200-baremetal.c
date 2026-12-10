// For powerpc-unknown-eabi the driver links with the toolchain's own ld.lld
// and runtime directory, and runs no GCC driver, assembler or linker.

// RUN: %clang -### --target=powerpc-unknown-eabi -mcpu=e200z4251n3 \
// RUN:   -fuse-ld=lld %s 2>&1 | FileCheck %s
// CHECK-NOT: {{(gcc|powerpc-eabivle-|/as"|/ld")}}
// CHECK: "-cc1" "-triple" "powerpc-unknown-unknown-eabi"
// CHECK-SAME: "-target-cpu" "e200z4251n3"
// CHECK: ld.lld" "-Bstatic" "-m" "elf32ppc"
// CHECK-SAME: "-L{{.*}}clang-runtimes{{/|\\\\}}powerpc-unknown-eabi{{/|\\\\}}lib"
// CHECK-NOT: {{(gcc|powerpc-eabivle-)}}

// Records the e200 behavior covered by ppc-e200-baremetal.
// [Req: SRS106]
