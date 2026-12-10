; The stack pointer r1 and the small data bases r2 and r13 are never given to
; the register allocator. With every other general-purpose register clobbered
; an inline asm output has no register left, while leaving r14 free gives it
; r14.
; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z4251n3 < %s | FileCheck %s
; RUN: not llc -mtriple=powerpc-unknown-eabi -mcpu=e200z4251n3 -o /dev/null \
; RUN:   %S/Inputs/req-reserved-regs-full.ll 2>&1 | FileCheck %s --check-prefix=FULL

; CHECK-LABEL: one_free:
; CHECK: #APP
; CHECK-NEXT: e_li 14, 1
define i32 @one_free() nounwind {
  %v = call i32 asm sideeffect "e_li $0, 1", "=r,~{r0},~{r3},~{r4},~{r5},~{r6},~{r7},~{r8},~{r9},~{r10},~{r11},~{r12},~{r15},~{r16},~{r17},~{r18},~{r19},~{r20},~{r21},~{r22},~{r23},~{r24},~{r25},~{r26},~{r27},~{r28},~{r29},~{r30},~{r31}"()
  ret i32 %v
}

; FULL: error: inline assembly requires more registers than available

; Records the e200 behavior covered by req-reserved-regs.
; [Req: SRS017]
