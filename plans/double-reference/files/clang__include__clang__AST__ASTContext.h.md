# Double Reference note: clang/include/clang/AST/ASTContext.h

Inventory: 2 units (`unit-inventory.tsv` lines 4410-4411, phase 4, kind `function`, discovery `PROVISIONAL_TEXT_SCAN`):

1. line 4110 `new` — `operator new(size_t, const clang::ASTContext &, size_t)` placement allocator
2. line 4121 `delete` — `operator delete(void *, const clang::ASTContext &, size_t)` placement-delete companion

The inventory scan stopped at these two; the array forms `operator new[]` / `operator delete[]` that follow are not inventory units and get no header in this campaign (listed as a gap below). The file is upstream Clang, hand-written, not generated.

## Progress cursor

Last committed unit: 2 of 2, `delete` (commit f4532d0f8b31). Unit 1 `new`: commit 5998e504fbe7. File complete.

## Requirements found

- `reqs/trace/file_register.tsv` row 29 and `reqs/trace/admission_plan.tsv` row 8 admit the whole file under SRS103 ("The front end SHALL use the type sizes, alignments, signedness and floating-point formats of the IRS binary interface ..."). SRS103 is satisfied elsewhere in the file and in `ASTContext.cpp` (target type layout), not by the two allocator units. Neither unit implements or verifies SRS103, so the commits list `Requirements: - None` and the header says `N/A - Internal Clang implementation detail`.

## References opened

| Side | Document | Revision | PDF page | Printed page | Content |
|---|---|---|---|---|---|
| NXP/Freescale | PPCEABI, `abi/PowerPC Embedded Application Binary Interface 32-Bit Implementation [PPCEABI].pdf` | PowerPC EABI, Version 1.0 (page footer; Freescale Semiconductor; manifest revision/date UNKNOWN) | 12 | 5 | Data Representation: long double alignment 8 bytes, size 16; aggregates containing long double start on 8-byte boundary |
| STMicroelectronics | RM0004, `instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf` | DocID13694 Rev 2, May 2015 | 134 | 134 | 4.1.1 data organization in memory; 4.1.2 alignment and misaligned accesses (alignment boundary equals operand length) |

Neither page defines the Clang AST arena allocator, placement new/delete, or the host-side `Alignment` argument (default 8). These are the closest sections: target data alignment. The allocator runs on the host and allocates compiler AST nodes; it does not set any target object's alignment. Assessment: N/A.

## Discrepancies

None. The default 8 in the comment `/* = 8 */` is a host allocator alignment and is not compared with the EABI 8-byte long double alignment; the match in number is coincidental and is not a requirement link.

## Verification gaps

- No test run in this session (no ninja build by decision). No test names these operators; they are exercised indirectly by every Clang test that builds an AST.
- `operator new[]` / `operator delete[]` (following the two units) are not inventory units; not documented.
- llvm-tblgen does not apply: C++ header.

## Open questions

- Whether the inventory scan should also list the array forms `operator new[]` / `operator delete[]`.

## Checker results

`python3 plans/tools/double_reference_check.py --comment-only clang/include/clang/AST/ASTContext.h`, run before each unit commit (5998e504fbe7, f4532d0f8b31), real output both times:

```
A reference path that exists is not technical validation of the cited page.
comment tokens unchanged; added and removed lines are // comments
```

Exit status 0. llvm-tblgen: not applicable (C++ header).

## Assessment counts

N/A: 2. MATCH / IMPLEMENTATION_DERIVED / DISCREPANCY: 0.
