<!-- Execution note. The charter text below is unchanged.
The controlled collection in this repository is e200_references/.
Section 7 uses the word reference/ for that collection.
The in-tree reference/ directory is the superseded library and is not cited.
Execution steps are plans/single-reference/execution-plan.md.
This file does not declare ISO 26262 or IEC 61508 compliance.
-->

# Project Single Reference
## e200 Core Instruction Set Documentation Normalization

## 1. Burning Platform

The LLVM e200/EABI/VLE compiler project has been developed incrementally by multiple contributors using a combination of traditional engineering, manual programming, and agentic coding practices.

Consequently, core-specific implementations contain varying levels of documentation, architectural justification, requirements traceability, and verification evidence.

Many implementations were developed directly from processor reference manuals, but the relationship between those manuals and the resulting source code was not consistently recorded.

Project Single Reference shall systematically reconstruct and normalize this engineering evidence.

Every core-specific instruction, feature, architectural restriction, and implementation decision shall be traceable to authoritative technical reference material.

Unlike Project Double Reference, this project requires a minimum of one authoritative reference for each architectural assertion.

The absence of a second manufacturer's reference manual shall not prevent completion of an otherwise adequately documented implementation.

The long-term objective is to support formal compiler tool qualification for applications developed to ISO 26262 ASIL-D and IEC 61508 SIL 4.

## 2. Project Objectives

- Normalize all core-specific source code documentation.
- Document every implemented e200 instruction.
- Document every implemented instruction encoding.
- Document every processor feature.
- Document every processor-specific architectural restriction.
- Document every core-specific register.
- Document every core-specific instruction scheduling assumption.
- Establish exact processor revision applicability.
- Establish requirements traceability.
- Establish verification traceability.
- Identify undocumented architectural assumptions.
- Identify unsupported or incorrectly implemented instructions.
- Identify missing reference material.
- Identify discrepancies between implementation and reference material.
- Establish an auditable Git history.
- Generate supporting evidence for functional safety tool qualification.

This is primarily a documentation and engineering verification project.

Functional remediation shall occur through separate, explicitly identified changes.

## 3. Mandatory Repository Instructions

Before beginning:

1. Read all applicable `.cursor/rules/`.
2. Read `CLAUDE.md`, `AGENTS.md`, and applicable repository instructions.
3. Read the existing Git commit message template.
4. Inventory existing requirements under `reqs/`, where applicable.
5. Inventory all available documentation under `reference/`.
6. Identify the existing LLVM upstream baseline.
7. Identify all downstream e200-specific changes.
8. Record the starting Git commit SHA.
9. Identify existing test and verification infrastructure.
10. Review the documentation schema established by Project Double Reference.

All existing repository instructions remain applicable.

All changes shall follow idiomatic LLVM development practices.

Do not create a competing documentation, requirements, or verification infrastructure.

Where possible, reuse infrastructure developed by Project Double Reference.

## 4. Relationship to Project Double Reference

Project Double Reference governs common Book E architectural implementations.

Project Single Reference governs processor-specific implementations and instruction set extensions.

The distinction shall be based on the technical authority governing the implementation.

| Implementation | Governing project |
|---|---|
| Common Book E arithmetic behavior | Double Reference |
| Common Book E register semantics | Double Reference |
| Core-specific register availability | Single Reference |
| Core-specific instruction availability | Single Reference |
| Core-specific VLE implementation | Single Reference |
| Core-specific SPE implementation | Single Reference |
| Core-specific SPE2 implementation | Single Reference |
| EFPU and EFPU2 implementations | Single Reference |
| LSP implementations | Single Reference |
| Core-specific pipeline behavior | Single Reference |
| Core-specific instruction scheduling | Single Reference |
| Core-specific architectural restrictions | Single Reference |
| Device-to-core mapping | Single Reference |

A source code unit may contain references governed by both projects.

Do not remove existing dual-reference documentation.

Do not downgrade existing verified references to satisfy the minimum single-reference requirement.

## 5. Processor Scope

Inventory every e200 core implemented or declared by the repository.

This includes all supported exact implementations belonging to the following families:

- e200z0
- e200z0h
- e200z1
- e200z2
- e200z3
- e200z4
- e200z6
- e200z7

The family list is a discovery starting point, not an assertion that every listed family is currently supported.

Discover additional cores directly from the repository and controlled reference material.

