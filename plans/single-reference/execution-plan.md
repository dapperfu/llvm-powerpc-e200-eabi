# Project Single Reference execution

The charter is [plans/single-reference.md](../single-reference.md). This file is how to carry that charter out. It does not declare ISO 26262 or IEC 61508 compliance.

The baseline record in this directory states the git commit at which execution started. That record is the authority for the execution SHA.

## Decisions already made

- Cite the submodule `e200_references/` through [plans/double-reference/reference-manifest.tsv](../double-reference/reference-manifest.tsv). The charter's word `reference/` means that controlled collection. The in-tree `reference/` tree is the superseded library and is not cited. Do not copy the manifest or the PDFs.
- Header labels stay those in [plans/double-reference.md](../double-reference.md): Requirements, References, Applicability, Errata, Reference Assessment, Verification, Functional Safety. TableGen and assembly use `//`. C++ uses `///`. Do not edit license headers, except a later commit that only removes stray `File: e200_references/...` suffixes pasted onto license lines.
- Extend [plans/tools/double_reference_check.py](../tools/double_reference_check.py). Do not add a second checker. The assessment vocabulary is the union of the Double Reference tokens and the Single Reference tokens: `SINGLE_VERIFIED`, `MULTI_VERIFIED`, `DUAL_MATCH`, `SINGLE_PARTIAL`, `SOURCE_CONFLICT`, `SOURCE_MISSING`, `IMPLEMENTATION_MISMATCH`, plus `DUAL_PARTIAL`, `DUAL_CONFLICT`, `SINGLE_NXP`, `SINGLE_ST`, `OTHER_AUTHORITY`, `IMPLEMENTATION_DERIVED`, `UNVERIFIED`, and `N/A`.
- `SINGLE_VERIFIED` requires one manifest PDF and `PDF p. N`. `MULTI_VERIFIED` requires two. `DUAL_MATCH` still requires two. A missing second manufacturer does not fail a single-reference header. A path that exists is not proof the page supports the code.
- Do not downgrade a `DUAL_MATCH` header. Do not rewrite `SINGLE_NXP` or `SINGLE_ST` in bulk.
- Requirements stay in `reqs/`. Do not invent a UID and do not edit an immutable statement. A header names an existing UID, `MISSING - Derived architectural requirement requires formal allocation.`, or `N/A - Internal LLVM implementation detail.` A documentation commit that does not specify, implement, or verify a requirement uses `Requirements: - None` before the `-----` separator.
- A source unit is one named TableGen `def`, `class`, or `multiclass`, or one C++ function that states an architectural fact. Anonymous instruction-selection patterns are traced from the instruction they bind. Generated LSP output is traced from [plans/lsp-encodings.tsv](../lsp-encodings.tsv) and [plans/tools/gen_lsp_td.py](../tools/gen_lsp_td.py). Do not hand-edit the generated instruction list in `llvm/lib/Target/PowerPC/PPCInstrLSP.td`.
- Common Book E semantics stay with Double Reference. This project covers core availability, VLE, SPE, SPE2, EFPU, EFPU2, LSP, core-specific registers, device-to-core maps, and e200 schedules.
- Executing this plan authorizes the one-unit, one-commit history. Do not run `git config`. Do not merge `upstream`. Do not use `git add -A`. Do not stage the `e200_references` gitlink or unrelated dirty paths. Do not push unless the user asks. The baseline records that choice.
- `[NFC]` only after `python3 plans/tools/double_reference_check.py --comment-only` was actually run on that file. At the end of each `.td` file, run `llvm-tblgen` from `build-e200` when that binary exists. Focused lit tests run at file checkpoints, not on every unit. Record the command and the result. Do not invent a reviewer. Errata stay `NOT_ASSESSED` until that document is read.

## Scope

In scope: the paths listed in [scope.tsv](scope.tsv) once that file exists. Out of scope for new headers: classic PowerPC feature definitions above `FeatureSPE` in `PPCFeatures.td`. Those skipped definitions are listed in the unit inventory so the skip is visible. Their lack of a Single Reference header does not raise the undocumented-unit ceiling, because the ceiling is the count at the baseline and those definitions stay uncounted only if they are omitted from `scope.tsv`. `PPCFeatures.td` is in scope, so classic definitions in that file count toward the ceiling until a header is added. Do not add headers that pretend a classic PowerPC feature is an e200 fact. A classic definition that must be counted gets `N/A` with the reason, in its own commit, only when that definition is reached. Definitions above `FeatureSPE` are not the first work. They remain in the ceiling.

Book E register semantics already assessed under Double Reference are not rewritten. Phase 2 adds a core-availability note only where the existing block does not name the exact cores.

## Phase 0, before any source header

One new file, one commit, except the checker, which is one edit of the existing script.

