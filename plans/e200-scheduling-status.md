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
| `e200z4204n3` / `e200z210n3` | `NoSchedModel` | AN4802 / chip RM | Issue width known; no cycle table applied |
| `e200z759n3` | `NoSchedModel` | e200z759n3CRM | Pipeline chapter not modeled |
| `e200z1` / `e200z3` / `e200z446n3` / `e200z425n3` | `NoSchedModel` | respective RMs | No model attached yet |

Do not reuse `PPCE200Z4Model` for other z4 derivatives without documented equivalence.
