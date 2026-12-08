//===---- PPCTargetParser - Parser for target features ----------*- C++ -*-===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//
//
// This file implements a target parser to recognise hardware features
// for PPC CPUs.
//
//===----------------------------------------------------------------------===//

#ifndef LLVM_TARGETPARSER_PPCTARGETPARSER_H
#define LLVM_TARGETPARSER_PPCTARGETPARSER_H

#include "llvm/ADT/StringMap.h"
#include "llvm/ADT/StringRef.h"
#include "llvm/Support/Compiler.h"
#include "llvm/TargetParser/Triple.h"

namespace llvm {
namespace PPC {
LLVM_ABI bool isValidCPU(StringRef CPU);
LLVM_ABI void fillValidCPUList(SmallVectorImpl<StringRef> &Values);
LLVM_ABI void fillValidTuneCPUList(SmallVectorImpl<StringRef> &Values);

// Get target CPU name.
// If CPUName is empty or generic, return the default CPU name.
// If CPUName is not empty or generic, return the normalized CPU name.
LLVM_ABI StringRef getNormalizedPPCTargetCPU(const Triple &T,
                                             StringRef CPUName = "");

// Get the tune CPU name.
LLVM_ABI StringRef getNormalizedPPCTuneCPU(const Triple &T,
                                           StringRef CPUName = "");

// For PPC, there are some cpu names for same CPU, like pwr10 and power10,
// normalize them. This is not used for the e200z760 cover spelling.
LLVM_ABI StringRef normalizeCPUName(StringRef CPUName);

// e200z760 and e200z760n3 are one core. The match is the whole string.
// Family names and prefixes are returned unchanged.
// Implements: SRS213
// Implements: IRS057
LLVM_ABI StringRef exactE200z760Spelling(StringRef CPU);

// A family, silicon, or stubbed exact name that must not select a CPU.
// What is the first note. Variants is the second note, already worded.
// Stubbed MPC5777M exact names (no dedicated core RM in e200_references)
// are listed here so -mcpu= fails with a reference-deficiency note instead
// of a generic unknown-CPU list.
struct E200AmbiguousCPU {
  StringRef Name;
  StringRef What;
  StringRef Variants;
};

// The whole string. A longer name such as e200z446n3 is not ambiguous.
LLVM_ABI const E200AmbiguousCPU *ambiguousE200CPU(StringRef CPU);

LLVM_ABI std::optional<llvm::StringMap<bool>>
getPPCDefaultTargetFeatures(const Triple &T, StringRef CPUName);

LLVM_ABI bool isValidFeatureName(StringRef Name);

// Return true for target features that can be disabled at runtime.
// For example, VSX can be disabled via the allow_vmx tunable using the schedo
// command.
LLVM_ABI bool canDisableFeatureOnAIX(StringRef Name);
} // namespace PPC
} // namespace llvm

#endif
