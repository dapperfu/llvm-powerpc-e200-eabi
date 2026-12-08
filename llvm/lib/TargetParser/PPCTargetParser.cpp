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

// Implements: IRS002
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
      // The MPC5744P device name selects its core (IRS002).
      .Case("mpc5744p", "e200z4251n3")
      // The MPC5743R device name selects its core (IRS047). The match is
      // that spelling. It is not a family name and it is not the e200z4251n3.
      // Implements: IRS047
      // Implements: SRS180
      .Case("mpc5743r", "e200z425n3")
      // MPC5566RM, Rev. 2, Table 1-1: the core is the e200z6 with VLE.
      // That is e200z6vle, not the Rev. 0 e200z6 model. MPC5674F is the
      // e200z760 (AN4341; e200z760RM cover). The device name is not a
      // second feature list.
      .Case("mpc5566", "e200z6vle")
      .Case("mpc5674f", "e200z760")
      // MPC5553/5554 share the e200z6 core (MPC5553_MPC5554_RM Rev. 5.1).
      .Case("mpc5553", "e200z6")
      .Case("mpc5554", "e200z6")
      // MPC5607B and SPC560B50 print e200z0h as the application core.
      .Case("mpc5607b", "e200z0h")
      .Case("spc560b50", "e200z0h")
      // SPC564A80 is one e200z448n3 (RM0029).
      .Case("spc564a80", "e200z448n3")
      // SPC58NH92 independent application cores are e200z4256n3 (RM0452).
      .Case("spc58nh92", "e200z4256n3")
      // MPC5777C application cores are e200z759n3 (MPC5777CRM Rev. 8).
      .Case("mpc5777c", "e200z759n3")
      // mpc5748g is not a processor. The MPC5748G configurations are
      // e200z4204n3 and e200z210n3 (AN4802 Rev. 0, Table 2).
      // Implements: SRS207
      // Implements: IRS052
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
      .Default(CPUName);
}

// Implements: SRS213
// Implements: IRS057
StringRef exactE200z760Spelling(StringRef CPU) {
  // e200z760RM, Rev. 2, cover (PDF page 1): the manual supports e200z760n3.
  // That cover name and e200z760 are one processor. The comparison is the
  // whole string, so e200z7, e200z759, e200z4, and e200z760n3 with any extra
  // or missing character stay as they were written.
  if (CPU == "e200z760n3")
    return "e200z760";
  return CPU;
}

const E200AmbiguousCPU *ambiguousE200CPU(StringRef CPU) {
  // Whole-string match. e200z446n3, e200z759n3 and e200z760 are processors
  // and are not in this table. e200z4RM Rev. 0 supports e200z446n3. The
  // e200z7 manuals in this tree are e200z759n3CRM and e200z760RM. MPC5777C
  // and MPC5777M are different parts; the M data sheet names more than one
  // application-core architecture.
  static const E200AmbiguousCPU Table[] = {
      {"e200z4", "specify an exact supported e200z4 processor variant",
       "supported variants: e200z4204n3, e200z4251n3, e200z4256n3, "
       "e200z425n3, e200z446n3, e200z448n3"},
      {"e200z7", "specify an exact supported e200z7 processor variant",
       "supported variants: e200z759n3, e200z760"},
      {"e200z759", "the exact name is e200z759n3",
       "supported variants: e200z759n3"},
      {"mpc5777", "MPC5777C and MPC5777M are different parts",
       "supported variants: mpc5777c (application cores are e200z759n3); "
       "mpc5777m does not name one instruction set"},
      {"mpc5777m",
       "MPC5777M has more than one application-core architecture",
       "supported variants: none; the data sheet names e200z7, e200z4, and "
       "e200z0 cores"},
  };
  for (const E200AmbiguousCPU &Row : Table)
    if (Row.Name == CPU)
      return &Row;
  return nullptr;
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
  const CPUInfo *Info = getCPUInfoByName(exactE200z760Spelling(CPU));
  if (!Info)
    return false;
  return true;
}

StringRef getNormalizedPPCTargetCPU(const Triple &T, StringRef CPUName) {
  if (!CPUName.empty()) {
    if (CPUName == "native") {
      StringRef CPU = sys::getHostCPUName();
      if (!CPU.empty() && CPU != "generic")
        return CPU;
    }

    // normalizeCPUName is the high-level rewriter (power7, mpc5744p). The
    // e200z760 cover spelling is an exact full-string match after that, not
    // a case in that rewriter.
    // Implements: SRS213
    // Implements: IRS057
    StringRef CPU = exactE200z760Spelling(normalizeCPUName(CPUName));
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
  // The feature table names the one e200z760 model, not the cover spelling.
  // Implements: SRS213
  // Implements: IRS057
  CPU = exactE200z760Spelling(CPU);
  std::optional<StringMap<bool>> FeaturesOpt =
      getCPUDefaultTargetFeatures(CPU, BasicPPCSubTypeKV, BasicPPCFeatureKV);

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
  ArrayRef<BasicSubtargetFeatureKV> A = BasicPPCFeatureKV;
  // Binary search the array
  const BasicSubtargetFeatureKV *F = llvm::lower_bound(A, Name);
  return F != A.end() && StringRef(F->Key) == Name;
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
