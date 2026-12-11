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
// normalize them.
LLVM_ABI StringRef normalizeCPUName(StringRef CPUName);

// Purpose: Expose the e200 capability decisions the driver enforces.
// Rationale: The processor models and the driver must agree on VLE and hard float.
// Assumptions: The caller passes a name already normalized by normalizeCPUName.
// Constraints: A rejected spelling is not a CPU and is not normalized to one.
// Reference: [Req: IRS061], plans/2026-12-10_open-code-requirements.md
// Reference: [Req: IRS062], plans/2026-12-10_open-code-requirements.md
LLVM_ABI bool e200DefaultsToVLE(StringRef CPU);
LLVM_ABI bool e200VLEProhibited(StringRef CPU);
LLVM_ABI bool e200ClassicProhibited(StringRef CPU);
LLVM_ABI bool e200HardFloatProhibited(StringRef CPU);
LLVM_ABI StringRef e200RejectedCPU(StringRef CPU);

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
