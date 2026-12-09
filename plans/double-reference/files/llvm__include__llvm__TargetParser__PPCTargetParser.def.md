# Double Reference note: llvm/include/llvm/TargetParser/PPCTargetParser.def

Inventory: 1 unit (`unit-inventory.tsv` line 2387, phase 2, kind `file`, symbol `PPCTargetParser.def`, discovery `NO_UNIT_PATTERN`). The file is hand-written, not generated.

## Progress cursor

Last committed unit: 1 of 1, `PPCTargetParser.def` file unit, commit 2abc54631f03. File complete.

## References opened

| Side | Document | Revision | PDF page | Printed page | Content |
|---|---|---|---|---|---|
| NXP/Freescale | EREF 2.0, `instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf` | EREF_RM Rev. 0, 09/2011 (title page read) | 105-106 | 3-49 to 3-50 | 3.6.7 PVR: MANID, TYPE, VERSION, Revision; PVR identifies the core, SVR the device |
| STMicroelectronics | RM0004, `instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf` | DocID13694 Rev 2, May 2015 (title page read) | 76 | 76 | 3.7.4 PVR: Version (32-47), Revision (48-63) |

Neither page defines `-mcpu` processor-name strings, the Linux `AT_HWCAP`/`AT_HWCAP2` bits, the AIX `_system_configuration` layout, or the AIX target_clones priorities. These are the closest sections: hardware processor identification. Assessment: IMPLEMENTATION_DERIVED.

## Discrepancies

### DRD-PPCTARGETPARSER-DEF-001

- Source file: llvm/include/llvm/TargetParser/PPCTargetParser.def
- Unit: the `PPC_CPU` table (file unit)
- Affected behavior: which e200 processor names the driver accepts (`-mcpu=`)
- Exact processor applicability: e200z0, e200z0h, e200z1, e200z3, e200z446n3, e200z448n3, e200z4256n3, e200z4201n3, e200z710n3, e200z7260n3, e200z759n3, e200z760, e200z6, e200z6vle rows
- Current implementation: the table accepts those names in addition to e200z4251n3, e200z425n3, e200z4204n3 and e200z210n3.
- Expected implementation: SRS212 says the software SHALL provide a selectable processor for each main application core a system requirement names and SHALL NOT add a processor for any other device; it names only e200z4251n3, e200z425n3, e200z4204n3 and e200z210n3 at its revision. Later requirements (SRS180, SRS203, SRS204, SRS213, SRS214, SRS232, SRS237) admit some further rows; `reqs/trace/file_register.tsv` row 78 still records the SRS212 conflict for e200z1/z3/z4/z6/z7.
- NXP/Freescale reference: N/A, requirement-vs-code conflict; EREF 2.0 3.6.7 (PDF 105) only says the PVR identifies the core.
- STMicroelectronics reference: N/A; RM0004 3.7.4 (PDF 76) the same.
- Relevant errata: N/A
- Potential failure mode: a name with no requirement and no verified core model is accepted, so a user can select an unqualified processor model.
- Potential downstream impact: tool-qualification scope; not an instruction-encoding defect.
- Existing verification coverage: not re-checked in this session.
- Proposed corrective action: requirements owner decides whether to admit the extra names with a successor to SRS212 or remove them; separate change.
- Resolution status: OPEN (recorded only; no code change).

## Verification gaps

- No test run in this session (no ninja build by decision). The `__builtin_cpu_is` / `__builtin_cpu_supports` tables (PPC_LNX_FEATURE, PPC_AIX_FEATURE, PPC_AIX_CLONES_*) are upstream Linux/AIX ABI data with no manufacturer reference.
- llvm-tblgen does not apply: the file is a C preprocessor `.def`, not TableGen.

## Open questions

- Whether the upstream Linux/AIX rows (not changed for e200) need their own units, or whether the one-unit file header is enough.

## Checker results

- `python3 plans/tools/double_reference_check.py --comment-only llvm/include/llvm/TargetParser/PPCTargetParser.def` (before 2abc54631f03): `comment tokens unchanged; added and removed lines are // comments`, rc 0.
- Full mode (`python3 plans/tools/double_reference_check.py`): two findings on this file, `reference path is not in the manifest or the tree: e200_references/blob/7855265.../...pdf`. The checker reads the `e200_references/` substring inside the mandated GitHub link as a path. Checker limitation; every file using the link form will show it. The plain paths in the header resolve.
- llvm-tblgen: not applicable (C preprocessor `.def`).
- llvm-lit: not run (no build by decision).

## File checkpoint

- Units: 1; headers with both links: 1; gaps: 0.
- Assessments: IMPLEMENTATION_DERIVED 1.
- Discrepancies: DRD-PPCTARGETPARSER-DEF-001 (open).
