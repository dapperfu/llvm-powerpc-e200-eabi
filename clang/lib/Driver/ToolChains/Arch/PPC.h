//===--- PPC.h - PPC-specific Tool Helpers ----------------------*- C++ -*-===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//
// File: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf PDF p. 49; e200_references/cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf PDF p. 24
// Double Reference: PowerPC driver helper interface. Declares the -mabi= File: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf PDF p. 49; e200_references/cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf PDF p. 24
// lookup, the floating-point ABI choice (Soft or Hard), the assembler mode File: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf PDF p. 49; e200_references/cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf PDF p. 24
// per CPU, the GOT pointer read mode (BSS or secure PLT), and the target File: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf PDF p. 49; e200_references/cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf PDF p. 24
// feature list. The definitions are in PPC.cpp. File: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf PDF p. 49; e200_references/cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf PDF p. 24
// File: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf PDF p. 49; e200_references/cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf PDF p. 24
// Requirements: File: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf PDF p. 49; e200_references/cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf PDF p. 24
//   IRS004 (Floating-point options): getPPCFloatABI below carries the link. File: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf PDF p. 49; e200_references/cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf PDF p. 24
//   The other declarations are internal Clang driver details. File: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf PDF p. 49; e200_references/cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf PDF p. 24
// File: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf PDF p. 49; e200_references/cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf PDF p. 24
// References: File: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf PDF p. 49; e200_references/cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf PDF p. 24
//   NXP/Freescale: File: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf PDF p. 49; e200_references/cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf PDF p. 24
//     SPEPEM, Signal Processing Engine Programming Environments Manual, File: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf PDF p. 49; e200_references/cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf PDF p. 24
//     Rev. 0, 01/2008 (Freescale Semiconductor). File: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf PDF p. 49; e200_references/cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf PDF p. 24
//     e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf File: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf PDF p. 49; e200_references/cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf PDF p. 24
//     Section 3.3 Embedded Floating-Point Instruction Set, PDF p. 49, File: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf PDF p. 49; e200_references/cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf PDF p. 24
//     printed p. 3-11. Scalar single-precision embedded floating point uses File: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf PDF p. 49; e200_references/cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf PDF p. 24
//     the 32-bit GPRs. The page does not define this driver interface. File: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf PDF p. 49; e200_references/cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf PDF p. 24
//     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/e200_references/instructions/Signal%20Processing%20Engine%20Programming%20Environments%20Manual%20%5BSPEPEM%5D.pdf#page=49 File: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf PDF p. 49; e200_references/cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf PDF p. 24
//   STMicroelectronics: File: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf PDF p. 49; e200_references/cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf PDF p. 24
//     UM0434, e200z3 PowerPC Core Reference Manual, Rev 2. File: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf PDF p. 49; e200_references/cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf PDF p. 24
//     e200_references/cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf File: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf PDF p. 49; e200_references/cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf PDF p. 24
//     e200z3 core complex overview, PDF p. 24, footer 25/391. Embedded File: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf PDF p. 49; e200_references/cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf PDF p. 24
//     scalar and vector single-precision floating-point APUs use the GPRs; File: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf PDF p. 49; e200_references/cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf PDF p. 24
//     Book E floating-point instructions are not supported in hardware. The File: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf PDF p. 49; e200_references/cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf PDF p. 24
//     page does not define this driver interface. File: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf PDF p. 49; e200_references/cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf PDF p. 24
//     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/e200_references/cores/e200z3%20PowerPC%20Core%20Reference%20Manual%20%5BUM0434%5D.pdf#page=24 File: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf PDF p. 49; e200_references/cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf PDF p. 24
// File: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf PDF p. 49; e200_references/cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf PDF p. 24
// Applicability: File: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf PDF p. 49; e200_references/cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf PDF p. 24
//   Clang driver on the host, all PowerPC triples, including e200 cores File: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf PDF p. 49; e200_references/cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf PDF p. 24
//   selected with -mcpu. File: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf PDF p. 49; e200_references/cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf PDF p. 24
// File: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf PDF p. 49; e200_references/cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf PDF p. 24
// Errata: File: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf PDF p. 49; e200_references/cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf PDF p. 24
//   N/A File: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf PDF p. 49; e200_references/cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf PDF p. 24
// File: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf PDF p. 49; e200_references/cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf PDF p. 24
// Reference Assessment: File: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf PDF p. 49; e200_references/cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf PDF p. 24
//   IMPLEMENTATION_DERIVED. The manuals define the embedded floating-point File: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf PDF p. 49; e200_references/cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf PDF p. 24
//   hardware; the Soft/Hard enumeration and the other declarations are File: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf PDF p. 49; e200_references/cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf PDF p. 24
//   Clang driver design. File: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf PDF p. 49; e200_references/cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf PDF p. 24
// File: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf PDF p. 49; e200_references/cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf PDF p. 24
// Verification: File: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf PDF p. 49; e200_references/cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf PDF p. 24
//   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf PDF p. 49; e200_references/cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf PDF p. 24
// File: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf PDF p. 49; e200_references/cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf PDF p. 24
// Functional Safety: File: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf PDF p. 49; e200_references/cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf PDF p. 24
//   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf PDF p. 49; e200_references/cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf PDF p. 24
//   Evidence: Configuration management of a Clang driver interface. File: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf PDF p. 49; e200_references/cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf PDF p. 24
//   Review: Independent review not performed. File: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf PDF p. 49; e200_references/cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf PDF p. 24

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

// Implements: IRS004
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
