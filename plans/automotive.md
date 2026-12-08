[human: this is from ChatGPT. For adding all the automotive chips]

# LLVM/Clang PowerPC e200: Expanded Automotive Microcontroller Support

## 1. Objective

Expand the existing LLVM/Clang PowerPC e200 implementation to fully support the specified NXP, Freescale, and STMicroelectronics automotive microcontrollers and their constituent processor cores.

The implementation shall be architecturally complete, reference-driven, and idiomatic LLVM. Support shall not be limited to the minimum functionality necessary to compile example applications.

The exact processor core, instruction set, architectural extensions, execution resources, scheduling characteristics, ABI, and instruction restrictions shall be implemented according to the applicable reference documentation.

Silicon part numbers shall serve as compiler target aliases only when they unambiguously identify a single processor core architecture and instruction-set configuration.

## 2. Repository Rules

Before performing implementation work:

1. Read and follow all applicable `.cursor/rules/` files.
2. Read and follow all applicable `CLAUDE.md` files.
3. Inspect the existing LLVM implementation before proposing architectural changes.
4. Follow the established repository conventions for formatting, testing, documentation, and commits.
5. Bypass `reqs/` for this implementation effort.
6. Use `reference/` as the canonical directory for reference documentation.
7. Remain idiomatic LLVM at all times.
8. Do not introduce unnecessary abstractions, standalone tools, wrappers, or orchestration infrastructure.
9. Commit changes atomically according to the established repository commit message format.
10. Reuse existing functionality wherever architecturally appropriate.

Do not implement a parallel PowerPC backend or duplicate existing architectural functionality merely to accommodate another microcontroller.

## 3. Target Microcontrollers

The following microcontrollers shall be investigated and supported.

| Manufacturer | Microcontroller | Implementation status |
|---|---|---|
| NXP/Freescale | MPC5604P | Pending reference audit |
| NXP/Freescale | MPC5607B | Pending reference audit |
| STMicroelectronics | SPC560B50 | Pending reference audit |
| NXP/Freescale | MPC5748G | Pending reference audit |
| NXP/Freescale | MPC5746C | Pending reference audit |
| NXP/Freescale | MPC5534 | Pending reference audit |
| NXP/Freescale | MPC5644A | Pending reference audit |
| STMicroelectronics | SPC564A80 | Pending reference audit |
| STMicroelectronics | SPC58NH92 | Pending reference audit |
| STMicroelectronics | SPC56EL60 | Pending reference audit |
| NXP/Freescale | MPC5553 | Pending reference audit |
| NXP/Freescale | MPC5554 | Pending reference audit |
| NXP/Freescale | MPC5565 | Pending reference audit |
| NXP/Freescale | MPC5566 | Pending reference audit |
| NXP/Freescale | MPC5674F | Pending reference audit |
| NXP/Freescale | MPC5676R | Pending reference audit |
| NXP/Freescale | MPC5777 | Resolve exact silicon designation |

The existing MPC5744P implementation shall also be audited as a regression target and as a reference for the intended chip alias behavior.

The above list is a list of silicon targets, not a list of processor architectures.

## 4. Reference Documentation Audit

### 4.1 Canonical reference directory

All authoritative implementation reference material shall reside in:

```text
reference/
```

Recursively inventory the contents of this directory before beginning implementation.

Identify all applicable:

- Microcontroller reference manuals.
- Microcontroller datasheets.
- Processor core reference manuals.
- Processor core family reference manuals.
- Power ISA and PowerPC architecture specifications.
- Book E architecture specifications.
- VLE programming references.
- SPE programming interface manuals.
- SPE2 programming interface manuals.
- EFPU and EFPU2 architecture specifications.
- Auxiliary Processing Unit specifications.
- Embedded ABI specifications.
- ELF relocation specifications.
- Processor pipeline and execution resource specifications.
- Silicon errata.
- Core errata.
- Boot and reset documentation.
- Multicore startup documentation.
- Memory maps and flash organization documentation.

A datasheet shall not be considered an adequate substitute for a processor core reference manual.

A processor family manual shall not be considered an adequate substitute for a specific processor variant manual unless the documentation explicitly establishes that equivalence.

### 4.2 Missing documentation

When reference material is unavailable, incomplete, ambiguous, or contradictory, explicitly report the deficiency to the user.

For each missing document, provide:

| Field | Required information |
|---|---|
| Affected silicon | Exact microcontroller designation |
| Affected core | Exact processor core variant, if known |
| Document title | Official title, if identifiable |
| Document number | Manufacturer document identifier |
| Revision | Applicable or required revision |
| Missing information | Specific architectural information unavailable |
| Blocked functionality | Implementation and verification work that cannot proceed |
| Manufacturer | Responsible document publisher |
| Acquisition location | Official URL or document portal, if identifiable |

Do not fabricate document numbers, revisions, architectural capabilities, or core designations.

Do not silently substitute documentation from a related microcontroller or processor core.

Continue implementation of independently documented targets while isolating blocked work.

An affected target shall not be represented as fully supported until its outstanding reference deficiencies have been resolved.

### 4.3 Reference traceability

Maintain a silicon and processor architecture capability matrix containing:

- Exact silicon part number.
- Exact processor core variant.
- Number of physical cores.
- Number of independently programmable application cores.
- Lockstep configuration.
- Core operating modes.
- Supported instruction encodings.
- Supported architectural extensions.
- Supported compiler CPU aliases.
- Applicable reference documents.
- Relevant document sections, chapters, and tables.
- Implementation status.
- Verification status.
- Known errata and limitations.