Examples of exact core identifiers requiring individual assessment, where supported, include:

- e200z210n3
- e200z424
- e200z4251n3
- e200z425Bn3
- e200z446n3
- e200z710n3
- e200z720n3
- e200z759n3
- e200z760

Do not assume that these names are interchangeable.

Do not assume that cores sharing a family designation implement identical instruction sets.

Do not infer instruction availability from core numbering.

Do not introduce generalized processor aliases that conceal architectural differences.

The exact reference manual shall determine the exact supported architecture.

## 6. Instruction Set Scope

Every applicable instruction set and architectural extension shall be assessed.

### 6.1 Base architecture

- Core-specific Book E implementation.
- Supported PowerPC instructions.
- Unsupported PowerPC instructions.
- Optional architectural instructions.
- Privileged instruction availability.
- Implementation-defined architectural behavior.

### 6.2 Variable Length Encoding

- VLE 16-bit instructions.
- VLE 32-bit instructions.
- Instruction encodings.
- Immediate operand restrictions.
- Register operand restrictions.
- Branch displacement restrictions.
- Instruction aliases.
- Instruction selection restrictions.
- Encoding and decoding behavior.
- Core-specific VLE availability.

### 6.3 Signal Processing Extensions

- SPE.
- SPE2.
- Vector operations.
- Scalar operations.
- Multiply-accumulate operations.
- Saturation behavior.
- Accumulator behavior.
- Status register behavior.
- Instruction-specific architectural side effects.

### 6.4 Embedded Floating-Point Units

- EFPU.
- EFPU2.
- Supported floating-point representations.
- Arithmetic operations.
- Rounding behavior.
- Exception behavior.
- Status register behavior.
- Core-specific instruction availability.

### 6.5 Lightweight Signal Processing

- LSP instructions.
- Instruction encoding.
- Load and store operations.
- Multiply-accumulate operations.
- Operand restrictions.
- Architectural side effects.
- Core-specific availability.

### 6.6 Additional implementation features

- Special-purpose registers.
- Processor identification registers.
- Cache-related instructions.
- Memory synchronization instructions.
- Memory protection instructions.
- Memory management instructions.
- Debug-related instructions.
- Exception-related instructions.
- Optional auxiliary processing units.

Only features relevant to the compiler and associated toolchain qualification scope shall require implementation evidence.

Do not expand the project into processor emulation or peripheral simulation.

## 7. Controlled Reference Material

All technical references shall originate from controlled documentation available under `reference/`.

Acceptable authoritative references include:

- NXP core reference manuals.
- Freescale core reference manuals.
- STMicroelectronics core reference manuals.
- Original architectural IP specifications.
- Device reference manuals.
- Architecture programming manuals.
- Instruction set architecture specifications.
- Auxiliary processing unit specifications.
- Official technical errata.
- Official ABI specifications.
- Official application notes where they provide authoritative implementation requirements.

Examples of potentially applicable documents include:

- Individual e200 Core Reference Manuals.
- VLE Programming Environments Manual.
- SPE Programming Interface Manual.
- SPE2 Programming Interface Manual.
- SPE2 Auxiliary Processing Unit Reference Manual.
- EFPU and EFPU2 reference manuals.
- LSP Auxiliary Processing Unit Reference Manual.
- Device-specific reference manuals.
- Core-specific and device-specific errata.

The exact filenames, revisions, and document numbers shall be discovered from the local reference collection.

Never fabricate reference filenames or document numbers.

### 7.1 Reference hierarchy

When documenting an instruction, distinguish between the following authorities:

| Reference type | Governing information |
|---|---|
| Architecture specification | Instruction semantics |
| Instruction extension specification | Extension-specific semantics and encoding |
| Core reference manual | Availability and implementation restrictions |
| Device reference manual | Device integration and core identification |
| Errata | Corrections to otherwise applicable documentation |
| ABI specification | Calling conventions and binary interoperability |

A single authoritative reference is the minimum for each architectural assertion, not a maximum number of references per source code unit.

For example, an SPE2 instruction may require one reference establishing its encoding and another establishing that the specific processor core implements SPE2.

Both references may originate from the same manufacturer.

This satisfies the Single Reference project requirements.

### 7.2 Reference configuration management

Maintain the following metadata for every controlled document:

- Exact filename.
- Repository-relative path.
- Document title.
- Original issuing organization.
- Document number.
- Revision.
- Publication date.
- Acquisition date, where known.
- Source URL, where known.
- SHA-256 checksum.
- Applicable processor cores.
- Applicable processor revisions.
- Applicable instruction sets.
- Applicable silicon revisions.
- Known errata.
- Superseding documents.

Do not silently substitute reference manual revisions.

A change to a controlled reference document shall initiate an impact assessment identifying affected source code units.

## 8. Mandatory Source Code Documentation Header

Every applicable source code unit shall have a normalized engineering documentation header immediately preceding it.

The logical documentation schema shall remain compatible with Project Double Reference.

For C and C++, use LLVM-compatible documentation comments.

```cpp
/// <Plain English explanation. Maximum three sentences.>
///
/// Requirements:
///   <Requirement identifiers or explicit status>
///
/// References:
///   <Issuing organization>:
///     <Exact PDF filename>
///     <Revision>, <Publication date>
///     Section <section>, p. <printed page>
///     PDF p. <physical page>
///     <Table, figure, or instruction mnemonic>
///
/// Applicability:
///   <Exact processor core identifiers>
///   <Applicable instruction set or extension>
///   <Implementation restrictions>
///
/// Errata:
///   <Applicable errata or assessment status>
///
/// Reference Assessment:
///   <Single-reference assessment status>
///
/// Verification:
///   <Test identifiers, paths, or verification status>
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: <Applicable evidence categories>
///   Review: <Actual review status>
```

Adapt the same logical schema to the native comment syntax of:

- C.
- C++.
- TableGen.
- Assembly.
- Python.
- CMake.
- Shell scripts.
- Linker scripts.
- LLVM IR.
- Test specifications.
- Other applicable source formats.

Do not modify upstream copyright or license headers.

### 8.1 Instruction definition example

The following is an illustrative template. All placeholders shall be replaced with verified information.

```cpp
/// Defines the binary encoding of <instruction>.
/// Restricts the instruction to processor cores that
/// implement the required instruction set extension.
///
/// Requirements:
///   <Existing requirement identifier>
///
/// References:
///   <Issuing organization>:
///     <Instruction set reference manual.pdf>
///     Rev. <revision>, <publication date>
///     Section <section>, p. <printed page>
///     PDF p. <physical page>
///     Instruction: <mnemonic>
///
/// Applicability:
///   Core: <Exact core identifier>
///   Extension: <Instruction set extension>
///
/// Errata:
///   <Verified assessment>
///
/// Reference Assessment:
///   SINGLE_VERIFIED
///
/// Verification:
///   <Encoding test>
///   <Decoding test>
///   <Unsupported processor negative test>
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Instruction encoding and feature traceability.
///   Review: <Actual review status>
```

### 8.2 Plain English description

The description shall:

- Be written at approximately an eighth-grade reading level.
- Contain no more than three sentences.
- Explain what the implementation does.
- Explain why it exists when necessary.
- Identify important restrictions.
- Avoid unnecessarily complicated language.
- Avoid merely restating the programming syntax.

Explain the current engineering behavior rather than the historical act of implementing it.

### 8.3 Requirements

Use existing repository requirement identifiers.

Do not invent identifiers.

If an architectural requirement has not been formally allocated, record:

```cpp
/// Requirements:
///   MISSING - Derived architectural requirement
///   requires formal allocation.
```

If no requirement independently applies, record:

```cpp
/// Requirements:
///   N/A - Internal LLVM implementation detail.
///   Does not independently define processor behavior.
```

All missing requirements shall be recorded in the existing requirements or qualification gap infrastructure.

### 8.4 Reference precision

A reference shall identify the smallest practical portion of the document supporting the implementation.

Include:

- Exact PDF filename.
- Issuing organization.
- Document number, where available.
- Revision.
- Publication date.
- Section number.
- Printed page number.
- Physical PDF page number, counted from one.
- Table number, figure number, equation, or instruction mnemonic where applicable.

A reference to an entire manual is insufficient.

A reference shall directly support the architectural assertion.

Do not assign references based solely on matching terminology.

### 8.5 Applicability

Every core-specific implementation shall identify its exact architectural applicability.

Identify:

- Exact core name.
- Core revision.
- Instruction set.
- Required architectural extensions.
- Required processor features.
- Applicable silicon restrictions.
- Unsupported configurations.

