# Unblock LSP via LSPAPURM encodings

## Decisions locked

- CPUs: enable LSP on `e200z425Bn3`, `e200z4251n3`, and `e200z425n3`
- Depth: full MC + LLVM IR intrinsics + 1:1 selection + Clang builtins for the whole set
- Bn3 schedule: `NoSchedModel` (do not reuse `PPCE200Z4Model`)
- Decoder: dedicated `DecoderNamespace = "LSP"` / `DecoderTableLSP32`
- Registers: reuse GPR / existing SPE-style pair machinery; add only missing pair constraints
- Inventory: parse `e200_references/instructions/LSPAPURM.pdf` Tables 15 + load/store into a checked-in TSV, then generate TableGen/intrinsics
- State: model SPEFSCR + SPV side effects enough for correct CodeGen/clobbers
- Tests: generator self-check + lit round-trip of every LSP mnemonic on the three CPUs; negatives on non-LSP CPUs
- C surface: `__builtin_lsp_*` via `ClangBuiltin` on generated intrinsics (same shape as SPE `__builtin_spe_*` in [`IntrinsicsPowerPC.td`](llvm/include/llvm/IR/IntrinsicsPowerPC.td))

Authority: **LSPAPURM Rev. 3 (12/2012)** at [`e200_references/instructions/LSPAPURM.pdf`](e200_references/instructions/LSPAPURM.pdf). Primary opcode 4; overlaps SPE/AltiVec (manual Table 14). Bn3 core features still from MPC5777MRM Rev. 4.3 ch. 14 (VLE + scalar EFPU2 + LSP).

## Requirements succession (immutable UIDs)

Leave [`SSS054`](reqs/sss/SSS001.sdoc) / [`SSS076`](reqs/sss/SSS001.sdoc) / [`SRS234`](reqs/srs/SRS001.sdoc) / [`STD113`](reqs/std/STD001.sdoc) unchanged. Add successors (next free: SSS078+, SRS236+, STD115+, IRS061+ as needed):

- **SSS078**: cite LSPAPURM Rev. 3 as the published LSP encoding authority; authorize assemble/disassemble/generate of LSP for cores whose device manuals list LSP
- **SSS079**: `e200z425Bn3` SHALL be a selectable production I/O target (parent SSS076); features VLE + scalar EFPU2 + LSP; `NoSchedModel` until a latency table is cited
- **SRS236+**: enable `FeatureLSP` on the three CPUs; remove Bn3 from the ambiguous/stub reject path; update `mpc5777m` note that named Bn3 is now selectable
- **STD115+**: driver accepts Bn3; MC round-trips every LSP mnemonic; non-LSP CPUs reject LSP; builtins lower to LSP opcodes under `-mcpu` with LSP

## Architecture

```mermaid
flowchart TD
  pdf[LSPAPURM.pdf Tables 15 and LS]
  tsv[plans/lsp-encodings.tsv]
  genTd[gen_lsp_td.py]
  genIntr[gen_lsp_intrinsics.py]
  td[PPCInstrLSP.td]
  intr[IntrinsicsPowerPC.td LSP block]
  feat[FeatureLSP in PPCFeatures.td]
  cpu[ProcessorModels + TargetParser]
  dis[DecoderTableLSP32]
  tests[MC and Clang lit]
  pdf --> tsv
  tsv --> genTd --> td
  tsv --> genIntr --> intr
  feat --> cpu
  td --> dis
  td --> tests
  intr --> tests
```

## Implementation steps

### 1. Plan + inventory tooling

- Save this plan as [`plans/lsp-encodings-unblock.md`](plans/lsp-encodings-unblock.md)
- Add `plans/tools/extract_lsp_encodings.py` (pdftotext/layout parse of Tables 15 + 1.6.7) writing `plans/lsp-encodings.tsv` (mnemonic, form, bitfields/XO, operands, ACC/SPEFSCR flags)
- Add `plans/tools/gen_lsp_td.py` and `plans/tools/gen_lsp_intrinsics.py` (mirror the SPE generated-block convention already marked in IntrinsicsPowerPC.td)
- Generator self-check: row count, unique mnemonics, reserved slots excluded, bitfield consistency

### 2. Target features and CPU wiring

- [`PPCFeatures.td`](llvm/lib/Target/PowerPC/PPCFeatures.td): `FeatureLSP` (`lsp`), `HasLSP` predicate + `AssemblerPredicate`
- [`PPCProcessors.td`](llvm/lib/Target/PowerPC/PPCProcessors.td):
  - `e200z4251n3` / `e200z425n3`: add `FeatureLSP`; rewrite comments that say encodings unpublished
  - New `ProcessorModel<"e200z425Bn3", NoSchedModel, [DirectiveE200, FeatureVLE, FeatureEFPU2, FeatureOnlyScalarEFP, FeatureLSP, ...]>` citing MPC5777MRM ch. 14 + LSPAPURM
