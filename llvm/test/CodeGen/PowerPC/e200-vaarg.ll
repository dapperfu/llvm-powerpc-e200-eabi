; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z4251n3 < %s | FileCheck %s
;
; A variable-argument function on e200 (no floating-point registers) builds
; the SVR4 argument list: it saves r3 to r10 in a register save area, and
; va_start writes the 12-byte va_list with the count of GPRs used by the
; named arguments (1), an FPR count of 0, the address of the caller's
; parameter area as the overflow area, and the register save area address.
; No floating-point register is saved and CR bit 6 is not tested.
;
; Verifies: SRS069

target triple = "powerpc-unknown-eabi"

declare void @llvm.va_start.p0(ptr)
declare void @use(ptr)

; CHECK-LABEL: vstart:
; CHECK:       e_stwu 1, -64(1)
; Register save area at 16(r1): r3 to r10.
; CHECK-DAG:   se_stw 3, 16(1)
; CHECK-DAG:   se_stw 4, 20(1)
; CHECK-DAG:   se_stw 5, 24(1)
; CHECK-DAG:   se_stw 6, 28(1)
; CHECK-DAG:   se_stw 7, 32(1)
; CHECK-DAG:   e_stw 8, 36(1)
; CHECK-DAG:   e_stw 9, 40(1)
; CHECK-DAG:   e_stw 10, 44(1)
; va_list at 52(r1): gpr = 1, fpr = 0 (halfword 0x0100) ...
; CHECK-DAG:   se_bgeni [[H:[0-9]+]], 23
; CHECK-DAG:   e_sth [[H]], 52(1)
; ... overflow_arg_area = caller's parameter area (r1 + 64 + 8) ...
; CHECK-DAG:   e_add16i [[O:[0-9]+]], 1, 72
; CHECK-DAG:   se_stw [[O]], 56(1)
; ... reg_save_area = r1 + 16.
; CHECK-DAG:   e_add16i [[R:[0-9]+]], 1, 16
; CHECK-DAG:   se_stw [[R]], 60(1)
; CHECK-NOT:   {{stfd|crxor|bc 6|bne 1}}
; CHECK:       e_bl use
define void @vstart(i32 %n, ...) {
  %ap = alloca [12 x i8], align 4
  call void @llvm.va_start.p0(ptr %ap)
  call void @use(ptr %ap)
  ret void
}
