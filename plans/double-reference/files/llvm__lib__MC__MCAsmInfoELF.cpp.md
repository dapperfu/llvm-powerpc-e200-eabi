# Double Reference note: llvm/lib/MC/MCAsmInfoELF.cpp

Inventory: 4 units (`unit-inventory.tsv` lines 8990-8993, phase 4, kind
`function`, discovery `PROVISIONAL_TEXT_SCAN`): `printName` (line 28),
`printSwitchToSection` (line 52), `MCAsmInfoELF` (line 222), `MCAsmInfo`
(line 223). Hand-written source; no generated region.

`reqs/trace/file_register.tsv` row 79: `required`, IRS017 ("Prints the section
flag character that requests the VLE section flag."). The existing
`// Implements: IRS017` line above `printSwitchToSection` stays as it is.

## Progress cursor

Last committed unit: none (note created before the first header commit).
Next unit: `printName` (source line 28 at the baseline).

## References opened

Link base (pinned e200_references commit 7855265b0cd8; blob ids of both PDFs
equal at 7855265b, at gitlink 4e22b1b1 and in the working tree, checked with
`git rev-parse` and `git hash-object`):
`https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/`

| Side | Document | Revision | PDF page | Printed page | Content |
|---|---|---|---|---|---|
| NXP/Freescale | VLEPIM, `instructions/Variable-Length Encoding Extension Programming Interface Manual [VLEPIM].pdf` | Rev. 1 (page footer; date not on the pages read) | 18 | 2-2 | 2.2 ELF object files; 2.2.1 VLE information section `.PPC.EMB.apuinfo` |
| NXP/Freescale | VLEPIM | Rev. 1 | 19 | 2-3 | 2.2.2 VLE identification: `SHF_PPC_VLE 0x10000000`, `PF_PPC_VLE 0x10000000` |
| NXP/Freescale | VLEPIM | Rev. 1 | 20 | 2-4 | 2.2.2 cont.: VLE flag does not imply SHF_ALLOC/SHF_EXECINSTR; linker keeps VLE sections apart |
| STMicroelectronics | UM0438, `instructions/Variable-Length Encoding Extension Programming Interface Manual [UM0438].pdf` | Rev 1, July 2007 (manifest) | 13 | 13/50 | 2.2.1 VLE information section |
| STMicroelectronics | UM0438 | Rev 1, July 2007 | 14 | 14/50 | 2.2.2 VLE identification heading |
| STMicroelectronics | UM0438 | Rev 1, July 2007 | 15 | 15/50 | 2.2.2 cont.: same `#define`s and the same text as VLEPIM PDF 19-20 |

UM0438 and VLEPIM carry the same 2.2.2 text. That is common lineage, not
independent verification. SSS 2.1 admits VLEPIM; it does not admit UM0438.

Neither manual defines assembler syntax for the `.section` directive, so the
`v` flag character, name quoting, `.text`/`.data` shorthand, `.L` prefix and
`.note.GNU-stack` are not defined by either page.

## Discrepancies

None found.

## Verification gaps

- No test was run in this session (no ninja build by decision; no llvm-lit).
  Tests that name IRS017 per `reqs/trace/admission_plan.tsv`:
  `llvm/test/MC/PowerPC/vle/section-flag.s`,
  `llvm/test/MC/PowerPC/vle/section-flag-change.s`,
  `llvm/test/CodeGen/PowerPC/vle/section-flags.ll`,
  `llvm/test/CodeGen/PowerPC/vle/mixed-vle-sections.ll`.
- Errata manuals not applied to any unit.
- llvm-tblgen does not apply (C++ source).

## Inventory discovery gaps

- `MCAsmInfo` (line 223) is the base-class mem-initializer `: MCAsmInfo(Options)`
  of the `MCAsmInfoELF` constructor, not a separate definition. It gets no
  header of its own; the `MCAsmInfoELF` header names it.

## Open questions

- `printSwitchToSection` prints `v` only when the triple arch is `Triple::ppc`
  (big-endian 32-bit). `ppcle` with SHF_PPC_VLE prints no character. The
  manuals do not address little-endian VLE; recorded as an observation, not a
  discrepancy.

## Checker results

(filled in at the checkpoint)
