// RUN: %clang_cc1 -triple powerpc-unknown-eabi -target-cpu e200z425Bn3 \
// RUN:   -emit-llvm -o - %s | FileCheck %s
// RUN: %clang_cc1 -triple powerpc-unknown-eabi -target-cpu e200z4251n3 \
// RUN:   -emit-llvm -o - %s | FileCheck %s --check-prefix=Z4251
// RUN: not %clang_cc1 -triple powerpc-unknown-eabi -target-cpu e200z710n3 \
// RUN:   -emit-llvm -o - %s 2>&1 | FileCheck %s --check-prefix=NOLSP

// LSP Clang builtins.
// Records the e200 behavior covered by lsp-builtins.
// [Req: STD117]
// [Req: SRS240]


// Records the e200 behavior covered by lsp-builtins.
// [Req: STD117]
// [Req: SRS240]
int test_zaddwgui(int a, int b) {
  // CHECK: call i32 @llvm.ppc.lsp.zaddwgui
  // Z4251: call i32 @llvm.ppc.lsp.zaddwgui
  // NOLSP: error:
  return __builtin_lsp_zaddwgui(a, b);
}

// Defines test zvaddw for the e200 target.
int test_zvaddw(int a, int b) {
  // CHECK: call i32 @llvm.ppc.lsp.zvaddw
  return __builtin_lsp_zvaddw(a, b);
}

// Defines test zldd for the e200 target.
int test_zldd(int a) {
  // CHECK: call i32 @llvm.ppc.lsp.zldd
  return __builtin_lsp_zldd(2, a);
}
