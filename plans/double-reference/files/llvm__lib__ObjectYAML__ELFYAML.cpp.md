# Double Reference note: llvm/lib/ObjectYAML/ELFYAML.cpp

Inventory: 1 unit (`unit-inventory.tsv` line 9019, phase 4, kind `file`, symbol `ELFYAML.cpp`, discovery `NO_UNIT_PATTERN`).

## Progress cursor

Last committed unit: 0/1. Next: `ELFYAML.cpp` file unit (header after the license block).

## Requirements found

- SRS143 (Object and image inspection): already tagged `// Implements: SRS143` on `ScalarBitSetTraits<ELF_PF>::bitset` and `ScalarBitSetTraits<ELF_SHF>::bitset` (restored in 3598220d2a00). Unchanged by this project.
- IRS021 (VLE flags, SHF_PPC_VLE and PF_PPC_VLE = 0x10000000): the flag names are spelled here; the values come from `llvm/BinaryFormat/ELF.h`. No `Implements: IRS021` tag in this file.
- IRS022 (relocation types): `ScalarEnumerationTraits<ELF_REL>` includes `ELFRelocs/PowerPC.def` for EM_PPC; the numbers are in that .def file, not here.
- Tests: `llvm/test/tools/obj2yaml/ELF/ppc-vle-flags.yaml` (Verifies SRS143), `llvm/test/tools/llvm-readobj/ELF/segment-ppc-vle-flag.test` (Verifies SRS143, IRS021). Not run.

## References opened

Read with `pdftotext -layout -f N -l N` into the session scratchpad. Links pin e200_references 7855265b; `git diff --quiet 4e22b1b1 7855265b` is empty for both files.

| Key | Side | Document | Revision | PDF page | Printed page | Content |
|---|---|---|---|---|---|---|
| N1 | NXP/Freescale | VLEPIM | Rev. 1, 2/2006 (title page) | 19-20 | 2-3, 2-4 | 2.2.2 VLE Identification: SHF_PPC_VLE 0x10000000, PF_PPC_VLE 0x10000000, semantics |
| S1 | STMicroelectronics | UM0438 | Rev 1, July 2007 (manifest) | 14-15 | 14/50, 15/50 | 2.2.2 VLE identification: same definitions and text |

Both pages define the two flag values that this file names. Neither defines YAML, yaml2obj or obj2yaml.

## Assessment counts

- CONSISTENT (VLE flag names, gated on EM_PPC): 1 file unit; the rest of the file is upstream LLVM (IMPLEMENTATION_DERIVED).

## Discrepancies

None opened. Observations (not discrepancies):

- VLEPIM p.20 / UM0438 p.15: a program header with PF_PPC_VLE that contains sections without SHF_PPC_VLE is an error. ELFYAML does not check this. yaml2obj is a test-input tool that must be able to describe invalid files, and the rule binds linkers and loaders, so no code change is proposed.
- VLEPIM p.19 / UM0438 p.14 (Examples 2-1 to 2-3): the `.PPC.EMB.apuinfo` note type 2 ("APUinfo") has no named case in `ELF_NT`; obj2yaml prints it as a hex value. Not required by SRS143 (that requirement is on the inspection utilities). Not a discrepancy.

## Verification gaps

- No `llvm-lit` run (no ninja build by coordinator decision).
- llvm-tblgen: not applicable (C++ source).
- Errata: N/A, no errata manual applies to ELF flag definitions.
- Technical and independent review: not performed.

## Open questions

- None.

## Checker results

- Pending unit 1.