Use existing repository documentation locations and conventions for this matrix.

## 5. Silicon and Processor Architecture Separation

Maintain an explicit distinction between:

1. Microcontroller silicon designation.
2. Processor core family.
3. Exact processor core variant.
4. Instruction-set architecture.
5. Instruction encoding.
6. Architectural extensions.
7. Microarchitectural execution resources.
8. Physical processor instance.
9. Logical application processor.
10. Application memory layout.

A microcontroller is not itself a processor architecture.

Multiple microcontrollers may instantiate the same processor core variant. Conversely, a single microcontroller may contain multiple processor core variants.

Implement shared architectural functionality at the appropriate processor architecture level and associate silicon aliases with that implementation.

Do not create separate instruction definitions or scheduling models for two silicon targets when their documented processor implementations are identical.

## 6. Compiler CPU Selection

### 6.1 Canonical core names

The canonical compiler CPU identifier shall identify an exact documented processor core variant.

For example:

```bash
-mcpu=e200z4251n3
-mcpu=e200z759n3
-mcpu=e200z760
```

These examples illustrate the required naming granularity. Actual supported names shall be established from the reference documentation.

Exact core identifiers shall be implemented consistently across all applicable LLVM and Clang components.

### 6.2 Ambiguous processor family names

A processor family name shall not be used to select an arbitrary member of that family.

For example, where multiple distinct documented variants exist:

```bash
-mcpu=e200z4
-mcpu=e200z6
-mcpu=e200z7
```

These names shall produce a hard compiler error if they do not unambiguously identify a single processor architecture.

The compiler shall not:

- Select a default family member.
- Select the first matching processor.
- Select the newest processor.
- Select the most commonly used processor.
- Select a processor based on historical GCC behavior.
- Silently degrade to a generic PowerPC processor.
- Continue compilation after issuing only a warning.

Where possible, the diagnostic shall enumerate the valid exact processor variants.

Illustrative diagnostic:

```text
error: CPU 'e200z7' is ambiguous
note: specify an exact supported e200z7 processor variant
note: supported variants: ...
```

Apply this rule to every processor family with multiple architecturally distinguishable variants.

### 6.3 Unambiguous silicon aliases

A silicon part number may be accepted as an `-mcpu` alias when every independently programmable application processor within that silicon implements the same exact processor core variant and instruction-set configuration.

For example:

```bash
-mcpu=mpc5744p
```

The silicon alias shall resolve internally to its exact documented processor core.

The alias shall inherit the canonical processor definition rather than create a separate processor implementation.

Compilation using the silicon alias shall produce the same architectural code generation behavior as compilation using the corresponding exact core identifier, provided all other compiler options are identical.

Silicon identification macros may differ where such behavior is intentionally documented.

### 6.4 Silicon alias acceptance matrix

| Silicon configuration | Chip-level `-mcpu` alias |
|---|---|
| Single processor core with one documented ISA configuration | Permitted |
| Multiple identical application cores | Permitted |
| Multiple identical cores operating in lockstep | Permitted |
| Multiple different processor core variants | Prohibited |
| Identical base cores with different architectural extensions | Prohibited |
| Cores with different instruction encoding capabilities | Prohibited |
| Incomplete or ambiguous silicon designation | Prohibited |
| Undocumented processor configuration | Prohibited pending documentation |

The presence of multiple physical cores does not independently prohibit a silicon alias.

The determining factor is whether the silicon identifier unambiguously resolves to a single compiler processor architecture.

### 6.5 Heterogeneous multicore silicon

For silicon containing multiple distinct application processor architectures, require explicit processor core selection.

For example:

```bash
clang --target=powerpc-unknown-eabi \
    -mcpu=<exact-core-variant-0> \
    -c application_core0.c

clang --target=powerpc-unknown-eabi \
    -mcpu=<exact-core-variant-1> \
    -c application_core1.c
```

Use the existing repository target triple conventions rather than introducing new triples solely for these microcontrollers.

An attempt to compile using an ambiguous heterogeneous silicon designation shall produce a hard compiler error.

The diagnostic should identify the documented processor variants associated with that silicon.

Do not automatically compile multiple applications, generate multiple ELFs, or select a physical processor instance based on the silicon alias.

### 6.6 Ambiguous silicon part numbers

Incomplete silicon designations shall produce a hard compiler error when multiple documented variants exist.

For example:

```bash
-mcpu=mpc5777
```

If the reference documentation establishes that multiple distinct silicon variants exist under this designation, the unsuffixed designation shall be rejected.

Exact documented part numbers shall be evaluated independently for alias eligibility.

Do not assume that illustrative suffixes such as `MPC5777A` or `MPC5777B` are actual manufactured devices. Establish valid part numbers using authoritative references.

The compiler shall never infer an omitted silicon suffix.

Apply this policy consistently to all supported silicon families, not only MPC5777.

### 6.7 Feature override validation

Explicit compiler feature options shall not permit an unsupported processor configuration to be silently constructed.

Validate applicable combinations of:

- `-mcpu`
- `-march`, where supported
- `-mattr`, where applicable
- VLE-related options.
- SPE-related options.
- Floating-point options.
- ABI options.
- Architectural extension options.

Disabling an optional supported architectural feature may be permitted when consistent with the processor architecture and ABI.

