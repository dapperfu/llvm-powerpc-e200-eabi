; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z4251n3 < %s | FileCheck %s
; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z4251n3 < %s \
; RUN:   | FileCheck %s --check-prefix=NOSDA
;
; Register roles of the PPC32 embedded ABI on e200: under register pressure
; across a call, the allocator uses r1 only as the stack pointer, never
; allocates r2 or r13 (the small data bases), keeps values that live across
; the call in the nonvolatile registers r14 to r31 (each saved in the
; prologue), and saves no volatile register r0 or r3 to r12 in the
; prologue.
;
; Verifies: IRS027

target triple = "powerpc-unknown-eabi"

declare void @use(i32)

; CHECK-LABEL: press:
; CHECK:       {{e_stwu 1, -[0-9]+\(1\)|stwux 1, 1, [0-9]+}}
; CHECK-DAG:   e_stw 14, {{[0-9]+}}(1)
; CHECK-DAG:   e_stw 15, {{[0-9]+}}(1)
; CHECK-DAG:   e_stw 16, {{[0-9]+}}(1)
; CHECK-DAG:   e_stw 17, {{[0-9]+}}(1)
; CHECK-DAG:   e_stw 18, {{[0-9]+}}(1)
; CHECK-DAG:   e_stw 19, {{[0-9]+}}(1)
; CHECK-DAG:   e_stw 20, {{[0-9]+}}(1)
; CHECK-DAG:   e_stw 21, {{[0-9]+}}(1)
; CHECK-DAG:   e_stw 22, {{[0-9]+}}(1)
; CHECK-DAG:   e_stw 23, {{[0-9]+}}(1)
; CHECK-DAG:   e_stw 24, {{[0-9]+}}(1)
; CHECK-DAG:   e_stw 25, {{[0-9]+}}(1)
; CHECK-DAG:   e_stw 26, {{[0-9]+}}(1)
; CHECK-DAG:   e_stw 27, {{[0-9]+}}(1)
; CHECK-DAG:   e_stw 28, {{[0-9]+}}(1)
; CHECK-DAG:   e_stw 29, {{[0-9]+}}(1)
; CHECK-DAG:   e_stw 30, {{[0-9]+}}(1)
; CHECK-DAG:   e_stw 31, {{[0-9]+}}(1)
; CHECK:       e_bl use
; CHECK:       se_blr
;
; NOSDA-LABEL: press:
; NOSDA-NOT:   {{[ ,](2|13)(,|\(|$)}}
; NOSDA:       .cfi_endproc
define void @press(ptr %p) {
  %a0 = load volatile i32, ptr %p
  %a1 = load volatile i32, ptr %p
  %a2 = load volatile i32, ptr %p
  %a3 = load volatile i32, ptr %p
  %a4 = load volatile i32, ptr %p
  %a5 = load volatile i32, ptr %p
  %a6 = load volatile i32, ptr %p
  %a7 = load volatile i32, ptr %p
  %a8 = load volatile i32, ptr %p
  %a9 = load volatile i32, ptr %p
  %a10 = load volatile i32, ptr %p
  %a11 = load volatile i32, ptr %p
  %a12 = load volatile i32, ptr %p
  %a13 = load volatile i32, ptr %p
  %a14 = load volatile i32, ptr %p
  %a15 = load volatile i32, ptr %p
  %a16 = load volatile i32, ptr %p
  %a17 = load volatile i32, ptr %p
  %a18 = load volatile i32, ptr %p
  %a19 = load volatile i32, ptr %p
  %a20 = load volatile i32, ptr %p
  %a21 = load volatile i32, ptr %p
  %a22 = load volatile i32, ptr %p
  %a23 = load volatile i32, ptr %p
  %a24 = load volatile i32, ptr %p
  %a25 = load volatile i32, ptr %p
  %a26 = load volatile i32, ptr %p
  %a27 = load volatile i32, ptr %p
  %a28 = load volatile i32, ptr %p
  %a29 = load volatile i32, ptr %p
  %a30 = load volatile i32, ptr %p
  %a31 = load volatile i32, ptr %p
  %a32 = load volatile i32, ptr %p
  %a33 = load volatile i32, ptr %p
  %a34 = load volatile i32, ptr %p
  %a35 = load volatile i32, ptr %p
  %a36 = load volatile i32, ptr %p
  %a37 = load volatile i32, ptr %p
  %a38 = load volatile i32, ptr %p
  %a39 = load volatile i32, ptr %p
  call void @use(i32 0)
  store volatile i32 %a0, ptr %p
  store volatile i32 %a1, ptr %p
  store volatile i32 %a2, ptr %p
  store volatile i32 %a3, ptr %p
  store volatile i32 %a4, ptr %p
  store volatile i32 %a5, ptr %p
  store volatile i32 %a6, ptr %p
  store volatile i32 %a7, ptr %p
  store volatile i32 %a8, ptr %p
  store volatile i32 %a9, ptr %p
  store volatile i32 %a10, ptr %p
  store volatile i32 %a11, ptr %p
  store volatile i32 %a12, ptr %p
  store volatile i32 %a13, ptr %p
  store volatile i32 %a14, ptr %p
  store volatile i32 %a15, ptr %p
  store volatile i32 %a16, ptr %p
  store volatile i32 %a17, ptr %p
  store volatile i32 %a18, ptr %p
  store volatile i32 %a19, ptr %p
  store volatile i32 %a20, ptr %p
  store volatile i32 %a21, ptr %p
  store volatile i32 %a22, ptr %p
  store volatile i32 %a23, ptr %p
  store volatile i32 %a24, ptr %p
  store volatile i32 %a25, ptr %p
  store volatile i32 %a26, ptr %p
  store volatile i32 %a27, ptr %p
  store volatile i32 %a28, ptr %p
  store volatile i32 %a29, ptr %p
  store volatile i32 %a30, ptr %p
  store volatile i32 %a31, ptr %p
  store volatile i32 %a32, ptr %p
  store volatile i32 %a33, ptr %p
  store volatile i32 %a34, ptr %p
  store volatile i32 %a35, ptr %p
  store volatile i32 %a36, ptr %p
  store volatile i32 %a37, ptr %p
  store volatile i32 %a38, ptr %p
  store volatile i32 %a39, ptr %p
  ret void
}
