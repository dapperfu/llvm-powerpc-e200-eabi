; Verifies: SRS018
; Verifies: IRS037
; For the 32-bit embedded ABI the debug information numbers registers as the
; Power Architecture 32-bit ABI Supplement 1.0 Embedded, Table 3-34, says:
; LR is SPR 8, so 108, and a GPR is its number. The EH frame keeps the GCC
; numbering (LR 65) that unwinders use, and other 32-bit triples keep it in
; the debug frame too.

; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z4251n3 -force-dwarf-frame-section -filetype=obj %s -o %t.o
; RUN: llvm-dwarfdump --debug-frame %t.o | FileCheck %s --check-prefix=DEBUG
; RUN: llvm-dwarfdump --eh-frame %t.o | FileCheck %s --check-prefix=EH
; RUN: llvm-dwarfdump --debug-info %t.o | FileCheck %s --check-prefix=LOC
; RUN: llc -mtriple=powerpc-unknown-linux-gnu -force-dwarf-frame-section -filetype=obj %s -o %t.l.o
; RUN: llvm-dwarfdump --debug-frame %t.l.o | FileCheck %s --check-prefix=LINUX

; DEBUG: .debug_frame contents:
; DEBUG: CIE
; DEBUG: Return address column: 108
; DEBUG: FDE
; DEBUG: DW_CFA_offset_extended_sf: {{.*}} 4
; EH: .eh_frame contents:
; EH: Return address column: 65
; EH: DW_CFA_offset_extended_sf: LR 4
; LOC: DW_AT_frame_base (DW_OP_reg1 R1)
; LOC: DW_OP_reg3 R3
; LINUX: Return address column: 65

define i32 @f(i32 %a) uwtable !dbg !5 {
  call void @llvm.dbg.value(metadata i32 %a, metadata !9, metadata !DIExpression()), !dbg !10
  %r = call i32 @g(i32 %a), !dbg !10
  %s = add i32 %r, 1, !dbg !10
  ret i32 %s, !dbg !10
}
declare i32 @g(i32)
declare void @llvm.dbg.value(metadata, metadata, metadata)

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!3, !4}
!0 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, emissionKind: FullDebug)
!1 = !DIFile(filename: "e200.c", directory: "/src")
!3 = !{i32 7, !"Dwarf Version", i32 4}
!4 = !{i32 2, !"Debug Info Version", i32 3}
!5 = distinct !DISubprogram(name: "f", scope: !1, file: !1, line: 1, type: !6, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !8)
!6 = !DISubroutineType(types: !7)
!7 = !{!11, !11}
!8 = !{!9}
!9 = !DILocalVariable(name: "a", arg: 1, scope: !5, file: !1, line: 1, type: !11)
!10 = !DILocation(line: 1, scope: !5)
!11 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
