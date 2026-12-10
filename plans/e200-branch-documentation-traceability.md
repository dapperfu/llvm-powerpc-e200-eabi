# e200 branch documentation and traceability

## Decisions

- Replace `Implements:` and `Verifies:` with the new comment block. Update `reqs/trace_check.py` so `[Req: UID]` counts as Implements in production, scripts, and CMake, and as Verifies under test trees. Keep recognizing the old tokens so files this pass does not edit still count.
- A `[Reference:]` line requires a verified PDF page plus a section, table, or figure. Add a line range only when the text layer has stable lines. Omit `[Reference:]` when the page cannot be verified.
- Comment every added or modified function, class, struct, enum, and TableGen `def`, `defm`, `class`, and `multiclass`. Inside an upstream function, comment the e200 block.
- Cite only UIDs that exist at HEAD: SSS001–SSS079, SRS001–SRS240, IRS001–IRS060, STD001–STD117, STP001–STP025. Behavior that matches only a staged UID (SSS080+, SRS241+, IRS061+, STD118+, STP026+) is a finding, with no comment UID.
- Edit hand-written sources, tests, scripts, and CMake only. Leave the result uncommitted. Do not edit the staged requirements baseline, generated HTML, PDFs, fonts, `Makefile`, the `e200_references` gitlink, or `third-party/e200_ewl2`.

This pass records traceability evidence. It does not claim ISO 26262 compliance or compiler-tool qualification.

## Fixed baseline

Record these in `reqs/trace/documentation-findings.md` and do not recompute them after later fetches:

- Branch: `powerpc-unknown-eabi`
- HEAD: `2a78d2e1c4a985a9ca8d533f09c6a4740fd9e50a`
- Upstream ref surveyed: `upstream/main` at `b1d50a9df6df42c3923cdcd711fb394a2b3f3389`
- Merge base: `53764bb41498a56c9c4f7fd49c1f22bb2a5544dc`
- Diff against that merge base: 641 files (516 added, 125 modified)

`reqs/trace_check.py` keeps its own pinned baseline, `369509affcce99a137dd0f966b3e2d5cf0e6db12`. Do not retarget it.

The staged working tree (new `*002` / `*003` requirements, generated HTML, and trace TSV updates) and the unstaged root `Makefile` stay untouched.

## Comment form

Place the block immediately above the unit. Keep existing `///` Doxygen text, and put the new lines after it. Remove the old `Implements:` or `Verifies:` line once its UID is carried by `[Req:]`.

```cpp
// Decodes the VLE halfword add immediate for the selected e200 processor.
// [Req: SRS027]
// [Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, p. 87, section 3.4]
```

- One sentence, LLVM and Power Architecture terminology, `//` in C, C++, and TableGen.
- One `[Req:]` line per HEAD UID that this unit implements. Tests keep both the SRS or IRS UID and the STD UID when both are already linked.
- One `[Reference:]` line per verified manual. Paths are repository-relative under `e200_references/` and may exceed 80 columns. Do not cite the older `reference/` tree.
- No placeholder, no parent SSS UID added only because a parent exists, and no staged UID.
- Native comment characters elsewhere: `#` for Python, CMake, shell, YAML, and PowerPC assembly and disassembler tests; `;` for LLVM IR, MIR, and `.def`; `/* */` for linker scripts.
- Do not run clang-format on a whole file. A format pass would rewrite unmodified upstream lines in the 125 modified files.

A new `[Req:]` uses a HEAD UID the unit actually implements. Rewrites keep the UID the old `Implements:` or `Verifies:` line already named. When that UID is absent from the file's working-tree row in `reqs/trace/file_register.tsv`, still write the comment and record a register mismatch. Do not edit the register; it is part of the staged baseline.

## Checker change

In `reqs/trace_check.py`:

- Recognize `\[Req:\s*((?:SSS|SRS|IRS|STD)\d+)\]` in addition to `Implements:` and `Verifies:`.
- For `[Req:]`, assign Verifies when the path is under `llvm/test/`, `clang/test/`, `lld/test/`, `lldb/test/`, `compiler-rt/test/`, `mlir/test/`, `bolt/test/`, or `flang/test/`. Assign Implements for every other path.
- Leave keyword roles unchanged for the old tokens.
- Update the module docstring. Migrate the file's own `# Verifies: SRS177` and `# Verifies: SRS172` lines to the new form after both patterns match.

## Per-file procedure

- Added file: every function, class, struct, enum, and TableGen definition.
- Modified file: only units whose bodies intersect the merge-base diff. Unchanged upstream definitions in the same file stay as they are.
- Tests: replace the file or region `Verifies:` block. Do not comment every `CHECK` line. Split regions when one file verifies different UIDs.
- Non-comment lines, encodings, predicates, and test expectations stay byte-for-byte identical.
- After each file, confirm the diff is comment-only.

## Scope and order

355 of the 641 diff files are in scope. Added TableGen definitions number about 1171. `llvm/lib/Target/PowerPC/PPCInstrSPE2.td` has 796 and `llvm/lib/Target/PowerPC/PPCInstrVLE.td` has 227.

1. Write the approved plan to `plans/e200-branch-documentation-traceability.md` and open the findings file with the baseline, the preserved working-tree paths, and the exclusion list.
2. Update the checker.
3. Added PowerPC TableGen: `PPCInstrSPE2.td`, `PPCInstrVLE.td`, `PPCInstrLSP.td`, `PPCInstrE200.td`, then the `PPCScheduleE200*.td` files. `PPCInstrSPE2.td` says it was generated by `plans/tools/gen_spe2_td.py`, and that script is not in the tree. Insert comment lines by hand and record the missing generator. `PPCInstrLSP.td` is generated by `plans/tools/gen_lsp_td.py`. Update that generator's emitted comments, regenerate to a temporary file, and replace the `.td` only when every non-comment line matches. Otherwise keep the hand-inserted comments and record the generator drift. Do not strip the existing `File:` suffixes in this pass.
4. Modified TableGen, comments only on changed definitions: `PPCProcessors.td`, `PPCRegisterInfo.td`, `PPCInstrSPE.td`, `PPCInstrInfo.td`, `PPCFeatures.td`, operand and schedule files, `Options.td`, and `IntrinsicsPowerPC.td`.
5. C and C++ in `llvm/lib/Target/PowerPC`, `llvm/lib/TargetParser`, `llvm/lib/MC`, `llvm/lib/ObjectYAML`, Clang includes and libs, `lld/ELF`, `lldb/tools/driver`, and `compiler-rt/lib/builtins`.
6. Tests: `llvm/test`, `clang/test`, `lld/test`, using `#` or `;` as the file type requires.
7. Python, shell, YAML, linker scripts, `.def`, and `CMakeLists.txt` files in the diff.

## Findings file

`reqs/trace/documentation-findings.md` collects:

- The baseline and the excluded paths.
- Instruction or behavior defects, left unfixed.
- Units with no verified page.
- Units whose matching requirement exists only in the staged documents.
- Register mismatches where a comment UID is missing from the working-tree register row.
- The missing SPE2 generator, and any LSP regeneration that is not comment-stable.

## Checks

- Comment-only diff against `2a78d2e1c4a9` for every edited source file.
- `trace_check.py` still runs. Expect the existing open-requirement report to remain. New register mismatches are listed in the findings file.
- `git status` still shows the pre-existing staged baseline and the unstaged Makefile, plus the unstaged documentation edits. No commit and no push.