Enabling a feature that the selected processor cannot execute shall produce a hard error through the appropriate supported compiler interface.

Follow existing LLVM mechanisms for handling target feature dependencies, incompatibilities, and validation.

## 7. Complete Architectural Implementation

Implement every documented architectural capability applicable to each exact processor core.

Support shall include instruction encoding, decoding, assembly, disassembly, compiler code generation, feature validation, scheduling, and testing wherever applicable.

### 7.1 Instruction-set coverage

| Architectural component | Required scope |
|---|---|
| PowerPC base instructions | All applicable documented instructions |
| Book E | All applicable documented instructions and architectural behavior |
| VLE | All applicable 16-bit and 32-bit instruction encodings |
| SPE | Complete applicable instruction-set coverage |
| SPE2 | Complete applicable instruction-set coverage |
| EFPU | Complete applicable instruction-set coverage |
| EFPU2 | Complete applicable instruction-set coverage |
| DSP extensions | All documented applicable operations |
| Atomic instructions | All supported synchronization and atomic operations |
| Cache management | All documented applicable instructions |
| Memory management | All documented applicable instructions |
| Exception control | All documented applicable instructions |
| Privileged instructions | All documented applicable instructions |
| Special-purpose registers | Documented identifiers and applicable access instructions |
| Auxiliary Processing Units | All applicable documented compiler-visible capabilities |

The existence of an instruction in another PowerPC implementation shall not establish its availability on an e200 core.

Each instruction shall have the appropriate processor feature predicates.

Instructions unavailable on the selected processor shall be rejected by the assembler and shall not be generated by the compiler.

### 7.2 SPE and SPE2

Fully implement the applicable Signal Processing Engine architecture using the available SPE and SPE2 reference documentation.

Audit and implement:

- Instruction definitions and encodings.
- Register representation.
- Scalar and packed operations.
- Integer arithmetic.
- Floating-point operations.
- Saturating arithmetic.
- Multiply-accumulate operations.
- Accumulator behavior.
- Comparison operations.
- Conversion operations.
- Status and control register access.
- Architectural side effects.
- Instruction availability.
- Register allocation constraints.
- ABI interactions.
- Instruction scheduling.
- LLVM IR lowering.
- Compiler intrinsics where justified.

Do not treat SPE2 as merely an alias for SPE.

Implement shared instructions once and distinguish differing architectural capabilities through appropriate feature definitions.

### 7.3 EFPU and EFPU2

Fully implement applicable Embedded Floating-Point Unit functionality.

Determine the exact capabilities of each processor variant from its reference material.

Audit and implement, wherever applicable:

- Single-precision operations.
- Double-precision operations.
- Scalar floating-point operations.
- Supported packed floating-point operations.
- Floating-point comparisons.
- Integer and floating-point conversions.
- Rounding behavior.
- Exception behavior.
- Floating-point status and control.
- Register representation.
- Calling conventions.
- ABI compatibility.
- Software floating-point fallback.
- Instruction availability and restrictions.
- Instruction scheduling and latency.

Do not infer EFPU2 functionality from EFPU, SPE, SPE2, or conventional desktop PowerPC floating-point implementations.

### 7.4 LLVM code generation

Instructions and architectural capabilities shall be exposed to compiler code generation wherever semantically appropriate.

Audit and implement:

- LLVM IR lowering.
- SelectionDAG integration.
- GlobalISel integration where supported by the existing backend.
- Legalization.
- Instruction selection.
- Register allocation.
- Register classes and subclasses.
- Subregister relationships.
- Calling conventions.
- Stack frame lowering.
- Function prologues and epilogues.
- Branch generation.
- Branch relaxation.
- Constant materialization.
- Address generation.
- Load and store selection.
- Integer and floating-point arithmetic.
- Atomic operations.
- Memory barriers.
- Target-specific optimizations.
- Inline assembly constraints.
- Builtins and intrinsics where appropriate.

Do not introduce an unnecessary second instruction-selection implementation where the existing PowerPC backend does not support one.

Where an instruction has no appropriate high-level language representation, complete assembler and disassembler support is acceptable. Introduce compiler intrinsics only when justified by established LLVM conventions.

An instruction appearing in TableGen does not, by itself, constitute complete compiler support.

## 8. Microarchitecture and Scheduling

Each exact processor core variant shall have a reference-driven scheduling model.

Do not reuse a generic e200 scheduling model if documented execution characteristics differ.

Implement or verify:

| Characteristic | Required verification |
|---|---|
| Pipeline depth | Applicable documented pipeline stages |
| Issue width | Maximum supported instruction issue rate |
| Dispatch width | Documented dispatch capabilities |
| Execution units | Available functional units |
| Execution resources | Resource occupancy and contention |
| Instruction latency | Documented result availability |
| Reciprocal throughput | Documented execution throughput |
| Load latency | Applicable load-use latency |
| Store behavior | Applicable execution resources and restrictions |
| Branch prediction | Documented capabilities |
| Branch misprediction | Documented recovery penalty |
| Instruction pairing | Superscalar pairing restrictions |
| Forwarding | Documented dependency behavior |
| Serialization | Instructions requiring serialization |
| Floating-point execution | Applicable execution resources and latencies |
| SPE/SPE2 execution | Applicable execution resources and latencies |
| VLE execution | Applicable encoding and execution considerations |

