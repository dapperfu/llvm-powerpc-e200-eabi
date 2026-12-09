# Double Reference note: clang/lib/CodeGen/CodeGenModule.cpp

Inventory: 255 units (`unit-inventory.tsv` lines 8346-8600, phase 4, kind `function`, discovery `PROVISIONAL_TEXT_SCAN`). The file is upstream Clang code generation plus two e200 changes: the PPC32 soft-float classification in `createTargetCodeGenInfo` (SRS083) and the PPC32 `SmallDataLimit` module flag in `EmitBackendOptionsMetadata` (IRS005). Hand-written, not generated.

## Progress cursor

Last committed unit: 0 of 255 (none yet). Units are committed top to bottom in inventory order, one commit each.

## Requirements found

- `reqs/trace/file_register.tsv` row 40 admits the file as `required` under SRS083 and IRS005.
- SRS083 (All-software floating point; parents SSS012, SSS011): `createTargetCodeGenInfo` already carries `// Implements: SRS083`. Tests: `clang/test/Driver/ppc-e200-soft-float.c`, `llvm/test/CodeGen/PowerPC/vle/req-soft-float.ll`.
- IRS005 (Small data options; parent SRS071): `EmitBackendOptionsMetadata` already carries `// Implements: IRS005`. Tests: `clang/test/CodeGen/PowerPC/ppc32-sdata.c`, `clang/test/Driver/ppc-msdata.c`.
- Every other unit: `N/A - Internal Clang implementation detail`. No commit in this campaign implements or verifies a UID, so each StrictDoc section is `Requirements: - None`.

## References opened

All pages read with `pdftotext -layout -f N -l N`. Links pin e200_references commit 7855265b0cd862649fb0209365733d0e4d4dcba9.

| Key | Side | Document | PDF page | Printed page | Content read |
|---|---|---|---|---|---|
| N_DATA | NXP/Freescale | PPCEABI (Freescale Semiconductor), PowerPC EABI Version 1.0 | 12 | 5 | Processor Architecture (EABI may use privileged and optional instructions); Data Representation (long double 8-byte aligned, 16 bytes); Function Calling Sequence, Registers (GPR2 holds the .sdata2/.sbss2 base) |
| N_SDA | NXP/Freescale | PPCEABI | 13 | 6 | Stack frame 8-byte aligned; Coding Examples, Data Objects (a compiler shall have a means of placing small defined variables in .sdata, .sbss, .sdata2) |
| N_SECT | NXP/Freescale | PPCEABI | 18 | 11 | Special Sections .sdata2 and .sbss2, `_SDA2_BASE_`, section header fields |
| N_SFPE | NXP/Freescale | PPCEABI | 28 | 21 | Software Floating Point Emulation Support Routines (no FPR/FPSCR access; float passed as long int, double as long long; CR bit 6 not set for varargs) |
| S_ALIGN | STMicroelectronics | RM0004, DocID13694 Rev 2, May 2015 | 134 | 134 | Chapter 4 intro (EIS-defined APUs); 4.1.1 data organization in memory; 4.1.2 alignment |
| S_GPR | STMicroelectronics | RM0004 | 56 | 56 | 3.3.1 GPRs; APUs (SPE, embedded FP) use 64-bit GPRs |
| S_EFP | STMicroelectronics | RM0004 | 676 | 676 | 8.4 embedded vector/scalar FP APUs; 8.4.2 they use GPRs as operands |
| S_BR | STMicroelectronics | RM0004 | 165 | 165 | 4.3.1.11 branch and flow control, branch address calculation |
| (read, not cited) | STMicroelectronics | PM0045 Rev 3 | 14 | 14 | 1.2 SPE ABI extends the PowerPC ABIs |
| (read, not cited) | STMicroelectronics | RM0004 | 59 | 59 | 3.4.1 FPRs, 3.4.2 FPSCR |

Category to reference pair (in the generator and in each header): L layout = N_DATA + S_ALIGN; S symbols/sections/linkage = N_SECT + S_ALIGN; C calls/functions = N_DATA + S_BR; T target CPU/features = N_DATA + S_ALIGN; H other host-only = N_DATA + S_ALIGN; F float ABI = N_SFPE + S_EFP; D small data = N_SDA + S_GPR. For L, S, C, T and H the header says the page is the closest section and does not define the unit (assessment N/A).

## Discrepancies

### DRD-CODEGENMODULE-CPP-001

- Location: `createTargetCodeGenInfo`, the line `// Implements: SRS083`.
- Observation: the link comment sits between the return-type line `static std::unique_ptr<TargetCodeGenInfo>` and the function name, not immediately above the definition as the CLAUDE.md StrictDoc placement rule requires. The checker's C++ scan keys on the line with the name, so it only sees the comment lines between the two lines.
- Sources: CLAUDE.md "Linking requirements in code / Where it goes".
- Impact: traceability layout only; no behavior.
- Action in this campaign: none. The Double Reference header was inserted directly above the existing link comment (same position), keeping the order header, link comment, name. Moving the link line is a later commit.
- Status: OPEN.

### DRD-CODEGENMODULE-CPP-002

- Location: `createTargetCodeGenInfo`, ppc and ppcle cases: `IsSoftFloat = FloatABI == "soft" || hasFeature("spe") || !hasFeature("hard-float")`.
- Observation: the code labels the SPE ABI "soft-float". PPCEABI p. 21 (PDF 28) defines software floating point emulation as code that does not use floating-point hardware; RM0004 8.4.2 (PDF 676) says the SPE/embedded FP APUs execute floating point in hardware using GPRs. The argument-passing effect (floating-point values in GPRs) agrees with both pages; the name does not match the manuals' terminology. Under SRS083 the soft option must emit no embedded FP instruction; this unit only selects argument classification and does not decide instruction selection.
- Sources: NXP PPCEABI PDF p. 28; ST RM0004 PDF p. 676.
- Impact: naming/terminology; no behavior change proposed.
- Status: OPEN (for review; not a code fix).

## Verification gaps

- No llvm-lit run per unit (no ninja build by user decision). Requirement tests named above were not run per commit.
- Inventory artefacts: lines 603-608 (`LangOpts`, `PreprocessorOpts`, `Target`, `VMContext`, `SanitizerMD`, `AtomicOpts`) are member initializers of the `CodeGenModule` constructor, and line 2319 `void` is the `llvm::function_ref<void()>` parameter of `runWithSufficientStackSpace`. They get no header of their own; the constructor header (inventory line 602, `CLOpts`) and the `runWithSufficientStackSpace` header cover them.
- Functions in the file that the provisional scan did not list (for example `getLLVMABITargetInfo` helpers inside switch arms, lambdas) are not inventory units and get no header.
- Errata: `NOT_ASSESSED` for the SRS083 and IRS005 units; `N/A` for host-only units.

## Open questions

- Whether `-msdata=none` reaches this unit as `SmallDataLimit == 0` (driver decision, outside this file).
- Whether the inventory scan should list the constructor instead of its member initializers.

## Checker / tblgen results

Recorded per commit in the commit message (`--comment-only`). llvm-tblgen does not apply (C++ source).
