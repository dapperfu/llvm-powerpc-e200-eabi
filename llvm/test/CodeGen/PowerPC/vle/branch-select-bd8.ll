; Verifies: SRS039
; Every branch the compiler emits takes the shortest VLE form that reaches:
; se_bc (BD8) reaches 256 bytes back and 254 bytes forward, counted from the
; start of the branch, and e_bc (BD15) is used just outside. The forward
; targets are 254 and 256 bytes from a 2-byte branch; the backward ones 256
; and 258 bytes.

; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z4251n3 -filetype=obj %s -o %t.o
; RUN: llvm-objdump -d --no-show-raw-insn --mcpu=e200z4251n3 %t.o | FileCheck %s

; CHECK-LABEL: <fwd254>:
; CHECK:       se_bne {{.*}} <fwd254+0x102>
; CHECK-LABEL: <fwd256>:
; CHECK:       e_bne {{.*}} <fwd256+0x106>
; CHECK-LABEL: <back256>:
; CHECK:       se_beq {{.*}} <back256>
; CHECK-LABEL: <back258>:
; CHECK:       e_beq {{.*}} <back258>

define i32 @fwd254(i32 %a, i32 %b) {
entry:
  %c = icmp eq i32 %a, %b
  br i1 %c, label %body, label %exit
body:
  call void asm sideeffect ".space 250", ""()
  br label %exit
exit:
  %r = phi i32 [ 1, %body ], [ 0, %entry ]
  ret i32 %r
}

define i32 @fwd256(i32 %a, i32 %b) {
entry:
  %c = icmp eq i32 %a, %b
  br i1 %c, label %body, label %exit
body:
  call void asm sideeffect ".space 252", ""()
  br label %exit
exit:
  %r = phi i32 [ 1, %body ], [ 0, %entry ]
  ret i32 %r
}

define void @back256(ptr %p) {
entry:
  br label %loop
loop:
  call void asm sideeffect ".space 252", ""()
  %v = load volatile i32, ptr %p
  %c = icmp eq i32 %v, 0
  br i1 %c, label %loop, label %exit
exit:
  ret void
}

define void @back258(ptr %p) {
entry:
  br label %loop
loop:
  call void asm sideeffect ".space 254", ""()
  %v = load volatile i32, ptr %p
  %c = icmp eq i32 %v, 0
  br i1 %c, label %loop, label %exit
exit:
  ret void
}