Use LLVM's established processor scheduling infrastructure, including appropriate TableGen constructs such as `SchedMachineModel`, `ProcResource`, `WriteRes`, and `ReadAdvance`.

Represent architectural behavior separately from microarchitectural scheduling behavior.

Do not invent timing values where documentation is unavailable.

Where a conservative scheduling approximation is unavoidable, explicitly document:

- The missing reference information.
- The selected conservative approximation.
- The reason for the approximation.
- Its expected impact on generated code.
- The verification work necessary to replace it.

Such a model shall not be represented as cycle-accurate or fully verified.

## 9. Multicore Application Architecture

### 9.1 Fundamental approach

Each independently executing application processor shall have its own independently compiled and linked executable.

LLVM shall compile for the selected processor architecture.

The application build system shall determine:

- Which physical processor executes the application.
- The application entry point.
- Flash allocation.
- SRAM allocation.
- Shared memory allocation.
- Stack allocation.
- Exception vector placement.
- Startup behavior.
- Secondary processor release.
- Final flash image composition.

Do not introduce silicon-specific multicore orchestration into the compiler.

### 9.2 Homogeneous multicore silicon

Identical processor cores may use the same canonical `-mcpu` identifier or an eligible silicon alias.

Each independently executing processor application shall nevertheless have its own executable and linker configuration.

For example:

```text
core0.elf
core1.elf
```

The processor instances may execute different applications even though their compiler architecture is identical.

### 9.3 Heterogeneous multicore silicon

Each application processor shall be compiled using its exact documented processor core variant.

For example:

```text
core0/
    application.c
    startup.S
    linker.ld

core1/
    application.c
    startup.S
    linker.ld

core2/
    application.c
    startup.S
    linker.ld
```

Each application shall produce a separate ELF:

```text
core0.elf
core1.elf
core2.elf
```

The directory structure is illustrative. Follow existing application example conventions.

### 9.4 Lockstep configurations

A processor pair operating in lockstep shall be treated as a single logical application processor when established by the reference documentation.

Do not generate an independent application image for a lockstep checker core.

Do not interpret the physical processor count as the number of independently programmable application processors.

Where silicon supports configurable lockstep and independent execution modes, document the applicable configuration and demonstrate only reference-supported startup behavior.

## 10. Multicore Startup and Linker Configuration

### 10.1 Responsibility separation

Multicore startup shall be implemented primarily through application startup code, linker scripts, and the documented silicon boot-control mechanism.

The LLVM backend shall not be responsible for releasing secondary cores.

The linker shall establish application addresses, entry points, sections, and symbols. Startup code shall perform the required hardware register operations to release secondary processors.

### 10.2 Independent application linker scripts

Each independently executing processor application shall have a linker script appropriate to its assigned memory regions.

Each linker script shall define, wherever applicable:

- ELF entry point.
- Executable flash region.
- Initialized data region.
- Uninitialized data region.
- Processor-local SRAM.
- Shared SRAM.
- Stack region.
- Heap region, where applicable.
- Exception vector location.
- Interrupt vector location.
- Reset or startup entry.
- Small-data sections.
- ABI-required sections.
- Boot configuration sections.
- Interprocessor communication regions.

Define both load memory addresses and virtual memory addresses where required.

Use linker assertions to detect invalid memory placement, region overflow, alignment violations, and unintended section overlap within each executable.

### 10.3 Secondary core release

For silicon supporting independently executing secondary processors, reference applications shall demonstrate how to:

1. Identify the documented primary boot processor.
2. Initialize required shared hardware resources.
3. Initialize applicable clocks and memory.
4. Initialize required SRAM or ECC-protected memory.
5. Establish the secondary processor startup addresses.
6. Perform the required hardware boot-control sequence.
7. Release the secondary processor from reset or its inactive state.
8. Execute the secondary processor's startup routine.
9. Initialize its private runtime environment.
10. Transfer execution to its application entry point.

The startup address shall correspond to the actual linked application entry or documented boot entry location.

Do not confuse:

- ELF `e_entry`.
- Linker-defined entry symbols.
- Hardware reset vectors.
- Boot configuration addresses.
- Secondary processor release addresses.
- Application `main()`.

Their relationships shall be established from the applicable silicon reference manual.

Where one application needs another application's startup address, use an explicit application memory layout or application-level generation of linker symbols and startup constants.

Do not introduce a custom LLVM multicore linker extension.

### 10.4 Shared memory

Where applicable, example applications shall demonstrate deterministic shared memory placement across independently linked ELFs.

Document:

- Memory ownership.
- Initialization ownership.
- Synchronization requirements.
- Cache coherency considerations.
- Memory barriers.
- Alignment requirements.
- Atomic operation availability.
- Interprocessor communication.

Shared memory shall not be independently initialized by multiple processor applications unless explicitly intended.

## 11. External Multicore ELF Composition

### 11.1 Independent compilation

Each processor application shall be independently compiled and linked using the appropriate processor architecture, ABI, and linker script.

Illustrative build flow:

```text
Core 0 source files
    |
    v
Clang / LLVM / LLD
    |
    v
core0.elf

Core 1 source files
    |
    v
Clang / LLVM / LLD
    |
    v
core1.elf

Core 2 source files
    |
    v
Clang / LLVM / LLD
    |
    v
core2.elf
```

### 11.2 External image composition

The independently linked executables shall subsequently be composed using established external tools.

```text
core0.elf --------+
                  |
core1.elf --------+--> External image composition --> firmware.elf
                  |
core2.elf --------+
```

