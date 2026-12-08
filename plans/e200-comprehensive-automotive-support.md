# Comprehensive LLVM e200 Automotive Support (Full Audit)

## TODOs

- [ ] Save this plan to `plans/e200-comprehensive-automotive-support.md`
- [ ] Phase 0: full topology matrix for all 17 chips from `e200_references`; blockers; dedup inventory; lit baseline
- [ ] Rewrite `plans/e200-capability-matrix.md` from Phase 0; migrate citations off removed `reference/`
- [ ] Phase 1: exact ProcessorModels, aliases, ambiguity diagnostics, positive/negative tests; remove duplicates
- [ ] Phase 2: Book E + VLE completeness, predicates, MC encode/decode tests
- [ ] Phase 3: SPE/SPE2 from SPEPEM/core RMs; block unverified SPE2 opcodes
- [ ] Phase 4: EFPU/EFPU2 lowering and ABI; no classic FPR substitution
- [ ] Phase 5: per-CPU scheduling models only where manuals publish timing
- [ ] Phase 6: embedded ABI validation and tests
- [ ] Phase 7: ELF flags/fixups and LLD relocations with tests
- [ ] Phase 8: close 17-chip support/alias/reject matrix
- [ ] Phase 9: reference comments, traceability index, regression audit, remaining blockers

## Decisions locked

- **Audit:** Full Phase 0 re-audit of all 17 chips; treat prior Partial work as provisional; remove duplicate/non-idiomatic code; keep only what manuals still justify.
- **Done bar:** Phases 0–9 as far as `e200_references/` allows; `Partial` + explicit blockers OK; no fabricated architecture.
- **Authority:** [`e200_references/`](../e200_references/) submodule only (replaces removed `reference/`). Update citations and matrices to those paths.
- **Smoke / QEMU / UART / CAN / GPIO:** Out of scope for this execution (brainstorm only). Focus on LLVM chip/core architecture.
- **No parallel backends.** Extend existing PowerPC/Clang/MC/LLD only.
- **StrictDoc:** `reqs/*.sdoc` already exist. Do not invent UIDs. Commits that do not touch requirements use `Requirements: None`. Cite existing UIDs only when a change truly Implements/Verifies them.

## Current baseline (provisional)

Existing exact CPUs in `llvm/lib/Target/PowerPC/PPCProcessors.td`: `e200z0`, `e200z0h`, `e200z1`, `e200z3`, `e200z446n3`, `e200z448n3`, `e200z4251n3`, `e200z425n3`, `e200z4256n3`, `e200z4204n3`, `e200z210n3`, `e200z759n3`, `e200z760`, `e200z6`, `e200z6vle`.

Ambiguity table in `llvm/lib/TargetParser/PPCTargetParser.cpp`: `e200z4`, `e200z7`, `e200z759`, `mpc5777`, `mpc5777m`.

Prior status: `plans/e200-capability-matrix.md` (stale vs new submodule). Living status will be rewritten from Phase 0.

## Authoritative docs

Use `e200_references/README.md`. All 17 target chip RMs are present, including previously missing:

- MPC5604P, MPC5534, MPC5565, MPC5644A, MPC5674F, MPC5676R, MPC5746C, MPC5748G, MPC5777M
- Cores: e200z0/z1/z3/z4/z6/z759/z760 + AN4802
- ISA: VLEPEM, VLEPIM, SPEPEM, SPE2PIM, EREF, Book E, Power ISA

Phase 0 must still extract **exact CPU implementation names** from each chip RM (not family labels).

## Architecture of work

```text
e200_references
    -> Phase 0 topology matrix
    -> Exact ProcessorModel defs
    -> BookE / VLE / SPE / SPE2 / EFPU
    -> Per-CPU SchedMachineModel
    -> EABI CodeGen
    -> MC fixups and LLD relocs
```

Canonical path: chip alias (only if unambiguous) → exact `ProcessorModel` → intrinsic feature set. **No** chip-level instruction masking of a generic e200 superset.

## Phase 0 — Repository and reference audit

1. Save this plan under `plans/e200-comprehensive-automotive-support.md`.
2. Inventory `e200_references/{chips,cores,instructions,abi}` vs existing LLVM e200 code and tests.
3. For each of the 17 chips, extract from the chip RM + core RMs:
   - Exact CPU designation(s), physical/independent/lockstep/HSM roles
   - Classic / VLE / SPE / SPE2 / EFPU / EFPU2
   - Whether `-mcpu=<chip>` alias is permitted
4. Produce matrices (update capability matrix; retire stale final-report claims).
5. Dedup inventory: list duplicate sched models, overlapping instruction defs, stale `reference/` citation paths, redundant aliases.
6. Establish focused lit baseline from `build-e200` for e200 MC/CodeGen/Clang driver tests.

**Deliverable:** validated topology matrix + blocker list + dedup list.

## Phase 1 — CPU architecture definitions

- One `ProcessorModel` per exact documented CPU; feature composition explicit in TableGen.
- Permit chip aliases only when one programmable ISA; reject heterogeneous chips with diagnostics listing exact CPUs.
- Re-audit existing aliases against submodule RMs; add newly unlocked chips only after exact CPU is known.
- Fix citation paths `reference/...` → `e200_references/...`.
- Positive + negative Clang/MC tests for every alias and every ambiguous name.

## Phases 2–4 — ISA (Book E, VLE, SPE/SPE2, EFPU/EFPU2)

- Completeness against core + ISA manuals; predicates so unsupported encodings hard-fail per CPU.
- SPE2 encodings from SPEPEM / core RMs (SPE2PIM alone is insufficient for opcodes).
- No classic FPR FP substitution for EFPU/EFPU2.

## Phase 5 — Scheduling

- Distinct `SchedMachineModel` only when the core RM publishes timing/resources.
- Do not invent latencies; do not reuse another e200 model without documented equivalence.

## Phases 6–7 — ABI and ELF/LLD

- Validate against `e200_references/abi/`.
- Relocations from ABI/ELF specs only; keep unsupported EMB forms explicitly unsupported.

## Phase 8 — Target coverage

- Close the 17-chip matrix: aliases, rejects, exact CPUs for newly documented parts.
- Remove any remaining chip-masking patterns.

## Phase 9 — Traceability and regression

- Source-level reference comments; traceability index; focused e200 lit suites green; remaining blockers.

## Explicitly deferred

- QEMU machines, SIL, UART/CAN/GPIO smoke apps, combined flash images, hardware execution.
- Multicore image merge inside LLVM.
- Expanding StrictDoc taxa unless a change truly completes an existing UID.

## Commit discipline (when execution is authorized)

- Atomic commits per `.cursor/rules/git/` and `CLAUDE.md` commit format (including `Requirements:` because `.sdoc` exists).
- Sync upstream before commits; push when `origin` exists.
- One logical change per commit.
