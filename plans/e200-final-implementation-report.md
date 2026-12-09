# e200 automotive support — implementation report

Living status: `plans/e200-capability-matrix.md`.
Traceability: `plans/e200-traceability-index.tsv`.
Plan: `plans/e200-comprehensive-automotive-support.md`.

Authority: `e200_references/`. Hardware / QEMU smoke deferred.

## Silicon (17 targets)

| Silicon | Exact CPU(s) | Alias | Status |
|---|---|---|---|
| MPC5604P | e200z0h | mpc5604p | Partial |
| MPC5607B | e200z0h | mpc5607b | Partial |
| SPC560B50 | e200z0h | spc560b50 | Partial |
| MPC5748G | e200z4204n3, e200z210n3 | rejected | Partial |
| MPC5746C | e200z4204n3, e200z210n3 | rejected | Partial |
| MPC5534 | e200z3 | mpc5534 | Partial |
| MPC5644A | e200z448n3 | mpc5644a | Partial |
| SPC564A80 | e200z448n3 | spc564a80 | Partial |
| SPC58NH92 | e200z4256n3 | spc58nh92 | Partial |
| SPC56EL60 | e200z4d | spc56el60 | Partial |
| MPC5553 / MPC5554 | e200z6 | mpc5553 / mpc5554 | Partial |
| MPC5565 / MPC5566 | e200z6vle | mpc5565 / mpc5566 | Partial |
| MPC5674F / MPC5676R | e200z760 (chip: e200z7+SPE2) | mpc5674f / mpc5676r | Partial |
| MPC5777M rev 2.0 | e200z710n3 (×2); e200z425Bn3 with LSP (LSPAPURM) | rejected (`mpc5777m`) | Partial |

## This pass completed

- Phase 0 audit against `e200_references` for all 17 chips
- Phase 1 exact aliases, `e200z4d`, heterogeneous diagnostics
- Phase 2 MC positive/negative VLE/Book E smoke for new CPUs
- Phase 3 SPE2 inventory refresh + `evrnd` alias test (encodings remain unverified)
- Phase 4–7 status docs; existing EFPU/SPE/LLD tests re-run (pass)
- Phase 8 coverage matrix closed for alias policy
- Phase 9 traceability TSV + scheduling/ABI status docs

## Remaining blockers

- SPE2 full opcode bit census vs manuals
- Scheduling models where manuals omit latencies (`e200z425Bn3`, `e200z759n3`, `e200z4d`, …)
- `ppc-e200-baremetal.c` environment path mismatch
- QEMU / UART / CAN / GPIO smoke (deferred)

## LSP (this unblock)

- `FeatureLSP` on `e200z425Bn3` / `e200z4251n3` / `e200z425n3`; Bn3 no longer ambiguous-stubbed
- `PPCInstrLSP.td` + `DecoderTableLSP32` from LSPAPURM Rev. 3 (~677 mnemonics)
- `int_ppc_lsp_*` / `__builtin_lsp_*` + 1:1 selection; lit: `lsp-encoding.s`, `lsp-invalid.s`, `lsp-builtins.c`, `lsp-isel.ll`
- See `plans/lsp-encodings-unblock.md`

Preproduction MPC5777M rev 1.0 (`e200z720n3`, `e200z719`) is out of scope, not a documentation blocker. `e200z710n3` uses MPC5777MRM Rev 4.3 ch. 15 (no standalone core RM required).
