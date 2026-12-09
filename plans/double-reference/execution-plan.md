# Project Double Reference execution

The charter is committed at `89bbe182604c26212d7aeb72edf7e773c4d157a5` in [plans/double-reference.md](../double-reference.md). This document is how to carry that charter out. It does not declare ISO 26262 or IEC 61508 compliance.

The baseline record in this directory states the git commit at which execution started. That commit is later than `89bbe182604c26212d7aeb72edf7e773c4d157a5`. The baseline is the authority for the execution SHA.

## Decisions already made

- Cite Book E 1.0, PowerPC Books I–III 2.01, and ST RM0004 in source as corroboration. State the SSS 2.1 gap in the header. Do not edit an existing requirement to admit them.
- In scope: source units in files this branch changed for the e200 toolchain and that [reqs/trace/file_register.tsv](../../reqs/trace/file_register.tsv) marks `required`, plus e200 tests. Out of scope: the full upstream delta, the `build-dependency` rows, and unchanged upstream files.
- The controlled reference root is the submodule [e200_references](../../e200_references) (`https://github.com/dapperfu/e200_references.git`), not `reference/`.

## Path change

[reference/README.md](../../reference/README.md) still describes an in-tree library. It lists `reference/instructions/Power/RM0004.pdf`, and that file is absent. It also lists the IBM Book E and Books I–III filenames as not in that tree. Those documents are in the submodule, including:

- `e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf`
- `e200_references/instructions/PowerPC User Instruction Set Architecture Book I Version 2.01.pdf`
- `e200_references/instructions/PowerPC Virtual Environment Architecture Book II Version 2.01.pdf`
- `e200_references/instructions/PowerPC Operating Environment Architecture Book III Version 2.01.pdf`
- `e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf`

A second RM0004 file, `rm0004-programmers-reference-manual-for-book-e-processors-stmicroelectronics.pdf`, is compared by SHA-256 in the manifest. Same hash means one document and one manifest row. Different hash means two controlled revisions, and neither replaces the other.

New citations use repository-relative `e200_references/...` paths. `reference/` is not deleted in this project. SSS statements are immutable and still name old `reference/` paths; that stale-path set is a qualification gap, closed later by a new requirement, not by rewriting SSS 2.1. [reqs/trace/file_register.tsv](../../reqs/trace/file_register.tsv) paths are updated only after a checksum join shows the successor file, in a separate commit from any function documentation.

Documentation commits do not stage submodule pointer or PDF changes.

## Conflicts to keep visible

- SSS 2.1 says its list is the only technical source for the target. Headers may still cite the five PDFs, with `Reference Assessment` not set to `DUAL_MATCH` merely because both manufacturers published related text, and with an explicit note that SSS 2.1 has not admitted those filenames.
- Do not run `git config`. Commit messages name the model in the technical attribution. Changing `user.name` needs a separate instruction.
- Executing this plan authorizes the charter's one-unit, one-commit history. Unrelated dirty worktree paths stay unstaged.
- Because `.sdoc` files exist, every commit keeps the StrictDoc `Requirements:` section. A documentation commit that does not specify, implement, or verify a requirement uses `Requirements: - None`. The charter's longer requirements field records `MISSING` or `N/A` with a justification. No invented UID.
- No controlled copy of ISO 26262 or IEC 61508 is in the submodule. Clause numbers in commit messages stay at "not confirmed against a controlled edition" until one is.
- License and copyright headers stay as they are. LLVM `///` and TableGen `//` carry the charter schema. Comments describe the current behavior.
- Upstream sync before each commit would merge unrelated LLVM history and move the recorded baseline. That sync is not performed. The baseline records the conflict.

## Phase 0, before any function header

Work products in this directory. StrictDoc in `reqs/` stays the requirements system. One new file, one commit.

