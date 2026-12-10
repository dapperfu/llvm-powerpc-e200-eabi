# e200 requirements baseline update report

Date: 2026-12-09.

This report records the requirements update. It does not record an executed qualification, and it does not describe the toolchain as ISO 26262 compliant, ASIL qualified, or IEC 61508 compliant.

## Metrics

- Original requirement count: 521 (SSS 79, SRS 240, IRS 60, STD 117, STP 25).
- Final requirement count: 691.
- Requirements added: 170 (SSS 5, SRS 42, IRS 40, STD 82, STP 1).
- Requirements revised: 0. Existing TITLE, STATEMENT, COMMENT, and RELATIONS blocks in SSS001, SRS001, IRS001, STD001, STP001, and OCD001 were not edited.
- Requirements decomposed: 0 existing statements were split. New requirements allocate existing parents where a current statement already covers the processor: SSS004, SSS005, SSS012, SSS045, SSS067, SSS068, SSS070, SSS076, SSS077, and SSS079.
- Requirements superseded: 0. No same-series parent link was added.
- Supported processors enumerated: 20. The 16 stakeholder processors plus e200z4d, e200z6vle, e200z710n3, and e200z425Bn3.
- Mandatory compiler configurations specified: 20, each as its own interface requirement, with `--target=powerpc-unknown-unknown-eabi` written verbatim.
- Additional compiler configurations specified: 2 matrix rows, for `-mno-vle -mhard-float` on e200z760 and e200z759n3. SSS068 already requires the base instruction set. No second verbatim command-line requirement was added.
- Supported chip aliases enumerated: 17 confirmed mappings in `llvm/lib/TargetParser/PPCTargetParser.cpp`. Sixteen are the stakeholder inventory. `mpc5743r` was already required by IRS047.
- New alias requirements: 15. `mpc5744p` stays at IRS002. `mpc5743r` stays at IRS047.
- Rejected names enumerated: the names already rejected by SSS045, SSS067, SSS071, SSS075, SSS076, and IRS058, plus new requirements for `mpc5746c`, `e200z4246`, and `e200z758`. `s32r372` is classified unconfirmed, not confirmed.
- Shared architectural capabilities specified: 22 (SRS241 through SRS262), including PowerPC EABI, Book E facilities, classic encoding, VLE, SPE, SPE2, embedded floating point, EFPU2, LSP, hard-float, soft-float, registers, SPRs, atomics, synchronization, scheduling, ELF/EABI, `-mvle`, `-mno-vle`, incompatible-mode diagnostics, and the mnemonic inventory rule.
- Requirements with an authoritative reference or an existing parent requirement: 170 of the 170 added requirements. Page, table, or section is present only where a repository comment or an existing requirement had already recorded it.
- Requirements with a qualification method: 170 of the 170 added requirements.
- Requirements with implementation evidence: the processor and alias requirements cite `PPCProcessors.td` or `PPCTargetParser.cpp`. Implementation status is Partial where a ProcessorModel flag disagrees with a Required or Prohibited cell, and Implemented only where the recorded flags match the known cells. Unknown cells are not treated as implemented.
- Requirements with verification evidence of a passing run: 0. Every new Software Test Description case is proposed and unexecuted. Verification status is Unverified.
- Outstanding implementation gaps: see below.
- Outstanding verification gaps: 82 proposed cases, plus the pre-existing open `Implements` and `Verifies` links. This update did not add source comments outside `reqs/`.
- Outstanding architectural reference gaps: 1124 inventory rows cite GAP. Capability cells marked Unknown are open. Chip-manual pages that were not re-opened are named in the requirement comments.
- Independent review findings: one normative conflict, SRS272 against SSS070, was corrected before the baseline was committed. The review is in `reqs/trace/independent-review.md`. The root `Makefile` change was already in the working tree and is not part of this baseline.
- Files modified outside `reqs/` by this activity, other than generated HTML under `docs/requirements_html/`: 0.

## Identifier ranges

- SSS080-SSS084
- SRS241-SRS262 shared families
- SRS263-SRS282 processors
- IRS061-IRS062 encoding options
- IRS063-IRS082 the 20 command lines
- IRS083-IRS097 confirmed aliases that did not already have their own requirement
- IRS098 `mpc5746c`
- IRS099 lockstep checkers `e200z4246` and `e200z758`
- IRS100 unconfirmed `s32r372`
- STD118-STD199 proposed cases
- STP026 qualification plan for the new cases

## Target triple discrepancy

