# Project Core Reference: Documentation Style Amendment

## 1. Governing Principles

- One piece of architectural information.
- One opcode.
- One comment modification.
- One atomic Git commit.
- One traceable engineering justification.

All comments shall follow idiomatic LLVM coding conventions, with additional engineering traceability appropriate for an ASIL-D and SIL 4 tool qualification program.

Do not introduce excessive administrative verbiage into the source code.

The source code shall remain readable to an upstream LLVM developer.

The Git commit message shall carry the comprehensive engineering provenance.

## 2. Authorized Reference Part Numbers

The source comment shall contain the repository path of the PDF, beginning with `e200_references/`, and the PDF page. `git blame` of that line shows the file. The manufacturer's part number may be written on the same line. The commit subject and the commit message shall repeat that same path and PDF page.

| Reference Part Number | Reference Document |
|---|---|
| `e200z0CORERM` | e200z0 Power Architecture Core Reference Manual |
| `e200z1RM` | e200z1 Power Architecture Core Reference Manual |
| `e200z3coreRM` | e200z3 Power Architecture Core Reference Manual |
| `UM0434` | e200z3 PowerPC Core Reference Manual |
| `e200z4RM` | e200z4 Power Architecture Core Reference Manual |
| `e200z6RM` | e200z6 PowerPC Core Reference Manual |
| `e200z6RMAD1` | Addendum to the e200z6 PowerPC Core Reference Manual |
| `e200z6RMAD` | Errata to the e200z6 PowerPC Core Reference Manual |
| `e200z759n3CRM` | e200z759n3 Core Reference Manual |
| `e200z760RM` | e200z760n3 Power Architecture Core Reference Manual |
| `AN4802` | MPC57xx e200zx Core Differences |
| `AN4341` | Using the Performance Monitor Unit on the e200z760n3 Power Architecture Core |

Each reference part number shall resolve to its corresponding controlled document under `e200_references/cores/`.

Preserve the exact capitalization of each document identifier.

Do not introduce alternative abbreviations.

## 3. LLVM Comment Style

Follow the existing LLVM coding standards and surrounding source code conventions.

- Use `///` for documentation comments associated with declarations where appropriate.
- Use `//` for implementation details.
- Use `//` for TableGen architectural references.
- Use native comment syntax for other source languages.
- Respect the applicable LLVM line-length conventions.
- Place comments immediately above the source code they describe.
- Explain engineering intent rather than programming syntax.
- Preserve useful existing comments.
- Avoid large decorative comment banners.
- Avoid repetitive boilerplate.
- Avoid unnecessary Doxygen directives.
- Do not modify unrelated formatting.

Comments shall be written at approximately an eighth-grade reading level.

The explanatory portion shall contain no more than three sentences.

## 4. Standard Function Documentation

```cpp
/// <Concise explanation of the function and its purpose.>
///
/// Requirements: <Existing requirement IDs, if applicable>
/// Reference Part Number: <Document identifier>
/// Reference Location: <Section, page, table or figure>
/// Reference Revision: <Revision and publication date>
```

Use the existing requirement identifiers where available.

Omit the Requirements field when no allocated requirement applies.

If an architectural requirement is missing, explicitly identify the gap in the corresponding commit message.

## 5. Standard Opcode Documentation

Each independently maintained opcode shall have an immediately preceding reference comment.

```cpp
// <Concise explanation of the instruction encoding.>
// Reference Part Number: e200z6RM
// Reference Location: <section, page, encoding table>
// Reference Revision: <revision, publication date>
```

Do not place a single reference above an entire group of independently maintained opcodes.

Each opcode shall be individually attributable through Git history.

## 6. Core Feature Documentation

```cpp
// <Explain the architectural feature and its restriction.>
// Reference Part Number: AN4802
// Reference Location: <section, page, table>
// Reference Revision: <revision, publication date>
```

Document exact core applicability in the explanation when it is not immediately apparent from the surrounding source code.

Do not generalize capabilities across different e200 core revisions.

## 7. Scheduling Model Documentation

