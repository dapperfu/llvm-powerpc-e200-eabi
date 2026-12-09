# Double Reference note: llvm/lib/Target/PowerPC/Disassembler/PPCDisassembler.cpp

Inventory: 55 units (`unit-inventory.tsv`, phase 4, discovery
`PROVISIONAL_TEXT_SCAN`). Hand-written source. `PPCGenDisassemblerTables.inc`
(included at line 463) is generated and is not hand-commented: it is a gap.

## Progress cursor

Last committed unit: none (note created before the first header commit; the
session stopped at its usage limit).
Next unit: `createPPCDisassembler` (source line 44 at the baseline).

## References opened

Link base (pinned e200_references commit 7855265b0cd8):
`https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/`

| Side | Document | Revision (manifest) | PDF pages read | Topic |
|---|---|---|---|---|
| NXP/Freescale | EREF 2.0 `[EREFRM]` | Rev. 0, 09/2011 | 221 (4.5.3.4 Byte Ordering), 338 (`b`, LI), 339 (`bc`, BD, Table 5-5 BI) | byte order, branch targets |
| NXP/Freescale | VLEPEM | Rev. 0, 07/2007 | 19 (1.1: 16/32-bit, halfword aligned, VLE pages big-endian), 31 (2.5.5 Instruction Alignment and Byte Ordering) | getInstruction, create*Disassembler |
| STMicroelectronics | RM0004 | DocID13694 Rev 2, May 2015 | 143 (4.2.3.4 byte ordering), 209 (VLE data byte order), 221 (4.6.6.10), 362 (`b`, `e_b` BD24), 363 (`se_b` BD8, `bc` BD), 722 (13.5.4) | byte order, branch targets |
| STMicroelectronics | UM0438 | Rev 1, July 2007 | 12 (2.1: VLE instructions big-endian only, 16/32-bit) | getInstruction |

RM0004 chapters 13-14 reprint VLEPEM text (common lineage, not independent).

## Discrepancy candidates (not yet registered; confirm before assigning IDs)

- DRD-PPCDISASSEMBLER-001 (candidate): `getInstruction` reads the 16-bit VLE
  halfword with `read16be` but a 32-bit word through `ReadFunc`, which is
  little-endian on `powerpcle`. VLEPEM 2.5.5 (PDF 31), RM0004 13.5.4 (PDF 722)
  and UM0438 2.1 (PDF 12) allow VLE instructions only in big-endian pages. Only
  reachable with a little-endian triple plus FeatureVLE. Not fixed (doc-only
  project).

## Inventory discovery gaps

- `MCPhysReg` (inventory line 98) is the parameter type in the
  `decodeRegisterClass` signature, not a definition. Text-scan false positive;
  no header.
- Not in the inventory: class `PPCDisassembler` (line 30), the
  `DecodeQSRC/QBRC` macros (lines 298-299), file-level `DEFINE_PPC_REGCLASSES`.

## Verification gaps

- No test was run (no ninja build by decision).

## Open questions

- None yet.

## Checker / tool results

(filled in at the checkpoint)