1. Baseline record: execution SHA, the charter SHA, both merge-bases, branch, dirty paths excluded, submodule gitlink.
2. Amend `plans/double-reference.md` so its inventory and section 5 say `e200_references/`, and say `reference/` is the superseded tree.
3. Manifest for every PDF in `e200_references/`: identifier, filename, author or issuer taken from the document, distributor, document number, revision, publication date, SHA-256, applicable cores, errata, supersession, and license limits. Unknown fields stay unknown. Read the title page; do not guess. NXP as distributor is not NXP as author.
4. Checksum join from `reference/` and from `file_register.tsv` onto `e200_references/`. Rows that do not match are gaps, including the missing `reference/instructions/Power/RM0004.pdf`.
5. Ordered unit inventory of the admitted delta. The inventory is the intersection of `required` files with the downstream diff, plus e200 tests. Count existing headers, single-source citations, dual citations, `Implements:` / `Verifies:` links, and test links. Discovery uses Clang AST when a local `clang` can parse the file; otherwise the report says the count is provisional.
6. Registers: discrepancies, errata, verification gaps, independent review, qualification gaps. Independent review stays "not performed" until a person approves.
7. Checker `plans/tools/double_reference_check.py`. It checks header shape, path existence under `e200_references/`, revision, date, page fields, requirement UIDs against `reqs/`, and assessment vocabulary. A path that exists is not evidence that the page supports the code. Migration mode: in-scope undocumented units may remain at the baseline count and must not increase.

## Per-unit order after the baseline

Inventory order follows the charter phases, then file path, then source order from top to bottom. Do not skip a unit because it looks trivial.

- Phase 1, shared Book E behavior: `llvm/lib/Target/PowerPC/PPCRegisterInfo.td`, `PPCRegisterInfo.cpp`, `PPCFeatures.td`, `PPCOperands.td`, `PPCInstrFormats.td`, then the Book E portion of `PPCInstrInfo.td`. Inherited PowerPC-only units in those admitted files still get a header. Their assessment is `N/A` or `OTHER_AUTHORITY` with a reason, not a forced pair of e200 manuals.
- Phase 2, exact cores: `PPCProcessors.td` and the admitted `PPCScheduleE200*.td` files. One core does not donate features to another.
- Phase 3: `PPCInstrVLE.td`, `PPCInstrSPE.td`, `PPCInstrE200.td`. Governing encodings remain the SSS 2.1 documents when those files exist in `e200_references/`. The five architecture PDFs are the corroborating pair.
- Phase 4: admitted Clang, MC, selection, ABI, and register-allocation sources.
- Phase 5: `lld/ELF/Arch/PPC.cpp` and admitted relocation, object, and driver files.
- Phase 6: admitted tests, linking each test to the UID it already verifies.
- Phase 7: gap report. Documentation completion, dual-reference coverage, independent review, and tool qualification stay separate milestones.

For each unit: read it, find an existing UID or record `MISSING` / `N/A`, open the cited PDF pages, compare both manufacturers and the code, record errata status (`NOT_ASSESSED` until the errata pass), name the test or `verification gap`, add the header, and prove the diff is comments only. A code mismatch becomes a discrepancy record. The fix is a later commit, not this one.

`DUAL_MATCH` requires both cited passages to support the same behavior. EREF and RM0004 sharing a Book E lineage is recorded as common lineage and is not automatic independent verification.

## Commit and check shape

Message format from `CLAUDE.md`, plus the charter's scope, references, applicability, errata, assessment, verification, and known-gap blocks. `[NFC]` only when the comment-only check was actually run. Verification text lists commands that ran and their results.

Comment-only proof is a parse of the diff, not a regular-expression strip alone. TableGen comments must not change generated enums or encodings; at each finished `.td` file, run `llvm-tblgen` on that file when the tool exists. Focused `llvm-lit` tests run at file checkpoints. A full PowerPC regression run is a subsystem checkpoint, not a per-function claim.

## First execution session

Phase 0 artifacts and the charter path correction. The first function header starts only once the inventory names that unit. That first unit is the first definition in `llvm/lib/Target/PowerPC/PPCRegisterInfo.td` below the license header, unless the inventory shows an earlier Phase 1 file.
