; Purpose: Check that a VLE stack slot keeps a fitting displacement on the e_ instruction and uses the indexed form when the offset does not fit.
; Rationale: Frame-index elimination used to rewrite e_stw as two registers, and the encoder then treated a register number as a relocation.
; Assumptions: A signed 16-bit displacement fits e_stw, e_lwz, e_stb, e_lbz, e_sth, and e_lhz. An 80000-byte object does not.
; Constraints: The checks name the mnemonic and the displacement shape. They do not pin a register number.
; Reference: Req: SRS061, /keg/cursor/.cursor/plans/vle_frame_index_8c87f0b9.plan.md
; Reference: tools/e200/vle_opcodes.tsv, lbzx, lhzx, lwzx, stbx, sthx, stwx
; RUN: llc -verify-machineinstrs -mtriple=powerpc-unknown-unknown-eabi -mcpu=e200z4251n3 < %s | FileCheck %s

define i32 @fit_word(i32 %v) {
; CHECK-LABEL: fit_word:
; CHECK: e_stw {{[0-9]+}}, {{[-0-9]+}}({{[0-9]+}})
; CHECK-NOT: stwx
; CHECK-NOT: lwzx
; CHECK: e_lwz {{[0-9]+}}, {{[-0-9]+}}({{[0-9]+}})
; CHECK-NOT: stwx
; CHECK-NOT: lwzx
; CHECK: blr
  %slot = alloca i32, align 4
  store i32 %v, ptr %slot
  call void asm sideeffect "", "~{memory}"()
  %r = load i32, ptr %slot
  ret i32 %r
}

define i32 @fit_byte(i8 %v) {
; CHECK-LABEL: fit_byte:
; CHECK: e_stb {{[0-9]+}}, {{[-0-9]+}}({{[0-9]+}})
; CHECK-NOT: stbx
; CHECK-NOT: lbzx
; CHECK: e_lbz {{[0-9]+}}, {{[-0-9]+}}({{[0-9]+}})
; CHECK-NOT: stbx
; CHECK-NOT: lbzx
; CHECK: blr
  %slot = alloca i8, align 1
  store i8 %v, ptr %slot
  call void asm sideeffect "", "~{memory}"()
  %r = load i8, ptr %slot
  %z = zext i8 %r to i32
  ret i32 %z
}

define i32 @fit_half(i16 %v) {
; CHECK-LABEL: fit_half:
; CHECK: e_sth {{[0-9]+}}, {{[-0-9]+}}({{[0-9]+}})
; CHECK-NOT: sthx
; CHECK-NOT: lhzx
; CHECK: e_lhz {{[0-9]+}}, {{[-0-9]+}}({{[0-9]+}})
; CHECK-NOT: sthx
; CHECK-NOT: lhzx
; CHECK: blr
  %slot = alloca i16, align 2
  store i16 %v, ptr %slot
  call void asm sideeffect "", "~{memory}"()
  %r = load i16, ptr %slot
  %z = zext i16 %r to i32
  ret i32 %z
}

define i32 @far_word(i32 %v) {
; CHECK-LABEL: far_word:
; CHECK: stwx
; CHECK: lwzx
; CHECK: blr
  %pad = alloca [80000 x i8], align 1
  %end = getelementptr inbounds [80000 x i8], ptr %pad, i32 0, i32 79996
  store volatile i32 %v, ptr %end
  %r = load volatile i32, ptr %end
  ret i32 %r
}
