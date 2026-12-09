# e200 scheduling model status

Authority: `e200_references/`. Latencies are never invented.

| Exact CPU | SchedMachineModel | Manual timing source | Limitation |
|---|---|---|---|
| `e200z0` / `e200z0h` | `PPCE200Z0Model` | e200z0CORERM ch. 4 | Shared model; z0h uses same cycle numbers |
| `e200z4251n3` | `PPCE200Z4Model` | MPC5744PRM Tables 15-2..15-6 | This core only |
| `e200z4256n3` | `PPCE200Z4256Model` | RM0452 | Issue width only; latencies not printed |
| `e200z448n3` | `PPCE200Z448Model` | RM0029 load-to-use | Partial resource model |
| `e200z6` / `e200z6vle` | `PPCE200Z6Model` | e200z6RM ch. 7 | Shared pipeline |
| `e200z760` | `PPCE200Z760Model` | e200z760RM tables 4-1..4-4, 6.3 | SPE2 timing tables present |
| `e200z4d` | `NoSchedModel` | RM0032 | No numeric latency table applied |
| `e200z4204n3` | `PPCE200Z4204Model` | AN4802 Table 3 Dual Issue | **EDUCATED GUESS:** IssueWidth=2 only; no latency table |
| `e200z210n3` | `PPCE200Z210Model` | AN4802 Table 3 Single Issue | **EDUCATED GUESS:** IssueWidth=1 only; no latency table |
| `e200z759n3` | `NoSchedModel` | e200z759n3CRM | **HARD STOP:** do not guess from z760 |
| `e200z4d` | `NoSchedModel` | RM0032 | **HARD STOP:** no usable latency table |
| `e200z1` / `e200z3` / `e200z446n3` / `e200z425n3` | `NoSchedModel` | respective RMs | **HARD STOP** until modeled |
| `e200z710n3` | `PPCE200Z710Model` | MPC5777MRM Rev 4.3 Tables 15-3 / 15-6; AN4802 Single Issue | Single-issue only; must not copy e200z720 dual-issue |
| `e200z720n3` | N/A | — | Preproduction rev 1.0; out of scope; no ProcessorModel |
| `e200z425Bn3` | `NoSchedModel` | LSPAPURM Rev. 3 (ISA); no Bn3 latency table | FeatureLSP enabled; schedule hard stop (do not reuse `PPCE200Z4Model`) |

Do not reuse `PPCE200Z4Model` for other z4 derivatives without documented equivalence.
Educated-guess models keep `CompleteModel = 0` and cite AN4802 in the `.td` file.
