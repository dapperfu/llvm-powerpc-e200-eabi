# Double Reference note: llvm/lib/Target/PowerPC/PPCSchedule.td

Inventory: 116 units (`unit-inventory.tsv`, phase 2, kind `tablegen-def`, discovery `PROVISIONAL_TEXT_SCAN`). Every unit is a `def IIC_* : InstrItinClass;` at lines 12-127 of the file as it was before this pass.

`reqs/trace/file_register.tsv` row 126: `required`, SRS011, SRS233, "Includes the e200z4251n3 pipeline model." Against merge-base `a008915c99be`, this branch adds only the `include "PPCScheduleE200*.td"` lines and their two `// Implements:` comments. The 116 itinerary class definitions are upstream LLVM and are unchanged.

## Progress cursor

Last committed unit: none. No header has been written to PPCSchedule.td yet; resume at IIC_IntSimple (line 12).

Session stopped on the usage limit (2026-12-08) after the reference reading and the per-unit plan. Planned assessments (data draft was in a session scratchpad, not committed):

- DUAL_MATCH: IIC_IntISEL, IIC_IntTrapW, IIC_SprMTMSR (both core manuals name exactly the same members in one row).
- DUAL_PARTIAL: the other integer, branch, load/store, SPR, SPE and EFPU classes that have e200 members; IIC_LdStDCBF, IIC_LdStICBI, IIC_SprTLBSYNC (optional instruction tables); IIC_SprMFTB (EREF p. 504 / RM0004 p. 954); IIC_SprMFPMR (EREF p. 502 / RM0004 p. 616); IIC_SprMTPMR (EREF p. 517 / RM0004 p. 622).
- SINGLE_NXP: IIC_FPSqrtS (efssqrt and evfssqrt are only in e200z4RM).
- UNVERIFIED: IIC_FPDGeneral (efd* is in neither scalar FP table).
- IMPLEMENTATION_DERIVED: IIC_SprMFCRF (mfocrf is in neither table).
- N/A: 64-bit, classic FP, AltiVec/VSX/MMA, SLB/server, segment-register, Power ISA 3.x and unused classes.

Page corrections found while checking the draft: the reservation text (lwarx, lbarx, lharx, stbcx., sthcx.) in e200z4RM Section 3.6 is on PDF 96 (printed 3-4), not PDF 95. The UM0434 statement that VLE instructions are listed by root mnemonic is on PDF 221. Neither e200z4RM Table 6-14 nor UM0434 Table 163 lists efscfd.

## Method

- An `InstrItinClass` definition names a scheduling key. It holds no latency, unit, stage, or encoding. The values are in the per-processor `PPCSchedule*.td` files; the e200 values are in `PPCScheduleE200*.td`, which other sessions document and this pass does not touch.
- Membership of each class was taken from `build-e200/bin/llvm-tblgen -I llvm/include -I llvm/lib/Target/PowerPC llvm/lib/Target/PowerPC/PPC.td -print-records` on the working tree of 2026-12-08 (the `Itinerary` field of each instruction record and the first word of its `AsmString`). Which e200 schedules give a class an `InstrItinData` was taken by `grep -lw` over `PPCScheduleE200*.td`.
- NXP/Freescale side: e200z4RM Rev. 0 (Freescale, 10/2009), the e200z4 core reference manual: chapter 3 instruction model and chapter 4.9 / 6.5 / 7.6 timing tables. EREF 2.0 Rev. 0 for `mfpmr`, `mtpmr`, `mftb`.
- STMicroelectronics side: UM0434 Rev 2 (ST), the e200z3 core reference manual: chapter 5 instruction model and chapter 8.7 timing tables. RM0004 DocID13694 Rev 2 for `mfpmr`, `mtmsr`/`mtpmr` page, and Table 273.
- The two core manuals describe different cores (e200z4 and e200z3). Their timing values are not compared with each other or with any schedule file here. What is compared is whether the instructions an LLVM class groups exist on those cores and whether the manuals time them as one class.
- UM0434 and e200z4RM share e200 documentation lineage. EREF and RM0004 share Book E lineage. A matching pair is common lineage, not independent verification.
- Classes whose members are not implemented on these cores (64-bit, classic floating point, AltiVec, VSX, server-only, Power ISA 3.x) are `N/A`, with links to the closest page opened and a statement that the page does not define the unit.
- Links are pinned to e200_references `7855265b0cd862649fb0209365733d0e4d4dcba9`. For the four PDFs cited, `git rev-parse 7855265b:<path>` equals `git rev-parse 4e22b1b1:<path>` (byte-identical blobs to the gitlink).

## References opened

All pages read with `pdftotext -layout -f N -l N` in this session.

