# Project Double Reference

## 1. Burning Platform

The LLVM e200/EABI/VLE project has been developed incrementally by multiple contributors, including human engineers and agentic coding systems.

As a result, the source code contains inconsistent levels of technical documentation, reference material traceability, implementation justification, and requirement linkage.

Although an implementation may be technically correct, correctness without reproducible supporting evidence is insufficient for a formal functional safety qualification program.

Project Double Reference shall systematically eliminate this documentation debt.

Every applicable implementation shall be traceable to authoritative technical documentation, preferably corroborated by documentation issued by both NXP/Freescale and STMicroelectronics.

The objective is not simply to add comments. The objective is to reconstruct, document, and verify the engineering justification for every implementation.

**Engineering evidence shall take precedence over implementation history, contributor identity, and the method by which the source code was originally generated.**

## 2. Project Objectives

- Normalize all source code documentation headers.
- Document previously undocumented functions and implementation blocks.
- Establish bidirectional requirements traceability where requirements exist.
- Establish dual-manufacturer architectural reference traceability.
- Identify incorrectly implemented or insufficiently documented functionality.
- Establish the provenance of architectural assumptions.
- Identify discrepancies between reference documents.
- Identify discrepancies between reference documents and source code.
- Establish reproducible verification evidence.
- Preserve a granular Git history suitable for engineering review.
- Support an eventual ISO 26262 ASIL-D tool qualification program.
- Support an eventual IEC 61508 SIL 4 tool qualification program.

This project shall not introduce unreviewed functional changes under the guise of documentation improvements.

## 3. Mandatory Repository Instructions

Before beginning:

1. Read every applicable file in `.cursor/rules/`.
2. Read `CLAUDE.md`, `AGENTS.md`, and applicable contributor instructions where present.
3. Read the existing Git commit message requirements.
4. Inventory the existing requirements and traceability infrastructure.
5. Inventory all reference material under `e200_references/`. The in-tree `reference/` tree is superseded. Do not delete it in this project. Citations use repository-relative paths under the `e200_references` submodule (`https://github.com/dapperfu/e200_references.git`).
6. Identify the upstream LLVM baseline and all downstream modifications.
7. Record the starting Git commit SHA.
8. Identify existing verification and regression test infrastructure.

All existing repository instructions remain applicable.

Follow idiomatic LLVM development practices throughout this project.

Do not overwrite, remove, or invalidate existing engineering evidence.

Where existing repository instructions conflict with this plan, document the conflict and obtain resolution before performing the affected operation.

## 4. Functional Safety Objectives

The project shall generate supporting evidence relevant to the following standards.

### ISO 26262:2018

- Part 2: Management of functional safety.
- Part 6: Product development at the software level, where applicable or adopted as a development methodology.
- Part 8: Supporting processes.
- Part 8, Clause 6: Specification and management of safety requirements.
- Part 8, Clause 7: Configuration management.
- Part 8, Clause 8: Change management.
- Part 8, Clause 9: Verification.
- Part 8, Clause 10: Documentation management.
- Part 8, Clause 11: Confidence in the use of software tools.
- Part 9: ASIL-oriented and safety-oriented analyses, where applicable.

### IEC 61508:2010

- Part 1: General requirements.
- Part 3: Software requirements.
- Part 3, Clause 7.4.4: Support tools and programming languages.
- Part 3, Clause 7.9: Software verification.
- Part 4: Definitions and abbreviations.
- Part 7: Overview of techniques and measures.

### Qualification targets

| Classification | Target |
|---|---|
| ISO 26262 application integrity | ASIL-D |
| ISO 26262 tool confidence | Evaluate up to TCL3 |
| IEC 61508 application integrity | SIL 4 |
| IEC 61508 compiler tool classification | T3 |
| Independent verification | Required by project policy |
| Requirements traceability | Complete within qualification scope |
| Architectural reference coverage | Complete within qualification scope |
| Configuration management | Reproducible and auditable |

Confirm all normative clause mappings against the controlled editions of the standards before recording them as qualification evidence.

These standards references identify intended engineering objectives. They do not constitute a declaration of compliance or certification.

## 5. Controlled Reference Material

The controlled reference root is the `e200_references` submodule. Every filename in this section is resolved under `e200_references/`, not under `reference/`.

