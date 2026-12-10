//===--- PPC.h - PPC-specific Tool Helpers ----------------------*- C++ -*-===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//
//
// Double Reference: PowerPC driver helper interface. Declares the -mabi=
// lookup, the floating-point ABI choice (Soft or Hard), the assembler mode
// per CPU, the GOT pointer read mode (BSS or secure PLT), and the target
// feature list. The definitions are in PPC.cpp.
//
// Requirements:
//   IRS004 (Floating-point options): getPPCFloatABI below carries the link.
//   The other declarations are internal Clang driver details.
//
// References:
//   NXP/Freescale:
//     SPEPEM, Signal Processing Engine Programming Environments Manual,
//     Rev. 0, 01/2008 (Freescale Semiconductor).
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf
//     Section 3.3 Embedded Floating-Point Instruction Set, PDF p. 49,
//     printed p. 3-11. Scalar single-precision embedded floating point uses
//     the 32-bit GPRs. The page does not define this driver interface.
//     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Signal%20Processing%20Engine%20Programming%20Environments%20Manual%20%5BSPEPEM%5D.pdf#page=49
//   STMicroelectronics:
//     UM0434, e200z3 PowerPC Core Reference Manual, Rev 2.
//     e200_references/cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf
//     e200z3 core complex overview, PDF p. 24, footer 25/391. Embedded
//     scalar and vector single-precision floating-point APUs use the GPRs;
//     Book E floating-point instructions are not supported in hardware. The
//     page does not define this driver interface.
//     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/cores/e200z3%20PowerPC%20Core%20Reference%20Manual%20%5BUM0434%5D.pdf#page=24
//
// Applicability:
//   Clang driver on the host, all PowerPC triples, including e200 cores
//   selected with -mcpu.
//
// Errata:
//   N/A
//
// Reference Assessment:
//   IMPLEMENTATION_DERIVED. The manuals define the embedded floating-point
//   hardware; the Soft/Hard enumeration and the other declarations are
//   Clang driver design.
//
// Verification:
//   This commit ran the comment-only check and did not run llvm-lit.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Configuration management of a Clang driver interface.
//   Review: Independent review not performed.

#ifndef LLVM_CLANG_LIB_DRIVER_TOOLCHAINS_ARCH_PPC_H
#define LLVM_CLANG_LIB_DRIVER_TOOLCHAINS_ARCH_PPC_H

#include "clang/Driver/Driver.h"
#include "llvm/ADT/StringRef.h"
#include "llvm/Option/Option.h"
#include <string>
#include <vector>

namespace clang {
namespace driver {
namespace tools {
namespace ppc {

bool hasPPCAbiArg(const llvm::opt::ArgList &Args, const char *Value);

enum class FloatABI {
  Invalid,
  Soft,
  Hard,
};

enum class ReadGOTPtrMode {
  Bss,
  SecurePlt,
};

// Records the e200 behavior covered by PPC.
// [Req: IRS004]

FloatABI getPPCFloatABI(const Driver &D, const llvm::Triple &Triple,
                        const llvm::opt::ArgList &Args);

const char *getPPCAsmModeForCPU(StringRef Name);
ReadGOTPtrMode getPPCReadGOTPtrMode(const Driver &D, const llvm::Triple &Triple,
                                    const llvm::opt::ArgList &Args);

void getPPCTargetFeatures(const Driver &D, const llvm::Triple &Triple,
                          const llvm::opt::ArgList &Args,
                          std::vector<llvm::StringRef> &Features);

} // end namespace ppc
} // end namespace target
} // end namespace driver
} // end namespace clang

#endif // LLVM_CLANG_LIB_DRIVER_TOOLCHAINS_ARCH_PPC_H
