// REQUIRES: powerpc-registered-target
// RUN: %clang_cc1 -triple powerpc-unknown-eabi -target-cpu e200z4251n3 -mrelocation-model static -O2 \
// RUN:   -S -o - %s | FileCheck %s --check-prefixes=CHECK,BIG
// RUN: %clang_cc1 -triple powerpc-unknown-eabi -target-cpu e200z4251n3 -mrelocation-model static -O2 \
// RUN:   -msmall-data-limit 8 -S -o - %s | FileCheck %s --check-prefixes=CHECK,SMALL

// (-msmall-data-limit 8 is what the driver passes for -msdata=eabi.)
// Code in .text, read-only data in .rodata, initialised data in .data,
// zero-initialised data in .bss; with -msdata=eabi small objects in .sdata,
// .sbss and .sdata2; constructors in .init_array.

int init = 1;
int zero;
const volatile int ro = 2;
const volatile int ro_big[64] = {1};
int init_big[64] = {1};
int zero_big[64];
__attribute__((constructor)) void ctor(void) { zero = init + ro; }

// CHECK: .text
// CHECK-LABEL: ctor:
// BIG-DAG: .data
// BIG-DAG: .section .bss,"aw",@nobits
// BIG-DAG: .section .rodata,"a",@progbits
// SMALL-DAG: .section .sdata,"aw",@progbits
// SMALL-DAG: .section .sbss,"aw",@nobits
// SMALL-DAG: .section .sdata2,"a",@progbits
// SMALL-DAG: .section .rodata,"a",@progbits
// CHECK-DAG: .section .init_array,"aw",@init_array

// Records the e200 behavior covered by ppc-e200-sections.
// [Req: IRS025]
