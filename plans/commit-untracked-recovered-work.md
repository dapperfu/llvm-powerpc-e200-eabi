# Commit recovered untracked files

Original authoring context is gone. Each commit message is rebuilt from the file itself and from the requirement text already in [reqs/std/STD001.sdoc](reqs/std/STD001.sdoc) and [reqs/srs/SRS001.sdoc](reqs/srs/SRS001.sdoc). The branch message shape stays the one already on `powerpc-unknown-eabi`: summary, change list, `Requirements:`, `-----`, attribution, then Scope / Errata / Reference Assessment / Verification / Functional Safety / Review / Change-Impact.

`Prompt:` on every commit quotes this request: add the untracked files, one file per commit, record the work from the files, and gitignore the build products.

Repository identity is already `jed | Cursor.sh | Grok 4.7` / `jed@5700G.local`. Leave `git config` unchanged.

## Leave these dirty

These tracked paths are modified and are not part of this series. Stash only those paths before the upstream merge, then restore the stash after the last commit:

- [Makefile](Makefile)
- [clang/include/clang/AST/ASTContext.h](clang/include/clang/AST/ASTContext.h)
- [clang/include/clang/Basic/TargetInfo.h](clang/include/clang/Basic/TargetInfo.h)
- [clang/lib/Basic/Targets/PPC.h](clang/lib/Basic/Targets/PPC.h)
- [clang/lib/Driver/ToolChains/Arch/PPC.h](clang/lib/Driver/ToolChains/Arch/PPC.h)
- [compiler-rt/lib/builtins/CMakeLists.txt](compiler-rt/lib/builtins/CMakeLists.txt)
- [compiler-rt/lib/builtins/clear_cache.c](compiler-rt/lib/builtins/clear_cache.c)
- [compiler-rt/lib/builtins/ppc/restgpr.S](compiler-rt/lib/builtins/ppc/restgpr.S)
- `e200_references` (gitlink)
- [llvm/include/llvm/BinaryFormat/ELF.h](llvm/include/llvm/BinaryFormat/ELF.h)
- [llvm/include/llvm/TargetParser/PPCTargetParser.def](llvm/include/llvm/TargetParser/PPCTargetParser.def)
- [llvm/lib/ObjectYAML/ELFYAML.cpp](llvm/lib/ObjectYAML/ELFYAML.cpp)
- [plans/double-reference/files/llvm__lib__Target__PowerPC__PPCInstrFormats.td.md](plans/double-reference/files/llvm__lib__Target__PowerPC__PPCInstrFormats.td.md)

Do not run [plans/tools/_redo_blame_pdf.py](plans/tools/_redo_blame_pdf.py). It rewrites history.

## Upstream, then push

`upstream` exists. Before the first commit: `git fetch upstream && git fetch origin`, detect `refs/remotes/upstream/HEAD`, merge that branch once. Local `upstream/main` is 9 commits past merge-base `a008915c99be`; this branch is 3289 commits past that base. If the merge conflicts, stop and report. Do not commit through a conflict.

After the series, `git push` to the existing `origin/powerpc-unknown-eabi` tracking branch. That push also publishes the 1829 commits already ahead of origin.

## Ignore build products

[llvm/utils/mpc5748g/multicore/Makefile](llvm/utils/mpc5748g/multicore/Makefile) sets `OUT ?= $(HERE)/out`. [llvm/utils/mpc5744p/.gitignore](llvm/utils/mpc5744p/.gitignore) and [llvm/utils/spc58nh92/.gitignore](llvm/utils/spc58nh92/.gitignore) each contain only `out/`.

Add [llvm/utils/mpc5748g/multicore/.gitignore](llvm/utils/mpc5748g/multicore/.gitignore) with the same `out/` line. That covers the 22 untracked `.o`, `.elf`, and `.srec` files under `llvm/utils/mpc5748g/multicore/out/`. They stay on disk and drop out of `git status`. One commit, `Requirements: - None`.

## One file, one commit

Header comments on the four tests say `PendingVerifies` or `PendingImplements`. In the same commit as each test file, change those lines to `Verifies:` with one UID per line, so the comment matches the `Requirements:` section. Behavior of the tests stays as written. The generator's template strings change only in the generator's own commit.

Order:

