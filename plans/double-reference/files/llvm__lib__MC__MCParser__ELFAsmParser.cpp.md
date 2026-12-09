# Double Reference note: llvm/lib/MC/MCParser/ELFAsmParser.cpp

Inventory: 25 units (`unit-inventory.tsv` lines 8994-9018, phase 4, discovery
`PROVISIONAL_TEXT_SCAN`). Hand-written source; no generated region.
Downstream delta: the `'v'` case in `parseSectionFlags` and the SHF_PPC_VLE
flag merge in `parseSectionArguments` (commit 3598220d2a00).

## Progress cursor

Last committed unit: none. The session stopped at its usage limit before any
header commit.
Next unit: `parseDirectiveSymbolAttribute` (source line 143 at the baseline).

## Requirements found in reqs/

- IRS017 (VLE section notation; parent SRS042). `parseSectionFlags` already
  carries `// Implements: IRS017`. Tests: `llvm/test/MC/PowerPC/vle/section-flag.s`
  and `section-flag-change.s` (both `Verifies: IRS017`). STD001 also links IRS017.
- SRS042 (mark every section holding VLE code with the VLE flag) is implemented
  by the ELF streamer; the merge in `parseSectionArguments` relates to it.
- No UID for the other 23 units: `N/A - LLVM/GNU-compatible assembler directive`.

## References opened (pages read with pdftotext -layout)

Link base (pinned e200_references commit 7855265b0cd8; `git rev-parse
<commit>:<path>` equals `git hash-object` for all three files below):
`https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/`

| Side | Document | Revision | PDF pages read |
|---|---|---|---|
| NXP/Freescale | VLEPIM, `instructions/Variable-Length Encoding Extension Programming Interface Manual [VLEPIM].pdf` | Rev. 1, 2/2006 (title page; manifest date UNKNOWN) | 1, 17, 18, 19, 20, 22, 23 |
| NXP/Freescale | PPCEABI, `abi/PowerPC Embedded Application Binary Interface 32-Bit Implementation [PPCEABI].pdf` | Version 1.0 (page footer) | 1, 2, 17, 18, 19, 20 |
| STMicroelectronics | UM0438, `instructions/Variable-Length Encoding Extension Programming Interface Manual [UM0438].pdf` | Rev 1, July 2007 | 12, 13, 14, 15 |

Planned citation groups (link anchors `#page=N`):

- VLE flag units (`parseSectionFlags`, `parseSectionArguments`): VLEPIM 2.2.2
  PDF 19-20 (printed 2-3/2-4) and UM0438 2.2.2 PDF 14-15. Both define
  `SHF_PPC_VLE 0x10000000`, say it does not imply SHF_ALLOC/SHF_EXECINSTR, and
  say the linker keeps VLE sections apart. Neither defines the letter `'v'`
  (GNU as convention). Planned assessment: DUAL_PARTIAL. VLEPIM and UM0438
  share wording (common lineage; not independent verification).
- Generic section units (switch, name, Sun flags, push/pop/section, type,
  merge size, group, linked-to, hasPrefix, type mismatch, .previous,
  .subsection): PPCEABI "Special Sections" PDF 18 (printed 11) and UM0438 2.2
  PDF 12. Planned assessment: N/A (pages do not define the directives).
- Symbol units (attribute, .size, MCAttrForString, .type, .symver, .weakref):
  VLEPIM 2.2 PDF 18 (printed 2-2) and UM0438 2.2 PDF 12. N/A.
- Note units (.version; .ident closest): VLEPIM 2.2.1 PDF 18 and UM0438 2.2.1
  PDF 13. Both give the note layout (namesz, descsz, type, name padded to 4)
  and say type 1 is reserved; `.version` emits that layout with type 1
  (NT_VERSION). Planned assessment for `.version`: DUAL_PARTIAL.
- `.cg_profile`: N/A, same pages as the generic section group.

## Discrepancies

### DRD-ELFASMPARSER-001 (open; not fixed in code)

- Item: `parseSectionArguments` default type and flags for EABI small-data
  sections.
- Reference: PPCEABI Version 1.0, Special Sections, PDF p. 18 (printed 11):
  `.sdata2` sh_flags SHF_ALLOC or SHF_ALLOC+SHF_WRITE; `.sbss2` sh_type
  SHT_NOBITS, sh_flags SHF_ALLOC+SHF_WRITE. PDF p. 20 (printed 13):
  `.PPC.EMB.sbss0` SHT_NOBITS, SHF_ALLOC+SHF_WRITE.
- Code: defaults SHT_NOBITS only for `.bss`/`.tbss` prefixes and ALLOC/WRITE
  only for `.data`/`.bss`/array prefixes. `.section .sbss2` with no flags/type
  gives SHT_PROGBITS and flags 0.
- Evidence: `build-deb/bin/llvm-mc` (LLVM 24.0.0git, build revision not
  recorded) `-triple powerpc-unknown-eabi -filetype=obj` on a file with bare
  `.section .sbss2`, `.sdata2`, `.PPC.EMB.sbss0`, `.sbss`: readelf shows all
  four PROGBITS with empty flags.
- ST side: UM0438 names the sections only in the SDA21 relocation text; no ST
  page defines their header fields (single-source NXP).
- Impact: hand-written assembly only; compiler output states type and flags
  explicitly. Disposition: record; any fix is a later functional commit.

## Verification gaps

- No llvm-lit run in this session (no ninja build by decision).
- The llvm-mc result above used an existing build of unknown revision.

## Open questions

- None beyond the coordinator's checker `PDF_RE`/link question noted by other
  sessions.

## Checker / tool results

None yet; no header committed.
