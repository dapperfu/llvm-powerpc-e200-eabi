# Open code requirements

The requirements live in `reqs/`, not `req/`. `reqs/trace/open_requirements.tsv` marks 117 rows `code`. Work follows `.cursor/rules/git/commit-atomicity.mdc`, `.cursor/rules/commit-template.mdc`, `.cursor/rules/comment-template.mdc`, and `.cursor/rules/plans/plans-document.mdc`.

There is no rule that moves old plans into an archive directory. The dated plan file is the archive of the decision. At execution start, if `plans/*.md` already exists, move those files to `plans/archive/` in one commit before the new plan is written. Today `plans/` does not exist.

`plans-document.mdc` says saving the plan is a precondition and is not a TODO. `plans-first-todo.mdc` says the opposite. Follow `plans-document.mdc`: write and commit the plan, then start product work.

## Before any product change

1. Archive any existing `plans/*.md` into `plans/archive/` and commit that move alone, if any files are present. None were present.
2. Save this plan as `plans/2026-12-10_open-code-requirements.md` and commit that file alone. Later TODO checkoffs stay in that same file and ride in the commit that finishes that TODO, per `plans-execution.mdc`.
3. Each implementation commit is one source file, unless a header and its `.cpp`, or a test and the fix, must land together. The message is at most three sentences, then `Requirements:` with only the IDs that commit implements, then the tilde block with every field filled. The user prompt for `Prompt:` is the text of this request.
4. Each new or newly linked function gets the comment block from `comment-template.mdc` (`Purpose`, `Rationale`, `Assumptions`, `Constraints`, `Reference: Req: <UID>, plans/2026-12-10_open-code-requirements.md`). One `Reference` line may cite several UIDs when one block implements them.

## What "code" actually is

Two kinds of gap, from the `note` column:

**Link only.** The note is "Requirements baseline only" or "no Implements comment". Behavior is already in tree. Add the comment at the definition that satisfies the statement, then mark the open-requirements row done only when the comment cites that UID. Do not change behavior in these commits.

- Processors and shared capabilities: SRS001, SRS006, SRS008, SRS026, SRS211, SRS215, SRS216, SRS218, SRS219, SRS235, SRS241–SRS282. Primary files: `llvm/lib/Target/PowerPC/PPC.td`, PowerPC subtarget and target-machine registration, `llvm/lib/TargetParser/PPCTargetParser.cpp`.
- Command lines, encoding options, and chip aliases: IRS061–IRS100. Primary files: the PowerPC clang driver option path and `PPCTargetParser.cpp`. One comment per requirement at the option or alias that the statement names, still one file per commit.

**Behavior.** These notes ask for a link that does not exist, or they name a defect. Read the STATEMENT in the `.sdoc` before editing. Add the smallest change that meets the statement, plus a focused test in a following commit when the test is a separate file (test and fix together only when the test is what proves that same change, per exception 1a).

- Codegen links: SRS039 (branch relaxation), SRS061 (VLE loads/stores), SRS062 (VLE compares), SRS063 (VLE branches), SRS067 (atomics), SRS078 (SPE or soft-float `f32` in GPRs). PowerPC instruction selection under `llvm/lib/Target/PowerPC/`.
- Diagnostics: SRS072 (PIC/TLS on e200), SRS074 (time-base and similar). Clang PowerPC target or driver, one diagnostic site per file.
- Debug defect, SRS095 and SRS149. `PPCELFMCAsmInfo` sets `MinInstAlignment = 4`, so the line-table `min_inst_length` is 4 and 2-byte VLE offsets are truncated. The same alignment makes CIE `code_alignment_factor` 4, so `DW_CFA_advance_loc` cannot name the CFA change after a 2-byte `e_stwu`. Set the minimum instruction alignment to 2 only when the selected CPU has VLE. Leave `MinInstAlignment = 4` for CPUs without VLE, including the XCOFF path. Do not change non-VLE objects.
- Tooling and package: SRS157 (revision in the version string and a runtime version symbol), SRS159 (a driver mode that accepts only a qualified configuration), SRS179 (SHA-256 manifest beside the package), SRS200 (image hash check), SRS202 (image comparison). Keep each tool in its own file.
- Debugger: SRS191–SRS195 (VLE and Book E decode, registers, breakpoints and stepping, unwind, GDB remote) in `lldb` PowerPC code, one concern per file.
- Host assurance: SRS196 (fuzz drivers), SRS197 (control-flow report), SRS198 (instruction emulator), SRS199 (encode/decode differential check), SRS201 (sanitizer build of the host tools). Each is its own program or build target.

## Order

Link-only comments first, grouped so each commit touches one file and lists every UID that file's new comments cover. Then codegen and diagnostics. Then the VLE debug-info fix. Then version, qualified driver mode, package manifest, debugger, and host-assurance tools.

After each cluster, re-run `reqs/check_reqs.py`. The source `Reference` line and the commit `Requirements:` line are the trace. Update the matching row in `reqs/trace/open_requirements.tsv` in the same commit as the code it describes when that row is the record of the gap that commit closes.

## Out of this plan

Rows whose disposition is `baseline`, `test`, `document`, `too-much`, or `blocked-source` stay open. Non-VLE cores stay on 4-byte alignment. Missing chip manuals are not filled in from sources the requirements forbid.

## TODOs

- [ ] Link-only comments for the SRS and IRS rows whose behavior already exists.
- [ ] Codegen and diagnostics: SRS039, SRS061, SRS062, SRS063, SRS067, SRS072, SRS074, SRS078.
- [ ] VLE debug alignment: SRS095, SRS149.
- [ ] Tools, debugger, and package: SRS157, SRS159, SRS179, SRS191–SRS202.