`reference/` remains in the tree as a superseded copy. Its README names files that are absent there, including `reference/instructions/Power/RM0004.pdf`. Those documents are inventoried from `e200_references/`. SSS statements that still name `reference/` paths are immutable. A path update of that kind is a new requirement, not an edit of SSS 2.1. `reqs/trace/file_register.tsv` paths change only after a checksum join identifies the successor file, in a commit that is not a function-documentation commit.

A document distributed by NXP shall not automatically be attributed to NXP as its original author. That rule is unchanged.

### 5.1 NXP-distributed architectural references

The following documents shall form the initial architecture reference baseline:

- `Book E Enhanced PowerPC Architecture Version 1.0.pdf`
- `PowerPC Operating Environment Architecture Book III Version 2.01.pdf`
- `PowerPC User Instruction Set Architecture Book I Version 2.01.pdf`
- `PowerPC Virtual Environment Architecture Book II Version 2.01.pdf`

The original author, publisher, copyright holder, revision, and publication date shall be recorded from each document.

A document distributed by NXP shall not automatically be attributed to NXP as its original author.

### 5.2 STMicroelectronics architectural references

- `Programmer's Reference Manual for Book E Processors [RM0004].pdf`

### 5.3 Additional reference material

Where applicable, also consult:

- Individual e200 core reference manuals.
- Device-specific reference manuals.
- VLE programming environment manuals.
- PowerPC EABI specifications.
- VLE EABI extensions.
- SPE and SPE2 architecture specifications.
- EFPU and EFPU2 specifications.
- LSP specifications.
- Core-specific errata.
- Device-specific errata.
- ELF relocation specifications.
- Official LLVM architectural and implementation documentation.

The initial five documents do not constitute a complete reference set for every e200 implementation.

### 5.4 Reference document configuration management

Every controlled document shall have the following metadata recorded:

- Unique document identifier.
- Exact filename.
- Original author or issuing organization.
- Distribution source.
- Document number.
- Revision.
- Publication date.
- Acquisition date, if known.
- Source URL, if known.
- SHA-256 checksum.
- Applicable processor families.
- Applicable core revisions.
- Applicable silicon revisions.
- Known errata.
- Superseding documents.
- Distribution and licensing restrictions.

Do not silently replace a controlled document with a newer revision.

A reference revision change shall initiate an impact assessment identifying every affected source code implementation.

## 6. Mandatory Source Code Documentation Header

Every applicable function shall have a normalized engineering documentation header immediately preceding its declaration or definition, as appropriate.

Use the following logical structure.

For C and C++, use the native LLVM documentation comment conventions.

```cpp
/// <Plain English implementation explanation.>
///
/// Requirements:
///   <Requirement identifiers or explicit status>
///
/// References:
///   NXP/Freescale:
///     <Exact PDF filename>
///     <Revision>, <Publication date>
///     Section <section>, p. <printed page>
///     PDF p. <physical page>, <table or figure if applicable>
///
///   STMicroelectronics:
///     <Exact PDF filename>
///     <Revision>, <Publication date>
///     Section <section>, p. <printed page>
///     PDF p. <physical page>, <table or figure if applicable>
///
/// Applicability:
///   <Architecture, exact core revisions, restrictions>
///
/// Errata:
///   <Applicable errata or assessment status>
///
/// Reference Assessment:
///   <Dual-reference verification status>
///
/// Verification:
///   <Test identifiers, paths, or verification status>
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: <Applicable evidence categories>
///   Review: <Review status>
```

The same logical schema shall be adapted to TableGen, assembly, Python, CMake, shell scripts, and other applicable source formats using their native comment syntax.

Do not modify upstream license or copyright headers.

### 6.1 Plain English description

The opening description shall:

- Be written at approximately an eighth-grade reading level.
- Contain no more than three sentences.
- Explain what the implementation does.
- Explain why it exists when that is not obvious.
- Identify important restrictions or architectural behavior.

Describe the current implementation, not the historical act of writing it.

Do not explain trivial programming syntax.

For example:

Poor:

```cpp
/// Loops over the instructions using an iterator.
```

Acceptable:

```cpp
/// Selects the instruction encoding supported by the
/// requested processor core. Rejects instructions that
/// are not available on that core.
```

