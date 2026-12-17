; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z760 -mattr=+vle -verify-machineinstrs -stop-before=ppc-vle-conversion %s -o - | FileCheck %s
; VLE compares and e_bc reach CR0 through CR3 only, so the allocator must not use CR4 through CR7.

; CHECK-NOT: $cr{{[4-7]}}

define i32 @many(i32 %a, i32 %b, i32 %c, i32 %d, i32 %e, i32 %f, i32 %g, i32 %h) {
  %c1 = icmp ult i32 %a, 2049
  %c2 = icmp eq i32 %b, 0
  %c3 = icmp slt i32 %c, %d
  %c4 = icmp ugt i32 %e, %f
  %c5 = icmp ne i32 %g, %h
  %c6 = icmp sgt i32 %a, %h
  %x1 = xor i1 %c1, %c2
  %x2 = and i1 %c3, %c4
  %x3 = or i1 %c5, %c6
  %y1 = select i1 %x1, i32 %a, i32 %b
  %y2 = select i1 %x2, i32 %c, i32 %y1
  %y3 = select i1 %x3, i32 %y2, i32 %e
  %z = select i1 %c1, i32 %y3, i32 %f
  %w = select i1 %c6, i32 %z, i32 %g
  ret i32 %w
}