Do not use a generalized family designation when individual core implementations differ.

### 8.6 Errata

Every architectural implementation shall include an errata assessment.

Acceptable statuses:

| Status | Definition |
|---|---|
| APPLICABLE | Relevant errata identified and referenced. |
| NONE_IDENTIFIED | Applicable controlled errata reviewed. |
| NOT_ASSESSED | Errata review remains outstanding. |
| UNAVAILABLE | Required errata documentation is missing. |
| N/A | Errata do not apply, with justification. |

Where errata modify instruction behavior or availability, explicitly reference both the original specification and the applicable erratum.

Do not assume that the available reference manual incorporates every known erratum.

## 9. Reference Assessment Status

Every applicable implementation shall have an explicit reference assessment.

| Status | Definition |
|---|---|
| SINGLE_VERIFIED | Authoritative documentation supports the implementation. |
| MULTI_VERIFIED | Multiple authoritative documents support the implementation. |
| DUAL_MATCH | Both manufacturers' documentation supports the implementation. |
| SINGLE_PARTIAL | Available documentation supports only part of the implementation. |
| SOURCE_CONFLICT | Available documents contradict each other. |
| SOURCE_MISSING | Required authoritative documentation is unavailable. |
| IMPLEMENTATION_MISMATCH | Implementation differs from documented behavior. |
| IMPLEMENTATION_DERIVED | LLVM implementation is derived from documented architectural requirements. |
| UNVERIFIED | Reference assessment remains incomplete. |
| N/A | Architectural referencing does not apply, with justification. |

SINGLE_VERIFIED is sufficient to satisfy the minimum source corroboration objective of Project Single Reference.

MULTI_VERIFIED and DUAL_MATCH shall be retained where available.

IMPLEMENTATION_DERIVED requires a documented engineering rationale and verification of the derived behavior.

Reference assessment shall remain separate from independent review and test execution status.

## 10. Source Code Units

The project shall not be limited to C++ functions.

Inventory every applicable:

- Function.
- Class method.
- Constructor.
- Destructor.
- Function template.
- Lambda containing architectural logic.
- Class.
- Structure.
- Enumeration.
- Constant.
- Lookup table.
- Instruction definition.
- Instruction alias.
- Instruction encoding.
- Register definition.
- Register bitfield.
- Bit mask.
- TableGen record.
- TableGen multiclass.
- TableGen instruction pattern.
- Processor feature definition.
- Processor definition.
- Scheduling model.
- Instruction latency definition.
- Execution resource definition.
- LLVM intrinsic.
- Clang builtin.
- Instruction selection rule.
- Assembler parser rule.
- Disassembler decoder rule.
- Compiler diagnostic.
- Core-specific ABI implementation.
- Source code generator.
- Verification test.

Significant architectural logic inside a function shall receive localized references where the function-level reference is insufficient.

Generated code shall be traced through its canonical input specification and generator.

Do not manually modify generated outputs unless required by existing repository policy.

## 11. Instruction Census

Create a complete instruction inventory for every exact supported processor core.

For each instruction, record:

- Canonical mnemonic.
- Instruction aliases.
- Instruction set.
- Instruction width.
- Opcode.
- Encoding mask.
- Operand fields.
- Immediate restrictions.
- Register restrictions.
- Architectural side effects.
- Required processor features.
- Applicable cores.
- Unsupported cores.
- Reference document.
- Reference page.
- Applicable errata.
- LLVM implementation location.
- Assembler implementation status.
- Disassembler implementation status.
- Code generation implementation status.
- Intrinsic availability, where applicable.
- Verification test coverage.

Compare the inventory against the existing implementation.

Every instruction defined by the applicable architectural specification shall receive an explicit implementation disposition.

Acceptable dispositions:

- Implemented and verified.
- Implemented but verification incomplete.
- Partially implemented.
- Not implemented.
- Architecturally unsupported.
- Outside qualification scope.
- Blocked by missing reference material.

Do not confuse absence from the current LLVM implementation with absence from the processor architecture.

## 12. Core Feature Matrix

Create or update the existing processor feature matrix.

Every exact core shall be independently assessed for:

