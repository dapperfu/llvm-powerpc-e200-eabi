# Double Reference note: llvm/lib/Target/PowerPC/MCTargetDesc/PPCAsmBackend.cpp

Inventory: 5 units (`unit-inventory.tsv` lines 9102-9106, phase 4, discovery `PROVISIONAL_TEXT_SCAN`). The file is hand-written, not generated.

| # | Line at baseline | Unit |
|---|---|---|
| 1 | 33 | `adjustFixupValue` (`Implements: SRS038`, `SRS040`) |
| 2 | 132 | `getFixupKindNumBytes` |
| 3 | 242 | `PPCAsmBackend::getFixupKindInfo` |
| 4 | 305 | `PPCAsmBackend::applyFixup` |
| 5 | 393 | `llvm::createPPCAsmBackend` |

Not in the inventory (not documented here): `PPCAsmBackend` class, `shouldForceRelocation`, `writeNopData` (`Implements: SRS036`), `ELFPPCAsmBackend`, `XCOFFPPCAsmBackend`.

## Progress cursor

Last committed unit: none (note created before the first header commit).

## References opened

Links are pinned to e200_references commit 7855265b0cd862649fb0209365733d0e4d4dcba9 (bytes identical to gitlink 4e22b1b1).

| Side | Document | Revision | PDF pages read | Content |
|---|---|---|---|---|
| NXP/Freescale | VLEPIM, `instructions/Variable-Length Encoding Extension Programming Interface Manual [VLEPIM].pdf` | Rev. 1, 2/2006 (title page) | 1, 19-23 | 2.2.2 VLE identification; 2.2.3 Figure 2-2 relocation fields, Table 2-2 field descriptions, Table 2-3 notation, general rules, Table 2-4 VLE relocation types, Table 2-5 SDA21 |
| NXP/Freescale | EREF 2.0, `instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf` | EREF_RM Rev. 0, 09/2011 | 338 | `b` instruction, LI field bits 6:29, EXTS(LI ll 0b00) |
| STMicroelectronics | UM0438, `instructions/Variable-Length Encoding Extension Programming Interface Manual [UM0438].pdf` | Rev 1, July 2007 | 1, 14-17 | 2.2.2 VLE identification; Table 5 relocation fields; Table 6 descriptions; Table 7 notation; general rules; start of Table 8 |
| STMicroelectronics | RM0004, `instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf` | DocID13694 Rev 2, May 2015 | 362 | `b` (LI bits 6:29) and `e_b` (BD24 bits 7:30, EXTS(BD24 ll 0b0)) |

Lineage: VLEPIM Rev. 1 and UM0438 Rev 1 carry the same ABI text (same tables, same general rules); different bytes (`cmp` differs). Dual publication, not independent verification. EREF and RM0004 share the Book E lineage.

## Discrepancies

### DRD-PPCASMBACKEND-CPP-001

- Source file: llvm/lib/Target/PowerPC/MCTargetDesc/PPCAsmBackend.cpp
- Unit: `adjustFixupValue` (`fixup_ppc_vle_rel24`, `checkVLEBrFixup(24)`)
- Affected behavior: range check for a resolved 24-bit VLE branch displacement (e_b, e_bl)
- Exact processor applicability: every VLE processor
- Current implementation: accepts a displacement that fits in 25 signed bits (`isIntN(24 + 1)`), even, i.e. -16 MiB .. +16 MiB - 2. Equivalent to "the upper 8 bits of the 32-bit value are all the same".
- Expected implementation: same as current. The bdh24 field is 24 bits at instruction bits 7:30 and holds (S + A - P) >> 1 (VLEPIM Figure 2-2, Table 2-2, Table 2-4; UM0438 Tables 5, 6, 8); RM0004 e_b computes EXTS(BD24 ll 0b0), a 25-bit signed displacement.
- Reference conflict: the general rules in VLEPIM Rev. 1 (printed p. 2-6, PDF p. 22) and UM0438 Rev 1 (PDF p. 17) say "For relocation types in which the name contains 24, the upper 7 bits of the computed value before shifting must all be the same", which would allow a 26-bit signed value that does not fit the 24-bit field. The 8 and 15 rules (upper 24 and 17 bits) are consistent with their fields; the 24 rule is off by one. Manual-internal, common lineage.
- NXP/Freescale reference: VLEPIM Rev. 1, 2.2.3, PDF p. 20 (Figure 2-2), p. 21 (Table 2-2), p. 22 (general rules, Table 2-4).
- STMicroelectronics reference: UM0438 Rev 1, 2.2.3, PDF p. 15-16 (Tables 5, 6), p. 17 (general rules, Table 8); RM0004 Rev 2, e_b, PDF p. 362.
- Relevant errata: NOT_ASSESSED.
- Potential failure mode: a tool that follows the general rule literally would accept a displacement of +-16..32 MiB and silently truncate it in the field.
- Potential downstream impact: none in this code; it follows the field width.
- Existing verification coverage: not re-checked in this session.
- Proposed corrective action: none in code. Record as a reference erratum in the shared register.
- Resolution status: OPEN (reference only; no code change).

## Other reference observations (no code impact)

- `fixup_ppc_vle_sda21` and `fixup_ppc_emb_sda21` mask to the low21 field only. VLEPIM Table 2-5 (PDF p. 23) lets the linker switch R_PPC_VLE_SDA21 to the split20 field and force an e_li opcode. That rewrite is a linker action; the assembler emits a relocation whenever the operand carries a specifier (`shouldForceRelocation`), so the split20 path is not reached here. Not verified by test in this session.
- The little-endian fixup table (`InfosLE`) repeats the big-endian bit offsets for the VLE kinds. Neither VLE manual read here describes little-endian VLE code. Open question below.

## Verification gaps

- No llvm-lit, ninja, or llvm-mc run in this session (shared build directories; coordinator decision).
- Errata manuals were not applied to any unit.
- Technical and independent review not performed.

## Open questions

- OQ-1: Should `applyFixup` (which decides relocation versus resolution) also carry `Implements: SRS038`? The tag is on `adjustFixupValue` only. Not changed (documentation-only commits; no new traceability claims).
- OQ-2: Is a little-endian VLE target in scope? If not, `InfosLE` VLE entries are unreachable for e200; if so, the offsets need a reference.

## Checker results

(filled per commit)