The external composition workflow may use intermediate S-record, Intel HEX, or other appropriate address-preserving formats.

The final output shall preserve the intended physical programming addresses of all participating application images.

Use an existing external tool that demonstrably supports the required input and output formats.

Do not assume that an S-record utility can directly emit a valid ELF executable. Verify its documented capabilities and, if necessary, use a validated conversion or composition toolchain.

### 11.3 Combined image requirements

The combined programming image shall:

- Preserve all required loadable data.
- Preserve intended flash addresses.
- Preserve required boot configuration data.
- Detect conflicting load address ranges.
- Detect unintended application overlap.
- Preserve sparse address regions appropriately.
- Avoid relocating independently linked applications.
- Avoid relinking the processor applications against one another.
- Be suitable for the documented silicon memory layout.

The original per-core ELFs shall remain the authoritative artifacts for debugging, symbol resolution, disassembly, and application-level verification.

A combined ELF used as a programming image does not need to represent all constituent applications as one conventional executable with multiple independent ELF entry points.

### 11.4 Application build orchestration

Use application-level Makefiles to orchestrate:

```text
compile-core0
compile-core1
compile-core2
link-core0
link-core1
link-core2
validate-memory-layout
compose-firmware
```

Only generate targets corresponding to actual independently executing processors.

External image composition shall not become a responsibility of Clang, LLVM, or LLD.

Do not introduce:

- A new LLVM executable.
- A custom multicore compiler driver.
- A multicore linker mode.
- A `SingleELF` compiler mode.
- A multicore-specific LLVM IR representation.
- Compiler-managed secondary processor startup.
- A proprietary application build framework.

## 12. LLVM MC Implementation

Fully implement applicable assembler and disassembler functionality through the existing LLVM MC infrastructure.

Verify:

- Instruction mnemonics.
- Instruction aliases.
- Operand parsing.
- Register parsing.
- Immediate operand constraints.
- Instruction encodings.
- Instruction decoding.
- Instruction availability predicates.
- Instruction modifiers.
- Fixups.
- Relocations.
- Symbol expressions.
- Section handling.
- Instruction alignment.
- Instruction endianness.
- VLE instruction length decoding.
- Mixed instruction encoding restrictions.
- Invalid instruction diagnostics.
- Invalid operand diagnostics.
- Privileged instruction availability.

Exercise the existing tools:

```text
llvm-mc
llvm-objdump
llvm-readobj
llvm-readelf
llvm-objcopy
```

Do not introduce alternate assembler or disassembler implementations.

## 13. ABI, ELF, and LLD Support

Audit and fully implement all applicable PowerPC Embedded ABI functionality.

### 13.1 ABI

Verify:

- Argument passing.
- Return values.
- Register preservation.
- Stack alignment.
- Stack frame layout.
- Structure passing.
- Floating-point argument passing.
- SPE and SPE2 ABI behavior.
- Variadic functions.
- Small-data areas.
- Register conventions.
- Function pointer representation.
- Alignment requirements.
- Exception unwinding, where applicable.
- Debug information.
- Object-file compatibility.

### 13.2 ELF

Verify:

- ELF architecture identifiers.
- ELF machine flags.
- Applicable ELF attributes.
- Section flags.
- VLE section identification.
- Symbol representation.
- Instruction encoding identification.
- Relocation definitions.
- Debug information.
- Loadable segment construction.

### 13.3 Relocations

Implement all applicable documented relocation types, including those defined by:

- PowerPC ELF specifications.
- PowerPC Embedded ABI specifications.
- VLE relocation specifications.
- Applicable embedded relocation extensions.

Audit applicable `R_PPC_EMB_*` and `R_PPC_VLE_*` relocations.

Implement consistent behavior across:

- LLVM MC.
- LLVM object generation.
- LLVM object inspection tools.
- LLVM disassembly tools.
- LLD.
- Applicable relocation handling in existing LLVM components.

Test relocation calculation, range checking, overflow diagnostics, addend handling, and instruction field insertion.

### 13.4 Linker behavior

LLD shall support independently linking each application using the established embedded linker-script mechanisms.

Verify:

- Memory region definitions.
- Explicit entry points.
- Section placement.
- Load and execution address separation.
- Small-data section placement.
- VLE and non-VLE section handling.
- Relocation processing.
- Symbol generation.
- Linker assertions.
- Alignment.
- Branch displacement handling.
- Branch relaxation and thunks where applicable.
- Debug section preservation.
- Applicable incompatible object-file diagnostics.

Do not introduce a new linker language or multicore-specific LLD mode.

## 14. Clang Integration

Ensure that each supported processor architecture and eligible silicon alias is consistently recognized by Clang.

Implement or verify:

- CPU name validation.
- Silicon alias resolution.
- Target feature selection.
- Target feature validation.
- Architecture-specific predefined macros.
- ABI selection.
- Inline assembly constraints.
- Register names.
- Compiler builtins.
- Intrinsics.
- Driver option forwarding.
- Floating-point configuration.
- Processor-specific diagnostics.
- Target information reporting.

Ensure consistent CPU selection behavior across applicable LLVM tools.

Do not allow Clang and LLVM to resolve the same CPU identifier to different processor implementations.

## 15. Compiler-RT

Audit applicable Compiler-RT support for the supported embedded processor architectures.

Implement or verify:

