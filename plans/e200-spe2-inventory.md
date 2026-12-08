# SPE2 mnemonic and encoding inventory

Authority: `e200_references/` only.

## Sources

| Document | Path | What it establishes |
|---|---|---|
| SPE2PIM Rev. 1.0-2 | `e200_references/instructions/Enhanced SPE and Embedded Floating-Point Version 2 APU Programming Interface Manual [SPE2PIM].pdf` | Mnemonics / intrinsics; **no opcode bits** |
| SPEPEM Rev. 0 | `e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf` | SPE 1.x opcode layouts (not the full SPE2 set) |
| e200z760RM Rev. 2 | `e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf` | SPE 2.1 availability, RTL, timing; EFPU2 opcode tables in ch. 5 |

## Status

- `PPCInstrSPE2.td` remains the assembler definition of SPE2 encodings.
- SPE2PIM mnemonic census (prior work): 762 SPE2 + 170 SPE 1.1 names covered; `evrnd` is a parse-only alias of `evrndw` (SPE2PIM p. 3-743).
- **Encoding verification:** SPE2 bit patterns are **not** marked Verified. SPEPEM covers SPE, not the SPE2-only XO space. e200z760RM prints EFPU2 opcodes and SPE timing-by-opcode lists; a full SPE2 opcode bit census against that manual is still outstanding.
- Negative tests: VLE-only cores (`e200z0h`, `e200z4204n3`, `e200z210n3`) reject SPE2 mnemonics.
- Positive smoke: `llvm/test/MC/PowerPC/e200z760-spe2-evrnd.s`.

## What this does not claim

No SPE2 encoding is claimed checked against a complete published opcode map for every SPE2 mnemonic. Do not treat successful assembly as architectural proof of the bit pattern.