```cpp
// <Explain the documented latency or scheduling constraint.>
// Reference Part Number: e200z4RM
// Reference Location: <section, page, table>
// Reference Revision: <revision, publication date>
```

Each independently maintained scheduling parameter shall receive its own reference comment and atomic commit.

Do not represent derived LLVM scheduling parameters as manufacturer-specified values.

## 8. Errata Documentation

Where an implementation is governed by a published erratum:

```cpp
// <Explain the architectural restriction or workaround.>
// Reference Part Number: e200z6RMAD
// Reference Location: <page, erratum identifier>
// Reference Revision: <revision, publication date>
```

Where an erratum supersedes the original architectural specification, preserve both references where necessary.

```cpp
// <Explain the corrected architectural behavior.>
// Reference Part Number: e200z6RM
// Reference Location: <section, page>
// Reference Part Number: e200z6RMAD
// Reference Location: <page, erratum identifier>
```

Applicable errata and addenda shall take precedence over superseded information.

## 9. Performance Monitoring Documentation

```cpp
// <Explain the performance monitoring behavior.>
// Reference Part Number: AN4341
// Reference Location: <section, page, table>
// Reference Revision: <revision, publication date>
```

Application notes shall only support architectural assertions explicitly established by their content.

## 10. Derived Engineering Decisions

Where the LLVM implementation requires an engineering decision not explicitly specified by the reference manual:

```cpp
// <Explain the derived implementation decision.>
// Reference Part Number: e200z760RM
// Reference Location: <section, page>
// Engineering Note: <Concise rationale or limitation>
```

The complete derivation, assumptions, verification method, and limitations shall be included in the corresponding Git commit message.

Do not present engineering assumptions as documented architectural facts.

## 11. Functional Safety Documentation

Source code comments shall provide the architectural traceability necessary to support an ASIL-D qualification effort without unnecessarily repeating certification terminology.

Do not append generic ASIL-D or SIL 4 declarations to every instruction definition.

Functional safety-related comments shall identify actual engineering considerations, such as:

- Architectural restrictions.
- Reserved instruction encodings.
- Unsupported processor features.
- Invalid operand combinations.
- Implementation-defined behavior.
- Applicable errata.
- Derived engineering assumptions.
- Known implementation limitations.
- Relevant allocated requirements.

The functional safety value shall arise from precise, verifiable engineering information.

Comprehensive ISO 26262 and IEC 61508 evidence mappings shall reside in the corresponding atomic Git commit.

## 12. Missing Reference Information

If an authorized reference does not establish the architectural assertion, do not fabricate a citation.

Where normalization is necessary, explicitly identify the limitation:

```cpp
// <Accurate description of the existing implementation.>
// FIXME: Authoritative core reference required.
```

The corresponding commit message shall identify:

- Exact processor core.
- Architectural assertion.
- Missing document.
- Missing information.
- Engineering impact.
- Verification limitations.
- Qualification evidence status.

Such comments shall not count as completed reference verification.

## 13. Atomic Commit Policy

Every commit shall contain exactly one logical comment modification.

The commit shall modify exactly one source file.

The commit shall contain no other changes.

Examples:

| Documentation activity | Required commits |
|---|---:|
| One opcode reference | 1 |
| 100 opcode references | 100 |
| One register definition reference | 1 |
| 32 register definition references | 32 |
| One scheduling parameter reference | 1 |
| One function header and two implementation comments | 3 |

Do not batch multiple comment modifications.

Do not modify executable code.

Do not modify instruction encodings.

Do not modify tests.

Do not modify requirements.

Do not modify reference manifests.

Do not modify unrelated whitespace.

Do not modify generated files.

Do not modify submodules.

Do not squash commits.

Where a canonical TableGen definition generates multiple opcodes, document each opcode assertion independently at the canonical source where possible.

Do not restructure executable TableGen definitions to accommodate documentation.

## 14. Mandatory Git Commit Message

Follow the existing repository Git commit message conventions.

The following information shall be incorporated into the existing commit template.

