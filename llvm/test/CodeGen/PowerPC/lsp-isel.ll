; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z425Bn3 < %s | FileCheck %s
; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z4251n3 < %s | FileCheck %s --check-prefix=Z4251

; 1:1 LSP intrinsic selection.
; Verifies: STD117
; Verifies: SRS240

declare i32 @llvm.ppc.lsp.zaddwgui(i32, i32)
declare i32 @llvm.ppc.lsp.zvaddw(i32, i32)
declare i32 @llvm.ppc.lsp.zldd(i32, i32)

define i32 @test_zaddwgui(i32 %a, i32 %b) {
; CHECK-LABEL: test_zaddwgui
; CHECK: zaddwgui
; Z4251: zaddwgui
  %r = call i32 @llvm.ppc.lsp.zaddwgui(i32 %a, i32 %b)
  ret i32 %r
}

define i32 @test_zvaddw(i32 %a, i32 %b) {
; CHECK-LABEL: test_zvaddw
; CHECK: zvaddw
  %r = call i32 @llvm.ppc.lsp.zvaddw(i32 %a, i32 %b)
  ret i32 %r
}

define i32 @test_zldd(i32 %a) {
; CHECK-LABEL: test_zldd
; CHECK: zldd
  %r = call i32 @llvm.ppc.lsp.zldd(i32 2, i32 %a)
  ret i32 %r
}