### 6.2 Requirements

Use existing requirement identifiers exactly as defined by the repository.

Never invent a requirement identifier or link an unrelated requirement.

Where an existing requirement is missing, explicitly record:

```cpp
/// Requirements:
///   MISSING - Derived architectural requirement
///   requires formal allocation.
```

Where no formal requirement applies:

```cpp
/// Requirements:
///   N/A - Internal LLVM implementation detail.
///   Does not independently define processor behavior.
```

The use of N/A shall include a technical justification.

Missing requirements shall become tracked qualification gaps.

### 6.3 References

Every Book E architectural implementation shall contain both an NXP/Freescale reference field and an STMicroelectronics reference field.

A valid reference shall identify:

- Exact document filename.
- Document revision.
- Publication date.
- Section number.
- Printed page number.
- Physical PDF page number, counted from one.
- Relevant table, figure, equation, or instruction mnemonic.

References shall identify the smallest practical section that supports the implementation.

A reference to an entire manual is not acceptable.

A chapter containing similar functionality is not sufficient unless it supports the exact implementation being documented.

Use stable repository-relative document paths when filenames are ambiguous.

### 6.4 Applicability

Identify the exact architecture and processor implementations to which the code applies.

Do not assume that an architectural feature is implemented by every e200 core.

Do not infer core capabilities from a higher-level family name.

Preserve distinctions between:

- Book E architecture.
- Classic PowerPC instructions.
- VLE instructions.
- Core-specific implementation features.
- Auxiliary processing units.
- Device-specific features.
- Silicon revision differences.
- Optional architectural behavior.

Use exact core identifiers wherever implementation differences exist.

### 6.5 Errata

Every architectural implementation shall include an errata assessment.

Use one of the following statuses:

- `APPLICABLE`: Relevant errata identified and referenced.
- `NONE_IDENTIFIED`: Applicable controlled errata reviewed.
- `NOT_ASSESSED`: Errata review remains outstanding.
- `UNAVAILABLE`: Required errata documentation is missing.
- `N/A`: Errata are not applicable, with justification.

Do not infer that an older reference document is free of errors.

Do not infer that all historical errata have been incorporated into the available reference manuals.

### 6.6 Functional safety evidence

The functional safety field shall identify the evidence generated by the documented implementation.

Examples include:

- Architectural specification traceability.
- Requirements traceability.
- Configuration management.
- Instruction encoding verification.
- Instruction decoding verification.
- Negative feature verification.
- Data representation verification.
- ABI verification.
- Relocation verification.
- Register allocation verification.
- Scheduling model verification.
- Error detection.
- Regression testing.

Use the actual evidence category applicable to the implementation.

Do not indiscriminately attach standards clause numbers to unrelated code.

## 7. Double Reference Verification Status

Every applicable source code unit shall have an explicit reference assessment.

| Status | Definition |
|---|---|
| DUAL_MATCH | Both manufacturer references support the implementation. |
| DUAL_PARTIAL | Both references support portions of the implementation, but coverage is incomplete. |
| DUAL_CONFLICT | The references contain conflicting information. |
| SINGLE_NXP | Only NXP/Freescale evidence is available. |
| SINGLE_ST | Only STMicroelectronics evidence is available. |
| OTHER_AUTHORITY | Another controlled specification governs the implementation. |
| IMPLEMENTATION_DERIVED | LLVM implementation detail derived from documented architectural requirements. |
| UNVERIFIED | Available evidence has not been adequately assessed. |
| N/A | Architectural referencing is not applicable, with justification. |

Only DUAL_MATCH shall count toward completed dual-manufacturer corroboration.

Two documents originating from the same underlying technical specification may count as dual-publication corroboration but shall not automatically count as independent verification.

Record common document lineage where identifiable.

## 8. Scope of Source Code Review

The review shall not be limited to C++ functions.

Inventory all applicable source code units, including:

- Functions.
- Class methods.
- Constructors and destructors.
- Function templates.
- Inline functions.
- Lambda expressions with architectural behavior.
- Classes and structures.
- Enumerations.
- Constants.
- Lookup tables.
- Register definitions.
- Bit masks.
- Instruction definitions.
- Instruction aliases.
- TableGen multiclasses.
- TableGen instruction patterns.
- Processor feature definitions.
- Processor scheduling models.
- Assembler parser logic.
- Disassembler logic.
- Instruction encoding and decoding.
- LLVM IR intrinsics.
- Clang builtins.
- Target lowering.
- Instruction selection.
- Register allocation restrictions.
- Calling conventions.
- ELF attributes.
- ELF relocation definitions.
- Linker handling.
- Driver logic.
- Runtime support.
- Linker scripts.
- Test cases.
- Source code generators.

Significant architectural logic within a function shall also have localized references where the function-level header is insufficient.

Examples include individual instruction encodings, register bitfields, relocation calculations, scheduling latency values, and exception handling rules.

Generated files shall be documented through their canonical generator and input specification. Do not manually edit generated outputs unless the repository explicitly requires it.

## 9. Execution Order

### Phase 0: Establish the baseline

Perform a complete inventory before making implementation documentation changes.

Identify:

- Applicable source files.
- Applicable source code units.
- Existing documented units.
- Missing documentation.
- Existing single-source references.
- Existing dual-source references.
- Existing requirement links.
- Existing verification links.
- Missing source documents.
- Unresolved architectural questions.

Record the baseline results.

### Phase 1: Common Book E architecture

Begin with shared architecture definitions and architectural foundations.

Cover:

- Register definitions.
- Processor execution model.
- Instruction representation.
- Endianness.
- Arithmetic and logical behavior.
- Condition registers.
- Special-purpose registers.
- Branch behavior.
- Memory operations.
- Exception behavior where relevant to the compiler.
- Synchronization instructions.
- Privileged instructions.
- Architectural restrictions.

Cross-reference the supplied Book E documents against RM0004.

### Phase 2: e200 processor definitions

Review every exact e200 core currently supported by the repository.

Verify:

- Core naming.
- Processor aliases.
- Instruction availability.
- Feature availability.
- Core revision differences.
- Register availability.
- Supported instruction encodings.
- Optional APUs.
- Scheduling behavior.
- Pipeline characteristics.
- Device-to-core mappings.

Do not extrapolate one core's capabilities to another.

### Phase 3: Instruction set extensions

Review:

- VLE.
- SPE.
- SPE2.
- EFPU.
- EFPU2.
- LSP.
- Other implemented architecture extensions.

Verify individual instructions and architectural constraints against applicable controlled documents.

### Phase 4: Compiler implementation

Review:

- LLVM target backend.
- Machine code infrastructure.
- Clang target implementation.
- Integrated assembler.
- Disassembler.
- Instruction selection.
- Optimization restrictions.
- ABI handling.
- Code generation.
- Register allocation.
- Scheduling models.

### Phase 5: Binary tools and runtime

Review applicable:

- LLD implementations.
- ELF relocations.
- Object file handling.
- LLVM binary utilities.
- Runtime libraries.
- Startup code.
- Linker scripts.
- Compiler driver behavior.

### Phase 6: Verification infrastructure

Normalize the documentation of applicable test cases.

Establish traceability between:

1. Architectural specification.
2. Derived requirement.
3. Source code implementation.
4. Verification test.
5. Verification result.
6. Git commit.
7. Independent review record.

### Phase 7: Final qualification gap analysis

Produce an auditable report identifying completed evidence and all remaining gaps.

## 10. Mandatory Per-Function Workflow

Within each source file, work from the top of the file toward the bottom.

Do not skip undocumented or apparently trivial functions.

For each source code unit:

1. Read the existing implementation.
2. Identify its purpose.
3. Identify its architectural dependencies.
4. Locate applicable requirements.
5. Locate the NXP/Freescale reference.
6. Locate the STMicroelectronics reference.
7. Inspect the actual referenced pages.
8. Compare both technical descriptions.
9. Compare the source code against both descriptions.
10. Check applicable core and silicon revisions.
11. Review applicable errata.
12. Identify existing verification tests.
13. Record any missing verification coverage.
14. Normalize the documentation header.
15. Add localized comments where necessary.
16. Verify the source code diff.
17. Confirm that no executable implementation has changed.
18. Perform applicable verification checks.
19. Create one atomic Git commit.
20. Continue to the next source code unit.

Do not normalize multiple functions before creating their individual commits.

## 11. Architectural Discrepancy Handling