The stakeholder command lines require `--target=powerpc-unknown-unknown-eabi`. Driver tests that were inspected use `--target=powerpc-unknown-eabi`. The four-component spelling was not executed. Implementation status of those 20 requirements is Partial. The requirements still require the four-component spelling.

## Implementation gaps

These are discrepancies between the cited architectural row and the ProcessorModel feature list. They were not corrected.

- e200z1, e200z3, e200z446n3, e200z448n3, e200z4d, and e200z6vle: VLE is Required and FeatureVLE is absent.
- e200z3, e200z446n3, and e200z6: a 64-bit general-purpose register file is Required and FeatureGPR64File is absent.
- e200z448n3 and e200z4d: SPE is Required by the transcribed manual comment and FeatureSPE is absent.
- e200z4256n3: LSP is Required by the RM0452 comment and FeatureLSP is absent.
- e200z4251n3: classic encoding is Prohibited by SSS005, and the model sets FeatureBookE. SSS005 also prohibits generated time-base accesses, and the model sets FeatureMFTB.
- e200z759n3: SSS068 requires SPE 1.1, and the feature list that was read does not include FeatureSPE.
- e200z4204n3: EFPU2 is Required only for scalar single-precision, matching SSS070. The model sets FeatureOnlyScalarEFP and does not set FeatureEFPU2. That pair matches the scalar limit. Double-precision operations are software floating point under SSS070. The `-msoft-float` driver option stays Unknown.
- e200z4201n3 and e200z7260n3: the chip manual that would confirm the core is missing or unreadable in `e200_references`.
- s32r372: the parser maps the name to e200z7260n3 and no manual in `e200_references` was found that confirms the alias.

## Soft-float on hardware-capable processors

Software floating-point mode is Unknown on the processors whose mandatory configuration is `-mhard-float`, except where an existing requirement already decides the question. e200z210n3 hardware floating-point mode is Prohibited by SSS070. e200z0, e200z0h, and e200z1 hardware floating-point mode is Prohibited from the transcribed "no floating-point registers" or "Book E floating-point instructions are not supported" comments. `-msoft-float` is not prohibited on a hard-float processor by this baseline.

## Validation

- `reqs/check_reqs.py`: 12 documents, 691 requirements, 0 errors.
- StrictDoc JSON export: parsed the documents and built the traceability graph.
- `reqs/trace_check.py` against baseline `369509affcce99a137dd0f966b3e2d5cf0e6db12` already failed before this update, with 2798 errors, including files outside `reqs/` that differ from that baseline and are not in `reqs/trace/file_register.tsv`. After this update the error count is still 2798. The new SRS and IRS requirements are open in that checker because this baseline does not add implementation comments in source. They have rows in `reqs/trace/open_requirements.tsv`. The pre-existing errors were not repaired, because repairing them would register or edit files outside this requirements baseline. `make -C reqs strictdoc-validate` therefore still fails on that pre-existing checker result, and the pre-commit hook rejects a commit that stages these documents for the same reason. `reqs/check_reqs.py` and the StrictDoc JSON export succeed. The root `Makefile` change was not staged.

## Unresolved discrepancies

- Four-component target triple versus the three-component triple used by existing tests.
- ProcessorModel flags listed above.
- Book E facilities for VLE-only processors remain Unknown where the only "Book E: No" evidence is the AN4802 column that this tree treats as fixed-length encoding.
- SPE for e200z3 remains Unknown. The transcribed e200z3coreRM comment names embedded floating point and does not name SPE.
- EFPU2 for e200z446n3 remains Unknown. The model sets the flag. The transcribed sentence names VLE and 64-bit registers and does not name EFPU2.
- Mnemonic inventory rows are implementation evidence from TableGen. They are not architectural obligations while the citation is GAP.
- `s32r372` parser mapping.
- Pre-existing trace-check failures for the branch.

## Recommended future implementation work

This report does not perform that work.

- Add `Implements` comments only under a later change that is allowed to edit source.
- Execute the proposed STD002 cases and record results in a Software Test Report.
- Close the ProcessorModel flag gaps listed above, each against the manual cited on that processor requirement.
- Transcribe mnemonic rows from the manuals so GAP citations can become Required or Prohibited.
- Decide `-msoft-float` on each hard-float processor from that processor's manual.
- Confirm or remove the `s32r372` mapping from a manual that names that part.
- Resolve whether `--target=powerpc-unknown-unknown-eabi` and `--target=powerpc-unknown-eabi` are the same triple in this toolchain.
