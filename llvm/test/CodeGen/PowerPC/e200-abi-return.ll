; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z4251n3 < %s | FileCheck %s
;
; Return values of the PPC32 embedded ABI for e200 without floating-point
; registers: 32-bit values in r3, 64-bit values in r3:r4 with the high word
; in r3, float in r3, double in r3:r4, and the address of an aggregate
; returned in memory passed in r3.
;
; Verifies: SRS087

target triple = "powerpc-unknown-eabi"

%struct.S = type { i32, i32, i32 }

; CHECK-LABEL: r32:
; CHECK:       se_li 3, 7
; CHECK-NEXT:  se_blr
define i32 @r32() {
  ret i32 7
}

; CHECK-LABEL: r64:
; CHECK-DAG:   se_li 3, 1
; CHECK-DAG:   se_li 4, 2
; CHECK:       se_blr
define i64 @r64() {
  ret i64 4294967298
}

; The argument arrives in the return register, so nothing moves.
; CHECK-LABEL: rf:
; CHECK-NOT:   {{se_mr|e_or|se_stw|e_stw}}
; CHECK:       se_blr
define float @rf(float %x) {
  ret float %x
}

; CHECK-LABEL: rd:
; CHECK-NOT:   {{se_mr|e_or|se_stw|e_stw}}
; CHECK:       se_blr
define double @rd(double %x) {
  ret double %x
}

; CHECK-LABEL: rs:
; CHECK:       se_stw {{[0-9]+}}, 0(3)
; CHECK:       se_blr
define void @rs(ptr sret(%struct.S) %p) {
  store i32 5, ptr %p
  ret void
}
