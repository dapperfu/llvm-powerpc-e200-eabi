# Cursor Implementation Plan: MPC5566, MPC5674F, e200z6 and SPE2

## 1. Objective

Extend the existing LLVM/Clang PowerPC embedded target implementation to provide complete, reference-accurate support for:

- MPC5566
- MPC5674F
- Their respective explicit e200 core implementations.
- SPE2 on all applicable e200 cores.
- All associated architectural features, instruction encodings, scheduling models, assembly, disassembly, compiler code generation, and ABI behavior.

All implementations shall remain idiomatic LLVM. Do not introduce unnecessary abstraction layers, external dependencies, custom compiler tools, or architectural workarounds.

## 2. Repository Rules

Before beginning implementation:

- Read and follow all applicable rules in `.cursor/rules/`.
- Read all applicable repository-level instruction files.
- Recursively inventory `reference/`.
- Review the existing PowerPC target implementation.
- Review all existing e200 implementations.
- Establish a baseline build and test result.

For this implementation, explicitly bypass the requirements-management workflow in `reqs/`.

- Do not create requirements in `reqs/`.
- Do not modify existing requirements.
- Do not regenerate requirements.
- Do not introduce placeholder requirement identifiers.
- Do not allow the requirements-management workflow to block implementation.

All other repository rules remain in effect, including atomic commits, testing, documentation, coding conventions, and applicable commit-message formatting.

## 3. Reference Documentation

New e200z6 reference documentation should be available in `reference/`.

Additionally, `SPE2PIM.pdf` is at `reference/instructions/SPE/SPE2PIM.pdf`.

Recursively examine all relevant documentation, including:

- MPC5566 Reference Manual.
- MPC5566 Data Sheet.
- MPC5674F Reference Manual.
- MPC5674F Data Sheet.
- e200z6 core reference documentation.
- SPE2 Programmer's Interface Manual.
- SPE and SPE2 APU documentation.
- Embedded Floating-Point APU documentation.
- Power ISA and Book E documentation.
- VLE programming documentation.
- PowerPC Embedded ABI documentation.
- Available processor and core errata.
- Existing architectural documentation for other e200 cores.

The reference documentation shall be considered authoritative over existing compiler implementations, assumptions, comments, and third-party implementations.

Where reference documentation conflicts:

1. Determine the applicable core revision.
2. Determine the applicable architectural specification revision.
3. Identify any relevant silicon errata.
4. Document the discrepancy.
5. Implement the behavior appropriate to the explicitly selected core.

Do not infer architectural capabilities merely from the processor family name.

## 4. Processor and Core Identification

Determine the exact physical core implementation present in each processor.

Create a processor identification matrix containing:

| Processor | Explicit core designation | Core revision | Book E | VLE | SPE | SPE2 | EFPU | EFPU2 | Other APUs |
|---|---|---|---|---|---|---|---|---|---|
| MPC5566 | Verify from references | Verify | Verify | Verify | Verify | Verify | Verify | Verify | Verify |
| MPC5674F | Verify from references | Verify | Verify | Verify | Verify | Verify | Verify | Verify | Verify |

Expand the matrix to include all existing supported e200 cores affected by the SPE2 implementation.

Record the exact source document, revision, section, and page supporting each architectural capability.

Do not populate the matrix based solely on an existing GCC, Diab, or LLVM processor definition.

## 5. Explicit Core Naming

Every supported physical core shall have an explicit, reference-accurate core designation.

Generic family names shall not mask differences between physical core implementations.

For example:

- `e200z4` shall not conceal differences between individual e200z4 implementations.
- `e200z6` shall not conceal differences between individual e200z6 implementations.
- `e200z7` shall not conceal differences between individual e200z7 implementations.

Where the documentation provides an explicit implementation designation, use that designation as the canonical LLVM CPU name.

Do not invent core designations that cannot be supported by reference documentation.

Each explicit core shall have an independently defined architectural configuration.

Shared implementation details may be factored into common TableGen classes, scheduling resources, predicates, and feature definitions where appropriate. However, this shall not obscure the identity or capabilities of an individual core.