```text
[PowerPC][e200][Core][NFC] Document <core> <opcode>

<Concise engineering explanation of the documented
architectural assertion.>

Source:
  File: <repository-relative source path>
  Symbol: <qualified symbol or TableGen record>
  Core: <exact processor core>
  Instruction: <mnemonic or N/A>
  Opcode: <encoding or N/A>

Reference:
  Manufacturer: <NXP or STMicroelectronics>
  Part Number: <authorized document identifier>
  Path: cores/<exact PDF filename>
  Revision: <document revision>
  Date: <publication date>
  Section: <section number and heading>
  Page: <printed page>
  PDF Page: <physical PDF page>
  Table/Figure: <identifier, if applicable>

Engineering Assessment:
  <How the reference supports the implementation>

Applicability:
  <Exact core revisions and architectural restrictions>

Requirements:
  <Existing requirement identifiers or gap status>

Errata:
  <Applicable errata and assessment>

Verification:
  <Reference inspection performed>
  <Existing verification evidence>
  <Checks actually executed>
  <Actual results>

Functional Safety:
  Application target: ISO 26262 ASIL-D
  Application target: IEC 61508 SIL 4
  ISO 26262:2018: <Applicable evidence mapping>
  IEC 61508:2010: <Applicable evidence mapping>
  Evidence: <Specific engineering evidence>
  Qualification status: Supporting evidence only

Review:
  <Actual technical and independent review status>

Known Gaps:
  <Identified limitations>

Atomicity: One comment change
Reference-Status: <Actual assessment status>
Change-Impact: Documentation only
Safety-Target: ASIL-D/SIL-4
```

The complete PDF path, beginning with `e200_references/`, and the PDF page shall appear on the source comment line and in the commit subject and message. A part number alone is not enough, because `git blame` shows the line and the subject.

Specific normative clause mappings shall be verified against controlled copies of the standards.

Do not fabricate compliance, test execution, review approval, or certification claims.

Include existing mandatory repository sign-offs and trailers.

## 15. Execution Procedure

For every applicable source file, proceed from top to bottom.

For each independently meaningful architectural assertion:

1. Read the existing implementation.
2. Identify the exact instruction, opcode, feature, or architectural value.
3. Identify the exact processor core.
4. Locate the authorized reference document.
5. Inspect the applicable reference page.
6. Verify the implementation against the reference.
7. Assess applicable errata.
8. Identify existing requirements and verification evidence.
9. Normalize exactly one comment.
10. Verify the source diff.
11. Confirm that no executable source code changed.
12. Confirm that no other comment changed.
13. Stage the single modification.
14. Create the atomic Git commit.
15. Verify the resulting commit.
16. Proceed to the next architectural assertion.

Do not modify the next comment before committing the current comment.

## 16. Git Provenance

The Git history shall preserve the complete engineering justification for every individual documentation change.

A reviewer shall be able to run:

```bash
git blame -- <source-file>
```

The blamed comment line shall contain the exact PDF path under `e200_references/` and the PDF page. The commit subject shall contain that same path and page. `git show` of that commit shall also contain the document revision, publication date, section, printed page, PDF page, architectural applicability, verification evidence, and functional safety justification.

Do not add these commits to `.git-blame-ignore-revs`.

Do not squash or rewrite the resulting engineering history.

Unchanged lines may retain their existing Git attribution. Do not manufacture changes solely to alter blame attribution.

## 17. Acceptance Criteria

- Every applicable opcode has been assessed.
- Every verified architectural assertion cites an authorized reference part number.
- Every reference identifies the precise supporting location.
- Every comment follows idiomatic LLVM conventions.
- Every comment modification has its own atomic commit.
- Every commit contains comprehensive engineering provenance.
- No executable source code has changed.
- No unrelated files have changed.
- No references have been fabricated.
- All unresolved engineering gaps remain explicitly identifiable.

The resulting source code shall look like LLVM source code written by an engineer working within a controlled functional safety development environment.

Not a certification report embedded in a compiler.

One fact.

One opcode.

One comment.

One commit.

Trust, but verify.
