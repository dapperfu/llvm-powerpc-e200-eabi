# **Cursor Development Plan: Complete STMicroelectronics SPC570Sx Family Support**

## **1. Objective**

Implement complete LLVM/Clang PowerPC EABI/VLE toolchain support for every production microcontroller belonging to the STMicroelectronics SPC570Sx family, as defined by:

```
reference/**/rm0349-spc570sx-32bit-power-architecture-microcontroller-for-automotive-asild-applications-stmicroelectronics.pdf
```

The primary reference is STMicroelectronics RM0349, DocID024507, Revision 6, December 2015.&#x20;

[image](https://www.google.com/s2/favicons?domain=https://community.st.com\&sz=32)

Community+1



The implementation shall include complete support for the underlying e200z0h processor architecture, all applicable instructions, compiler functionality, assembler, disassembler, ABI, ELF relocations, scheduling, device definitions, linker scripts, and startup infrastructure.

This shall not be accomplished by aliasing the e200z0h to an existing generic e200z0 implementation.

All implementation shall be idiomatic LLVM, suitable for upstream review, and directly traceable to authoritative reference material.

## **2. Complete SPC570Sx Device Inventory**

The STMicroelectronics production datasheet, DocID024492, Revision 7, January 2018, identifies four device variants covered by this family.

All four shall be implemented.&#x20;

[image](https://www.google.com/s2/favicons?domain=https://www.st.com\&sz=32)

STMicroelectronics+2



| Device      | Main core | Checker core | Code flash | SRAM   | Package  |
| ----------- | --------- | ------------ | ---------- | ------ | -------- |
| SPC570S40E1 | e200z0h   | e200z0h      | 256 KiB    | 32 KiB | eTQFP64  |
| SPC570S40E3 | e200z0h   | e200z0h      | 256 KiB    | 32 KiB | eTQFP100 |
| SPC570S50E1 | e200z0h   | e200z0h      | 512 KiB    | 48 KiB | eTQFP64  |
| SPC570S50E3 | e200z0h   | e200z0h      | 512 KiB    | 48 KiB | eTQFP100 |

Sources: ST production datasheet DocID024492 Rev 7, RM0349 Rev 6, and AN5010 Table 1.

### **2.1 Architectural core inventory**

| Core    | Architectural role      | Physical instances per chip | Independently programmable |
| ------- | ----------------------- | --------------------------- | -------------------------- |
| e200z0h | Main processor, Core_0  | 1                           | Yes                        |
| e200z0h | Safety checker, Core_0s | 1                           | No                         |

Every device contains two physical processor cores operating in delayed lockstep. There is only one independently programmable application execution domain. RM0349 identifies these cores on pages 77 and 182.&#x20;

[image](https://www.google.com/s2/favicons?domain=https://www.st.com\&sz=32)

STMicroelectronics+2



Conceptual execution architecture, applicable to all four production device variants.

### **2.2 Scope totals**

Production device variants

# **4**

Unique e200 architectures

# **1**

Physical CPU cores per device

# **2**

Application ELF files per device

# **1**

Do not expand this task to include SPC574Sx, SPC56x, SPC574Kx, or other SPC5 families merely because they share similar naming conventions.

Enumerate the full production ordering codes in the device manifest, including package, temperature grade, and shipping variants. Do not create additional LLVM CPU architectures for ordering-code differences that do not affect instruction execution.

## **3. Exact Core Identification: e200z0Hn2p**

There is an important distinction between the generic core designation in RM0349 and the actual core implementation.

STMicroelectronics application note **AN4405, Transition from SPC560P50x to SPC570S50x**, page 11, identifies the following implementations:

| Processor family | Exact core implementation |
| ---------------- | ------------------------- |
| SPC560P50x       | `e200z0hn2`               |
| SPC570S50x       | `e200z0Hn2p`              |

Both implementations execute exclusively VLE-encoded instructions.&#x20;

[image](https://www.google.com/s2/favicons?domain=https://www.st.com\&sz=32)

STMicroelectronics+1



This distinction shall be investigated and preserved.

The expected canonical LLVM CPU identifier, following lowercase CPU naming conventions, is:

```
e200z0hn2p
```

Cursor shall verify this implementation identifier against all available references, including whether the SPC570S40 variants use the identical core implementation.

Do not collapse any of the following identifiers into a single interchangeable architecture:

```
e200z0
e200z0h
e200z0hn2
e200z0hn2p
```

Architectural equivalence must be demonstrated, not assumed from naming similarity.

## **4. Mandatory Repository and Git Instructions**

Before making any modifications:

1. Recursively read all applicable `.cursor/rules/` files.
2. Read repository-level development instructions.
3. Inspect the existing branch, working tree, and Git history.
4. Identify the prescribed commit message format.
5. Identify applicable branch, merge, push, and testing requirements.
6. Inspect existing e200 architectural implementations.
7. Locate all applicable documentation recursively within `reference/`.

Every instruction contained in `.cursor/rules/` shall be followed.

This plan supplements those rules and does not override them.

All changes shall be committed atomically. Do not overwrite, discard, revert, or otherwise modify unrelated working-tree changes.

## **5. Mandatory Source Code Traceability**

**Every line of newly added architecture-specific code shall be covered by an immediately preceding reference comment.**

This requirement applies to all implementation languages and file formats, including:

- C and C++.
- Assembly.
- LLVM TableGen.
- CMake.
- Linker scripts.
- Device headers.
- Python generators.
- Generated source code.
- Instruction inventories.
- LLVM lit tests.
- Unit tests.
- Build configuration.
- Startup code.
- Runtime libraries.
- Documentation examples.

Every function, instruction definition, register definition, architectural constant, significant code block, and test expectation shall identify its authoritative source.

### **5.1 Required citation fields**

Each reference comment shall contain:

| Field               | Requirement                                                  |
| ------------------- | ------------------------------------------------------------ |
| Reference file      | Exact relative path within `reference/`                      |
| Document identifier | Manufacturer-assigned document number                        |
| Revision            | Exact document revision                                      |
| Publication date    | Date printed in the source document                          |
| Source date         | Actual date the material was inspected                       |
| Chapter             | Applicable chapter                                           |
| Section             | Applicable section                                           |
| Printed page        | Printed document page number                                 |
| PDF page            | Physical PDF page index, if different                        |
| Table or figure     | Exact identifier, where applicable                           |
| Rationale           | Explanation of how the reference supports the implementation |

### **5.2 Example C/C++ citation**

```
// Reference:
//   reference/rm0349-spc570sx-32bit-power-architecture-microcontroller-for-automotive-asild-applications-stmicroelectronics.pdf
//   Document: RM0349 / DocID024507
//   Revision: 6
//   Published: December 2015
//   Date sourced: 2026-12-08
//   Section: 2.3, Feature summary
//   Printed page: 79
//   Table: 2
//   Rationale: Identifies the main and checker
//              processor architecture.
```

The date above is an example. Cursor shall use the actual date on which it inspects the reference material.

### **5.3 TableGen citation**

```
// REF: reference/<actual-document>.pdf
// DOC: <document-number>
// REV: <revision>
// PUBLISHED: <publication-date>
// SOURCED: <YYYY-MM-DD>
// PAGE: <printed-page>
// SECTION: <section>
// TABLE: <table>
// RATIONALE: <architectural justification>
```

### **5.4 Citation enforcement**

The following are prohibited:

- Citations containing only a document filename.
- Citations without page numbers.
- Citations without publication and sourcing dates.
- Placeholder references in committed code.
- Invented document references.
- Referencing unrelated sections of a manual.
- Referencing AI-generated summaries as normative sources.
- Using another processor's implementation as the sole architectural justification.
- Removing reference comments during source generation.
- Copying architectural assumptions from existing code without verification.

For code that implements LLVM infrastructure rather than a hardware requirement, cite the applicable LLVM documentation, existing implementation, or repository-relative source location and Git revision.

A single file-level reference comment is not sufficient to cover an entire implementation.

### **5.5 Automated traceability verification**

Extend the repository's existing qualification tooling, or create an appropriate validation mechanism, to check that:

- Referenced local documents exist.
- Required citation fields are present.
- Referenced page numbers are valid.
- Source dates are valid.
- Placeholder references are absent.
- Generated files retain reference metadata.
- Newly added architecture-specific definitions have corresponding source references.

Automated verification of citation presence shall not be represented as verification that the cited material actually supports the code. Semantic verification remains a separate engineering activity.

## **6. Reference Material Inventory**

Recursively audit `reference/` for the following documentation.

| Reference                             | Purpose                                                 |
| ------------------------------------- | ------------------------------------------------------- |
| RM0349, DocID024507                   | SPC570Sx device architecture                            |
| DocID024492                           | Production device datasheet                             |
| AN4405                                | Exact core identification and architectural differences |
| AN5010                                | Device initialization and variant differences           |
| RM0004                                | Power Architecture Book E programmer's reference        |
| UM0438                                | VLE programming interface manual                        |
| e200z0Hn2p core reference manual      | Exact core behavior and implementation                  |
| e200z0Hn2p core errata                | Core-specific corrections                               |
| SPC570Sx production errata            | Device-specific silicon corrections                     |
| PowerPC EABI specification            | Calling conventions and object format                   |
| PowerPC ELF relocation specifications | Assembler and linker behavior                           |
| SPC570Sx safety manual                | Lockstep and initialization requirements                |

ST lists RM0004 and UM0438 as applicable documentation for this device family.&#x20;

[image](https://www.google.com/s2/favicons?domain=https://www.st.com\&sz=32)

STMicroelectronics



Public manufacturer references:

- [RM0349: SPC570Sx Reference Manual](https://www.st.com/resource/en/reference_manual/rm0349-spc570sx-32bit-power-architecture-microcontroller-for-automotive-asild-applications-stmicroelectronics.pdf?utm_source=chatgpt.com)
- [SPC570Sx Production Datasheet](https://www.st.com/resource/en/datasheet/spc570s50e1.pdf?utm_source=chatgpt.com)
- [AN4405: Transition from SPC560P50x to SPC570S50x](https://www.st.com/resource/en/application_note/an4405-transition-from-spc560p50x-to-spc570s50x-stmicroelectronics.pdf?utm_source=chatgpt.com)
- [AN5010: SPC570Sx Getting Started](https://www.st.com/resource/en/application_note/an5010-spc570sx-getting-started-stmicroelectronics.pdf?utm_source=chatgpt.com)
- [ST SPC570Sx Documentation Index](https://www.st.com/en/microcontrollers-microprocessors/spc57-0s-line-mcus/documentation.html?utm_source=chatgpt.com)

All normative implementation references shall be available locally under `reference/`.

### **6.1 Missing reference procedure**

If documentation is unavailable, report the following:

```
missing_reference:
  document_title:
  document_number:
  expected_revision:
  affected_core:
  affected_devices:
  affected_functionality:
  blocking_reason:
  independent_work_remaining:
```

Do not assume that the generic Book E manual is sufficient to establish implementation-specific behavior for the e200z0Hn2p.

Do not invent unavailable pipeline timings, special-purpose register behavior, instruction encodings, or architectural restrictions.

Continue all independently implementable work.

## **7. Architectural Feature Matrix**

Create a complete architectural feature matrix for the e200z0Hn2p.

The preliminary architectural configuration is:

| Feature                                   | Expected configuration             |
| ----------------------------------------- | ---------------------------------- |
| Architecture                              | 32-bit Power Architecture embedded |
| Exact core                                | e200z0Hn2p                         |
| Instruction encoding                      | VLE only                           |
| Instruction widths                        | 16-bit and 32-bit VLE              |
| Conventional PowerPC instruction encoding | Unsupported                        |
| Pipeline                                  | Four-stage                         |
| Issue width                               | Single issue                       |
| Execution order                           | In order                           |
| Maximum device clock                      | 80 MHz                             |
| SPE                                       | Unsupported                        |
| SPE2                                      | Unsupported                        |
| EFP                                       | Unsupported                        |
| EFP2                                      | Unsupported                        |
| LSP                                       | Unsupported                        |
| Hardware floating point                   | Unsupported                        |
| Software floating point                   | Required                           |
| Lockstep operation                        | Required                           |
| Independently executing cores             | One                                |
| System memory protection                  | Eight-region SMPU                  |
| Debug architecture                        | Nexus, implementation-specific     |

The VLE-only architecture, single-issue pipeline, and absence of additional computational APUs are supported by ST's production documentation. All implementation-specific details shall be independently verified against the local references.&#x20;

[image](https://www.google.com/s2/favicons?domain=https://www.st.com\&sz=32)

Product - STMicroelectronics+3



### **7.1 Feature classification**

Every architectural feature shall receive one of the following dispositions:

| Status                 | Meaning                                                           |
| ---------------------- | ----------------------------------------------------------------- |
| `VERIFIED_EXISTING`    | Existing implementation verified against authoritative references |
| `IMPLEMENT_REQUIRED`   | Missing or incomplete functionality                               |
| `IMPLEMENTED_VERIFIED` | Implemented and independently tested                              |
| `NOT_SUPPORTED`        | Architecturally unavailable                                       |
| `BLOCKED_REFERENCE`    | Missing authoritative documentation                               |
| `NOT_APPLICABLE`       | Outside applicable architectural scope                            |

An existing LLVM feature flag is not sufficient evidence of complete support.

## **8. LLVM CPU Definitions and Chip Aliases**

### **8.1 Canonical CPU definition**

Implement the exact core as:

```
-mcpu=e200z0hn2p
```

Subject to verification of the implementation identifier and the repository's established naming conventions.

Do not implement the processor by enabling and disabling features on a different architectural core.

Use shared TableGen definitions where architectural equivalence has been demonstrated.

### **8.2 Device aliases**

Because all four devices contain a single independently programmable CPU architecture, each fully specified device shall be eligible for an unambiguous compiler alias after verification.

| Compiler CPU argument | Expected canonical architecture |
| --------------------- | ------------------------------- |
| `-mcpu=spc570s40e1`   | `e200z0hn2p`                    |
| `-mcpu=spc570s40e3`   | `e200z0hn2p`                    |
| `-mcpu=spc570s50e1`   | `e200z0hn2p`                    |
| `-mcpu=spc570s50e3`   | `e200z0hn2p`                    |

The following underspecified device names shall produce a hard compiler error under the repository's existing exact-device selection policy:

```
-mcpu=spc570
-mcpu=spc570sx
-mcpu=spc570s40
-mcpu=spc570s50
```

The diagnostic shall enumerate the appropriate supported device identifiers.

Device selection and architectural CPU selection shall remain separate concerns internally. Selecting a device alias shall not implicitly select an incompatible memory layout or alter its instruction-set architecture.

### **8.3 Illegal feature overrides**

The compiler and assembler shall reject attempts to enable architectural functionality not present on the exact core.

This includes attempts to enable:

- Conventional PowerPC instruction encoding.
- SPE.
- SPE2.
- EFP.
- EFP2.
- LSP.
- Hardware floating point.
- Other incompatible PowerPC architectural extensions.

Do not silently ignore unsupported feature requests.

## **9. Complete Instruction-Set Implementation**

Perform a complete census of all instructions supported by the exact e200z0Hn2p implementation.

The census shall include both 16-bit and 32-bit VLE instructions.

### **9.1 Instruction families**

Audit every applicable instruction family, including arithmetic, logical, comparison, branch, load/store, shift, rotate, bit manipulation, condition register manipulation, special-purpose register access, synchronization, exception handling, privileged operations, debug operations, and implementation-specific instructions.

For instructions with corresponding conventional PowerPC forms, verify that the assembler and compiler emit only encodings supported by the VLE-only core.

Do not mistake equivalent instruction semantics for compatible instruction encodings.

### **9.2 Machine-readable instruction inventory**

Follow the repository's existing instruction inventory and generation mechanisms.

Each instruction entry shall contain:

```
mnemonic
instruction_width
encoding
encoding_mask
operand_format
operand_constraints
architectural_features
implicit_register_reads
implicit_register_writes
condition_register_effects
memory_effects
exception_behavior
privilege_requirements
scheduling_class
reference_file
reference_document
reference_revision
reference_publication_date
reference_sourced_date
reference_page
reference_section
reference_table
```

The generated TableGen definitions shall preserve the source references.

The inventory generator shall verify encoding conflicts, missing entries, operand constraints, architectural predicates, and reference completeness.

### **9.3 LLVM implementation coverage**

Implement or verify every applicable component:

| Component                        | Requirement                               |
| -------------------------------- | ----------------------------------------- |
| TableGen instruction definitions | Complete                                  |
| MC instruction descriptions      | Complete                                  |
| Assembly parsing                 | Complete                                  |
| Operand validation               | Complete                                  |
| Machine code emission            | Complete                                  |
| Disassembly                      | Complete                                  |
| Instruction printing             | Complete                                  |
| SelectionDAG lowering            | Complete                                  |
| GlobalISel                       | Consistent with existing backend coverage |
| Register allocation              | Verified                                  |
| Branch relaxation                | Verified                                  |
| Instruction-size optimization    | Verified                                  |
| Intrinsics                       | Where architecturally appropriate         |
| Clang builtins                   | Where architecturally appropriate         |

Do not implement only a representative subset of instructions.

## **10. VLE-Only Code Generation**

This processor requires particular attention because conventional PowerPC encodings cannot be used as a fallback.

Audit all compiler-generated instruction paths, including:

- Function entry and return.
- Register spills and reloads.
- Stack frame construction.
- Large stack frames.
- Immediate materialization.
- Global variable access.
- Small-data access.
- Direct and indirect branches.
- Jump tables.
- Switch statements.
- Function pointer calls.
- Tail calls.
- Exception handling.
- Integer multiplication and division.
- Atomic operation lowering.
- Memory barriers.
- Inline assembly.
- Stack protection.
- Compiler-generated runtime calls.
- Link-time optimization.
- Linker-generated branch stubs.

Every instruction emitted for this target shall be legal on the exact core.

Where an operation cannot be performed directly in hardware, use a verified software implementation or emit an appropriate compiler diagnostic.

### **10.1 Mixed-width instruction support**

Verify correct handling of:

| Condition                 | Required verification             |
| ------------------------- | --------------------------------- |
| 16-bit instructions       | Encoding and decoding             |
| 32-bit instructions       | Encoding and decoding             |
| Mixed-width sequences     | Instruction boundary handling     |
| Short branch displacement | Boundary conditions               |
| Long branch displacement  | Boundary conditions               |
| Branch relaxation         | Legal VLE replacements            |
| Alignment padding         | Legal VLE instructions            |
| Function alignment        | ABI compatibility                 |
| Linker-generated padding  | No illegal conventional encodings |

## **11. Microarchitecture and Scheduling Model**

Implement a reference-backed scheduling model for the e200z0Hn2p.

The published single-issue, four-stage pipeline shall serve as a starting point, not a complete scheduling specification.

Determine the following from authoritative core documentation:

| Scheduling characteristic      | Requirement |
| ------------------------------ | ----------- |
| Issue width                    | Verify      |
| Pipeline stages                | Verify      |
| Functional units               | Enumerate   |
| Arithmetic latency             | Determine   |
| Load latency                   | Determine   |
| Load-use penalty               | Determine   |
| Store latency                  | Determine   |
| Multiply latency               | Determine   |
| Divide latency                 | Determine   |
| Branch penalties               | Determine   |
| Instruction fetch restrictions | Determine   |
| Operand forwarding             | Determine   |
| Pipeline interlocks            | Determine   |
| Serialization requirements     | Determine   |
| Structural hazards             | Determine   |
| Debug-related restrictions     | Determine   |

Use idiomatic LLVM scheduling resources and TableGen models.

Do not copy scheduling values from the e200z0hn2, e200z2, or generic e200z0 without reference-backed equivalence.

The 80 MHz operating frequency shall not be used to infer instruction latency in clock cycles.

Document any scheduling behavior that remains blocked by missing core documentation.

## **12. ABI and Software Floating-Point Support**

Verify complete compatibility with the repository's applicable PowerPC EABI/VLE implementation.

Audit:

| ABI component                       | Required          |
| ----------------------------------- | ----------------- |
| Integer register calling convention | Yes               |
| Stack alignment                     | Yes               |
| Caller-saved registers              | Yes               |
| Callee-saved registers              | Yes               |
| Argument passing                    | Yes               |
| Return-value passing                | Yes               |
| Structure passing                   | Yes               |
| Variadic functions                  | Yes               |
| Function pointers                   | Yes               |
| Interrupt handlers                  | Yes               |
| Small-data sections                 | Yes               |
| Software floating point             | Yes               |
| 64-bit integer arithmetic           | Yes               |
| DWARF register mappings             | Yes               |
| Debug information                   | Yes               |
| Unwind support                      | Per supported ABI |

### **12.1 Runtime libraries**

Verify that applicable runtime libraries can be compiled entirely for the exact VLE-only architecture.

This includes existing implementations of compiler-rt, EWL2, and other runtime infrastructure already supported by the repository.

Verify software implementations for:

```
float arithmetic
double arithmetic
floating-point comparisons
integer-to-floating-point conversions
floating-point-to-integer conversions
64-bit multiplication
64-bit division
64-bit remainder
memory operations
applicable atomic operations
```

Do not link runtime objects containing unsupported conventional PowerPC instructions or hardware floating-point instructions.

## **13. ELF, Relocations, and LLD**

Audit all applicable PowerPC EABI and VLE ELF behavior.

Verify:

- ELF machine architecture.
- ELF header flags.
- VLE section attributes.
- Relocation generation.
- Relocation application.
- Branch displacement calculations.
- Short and long branch relocations.
- Small-data relocations.
- Address materialization.
- Alignment.
- Symbol resolution.
- Section placement.
- Linker-generated stubs.
- Garbage collection of sections.
- Link-time optimization.

Every relocation applicable to the VLE-only core shall have positive, negative, and boundary-condition tests.

The linker shall not introduce conventional PowerPC instructions into a VLE-only executable.

## **14. Device-Specific Memory Configuration**

The SPC570S40 and SPC570S50 variants differ in more than package size.

ST application note AN5010, page 9, identifies differences in available flash blocks, SRAM, and FlexCAN instances.&#x20;

[image](https://www.google.com/s2/favicons?domain=https://www.st.com\&sz=32)

STMicroelectronics



### **14.1 Preliminary device configuration**

| Resource          | SPC570S40Ex | SPC570S50Ex |
| ----------------- | ----------- | ----------- |
| Code flash        | 256 KiB     | 512 KiB     |
| Data flash        | 32 KiB      | 32 KiB      |
| System SRAM       | 32 KiB      | 48 KiB      |
| FlexCAN instances | 1           | 2           |
| UTEST flash       | 8 KiB       | 8 KiB       |
| Boot assist flash | 8 KiB       | 8 KiB       |

Verify all values against the actual local document revisions.

### **14.2 Flash layout**

Do not represent flash as an arbitrary contiguous region merely by specifying its aggregate capacity.

Enumerate and verify:

- Physical flash block addresses.
- Individual block sizes.
- Read-while-write partitions.
- Code flash blocks.
- Data flash blocks.
- Reserved address ranges.
- UTEST flash.
- Boot assist flash.
- Variant-specific excluded blocks.
- Boot configuration locations.
- Flash protection boundaries.

The smaller device's linker configuration shall not permit placement into flash blocks that are absent from that device.

### **14.3 SRAM layout**

Verify the SRAM regions independently for each device.

AN5010 identifies the following variant-specific SRAM difference:

```
SPC570S40Ex:
    0x40000000 - 0x40007FFF

SPC570S50Ex:
    0x40000000 - 0x4000BFFF
```

The linker shall reject allocations exceeding the selected device's physical SRAM.

Source comments shall cite AN5010 and the applicable RM0349 memory map sections.

### **14.4 Device linker configurations**

Provide individual device configurations following the repository's established structure.

Conceptual outputs:

```
spc570s40e1.ld
spc570s40e3.ld
spc570s50e1.ld
spc570s50e3.ld
```

Shared linker fragments may be used where equivalence is established.

Do not duplicate identical implementations solely because the devices have different package designations.

## **15. Lockstep Startup and Execution**

Unlike heterogeneous multicore devices, the SPC570Sx does not require separately compiled application images for its checker core.

For each device, the expected application build produces:

```
application.elf
application.srec
application.hex
application.map
```

The exact output formats shall follow existing repository conventions.

### **15.1 Startup requirements**

Implement and verify the reference-documented startup requirements, including applicable:

- Reset entry points.
- Boot configuration.
- Reset register state.
- Stack initialization.
- Small-data register initialization.
- Exception-vector initialization.
- Watchdog handling.
- SRAM ECC initialization.
- Clock initialization.
- Mode entry.
- Interrupt controller configuration.
- Memory protection initialization.
- Data section initialization.
- BSS initialization.
- C and C++ runtime entry.

Reference RM0349 page 182 and its associated reset-state tables when establishing initial core state.

### **15.2 Lockstep restrictions**

Do not:

- Generate a separate checker-core ELF.
- Expose the checker as an independent CPU target.
- Introduce SMP scheduling for the checker.
- Introduce AMP execution for the checker.
- Provide independent checker-core application entry points.
- Treat the checker as an additional computational resource.
- Disable safety mechanisms merely to simplify example execution.

Lockstep diagnostic and safety-related initialization shall follow the applicable production documentation.

## **16. Device Peripheral Inventory**

Where the repository includes device-specific register definitions and headers, implement complete SPC570Sx definitions.

Use the complete RM0349 chapter inventory rather than a limited selection of commonly used peripherals.

The following is a preliminary workstream inventory. Cursor shall establish exact module names, versions, register layouts, and device applicability from the reference material.

| Peripheral category   | Modules to audit                         |
| --------------------- | ---------------------------------------- |
| System integration    | SIUL2                                    |
| Interrupt management  | INTC and checker                         |
| System interconnect   | Crossbar and peripheral bridges          |
| DMA                   | eDMA, checker, channel multiplexing      |
| Clock management      | Oscillators, PLLs, clock generation      |
| Reset management      | Reset and mode-entry controllers         |
| Flash                 | Flash controller, protection, boot flash |
| Memory protection     | SMPU                                     |
| Watchdog              | SWT                                      |
| Timing                | STM, PIT, eTimer                         |
| Automotive networking | FlexCAN, LINFlexD                        |
| Serial communication  | DSPI                                     |
| Analog                | ADC, temperature sensor                  |
| Synchronization       | CTU                                      |
| Safety                | FCCU, MEMU                               |
| Self-test             | STCU2, MBIST, LBIST                      |
| Integrity             | CRC and ECC                              |
| Debug                 | Nexus and JTAG                           |
| Triggering            | Sequence Processing Unit                 |

### **16.1 Register verification**

For every implemented register, verify its:

- Base address.
- Offset.
- Register width.
- Reset value.
- Field position and width.
- Access permissions.
- Reserved bits.
- Read and write side effects.
- Write-one-to-clear behavior.
- Applicable device variants.
- Applicable silicon revisions.

Every register and register field definition shall have a corresponding page-level reference comment.

Use compile-time assertions for register structure sizes and offsets.

### **16.2 Device package differentiation**

Verify the package-dependent pin availability, alternate functions, and signal routing for all four devices.

The E1 and E3 packages shall not be treated as interchangeable hardware configurations even when their CPU architecture and memory capacity are identical.

Ensure that device definitions do not expose nonexistent external pins as available resources.

## **17. Sequence Processing Unit and Debug Architecture**

RM0349 identifies a Sequence Processing Unit and dedicated e200z0h debug support.

Chapter 49, beginning on printed page 1184 in Revision 6, covers the e200z0h core debug architecture.&#x20;

[image](https://www.google.com/s2/favicons?domain=https://www.st.com\&sz=32)

STMicroelectronics



Audit the complete debug programming model.

Determine the applicability of:

- Debug special-purpose registers.
- Breakpoint instructions.
- Debug exceptions.
- Instruction address comparators.
- Data address comparators.
- Nexus instruction trace.
- Nexus data trace.
- Debug status registers.
- Debug control registers.
- Sequence Processing Unit configuration.

Do not treat the Sequence Processing Unit as an additional independently programmable PowerPC CPU.

Implement compiler and assembler functionality where applicable. Hardware debugger and trace-tool development remain separate projects.

## **18. Production Silicon and Errata**

Support documented production silicon.

Do not introduce preproduction variants unless explicitly required by `.cursor/rules/` or an existing supported-device policy.

Create an errata applicability matrix:

| Field                | Required information                            |
| -------------------- | ----------------------------------------------- |
| Device               | Exact device identifier                         |
| Silicon revision     | Documented production revision                  |
| JTAG ID              | Where documented                                |
| Mask set             | Where documented                                |
| Erratum              | Manufacturer identifier                         |
| Architectural impact | Compiler, assembler, linker, runtime, or device |
| Workaround           | Required implementation                         |
| Verification         | Associated test                                 |
| Reference            | File, revision, page and sourcing date          |

If an erratum requires a compiler workaround, implement it using an appropriate LLVM architectural mechanism.

Do not implement speculative workarounds for undocumented behavior.

## **19. Automated Qualification and Testing**

### **19.1 Instruction-level qualification**

Every documented supported instruction shall be covered by an independent reference-derived test.

| Test category                     | Required coverage                    |
| --------------------------------- | ------------------------------------ |
| Documented instruction inventory  | 100%                                 |
| Assembly encodings                | 100% of supported instructions       |
| Disassembly                       | 100% of supported instructions       |
| Assembly/disassembly round trip   | 100% of supported instructions       |
| Operand formats                   | Every documented format              |
| Immediate boundaries              | Minimum, maximum, and invalid values |
| Register restrictions             | Every applicable class               |
| Architectural predicates          | Every supported instruction family   |
| Unsupported instruction rejection | Every unsupported encoding family    |
| Privileged instruction handling   | Every applicable instruction         |
| Implicit architectural state      | Every affected instruction family    |

Round-trip tests are insufficient by themselves because the assembler and disassembler could share the same incorrect encoding.

Expected machine code shall be independently derived from normative references.

### **19.2 CPU and device selection tests**

| Test input                        | Expected result |
| --------------------------------- | --------------- |
| `e200z0hn2p`                      | Accepted        |
| `spc570s40e1`                     | Accepted        |
| `spc570s40e3`                     | Accepted        |
| `spc570s50e1`                     | Accepted        |
| `spc570s50e3`                     | Accepted        |
| `spc570sx`                        | Hard error      |
| `spc570s40`                       | Hard error      |
| `spc570s50`                       | Hard error      |
| Conventional encoding request     | Hard error      |
| SPE/SPE2 request                  | Hard error      |
| Hardware floating-point request   | Hard error      |
| Incompatible CPU feature override | Hard error      |

Existing independently supported e200 cores shall retain their correct behavior.

### **19.3 Compiler optimization testing**

Verify compilation at:

```
-O0
-O1
-O2
-O3
-Os
-Oz
-flto
```

Exercise C and C++ language functionality, including:

- Arithmetic.
- Floating-point software operations.
- Structures.
- Arrays.
- Pointers.
- Recursion.
- Function pointers.
- Switch statements.
- Virtual functions.
- Constructors and destructors.
- Inline assembly.
- Volatile memory access.
- Interrupt handlers.
- Atomic operations where supported.

Disassemble all executable sections and independently verify instruction legality.

### **19.4 Device memory boundary testing**

Create positive and negative linker tests for each device.

Verify that the linker rejects:

- SRAM overflow.
- Code flash overflow.
- Data flash overflow.
- Placement in nonexistent flash blocks.
- Placement in reserved address ranges.
- Overlapping sections.
- Incorrect entry-point placement.
- Incompatible runtime object files.

### **19.5 Regression testing**

Run all applicable repository-prescribed test suites.

At minimum, where available:

```
check-llvm
check-clang
check-lld
check-compiler-rt
```

Run the repository's existing e200 qualification infrastructure.

Do not modify unrelated expected results to conceal regressions.

## **20. Implementation Scope Boundaries**

| Workstream                         | Scope                                          |
| ---------------------------------- | ---------------------------------------------- |
| Exact e200z0Hn2p architecture      | Required                                       |
| Complete VLE instruction support   | Required                                       |
| LLVM CodeGen                       | Required                                       |
| Clang target support               | Required                                       |
| Assembler and disassembler         | Required                                       |
| Scheduling model                   | Required                                       |
| EABI and ELF                       | Required                                       |
| LLD                                | Required                                       |
| Runtime libraries                  | Required                                       |
| Four SPC570Sx device definitions   | Required                                       |
| Device linker configurations       | Required                                       |
| Reference-backed startup           | Required                                       |
| Device headers                     | Required where existing infrastructure applies |
| Production errata                  | Required                                       |
| Physical HIL qualification         | Separate activity                              |
| QEMU device implementation         | Out of scope                                   |
| Flash programming utilities        | Out of scope                                   |
| Hardware debugger development      | Out of scope                                   |
| Multicore image orchestration      | Not applicable                                 |
| Independent checker-core execution | Not applicable                                 |

Maintain the repository's separation of responsibilities between the compiler, application build system, emulator, and hardware programming tools.

## **21. Execution Sequence**

Complete the implementation in dependency order.

| Phase | Workstream                   | Completion gate                     |
| ----- | ---------------------------- | ----------------------------------- |
| 1     | Repository rules audit       | All instructions identified         |
| 2     | Reference inventory          | Documents and revisions recorded    |
| 3     | Device inventory             | All four devices established        |
| 4     | Exact core identification    | e200z0Hn2p applicability verified   |
| 5     | Architectural feature matrix | Every feature classified            |
| 6     | Instruction inventory        | Complete reference-derived census   |
| 7     | LLVM CPU definition          | Exact architectural selection       |
| 8     | MC implementation            | Assembly and disassembly verified   |
| 9     | VLE CodeGen                  | No unsupported instruction emission |
| 10    | Scheduling model             | Reference-backed microarchitecture  |
| 11    | EABI implementation          | Calling conventions verified        |
| 12    | Runtime support              | Software operations verified        |
| 13    | ELF and LLD                  | Relocation coverage complete        |
| 14    | Device aliases               | All four variants verified          |
| 15    | Memory configurations        | Physical memory boundaries verified |
| 16    | Startup implementation       | Reset and initialization verified   |
| 17    | Peripheral definitions       | Device register inventory complete  |
| 18    | Debug architecture           | Applicable functionality verified   |
| 19    | Production errata            | Applicability matrix complete       |
| 20    | Traceability verification    | All added code referenced           |
| 21    | Regression testing           | Applicable tests passing            |
| 22    | Final independent audit      | Completion criteria satisfied       |

Do not unnecessarily duplicate architectural implementations across the four device variants.

## **22. Git and Atomic Commit Requirements**

Follow every Git and commit instruction contained in `.cursor/rules/`.

Suggested logical commit boundaries are:

```
SPC570Sx reference inventory
SPC570Sx device architecture inventory
e200z0Hn2p architectural feature inventory
e200z0Hn2p canonical CPU definition
e200z0Hn2p instruction inventory
VLE instruction encoding corrections
VLE assembler implementation
VLE disassembler implementation
VLE instruction selection
VLE branch relaxation
e200z0Hn2p scheduling model
PowerPC EABI corrections
VLE software floating-point support
VLE runtime library corrections
VLE ELF relocation support
SPC570S40 device definitions
SPC570S50 device definitions
SPC570Sx package configurations
SPC570Sx linker configurations
SPC570Sx startup implementation
SPC570Sx peripheral definitions
SPC570Sx production errata workarounds
SPC570Sx qualification tests
Reference traceability validation
SPC570Sx user documentation
```

These are logical work boundaries, not prescribed commit messages.

Actual commit messages shall conform exactly to the format defined in `.cursor/rules/`.

Each commit shall include its associated reference comments and tests. Reference traceability shall not be deferred to a later cleanup commit.

## **23. Definition of Done**

The implementation shall not be considered complete until:

### **Implementation acceptance checklist**

0 / 32

Architecture

All four production device variants enumerated

Exact e200z0Hn2p applicability verified

Main and checker roles verified

Canonical CPU definition implemented

All device aliases implemented

Ambiguous CPU names rejected

Architectural feature matrix complete

Compiler and instruction set

Every supported instruction implemented or verified

Every supported encoding independently tested

VLE-only code generation verified

Unsupported architectural features rejected

Exact scheduling model verified

ABI verified

Software floating-point support verified

ELF and relocations verified

Runtime libraries verified

Device integration

All four memory configurations verified

Package differences documented

Linker scripts verified

Startup code verified

Lockstep configuration verified

Applicable register definitions complete

Production errata audited

Quality and traceability

All added code has page-level source references

All references include revision and publication date

All references include actual sourcing date

No placeholder references remain

All generated files retain reference metadata

Applicable qualification tests pass

Existing e200 targets pass regression tests

All commits comply with .cursor/rules/

All unresolved blockers explicitly documented

An item blocked by missing documentation shall remain incomplete.

## **24. Final Engineering Report**

Produce a final report using the repository's established documentation conventions.

The report shall include the complete device manifest, exact architectural core identities, reference inventory, instruction coverage matrix, compiler feature matrix, memory layouts, scheduling model, ABI verification, errata applicability, qualification results, reference traceability results, and Git commit hashes.

Report numerical metrics:

| Metric                                          | Acceptance target                    |
| ----------------------------------------------- | ------------------------------------ |
| Production device variants                      | 4                                    |
| Unique CPU architectures                        | 1, subject to reference verification |
| Physical cores per device                       | 2                                    |
| Independently programmable execution domains    | 1                                    |
| Device aliases                                  | 4                                    |
| Device memory configurations                    | 4                                    |
| Documented instruction coverage                 | 100%                                 |
| Independently verified encodings                | 100%                                 |
| Architecture-specific source reference coverage | 100%                                 |
| Unexplained architectural assumptions           | 0                                    |
| Placeholder citations                           | 0                                    |
| Unresolved test failures                        | 0                                    |
| Git rule violations                             | 0                                    |

Report all remaining reference-blocked functionality separately. Do not report complete qualification when hardware verification or normative reference verification remains outstanding.

## **25. Final Cursor Execution Instruction**

Proceed autonomously with complete implementation of the SPC570Sx family.

Fully support:

```
SPC570S40E1
SPC570S40E3
SPC570S50E1
SPC570S50E3
```

Implement the exact documented core architecture:

```
e200z0Hn2p
```

Do not use architectural feature masking, generic core substitutions, or undocumented assumptions.

Every added function, architectural constant, instruction definition, register definition, implementation block, and reference-derived test shall have source comments identifying the reference document, revision, publication date, exact page, applicable section, and actual date sourced.

Follow all `.cursor/rules/` instructions, maintain idiomatic LLVM architecture, and make atomic, independently reviewable Git commits.

Do not stop after adding device aliases. Implement, verify, document, and test the entire applicable architecture.

**Planning limitations:** The four production device variants and lockstep e200z0h configuration were established from ST documentation. AN4405 provides the more precise e200z0Hn2p designation for the SPC570S50x. Its applicability to the SPC570S40x must still be explicitly verified. I have not inspected your local repository or local reference files, and the full online RM0349 PDF could not be opened for screenshot verification. The most significant potential blocker is obtaining the exact e200z0Hn2p core reference manual for complete microarchitectural verification.
