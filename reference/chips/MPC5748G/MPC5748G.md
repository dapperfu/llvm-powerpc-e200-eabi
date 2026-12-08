# MPC5748G

This note is the research record for the LLVM toolchain requirements that name the NXP MPC5748G. It is cited from those documents as `MPC5748GREF`.

It is not a substitute for the MPC5748G Reference Manual (`MPC5748GRM`). A sentence below is either tied to a published document, or it points at the [NEEDED](#needed) table. Nothing in this file is an instruction encoding, a register map, or a boot-header format.

The names `e200z4`, `e200z2`, `e200z420`, `e200z210`, `e200Z4`, `e200Z2`, and `mpc5748g` do not identify one instruction set. The application Make description names `e200z4204n3` for core 0 and core 1 and `e200z210n3` for core 2. It does not default either name, and it does not use a CMake description. Section 9 records that description.

## 1. What the part is

The MPC5748G is a 32-bit Power Architecture microcontroller in NXP's MPC574xB/C/G family. NXP describes that family as a single-chip device for central body control, gateway, and industrial applications. The MPC5748G is the gateway superset of the family comparison in its data sheet: the most cores, the most flash, and the most RAM of the five parts in that table. (NXP, *Ultra-Reliable MPC574xB/C/G MCUs*, block-diagram page; MPC5748GDS, Rev. 6, 11/2018, section 2, Table 1.)

The data sheet's own feature list, which uses the marketing names `e200Z4` and `e200Z2`, states:

- Two dual-issue Power Architecture cores, each with single-precision floating point, an 8 KB instruction cache, a 4 KB data cache, and variable-length encoding (VLE). The maximum frequency in the feature list is 160 MHz.
- One single-issue Power Architecture core, also using VLE. The maximum frequency in the feature list is 80 MHz. The feature bullet for this core does not list a cache or a floating-point unit.
- End-to-end ECC. Bus masters generate a single-error-correct, double-error-detect code on each transaction. The code covers 64-bit data and a 29-bit address.
- 6 MB of on-chip flash behind a flash controller with three page buffers, and 768 KB of on-chip SRAM across three RAM ports.
- Two system memory-protection units, each with 16 region descriptors and 16-byte region granularity. Table 1 gives the G parts 16 entries on `SMPU_0` and on `SMPU_1`, and the C parts 12.
- A multi-way crossbar, so cores, DMA, and the other masters can reach flash, RAM, and peripherals concurrently.
- An interrupt controller that can route an interrupt to any CPU. Figure 1 labels it a 3-core INTC.
- Boot Assist Flash that can program internal flash over LIN or SCI.
- Hardware Security Module version 2 (HSMv2), password and device security (PASS and TDM), and one Fault Collection and Control Unit.
- The words "Functional Safety – ISO26262 ASIL compliance". Table 1 has a cell that reads "ASIL-B certifiable" on the safety-level row. This note quotes those words. It does not treat them as a certification, and it does not record an ASIL for a safety function. That claim is [NEEDED](#needed) from the safety manual.

(MPC5748GDS, Rev. 6, 11/2018, Features, Figure 1, and Table 1.)

The 160 MHz figure is the top of the orderable range, not a property of every part number. The ordering code uses `6` when each z4 core operates up to 160 MHz and `2` when each z4 core operates up to 120 MHz. Table 1 footnote 2 says the maximum frequencies are based on a 125 °C ambient and are subject to full device characterisation. A supply-current condition later in the data sheet runs the z4 cores at 120 MHz in what it calls body mode. That is a test condition, not a second maximum. (MPC5748GDS, Rev. 6, section 3.2 and section 4.5.)

AN5293, written for this part, says the MPC5748G is aimed at automotive gateway and high-end centralised body controllers, and that it was developed in accordance with ISO 26262 and "targeted at specific safety functions of at least an" ASIL. The publicly extracted sentence is cut off at that point. The completed ASIL wording is [NEEDED](#needed) from the application note PDF or the safety manual, not guessed here. (AN5293, Rev. 0, 06/2016, section 2.)

Naming the MPC5748G does not name the smaller parts. Table 1 gives them different core counts and memories:

| Part | CPUs as Table 1 writes them | Flash | RAM |
| --- | --- | --- | --- |
| MPC5747C | one e200z4 and one e200z2 | 4 MB | 512 KB |
| MPC5748C | one e200z4 and one e200z2 | 6 MB | 512 KB |
| MPC5746G | two e200z4 and one e200z2 | 3 MB | 768 KB |
| MPC5747G | two e200z4 and one e200z2 | 4 MB | 768 KB |
| MPC5748G | two e200z4 and one e200z2 | 6 MB | 768 KB |

Table 1 also limits hardware floating point to the e200z4 cores. The e200z2 column is empty on the FPU row. Those five rows use the family names `e200z4` and `e200z2`. Section 4 explains why those names are not processor names. (MPC5748GDS, Rev. 6, Table 1.)

## 2. The three cores, and the module that is not a fourth

Three published documents each give a name. Only one of them gives a full configuration name.

| Role | AN4802 Table 2, device revision 1 | AN5293 Table 1 | Data sheet feature list and Figure 1 |
| --- | --- | --- | --- |
| Core 0, main, default boot core | `e200z4204n3` | `e200z420` | `e200Z4` / `e200z4`, 160 MHz class |
| Core 1, main | `e200z4204n3` | `e200z420` | `e200Z4` / `e200z4`, 160 MHz class |
| Core 2, peripheral | `e200z210n3` | `e200z210` | `e200Z2` / `e200z2`, 80 MHz class |
| Lock-step checker | none | not listed | not listed |
| Security module | not in Table 2 | e200z0-based HSM | HSMv2, also drawn as MLB150 HSM |

AN4802 Table 2 prints Core 0 as `e200z4204n3` with footnote 4 on it. Footnote 4 says that core is the initial default boot core, the one that executes from Boot Assist Flash, and the one a debugger can reach after reset when flash is blank or the reset configuration is not valid. The footnote digit is not part of the core name. The name is `e200z4204n3`, not `e200z4204n34`. (AN4802, Rev. 0, 10/2013, Table 2 and footnote 4.)

AN4830's Green Hills startup for this part branches to `__ghs_e200z4204_core_init`. That symbol matches the `e200z4204` configuration and does not match a generic `e200z4`. The same note says core 0 is the core that starts after reset, initialises clocks, and then starts the other cores. It also says the examples it ships execute all cores from one ELF file. That is a fact about those examples. It is not a reason to treat the two instruction configurations as one processor. (AN4830, Rev. 1, 06/2015, section 1 and the core-start sequence.)

AN4802 Table 3 is the public source for how the two configurations differ. The column headers in the published table are Book E, issue width, lock-step, general-purpose register width, signal processing, saturation, and floating point. For device revision 1.0 the rows are:

| Configuration | Instances | Book E | Issue | Lock-step | GPRs | Signal processing | Saturation | Floating point |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `e200z4204n3` | Core 0 and Core 1 | No | Dual | No | 32 by 32 | No | No | Scalar |
| `e200z210n3` | Core 2 | No | Single | No | 32 by 32 | No | No | No |

"No" in the signal-processing column means neither LSP nor SPE. AN4802 Table 4 defines that column as LSP, SPE 1.1, SPE 2, or no signal-processing instructions at all. "Scalar" is the data sheet's single-precision floating point. Figure 1 labels the z4 complex `SPFP-APU`, the single-precision floating-point auxiliary processing unit, not a classic PowerPC floating-point register file and not the SPE vector unit. SPE wants 64-bit general-purpose registers; both rows say 32 by 32. (AN4802, Rev. 0, section 2.1, Tables 3 and 4; MPC5748GDS, Rev. 6, Figure 1 and the feature list.)

The same Book E column is "No" for the e200z4251n3 of the MPC5744P and for the e200z425n3 row AN4802 uses for the related device. AN4802's prose says earlier e200z3 through e200z7 cores implemented both Book E and VLE, and that most of the then-new MPC57xx devices implement VLE only. The data sheet states VLE for both MPC5748G core classes. Book E encodings are therefore not a feature of either configuration on the evidence of those two documents. The instruction-by-instruction list is still the reference manual's list. See [NEEDED](#needed). (AN4802, Rev. 0, section 2.1; MPC5748GDS, Rev. 6, Features.)

Core 0 and Core 1 are one instruction configuration, so they are one processor name: `e200z4204n3`. Which of those two hardware cores runs a given function is startup code (the core's processor identification register, the boot header, and the code that starts the other core). It is not a second `-mcpu`. AN4802's Table 3 puts both instances on the same row. Whether a later silicon revision split them is [NEEDED](#needed) from `MPC5748GRM` and from the errata. (AN4802, Rev. 0, Tables 2 and 3.)

The z2 image is a different build. It has no hardware floating point in Table 3, so software floating point is the only floating-point mode for `e200z210n3`.

### Caches and local memory

For the z4 cores the data sheet is direct: 8 KB instruction cache and 4 KB data cache, and Figure 1 repeats those sizes next to `SPFP-APU`. (MPC5748GDS, Rev. 6, Features and Figure 1.)

For the z2 core the feature bullet does not mention a cache. A supply-current note for "gateway mode" says the e200Z2 runs at 80 MHz with its instruction cache enabled. (MPC5748GDS, Rev. 6, section 4.5, the gateway-mode condition.) Those two sentences are not a cache size. AN4802's bus and memory table did not survive text extraction well enough to assign an instruction-cache size, a data-cache size, or a local-memory size to Core 2, and one extracted line attaches the `e200z210n3` name to Core 0, which contradicts Table 2. This note does not use that extracted line. Cache geometry, local memory, and the choice of an MMU or a core MPU for each core are [NEEDED](#needed) from `MPC5748GRM`.

Debug, which is not the same thing as a cache: the data sheet says Nexus class 3+ (IEEE-ISTO 5001-2008) for the z2 core and for the z4 cores, and JTAG (IEEE 1149.1) plus cJTAG (IEEE 1149.7). AN4802's debug table, as far as the extraction can be trusted, also says Nexus 3+ for these instances. The pin timing is in the data sheet. The programming model of the debug facilities is [NEEDED](#needed) from the reference manual. (MPC5748GDS, Rev. 6, Features and section 6.5.)

### Why `e200z4` is the wrong machine

The e200z4 core reference manual describes a family member with Book E, SPE 1.1, and the embedded floating-point unit version 2. The baseline LLVM processor model named `e200z4` follows that manual. AN4802 Table 3, for the MPC5748G z4 configuration, says Book E is absent, signal processing is absent, and floating point is scalar. Those are different machines. Passing `-mcpu=e200z4` and assuming the MPC5748G, which is what NXP GCC does for several MPC57xx parts, selects the wrong feature set.

The short names are ambiguous inside the family as well. AN4802 Table 3 lists `e200z420n3`, `e200z4201n3`, and `e200z4204n3` as different rows: lock-step and the presence of a checker core are not the same on all of them. `e200z420` does not say which row. `e200z210` does not say `e200z210n3`. The data sheet's `e200z4` is also what Table 1 calls the single computational core of an MPC5747C.

## 3. How the chip is laid out

Figure 1 of the data sheet is a crossbar system, not a single bus with one master.

Masters on the system side of the figure include the 80 MHz e200z2, two 160 MHz e200z4 complexes, the HSM (drawn as MLB150 HSM), uSDHC, Ethernet and its switch, eDMA, and the USB SPH controller. The z4 complex is annotated 8 KB instruction cache, 4 KB data cache, SPFP-APU, Nexus 3+, end-to-end ECC, and a 64-bit AHB port. A 64-bit path with end-to-end ECC and the system memory-protection unit sits between the masters and memory. (MPC5748GDS, Rev. 6, Figure 1.)

Memory on that figure is a triple-ported flash array marked 6 MB, including EEPROM emulation, and three RAM arrays drawn as 256 KB, 256 KB, and 256 KB, 64 bits wide, with end-to-end ECC. Three stand-alone page buffers sit on the flash side. The peripheral bridge is a separate end-to-end-ECC path. (MPC5748GDS, Rev. 6, Figure 1.)

The system block beside the masters contains the blocks a boot and a safety concept have to know about, even though this toolchain does not program them: WKPU, Boot Assist Flash, FMPLL, RTC/API, four software watchdogs, 16 semaphores, 16 PIT channels plus RTI, the 32 kHz crystal, the 128 kHz SIRC, the 8–40 MHz crystal, two MEMU blocks, CMU, PMC, the 16 MHz FIRC, JTAG debug, FCCU, PASS, SSCM, the clock, power, mode, and reset generators (MC_CGM, MC_PCU, MC_ME, MC_RGM), SIUL, self-test control (MBIST and LBIST), register protection, and the low-power unit. (MPC5748GDS, Rev. 6, Figure 1.)

Peripheral clusters on the same figure, which match the feature list:

- ADC0, 10-bit, 80 channels, mixed internal and external. Table 1 says 48 standard and 32 external.
- ADC1, 12-bit, 64 channels. Table 1 says 16 precision, 16 standard, and 32 external.
- FlexCAN: one with pretended networking and seven others. The figure says all FlexCAN modules optionally support CAN FD. The feature list says eight enhanced FlexCAN3 modules with FD support.
- 18 LINFlexD modules. Table 1's G-part column is 1 master/slave and 17 master.
- 4 I2C, 3 analogue comparators, 4 DSPI and 6 SPI, 3 SAI with fractional clock dividers.
- 3 eMIOS blocks and a cross-trigger unit. The feature list says 96 eMIOS channels.
- DMA with two channel muxes, and one CRC.

Communication beyond that cluster, from the feature list: USB OTG, USB SPH with ULPI, a 10/100 Ethernet complex with multiple queues, AVB, IEEE 1588, and MII or RMII, a second Ethernet with an L2 switch on the parts that have it, uSDHC, and a dual-channel FlexRay controller. Table 1 marks Ethernet as "up to 2" on the larger columns and optional on the smaller ones, and marks FlexRay, MediaLB, and both USB controllers present on the G side of the extracted row. (MPC5748GDS, Rev. 6, Features, Figure 1, and Table 1.)

Clocks, from the feature list: an 8–40 MHz crystal (FXOSC), a 16 MHz FIRC, a 128 kHz SIRC, a 32 kHz crystal (SXOSC), a clock-monitor unit, an FMPLL, and the RTC. (MPC5748GDS, Rev. 6, Features.)

The HSM sits on the crossbar as a master. Ordering codes treat it as optional (`S` for HSM, `F` for CAN FD, `B` for both, and further codes that add a second Ethernet). AN5293 calls the module an e200z0-based HSM that exceeds the HIS SHE specification. Neither document gives the full configuration name of that core (`e200z0` is a family name, the same kind of ambiguity as `e200z4`). The HSM is not a processor the toolchain selects. Its full name, its instruction set, and whether application code can ever run on it are [NEEDED](#needed). (MPC5748GDS, Rev. 6, section 3.2 and Figure 1; AN5293, Rev. 0, section 2.)

### Boot

Core 0 is the default boot core. After reset it is the core that runs Boot Assist Flash, and it is the core a debugger attaches to when no valid reset configuration is programmed. (AN4802, Rev. 0, Table 2 footnote 4; AN4830, Rev. 1, section 1.)

The data sheet times that path. It defines a typical BAF execution when the boot header is in the first location it searches, and a worst case when the boot header is in the last location: 200 µs typical for the first location and 320 µs for the last, in the extracted table, added to the reset-sequence time. The table's units are microseconds. The format of the boot header, the addresses BAF searches, and the reset-vector values are not in that timing section. They are [NEEDED](#needed) from `MPC5748GRM`. Pinouts are deferred by the data sheet itself: section 9.1 says package pinouts and signal descriptions are in the reference manual. (MPC5748GDS, Rev. 6, sections 9.1 and 10.2.)

### Packages

| Ordering code | Package | Drawing |
| --- | --- | --- |
| KU | 176-pin LQFP-EP | 98ASA00673D |
| MJ | 256 MAPBGA | 98ASA00346D |
| MN | 324 MAPBGA | 98ASA10582D |

GPIO counts in Table 1 depend on the package: 129, 178, or 246 GPIO, plus 17 or 18 GPI, for the 176, 256, and 324 pin packages in that order. (MPC5748GDS, Rev. 6, section 3.2, section 8.1, and Table 1.)

### Memory map, as far as the data sheet goes

Table 1 states 6 MB of flash and 768 KB of RAM for the MPC5748G, with 32 KB to 192 KB of emulated EEPROM on the G parts. (MPC5748GDS, Rev. 6, Table 1.)

Table 2 is code flash, in 256 KB blocks. In the MPC5748 column every extracted row from `0x01000000` through `0x0157FFFF` is available. That is 22 blocks, 5632 KB. Read-while-write partitions in that table run from 6 through 9. The blocks from `0x01380000` upward are marked not available on the smaller columns, which is why those parts are not the MPC5748G. (MPC5748GDS, Rev. 6, Table 2.)

Table 4 is the RAM map. The sizes add to the 768 KB of Table 1, and the last region is the one the C parts do not have (512 KB versus 768 KB):

| Start | End | Size | On the G parts, including MPC5748G |
| --- | --- | --- | --- |
| `0x40000000` | `0x40001FFF` | 8 KB | available |
| `0x40002000` | `0x4000FFFF` | 56 KB | available |
| `0x40010000` | `0x4001FFFF` | 64 KB | available |
| `0x40020000` | `0x4003FFFF` | 128 KB | available |
| `0x40040000` | `0x4007FFFF` | 256 KB | available |
| `0x40080000` | `0x400BFFFF` | 256 KB | available (extracted column: not available on the C parts) |

(MPC5748GDS, Rev. 6, Table 4.)

Table 3 is data flash, from `0x00F90000` upward, in 16 KB, 32 KB, and 64 KB blocks, with read-while-write partitions 0 through 3. The extracted column headers do not reliably say which of those blocks exist on the MPC5748G as opposed to a C part. This note does not assign them. The data-flash map, the EEPROM-emulation window, the peripheral addresses, and the address a linker script should call the reset vector are one item in the [NEEDED](#needed) list, under `MPC5748GRM`.

Figure 1's three 256 KB RAM arrays match the three ports and the 768 KB total. How those arrays line up with the six rows of Table 4 is not stated in the extracted figure. That alignment is part of the same NEEDED item.

## 4. Names that are not a processor

A build selects one of these, and only by that spelling:

| Processor | Which hardware it can run on | What it is not |
| --- | --- | --- |
| `e200z4204n3` | MPC5748G Core 0 or Core 1 | not `e200z4`, not `e200z420`, not `e200Z4`, not `mpc5748g` |
| `e200z210n3` | MPC5748G Core 2 | not `e200z2`, not `e200z210`, not `e200Z2`, not `mpc5748g` |

`mpc5748g` cannot be an alias. The part has two instruction configurations. `mpc5744p` and `mpc5743r` are different: each of those devices has one main application core that the requirements already name, so those two aliases stay.

The baseline LLVM processor named `e200z4` stays the generic core from the e200z4 reference manual. It is not rewritten into `e200z4204n3`.

The application build names one of the two processors on each compiler command and does not default the name. A compiler request for a spelling in the table below does not select either MPC5748G processor. The baseline processor named `e200z4` stays the generic core, as the next paragraph records.

| Rejected spelling | Why it is ambiguous |
| --- | --- |
| `e200z4`, `e200Z4` | Family name. Covers `e200z420n3`, `e200z4201n3`, `e200z4204n3`, `e200z425n3`, `e200z4251n3`, and the generic SPE Book E core. |
| `e200z420` | AN5293's short name. AN4802 has more than one e200z420 configuration, and they do not agree on lock-step. |
| `e200z2`, `e200Z2` | Family name. The MPC5748G instance is `e200z210n3`. Other parts use other z2 configurations. |
| `e200z210` | AN5293's short name, missing the configuration suffix. |
| `mpc5748g` | The device, not a core. Core 0 and Core 1 are `e200z4204n3`. Core 2 is `e200z210n3`. |

## 5. How these cores differ from the cores already named

The two processors already required are the e200z4251n3 of the MPC5744P and the e200z425n3 of the MPC5743R. Both are VLE-only, 32-bit, big-endian cores, with scalar embedded floating point and with LSP present but with no published LSP encodings. The MPC5744P has a delayed lock-step checker. The MPC5743R's checker and its boot-only Core 1 are not target processors. Those facts are the existing requirements, not this part's data sheet.

Against that, the public MPC5748G sources support these differences, and no others:

| | e200z4251n3 | e200z425n3 | e200z4204n3 | e200z210n3 |
| --- | --- | --- | --- | --- |
| Device | MPC5744P | MPC5743R Core 0 | MPC5748G Core 0 and Core 1 | MPC5748G Core 2 |
| Book E | not implemented | not implemented | not supported (AN4802 Table 3) | not supported (AN4802 Table 3) |
| VLE | only encoding | only encoding | stated by the data sheet | stated by the data sheet |
| Issue | dual (AN4802 Table 3, MPC5744P rev. 2 row) | dual on the AN4802 e200z425 row | dual | single |
| Signal processing | LSP, encodings unpublished | LSP, encodings unpublished | none (AN4802 Table 3) | none (AN4802 Table 3) |
| SPE | no | no | no | no |
| Floating point | scalar embedded | scalar embedded | scalar, SPFP-APU | none |
| Lock-step checker | yes, not a target | yes, not a target | none (AN4802 Table 2) | none |
| Instruction cache / data cache | see that device's manual | see that device's manual | 8 KB / 4 KB (data sheet) | not established; see NEEDED |
| Instances that share the name | one main core | one main core | two hardware cores | one hardware core |

Copying the e200z4251n3 instruction list, or the e200z4 reference manual's SPE and Book E chapters, onto either MPC5748G processor is the assumption the requirements forbid. The working set the compiler enables is [section 8](#8-instruction-set-the-compiler-enables). It is the VLE integer set plus scalar single-precision embedded floating point on the e200z4204n3. It is not a transcription of `MPC5748GRM`.

Endianness of the MPC5748G cores is not stated in the data sheet feature list, in AN4802's extracted tables, or in AN5293's core table. The other two devices are big-endian. That is not evidence for this part. Endianness is [NEEDED](#needed). Until the reference manual states it, the requirements do not predefine `__BIG_ENDIAN__` or `__LITTLE_ENDIAN__` for these two processors.

## 6. Sources used

These are the documents this note actually used. URLs are the NXP pages for the three PDFs that are public without a login. The reference manual is not in that set.

| Short name | Document | What this note took from it |
| --- | --- | --- |
| MPC5748GDS | NXP Semiconductors, *MPC5748G Microcontroller Data Sheet*, document MPC5748G, Rev. 6, 11/2018. <https://www.nxp.com/docs/en/data-sheet/MPC5748G.pdf> | Features, Figure 1, Tables 1, 2, and 4, ordering codes, packages, BAF timing, the gateway-mode current note |
| AN4802 | Freescale Semiconductor, AN4802, *Qorivva MPC57xx e200zx Core Differences*, Rev. 0, 10/2013. <https://www.nxp.com/docs/en/application-note/AN4802.pdf> | Tables 2, 3, and 4, footnote 4, the Book E prose. Device revision 1, not a production-errata survey |
| AN5293 | NXP Semiconductors, AN5293, *Pretended Networking on MPC5748G*, Rev. 0, 06/2016. <https://www.nxp.com/docs/en/application-note/AN5293.pdf> | Table 1 short names, the e200z0-based HSM sentence, the ISO 26262 sentence |
| AN4830 | Freescale Semiconductor, AN4830, *MPC574xG MCUs Cookbook*, Rev. 1, 06/2015. <https://www.nxp.com/docs/en/application-note/AN4830.pdf> | `__ghs_e200z4204_core_init`, core 0 as the core that starts the others. Examples are for MPC5748G Rev. 1 and Rev. 0 |
| Family page | NXP, *Ultra-Reliable MPC574xB/C/G MCUs*, block diagram, last updated 3 June 2026 on the NXP page. <https://www.nxp.com/assets/block-diagram/en/MPC574xB-C-G.pdf> | The one-line role of the family. No core configuration names |

AN5114, *Migrating between MPC5748G and MPC5746C*, agrees with the data sheet that the MPC5748G has two e200z4 cores, 6 MB of triple-ported flash, and 768 KB of SRAM in three arrays, against the MPC5746C's one e200z4, 3 MB, and 384 KB. It uses the same short names and adds no configuration suffix, so it is corroboration of the counts only. (AN5114, NXP, the general-differences table.)

## 7. NEEDED

A row in this table is a document this repository does not have, and a fact the requirements are not allowed to invent while it is missing. When a document is obtained, the revision and the location of each fact are added to the section above, and the row stays, marked obtained, so the gap is visible in the history of this file.

| Document | Revision to obtain | Information sought | Why the public source is not enough | Requirement that stays blocked |
| --- | --- | --- | --- | --- |
| `MPC5748GRM`, the NXP PDF, not a third-party mirror | Confirm the NXP revision and date. A secondary bibliography names Rev. 6, October 2017. That revision is not the authority until this row is filled from the NXP file. | The implemented-instruction list and any encodings the manual gives, separately for `e200z4204n3` and `e200z210n3`. SPR map, MSR bits, and whether a time base exists. Core MPU or MMU, local memory, and cache geometry of the z2 core. Endianness. Boot-header format, the addresses BAF searches, and the reset vector. Full memory map: data flash, EEPROM emulation, peripherals, and how Figure 1's three RAM arrays match Table 4. Whether Core 0 and Core 1 differ on production silicon. Pipeline timing for a cost model. The HSM core's full configuration name, and whether application code can run on it. | AN4802 is a 2013 feature comparison for device revision 1. It has no encodings. The data sheet gives features, a block diagram, code-flash and RAM windows, and BAF times. It does not give the programming model. AN5293 and AN4830 use short names. | SSS070 records the working set in section 8. IRS055 and IRS056 still withhold endian macros. This row still blocks the SPR map, pipeline timing, endianness, and a mnemonic-by-mnemonic check against the manual. |
| Mask errata for the production MPC5748G | The current NXP errata for the mask in use | Any change to core configuration, instruction behaviour, cache, or boot after AN4802's device revision 1 and after AN4830's Rev. 0 and Rev. 1 examples | AN4802 Table 2 is device revision 1. The data sheet revision history is electrical and editorial. Neither is an errata. | SSS070, if a core name or a Table 3 column changes |
| Safety manual for the MPC5748G | The edition that matches the data sheet revision under qualification | The ASIL the part was developed for, and whether any toolchain assumption changes because of it. The rest of the AN5293 sentence that the public extract cuts off at "at least an". | The data sheet says "ISO26262 ASIL compliance" and Table 1 says "ASIL-B certifiable". Those are not a completed safety claim. | None of the processor requirements. This row stops a false certification sentence, not an instruction. |
| Core reference manual for the `e200z210n3`, only if `MPC5748GRM` defers the programming model to one | Whatever revision the device manual names | The z2 instruction list, confirmation that hardware floating point is absent, and pipeline timing | The data sheet says single-issue VLE and gives no mnemonic list. AN4802 Table 3 gives the feature columns only. | SSS070. Integer VLE is enabled. Pipeline timing for the z2 core is still absent. |

The e200z4 Power Architecture Core Reference Manual is not a row in this table. Its chapters on SPE, Book E, and the time base are not features of either MPC5748G configuration in AN4802 Table 3. Filling a gap from that manual is the assumption section 2 forbids.

## 8. Instruction set the compiler enables

`MPC5748GRM` is not in this tree, so this section is not that manual's mnemonic table. The compiler enables a working set taken from documents that are public and from the VLE category already implemented for the other VLE-only cores.

Both processors enable the integer Variable-Length Encoding instructions of the VLE Programming Environments Manual, Rev. 0. The data sheet states VLE for both core classes, and AN4802 Table 3 records Book E as not supported. Book E encodings that are not part of that VLE set stay rejected. `e_add16i` and `se_blr` are examples of instructions that assemble.

The e200z4204n3 also enables the scalar single-precision embedded floating-point instructions, including `efsadd`, `efssub`, `efsmul`, `efsdiv`, and the scalar compare and convert forms. That matches AN4802 Table 3, which records scalar floating point and no signal processing, and the data sheet's SPFP-APU label. Values stay in the general-purpose registers. Double precision is a library call.

The e200z210n3 enables no floating-point instruction. AN4802 Table 3 records no hardware floating point. Every floating-point operation is a library call, and a request for hardware floating point is an error.

Still off, for both processors: SPE vector instructions (`evaddw` and the rest of the `ev*` set), LSP, classic floating-point registers, vector floating point, a 64-bit general-purpose register file, EFPU2 instructions that go beyond scalar single precision (`efsmax`, `efsmin`, `efssqrt`, and the half-precision conversions), embedded floating-point multiply-add, a time base, and a pipeline cost model. Those EFPU2 opcodes are defined in the e200z4 reference manual, which section 5 does not apply here.

Endianness is still not stated by the data sheet or by AN4802. Neither endian macro is defined. A later transcription of `MPC5748GRM` can narrow this set. It does not widen it by copying the e200z4 SPE or Book E chapters.

## 9. Three executables and one flash file

The archived S32 Design Studio projects under `/projects/mpc5748G_examples/archive/s32ds` built one ELF per core with `powerpc-eabivle` GCC. The z4 projects passed the family name `-mcpu=e200z4`. The z2 projects left the processor option unset and turned hardware floating point off. Every project defined `MPC574xG`, `TURN_ON_CPU0`, `TURN_ON_CPU1`, `TURN_ON_CPU2`, and `DEBUG_SECONDARY_CORES`. Flash projects also defined `START_FROM_FLASH`. The LLVM description uses the full core names and does not pass `e200z4` or `e200z2`.

Those projects used the same three load addresses: boot text `0x01000000` with SRAM `0x40000000`, second text `0x011D0000` with SRAM `0x40040000`, and z2 text `0x013A0000` with SRAM `0x40080000`. Each text region in that tree is 1856 KB. The SRAM split matches Table 4. The text origins do not. Table 2 is code flash in 256 KB blocks from `0x01000000` through `0x0157FFFF`. `0x011D0000` is 64 KB past the block that starts at `0x011C0000`, so erasing one image's first block would erase the tail of the previous image. The LLVM images use whole blocks:

| Core | Processor | Text | Length | Private SRAM |
| --- | --- | --- | --- | --- |
| 0 | `e200z4204n3` | `0x01000000` | 7 blocks, `0x1C0000` | `0x40000000` for `0x3F000` |
| 1 | `e200z4204n3` | `0x011C0000` | 7 blocks, `0x1C0000` | `0x40040000` for `0x40000` |
| 2 | `e200z210n3` | `0x01380000` | 8 blocks, `0x200000` | `0x40080000` for `0x40000` |

Core 0 keeps a 4 KB shared window at `0x4003F000`, still inside the Table 4 rows that end at `0x4003FFFF`. The other two images reach it by that address. They do not link core 0's objects.

Only the boot project compiled `flashrchw.c`. With all three `TURN_ON_CPU` macros, the reset word is `0x005A000B` at `0x00FA0000`. The archived file stored the literal `0x01000000` at `0x00FA0010`, `0x011D0000` at `0x00FA0014`, and `0x013A0000` at `0x00FA0004`. The LLVM core 0 image keeps those addresses and those widths, and stores the block-aligned entries `0x01000000`, `0x011C0000`, and `0x01380000`. The core 1 and core 2 images do not contain the header.

The boot `hw_init` in the archived sources starts the other cores through the mode-entry module. It writes `MC_ME.CCTL[2] = 0x00FE` and `MC_ME.CADDR[2] = origin | 1` for core 1, and `CCTL[3]` and `CADDR[3]` the same way for core 2, then a mode transition with key `0x5AF0` and key `0xA50F`. The device header in those examples, `MPC5748G.h` revision 4.0.00, places `MC_ME` at `0xFFFB8000`. In that struct, `MCTL` is at byte 4, `CCTL[2]` at byte 456, `CADDR[2]` at byte 488, `CCTL[3]` at byte 458, and `CADDR[3]` at byte 492. The startup uses those offsets from that header. `MPC5748GRM` is still the missing authority for the register map, as section 7 records. The startup does not read the processor identification register.

Each core's startup writes only that core's private SRAM with `e_stmw` before a read, copies `.data` and `.sdata` from their load addresses, clears BSS, and sets `r13` from `_SDA_BASE_`. Core 0 writes the shared window after its own SRAM and before the mode-entry writes. `_SDA_BASE_` is the symbol the linker already defines 32768 bytes past the start of `.sdata`.

`llvm/utils/mpc5748g/multicore/Makefile` is the only image description. `core0`, `core1`, and `core2` each link one ELF. `flash` runs `llvm-objcopy -O srec` and then `srec_cat`. The result is not an ELF. There is no CMake description and no single ELF of all three cores. A link of an `e200z4204n3` object with an `e200z210n3` object remains a standard PowerPC ELF link, as SSS072 requires. This Make description does not perform that link.

This environment has no board. On an MPC5748G, the hardware check is to program `flash.srec`, or one core's S-record, with the existing flash tool, halt in `main0`, `main1`, and `main2`, and confirm the other images' flash bytes are unchanged after programming only one core. The host tests are the completion gate here.
