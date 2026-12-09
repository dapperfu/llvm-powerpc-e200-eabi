# Checkpoint: PPCRegisterInfo.td

This checkpoint closes the register-file slice in [continuation-ppc-registers.md](continuation-ppc-registers.md). It does not declare compliance with ISO 26262 or IEC 61508. Independent review was not performed.

The Phase 0 snapshot in [unit-inventory.tsv](unit-inventory.tsv) and [header-baseline-count.txt](header-baseline-count.txt) was not regenerated.

## Units

[llvm/lib/Target/PowerPC/PPCRegisterInfo.td](../../llvm/lib/Target/PowerPC/PPCRegisterInfo.td) has 157 units with a `Reference Assessment` comment. The counts are:

- `N/A`: 77
- `DUAL_PARTIAL`: 39
- `DUAL_MATCH`: 18
- `UNVERIFIED`: 10
- `SINGLE_NXP`: 9
- `IMPLEMENTATION_DERIVED`: 4

`PPC32` was documented at `eb36c62da161`. `PPC64` through `pred` are the 156 commits from `fbbb4537951a` through `3c4682c5e55a`.

## Checker

Command:

```text
python3 plans/tools/double_reference_check.py
```

Result, exit 1:

```text
in-scope files: 257
units without Reference Assessment: 12326
discovery: text scan, not Clang AST
normalized blocks checked: 157
undocumented units increased from 11127 to 12326
```

The 157 normalized blocks are this file. The count 12326 is above the snapshot of 11127. That snapshot was left in place. This run is not a pass. See DRV-007.

## llvm-tblgen

Host tool: Ubuntu LLVM 18.1.3, `/usr/bin/llvm-tblgen`.

`llvm-tblgen -I llvm/include -I llvm/lib/Target/PowerPC llvm/lib/Target/PowerPC/PPCRegisterInfo.td` exited 1. The diagnostic is `Variable not defined: 'DefaultMode'` at the `PPC32` definition. The same failure was recorded when that comment was added, before these later comments.

`llvm-tblgen -I llvm/include -I llvm/lib/Target/PowerPC llvm/lib/Target/PowerPC/PPC.td` exited 1. `Intrinsics.td` uses `!listflatten`, which this tblgen does not accept. Output was not compared.

`llvm-lit` was not run. See DRV-005 and DRV-006.

## Discrepancies

[discrepancy-register.tsv](discrepancy-register.tsv) now has:

- DRD-001. The older `CARRY` comment calls the carry bit 0. RM0004 Table 9 calls it bit 34, named CA.
- DRD-002. The VLE allocation order inside `GPRC` places r8 through r12 before r24 through r31.
- DRD-003. Book E section 4.2.1 says each GPR is 64 bits. The `R0` through `R31` definitions are 32-bit, matching RM0004 section 3.3.1 and SRS012. Their headers do not cite that Book E sentence.
- DRD-004. `sub_un` names the fourth condition-register lane `UN`. The opened pages call that bit summary overflow.

No definition was changed. A later edit of a comment or of the allocation order is a separate commit. An allocation-order change would be functional.

## Still open

Errata marked `NOT_ASSESSED` were not reviewed. The ten `UNVERIFIED` units are `RM`, `SPERC_NOR0`, and the eight SPE displacement operands. SSS 2.1 still does not name Book E 1.0 or RM0004. No controlled copy of ISO 26262 or IEC 61508 was checked.
