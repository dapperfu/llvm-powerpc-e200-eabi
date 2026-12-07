; Selecting the e200z425n3 generates VLE. The device spelling is the
; driver's alias and is checked with the driver.
; Verifies: SRS180

; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z425n3 %s -o %t425.s
; RUN: FileCheck %s < %t425.s

; VLE return. Selecting the processor is enough; -mattr=+vle is not required.
; CHECK: se_blr

define i32 @add(i32 %a, i32 %b) {
  %r = add i32 %a, %b
  ret i32 %r
}