- Supported instruction encodings.
- Book E support.
- Classic PowerPC instruction availability.
- VLE support.
- SPE support.
- SPE2 support.
- EFPU support.
- EFPU2 support.
- LSP support.
- Register availability.
- Accumulator availability.
- Special-purpose registers.
- Architectural restrictions.
- Instruction scheduling behavior.
- Pipeline resources.
- Relevant errata.

Every populated architectural capability shall be traceable to its governing reference.

Unsupported and unknown capabilities shall be represented differently.

Unknown shall never be interpreted as unsupported or supported.

## 13. Processor Scheduling Documentation

Core-specific scheduling implementations require particular attention.

Every processor scheduling model shall document the source of its:

- Pipeline depth.
- Instruction issue width.
- Execution units.
- Functional unit availability.
- Instruction latency.
- Instruction throughput.
- Load latency.
- Store behavior.
- Branch penalties.
- Interlocks.
- Resource conflicts.
- Dual-issue restrictions.
- Instruction pairing restrictions.
- Serialization requirements.

Where LLVM requires a scheduling parameter that is not directly specified in the reference material, document:

1. The missing architectural parameter.
2. The documented facts available.
3. The engineering rationale used to derive the parameter.
4. The assumptions made.
5. The verification method.
6. The limitations of the resulting model.

Do not present inherited LLVM defaults as documented processor behavior.

An undocumented scheduling assumption shall become a tracked engineering gap.

Compiler scheduling models shall not be represented as cycle-accurate processor timing models without appropriate verification evidence.

## 14. Execution Order

### Phase 0: Baseline and inventory

Inventory:

- Every supported exact core.
- Every applicable reference manual.
- Every instruction set.
- Every applicable source file.
- Every applicable source code unit.
- Existing requirements.
- Existing verification tests.
- Existing architectural comments.
- Existing documentation gaps.

Record the starting baseline.

### Phase 1: Core identification

Normalize documentation for:

- Processor names.
- Processor definitions.
- Processor aliases.
- Processor feature flags.
- Device-to-core mappings.
- Core revision distinctions.

### Phase 2: Register architecture

Normalize documentation for:

- General-purpose registers.
- Special-purpose registers.
- Condition registers.
- Status registers.
- Accumulators.
- Extension-specific registers.
- Register availability restrictions.
- Register allocation restrictions.

### Phase 3: Instruction definitions

Normalize all core-specific instruction definitions.

Proceed through source files from top to bottom.

Document each instruction or independently meaningful instruction definition individually.

### Phase 4: Instruction set extensions

Assess all implemented:

- VLE.
- SPE.
- SPE2.
- EFPU.
- EFPU2.
- LSP.
- Additional architectural extensions.

### Phase 5: Encoding and decoding

Normalize:

- Instruction encoders.
- Instruction decoders.
- Operand parsers.
- Operand constraints.
- Immediate field handling.
- Register field handling.
- Instruction aliases.
- Unsupported instruction diagnostics.

### Phase 6: Compiler implementation

Normalize:

- Target lowering.
- Instruction selection.
- LLVM intrinsics.
- Clang builtins.
- Register allocation.
- Architectural optimization restrictions.
- Core-specific ABI handling.
- Machine code generation.

### Phase 7: Scheduling models

Normalize every processor scheduling model.

Identify documented parameters and derived assumptions.

### Phase 8: Verification infrastructure

Normalize all applicable tests.

Establish traceability between requirements, architectural references, implementation, and test results.

### Phase 9: Qualification gap analysis

Produce the final reference coverage assessment and remaining engineering gap register.

## 15. Mandatory Per-Unit Workflow

For every applicable source code unit:

1. Read the current implementation.
2. Understand its engineering purpose.
3. Identify the applicable processor cores.
4. Identify the applicable instruction sets.
5. Identify existing requirements.
6. Locate the authoritative reference material.
7. Inspect the actual referenced pages.
8. Verify instruction semantics.
9. Verify instruction encoding, where applicable.
10. Verify architectural availability.
11. Verify architectural restrictions.
12. Assess applicable errata.
13. Identify existing verification tests.
14. Identify missing verification coverage.
15. Normalize the documentation header.
16. Add localized references where necessary.
17. Review the source code diff.
18. Confirm that executable behavior has not been unintentionally modified.
19. Execute applicable verification checks.
20. Create one atomic Git commit.
21. Continue to the next source code unit.

Do not document multiple functions before committing the first completed function.

Work from the top of each source file toward the bottom.

Do not skip difficult or poorly documented implementations.