- [`PPCTargetParser.def`](llvm/lib/TargetParser/PPCTargetParser.def) / related: register `e200z425Bn3`
- [`PPCTargetParser.cpp`](llvm/lib/TargetParser/PPCTargetParser.cpp): **remove** `e200z425Bn3` / `e200z425bn3` from `ambiguousE200CPU`; adjust `mpc5777m` note text (Bn3 no longer “stubbed for unpublished LSP”)
- Gate `mfspefscr`/`mtspefscr` aliases with `HasSPE` **or** `HasLSP` (SPR 512 already exists)

### 3. MC: `PPCInstrLSP.td` + disassembler

- New [`PPCInstrLSP.td`](llvm/lib/Target/PowerPC/PPCInstrLSP.td) included from [`PPCInstrInfo.td`](llvm/lib/Target/PowerPC/PPCInstrInfo.td) (do not dump into SPE.td)
- Form classes from LSPAPURM; `DecoderNamespace = "LSP"`; `Predicates = [HasLSP]`
- Reuse `gprc` / existing pair operand patterns; extend [`PPCOperands.td`](llvm/lib/Target/PowerPC/PPCOperands.td) / emitter / decoder **only** where LSP displacements or pair encodings need custom hooks
- [`PPCDisassembler.cpp`](llvm/lib/Target/PowerPC/Disassembler/PPCDisassembler.cpp): if `FeatureLSP`, try `DecoderTableLSP32` first for opcode 4; on miss **Fail** (no AltiVec/SPE fallthrough), matching SPE’s collision policy
- AsmParser: rely on `AssemblerPredicate`; add hard mnemonic rejects only if needed for clarity on non-LSP CPUs

### 4. Intrinsics, builtins, selection, SPEFSCR

- Generate `int_ppc_lsp_*` with `ClangBuiltin<"__builtin_lsp_*">` in IntrinsicsPowerPC.td (BEGIN/END markers)
- 1:1 `Pat<>` / intrinsic patterns so every LSP intrinsic selects to its MI (this is the “whole set” selection bar)
- Mark ops that read/write SPEFSCR or raise SPV with correct `mayLoad`/`mayStore`/side-effect / clobber semantics per LSPAPURM §1.3.3–1.3.4 and per-instruction notes in the TSV
- Opportunistic IR patterns (plain add/sub etc.) only where types map cleanly; do not invent auto-vectorization beyond documented forms

### 5. Tests and docs

- Update [`clang/test/Driver/ppc-e200-ambiguous.c`](clang/test/Driver/ppc-e200-ambiguous.c): Bn3 **accepted**; other SRS234 rejects unchanged
- New MC lit: `llvm/test/MC/PowerPC/lsp-*.s` covering **every** mnemonic encode+disasm on each of the three CPUs; `lsp-*-invalid.s` on e.g. `e200z710n3` / SPE-only CPUs
- CodeGen/Clang builtin lit proving `__builtin_lsp_*` → expected opcodes under `-mcpu=e200z425Bn3` (and spot checks on the other two)
- Update [`README.md`](README.md) Logical TODO, [`plans/e200-capability-matrix.md`](plans/e200-capability-matrix.md), [`plans/e200-final-implementation-report.md`](plans/e200-final-implementation-report.md), [`plans/mpc5777m-production-rev2-scope.md`](plans/mpc5777m-production-rev2-scope.md), traceability TSV

## Out of scope

- Enabling LSP on `e200z4256n3` or other cores not named here
- Inventing Bn3 pipeline latencies / reusing `PPCE200Z4Model`
- Selecting `mpc5777m` as a heterogeneous `-mcpu`
- Claiming SPE/AltiVec decode on LSP-only CPUs

## TODOs

- [x] Save plan to `plans/lsp-encodings-unblock.md` and commit per project plan rules
- [ ] Add SSS078+/SRS236+/STD115+ citing LSPAPURM; leave SSS054/SSS076/SRS234/STD113 immutable
- [ ] Build extract_lsp_encodings.py and checked-in plans/lsp-encodings.tsv from LSPAPURM Tables 15 + load/store
- [ ] Add FeatureLSP; enable on three CPUs; add e200z425Bn3 ProcessorModel (NoSchedModel); remove ambiguous stub
- [ ] Generate PPCInstrLSP.td + DecoderTableLSP32 wiring and pair/operand hooks as needed
- [ ] Generate int_ppc_lsp_* / __builtin_lsp_* and 1:1 selection; SPEFSCR/SPV side effects
- [ ] Full MC round-trip lit for every mnemonic; driver/builtin/negative tests
- [ ] Update README, capability matrix, MPC5777M scope plan, and traceability index
