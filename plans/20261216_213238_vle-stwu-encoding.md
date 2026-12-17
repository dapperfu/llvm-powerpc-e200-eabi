# VLE stack update must encode as VLE

Stop `-mvle` from leaving Book E `stwu` in a VLE object. A stack update that does not fit `e_stwu`'s 8-bit displacement becomes one VLE store-with-update, and a Book E instruction the converter cannot encode fails the compilation. Every file under `e200_references/` is read before that expansion is committed.

## What is wrong

[`PPCVLEConversion::convertUpdateForm`](llvm/lib/Target/PowerPC/PPCVLEConversion.cpp) rewrites `stwu` to `e_stwu` only when the displacement fits in 8 signed bits. For `r1` and a wider displacement it returns false, and [`runOnMachineFunction`](llvm/lib/Target/PowerPC/PPCVLEConversion.cpp) only prints a debug line. The Book E word `94 21 xx xx` (primary opcode 37) stays in the function. On a VLE-only e200 that halfword is `se_stb`, and the next halfword takes IVOR6 with `ESR_PIL | ESR_VLEMI`.

A 16-byte frame already fits `e_stwu`. The assembler test locks the bytes:

```
# encoding: [0x18,0x21,0x06,0xf0]
e_stwu 1, -16(1)
```

[`frame.ll`](llvm/test/CodeGen/PowerPC/vle/frame.ll) already allocates a frame larger than 127 bytes with `e_li` plus `stwux`. [`vle-conversion.mir`](llvm/test/CodeGen/PowerPC/vle/vle-conversion.mir) still expects `$r1 = STWU $r1, -1040, $r1` to remain Book E. That is the hole.

Splitting `stwu r1, D(r1)` into `e_stw` plus `e_add16i` is not the fix. Between those two instructions `r1` does not point at the word that holds the previous stack pointer. The SVR4 EABI has no red zone, so that window is observable from an interrupt.

```mermaid
flowchart TD
  visit[Book E instruction in a VLE function]
  visit --> kept{VLE flag or encoding VLE keeps}
  kept -->|yes| leave[Leave the instruction]
  kept -->|no| conv[convert]
  conv -->|fits D8| estwu["e_stwu, bytes 18 21 06 f0 for -16"]
  conv -->|r1 and wider immediate| indexed["e_li into a dead GPR, then stwux"]
  conv -->|false| fail[Diagnostic error, compilation fails]
```

## Read every reference file first

Before editing the converter, run `pdftotext -layout` on every PDF under [`e200_references/`](e200_references) (the submodule listed in [`.gitmodules`](.gitmodules); the manifest is [`plans/double-reference/reference-manifest.tsv`](plans/double-reference/reference-manifest.tsv)). Search each text for `stwu`, `e_stwu`, `stwux`, `D8`, `back chain`, `VLEMI`, and primary opcode 37. Read every hit page. Record one line per PDF in `plans/double-reference/files/vle-stwu-reference-sweep.md`: defines the encoding, defers to VLEPEM or EREF, silent, or unreadable. A file that does not mention the instruction is silent, not a citation.

The expansion below is the expected reading of the pages already cited on `E_STWU` and `PPC_VLE_SHARED(..., "stwux")`. It is committed only if the sweep agrees:

- `e_stwu` is the D8 form. Its displacement is -128..127. There is no 16-bit immediate VLE `stwu`.
- `stwux` is the X-form store-with-update VLE keeps (opcode 31, XO 183, shared encoding `0x7C00016E`). `stwux r1, r1, rB` is a valid form: the invalid case for the store-update is `rA = 0`, not `rA = rS`. Load-with-update remains invalid when `rA = rD`.
- Every Book E `stwu` immediate is a signed 16-bit value, and `e_li` holds a signed 20-bit immediate, so one `e_li` materializes any such displacement.
- The word at `r1` is the back chain. One update instruction keeps that word equal to the previous stack pointer.
- The e200z4251n3 executes VLE. Opcode 37 is not a VLE instruction there.

If any PDF defines a 16-bit VLE store-with-update, or says `stwux` with `rS = rA = r1` is invalid, stop and report that conflict. Do not land the expansion against it. Errata PDFs in the same tree are part of the sweep; the function comment's `Errata:` line changes from `NOT_ASSESSED` only to what that reading supports.

The defining pages, with the PDF path and page, go on the existing reference header of `convertUpdateForm`. Silent files stay in the sweep record and are not cited as if they specified the instruction.

## Conversion

