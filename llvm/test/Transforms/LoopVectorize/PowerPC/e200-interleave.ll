; RUN: opt -S -passes=loop-vectorize -mtriple=powerpc-unknown-eabi \
; RUN:   -mcpu=e200z4251n3 < %s | FileCheck %s
; RUN: opt -S -passes=loop-vectorize -mtriple=powerpc-unknown-eabi \
; RUN:   -mcpu=e200z446n3 < %s | FileCheck %s

; The e200 cores have one load/store unit (MPC5744P RM, Rev. 6, Table 15-2),
; so a scalar loop is not interleaved.
; The paragraph above Table 15-2 prints one load/store unit. This
; page names NXP and Rev. 6, 06/2016. The checks stay as written.
;
; Requirements:
;   MISSING - Derived device-specific requirement requires formal
;   allocation.
;
; References:
;   NXP:
;     reference/chips/MPC5744P/MPC5744PRM-6.1.pdf
;     Document: MPC5744P Reference Manual
;     Revision: Rev. 6
;     Date: 06/2016
;     Section: 15.3 Dual-issue operation, Table 15-2
;     Page: 371
;     PDF Page: 733
;     Only a single load/store unit is provided.
;
; Applicability:
;   Chip: MPC5744P
;   Silicon: unavailable
;   Core: the core described in chapter 15 of this manual
;   Restrictions: The checks stay as written.
;
; Errata:
;   UNAVAILABLE. No mask-set errata file was opened.
;
; Reference Assessment:
;   SINGLE_PARTIAL
;
; Verification:
;   The checks were not changed. This commit did not run a test.
;
; Functional Safety:
;   Objective: ASIL-D / SIL 4 tool qualification support.
;   Evidence: Device-to-core configuration traceability.
;   Review: AI-assisted reference check only. Independent human
;   review is outstanding.

; CHECK-LABEL: @sum(
; CHECK-NOT: vector.body
; CHECK: ret i32

define i32 @sum(ptr %p, i32 %n) {
entry:
  %c = icmp sgt i32 %n, 0
  br i1 %c, label %loop, label %exit

loop:
  %i = phi i32 [ 0, %entry ], [ %i.next, %loop ]
  %s = phi i32 [ 0, %entry ], [ %s.next, %loop ]
  %a = getelementptr inbounds i32, ptr %p, i32 %i
  %v = load i32, ptr %a, align 4
  %s.next = add nsw i32 %v, %s
  %i.next = add nuw nsw i32 %i, 1
  %done = icmp eq i32 %i.next, %n
  br i1 %done, label %exit, label %loop

exit:
  %r = phi i32 [ 0, %entry ], [ %s.next, %loop ]
  ret i32 %r
}
; Records the e200 behavior covered by e200-interleave.
; [Req: SRS011]
