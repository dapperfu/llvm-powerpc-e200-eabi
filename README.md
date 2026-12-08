# e200 / VLE LLVM toolchain

**GitHub Pages:** [https://dapperfu.github.io/llvm-project/](https://dapperfu.github.io/llvm-project/)

**Requirements (hosted):** [https://dapperfu.github.io/llvm-project/requirements_html/html/index.html](https://dapperfu.github.io/llvm-project/requirements_html/html/index.html)

Also: [Elevator speech](https://dapperfu.github.io/llvm-project/elevator-speech.html) · [Security elevator speech](https://dapperfu.github.io/llvm-project/security-elevator-speech.html) · [Fork vs mainline](https://dapperfu.github.io/llvm-project/fork-vs-mainline.html)

## Agentic Engineered product

This fork is an **Agentic Engineered** product: agents write and revise under human direction, against real manuals, requirements, and measured tests. It is not a drive-by prompt dump, and generated code earns no credit by itself.

## Hyper-niche by design

The usecase is absurdly narrow. There are probably dozens of people on Earth who care. To even get the core manuals you usually need NDAs and a badge at places like Caterpillar or BMW. This is not your AVR instruction set.

## Best practices we actually practice

- **Reference files in-tree.** ISA and chip authority lives in the [`e200_references/`](e200_references/) submodule. We refuse to invent encodings from family labels when a dedicated core RM is missing.
- **Requirements on GitHub Pages.** Published requirements: [https://dapperfu.github.io/llvm-project/requirements_html/html/index.html](https://dapperfu.github.io/llvm-project/requirements_html/html/index.html). Index and notes: [https://dapperfu.github.io/llvm-project/](https://dapperfu.github.io/llvm-project/).
- **Comments that link.** Source cites manuals and carries `Implements:` / `Verifies:` UIDs so a search finds the requirement and the code that claims it.
- **Traceability artifact.** [`plans/e200-traceability-index.tsv`](plans/e200-traceability-index.tsv) ties work to references and status.
- **Living capability matrix.** [`plans/e200-capability-matrix.md`](plans/e200-capability-matrix.md) (also [`plans/e200-scheduling-status.md`](plans/e200-scheduling-status.md), [`plans/e200-final-implementation-report.md`](plans/e200-final-implementation-report.md)).

## What this is

An LLVM / Clang / LLD fork aimed at Power Architecture **e200** cores with **VLE**, plus SPE / SPE2 / EFPU where the manuals in `e200_references/` allow. Nothing here is a compliance or certification claim.

For generic LLVM build mechanics, see upstream [Getting Started with LLVM](https://llvm.org/docs/GettingStarted.html#getting-the-source-code-and-building-llvm).

## Logical TODO (hard gaps)

What is blocked, and what blocks it. Partial cores with manuals are tracked in the capability matrix; this table is only hard stops and missing authority.

| What | Blocker |
|---|---|
| `-mcpu=e200z710n3` | MPC5777M application core (AN4802); no dedicated e200z710 core RM in `e200_references/`; stub / hard fail |
| `-mcpu=e200z720n3` | MPC5777M Rev. 1 application core (AN4802); no dedicated e200z720 core RM; stub / hard fail |
| `-mcpu=e200z425Bn3` | MPC5777M I/O core (AN4802); no dedicated e200z425B core RM; LSP unpublished; stub / hard fail |
| `-mcpu=mpc5777m` | Heterogeneous multi-ISA part; chip alias rejected |
| SPE2 full opcode bit census | Incomplete bit verification vs e200z760RM / SPEPEM for every SPE2 mnemonic; encodings stay Partial / unverified |
| `e200z759n3` schedule | No attached `SchedMachineModel` (hard stop; do not copy z760); default LLVM scheduling only |
| `e200z4d` schedule | RM0032 has no usable latency table; `NoSchedModel` hard stop |
| `e200z1` / `e200z3` / `e200z446n3` / `e200z425n3` schedules | No model attached where latencies are not safely attributable; `NoSchedModel` |
| Truncated S32R274 RM | PDF does not open; out of the 17-chip target list |
| QEMU / UART / CAN / GPIO smoke | Deferred; no hardware / SIL Verified cells |

Do not invent instruction sets for stubbed names from family labels.

### Scheduling policy

- Where a core RM prints latencies / resources, models cite that text.
- Where only issue width is known (AN4802 Dual/Single Issue), an
  **educated guess** may set `IssueWidth` with `CompleteModel = 0` and an
  `EDUCATED GUESS` comment in the `.td` file (see
  `PPCScheduleE200z4204.td`, `PPCScheduleE200z210.td`). Latencies are never
  invented.
- Where even issue width is not safely attributable, scheduling stays a
  **hard stop** (`NoSchedModel`).

## Upstream project badges

[![OpenSSF Scorecard](https://api.securityscorecards.dev/projects/github.com/llvm/llvm-project/badge)](https://securityscorecards.dev/viewer/?uri=github.com/llvm/llvm-project)
[![OpenSSF Best Practices](https://www.bestpractices.dev/projects/8273/badge)](https://www.bestpractices.dev/projects/8273)
[![libc++](https://github.com/llvm/llvm-project/actions/workflows/libcxx-pr-conformance-tests.yaml/badge.svg?branch=main&event=schedule)](https://github.com/llvm/llvm-project/actions/workflows/libcxx-pr-conformance-tests.yaml?query=event%3Aschedule)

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
