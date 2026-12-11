; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z4251n3 < %s | FileCheck %s
;
; 64-bit integer addition, subtraction, multiplication, comparison, shifts
; and bitwise operations are inline instruction sequences on the r3:r4 and
; r5:r6 register pairs, with no call; 64-bit division and remainder call the
; runtime library functions __divdi3, __udivdi3, __moddi3 and __umoddi3.
; The checks show which form is used; they do not show that the inline
; sequences compute the right values.
;
; Verifies: SRS058

target triple = "powerpc-unknown-eabi"

; CHECK-LABEL: add:
; CHECK:       addc 4, 4, 6
; CHECK:       adde 3, 3, 5
; CHECK-NOT:   {{e_bl|se_bl}}
; CHECK:       se_blr
define i64 @add(i64 %a, i64 %b) {
  %r = add i64 %a, %b
  ret i64 %r
}

; CHECK-LABEL: sub:
; CHECK:       subc
; CHECK:       subfe 3, 5, 3
; CHECK-NOT:   {{e_bl|se_bl}}
; CHECK:       se_blr
define i64 @sub(i64 %a, i64 %b) {
  %r = sub i64 %a, %b
  ret i64 %r
}

; CHECK-LABEL: mul:
; CHECK:       mulhwu
; CHECK-NOT:   {{e_bl|se_bl}}
; CHECK:       se_blr
define i64 @mul(i64 %a, i64 %b) {
  %r = mul i64 %a, %b
  ret i64 %r
}

; CHECK-LABEL: shl:
; CHECK-NOT:   {{e_bl|se_bl}}
; CHECK:       se_blr
define i64 @shl(i64 %a, i64 %b) {
  %r = shl i64 %a, %b
  ret i64 %r
}

; CHECK-LABEL: lshr:
; CHECK-NOT:   {{e_bl|se_bl}}
; CHECK:       se_blr
define i64 @lshr(i64 %a, i64 %b) {
  %r = lshr i64 %a, %b
  ret i64 %r
}

; CHECK-LABEL: ashr:
; CHECK-NOT:   {{e_bl|se_bl}}
; CHECK:       se_blr
define i64 @ashr(i64 %a, i64 %b) {
  %r = ashr i64 %a, %b
  ret i64 %r
}

; CHECK-LABEL: and:
; CHECK:       se_and 3, 5
; CHECK:       se_and 4, 6
; CHECK-NOT:   {{e_bl|se_bl}}
; CHECK:       se_blr
define i64 @and(i64 %a, i64 %b) {
  %r = and i64 %a, %b
  ret i64 %r
}

; CHECK-LABEL: or:
; CHECK-NOT:   {{e_bl|se_bl}}
; CHECK:       se_blr
define i64 @or(i64 %a, i64 %b) {
  %r = or i64 %a, %b
  ret i64 %r
}

; CHECK-LABEL: xor:
; CHECK:       xor 3, 3, 5
; CHECK:       xor 4, 4, 6
; CHECK-NOT:   {{e_bl|se_bl}}
; CHECK:       se_blr
define i64 @xor(i64 %a, i64 %b) {
  %r = xor i64 %a, %b
  ret i64 %r
}

; CHECK-LABEL: cmp:
; CHECK-NOT:   {{e_bl|se_bl}}
; CHECK:       se_blr
define i1 @cmp(i64 %a, i64 %b) {
  %r = icmp slt i64 %a, %b
  ret i1 %r
}

; CHECK-LABEL: sdiv:
; CHECK:       e_bl __divdi3
define i64 @sdiv(i64 %a, i64 %b) {
  %r = sdiv i64 %a, %b
  ret i64 %r
}

; CHECK-LABEL: udiv:
; CHECK:       e_bl __udivdi3
define i64 @udiv(i64 %a, i64 %b) {
  %r = udiv i64 %a, %b
  ret i64 %r
}

; CHECK-LABEL: srem:
; CHECK:       e_bl __moddi3
define i64 @srem(i64 %a, i64 %b) {
  %r = srem i64 %a, %b
  ret i64 %r
}

; CHECK-LABEL: urem:
; CHECK:       e_bl __umoddi3
define i64 @urem(i64 %a, i64 %b) {
  %r = urem i64 %a, %b
  ret i64 %r
}
