; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z4251n3 < %s | FileCheck %s
;
; Argument passing of the PPC32 embedded ABI for a processor without
; floating-point registers: integers and pointers in r3 to r10, then on the
; stack in the parameter area at 8(r1); a 64-bit value in an odd/even
; register pair, high word first; float and double in GPRs; an aggregate by
; value as the address of a copy in the caller's frame; CR bit 6 cleared
; before a call to a variable-argument function.
;
; Verifies: SRS086
; Verifies: IRS031

target triple = "powerpc-unknown-eabi"

%struct.S = type { i32, i32, i32 }

declare void @ints(i32, i32, i32, i32, i32, i32, i32, i32, i32)
declare void @wide(i32, i64)
declare void @agg(ptr byval(%struct.S) align 4)
declare void @va(i32, ...)

; CHECK-LABEL: call_ints:
; CHECK-DAG:   se_li 3, 1
; CHECK-DAG:   se_li 4, 2
; CHECK-DAG:   se_li 5, 3
; CHECK-DAG:   se_li 6, 4
; CHECK-DAG:   se_li 7, 5
; CHECK-DAG:   e_li 8, 6
; CHECK-DAG:   e_li 9, 7
; CHECK-DAG:   e_li 10, 8
; CHECK-DAG:   se_li [[R:[0-9]+]], 9
; CHECK:       se_stw [[R]], 8(1)
; CHECK-NEXT:  e_bl ints
define void @call_ints() {
  call void @ints(i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9)
  ret void
}

; The i64 skips r4 and takes the aligned pair r5:r6, high word in r5.
; CHECK-LABEL: call_wide:
; CHECK-DAG:   se_li 3, 1
; CHECK-DAG:   se_li 5, 0
; CHECK-DAG:   se_li 6, 2
; CHECK-NOT:   {{ 4, }}
; CHECK:       e_bl wide
define void @call_wide() {
  call void @wide(i32 1, i64 2)
  ret void
}

; float in r4, double in r5:r6 (high word stored at the lower address).
; CHECK-LABEL: recv_flt:
; CHECK-DAG:   se_stw 4, 0(7)
; CHECK-DAG:   se_stw 5, 8(7)
; CHECK-DAG:   se_stw 6, 12(7)
; CHECK:       se_blr
define void @recv_flt(i32 %a, float %f, double %d, ptr %p) {
  store float %f, ptr %p
  %q = getelementptr i8, ptr %p, i32 8
  store double %d, ptr %q
  ret void
}

; CHECK-LABEL: call_agg:
; CHECK:       e_add16i 3, 1, 8
; CHECK-NEXT:  e_bl agg
define void @call_agg(ptr %p) {
  call void @agg(ptr byval(%struct.S) align 4 %p)
  ret void
}

; CHECK-LABEL: call_va:
; CHECK:       e_crxor 6, 6, 6
; CHECK:       e_bl va
define void @call_va() {
  call void (i32, ...) @va(i32 1, i32 2)
  ret void
}