1. Charter: [plans/single-reference.md](../single-reference.md).
2. This execution plan.
3. Baseline: execution SHA, branch, upstream merge-base, submodule gitlink, dirty paths left unstaged, and the decision not to push.
4. [scope.tsv](scope.tsv).
5. Checker `--project single`, union vocabulary, and a separate ceiling file. The Double Reference ceiling stays.
6. [header-baseline-count.txt](header-baseline-count.txt), written by the checker.
7. Registers: discrepancies (`SRD-`), verification gaps (`SRV-`), qualification gaps (`SRG-`), errata (`SRE-`).
8. Instruction-census skeleton. Disposition stays blank until that instruction is read.

## Per-unit order after the baseline

Top to bottom inside each phase. Do not skip a unit because it looks trivial. One model does not donate features to another. A family name is not a core.

- Phase 1, features then exact cores. First header is `FeatureSPE` in `llvm/lib/Target/PowerPC/PPCFeatures.td`. Then the other e200 flags. Then each `ProcessorModel` in `PPCProcessors.td`, starting at `e200z0`. Then `PPC_CPU` rows, alias and reject functions, and the Clang CPU lists.
- Phase 2, core-specific register availability in `PPCRegisterInfo.td` only where the existing assessment does not name exact cores.
- Phase 3, named instructions in `PPCInstrVLE.td`, `PPCInstrSPE.td`, `PPCInstrSPE2.td`, and `PPCInstrE200.td`. SPE2 encodings that are not on an opened page stay `SINGLE_PARTIAL` or `SOURCE_MISSING`. Do not mark them `SINGLE_VERIFIED` because they assemble.
- Phase 4, LSP rows in `plans/lsp-encodings.tsv` and the generator. Regeneration is a separate commit tied to a generator-template change.
- Phases 5 and 6, encoder, decoder, parser, VLE passes, lowering, intrinsics, and builtins. A one-to-one intrinsic still gets its own commit.
- Phase 7, each schedule model, then each named latency or resource. Derived parameters say what the manual prints, what was assumed, and that the model is not a cycle-accurate timing claim.
- Phase 8, existing tests. A round-trip test is not proof of the encoding. New tests are separate commits, and only when requested.
- Phase 9, [engineering-report.md](engineering-report.md). Seven milestones stay separate: documentation normalization, reference coverage, instruction verification, requirements traceability, independent verification, qualification evidence, and formal tool qualification.

## Gaps recorded, not fixed in a documentation commit

- `e200z0` and `e200z0h` set `FeatureMFTB` while the e200z0 comment cites Table 3-3 as leaving TBU and TBL unimplemented.
- `e200z3` and `e200z446n3` comments say the manuals describe 64-bit GPRs, and those models do not set `FeatureGPR64File`.
- Issue-width-only schedules stay derived. `CompleteModel = 0` stays.
- `e200z720n3` and `e200z719` stay out of scope as preproduction MPC5777M rev 1.0.
- No standalone EFPU manual is in the manifest. `SPEPIM.pdf` is named as missing.
- `plans/tools/e200_isa_audit.py` still defaults to `reference/`. Retarget that default in its own commit. Do not treat its current output as page-verified evidence.
- Schedule rows tagged `SSS037` in `reqs/trace/file_register.tsv` are still documented here. Do not rewrite those requirement statements in a documentation commit.
- [plans/e200-capability-matrix.md](../e200-capability-matrix.md) is stale. Update the one row that belongs to the unit being committed. Do not rewrite the matrix in a Phase 0 commit.

## Per-unit loop

Read the unit. Name the exact cores and extension. Use an existing UID or `MISSING` / `N/A`. Open the PDF page. Check encoding and availability when the unit claims them. Leave errata `NOT_ASSESSED` until that erratum is read. Name the test or an `SRV-` gap. Write the header. Drop only that unit's `File:` suffix. Run the comment-only check. Commit that unit plus its census or discrepancy row when the row is the record of that unit.

A mismatch is an `SRD-` row. The code change that would fix it is a later commit.

## Commit shape

Subject: `[PowerPC][e200][NFC] Document <symbol>`.

Body: change list, the charter Scope, Requirements, References, Applicability, Errata, Reference Assessment, Verification, Functional Safety, Review, and Known Gaps blocks, then:

```
Requirements:
- None

-----
Prompt: ...
Context: ...
Justification: ...

Technical details:
- Model: Grok 4.7
- IDE: Cursor
- Generation method: AI-assisted pair programming
- Code style: LLVM
- Dependencies: ...
- Tokens: ...
```

Functional-safety lines say supporting evidence only, and that clause numbers were not confirmed against a controlled edition. Trailers: `Change-Impact`, `Reference-Status`, `Safety-Target: ASIL-D/SIL-4`.

`[NFC]` is omitted when the comment-only check was not run. Phase 0 files are new documents, so the subject does not use `[NFC]` unless the check applies. New plan files use a subject that names the file.

## First source unit

Phase 0 completes before `FeatureSPE`. Processor models start only after the feature flags those models name have been through this loop. `e200z0` is the first model, not the first unit.