## 16. Missing Reference Material

If the authoritative reference manual cannot be located, do not guess.

Record:

- Exact processor core.
- Exact core revision.
- Instruction or feature requiring documentation.
- Required document title, if identifiable.
- Required document number, if identifiable.
- Required revision, if identifiable.
- Known issuing organization.
- Existing partial references.
- Source code location.
- Engineering impact.
- Verification limitations.

Assign SOURCE_MISSING or SINGLE_PARTIAL as appropriate.

Continue with unrelated source code units.

Missing references shall block the qualification closure of the affected implementation, not the entire documentation effort.

Do not use AI-generated descriptions, forum posts, or undocumented compiler behavior as substitutes for authoritative architectural specifications.

## 17. Implementation Discrepancies

If the existing implementation differs from the authoritative reference, record a formal discrepancy.

The discrepancy shall include:

- Source file.
- Source code unit.
- Exact processor applicability.
- Instruction mnemonic, where applicable.
- Current implementation.
- Documented expected behavior.
- Exact reference.
- Relevant errata.
- Potential failure mode.
- Potential downstream consequences.
- Existing verification coverage.
- Proposed corrective action.
- Resolution status.

Possible failure modes include:

- Incorrect instruction encoding.
- Incorrect instruction decoding.
- Incorrect instruction selection.
- Generation of unsupported instructions.
- Incorrect register allocation.
- Incorrect architectural side effects.
- Incorrect floating-point behavior.
- Incorrect saturation behavior.
- Incorrect ABI behavior.
- Incorrect instruction scheduling.

Do not silently correct the implementation during documentation normalization.

Functional corrective actions shall occur through separate atomic commits with appropriate regression tests.

## 18. Atomic Git Commit Policy

The project shall enforce the following rule:

**One source code unit. One documentation change. One commit.**

Examples:

| Source code units | Expected documentation commits |
|---|---:|
| 100 C++ functions | 100 |
| 250 instruction definitions | 250 |
| 32 independent register definitions | 32 |
| 15 independent processor definitions | 15 |
| 40 independent instruction selection rules | 40 |
| 20 independent scheduling definitions | 20 |

If a shared TableGen construct represents multiple instructions through one canonical source definition, document the canonical definition once and trace every generated instruction to it.

Do not introduce artificial source duplication solely to increase commit granularity.

The following are prohibited:

- Entire-file normalization commits covering multiple independent source code units.
- Entire-directory normalization commits.
- Combining unrelated instruction definitions.
- Combining documentation and functional changes.
- Unrelated whitespace changes.
- Unrelated formatting changes.
- Unrelated refactoring.
- Squashing the resulting engineering history.
- Rewriting historical commits.

Use explicit staging.

Do not use indiscriminate `git add -A`.

Do not include unrelated working-tree changes.

Commit automation is permitted provided that every individual commit satisfies the documentation and verification requirements.

## 19. Mandatory Git Commit Message Template

The existing repository commit message conventions remain authoritative.

Extend the existing template with the following engineering information.

```text
[PowerPC][e200][NFC] Document <qualified-symbol>

Normalize the engineering documentation for
<qualified-symbol>.

Establish traceability between the existing implementation
and the applicable processor core reference material.

Scope:
  File: <repository-relative path>
  Symbol: <qualified source code unit>
  Core: <exact core identifier>
  Instruction Set: <architecture or extension>
  Change: Documentation only
  Functional change: None

Requirements:
  <Requirement identifiers or explicit status>

References:
  <Issuing organization>:
    <Exact PDF filename>
    <Document number>
    <Revision and publication date>
    <Section, printed page, PDF page>
    <Table, figure, or instruction mnemonic>

Applicability:
  <Exact processor core revisions>
  <Required architectural features>
  <Applicable restrictions>

Errata:
  <Applicable errata or assessment status>

Reference Assessment:
  <SINGLE_VERIFIED or other applicable status>

Verification:
  <Commands actually executed>
  <Actual verification results>
  <Relevant test identifiers>

Functional Safety:
  Target application: ASIL-D / SIL 4
  ISO 26262:2018: <Applicable evidence mapping>
  IEC 61508:2010: <Applicable evidence mapping>
  Evidence: <Evidence produced by this commit>
  Qualification status: Supporting evidence only

Review:
  Technical review: <Actual status>
  Independent review: <Actual status>

Known Gaps:
  <Tracked gaps or none identified>

Change-Impact: <Assessed impact>
Reference-Status: <Assessment status>
Safety-Target: ASIL-D/SIL-4
```

