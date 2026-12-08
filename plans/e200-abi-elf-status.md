# e200 ABI and ELF/LLD status

Authority: `e200_references/abi/`.

## ABI

| Topic | Status | Notes |
|---|---|---|
| PPCEABI / Power Arch 32-bit Embedded supplement | Partial | In-tree; soft/hard float follows CPU features |
| SPE / 64-bit GPR calling convention | Partial | SPE GPRs; tests in CodeGen `e200-spe-float.ll` |
| EFPU2 scalar in GPRs | Partial | `e200-efpu2.ll`; no classic FPR substitution on EFPU cores |
| SDA / SDA2 | Partial | Relocations present; full small-data codegen varies |
| Interrupt / exception ABI | Partial | Not fully audited this pass |

## ELF / LLD (`lld/ELF/Arch/PPC.cpp`)

| Family | Status |
|---|---|
| `R_PPC_EMB_SDA21`, `SDA2REL`, `RELSDA` | Implemented |
| `R_PPC_EMB_NADDR*`, `RELSEC16`, `RELST_*` | Implemented |
| `R_PPC_EMB_SPE_*` (201–215) | Implemented; `lld/test/ELF/ppc32-emb-spe.s` |
| `R_PPC_VLE_*` (LO/HI/HA/REL/SDA) | Implemented with VLEPIM citations |
| `R_PPC_EMB_SDAI16`, `SDA2I16`, `MRKREF`, `BIT_FLD` | Explicitly unsupported |

## Verification this pass

Focused lit: `lld/test/ELF/ppc32-emb-spe.s` passed; CodeGen `e200-efpu2.ll` and `e200-spe-float.ll` passed.