- Integer arithmetic helper routines.
- Software floating-point helper routines.
- Conversion routines.
- Extended precision arithmetic where required.
- Division and modulo routines.
- Atomic helper routines where applicable.
- ABI-required runtime functions.

Runtime implementations shall be compiled using an appropriate supported processor architecture.

Do not permit Compiler-RT to introduce instructions unavailable on the processor for which the runtime is built.

Do not unnecessarily duplicate existing portable implementations.

Operating-system-dependent runtimes and sanitizers shall not be represented as supported on bare-metal targets unless their required execution environment is available.

## 16. Implementation Scope Boundaries

| Component | Scope |
|---|---|
| LLVM PowerPC backend | Complete applicable implementation |
| LLVM MC | Complete applicable implementation |
| Clang | Complete applicable implementation |
| LLD | Complete applicable embedded ABI and relocation support |
| Compiler-RT | Applicable bare-metal runtime support |
| LLVM object inspection tools | Applicable support |
| Processor scheduling models | Complete reference-driven implementation |
| Processor core definitions | Exact documented variants |
| Silicon CPU aliases | Eligible unambiguous aliases only |
| Startup code | Reference application examples |
| Linker scripts | Reference application examples |
| Multicore startup | Reference application examples |
| Application Makefiles | Reference application examples |
| External image composition | Demonstrated application-level workflow |
| Chip-specific peripheral headers | Out of scope |
| Peripheral drivers | Out of scope |
| Hardware abstraction layers | Out of scope |
| Board support packages | Out of scope |
| QEMU | Out of scope |
| Flash programming tools | Out of scope |
| Debug probe integration | Out of scope |
| RTOS ports | Out of scope |
| New LLVM executables | Out of scope |

Do not expand the implementation into a microcontroller SDK.

Architectural instructions that control peripheral-independent processor functionality remain in scope.

## 17. Verification and Regression Testing

### 17.1 CPU selection tests

Create positive and negative regression tests for:

| Test | Expected behavior |
|---|---|
| Exact documented processor variant | Accepted |
| Eligible silicon alias | Accepted |
| Ambiguous processor family | Hard error |
| Heterogeneous silicon alias | Hard error |
| Incomplete ambiguous silicon designation | Hard error |
| Unknown silicon designation | Hard error |
| Unknown processor variant | Hard error |
| Unsupported architectural feature | Hard error through the applicable validated interface |
| Unsupported instruction | Assembler error |
| Alias versus canonical processor | Equivalent architectural code generation |
| Existing MPC5744P support | No regression |

Verify equivalent selection behavior through all applicable compiler and LLVM tool interfaces.

### 17.2 Instruction coverage tests

For every implemented instruction or instruction family, establish appropriate coverage for:

- Valid assembly.
- Correct machine encoding.
- Correct disassembly.
- Assembly/disassembly round-trip.
- Operand boundary conditions.
- Invalid operands.
- Invalid registers.
- Unsupported processor rejection.
- Architectural feature gating.
- Relocation behavior where applicable.
- Compiler-generated instruction selection where applicable.

Include tests for instructions that exist on related cores but are unavailable on the selected core.

### 17.3 Code generation tests

Verify applicable code generation at:

```text
-O0
-O1
-O2
-O3
-Os
-Oz
```

Include:

- Integer arithmetic.
- Floating-point arithmetic.
- DSP operations.
- Function calls.
- Interrupt-related compiler attributes where supported.
- Register preservation.
- Stack manipulation.
- Control flow.
- Memory access.
- Atomic operations.
- Inline assembly.
- Builtins.
- Target intrinsics.
- ABI interoperability.
- Instruction availability.
- VLE generation.
- Book E generation.
- SPE generation.
- SPE2 generation.
- EFPU generation.
- EFPU2 generation.

The compiler shall never generate an instruction unavailable on the selected processor at any optimization level.

### 17.4 Scheduling tests

Verify each documented scheduling model using appropriate LLVM testing facilities.

Where applicable, verify:

- Processor scheduling model selection.
- Execution resource definitions.
- Issue width.
- Instruction latency.
- Resource utilization.
- Instruction pairing restrictions.
- Load-use dependencies.
- Floating-point dependencies.
- SPE and SPE2 dependencies.
- Dependency forwarding.

Use `llvm-mca` where compatible with the implemented processor scheduling infrastructure.

Do not represent scheduling analysis as hardware timing verification.

### 17.5 ABI and linker tests

Verify:

- Calling convention compatibility.
- Register preservation.
- Stack layout.
- Argument and return value placement.
- Small-data area placement.
- ELF attributes.
- ELF section flags.
- Relocation processing.
- Linker script behavior.
- Memory region overflow detection.
- Entry point selection.
- Invalid relocation diagnostics.
- Applicable incompatible object-file rejection.
- Compiler-RT compatibility.

### 17.6 Multicore application tests

Create reference application build tests for applicable silicon configurations:

1. Single independently programmable processor.
2. Homogeneous independent multicore processors.
3. Heterogeneous independent multicore processors.
4. Lockstep processors.
5. Silicon supporting configurable lockstep and independent operation, where documented.

Verify that:

- Each independent processor application produces its own ELF.
- Each ELF targets the correct processor architecture.
- Each ELF has the correct application entry point.
- Each ELF contains only supported instructions.
- Each ELF occupies its assigned memory regions.
- Secondary startup addresses match the linked applications.
- Shared memory is placed consistently.
- Unintended load address overlaps are detected.
- The external composition workflow preserves programming addresses.
- Original per-core debugging artifacts are retained.
- The combined programming image contains the required boot configuration.

