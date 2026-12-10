; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z4251n3 < %s | FileCheck %s --check-prefix=ON
; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z4251n3 -ppc-vle-16bit-forms=0 < %s \
; RUN:   | FileCheck %s --check-prefix=OFF

; The option -ppc-vle-16bit-forms=0 (from clang, -mllvm -ppc-vle-16bit-forms=0)
; stops the optional 16-bit forms; se_blr remains because VLE has no 32-bit
; return from subroutine.

; ON-LABEL: add:
; ON: se_add 3, 4
; OFF-LABEL: add:
; OFF-NOT: se_add
; OFF: add 3, 3, 4
; OFF-NEXT: se_blr
define i32 @add(i32 %a, i32 %b) nounwind {
  %r = add i32 %a, %b
  ret i32 %r
}

; Records the e200 behavior covered by req-16bit-forms-off.
; [Req: SRS100]