If the implementation differs from the reference material, do not silently correct it during a documentation commit.

Create a tracked discrepancy containing:

- Source file.
- Function or source code unit.
- Affected architectural behavior.
- Exact processor applicability.
- Current implementation.
- Expected implementation.
- NXP/Freescale reference.
- STMicroelectronics reference.
- Relevant errata.
- Potential failure mode.
- Potential downstream impact.
- Existing verification coverage.
- Proposed corrective action.
- Resolution status.

Possible failure modes include incorrect instruction generation, incorrect instruction decoding, illegal instruction generation, ABI corruption, register corruption, incorrect relocations, and incorrect timing assumptions.

The documentation commit shall accurately identify the discrepancy.

Functional remediation shall occur in a separate atomic change with corresponding verification evidence.

## 12. Atomic Git Commit Policy

The project shall enforce exceptionally granular commits.

**One source code unit. One documentation change. One commit.**

If `e200.cpp` contains 100 functions requiring documentation normalization, the expected result is 100 individual function documentation commits.

Additional commits may be required for non-function architectural definitions, discrepancy records, and separately approved corrective actions.

The following are prohibited:

- Entire-file documentation commits containing multiple functions.
- Entire-directory documentation commits.
- Combining unrelated instructions.
- Combining unrelated architectural constants.
- Combining documentation changes with functional changes.
- Unrelated whitespace normalization.
- Unrelated source formatting.
- Unrelated refactoring.
- Squashing the resulting engineering history.

Commit automation is permitted only if the one-unit-per-commit policy remains intact.

Use explicit file staging.

Do not indiscriminately use `git add -A`.

Do not include unrelated working-tree changes.

Do not rewrite historical commits.

## 13. Mandatory Git Commit Message Template

The existing repository commit message format remains authoritative.

Extend its required message body and trailers with the following engineering evidence, using the existing conventions.

```text
[PowerPC][e200][NFC] Document <qualified-symbol>

Normalize the engineering documentation for
<qualified-symbol>.

Describe the architectural behavior and establish
traceability to the applicable reference material.

Scope:
  File: <repository-relative path>
  Symbol: <fully qualified source code unit>
  Change: Documentation only
  Functional change: None

Requirements:
  <existing requirement IDs or explicit status>

References:
  NXP/Freescale:
    <exact document filename>
    <revision and publication date>
    <section, printed page, PDF page, table>

  STMicroelectronics:
    <exact document filename>
    <revision and publication date>
    <section, printed page, PDF page, table>

Applicability:
  <architecture, exact cores, restrictions>

Errata:
  <applicable errata or assessment status>

Reference Assessment:
  <DUAL_MATCH or other applicable status>

Verification:
  <commands actually executed>
  <actual verification results>
  <test identifiers>
  <verification evidence location if applicable>

Functional Safety:
  Target application: ASIL-D / SIL 4
  ISO 26262:2018: <applicable evidence mapping>
  IEC 61508:2010: <applicable evidence mapping>
  Evidence: <evidence generated by this commit>
  Qualification status: Supporting evidence only

Review:
  Technical review: <actual status>
  Independent review: <actual status>

Known Gaps:
  <tracked gaps or none identified>

Change-Impact: <assessed impact>
Reference-Status: <assessment status>
Safety-Target: ASIL-D/SIL-4
```

Use `[NFC]` only when no functional change has been demonstrated.

If documentation reveals an architectural defect, record it in Known Gaps and link its discrepancy identifier.

Never fabricate test execution, reviewer identity, reviewer approval, qualification status, or standards compliance.

Include any existing mandatory Git trailers, author attribution, or sign-off requirements.

## 14. Non-Functional Change Verification

Every documentation-only commit shall demonstrate that it does not alter the compiler's intended executable behavior.

Where applicable, verify:

- No changes to executable source tokens.
- No changes to instruction encoding.
- No changes to instruction decoding.
- No changes to target feature definitions.
- No changes to scheduling data.
- No changes to ABI behavior.
- No changes to generated tables.
- No changes to relocation behavior.
- No changes to test expectations.

Use language-aware comparison tools where practical.

A simplistic regular-expression comment stripper shall not be accepted as the sole verification mechanism.

Account for:

