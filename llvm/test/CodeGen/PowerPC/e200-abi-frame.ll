; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z4251n3 < %s | FileCheck %s
; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z4251n3 < %s \
; RUN:   | FileCheck %s --check-prefix=VOL
;
; Stack frames of the PPC32 embedded ABI on e200:
; - the frame is allocated with a store-with-update of r1, so the word at the
;   stack pointer holds the back chain, and its size keeps r1 8-byte aligned;
; - the link register is saved in the word above the back chain of the
;   caller's frame (new r1 + frame size + 4) when the function calls;
; - each nonvolatile GPR and CR field the function uses is saved and restored;
; - volatile registers are not saved;
; - r31 is the frame pointer for a variable-sized allocation and when frame
;   pointers are requested, and a dynamic allocation keeps the back chain.
;
; Verifies: SRS088
; Verifies: SRS089
; Verifies: SRS091
; Verifies: SRS092
; Verifies: IRS032

target triple = "powerpc-unknown-eabi"

declare void @g(ptr)

; The volatile registers r5 and r12 the function clobbers are not saved
; (r12 only carries the CR image, stored at the CR save offset).
; VOL-LABEL: saves:
; VOL-NOT:   stw 5,
; VOL:       e_stw 12, 20(1)
; VOL-NOT:   stw {{5|12}},
; VOL-LABEL: leaf:
; CHECK-LABEL: saves:
; CHECK:       se_mflr 0
; CHECK-NEXT:  e_stwu 1, -96(1)
; CHECK-NEXT:  e_stw 0, 100(1)
; CHECK-DAG:   e_stw 31, {{[0-9]+}}(1)
; CHECK-DAG:   e_stw 14, {{[0-9]+}}(1)
; CHECK-DAG:   mfcr 12
; CHECK:       e_bl g
; CHECK-DAG:   e_lwz 14, {{[0-9]+}}(1)
; CHECK-DAG:   e_lwz 31, {{[0-9]+}}(1)
; CHECK-DAG:   mtcrf 32, 12
; CHECK:       e_lwz 0, 100(1)
; CHECK-NEXT:  e_add16i 1, 1, 96
; CHECK-NEXT:  se_mtlr 0
; CHECK-NEXT:  se_blr
define void @saves() {
  call void asm sideeffect "", "~{r14},~{r31},~{cr2},~{r5},~{r12}"()
  call void @g(ptr null)
  ret void
}

; A leaf that uses only volatile registers saves nothing and allocates no
; frame.
; CHECK-LABEL: leaf:
; CHECK-NOT:   stw
; CHECK-NOT:   stwu
; CHECK:       se_blr
define void @leaf() {
  call void asm sideeffect "", "~{r0},~{r3},~{r12},~{cr0},~{cr1},~{cr5}"()
  ret void
}

; CHECK-LABEL: dyn:
; CHECK:       e_stwu 1, -32(1)
; CHECK:       se_stw 31, 28(1)
; CHECK:       se_mr 31, 1
; CHECK:       e_rlwinm [[SZ:[0-9]+]], {{[0-9]+}}, 0, 0, 27
; CHECK:       stwux {{[0-9]+}}, 1, {{[0-9]+}}
; CHECK:       e_bl g
; CHECK:       se_mr 1, 31
; CHECK:       se_blr
define void @dyn(i32 %n) {
  %a = alloca i8, i32 %n, align 8
  call void @g(ptr %a)
  ret void
}

; CHECK-LABEL: fp:
; CHECK:       e_stwu 1, -16(1)
; CHECK-DAG:   se_stw 31, 12(1)
; CHECK-DAG:   se_stw 0, 20(1)
; CHECK:       se_mr 31, 1
; CHECK:       se_lwz 31, 12(1)
; CHECK:       se_blr
define void @fp() "frame-pointer"="all" {
  call void @g(ptr null)
  ret void
}
