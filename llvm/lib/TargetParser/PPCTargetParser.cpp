//===---- PPCTargetParser.cpp - Parser for target features ------*- C++ -*-===//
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

#include "llvm/TargetParser/PPCTargetParser.h"
#include "BasicSubtarget.h"
#include "llvm/ADT/StringSwitch.h"
#include "llvm/TargetParser/Host.h"
#include <initializer_list>

#define GET_SUBTARGETFEATURES_ENUM
#define GET_SUBTARGETFEATURES_KV
#include "llvm/TargetParser/PPCGenTargetFeatures.inc"

namespace llvm {
namespace PPC {

struct CPUInfo {
  StringLiteral Name;
  // FIXME: add the features field for this CPU.
};

constexpr CPUInfo PPCCPUInfo[] = {
#define PPC_CPU(Name, Linux_SUPPORT_METHOD, LinuxID, AIX_SUPPORT_METHOD,       \
                AIXID)                                                         \
  {Name},
#include "llvm/TargetParser/PPCTargetParser.def"
};

static const CPUInfo *getCPUInfoByName(StringRef CPU) {
  for (auto &C : PPCCPUInfo)
    if (C.Name == CPU)
      return &C;
  return nullptr;
}

StringRef normalizeCPUName(StringRef CPUName) {
  // Clang/LLVM does not actually support code generation
  // for the 405 CPU. However, there are uses of this CPU ID
  // in projects that previously used GCC and rely on Clang
  // accepting it. Clang has always ignored it and passed the
  // generic CPU ID to the back end.
  return StringSwitch<StringRef>(CPUName)
      .Cases({"common", "405"}, "generic")
      .Cases({"ppc440", "440fp"}, "440")
      .Cases({"630", "power3"}, "pwr3")
      .Case("G3", "g3")
      .Case("G4", "g4")
      .Case("G4+", "g4+")
      .Case("8548", "e500")
      .Case("ppc970", "970")
      .Case("G5", "g5")
      .Case("ppca2", "a2")
      .Case("power4", "pwr4")
      .Case("power5", "pwr5")
      .Case("power5x", "pwr5x")
      .Case("power5+", "pwr5+")
      .Case("power6", "pwr6")
      .Case("power6x", "pwr6x")
      .Case("power7", "pwr7")
      .Case("power8", "pwr8")
      .Case("power9", "pwr9")
      .Case("power10", "pwr10")
      .Case("power11", "pwr11")
      .Cases({"powerpc", "powerpc32"}, "ppc")
      .Case("powerpc64", "ppc64")
      .Case("powerpc64le", "ppc64le")
      .Cases({"mpc5604p", "mpc5607b", "spc560b50"}, "e200z0h")
      .Case("mpc5534", "e200z3")
      .Cases({"mpc5644a", "spc564a80"}, "e200z448n3")
      .Case("mpc5744p", "e200z4251n3")
      .Case("mpc5743r", "e200z425n3")
      .Case("spc58nh92", "e200z4256n3")
      .Cases({"mpc5553", "mpc5554"}, "e200z6")
      .Case("mpc5777c", "e200z759n3")
      .Case("mpc5676r", "e200z759n3")
      .Cases({"mpc5674f", "e200z760n3"}, "e200z760")
      .Case("spc56el60", "e200z4d")
      .Cases({"mpc5565", "mpc5566"}, "e200z6vle")
      .Default(CPUName);
}

void fillValidCPUList(SmallVectorImpl<StringRef> &Values) {
  for (const auto &C : PPCCPUInfo)
    Values.emplace_back(C.Name);
}

void fillValidTuneCPUList(SmallVectorImpl<StringRef> &Values) {
  for (const auto &C : PPCCPUInfo)
    Values.emplace_back(C.Name);
}

bool isValidCPU(StringRef CPU) {
  // Purpose: Accept a chip alias as the core it names.
  // Rationale: The driver rewrites the alias before codegen, and the front end checks the same spelling.
  // Assumptions: normalizeCPUName leaves an unknown spelling unchanged.
  // Constraints: A rejected spelling is not in the CPU table and stays invalid.
  // Reference: [Req: IRS083], plans/2026-12-10_open-code-requirements.md
  return getCPUInfoByName(normalizeCPUName(CPU)) != nullptr;
}

StringRef getNormalizedPPCTargetCPU(const Triple &T, StringRef CPUName) {
  if (!CPUName.empty()) {
    if (CPUName == "native") {
      StringRef CPU = sys::getHostCPUName();
      if (!CPU.empty() && CPU != "generic")
        return CPU;
    }

    StringRef CPU = normalizeCPUName(CPUName);
    if (CPU != "generic" && CPU != "native")
      return CPU;
  }

  // LLVM may default to generating code for the native CPU, but, like gcc, we
  // default to a more generic option for each architecture. (except on AIX)
  if (T.isOSAIX())
    return "pwr7";
  else if (T.getArch() == Triple::ppc64le)
    return "ppc64le";
  else if (T.getArch() == Triple::ppc64)
    return "ppc64";

  return "ppc";
}

StringRef getNormalizedPPCTuneCPU(const Triple &T, StringRef CPUName) {
  return getNormalizedPPCTargetCPU(T, CPUName);
}

std::optional<StringMap<bool>> getPPCDefaultTargetFeatures(const Triple &T,
                                                           StringRef CPU) {
  std::optional<StringMap<bool>> FeaturesOpt = getCPUDefaultTargetFeatures(
      CPU, BasicFeatureStrTab, BasicPPCSubTypeKV, BasicPPCFeatureKV);

  if (!FeaturesOpt.has_value())
    return std::nullopt;

  StringMap<bool> Features = FeaturesOpt.value();
  // FIXME: We need to check for the processor model 8548, since the backend
  // does not support this processor. When this processor model is implemented
  // within the backend, the following code can be removed.
  if (CPU == "8548")
    Features["spe"] = true;

  // The target feature `quadword-atomics` is only supported for 64-bit
  // POWER8 and above.
  if (!T.isArch64Bit()) {
    auto It = Features.find("quadword-atomics");
    if (It != Features.end())
      It->second = false;
  }
  return Features;
}

bool isValidFeatureName(StringRef Name) {
  return findInBasicSubtargetKV(Name, BasicFeatureStrTab,
                                ArrayRef(BasicPPCFeatureKV));
}

// Purpose: Tell the driver which e200 spellings are VLE, classic, or soft-float only.
// Rationale: The capability rows prohibit some encoding and float combinations, and the driver must reject those before it writes a file.
// Assumptions: Aliases have already been normalized to the core spelling.
// Constraints: s32r372 is not a confirmed alias. mpc5746c, mpc5748g, the short family names, the lockstep checkers, and the names SSS045 and SSS076 reject are not CPUs.
// Reference: [Req: IRS083], plans/2026-12-10_open-code-requirements.md
// Reference: [Req: IRS098], plans/2026-12-10_open-code-requirements.md
// Reference: [Req: IRS099], plans/2026-12-10_open-code-requirements.md
// Reference: [Req: IRS100], plans/2026-12-10_open-code-requirements.md
// Reference: [Req: SRS258], plans/2026-12-10_open-code-requirements.md
// Reference: [Req: SRS259], plans/2026-12-10_open-code-requirements.md
// Reference: [Req: SRS261], plans/2026-12-10_open-code-requirements.md
static bool isNamed(StringRef CPU, std::initializer_list<StringRef> Names) {
  for (StringRef Name : Names)
    if (CPU == Name)
      return true;
  return false;
}

bool e200DefaultsToVLE(StringRef CPU) {
  return isNamed(CPU, {"e200z0",     "e200z0h",      "e200z1",      "e200z3",
                       "e200z446n3", "e200z448n3",   "e200z4251n3", "e200z425n3",
                       "e200z4256n3","e200z4204n3",  "e200z4201n3", "e200z210n3",
                       "e200z759n3", "e200z760",     "e200z7260n3", "e200z4d",
                       "e200z6vle",  "e200z710n3",   "e200z425Bn3"});
}

bool e200VLEProhibited(StringRef CPU) { return CPU == "e200z6"; }

bool e200ClassicProhibited(StringRef CPU) {
  return isNamed(CPU, {"e200z0",      "e200z0h",     "e200z4251n3", "e200z425n3",
                       "e200z4256n3", "e200z4204n3", "e200z4201n3", "e200z210n3",
                       "e200z7260n3", "e200z710n3",  "e200z425Bn3"});
}

bool e200HardFloatProhibited(StringRef CPU) {
  return isNamed(CPU, {"e200z0", "e200z0h", "e200z1", "e200z210n3"});
}

StringRef e200RejectedCPU(StringRef CPU) {
  return StringSwitch<StringRef>(CPU)
      .Cases({"mpc5746c", "mpc5748g"},
             "use -mcpu=e200z4204n3 or -mcpu=e200z210n3")
      .Cases({"e200z4", "e200z420"},
             "use the full core name, such as -mcpu=e200z4204n3")
      .Cases({"e200z2", "e200z210"}, "use -mcpu=e200z210n3")
      .Case("e200z7", "not an alias of e200z760 or e200z759n3")
      .Case("e200z4d",
            "e200z4d names different cores; use -mcpu=spc56el60, "
            "-mcpu=e200z4251n3, or -mcpu=e200z425n3")
      .Cases({"e200z4246", "e200z758", "e200z424", "e200z709", "e200z719"},
             "a lockstep checker is not a selectable processor")
      .Case("s32r372", "s32r372 is not a confirmed alias")
      .Default("");
}

bool canDisableFeatureOnAIX(StringRef Name) {
  return llvm::StringSwitch<bool>(Name)
#define PPC_AIX_CLONES_FEATURE(FEATURE_NAME, _, CAN_DISABLE, ___)              \
  .Case(FEATURE_NAME, CAN_DISABLE)
#include "llvm/TargetParser/PPCTargetParser.def"
      .Default(false);
}

} // namespace PPC
} // namespace llvm
