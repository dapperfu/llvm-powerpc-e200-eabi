# Continuation: PowerPC register file

This note continues [execution-plan.md](execution-plan.md). It does not rewrite [../double-reference.md](../double-reference.md), and it does not replace the Phase 0 snapshot in [unit-inventory.tsv](unit-inventory.tsv).

It does not declare compliance with ISO 26262 or IEC 61508.

## Git identity

| Item | Value |
| --- | --- |
| Branch | `powerpc-unknown-eabi` |
| SHA named while the continuation was planned | `74ba7df84dc904d372a28dd23452d8b95d11fc3a` |
| SHA when this note was written | `3c4682c5e55af0a2d2838e6f15267eec1e14309e` |
| Subject at that SHA | `[PowerPC][e200][NFC] Document pred` |
| First register-file unit after PPC32 | `fbbb4537951a879bc4f5431ce24acb920fd90820` (`PPC64`) |

`74ba7df84dc904d372a28dd23452d8b95d11fc3a` is an ancestor of `3c4682c5e55af0a2d2838e6f15267eec1e14309e`. One hundred fifty-six commits from `fbbb4537951a` through `3c4682c5e55a` document one TableGen unit each. `PPC32` was already documented at `eb36c62da161`.

`git config` was not changed. `upstream/main` was not merged. Merging it would move the baseline recorded in [baseline.md](baseline.md). That conflict stays open as DRG-006.

A remote named `origin` exists. This note does not push. The workspace rule would push after a commit. The instruction for this session says not to push unless a push is requested. The commits stay on this branch until that conflict is resolved.

Unrelated dirty paths were not staged. Those paths include the `e200_references` submodule, the untracked LSP sources and tests, and `plans/tools/_apply_register_headers.py`.

## What this slice covers

The file is [llvm/lib/Target/PowerPC/PPCRegisterInfo.td](../../llvm/lib/Target/PowerPC/PPCRegisterInfo.td).

Every `defvar`, `def`, `class`, and `defm` the header checker treats as a unit in that file has a comment block immediately above it that contains `Reference Assessment:`. The count is 157, including `PPC32`.

Assessment counts in that file:

- `N/A`: 77
- `DUAL_PARTIAL`: 39
- `DUAL_MATCH`: 18
- `UNVERIFIED`: 10
- `SINGLE_NXP`: 9
- `IMPLEMENTATION_DERIVED`: 4

The ten `UNVERIFIED` units are `RM`, `SPERC_NOR0`, `spe8dis`, `spe4dis`, `spe2dis`, `spe1dis`, `spe1disnz`, `spe2disnz`, `spe4disnz`, and `spe8disnz`. Their headers say the cited manual page was not read for the alignment, nonzero-displacement, or rounding-mode claim.

`sub_un` is `DUAL_PARTIAL`. The manuals name the fourth condition-register bit summary overflow. The TableGen name is `UN`. The bit position matches. No rename was made.

Book E section 4.2.1, printed page 53, PDF page 67, says each general-purpose register is 64 bits. The `R0` through `R31` definitions are 32-bit. Their headers cite EREF and RM0004 for the 32-bit implementation and cite Book E Figure 1-1 for the names. They do not close the 64-bit sentence. That remains a recorded discrepancy. The definitions were not changed.

## What this slice does not do

The Phase 0 inventory snapshot stays as it was. Independent review was not performed. Errata marked `NOT_ASSESSED` in the headers were not reviewed here. No `llvm-lit` run is claimed for these units. The file checkpoint records the checker and `llvm-tblgen` results.
