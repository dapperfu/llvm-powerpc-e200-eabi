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