| Doc | Path in e200_references | Revision, date, issuer | PDF pages read | Content |
| --- | --- | --- | --- | --- |
| e200z4RM | `cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf` | Rev. 0, 10/2009, Freescale | 93-96 | 3.1 Table 3-1 unsupported; 3.2 Table 3-2 optional; 3.3; 3.6 msync/mbar/reservations |
| e200z4RM | same | same | 154-159 | 4.8 execution units; 4.9 Table 4-3 class cycle counts (PDF 155); Table 4-4 by mnemonic (PDF 156-159) |
| e200z4RM | same | same | 314-317 | 6.5 EFPU timing; Table 6-13 vector (PDF 315-316); Table 6-14 scalar (PDF 316-317) |
| e200z4RM | same | same | 522-526 | 7.6 SPE timing; Table 7-7 (PDF 522-524), Table 7-8 (PDF 524-525), Table 7-9 (PDF 525-526) |
| EREF 2.0 | `instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf` | Rev. 0, 09/2011, Freescale | 502, 504, 517 | mfpmr (5-188), mftb (5-190), mtpmr (5-203) |
| UM0434 | `cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf` | Rev 2, date UNKNOWN in manifest, STMicroelectronics | 107-110 | 5.1.3 FP; 5.2 Table 100 unsupported; 5.3 Table 101 optional; 5.4 Table 102; 5.7 Table 103 |
| UM0434 | same | same | 205-206 | 8, 8.1 units |
| UM0434 | same | same | 219-225 | 8.7; class cycle counts (PDF 220); Table 158 by mnemonic (PDF 221-225) |
| UM0434 | same | same | 226-233 | 8.7.1 Tables 159-163 SPE / SPFP timing |
| RM0004 | `instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf` | DocID13694 Rev 2, May 2015, STMicroelectronics | 616, 622, 951, 953-956 | mfmsr/mfpmr/mfspr (616); mtmsr/mtpmr (622); A.5 Table 273 PowerPC instruction set legend (951-956) |

UM0434 printed page numbers are one higher than PDF page numbers (footer `220/391` is on PDF page 219). e200z4RM PDF 155 is printed 4-21. RM0004 PDF and printed numbers agree.

The manifest records the RM0004 alias `instructions/rm0004-programmers-reference-manual-for-book-e-processors-stmicroelectronics.pdf` with the same SHA-256; one document.

## Discrepancies

Candidates found but not yet written in the charter section 11 format (they need full records before the unit commits that cite them):

- DRD-PPCSCHEDULE-TD-001: rfi and the se_rf* forms are keyed IIC_SprRFI, but Book E rfci, rfdi and rfmci are keyed IIC_BrB. e200z4RM Table 4-3 (PDF 155) and the UM0434 class table (PDF 220) time rfi, rfci and rfdi (plus rfmci on e200z4) in one row. Failure mode: incorrect timing assumptions only.
- DRD-PPCSCHEDULE-TD-002: Book E sc is keyed IIC_BrB, while e_sc and se_sc are keyed IIC_SprSC. Both manuals give sc its own row, separate from branches.
- DRD-PPCSCHEDULE-TD-003: IIC_LdStLoad also holds mbar, tlbre, tlbwe, tlbsx, tlbivax, icbt, dcbtls, dcbtstls and icbtls. The manuals time mbar like msync (z4 PDF 95, z3 PDF 110) and list the TLB and cache-locking operations as optional (Table 3-2, Table 101).
- DRD-PPCSCHEDULE-TD-004: IIC_LdStStore also holds dcblc and icblc, which both manuals list as optional cache-locking instructions.
- DRD-PPCSCHEDULE-TD-005 (manual internal): UM0434 Table 158 (PDF 222) has the rows "lbzux, e_lha", "lbzx, e_lhau", "lha, e_lhz" and "lhau, e_lhzu". These pair instructions that are not equivalent, which contradicts the table's own statement that VLE forms are listed by their root mnemonic.
- DRD-PPCSCHEDULE-TD-006 (manual internal): UM0434 Section 8.7.1 (PDF 231) refers to Table 159 for vector FP timing, but that timing is in Table 162. UM0434 Table 163 (PDF 232) lists efsdiv twice.
- DRD-PPCSCHEDULE-TD-007 (manual internal): e200z4RM Section 7.6.2 (PDF 524) says "Table 7-7" for SPE load/store timing, but that timing is in Table 7-8.
- DRD-PPCSCHEDULE-TD-008: efsmul, efsnabs and efsneg are keyed IIC_FPGeneral, while the other efs* operations are keyed IIC_FPSGeneral or IIC_FPAddSub. Both manuals time them at the common scalar latency. Whether the e200 schedules give these keys different values has not been checked.

## Verification gaps

- No ninja build and no `llvm-lit` run, by run decision. No test names an itinerary class directly.
- Errata manuals not applied (`NOT_ASSESSED`).
- `double_reference_check.py` `PDF_RE` also matches the mandated GitHub link (`.../e200_references/blob/<sha>/...pdf`) and reports it as "reference path is not in the manifest or the tree". The checker is shared and was not changed. Each block is validated with that message filtered out; the filtered message is recorded here, not hidden.
- RM0004 Table 273 check marks (UISA/VEA/OEA/supervisor/optional) do not survive `pdftotext`; only the presence of a mnemonic in the table is cited.

## Open questions

(None yet.)

## Checker and llvm-tblgen results

(Filled in at the file checkpoint.)
