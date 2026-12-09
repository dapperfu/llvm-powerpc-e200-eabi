# Double Reference baseline

This record is the configuration baseline for Project Double Reference. It does not declare compliance with ISO 26262 or IEC 61508.

## Git identity of the tree under review

| Item | Value |
| --- | --- |
| Branch | `powerpc-unknown-eabi` |
| Plan-named starting SHA | `89bbe182604c26212d7aeb72edf7e773c4d157a5` |
| Plan-named starting subject | Added the double reference plan from ChatGPT - Merry Christmas Kids? |
| SHA when implementation began | `b6035db6b36f80a541dcdb7f1edb3911f655bea3` |
| Subject when implementation began | Record the S32R274 and S32R372 architecture findings |
| Parent of this baseline file | `66f84b8011bd56dc829fc26bc9b171d8cabf82e8` |
| Parent subject | Point the Double Reference charter at e200_references |

`89bbe182604c26212d7aeb72edf7e773c4d157a5` is an ancestor of `b6035db6b36f80a541dcdb7f1edb3911f655bea3`. Eight commits landed after the plan was written and before this implementation began. Those commits are in the tree under review. They are not restated here as Double Reference documentation commits.

Commits after the plan-named SHA and before implementation began:

- `42922d738fc5` Add the e200z4201n3 scheduling model
- `f5665297a5dd` Add the partial e200z7260n3 scheduling model
- `d79ae2be5f95` Test S32R CPU selection in the assembler
- `8f9358c168eb` Test S32R code generation for VLE and scalar float
- `531afd69b4fb` Test S32R CPU selection in the Clang driver
- `fd80dc97ce4e` Document the S32R execution domains and the missing flash map
- `f9fcbae0b914` Add S32R cores to the e200 runtime variant list
- `b6035db6b36f` Record the S32R274 and S32R372 architecture findings

The scheduling models the execution plan called untracked are in git at the implementation SHA. Later inventory uses that committed text. Unstaged edits on top of it are excluded.

## Upstream

| Item | Value |
| --- | --- |
| Remote `upstream` | `https://github.com/llvm/llvm-project.git` |
| `upstream/main` observed at execution | `36cd96f10618c411af47402f417e1fbbb70facf9` |
| Merge-base of implementation SHA with `upstream/main` | `a008915c99be277fc6de9bfd15cf5b3c93d8b8b3` |
| Merge-base named while the plan was drafted | `24b1941da3f687024367c6d46f2c6ab85feb8a52` |

`24b1941da3f687024367c6d46f2c6ab85feb8a52` is still an ancestor of HEAD. It is not the merge-base with the `upstream/main` tip observed at execution.

Upstream sync was not performed. Merging `upstream/main` into this branch would move the baseline and mix unrelated LLVM history into documentation commits. The charter says to resolve that kind of conflict before the affected operation. This file records the conflict. No merge was made.

`git config` was not changed. The existing repository `user.name` was left as it stood.

## Controlled reference submodule

| Item | Value |
| --- | --- |
| Path | `e200_references` |
| URL | `https://github.com/dapperfu/e200_references.git` |
| Gitlink recorded by the parent at `66f84b8011bd56dc829fc26bc9b171d8cabf82e8` | `4e22b1b1b05bcc580857a28fbb6d7ac8271b08a7` |
| Submodule HEAD | `4e22b1b1b05bcc580857a28fbb6d7ac8271b08a7` (`main`) |

The parent worktree shows `e200_references` modified because `e200_references/README.md` has unstaged edits. That README change is not part of this baseline. Documentation commits do not stage the submodule gitlink or any file inside the submodule.

The superseded in-tree tree `reference/` is still present. It is not deleted.

## Worktree paths excluded from Phase 0 commits

These paths were dirty when implementation began. They stay unstaged.

Unstaged modifications:

- `clang/test/Driver/ppc-e200-ambiguous.c`
- `e200_references` (unstaged `e200_references/README.md` only)
- `llvm/lib/Target/PowerPC/PPCFeatures.td`
- `llvm/lib/Target/PowerPC/PPCProcessors.td`
- `llvm/lib/TargetParser/PPCTargetParser.cpp`
- `llvm/test/MC/PowerPC/e200-ambiguous.s`
- `reqs/pre-commit`
- `reqs/trace/file_register.tsv`
- `reqs/trace/open_requirements.tsv`

Untracked:

- `clang/test/CodeGen/PowerPC/lsp-builtins.c`
- `llvm/lib/Target/PowerPC/PPCInstrLSP.td`
- `llvm/test/CodeGen/PowerPC/lsp-isel.ll`
- `llvm/test/MC/PowerPC/lsp-encoding.s`
- `llvm/test/MC/PowerPC/lsp-invalid.s`
- `llvm/utils/mpc5748g/multicore/out/`
- `plans/lsp-encodings.tsv`
- `plans/tools/apply_lsp_wiring.py`
- `plans/tools/extract_lsp_encodings.py`
- `plans/tools/gen_lsp_intrinsics.py`
- `plans/tools/gen_lsp_mc_tests.py`
- `plans/tools/gen_lsp_td.py`

Inventory of admitted files uses `git show HEAD:reqs/trace/file_register.tsv` at the parent of each inventory commit, not the dirty worktree copy. `PPCInstrLSP.td` is untracked, so it is outside this baseline.

## Requirements and traceability already present

StrictDoc sources:

- `reqs/ocd/OCD001.sdoc`
- `reqs/sss/SSS001.sdoc`
- `reqs/srs/SRS001.sdoc`
- `reqs/irs/IRS001.sdoc`
- `reqs/stp/STP001.sdoc`
- `reqs/std/STD001.sdoc`

Trace machinery:

- `reqs/trace/file_register.tsv`
- `reqs/trace/admission_plan.tsv`
- `reqs/trace/open_requirements.tsv`
- `reqs/trace_check.py`
- `reqs/check_reqs.py`
- `reqs/Makefile`
- `reqs/pre-commit` and `.git/hooks/pre-commit`

Generated HTML is under `docs/requirements_html/`. It is not edited by hand.

SSS 2.1 says its listed documents are the only technical sources for the target. Book E 1.0, PowerPC Books I–III 2.01, and ST RM0004 are not on that list. The chosen resolution is to cite them as corroboration and to leave the gap explicit. Existing requirement text is not edited.

## Verification infrastructure identified

No test was executed while writing this baseline. Presence is not a pass.

- LLVM regression tests under `llvm/test/`, including `llvm/test/MC/PowerPC/`, `llvm/test/CodeGen/PowerPC/`, and `llvm/test/MC/Disassembler/PowerPC/`
- Clang tests under `clang/test/Driver/`, `clang/test/Preprocessor/`, and `clang/test/CodeGen/PowerPC/`
- LLD tests under `lld/test/ELF/`
- `reqs/trace_check.py` for requirement-link comments
- `plans/tools/e200_isa_audit.py` for instruction-set audit notes
- `plans/tools/e200_image_check.py` for a demonstration image check

The Double Reference header checker does not exist yet. It is a later Phase 0 file.

## Standards copies

No controlled PDF of ISO 26262 or IEC 61508 was found in `e200_references/` or `reference/` at the time of this record. Clause numbers are not confirmed against a controlled edition. SSS 2.1 names ISO 26262-8:2018 Clause 11 and IEC 61508-3:2010 7.4.4 as applicable-document titles. Those titles are not files in the reference submodule.