1. Save this plan to [plans/commit-untracked-recovered-work.md](plans/commit-untracked-recovered-work.md) and commit that file alone. `Requirements: - None`.
2. `llvm/utils/mpc5748g/multicore/.gitignore` — ignore the multicore `out/` directory.
3. [plans/lsp-encodings.tsv](plans/lsp-encodings.tsv) — checked-in LSPAPURM Rev. 3 inventory (mnemonic, form, primary opcode 4, XO, operands, base encoding). `Requirements: - None`.
4. [plans/tools/extract_lsp_encodings.py](plans/tools/extract_lsp_encodings.py) — `pdftotext -layout` extract of LSPAPURM Tables 15 and 1.6.7 into that TSV. `Requirements: - None`.
5. [plans/tools/gen_lsp_intrinsics.py](plans/tools/gen_lsp_intrinsics.py) — emit the `IntrinsicsPowerPC.td` and `BuiltinsPPC.def` LSP blocks from the TSV. `Requirements: - None`.
6. [plans/tools/gen_lsp_mc_tests.py](plans/tools/gen_lsp_mc_tests.py) — emit the two MC tests from the TSV. Update its header strings to `Verifies: STD116` and `Verifies: SRS239`. `Requirements: - None`.
7. [llvm/test/MC/PowerPC/lsp-encoding.s](llvm/test/MC/PowerPC/lsp-encoding.s) — assemble and disassemble every LSP mnemonic on `e200z425Bn3`, `e200z4251n3`, and `e200z425n3`. `Verifies STD116` and `Verifies SRS239`.
8. [llvm/test/MC/PowerPC/lsp-invalid.s](llvm/test/MC/PowerPC/lsp-invalid.s) — reject those mnemonics on `e200z710n3` and `e200z4204n3`. Same two UIDs.
9. [clang/test/CodeGen/PowerPC/lsp-builtins.c](clang/test/CodeGen/PowerPC/lsp-builtins.c) — `__builtin_lsp_*` lowers to `llvm.ppc.lsp.*` on the two LSP CPUs and is rejected on `e200z710n3`. `Verifies STD117` and `Verifies SRS240`.
10. [llvm/test/CodeGen/PowerPC/lsp-isel.ll](llvm/test/CodeGen/PowerPC/lsp-isel.ll) — those intrinsics select to `zaddwgui`, `zvaddw`, and `zldd`. Same two UIDs.
11. [plans/core_annotate_plan.md](plans/core_annotate_plan.md) — comment-style amendment: PDF path and page in the source comment, same path and page in the commit, part numbers under `e200_references/cores/`. `Requirements: - None`.
12. [plans/tools/_redo_blame_pdf.py](plans/tools/_redo_blame_pdf.py) — rewrite documentation commits so `git blame` shows the PDF path and page. Commit the script only. `Requirements: - None`.
13. Six double-reference session notes, each its own commit, `Requirements: - None`. Each note records the unit inventory, the pages read from `e200_references` at `7855265b0cd8`, the progress cursor (no header committed yet), and discrepancy candidates:
    - [plans/double-reference/files/clang__lib__CodeGen__CodeGenModule.cpp.md](plans/double-reference/files/clang__lib__CodeGen__CodeGenModule.cpp.md) — 255 units; existing `SRS083` and `IRS005` links.
    - [plans/double-reference/files/clang__lib__Driver__ToolChains__Clang.cpp.md](plans/double-reference/files/clang__lib__Driver__ToolChains__Clang.cpp.md) — 91 units; existing `IRS005`, `SRS107`, `SRS084`, `SRS150` links.
    - [plans/double-reference/files/clang__lib__Driver__ToolChains__CommonArgs.cpp.md](plans/double-reference/files/clang__lib__Driver__ToolChains__CommonArgs.cpp.md) — 105 units; existing `IRS036` link. Resume at `parseOffloadJobs`.
    - [plans/double-reference/files/llvm__lib__MC__MCParser__ELFAsmParser.cpp.md](plans/double-reference/files/llvm__lib__MC__MCParser__ELFAsmParser.cpp.md) — 25 units; existing `IRS017` link.
    - [plans/double-reference/files/llvm__lib__Target__PowerPC__Disassembler__PPCDisassembler.cpp.md](plans/double-reference/files/llvm__lib__Target__PowerPC__Disassembler__PPCDisassembler.cpp.md) — 55 units; generated disassembler tables left as a gap.
    - [plans/double-reference/files/llvm__lib__Target__PowerPC__MCTargetDesc__PPCAsmBackend.cpp.md](plans/double-reference/files/llvm__lib__Target__PowerPC__MCTargetDesc__PPCAsmBackend.cpp.md) — 5 units; existing `SRS038` and `SRS040` links.

Statements copied into the test commits, one line each:

- STD116: The test shall assemble and disassemble every LSP mnemonic from the checked-in LSPAPURM inventory on e200z425Bn3, e200z4251n3 and e200z425n3, and shall reject those mnemonics on a non-LSP processor such as e200z710n3.
- SRS239: The software shall encode and decode every LSP mnemonic published in LSPAPURM Rev. 3 Tables 15 and 1.6.7 under a dedicated DecoderNamespace LSP when FeatureLSP is enabled.
- STD117: The test shall compile `__builtin_lsp_*` calls under `-mcpu=e200z425Bn3` and `e200z4251n3`, shall confirm they lower to `llvm.ppc.lsp.*` and select to the corresponding LSP opcodes, and shall confirm that a non-LSP `-mcpu` rejects those builtins.
- SRS240: The software shall provide an `llvm.ppc.lsp.*` intrinsic and a matching `__builtin_lsp_*` Clang builtin for every LSP mnemonic in the LSPAPURM inventory used by this tree, with one-to-one instruction selection when FeatureLSP is enabled.

Tests are not run. Each test commit says the file was read and `llvm-lit` was not run. The four test files do not implement production behavior; the `Requirements:` role is `Verifies` only.