Hardware execution verification shall be reported separately from static build and image verification.

### 17.7 Existing functionality

Run the relevant existing LLVM regression suites.

At minimum, include applicable tests from:

```text
llvm/test/CodeGen/PowerPC/
llvm/test/MC/PowerPC/
llvm/test/Transforms/
clang/test/Driver/
clang/test/CodeGen/
clang/test/Preprocessor/
lld/test/ELF/
compiler-rt/test/
```

Use established repository test configurations and naming conventions.

Do not weaken, disable, or remove unrelated tests to obtain a passing result.

## 18. Instruction and Architecture Coverage Matrix

Maintain a processor-specific implementation coverage matrix.

| Core variant | Book E | VLE | SPE | SPE2 | EFPU | EFPU2 | Scheduling | ABI | MC | CodeGen |
|---|---|---|---|---|---|---|---|---|---|---|
| Exact documented core | TBD | TBD | TBD | TBD | TBD | TBD | TBD | TBD | TBD | TBD |

Populate this matrix only after inspecting the applicable references and implementation.

Use the following status definitions:

| Status | Meaning |
|---|---|
| N/A | Feature is not implemented by the physical processor |
| Missing | Feature exists but compiler support is absent |
| Partial | Some applicable functionality is implemented |
| Implemented | All applicable functionality has been implemented |
| Verified | Implementation passes the applicable reference-based verification |
| Blocked | Required reference material or implementation dependency is unavailable |

Do not confuse `N/A` with `Missing`.

An architectural feature unsupported by the physical processor is not an implementation deficiency.

A feature shall not be marked `Verified` solely because existing tests pass. Verification shall establish coverage against the applicable documentation.

## 19. Implementation Phases

### Phase 1: Repository and reference audit

- Read repository instructions.
- Inventory `reference/`.
- Inventory existing processor definitions.
- Inventory existing instruction definitions.
- Inventory existing architectural features.
- Inventory existing scheduling models.
- Inventory existing ABI and relocation support.
- Identify reference deficiencies.
- Resolve exact silicon part numbers.
- Establish the initial silicon and core capability matrix.

### Phase 2: Architectural gap analysis

- Compare each documented processor variant against the current implementation.
- Identify missing instructions.
- Identify incorrect instruction encodings.
- Identify incorrect feature predicates.
- Identify unsupported or incorrectly supported architectural extensions.
- Identify scheduling deficiencies.
- Identify ABI deficiencies.
- Identify relocation deficiencies.
- Identify incorrect existing CPU aliases.
- Establish implementation dependencies.

### Phase 3: Processor architecture implementation

- Implement missing architectural features.
- Implement exact processor variants.
- Implement applicable instructions.
- Implement processor-specific feature predicates.
- Implement processor-specific scheduling models.
- Implement compiler code generation.
- Implement applicable assembler and disassembler functionality.

Implement shared architectural functionality before adding dependent silicon aliases.

### Phase 4: CPU selection and silicon aliases

- Implement canonical processor names.
- Implement eligible silicon aliases.
- Reject ambiguous processor families.
- Reject ambiguous silicon designations.
- Reject heterogeneous silicon aliases.
- Implement useful diagnostics.
- Validate target feature combinations.
- Establish consistent behavior across LLVM and Clang.

### Phase 5: ABI, relocation, and runtime completion

- Complete applicable EABI functionality.
- Complete applicable ELF functionality.
- Complete relocation support.
- Complete LLD support.
- Complete applicable Compiler-RT functionality.
- Verify interoperability between supported compiler components.

### Phase 6: Reference applications

- Implement representative single-core applications.
- Implement representative homogeneous multicore applications.
- Implement representative heterogeneous multicore applications.
- Implement appropriate lockstep examples.
- Establish independent linker configurations.
- Implement documented secondary processor startup.
- Demonstrate external image composition.
- Verify memory layouts.

### Phase 7: Verification and regression testing

- Complete instruction coverage tests.
- Complete processor feature tests.
- Complete code generation tests.
- Complete scheduling tests.
- Complete ABI tests.
- Complete relocation tests.
- Complete multicore build tests.
- Run existing applicable regression suites.

### Phase 8: Documentation and final audit

- Update processor support documentation.
- Update silicon alias documentation.
- Document rejected ambiguous identifiers.
- Document multicore application build examples.
- Document external image composition.
- Update capability matrices.
- Report outstanding reference deficiencies.
- Audit every requested silicon target against its documented architecture.
- Report implementation and verification status.

## 20. Engineering Quality Requirements

All implementation shall remain idiomatic LLVM.

Prefer:

- Existing PowerPC backend infrastructure.
- TableGen instruction definitions.
- Established subtarget feature mechanisms.
- Existing register definitions.
- Established scheduling infrastructure.
- Existing target lowering mechanisms.
- Existing assembler and disassembler infrastructure.
- Existing LLVM diagnostic mechanisms.
- Existing LLVM regression testing mechanisms.

Avoid:

- Hard-coded silicon-specific branches in generic instruction selection.
- Duplicate processor definitions.
- Duplicate instruction definitions.
- Duplicate scheduling models for architecturally identical processors.
- Unnecessary compiler command-line options.
- Unnecessary target triples.
- Custom ELF formats.
- Proprietary build orchestration.
- Generic processor fallbacks.
- Undocumented processor assumptions.
- Vendor-toolchain compatibility hacks that violate established LLVM architecture.
- Feature creep.