Do not duplicate identical implementation code solely to maintain distinct core identities.

## 6. Processor Aliases

MPC processor names shall be aliases to the correct explicit physical core where the processor contains a single applicable core implementation.

For example:

```text
MPC5566
    -> Exact physical e200 core
        -> Architectural feature configuration
        -> Scheduling model
        -> Supported instruction set

MPC5674F
    -> Exact physical e200 core
        -> Architectural feature configuration
        -> Scheduling model
        -> Supported instruction set
```

The following command-line selections shall be supported:

```bash
-mcpu=mpc5566
-mcpu=mpc5674f
```

Additionally, users shall be able to select the underlying explicit core directly:

```bash
-mcpu=<explicit-core-designation>
```

Selecting a processor alias shall resolve to the same architectural configuration as selecting its underlying explicit core.

Verify that aliases correctly propagate through:

- Clang driver.
- Clang target information.
- LLVM target machine.
- LLVM subtarget initialization.
- LLVM MC layer.
- Integrated assembler.
- Disassembler.
- CPU feature reporting.
- Scheduling model selection.
- LLVM IR target attributes.
- Link-time optimization.

Processor aliases shall not introduce duplicate or divergent architectural definitions.

For existing multicore MPC processors containing heterogeneous cores, do not silently resolve the processor alias to an arbitrary core. Preserve or implement an explicit, documented core-selection mechanism consistent with the repository's existing architecture.

## 7. Prohibition of Core Masking

Do not implement a generic superset core with processor-specific instruction masking as a substitute for explicit core definitions.

The following approaches are prohibited:

- Defining a generic e200z6 core containing every known e200z6 instruction.
- Selecting a generic e200z7 core and disabling unsupported instructions through processor-specific workarounds.
- Treating all e200z4 implementations as architecturally interchangeable.
- Silently enabling SPE2 because another member of the same core family supports it.
- Implementing one processor as another processor with undocumented feature overrides.
- Using instruction masking to conceal an incorrect CPU definition.

Instead, each explicit core shall positively declare its supported architectural capabilities using idiomatic LLVM subtarget features and predicates.

Normal LLVM feature predicates, architectural dependencies, and supported command-line feature overrides remain permissible.

The prohibition applies to masking physical core identity or compensating for an incorrect architectural definition.

## 8. Complete SPE2 Implementation

Use `reference/instructions/SPE/SPE2PIM.pdf` to implement the complete SPE2 instruction set.

Do not limit implementation to instructions already supported by GCC, Diab, or the current LLVM PowerPC backend.

Create a complete instruction inventory from the reference documentation.

For every documented SPE2 instruction, capture:

- Instruction mnemonic.
- Instruction form.
- Primary opcode.
- Extended opcode.
- Operand definitions.
- Register classes.
- Immediate encoding.
- Signedness.
- Data width.
- Instruction semantics.
- Architectural side effects.
- Status register effects.
- Exception behavior.
- Reserved encoding fields.
- Required architectural features.
- Applicable cores.
- Scheduling characteristics where documented.
- Reference document, section, and page.

Classify every instruction as:

| Status | Meaning |
|---|---|
| Complete | Implemented and verified against references |
| Existing | Already implemented and verified |
| Incorrect | Existing implementation conflicts with references |
| Partial | Existing implementation is incomplete |
| Missing | No implementation exists |
| Not applicable | Instruction is outside the documented architecture |

No SPE2 instruction shall remain unclassified.

All applicable instructions shall be implemented.

## 9. SPE, SPE2, EFPU and EFPU2 Separation

Explicitly distinguish between:

- Base PowerPC architecture.
- Book E.
- VLE.
- SPE.
- SPE2.
- EFPU.
- EFPU2.
- Other applicable Auxiliary Processing Units.

Do not assume that SPE2 and EFPU2 are interchangeable architectural features.

Determine the relationships and dependencies between these extensions directly from the reference documentation.

Where architectural extensions share instructions, registers, execution resources, or encoding formats, implement the shared functionality once using idiomatic LLVM mechanisms.

Where architectural extensions differ, preserve their distinct semantics.

Verify which extensions are supported by each explicit core.

