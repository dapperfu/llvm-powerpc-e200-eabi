; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z4251n3 < %s | FileCheck %s
;
; Inline assembly with VLE instructions: register operands ("r", tied "0"),
; an immediate operand ("I"), a memory operand ("m"), an early-clobber output
; ("=&r") and a clobber list. A clobbered volatile register does not hold a
; live value across the asm; clobbered nonvolatile registers and CR fields
; are saved and restored.
;
; Verifies: SRS070

target triple = "powerpc-unknown-eabi"

; CHECK-LABEL: reg:
; CHECK:       #APP
; CHECK-NEXT:  se_add 3, 4
; CHECK-NEXT:  #NO_APP
define i32 @reg(i32 %a, i32 %b) {
  %r = call i32 asm "se_add $0, $2", "=r,0,r"(i32 %a, i32 %b)
  ret i32 %r
}

; CHECK-LABEL: imm:
; CHECK:       #APP
; CHECK-NEXT:  e_add16i 3, 3, 100
define i32 @imm(i32 %a) {
  %r = call i32 asm "e_add16i $0, $1, $2", "=r,r,I"(i32 %a, i32 100)
  ret i32 %r
}

; CHECK-LABEL: mem:
; CHECK:       #APP
; CHECK-NEXT:  e_lwz 3, 0(3)
define i32 @mem(ptr %p) {
  %r = call i32 asm "e_lwz $0, $1", "=r,*m"(ptr elementtype(i32) %p)
  ret i32 %r
}

; The early-clobber output gets a register other than r3, which holds the
; input.
; CHECK-LABEL: early:
; CHECK:       #APP
; CHECK-NEXT:  se_li [[OUT:[0-24-9]|[1-3][0-9]]], 1
; CHECK-NEXT:  se_add [[OUT]], 3
define i32 @early(i32 %a) {
  %r = call i32 asm "se_li $0, 1\0A\09se_add $0, $1", "=&r,r"(i32 %a)
  ret i32 %r
}

; CHECK-LABEL: clob:
; CHECK:       mfcr 12
; CHECK:       e_stw 14, [[S14:[0-9]+]](1)
; CHECK:       se_mr [[KEEP:[0-9]+]], 3
; CHECK:       #APP
; CHECK-NEXT:  se_li 3, 0
; CHECK-NEXT:  #NO_APP
; CHECK-DAG:   e_lwz 14, [[S14]](1)
; CHECK-DAG:   se_mr 3, [[KEEP]]
; CHECK-DAG:   mtcrf 32, 12
; CHECK:       se_blr
define i32 @clob(i32 %a) {
  call void asm sideeffect "se_li 3, 0", "~{r3},~{r14},~{cr2},~{memory}"()
  ret i32 %a
}