Where an existing implementation conflicts with the reference documentation, correct the implementation rather than adding another compatibility layer.

## 21. Commit Strategy

Follow the established repository commit format and all applicable repository instructions.

Each commit shall represent a logically atomic engineering change.

Examples of appropriate commit boundaries include:

- Correcting an existing instruction encoding.
- Adding a documented architectural extension.
- Adding an exact processor variant.
- Adding a scheduling model.
- Adding a set of architecturally related instructions.
- Implementing a relocation family.
- Adding silicon alias validation.
- Adding an ambiguous CPU diagnostic.
- Adding a reference application.
- Adding an external image composition example.

Include corresponding regression tests in the same atomic change wherever practical.

Do not combine unrelated architectural work into a single large commit.

Do not modify `reqs/` as part of this effort.

## 22. Definition of Done

A requested silicon target shall be considered fully supported only when:

- [ ] Its exact silicon designation has been verified.
- [ ] All constituent processor core variants have been identified.
- [ ] Physical and logical processor counts have been established.
- [ ] Lockstep behavior has been established.
- [ ] All applicable instruction sets have been identified.
- [ ] All applicable architectural extensions have been identified.
- [ ] All applicable instruction definitions have been implemented.
- [ ] All applicable instruction encodings have been verified.
- [ ] All applicable assembler functionality has been implemented.
- [ ] All applicable disassembler functionality has been implemented.
- [ ] All appropriate compiler code generation has been implemented.
- [ ] All applicable processor feature predicates have been verified.
- [ ] The processor scheduling model has been implemented and verified against available references.
- [ ] Applicable ABI functionality has been implemented.
- [ ] Applicable ELF functionality has been implemented.
- [ ] Applicable relocations have been implemented.
- [ ] Applicable LLD functionality has been verified.
- [ ] Applicable Compiler-RT functionality has been verified.
- [ ] CPU alias eligibility has been established.
- [ ] Ambiguous identifiers produce hard errors.
- [ ] Unsupported instructions are rejected.
- [ ] Unsupported feature combinations are appropriately rejected.
- [ ] Positive regression tests pass.
- [ ] Negative regression tests pass.
- [ ] Existing applicable regression tests pass.
- [ ] Applicable reference applications compile and link.
- [ ] Applicable independent multicore startup has been demonstrated at the supported verification level.
- [ ] Applicable external image composition has been demonstrated.
- [ ] Documentation has been updated.
- [ ] Reference traceability has been established.
- [ ] Outstanding reference deficiencies have been resolved.

Hardware execution verification shall be explicitly distinguished from compiler implementation verification.

Do not claim hardware validation, production readiness, functional safety qualification, or cycle accuracy without supporting evidence.

## 23. Final Implementation Report

Upon completion, provide a concise technical report containing the following.

### 23.1 Silicon support matrix

| Silicon | Exact core variants | Physical cores | Independent cores | Lockstep | `-mcpu` alias | Status |
|---|---|---:|---:|---|---|---|

Include every requested silicon designation and the MPC5744P regression target.

### 23.2 Processor architecture matrix

| Exact core | Book E | VLE | SPE | SPE2 | EFPU | EFPU2 | Scheduling | ABI |
|---|---|---|---|---|---|---|---|---|

### 23.3 Compiler identifier matrix

| Identifier | Accepted | Canonical processor | Reason |
|---|---|---|---|

Include accepted aliases, canonical processor identifiers, rejected family names, and rejected ambiguous silicon designations.

### 23.4 Instruction implementation coverage

| Processor | Documented applicable instructions | Implemented | Verified | Missing |
|---|---:|---:|---:|---:|

Define the counting methodology so that instruction aliases, encoding variants, and pseudo-instructions do not misleadingly inflate coverage.

### 23.5 Reference deficiencies

| Silicon/core | Missing document | Document number | Revision | Blocked functionality |
|---|---|---|---|---|

### 23.6 Verification results

Report:

- Tests added.
- Tests modified.
- Tests executed.
- Tests passed.
- Tests failed.
- Tests skipped.
- Outstanding implementation deficiencies.
- Outstanding verification deficiencies.
- Hardware verification status.
- Reference-based scheduling verification status.

### 23.7 Implementation summary

Identify:

- Processor variants added.
- Silicon aliases added.
- Ambiguous identifiers rejected.
- Architectural extensions implemented.
- Scheduling models implemented.
- Instructions implemented.
- Relocations implemented.
- ABI improvements.
- Compiler-RT improvements.
- Reference applications added.
- Existing implementation defects corrected.
- Remaining blockers.

## 24. Final Directives

The reference documentation is authoritative.

Exact processor variants are authoritative.

Silicon aliases are conveniences, not processor architectures.

Ambiguity shall result in a hard compiler error, not an assumption.

Each independently executing application processor shall have an independently compiled and linked ELF.

Processor startup is a responsibility of the application startup code and documented hardware boot mechanisms.

Application memory placement is a linker responsibility.

Multicore image composition is an external build-system responsibility.

LLVM shall remain LLVM.

Do not feature creep.

Do not guess.

Do not declare incomplete functionality complete.

Implement everything supported by the documented processor architecture, verify everything that can be verified, and explicitly identify everything that remains blocked.