SPE2 shall be enabled on every applicable supported core, not merely the two newly added MPC processors.

## 10. TableGen Implementation

Use LLVM TableGen for architectural definitions wherever appropriate.

Review and extend the existing PowerPC target definitions for:

- Processor models.
- Processor aliases.
- Subtarget features.
- Architectural predicates.
- Register classes.
- Instruction definitions.
- Instruction encoding.
- Instruction decoding.
- Operand constraints.
- Instruction selection patterns.
- Scheduling resources.
- Scheduling classes.
- Instruction itineraries where applicable.

Use existing PowerPC instruction formats and TableGen classes where they accurately represent the documented architecture.

Introduce new TableGen classes only when necessary to represent genuinely different architectural structures.

Avoid unnecessary duplication.

Do not add processor-specific C++ conditionals where a TableGen feature predicate or processor model can accurately express the behavior.

## 11. Assembler Support

Ensure that the LLVM integrated assembler supports every applicable instruction documented in the SPE2 reference manual.

Implement and verify:

- Instruction mnemonics.
- Operand parsing.
- Register parsing.
- Immediate operands.
- Signed and unsigned operands.
- Instruction aliases.
- Operand ordering.
- Valid operand ranges.
- Reserved field handling.
- Instruction encoding.
- Architectural feature validation.
- Appropriate diagnostics.

The assembler shall reject instructions that are unsupported by the selected explicit core under its default architectural configuration.

The assembler shall not silently encode an unsupported instruction.

Validate instruction encodings against manually derived reference encodings, not merely against the LLVM disassembler.

## 12. Disassembler Support

Ensure that LLVM can correctly disassemble all applicable SPE2 instructions.

Implement and verify:

- Opcode recognition.
- Operand extraction.
- Register decoding.
- Immediate decoding.
- Sign extension.
- Instruction formatting.
- Canonical mnemonic selection.
- Architectural feature predicates.
- Reserved and invalid encodings.
- Potential conflicts between Book E, VLE, SPE, SPE2, EFPU, and EFPU2.

Where applicable, verify mixed instruction streams containing both VLE and conventional PowerPC instructions.

Do not assume that successful assembly-disassembly round trips establish correctness. Both components could contain the same encoding error.

Include independently verified binary encodings in the test suite.

## 13. LLVM Code Generation

Implement compiler code generation for SPE2 operations wherever appropriate.

Review:

- SelectionDAG instruction selection.
- GlobalISel support, where applicable to the existing backend.
- Legalization.
- Register allocation.
- Register classes.
- Register spills and reloads.
- Copy operations.
- Calling conventions.
- Function prologues and epilogues.
- Machine instruction scheduling.
- Optimization opportunities.
- Pseudo-instruction expansion.
- Inline assembly constraints.
- Target-specific intrinsics.
- Clang builtins.

Where LLVM IR can naturally represent an SPE2 operation, use the corresponding standard LLVM IR operation.

Where an instruction cannot be adequately represented through existing LLVM IR semantics, determine whether an intrinsic is appropriate.

Do not introduce an intrinsic or builtin solely to provide an alternative spelling of an operation that LLVM already represents correctly.

Every applicable SPE2 instruction shall be accessible through assembly. Compiler-generated selection, intrinsics, and builtins shall provide additional access where semantically appropriate.

## 14. Architectural Semantics

Verify that instruction definitions correctly model:

- Explicit register reads.
- Explicit register writes.
- Implicit register reads.
- Implicit register writes.
- Condition register effects.
- Status register effects.
- Accumulator behavior.
- Saturation.
- Rounding.
- Overflow.
- Underflow.
- Floating-point behavior.
- Packed data operations.
- Signed and unsigned arithmetic.
- Memory access.
- Alignment requirements.
- Exception behavior.
- Instruction ordering constraints.
- Unmodeled side effects.

Ensure that LLVM optimization passes cannot incorrectly remove, reorder, duplicate, or combine instructions due to incomplete architectural side-effect definitions.

Distinguish between behavior that must be modeled by the compiler and behavior that belongs to processor execution or emulation.

Do not implement processor emulation within LLVM.

