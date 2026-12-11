# e200 requirements census

Date: 2026-12-09. This file records the census used for the baseline update. It does not change SSS001, SRS001, IRS001, STD001, or STP001.

## Existing baseline

- Documents: OCD001, SSS001, SRS001, IRS001, STP001, STD001.
- Requirement counts at the start of this update: SSS 79, SRS 240, IRS 60, STD 117, STP 25. Total 521.
- Next identifiers: SSS080, SRS241, IRS061, STD118, STP026.
- check_reqs.py requires a child for every current SSS requirement and an STD child for every current SRS and IRS requirement.
- A parent link inside one series is succession. Family reuse is recorded by naming the family identifier in the statement or comment, not by a same-series parent.

## Processors in PPCProcessors.td

The ProcessorModel list that was read contains e200z0, e200z0h, e200z1, e200z3, e200z446n3, e200z4d, e200z448n3, e200z4251n3, e200z425n3, e200z425Bn3, e200z4256n3, e200z4204n3, e200z4201n3, e200z210n3, e200z710n3, e200z7260n3, e200z759n3, e200z760, e200z6, and e200z6vle.

Clang's PPC.h spelling list matches that set.

## Aliases in PPCTargetParser.cpp

Confirmed by a .Case mapping: mpc5744p, mpc5743r, mpc5566, mpc5674f, mpc5553, mpc5554, mpc5607b, spc560b50, mpc5604p, mpc5534, mpc5565, spc564a80, mpc5644a, spc58nh92, spc56el60, mpc5777c, mpc5676r.

mpc5744p and mpc5743r already have interface requirements IRS002 and IRS047.

s32r372 maps to e200z7260n3 in the parser. The comment on that mapping says the chip manual is not in e200_references. The mapping is an unresolved discrepancy, not a confirmed alias.

## Rejections already stated

- SSS071: e200z4, e200z2, e200z420, e200z210, e200Z4, e200Z2, mpc5748g.
- SSS067 and IRS059: e200z7.
- IRS058: e200z759 does not select e200z759n3.
- SSS076: mpc5777m, mpc5777, e200z709. mpc5777c continues to select e200z759n3. The earlier sentence that withheld e200z425Bn3 is followed by SSS079, which makes e200z425Bn3 selectable. SSS076 is not rewritten.
- SSS075: e200z720n3 and e200z719, preproduction MPC5777M revision 1.0.
- SSS045: e200z424.

mpc5746c, e200z4246, and e200z758 were not independent requirements at the start of this update.

## Target triple

The 20 stakeholder command lines use --target=powerpc-unknown-unknown-eabi. Driver tests that were inspected use --target=powerpc-unknown-eabi. Equivalence was not executed.

## Trace check

reqs/trace_check.py against baseline 369509affcce99a137dd0f966b3e2d5cf0e6db12 already reported 2798 errors on this branch before these requirements were added, including F1 rows for files outside reqs/ and A1 or A2 rows for older requirements. This census does not repair that register.

## Feature mismatches transcribed from ProcessorModel comments

- e200z1, e200z3, e200z446n3, e200z448n3, e200z4d, and e200z6vle omit FeatureVLE where a cited comment says the core implements VLE.
- e200z3, e200z446n3, and e200z6 omit FeatureGPR64File where a cited comment says the register file is 64 bits.
- e200z448n3 and e200z4d omit FeatureSPE where a cited comment says the core has an SPE category or SPE APU.
- e200z4256n3 omits FeatureLSP where RM0452 section 2.1.2 says the cores include LSP.
- e200z4251n3 sets FeatureBookE where SSS005 prohibits non-VLE Book E encodings, and sets FeatureMFTB where SSS005 prohibits time base accesses.
- e200z759n3 feature list that was read does not include FeatureSPE, while SSS068 requires SPE 1.1.
