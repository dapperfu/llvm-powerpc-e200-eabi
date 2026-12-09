# Single Reference baseline

This record is the configuration baseline for Project Single Reference. It does not declare compliance with ISO 26262 or IEC 61508.

## Git identity of the tree under review

| Item | Value |
| --- | --- |
| Branch | `powerpc-unknown-eabi` |
| SHA observed before the charter commit | `7b9aa6f9faa6a8d25fa6ce70417c2af4af5461be` |
| Subject at that SHA | `[PowerPC][e200][Chip][NFC] Document getTargetDefines MPC5748G endian` |
| Parent of the charter commit | `f8907286e397ff222fa4b4ac3fe98bc9101ab9b1` |
| Charter commit | `dc69da450da88d17a6fe15bad861f33f9d41dddc` |
| Execution-plan commit | `f8de44d54dbff4bf35e27fd5347cefe8ffdf8ab0` |

Two commits landed after the observed SHA and before the charter. They are in the tree under review. They are not Single Reference commits from this execution:

- `e3b6b95964cb` Document e200z4251n3FeaturesCheck e200z7260n3
- `f8907286e397` Document getTargetDefines MPC5748G family

`7b9aa6f9faa6a8d25fa6ce70417c2af4af5461be` is an ancestor of the charter commit. The parent of the charter is the tree this execution documents, plus those two commits.

## Upstream

| Item | Value |
| --- | --- |
| Remote `upstream` | `https://github.com/llvm/llvm-project.git` |
| `upstream/main` observed at execution | `36cd96f10618c411af47402f417e1fbbb70facf9` |
| Merge-base of HEAD with `upstream/main` | `a008915c99be277fc6de9bfd15cf5b3c93d8b8b3` |

Upstream sync was not performed. Merging `upstream/main` into this branch would move the baseline and mix unrelated LLVM history into documentation commits. This file records that conflict. No merge was made.

`git config` was not changed.

This execution does not push. A remote exists. Push waits for an explicit request.

## Controlled reference submodule

| Item | Value |
| --- | --- |
| Path | `e200_references` |
| URL | `https://github.com/dapperfu/e200_references.git` |
| Gitlink recorded by the parent commit | `4e22b1b1b05bcc580857a28fbb6d7ac8271b08a7` |
| Submodule checkout | `30b7a01019e76ce942d926b846793522f04994e0` (`main`) |

The parent worktree shows `e200_references` modified because the checkout is not the recorded gitlink. Documentation commits do not stage the submodule gitlink or any file inside the submodule.

The superseded in-tree tree `reference/` is still present. It is not deleted and it is not cited.

## Worktree paths excluded from Single Reference commits

These paths were dirty when the charter was committed. They stay unstaged unless a later Single Reference unit is that path and the commit stages only that unit's documentation.

Unstaged modifications:

- `Makefile`
- `clang/include/clang/AST/ASTContext.h`
- `clang/include/clang/Basic/TargetInfo.h`
- `clang/lib/Basic/Targets/PPC.h`
- `clang/lib/Driver/ToolChains/Arch/PPC.h`
- `compiler-rt/lib/builtins/CMakeLists.txt`
- `compiler-rt/lib/builtins/clear_cache.c`
- `compiler-rt/lib/builtins/ppc/restgpr.S`
- `e200_references`
- `llvm/include/llvm/BinaryFormat/ELF.h`
- `llvm/include/llvm/TargetParser/PPCTargetParser.def`
- `llvm/lib/ObjectYAML/ELFYAML.cpp`
- `llvm/lib/Target/PowerPC/PPCProcessors.td`
- `plans/double-reference/files/llvm__lib__Target__PowerPC__PPCInstrFormats.td.md`

Untracked:

- `clang/test/CodeGen/PowerPC/lsp-builtins.c`
- `llvm/test/CodeGen/PowerPC/lsp-isel.ll`
- `llvm/test/MC/PowerPC/lsp-encoding.s`
- `llvm/test/MC/PowerPC/lsp-invalid.s`
- `llvm/utils/mpc5748g/multicore/out/`
- `plans/core_annotate_plan.md`
- `plans/double-reference/files/clang__lib__CodeGen__CodeGenModule.cpp.md`
- `plans/double-reference/files/clang__lib__Driver__ToolChains__Clang.cpp.md`
- `plans/double-reference/files/clang__lib__Driver__ToolChains__CommonArgs.cpp.md`
- `plans/double-reference/files/llvm__lib__MC__MCParser__ELFAsmParser.cpp.md`
- `plans/double-reference/files/llvm__lib__Target__PowerPC__Disassembler__PPCDisassembler.cpp.md`
- `plans/double-reference/files/llvm__lib__Target__PowerPC__MCTargetDesc__PPCAsmBackend.cpp.md`
- `plans/lsp-encodings.tsv`
- `plans/tools/_redo_blame_pdf.py`
- `plans/tools/extract_lsp_encodings.py`
- `plans/tools/gen_lsp_intrinsics.py`
- `plans/tools/gen_lsp_mc_tests.py`

`plans/core_reference_plan.md` was untracked and was removed after its text was copied into `plans/single-reference.md`.

`PPCProcessors.td` is in the later documentation scope. A documentation commit for one model in that file may stage that file. It must not stage the other dirty paths, and it must not treat pre-existing uncommitted edits in that file as this project's work. Read the diff before staging and do not include unrelated hunks.
