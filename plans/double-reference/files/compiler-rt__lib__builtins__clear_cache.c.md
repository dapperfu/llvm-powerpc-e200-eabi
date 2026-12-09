# Double Reference note: compiler-rt/lib/builtins/clear_cache.c

Inventory: 1 unit (`unit-inventory.tsv` line 8985, phase 4, kind `function`, symbol `__clear_cache`, source line 57, discovery `PROVISIONAL_TEXT_SCAN`, existing `// Implements: SRS134`).

## Progress cursor

Last committed unit: none yet (0 of 1). Next unit: `__clear_cache`.

## References opened

| Side | Document | Revision | PDF page | Printed page | Content |
|---|---|---|---|---|---|
| NXP/Freescale | EREF 2.0, `instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf` | EREF_RM Rev. 0, 09/2011 | 224 | 4-16 | 4.5.4.2.1 Self-Modifying Code: dcbst (or dcbf) per line, sync, icbi per line, sync, isync |
| NXP/Freescale | e200z4RM, `cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf` | Rev. 0, 10/2009 | 543 | 9-1 | 9.1 Overview: 4 KB instruction cache, 32-byte line size |
| NXP/Freescale | e200z4RM (same file) | Rev. 0, 10/2009 | 567 | 9-25 | 9.12 Self-Modifying Code Requirements: dcbf, icbi, msync, isync |
| NXP/Freescale | VLEPEM, `instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf` | Rev. 0, 07/2007 | 30 | 2-10 | 2.5.1 se_isync has the semantics of isync; sync (msync) available in VLE. 2.5.2 dcbf, dcbst, icbi available in VLE with VEA semantics |
| STMicroelectronics | RM0004, `instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf` | DocID13694 Rev 2, May 2015 | 158 | 158 | 4.3.1.8.1 Self-modifying code: dcbst (or dcbf), msync, icbi, msync, isync |
| STMicroelectronics | RM0004 (same file) | DocID13694 Rev 2, May 2015 | 159 | 159 | 4.3.1.8.1 (continued): the msync after icbi is required to ensure the icbi invalidation has completed |

The second RM0004 copy (`rm0004-programmers-reference-manual-for-book-e-processors-stmicroelectronics.pdf`) is byte-identical (`cmp`). UM0438 (ST VLE PIM) was searched for isync/se_isync/icbi and has no text on them; it is not cited. All four blobs at e200_references 7855265b are identical to the gitlink 4e22b1b1 blobs (`git rev-parse` of each path compared).

## Discrepancies

None recorded yet.

## Verification gaps

None recorded yet.

## Open questions

None recorded yet.

## Checker results

None yet.