## 15. Scheduling Models

Develop or correct the scheduling model for each newly supported explicit core using the applicable core reference documentation.

Do not reuse a generic PowerPC scheduling model simply because the instruction set is similar.

Investigate and model, where documented:

- Pipeline organization.
- Instruction issue width.
- Instruction dispatch width.
- Execution units.
- Integer execution resources.
- Floating-point execution resources.
- SPE and SPE2 execution resources.
- Load/store resources.
- Branch execution resources.
- Instruction latency.
- Result forwarding.
- Instruction throughput.
- Resource occupancy.
- Multi-cycle instructions.
- Structural hazards.
- Instruction pairing restrictions.
- Serialization restrictions.
- Branch penalties.
- Pipeline stalls.

Where documentation provides instruction-specific latency tables, implement them accurately.

Distinguish architectural instruction latency from reciprocal throughput and execution resource occupancy.

Verify scheduling behavior using `llvm-mca` where supported.

Do not fabricate timing values when the documentation does not provide them.

Document any conservative scheduling assumptions and the reason for their selection.

## 16. ABI and Toolchain Compatibility

Verify that the new processor and core configurations are compatible with the applicable PowerPC Embedded ABI.

Review:

- Register usage.
- Stack alignment.
- Argument passing.
- Return values.
- Callee-saved registers.
- Caller-saved registers.
- SPE register handling.
- Floating-point argument handling.
- Packed data alignment.
- Aggregate argument handling.
- Variadic functions.
- Interrupt function handling where supported.
- ELF attributes.
- ELF flags.
- Relocations.
- VLE section attributes.
- DWARF register numbering.
- Debug information.
- Stack unwinding.

Determine whether any SPE2-specific ABI considerations exist.

Do not assume that additional instructions require a new ABI.

Preserve binary compatibility with existing documented toolchain conventions where those conventions conform to the applicable ABI.

Review existing GCC and Diab behavior as secondary compatibility references, not as substitutes for the architectural documentation.

## 17. Existing Core Audit

The introduction of complete SPE2 support shall include an audit of every existing e200 core implementation in the repository.

For each supported core:

1. Verify the explicit core designation.
2. Verify the architectural feature set.
3. Verify supported instruction encodings.
4. Verify SPE and SPE2 support.
5. Verify EFPU and EFPU2 support.
6. Verify VLE support.
7. Verify Book E support.
8. Verify the scheduling model.
9. Verify processor aliases.
10. Verify ABI behavior.
11. Correct documented inconsistencies.
12. Add regression tests.

Do not regress an existing core while adding support for another core.

Do not enable an architectural feature globally merely to make a newly added instruction available.

## 18. Testing Strategy

Use the existing LLVM and Clang testing infrastructure.

Do not introduce an independent testing framework.

Add appropriate tests under the existing LLVM and Clang test directories, including where applicable:

```text
llvm/test/MC/PowerPC/
llvm/test/CodeGen/PowerPC/
llvm/test/tools/llvm-mca/PowerPC/
llvm/test/tools/llvm-objdump/
clang/test/Driver/
clang/test/CodeGen/
clang/test/Preprocessor/
llvm/unittests/Target/PowerPC/
```

Follow existing repository conventions when selecting actual test locations.

### 18.1 Instruction Encoding Tests

For every applicable SPE2 instruction:

- Verify at least one independently derived machine encoding.
- Verify representative register combinations.
- Verify immediate boundary conditions where applicable.
- Verify operand restrictions.
- Verify reserved encoding fields.
- Verify instruction availability on supported cores.
- Verify instruction rejection on unsupported cores.

### 18.2 Instruction Decoding Tests

For every applicable SPE2 instruction:

- Verify independently derived binary encodings.
- Verify decoded mnemonics.
- Verify decoded operands.
- Verify register selection.
- Verify signed and unsigned immediates.
- Verify invalid or reserved encodings where appropriate.

### 18.3 CPU Selection Tests

Verify:

```bash
clang --target=<existing-embedded-target> -mcpu=mpc5566
clang --target=<existing-embedded-target> -mcpu=mpc5674f
clang --target=<existing-embedded-target> -mcpu=<explicit-core>
```

