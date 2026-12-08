# README product rewrite (Agentic e200/VLE)

## Scope

Edit only [`README.md`](../README.md). Do not change `docs/`, plans matrices, or badges elsewhere. Source hard-gap rows from the existing blockers already listed in the README and [`plans/e200-capability-matrix.md`](e200-capability-matrix.md) (stubbed CPUs, missing RMs, schedule hard stops, deferred smoke, truncated S32R274).

## Document shape (top to bottom)

1. **Title** — Product-oriented (e.g. e200 / VLE LLVM toolchain), not stock “The LLVM Compiler Infrastructure.”
2. **GitHub Pages (prominent)** — Hard link: [https://dapperfu.github.io/llvm-project/](https://dapperfu.github.io/llvm-project/). Also hard-link requirements HTML: [https://dapperfu.github.io/llvm-project/requirements_html/html/index.html](https://dapperfu.github.io/llvm-project/requirements_html/html/index.html), plus elevator / fork-vs-mainline pages as secondary nav.
3. **Agentic Engineered product** — State clearly this fork is an Agentic Engineered product: engineered with agents under human direction, not a drive-by prompt dump.
4. **Hyper-niche usecase (short paragraph)** — Admit the audience is tiny (“dozens of people”). Joke that you need NDAs and a badge at places like Caterpillar or BMW to even see these cores. Explicit punchline: this is not AVR.
5. **Best practices (with hard links)** — Call out and link:
   - Actual manuals in [`e200_references/`](../e200_references/) (submodule), not invented ISAs
   - Requirements on GitHub Pages (above)
   - Code comments that cite manuals / `Implements:` UIDs
   - Traceability artifact [`plans/e200-traceability-index.tsv`](e200-traceability-index.tsv)
   - Living status: [`plans/e200-capability-matrix.md`](e200-capability-matrix.md)
6. **What this is** — One short product blurb: LLVM/Clang/LLD fork targeting Power Architecture e200 + VLE (+ SPE/SPE2 where manuals allow). Pointer only: upstream LLVM getting-started docs for generic build mechanics; no Discourse / contribute boilerplate as the main story.
7. **Logical TODO (one table)** — Section for unimplemented / blocked work. Single table. First column = **what** is blocked; then blocker / why (and optionally effect). Rows = hard gaps only, consolidated from current README:
   - `-mcpu=e200z710n3` / `e200z720n3` / `e200z425Bn3` — no dedicated core RMs in `e200_references/` (AN4802 names only)
   - `-mcpu=mpc5777m` — heterogeneous multi-ISA; alias rejected
   - SPE2 full opcode bit census — incomplete vs e200z760RM / SPEPEM
   - Schedules for `e200z759n3`, `e200z4d`, and other cores still on `NoSchedModel` where latencies are missing
   - Truncated S32R274 RM — PDF unusable
   - QEMU / UART / CAN / GPIO smoke — deferred (no hardware Verified cells)
8. **Scheduling policy** — Keep the short existing policy bullets (cite RM; educated guess only for issue width; never invent latencies).
9. **OpenSSF / libc++ badges** — Move current badge block here (above the challenge).
10. **Prompt Engineer Challenge** — Keep content; place last.

## Tone rules

- Direct, wry, engineering-first; no stock LLVM welcome essay.
- Do not claim compliance, certification, or full ISA coverage.
- Prefer “we refuse to invent encodings without a core RM” over soft hedging.

## Out of scope

- Updating HTML docs tone
- Expanding Partial→Verified work
- README-only deliverable for the rewrite itself

## TODOs

- [x] Save this plan to `plans/readme-product-rewrite.md`
- [x] Rewrite `README.md` as product README per section order
