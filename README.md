# e200 / VLE LLVM toolchain

**GitHub Pages:** [https://dapperfu.github.io/llvm-project/](https://dapperfu.github.io/llvm-project/)

**Requirements (hosted):** [https://dapperfu.github.io/llvm-project/requirements_html/html/index.html](https://dapperfu.github.io/llvm-project/requirements_html/html/index.html)

Also: [Elevator speech](https://dapperfu.github.io/llvm-project/elevator-speech.html) · [Security elevator speech](https://dapperfu.github.io/llvm-project/security-elevator-speech.html) · [Fork vs mainline](https://dapperfu.github.io/llvm-project/fork-vs-mainline.html)

## Agentic Engineered product

This fork is an **Agentic Engineered** product: agents write and revise under human direction, against real manuals, requirements, and measured tests. It is not a drive-by prompt dump, and generated code earns no credit by itself.

## Hyper-niche by design

The usecase is absurdly narrow. There are probably dozens of people on Earth who care. To even get the core manuals you usually need NDAs and a badge at places like Caterpillar or BMW. This is not your AVR instruction set.

## Best practices we actually practice

- **Reference files in-tree.** ISA and chip authority lives in the [`e200_references/`](e200_references/) submodule. We refuse to invent encodings from family labels. Some production cores (notably `e200z710n3`) are documented only inside the device RM; that is enough when the chapter is complete.
- **Requirements on GitHub Pages.** Published requirements: [https://dapperfu.github.io/llvm-project/requirements_html/html/index.html](https://dapperfu.github.io/llvm-project/requirements_html/html/index.html). Index and notes: [https://dapperfu.github.io/llvm-project/](https://dapperfu.github.io/llvm-project/). The same requirements are in [`reqs/`](reqs/).
- **Comments that link.** Source cites manuals and carries the comment-template fields `Purpose`, `Rationale`, `Assumptions`, `Constraints`, and `Reference`, so a search finds the requirement and the code that claims it. The template is [`.cursor/rules/comment-template.mdc`](.cursor/rules/comment-template.mdc).
- **Traceability artifact.** [`reqs/trace/file_register.tsv`](reqs/trace/file_register.tsv), [`reqs/trace/open_requirements.tsv`](reqs/trace/open_requirements.tsv), and [`reqs/trace/processor-capability-matrix.tsv`](reqs/trace/processor-capability-matrix.tsv) tie files and cores to requirements. The long-form status writeups remain on `powerpc-unknown-eabi`: the capability matrix, the scheduling status, the final implementation report, and the traceability index.
- **Work records.** Plans for this branch are in [`plans/`](plans/).

## What this is

An LLVM / Clang / LLD fork aimed at Power Architecture **e200** cores with **VLE**, plus SPE / SPE2 / EFPU where the manuals in `e200_references/` allow. Nothing here is a compliance or certification claim.

For generic LLVM build mechanics, see upstream [Getting Started with LLVM](https://llvm.org/docs/GettingStarted.html#getting-the-source-code-and-building-llvm).

## Logical TODO (hard gaps)

What is blocked, and what blocks it. Partial cores with manuals are tracked in [`reqs/trace/processor-capability-matrix.tsv`](reqs/trace/processor-capability-matrix.tsv); this table is only hard stops and missing authority.

| What | Blocker |
|---|---|
| `-mcpu=e200z720n3` / `e200z719` | Preproduction MPC5777M rev 1.0 (AN4802 Table 2 footnote); **out of scope** |
| `-mcpu=e200z709` | Production lockstep checker; not an independently programmable `-mcpu` |
| `-mcpu=mpc5777m` | Heterogeneous multi-ISA part; hard error (use `e200z710n3` for rev 2.0 app cores) |
| `-mcpu=mpc5777` | Ambiguous C vs M; hard error |
| SPE2 full opcode bit census | Incomplete bit verification vs e200z760RM / SPEPEM for every SPE2 mnemonic; encodings stay Partial / unverified |
| `e200z759n3` schedule | No attached `SchedMachineModel` (hard stop; do not copy z760); default LLVM scheduling only |
| `e200z4d` schedule | RM0032 has no usable latency table; `NoSchedModel` hard stop |
| `e200z1` / `e200z3` / `e200z446n3` / `e200z425n3` schedules | No model attached where latencies are not safely attributable; `NoSchedModel` |
| Truncated S32R274 RM | PDF does not open; out of the 17-chip target list |
| QEMU / UART / CAN / GPIO smoke | Deferred; no hardware / SIL Verified cells |

Among the MPC5777 family, only **production** silicon is in scope: MPC5777M **rev 2.0** (`e200z710n3` application cores; `e200z425Bn3` I/O with LSP from LSPAPURM Rev. 3; authority for z710 is MPC5777MRM Rev. 4.3 ch. 15 — NXP did not publish a standalone e200z710 core RM) and MPC5777C (`e200z759n3`). Preproduction rev 1.0 is excluded. Do not invent instruction sets for stubbed or out-of-scope names. LSP is also enabled on `e200z4251n3` and `e200z425n3`.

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

## The challenge

This branch is the prompt-engineer challenge named on [`powerpc-unknown-eabi`](https://github.com/dapperfu/llvm-powerpc-e200-eabi/tree/powerpc-unknown-eabi).

That branch gathered the requirements and the manuals while the toolchain was written: 3787 commits from mainline `795295a7202e`. This branch starts at that same commit. Its inputs are the requirements copied from that branch and the documents in [`e200_references`](e200_references/), collected over the course of that development.

The history here is shorter because the toolchain was regenerated from those inputs. Before this page, this branch had 84 commits from that mainline commit, and 81 of them use the commit template. Comments are generated from [`.cursor/rules/comment-template.mdc`](.cursor/rules/comment-template.mdc) (`Purpose`, `Rationale`, `Assumptions`, `Constraints`, `Reference`). Commit messages are generated from [`.cursor/rules/commit-template.mdc`](.cursor/rules/commit-template.mdc): plain prose, a `Requirements:` line, then the tilde block.

This branch is one entry. Anyone who would like to may still fork mainline LLVM ([llvm/llvm-project](https://github.com/llvm/llvm-project)) and use these reference files, plus any reference material held under NDA, to build another e200 and VLE toolchain. Share the fork and the results. Nothing here is a compliance claim.