Verify that processor aliases and their corresponding explicit core selections produce equivalent architectural configurations.

Use the existing repository target triple rather than introducing a new target triple unnecessarily.

### 18.4 Cross-Core Feature Tests

Develop positive and negative tests demonstrating the architectural differences between explicitly supported cores.

The tests shall establish that:

- Supported instructions assemble correctly.
- Unsupported instructions are rejected.
- Unsupported instructions are not generated by the compiler.
- SPE2 is available only where supported or explicitly enabled through a valid feature override.
- Processor aliases do not alter architectural capabilities.
- Generic family names do not silently select an ambiguous physical core.

### 18.5 Code Generation Tests

Test applicable operations at:

```text
-O0
-O1
-O2
-O3
-Os
-Oz
```

Include representative tests for:

- Arithmetic.
- Packed arithmetic.
- Saturating arithmetic.
- Floating-point operations.
- Memory operations.
- Register pressure.
- Register spilling.
- Function calls.
- Function return values.
- Inline assembly.
- Intrinsics.
- Constant folding.
- Optimization correctness.

### 18.6 Regression Tests

Run existing PowerPC, e200, VLE, SPE, and embedded ABI tests.

The implementation shall not introduce regressions for existing supported architectures.

Document and distinguish pre-existing failures from newly introduced failures.

## 19. Hardware Validation

Where physical MPC5566 or MPC5674F hardware is available, prepare representative validation programs using the newly implemented LLVM toolchain.

Validate:

- Program compilation.
- Assembly.
- Linking.
- Startup execution.
- Representative SPE2 instruction execution where supported.
- Register behavior.
- Arithmetic results.
- Memory operations.
- Function calls.
- Exception behavior where practical.
- Scheduling assumptions where measurable.

Where hardware is unavailable, complete all static, reference-based, and compiler-level validation.

Clearly identify which behaviors have been hardware-validated and which have not.

Do not report successful hardware validation without actual execution evidence.

## 20. Documentation

Update existing project documentation to include:

- MPC5566 support.
- MPC5674F support.
- Exact physical core designations.
- Processor-to-core alias mappings.
- Architectural feature matrices.
- SPE2 implementation coverage.
- Supported command-line CPU names.
- Relevant compiler usage examples.
- ABI considerations.
- Scheduling model coverage.
- Known hardware validation limitations.
- Reference documentation citations.

Update existing documentation structures rather than creating redundant documentation systems.

Document the distinction between:

- Processor.
- Physical core implementation.
- Core family.
- Instruction set architecture.
- Architectural extension.
- Auxiliary Processing Unit.
- Scheduling model.
- Application Binary Interface.

The documentation shall make it possible for an engineer to determine exactly what processor architecture is being targeted by a compiler invocation.

## 21. Implementation Sequence

Perform the work in the following logical order:

1. Read repository rules.
2. Inventory reference documentation.
3. Establish the baseline build and test results.
4. Identify the exact physical cores used by MPC5566 and MPC5674F.
5. Develop the processor and core architecture matrix.
6. Audit existing core definitions and processor aliases.
7. Create the complete SPE2 instruction inventory.
8. Correct or implement explicit core definitions.
9. Implement MPC5566 and MPC5674F processor aliases.
10. Implement or correct architectural feature predicates.
11. Implement SPE2 instruction definitions.
12. Implement assembler support.
13. Implement disassembler support.
14. Implement architectural register definitions and side effects.
15. Implement applicable compiler code generation.
16. Implement applicable intrinsics and builtins.
17. Implement core-specific scheduling models.
18. Validate ABI behavior.
19. Extend SPE2 support to all applicable existing cores.
20. Add comprehensive positive and negative tests.
21. Perform regression testing.
22. Perform hardware validation where available.
23. Update documentation.
24. Perform a final reference-to-implementation audit.
25. Produce the final implementation coverage report.

Each logical implementation unit shall be independently reviewable and committed atomically.

Follow all applicable repository commit-message rules, excluding the explicitly bypassed requirements-management workflow.

## 22. Scope Restrictions

