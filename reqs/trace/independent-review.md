# Independent review of the e200 requirements baseline

Date: 2026-12-09.

Reviewer: a second agent, separate from the author of the baseline. The agent was instructed to read `reqs/` and not to modify files. This file records that review and the one requirements correction made afterward. A second read of SRS272 and SSS070, after the correction, agreed on all four points: scalar single-precision embedded floating point is required, EFPU2 beyond that set is prohibited, double precision is software floating point, and the `-msoft-float` driver option stays Unknown.

Scope of the review: `reqs/sss/SSS002.sdoc`, `reqs/srs/SRS002.sdoc`, `reqs/srs/SRS003.sdoc`, `reqs/irs/IRS002.sdoc`, `reqs/std/STD002.sdoc`, `reqs/stp/STP002.sdoc`, and the new trace files. Existing SSS001, SRS001, IRS001, STD001, and STP001 were compared with `git diff` and were unchanged.

## Checklist

| Item | Result |
|---|---|
| Twenty command lines appear verbatim in IRS063 through IRS082 | Pass |
| Sixteen mandatory processors plus e200z4d, e200z6vle, e200z710n3, and e200z425Bn3 | Pass |
| Confirmed aliases, with mpc5744p left at IRS002 and mpc5743r left at IRS047 | Pass |
| s32r372 left unconfirmed | Pass |
| Existing rejection statements not rewritten; mpc5746c, e200z4246, and e200z758 added | Pass |
| Separate family requirements for encoding and floating-point modes | Pass after the SRS272 correction below |
| Every new SRS and IRS requirement has one proposed STD child | Pass |
| Every new statement contains SHALL | Pass |
| No same-series parent link | Pass |
| No new requirement marked Verified | Pass |
| No claim that the toolchain is ISO 26262 or IEC 61508 qualified | Pass |
| New identifiers start after SSS079, SRS240, IRS060, STD117, and STP025 | Pass |
| Files outside `reqs/` and generated HTML | The root `Makefile` is modified. This baseline does not stage it. |

## Finding

SRS272, before correction, marked EFPU2 Prohibited and then said that only EFPU2 beyond scalar single-precision is prohibited. SSS070 requires scalar single-precision embedded floating point on the e200z4204n3, requires double precision to be software floating point, and prohibits EFPU2 instructions beyond that scalar set.

## Correction

SRS272 now marks EFPU2 Required and states that the requirement is limited to scalar single-precision embedded floating point. Instructions beyond that set remain prohibited, which is the SSS070 sentence. Double-precision operations are required to be software floating point. The software floating-point mode cell stays Unknown because it is the `-msoft-float` driver option, and SSS070 does not decide that option. The mandatory configuration remains `-mhard-float`. The processor model sets FeatureOnlyScalarEFP and does not set FeatureEFPU2.

## SSS044

SSS044 says a further device is added only by one new requirement in SSS001. That statement was not rewritten. The new processor and alias requirements are in SSS002, SRS003, and IRS002, which is the document split this baseline was instructed to use. They allocate cores and spellings that this baseline specifies. They do not edit SSS044, and they do not claim that SSS044's wording now points at the new documents.

## Other named requirements

- SSS005 and SRS269: classic encoding is Prohibited. The comment records that the processor model sets FeatureMFTB. The statement does not authorize time-base accesses.
- SSS068 with SRS276 and SRS277: SPE and SPE2 follow SSS068. Software floating-point mode stays Unknown.
- SSS076 and SSS079: SRS282 follows SSS079 for selectability and does not rewrite SSS076.
- IRS058: the spelling e200z759 still does not select e200z759n3. IRS094 is the mpc5777c chip alias.

## Working tree

`git diff` of SSS001, SRS001, IRS001, STD001, and STP001 is empty. `Makefile` at the repository root is already modified and is outside this baseline.
