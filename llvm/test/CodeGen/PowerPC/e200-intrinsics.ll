; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z4251n3 < %s | FileCheck %s
;
; The target-independent intrinsics for bit manipulation, overflow-checked
; arithmetic, saturating arithmetic, trap, return address, frame address,
; stack save and restore, and variable-sized stack allocation are lowered
; for e200 without calls to a runtime function.
;
; Verifies: SRS068

target triple = "powerpc-unknown-eabi"

declare i32 @llvm.ctpop.i32(i32)
declare i32 @llvm.ctlz.i32(i32, i1)
declare i32 @llvm.cttz.i32(i32, i1)
declare i32 @llvm.bswap.i32(i32)
declare i32 @llvm.bitreverse.i32(i32)
declare {i32, i1} @llvm.sadd.with.overflow.i32(i32, i32)
declare {i32, i1} @llvm.umul.with.overflow.i32(i32, i32)
declare i32 @llvm.sadd.sat.i32(i32, i32)
declare i32 @llvm.usub.sat.i32(i32, i32)
declare void @llvm.trap()
declare ptr @llvm.returnaddress(i32)
declare ptr @llvm.frameaddress.p0(i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)
declare void @g(ptr)

; CHECK-LABEL: pop:
; CHECK-NOT:   {{e_bl|se_bl}}
; CHECK:       se_blr
define i32 @pop(i32 %x) {
  %r = call i32 @llvm.ctpop.i32(i32 %x)
  ret i32 %r
}

; CHECK-LABEL: clz:
; CHECK:       cntlzw 3, 3
; CHECK-NOT:   {{e_bl|se_bl}}
; CHECK:       se_blr
define i32 @clz(i32 %x) {
  %r = call i32 @llvm.ctlz.i32(i32 %x, i1 false)
  ret i32 %r
}

; CHECK-LABEL: ctz:
; CHECK-NOT:   {{e_bl|se_bl}}
; CHECK:       se_blr
define i32 @ctz(i32 %x) {
  %r = call i32 @llvm.cttz.i32(i32 %x, i1 false)
  ret i32 %r
}

; CHECK-LABEL: bsw:
; CHECK-NOT:   {{e_bl|se_bl}}
; CHECK:       se_blr
define i32 @bsw(i32 %x) {
  %r = call i32 @llvm.bswap.i32(i32 %x)
  ret i32 %r
}

; CHECK-LABEL: brev:
; CHECK-NOT:   {{e_bl|se_bl}}
; CHECK:       se_blr
define i32 @brev(i32 %x) {
  %r = call i32 @llvm.bitreverse.i32(i32 %x)
  ret i32 %r
}

; CHECK-LABEL: saddo:
; CHECK-NOT:   {{e_bl|se_bl}}
; CHECK:       se_blr
define i1 @saddo(i32 %a, i32 %b) {
  %r = call {i32, i1} @llvm.sadd.with.overflow.i32(i32 %a, i32 %b)
  %o = extractvalue {i32, i1} %r, 1
  ret i1 %o
}

; CHECK-LABEL: umulo:
; CHECK-NOT:   {{e_bl|se_bl}}
; CHECK:       se_blr
define i1 @umulo(i32 %a, i32 %b) {
  %r = call {i32, i1} @llvm.umul.with.overflow.i32(i32 %a, i32 %b)
  %o = extractvalue {i32, i1} %r, 1
  ret i1 %o
}

; CHECK-LABEL: ssat:
; CHECK-NOT:   {{e_bl|se_bl}}
; CHECK:       se_blr
define i32 @ssat(i32 %a, i32 %b) {
  %r = call i32 @llvm.sadd.sat.i32(i32 %a, i32 %b)
  ret i32 %r
}

; CHECK-LABEL: usat:
; CHECK-NOT:   {{e_bl|se_bl}}
; CHECK:       se_blr
define i32 @usat(i32 %a, i32 %b) {
  %r = call i32 @llvm.usub.sat.i32(i32 %a, i32 %b)
  ret i32 %r
}

; CHECK-LABEL: trp:
; CHECK:       trap
define void @trp() {
  call void @llvm.trap()
  unreachable
}

; The return address is the link register value saved on entry.
; CHECK-LABEL: ra:
; CHECK:       se_mflr 0
; CHECK:       se_stw 0, [[OFF:[0-9]+]](1)
; CHECK:       se_lwz 3, [[OFF]](1)
; CHECK:       se_blr
define ptr @ra() {
  %r = call ptr @llvm.returnaddress(i32 0)
  ret ptr %r
}

; CHECK-LABEL: fa:
; CHECK:       e_stwu 1, -16(1)
; CHECK:       se_mr 3, 1
; CHECK-NEXT:  se_addi 1, 16
define ptr @fa() {
  %r = call ptr @llvm.frameaddress.p0(i32 0)
  ret ptr %r
}

; Variable-sized allocation keeps the back chain (stwux); stack restore
; copies the back chain to the restored stack pointer.
; CHECK-LABEL: ss:
; CHECK:       se_mr 31, 1
; CHECK:       se_mr [[SAVE:[0-9]+]], 1
; CHECK-NEXT:  stwux {{[0-9]+}}, 1, {{[0-9]+}}
; CHECK:       e_bl g
; CHECK:       se_lwz [[BC:[0-9]+]], 0(1)
; CHECK-NEXT:  se_mr 1, [[SAVE]]
; CHECK-NEXT:  se_stw [[BC]], 0(1)
define void @ss(i32 %n) {
  %s = call ptr @llvm.stacksave.p0()
  %a = alloca i8, i32 %n
  call void @g(ptr %a)
  call void @llvm.stackrestore.p0(ptr %s)
  ret void
}
