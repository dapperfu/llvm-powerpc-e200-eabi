# Single Reference engineering report

This report records supporting evidence for the e200 backend. It is not an ISO 26262 or IEC 61508 compliance claim. Clause numbers were not confirmed against a controlled edition of either standard. No controlled copy of either standard is in `e200_references` (SRG-001). Independent review was not performed (SRG-009).

The seven milestones below are separate. A count in one section does not close another section.

`llvm-tblgen -gen-instr-info` on `llvm/lib/Target/PowerPC/PPC.td` exited 0 after the VLE instruction headers. That run checks that the TableGen source still parses. It does not check a manual page. `llvm-lit` was not run (SRV-003).

## 1. Documentation normalization

Feature flags, the 20 processor models, the CPU rows, and the register-file notes were already recorded. This pass added headers to the remaining named VLE and SPE definitions, recorded the LSP census from LSPAPURM Table 15 without editing generated bodies, and added headers to the VLE field encoder, the matching decoder, and the four VLE pass entry points.

`PPCInstrLSP.td` and `PPCVLESharedInstrs.def` are generated. Their instruction bodies were not edited (SRG-016, SRG-017).

The full Single Reference checker is still red on pre-existing headers. That is SRG-010. The checker was not loosened. The undocumented-unit ceiling was not raised: documenting a unit lowers the count.

An uncommitted `File:` suffix patch on `PPCProcessors.td` was lost in an earlier session and was not reconstructed. Commit `ae5aeb0b1cbc` also contains `PPCScheduleE200z4201.td` because that file was already staged. It was not split.

## 2. Reference coverage

Citations use the `e200_references` checkout and `plans/double-reference/reference-manifest.tsv`. The in-tree `reference/` tree was not cited. The checkout is not the gitlink recorded by the parent (SRG-011). The gitlink was not staged.

Opened pages used for new headers in this pass:

- VLEPEM Rev. 0 instruction-set table, PDF pages 116 through 118, and the branch diagrams on PDF pages 44 and 45.
- VLEPEM Table A-1, PDF pages 109 and 110, for the 16-bit GPR fields, OIM5, and SD4.
- e200z4RM Rev. 0 section 3.15, PDF pages 108 through 115, for volatile-context loads and stores, and PDF page 101 for `e_dnh` behavior.
- e200z4RM Tables 6-16 and 6-17 for the EFPU2 opcodes whose extended opcode matched the definition.
- SPEPEM Rev. 0 diagrams for `efdcfsid`, `efdcfuid`, `efdctsidz`, `efdctuidz`, the four `evmwls*` forms, and `evsel`.
- LSPAPURM Rev. 3 Table 15, PDF pages 225 through 234, for the 72 generated LSP definitions.

SPE2PIM PDF pages 27 and 28 still have field names and no opcode map. All 783 SPE2 rows stay blocked (SRG-002). Cache-bypass, MPU, and TMR encodings stay blocked (SRG-014 and the E200 census rows). `e_sc` stays blocked: the opened opcode tables do not list it.

## 3. Instruction verification

The instruction census has 1369 rows and no row left as "not yet read":

| Disposition | Rows |
| --- | ---: |
| implemented and verified | 484 |
| implemented but verification incomplete | 35 |
| blocked by missing reference material | 795 |
| outside qualification scope | 55 |

The 795 blocked rows are the 783 SPE2 definitions, the 11 E200 forms with no opened encoding page, and `e_sc`.

A verified row means the opened page and the definition use the same opcode bits that were compared. It does not mean a test was run. Record forms whose table cell prints the Rc=0 word stay incomplete. `SE_DNH` and `E_DNH` stay incomplete because the opened pages describe the halt and do not show the opcode word. `LHDX` and `DSN` stay mismatches (SRD-015, SRD-016). The code was not changed.

The 72 generated LSP mnemonics match Table 15. `LSPu5imm` is an immediate predicate, not an opcode.

## 4. Requirements traceability

Headers cite an existing UID, `MISSING - Derived architectural requirement requires formal allocation.`, or `N/A - Internal LLVM implementation detail.` Requirement statements were not edited. No UID was invented.

Documentation commits of pre-existing code use `Requirements: - None` even when the header names an existing UID such as SRS023, SRS005, or SRS027.

## 5. Independent verification

Independent review was not performed. The review line on each header is "AI-assisted reference check only. Independent review outstanding." No reviewer name was added.

## 6. Qualification evidence

The evidence is the headers, the census, the discrepancy register SRD-001 through SRD-016, and this report. It is supporting evidence only.

Still open, and not closed by the instruction count above:

- Assembler parser, `PPCISelLowering.cpp`, SPE and LSP intrinsics, and Clang builtins have no per-function header from this pass (SRG-018).
- Schedule latencies were not re-read from the core manuals. Issue-width-only models stay derived (SRG-005, SRG-019).
- `plans/tools/e200_isa_audit.py` still defaults to the superseded `reference/` tree (SRG-012). Its output was not used as evidence.
- Tests under `llvm/test` and `clang/test` were not assessed one file at a time, and no test was run. A round trip is not encoding proof (SRV-001).

## 7. Formal tool qualification

Formal tool qualification was not started. There is no controlled ISO 26262 or IEC 61508 PDF, no tool-classification record beyond the gap register, and no independent assessment. AI-generated comments are identifiable by the git author `jed | Cursor.sh | Grok 4.7` and by the commit attribution. No credit is taken for the generator.

## Known limits of this report

- Operand predicates and compiler pseudos are classified N/A or implementation-derived. They are not architectural encodings.
- A table cell that prints one hex word with zeros in the operand fields was compared only to that zero-operand word.
- Vector EFPU2 rows were taken from the e200z4RM table extract in which the mnemonic and the two opcode-bit groups were on the same line. A row that did not parse that way was not marked verified.
- The `e200_references` checkout used for the page reads may differ from the recorded gitlink (SRG-011).
