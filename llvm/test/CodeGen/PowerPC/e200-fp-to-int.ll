; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z4251n3 < %s | FileCheck %s
;
; Conversion of a floating-point value to an integer truncates toward zero.
; On the e200z4251n3, single-precision conversions use the EFPU2
; round-toward-zero forms efsctsiz and efsctuiz, which ignore the rounding
; mode in SPEFSCR. Double-precision and 64-bit conversions call the runtime
; functions __fixdfsi, __fixunsdfsi, __fixsfdi and __fixdfdi, whose C
; semantics truncate; the runtime library is verified under its own
; requirements.
;
; Verifies: SRS082

target triple = "powerpc-unknown-eabi"

; CHECK-LABEL: f2si:
; CHECK:       efsctsiz 3, 3
; CHECK-NOT:   efsctsi 3
define i32 @f2si(float %x) {
  %r = fptosi float %x to i32
  ret i32 %r
}

; CHECK-LABEL: f2ui:
; CHECK:       efsctuiz 3, 3
define i32 @f2ui(float %x) {
  %r = fptoui float %x to i32
  ret i32 %r
}

; CHECK-LABEL: f2ss:
; CHECK:       efsctsiz
define i16 @f2ss(float %x) {
  %r = fptosi float %x to i16
  ret i16 %r
}

; CHECK-LABEL: d2si:
; CHECK:       e_bl __fixdfsi
define i32 @d2si(double %x) {
  %r = fptosi double %x to i32
  ret i32 %r
}

; CHECK-LABEL: d2ui:
; CHECK:       e_bl __fixunsdfsi
define i32 @d2ui(double %x) {
  %r = fptoui double %x to i32
  ret i32 %r
}

; CHECK-LABEL: f2sl:
; CHECK:       e_bl __fixsfdi
define i64 @f2sl(float %x) {
  %r = fptosi float %x to i64
  ret i64 %r
}

; CHECK-LABEL: d2sl:
; CHECK:       e_bl __fixdfdi
define i64 @d2sl(double %x) {
  %r = fptosi double %x to i64
  ret i64 %r
}
