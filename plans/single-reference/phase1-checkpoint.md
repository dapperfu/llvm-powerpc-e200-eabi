# Phase 1 checkpoint

Processor models, parser rows, and the three parser functions now have Single Reference headers. The Clang CPU list functions already had Double Reference headers. Those headers were left in place.

## llvm-tblgen

Command:

```
build-e200/bin/llvm-tblgen -gen-subtarget -I llvm/lib/Target/PowerPC -I build-e200/include -I llvm/include -I llvm/lib/Target llvm/lib/Target/PowerPC/PPC.td -o /tmp/ppc-subtarget.inc
```

Result: exit 0. A successful table generation is not page verification.

## Clang lists left unchanged

- `PPCTargetInfo::isValidCPUName` in `clang/lib/Basic/Targets/PPC.cpp` delegates to `llvm::PPC::isValidCPU`. Its header assessment is `N/A`.
- `PPCTargetInfo::fillValidCPUList` delegates to `llvm::PPC::fillValidCPUList`. Its header assessment is `N/A`.
- `ppc::getPPCTargetFeatures` in `clang/lib/Driver/ToolChains/Arch/PPC.cpp` already cites AN4802 PDF p. 4 and assesses `IMPLEMENTATION_DERIVED`.

No second header was added on those functions.

## Parser units documented in this phase

Nineteen `PPC_CPU` rows in `llvm/include/llvm/TargetParser/PPCTargetParser.def`. `e200z4d` has a processor model and no parser row. That gap is SRD-014.

`normalizeCPUName`, `exactE200z760Spelling`, and `ambiguousE200CPU` in `llvm/lib/TargetParser/PPCTargetParser.cpp` have function headers. Case comments inside `normalizeCPUName` and the rejection table were not rewritten.

## Lost uncommitted comment suffixes

While restoring unrelated edits on `llvm/lib/Target/PowerPC/PPCProcessors.td` after the `e200z4251n3` header, `git merge-file` reported a conflict. The committed file was kept. The uncommitted `File:` suffix patch on that file was then overwritten and is not in the worktree. Committed history is the previous HEAD plus the new headers.
