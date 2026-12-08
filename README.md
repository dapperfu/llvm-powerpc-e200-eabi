# The LLVM Compiler Infrastructure

[![OpenSSF Scorecard](https://api.securityscorecards.dev/projects/github.com/llvm/llvm-project/badge)](https://securityscorecards.dev/viewer/?uri=github.com/llvm/llvm-project)
[![OpenSSF Best Practices](https://www.bestpractices.dev/projects/8273/badge)](https://www.bestpractices.dev/projects/8273)
[![libc++](https://github.com/llvm/llvm-project/actions/workflows/libcxx-pr-conformance-tests.yaml/badge.svg?branch=main&event=schedule)](https://github.com/llvm/llvm-project/actions/workflows/libcxx-pr-conformance-tests.yaml?query=event%3Aschedule)

**Project pages:** [Requirements and the notes published with them](https://dapperfu.github.io/llvm-project/) · [Elevator Speech](https://dapperfu.github.io/llvm-project/elevator-speech.html) · [Security Elevator Speech](https://dapperfu.github.io/llvm-project/security-elevator-speech.html) · [Fork vs mainline](https://dapperfu.github.io/llvm-project/fork-vs-mainline.html) · [Requirements](https://dapperfu.github.io/llvm-project/requirements_html/html/index.html)

Welcome to the LLVM project!

This repository contains the source code for LLVM, a toolkit for the
construction of highly optimized compilers, optimizers, and run-time
environments.

The LLVM project has multiple components. The core of the project is
itself called "LLVM". This contains all of the tools, libraries, and header
files needed to process intermediate representations and convert them into
object files. Tools include an assembler, disassembler, bitcode analyzer, and
bitcode optimizer.

C-like languages use the [Clang](https://clang.llvm.org/) frontend. This
component compiles C, C++, Objective-C, and Objective-C++ code into LLVM bitcode
-- and from there into object files, using LLVM.

Other components include:
the [libc++ C++ standard library](https://libcxx.llvm.org),
the [LLD linker](https://lld.llvm.org), and more.

## Getting the Source Code and Building LLVM

Consult the
[Getting Started with LLVM](https://llvm.org/docs/GettingStarted.html#getting-the-source-code-and-building-llvm)
page for information on building and running LLVM.

For information on how to contribute to the LLVM project, please take a look at
the [Contributing to LLVM](https://llvm.org/docs/Contributing.html) guide.

## Getting in touch

Join the [LLVM Discourse forums](https://discourse.llvm.org/), [Discord
chat](https://discord.gg/xS7Z362),
[LLVM Office Hours](https://llvm.org/docs/GettingInvolved.html#office-hours) or
[Regular sync-ups](https://llvm.org/docs/GettingInvolved.html#online-sync-ups).

The LLVM project has adopted a [code of conduct](https://llvm.org/docs/CodeOfConduct.html) for
participants to all modes of communication within the project.

## Prompt Engineer Challenge

Anyone who would like to may take part. Fork the mainline LLVM project
([llvm/llvm-project](https://github.com/llvm/llvm-project)) and use the reference
files in this repository, plus any reference material you hold under NDA, to
develop your own fork of an e200 and VLE toolchain. Build it, test it, and show
what it can and cannot do.

- **Competition.** Entries are judged on traced encodings, measured code size
  on the DEVKIT-MPC5744P image, and tests that pass and fail for the right
  reasons.
- **Engineering, not prompting alone.** Generated code earns no credit by
  itself. Show the requirements, the verification, and the gaps you measured.
- **Push the definition.** If you find a better way to meet a requirement, or a
  requirement that is wrong, say so.

Share your fork and results with the project. Nothing here is a compliance claim
for any entry.

## e200 automotive blockers and reference deficiencies

Authority for Power Architecture e200 / VLE work in this fork is the
[`e200_references/`](e200_references/) submodule. Living matrices:
[`plans/e200-capability-matrix.md`](plans/e200-capability-matrix.md),
[`plans/e200-scheduling-status.md`](plans/e200-scheduling-status.md),
[`plans/e200-final-implementation-report.md`](plans/e200-final-implementation-report.md).

### Stubbed exact CPUs (hard fail)

These names appear in manufacturer summaries (notably AN4802 for MPC5777M)
but **no dedicated core reference manual** is in `e200_references/`. They are
**not** implemented as `ProcessorModel`s. `-mcpu=` fails outright with a
stub / reference-deficiency diagnostic:

| Stubbed `-mcpu` | Why blocked |
|---|---|
| `e200z710n3` | MPC5777M application core (AN4802); no e200z710 core RM |
| `e200z720n3` | MPC5777M Rev. 1 application core (AN4802); no e200z720 core RM |
| `e200z425Bn3` | MPC5777M I/O core (AN4802); no e200z425B core RM; LSP unpublished |
| `mpc5777m` | Heterogeneous multi-ISA part; chip alias rejected |

Do not invent instruction sets for those names from family labels.

### Chip / core documentation gaps (outline)

| Gap | Missing / insufficient | Effect |
|---|---|---|
| MPC5777M exact cores | Dedicated e200z710 / e200z720 / e200z425B core RMs | Stubbed `-mcpu` names above |
| SPE2 opcode census | Full bit verification vs e200z760RM / SPEPEM for every SPE2 mnemonic | SPE2 encodings remain Partial / unverified |
| e200z759n3 schedule | No attached `SchedMachineModel` (hard stop; do not copy z760) | Default LLVM scheduling only |
| e200z4d schedule | RM0032 has no usable latency table | `NoSchedModel` hard stop |
| e200z1 / e200z3 / e200z446n3 / e200z425n3 schedules | No model attached yet | `NoSchedModel` |
| Truncated S32R274 RM | PDF does not open | Out of the 17-chip target list |
| QEMU / UART / CAN / GPIO smoke | Deferred | No hardware/SIL Verified cells |

### Scheduling policy

- Where a core RM prints latencies / resources, models cite that text.
- Where only issue width is known (AN4802 Dual/Single Issue), an
  **educated guess** may set `IssueWidth` with `CompleteModel = 0` and an
  `EDUCATED GUESS` comment in the `.td` file (see
  `PPCScheduleE200z4204.td`, `PPCScheduleE200z210.td`). Latencies are never
  invented.
- Where even issue width is not safely attributable, scheduling stays a
  **hard stop** (`NoSchedModel`).