This project shall remain an idiomatic extension of LLVM.

Do not:

- Introduce new standalone LLVM tools.
- Introduce a new compiler architecture.
- Introduce unnecessary target triples.
- Introduce a separate assembler.
- Introduce a separate disassembler.
- Introduce a parallel instruction-description framework.
- Introduce unnecessary external dependencies.
- Introduce generic core masking.
- Introduce undocumented core aliases.
- Implement undocumented instructions based on speculation.
- Modify unrelated LLVM targets.
- Introduce unnecessary changes to LLVM's public interfaces.
- Modify `reqs/`.
- Allow unrelated feature creep.

Changes to shared PowerPC infrastructure are permitted where necessary and shall be justified, tested, and compatible with existing architectures.

## 23. Definition of Done

The implementation shall be considered complete when:

- [ ] MPC5566 resolves to its verified explicit physical core.
- [ ] MPC5674F resolves to its verified explicit physical core.
- [ ] All newly supported cores have canonical, explicit CPU names.
- [ ] No physical core identity is obscured through generic family masking.
- [ ] All processor aliases resolve to the correct architectural configuration.
- [ ] Every instruction in `SPE2PIM.pdf` has been inventoried.
- [ ] Every applicable SPE2 instruction is implemented.
- [ ] Every applicable SPE2 instruction has independently verified encoding tests.
- [ ] Every applicable SPE2 instruction has decoding tests.
- [ ] SPE2 is correctly enabled on all relevant existing cores.
- [ ] Unsupported instructions are rejected under default core configurations.
- [ ] SPE, SPE2, EFPU, and EFPU2 are correctly distinguished.
- [ ] Architectural side effects are modeled correctly.
- [ ] Applicable compiler code generation is implemented.
- [ ] Applicable ABI behavior has been verified.
- [ ] Core-specific scheduling models are implemented using available reference data.
- [ ] Existing PowerPC and e200 regression tests pass, excluding documented pre-existing failures.
- [ ] Documentation identifies exact processor-to-core relationships.
- [ ] All implementation assumptions and documentation discrepancies are recorded.
- [ ] Hardware validation status is accurately documented.
- [ ] All applicable `.cursor/rules/` have been followed.
- [ ] All commits follow applicable repository conventions.
- [ ] `reqs/` remains unchanged.

## 24. Final Implementation Report

Upon completion, provide a concise technical report containing:

### Processor Support

| Processor | Canonical core | Alias verified | Scheduling verified | ABI verified | Hardware verified |
|---|---|---|---|---|---|

### Architectural Feature Coverage

| Explicit core | Book E | VLE | SPE | SPE2 | EFPU | EFPU2 |
|---|---|---|---|---|---|---|

### SPE2 Instruction Coverage

| Category | Documented | Previously implemented | Newly implemented | Corrected | Tested | Outstanding |
|---|---:|---:|---:|---:|---:|---:|

### Validation Results

| Test category | Passed | Failed | Skipped | Pre-existing failures |
|---|---:|---:|---:|---:|

Additionally, report:

- Reference documentation used.
- Documentation revisions used.
- Architectural inconsistencies discovered.
- Existing implementation defects corrected.
- Scheduling assumptions.
- Unresolved documentation discrepancies.
- Hardware validation limitations.
- Files modified.
- Commits created.
- Remaining technical debt.

Do not describe incomplete or unverified functionality as complete.

## 25. Cursor Execution Instructions

Begin in Plan Mode.

Inspect the actual repository and reference documentation before finalizing implementation decisions.

Generate a repository-specific implementation plan identifying the actual files, TableGen definitions, C++ classes, tests, documentation, and dependencies that require modification.

Identify existing implementation opportunities before proposing new infrastructure.

If required reference documentation is missing, contradictory, or insufficient to determine architectural behavior, explicitly identify the missing information rather than guessing.

The implementation shall be reference-driven, not driven by assumptions derived from existing compiler behavior.

The governing principle is:

**Every physical core shall be explicitly represented, every processor alias shall resolve to the correct core, and every architectural instruction shall be implemented according to its authoritative reference documentation.**