In `convertUpdateForm`, keep the D8 path (`E_STWU` and the other `e_*u` forms) and keep the split into a D-form access plus `e_add16i` when the base is not `r1`.

When the base is `r1` and the displacement is an immediate outside D8:

- Pick a dead GPR, preferring `r0`, then the other non-reserved volatile GPRs. Do not use `r1`, `r2`, `r13`, or the stored register. `computeRegisterLiveness` is the check. If none is dead, return false.
- For a load whose destination is `r1`, return false. The indexed form is an invalid instruction when `rA = rD`.
- Otherwise emit `E_LI` of that displacement into the scratch, then the VLE-shared indexed update: `STWUX`, `STHUX`, `STBUX`, `LWZUX`, `LHZUX`, `LHAUX`, or `LBZUX`. Emit those opcodes directly. The pass walks with `make_early_inc_range`, so instructions inserted before the current one are not visited again, and a Book E `LI` left there would be another illegal opcode.
- Erase the Book E update. The result for `stwu r1, -1040(r1)` is `e_li r0, -1040` and `stwux r1, r1, r0` when `r0` is dead.

Frame lowering already emits that sequence for real large frames ([`PPCFrameLowering.cpp`](llvm/lib/Target/PowerPC/PPCFrameLowering.cpp) around the `isLargeFrame` path). The converter still has to rewrite a leftover `STWU`, which is what the MIR test feeds it.

## Failure

After `convert` returns false, the pass no longer continues. If the instruction's encoding is one VLE keeps (`PPCII::VLE`, or `PPC::isAvailableInVLE` / `isVLESharedInstr`, which is how opcode 31 forms such as `mflr`, `mtlr`, `mr`, `or`, and `stwux` stay), leave it. Otherwise diagnose an error on the function with `DiagnosticInfoUnsupported`, naming the opcode and the function, and the compilation fails. A debug line is not the result.

Shared opcode 31 instructions return false from `convert` today because they need no rewrite. They must not become errors. `LMW` with a displacement outside D8, `ADDIC` whose immediate has no SCI8 form, and `CMPWI` into a CR field VLE cannot name, do become errors. Those checks move out of the successful functions in [`vle-conversion.mir`](llvm/test/CodeGen/PowerPC/vle/vle-conversion.mir) into a new MIR file run with `not llc -run-pass=ppc-vle-conversion`. One of those functions is an instruction the converter does not handle, and the test checks the error text.

The `-1040` `STWU` in `update_forms` stops expecting a remaining `STWU`. With liveness tracked and `r0` dead, it expects `E_LI -1040` and `STWUX`.

## Tests from C

MIR does not catch a compiler that never schedules the pass. Two full-pipeline tests, both at `-O2` for `powerpc-unknown-eabi` and `-mcpu=e200z4251n3` (that model sets `FeatureVLE`; clang `-mvle` is the same feature, and `llc` has no `-mvle` flag):

- [`clang/test/CodeGen/PowerPC/ppc-vle-stwu.c`](clang/test/CodeGen/PowerPC/ppc-vle-stwu.c) compiles with `%clang -c -O2 --target=powerpc-unknown-eabi -mcpu=e200z4251n3 -mvle` and objdumps the object.
- [`llvm/test/CodeGen/PowerPC/vle/prologue-stwu.ll`](llvm/test/CodeGen/PowerPC/vle/prologue-stwu.ll) is the same two functions through `llc -filetype=obj` and `llvm-objdump -d --mattr=+vle`.

A function that calls another function, and is not a tail call, has prologue bytes `18 21 06 f0`. The halfword `94 21` does not appear. A function whose frame is larger than 127 bytes (a volatile buffer of 256 bytes, address passed to another function) contains `stwux` and no Book E `stwu` (no instruction word whose first byte is `0x94` with the `stwu` register field).

Then run `llvm-lit` on `llvm/test/CodeGen/PowerPC/vle`, the new clang test, and `llvm/test/MC/PowerPC/vle/vle-32-d-sci8-m-x.s`.

## TODOs

- [ ] pdftotext every e200_references PDF, classify stwu/e_stwu/stwux/back-chain/VLEMI hits, and stop if a manual contradicts the indexed update
- [ ] Rewrite an out-of-range r1 update to e_li plus the VLE-shared indexed store-with-update, and fail the pass when convert returns false for an encoding VLE does not keep
- [ ] Expect E_LI plus STWUX for the -1040 r1 update, and move unhandled instructions into a failing MIR test
- [ ] Add full-pipeline C and llc object tests for the 16-byte prologue bytes and a frame larger than 127 bytes