Use `[NFC]` only after demonstrating that the change does not alter intended executable behavior.

Do not fabricate verification results.

Do not fabricate independent review.

Do not claim certification or standards compliance.

Include all existing mandatory repository trailers and sign-off requirements.

## 20. Functional Safety Evidence

The documentation effort shall support applicable engineering objectives associated with:

### ISO 26262:2018

- Management of functional safety.
- Safety requirements management.
- Software development practices, where applicable.
- Configuration management.
- Change management.
- Verification.
- Documentation management.
- Confidence in the use of software tools.
- Tool qualification.

### IEC 61508:2010

- Software safety lifecycle activities.
- Software verification.
- Configuration management.
- Modification control.
- Support tool assessment.
- Compiler qualification evidence.
- Systematic fault avoidance.
- Systematic fault detection.

Specific normative clause mappings shall be verified against controlled editions of the applicable standards.

Every source code documentation header shall identify the applicable functional safety evidence category.

Every commit shall identify the evidence generated by that specific change.

Do not attach unrelated standards clauses to source code solely to give the appearance of compliance.

### Qualification targets

| Classification | Target |
|---|---|
| ISO 26262 application integrity | ASIL-D |
| ISO 26262 tool confidence | Evaluate up to TCL3 |
| IEC 61508 application integrity | SIL 4 |
| IEC 61508 compiler tool classification | T3 |
| Architectural traceability | Complete |
| Requirements traceability | Complete within scope |
| Configuration management | Reproducible |
| Independent verification | Required by project policy |

Project completion shall not constitute formal tool qualification.

## 21. Non-Functional Change Verification

Every documentation-only commit shall undergo appropriate verification.

Where applicable, verify:

- Executable source tokens remain unchanged.
- Instruction encodings remain unchanged.
- Instruction decoding remains unchanged.
- Register definitions remain unchanged.
- Processor feature definitions remain unchanged.
- Instruction selection rules remain unchanged.
- Scheduling parameters remain unchanged.
- ABI behavior remains unchanged.
- Generated tables remain unchanged.
- Test expectations remain unchanged.

Use language-aware tooling where practical.

Account for:

- C and C++ preprocessing.
- Source line dependencies.
- Debug information.
- TableGen processing.
- LLVM IR processing.
- Generated documentation.
- Build reproducibility.

Regular-expression comment removal shall not constitute sufficient standalone evidence of non-functional equivalence.

Run focused checks for each commit.

Run full builds and applicable regression suites at subsystem checkpoints.

Record actual results.

## 22. Instruction Verification

Every instruction shall have its existing verification coverage assessed.

Relevant verification categories include:

- Assembly parsing.
- Binary encoding.
- Binary decoding.
- Assembly and disassembly round-trip.
- Instruction selection.
- Operand restrictions.
- Immediate boundary conditions.
- Register restrictions.
- Architectural side effects.
- Unsupported processor rejection.
- Unsupported feature rejection.
- Core revision restrictions.
- Errata-specific behavior.

Where existing verification coverage is insufficient, create a tracked verification gap.

New tests shall be implemented through separate atomic commits unless the existing repository rules specify otherwise.

Passing assembly and disassembly round-trip tests alone shall not establish instruction correctness.

The encoder and decoder could share the same incorrect architectural assumption.

Where practical, compare results against independently derived reference vectors, hardware execution, or independently validated implementations.

## 23. Agentic Coding Controls

Agentic coding systems shall be subject to the same engineering controls as traditional development tools.

The following shall not constitute authoritative evidence:

- AI-generated architectural descriptions.
- AI-generated page numbers.
- Unverified AI-generated reference citations.
- Agreement between multiple AI systems.
- A plausible explanation without source documentation.
- A successful compilation without architectural verification.

Every reference shall be verified against the actual document.

Every architectural claim shall have an identifiable technical basis.

AI-assisted review may supplement verification but shall not be represented as formal independent human review.

Record provenance according to existing repository policy.

## 24. Automated Documentation Infrastructure

Reuse or extend the tooling established by Project Double Reference.

The documentation checker shall identify:

- Missing source code documentation headers.
- Malformed documentation headers.
- Missing architectural references.
- Invalid document paths.
- Missing revisions.
- Missing publication dates.
- Missing page numbers.
- Invalid page numbers.
- Missing instruction mnemonics.
- Missing exact core identifiers.
- Missing applicability restrictions.
- Missing requirement identifiers.
- Missing verification links.
- Unresolved errata.
- Unsupported architectural assumptions.
- Unresolved implementation discrepancies.

The checker shall distinguish between Single Reference and Double Reference documentation requirements.

Single Reference documentation shall not fail validation solely because a second manufacturer reference is unavailable.

Produce machine-readable and human-readable coverage reports.

Use LLVM or Clang parsing infrastructure where practical.

Automated reference validation shall not be confused with technical verification of referenced content.

## 25. Continuous Integration

New or modified core-specific source code shall require:

- A normalized documentation header.
- An authoritative architectural reference.
- Exact core applicability.
- Requirements linkage or explicit gap status.
- Errata assessment.
- Reference assessment.
- Verification linkage or explicit gap status.

During migration, existing documentation deficiencies may be tracked using a controlled baseline.

The number of undocumented source code units shall not increase.

The number of unresolved gaps shall remain visible.

Approved exceptions shall be recorded rather than silently ignored.

## 26. Project Deliverables

Integrate the following deliverables into the existing repository infrastructure:

- Project Single Reference development plan.
- Controlled reference material manifest.
- Exact processor core inventory.
- Per-core instruction census.
- Per-core architectural feature matrix.
- Core-specific register inventory.
- Instruction implementation traceability matrix.
- Requirements traceability matrix.
- Instruction encoding verification matrix.
- Processor scheduling evidence matrix.
- Errata applicability matrix.
- Missing reference material register.
- Architectural discrepancy register.
- Verification gap register.
- Independent review register.
- Functional safety qualification gap register.
- Documentation normalization checker.
- Continuous integration checks.
- Final Single Reference engineering report.

Reuse existing artifacts from Project Double Reference wherever appropriate.

## 27. Definition of Done

Documentation normalization shall be considered complete when:

- Every in-scope source code unit has a normalized documentation header.
- Every supported exact core has been inventoried.
- Every applicable instruction has been inventoried.
- Every architectural assertion has been assessed against available authoritative documentation.
- Every reference identifies the applicable document revision and page.
- Every processor feature has documented applicability.
- Every applicable erratum has been assessed or recorded as unavailable.
- Every missing reference has been recorded.
- Every undocumented architectural assumption has been identified.
- Every implementation discrepancy has been recorded.
- Every verification gap has been identified.
- Every source code unit has received its own atomic documentation commit.
- Documentation regression checks are operational.

Qualification evidence closure requires additional resolution of applicable reference, implementation, requirements, verification, and independent review gaps.

Report the following milestones separately:

1. Documentation normalization completion.
2. Architectural reference coverage completion.
3. Instruction implementation verification completion.
4. Requirements traceability completion.
5. Independent verification completion.
6. Functional safety qualification evidence completion.
7. Formal tool qualification.

Do not combine these milestones into a single misleading completion percentage.

## 28. Future Double Reference Compatibility

The Single Reference documentation schema shall remain extensible.

If additional authoritative manufacturer documentation becomes available:

1. Identify the affected processor cores.
2. Identify affected source code units.
3. Compare the newly available documentation against existing references.
4. Identify discrepancies.
5. Append the additional verified references.
6. Update the reference assessment status.
7. Create an individual atomic documentation commit.

Do not discard the original reference provenance.

Do not require restructuring the source code documentation format.

Single Reference is the minimum acceptable reference baseline, not the maximum achievable engineering evidence.

## 29. Final Execution Directive

Start at the beginning of the first applicable source file.

Read the first source code unit.

Identify its exact processor core.

Understand its engineering purpose.

Locate the authoritative reference.

Inspect the reference.

Verify the implementation.

Identify applicable errata.

Normalize the comments.

Verify the documentation change.

Create the atomic Git commit.

Proceed to the next source code unit.

Repeat until every applicable core-specific implementation has been assessed.

Do not skip instructions.

Do not generalize processor capabilities.

Do not invent architectural behavior.

Do not fabricate references.

Do not hide missing documentation.

Do not sacrifice engineering evidence quality to increase execution speed.

Trust, but verify.