- C and C++ preprocessing.
- `__LINE__` and related constructs.
- Debug information.
- Source location metadata.
- Generated documentation.
- TableGen processing.
- Build reproducibility.
- Language-specific comment behavior.

Run appropriate focused checks for each commit.

Run broader build and regression suites at defined file, subsystem, and release checkpoints.

Record exactly which checks were performed for each commit.

Do not claim that a test passed if it was not executed.

## 15. Agentic Coding Provenance

Agentic coding systems are permitted development tools.

Their output shall be subject to the same engineering controls as human-authored source code.

The following shall not constitute technical evidence:

- An AI-generated assertion.
- An AI-generated reference without source verification.
- A plausible explanation.
- An unverified page number.
- A statement that an implementation appears correct.
- Agreement between multiple AI models without supporting evidence.

Where agentic systems participate in the review, record relevant provenance in accordance with repository policy.

AI-generated review may supplement verification but shall not be represented as an independent human assessment.

Human approval shall be recorded only when an authorized human has actually approved the work.

The use of agentic coding systems shall also be included in the applicable software development tool assessment.

## 16. Automated Traceability Infrastructure

Develop repository-native tooling to inventory source code documentation.

The tooling shall identify:

- Missing documentation headers.
- Malformed documentation headers.
- Missing reference fields.
- Invalid reference document paths.
- Missing document revisions.
- Missing publication dates.
- Missing page numbers.
- Out-of-range page numbers.
- Missing requirements.
- Invalid requirement identifiers.
- Missing verification references.
- Invalid verification references.
- Unresolved errata.
- Single-source implementations.
- Conflicting reference material.
- Unresolved architectural discrepancies.

Where practical, use LLVM or Clang parsing infrastructure rather than regular expressions for source code unit discovery.

Produce machine-readable and human-readable reports.

Automated validation of a reference's existence shall not be confused with technical validation of the referenced content.

## 17. Project Deliverables

Integrate the following work products into the repository's existing documentation and requirements infrastructure.

- Double Reference project plan.
- Controlled reference material manifest.
- Source code unit inventory.
- Requirements traceability matrix.
- Dual-reference coverage matrix.
- Per-core architectural applicability matrix.
- Reference discrepancy register.
- Errata applicability matrix.
- Verification coverage matrix.
- Independent review register.
- Functional safety qualification gap register.
- Documentation normalization checker.
- Continuous integration checks.
- Final Double Reference engineering report.

Do not create a competing requirements management system if the repository already has one.

## 18. Continuous Integration

Establish automated checks to prevent regression after normalization.

New or modified applicable source code shall not be accepted without:

- A valid documentation header.
- Required architectural references.
- Explicit reference assessment.
- Applicable requirements linkage.
- Applicability assessment.
- Errata assessment.
- Verification linkage or explicitly tracked verification gap.

During migration, existing undocumented code may be tracked in a controlled baseline.

The number of undocumented source code units shall not increase.

Approved exceptions shall remain visible in the qualification gap register.

## 19. Definition of Done

Project Double Reference shall be considered complete only when:

- Every in-scope source code unit has a normalized documentation header.
- Every Book E implementation has been assessed against both manufacturer reference sets.
- Every available applicable dual reference has been verified.
- Every applicable core revision has been assessed.
- Every missing requirement has been identified.
- Every architectural discrepancy has been recorded and dispositioned.
- Every applicable errata document has been assessed.
- Every verification gap has been identified.
- Every documentation change has an individual atomic Git commit.
- Automated documentation regression checks are operational.
- All unresolved qualification gaps remain explicitly visible.
- Independent review status is accurately recorded.

Documentation normalization completion, dual-reference coverage, independent verification completion, and formal tool qualification shall be reported as separate milestones.

Do not declare the compiler qualified solely because Project Double Reference is complete.

## 20. Final Execution Directive

Start at the beginning of the first source file in the established project inventory.

Read the first applicable source code unit.

Understand it.

Find the requirements.

Find the authoritative documentation.

Find the corroborating documentation.

Verify the implementation.

Normalize the comments.

Verify the change.

Create the atomic commit.

Proceed to the next source code unit.

Repeat until the entire defined scope has been assessed.

Do not sacrifice engineering evidence quality to increase execution speed.

Do not hide missing information.

Do not guess.

Trust, but verify.
