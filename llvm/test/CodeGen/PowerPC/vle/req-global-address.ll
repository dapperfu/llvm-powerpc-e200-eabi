; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z4251n3 -verify-machineinstrs < %s | FileCheck %s

; The address of a global object or function is formed from an absolute high
; adjusted and low part.

@g = global i32 0
declare void @f()

; CHECK-LABEL: load_global:
; CHECK: e_lis [[R:[0-9]+]], g@ha
; CHECK-NEXT: e_lwz 3, g@l([[R]])
define i32 @load_global() nounwind {
  %v = load i32, ptr @g
  ret i32 %v
}

; CHECK-LABEL: addr_function:
; CHECK: e_lis [[R:[0-9]+]], f@ha
; CHECK: e_add16i 3, [[R]], f@l
define ptr @addr_function() nounwind {
  ret ptr @f
}

; Records the e200 behavior covered by req-global-address.
; [Req: SRS060]
