# MPC5777M production silicon scope reduction

## Decisions locked

- Among the **5777 family only**: support **MPC5777M rev 2.0** and **MPC5777C**; leave every other chip/core alone.
- Authority for `e200z710n3` is `e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf` **Chapter 15** (plus ch.13 overview / AN4802 for rev distinction). No standalone e200z710 core RM is expected or required.
- `-mcpu=e200z425Bn3` is **selectable** with FeatureLSP (LSPAPURM Rev. 3); see `plans/lsp-encodings-unblock.md`.
- No invented MPC5777M errata workarounds (no M errata PDF); C keeps existing CRM + 2N45H/3N45H.
- StrictDoc gets **new immutable UIDs** (SSS075+, SRS232+, STD111+) stating preproduction out of scope and production M/C targets.
- Cite `e200_references/` in new code/comments; do not treat missing z710 core RM as a blocker.

## Target matrix (5777 only)

| Name | Behavior |
|---|---|
| `-mcpu=e200z710n3` | **Supported** (Main0/Main1 identical ISA) |
| `-mcpu=e200z425Bn3` | **Supported** (VLE + scalar EFPU2 + LSP; `NoSchedModel`) |
| `-mcpu=e200z720n3` | **Unsupported** — preproduction rev 1.0 |
| `-mcpu=e200z709` / `e200z719` | **Unsupported** — lockstep checkers |
| `-mcpu=mpc5777m` | **Hard error** — heterogeneous |
| `-mcpu=mpc5777` | **Hard error** — C vs M ambiguous |
| `-mcpu=mpc5777c` / `e200z759n3` | **Unchanged** |

## TODOs

- [x] Save plan to `plans/mpc5777m-production-rev2-scope.md`
- [x] Add StrictDoc SSS/SRS/STD successors
- [x] Unstub e200z710n3 (ProcessorModel, schedule, wiring)
- [x] Retarget diagnostics
- [x] Update/add lit tests
- [x] Update README + capability docs
