; REQUIRES: ppc
; The linker accepts the e200z4251n3 for link-time optimisation and produces
; VLE code for it.
; RUN: llvm-as %s -o %t.o
; RUN: ld.lld -m elf32ppc --plugin-opt=mcpu=e200z4251n3 -e f %t.o -o %t
; RUN: llvm-objdump -d %t | FileCheck %s
; CHECK: <f>:
; CHECK: se_add 3, 4
; CHECK: se_blr

target datalayout = "E-m:e-p:32:32-Fn32-i64:64-n32"
target triple = "powerpc-unknown-eabi"

define i32 @f(i32 %a, i32 %b) {
  %r = add i32 %a, %b
  ret i32 %r
}

; Records the e200 behavior covered by ppc-e200-cpu.
; [Req: SRS008]
