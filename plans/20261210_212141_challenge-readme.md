# Challenge README

Replace `README.md` (the upstream LLVM welcome page) with the project README from branch `powerpc-unknown-eabi`, then change the parts that would be false on this branch.

## What stays

Keep the source README's product framing: title, GitHub Pages links (requirements, elevator speeches, fork-vs-mainline), the agentic-engineering and hyper-niche sections, "What this is", the scope and hard-stop table, the scheduling policy, and the upstream badges.

Those pages are published from `powerpc-unknown-eabi`. The absolute `dapperfu.github.io` links stay. The scope table is the same requirements statement (out-of-scope cores, hard errors, scheduling hard stops).

## What changes

This branch is the challenge that the other README only invites.

`powerpc-unknown-eabi` gathered requirements and manuals while the toolchain was written (3787 commits from mainline `795295a7202e`). This branch starts at the same commit. Its first commit imported `reqs/` and the `e200_references` submodule. Later commits implement from those inputs. That other branch's implementation history is not in this history (76 commits from the same base, 73 of them already using the commit template).

Replace the "Prompt Engineer Challenge" invitation with a section that states this directly:

- Inputs were the requirements copied from `powerpc-unknown-eabi` and the documents in `e200_references`, collected over that branch's development.
- The history is shorter because the work was regenerated from those inputs.
- Comments use the source template: `Purpose`, `Rationale`, `Assumptions`, `Constraints`, `Reference` (`.cursor/rules/comment-template.mdc`).
- Commit messages use the commit template: short prose, a `Requirements:` line, then the tilde block (`.cursor/rules/commit-template.mdc`).

Retarget in-tree links that exist only on `powerpc-unknown-eabi`:

- `plans/e200-traceability-index.tsv`, `plans/e200-capability-matrix.md`, `plans/e200-scheduling-status.md`, and `plans/e200-final-implementation-report.md` are not on this branch. Point traceability at `reqs/trace/` (`processor-capability-matrix.tsv`, `open_requirements.tsv`, `file_register.tsv`) and work records at `plans/`. Say the long-form status writeups remain on `powerpc-unknown-eabi`.
- The "comments that link" bullet names `Implements:` / `Verifies:` on the other branch. This branch's bullet names the template fields above.

Leave a short closing line that others can still fork mainline LLVM and use the same references. This branch is one entry, not a closed contest.

## Commit

The plan file is committed alone. `README.md` is committed alone afterward. The README commit message follows `.cursor/rules/commit-template.mdc`, with `Requirements: N/A`.

## TODOs

- [x] Replace README.md with the mirrored project README, updated so this branch is the challenge and in-tree links match this tree.
- [ ] Commit README.md alone with the commit template and Requirements: N/A.
