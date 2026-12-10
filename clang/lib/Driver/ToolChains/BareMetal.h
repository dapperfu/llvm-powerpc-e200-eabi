//===--- BareMetal.h - Bare Metal Tool and ToolChain ------------*- C++-*-===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//
//
// BareMetal.h declares the bare-metal tool chain used for powerpc-unknown-eabi
// (e200, MPC5744P) and the other bare-metal triples, and its two tools:
// baremetal::StaticLibTool (llvm-ar) and baremetal::Linker. The class makes
// the target a cross compile with no OS, no PIC or PIE by default, no
// profiling and no unwind tables by default. getDefaultLinker selects the
// toolchain's own linker; the definitions are in BareMetal.cpp.
//
// Requirements:
//   SRS106: For the MPC5744P the compiler driver SHALL use the toolchain's
//   own assembler, linker and runtime library by default, and SHALL NOT
//   search for or invoke components of another toolchain.
//   Carried on getDefaultLinker below.
//   N/A - the other declarations are upstream Clang for all bare-metal
//   targets.
//
// References:
//   NXP/Freescale:
//     PowerPC EABI 32-Bit Implementation (PPCEABI), Version 1.0, Initial
//     Release 01/10/95; (c) 1995 Motorola, Freescale-distributed.
//     e200_references/abi/PowerPC Embedded Application Binary Interface 32-Bit Implementation [PPCEABI].pdf
//     Chapter 3, SVR4 ABI Execution Support, PDF p. 11, printed p. 4. A
//     conforming application or static linker has no requirements on dynamic
//     linking, global offset tables, procedure linkage tables or shared
//     objects (EXTENDED conformance adds them). This agrees with
//     isPICDefault and isPIEDefault returning false. The page does not
//     define a compiler driver, a default linker or a library tool.
//     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/abi/PowerPC%20Embedded%20Application%20Binary%20Interface%2032-Bit%20Implementation%20%5BPPCEABI%5D.pdf#page=11
//   STMicroelectronics:
//     UM0438, VLE extension programming interface manual, Rev 1, July 2007.
//     e200_references/instructions/Variable-Length Encoding Extension Programming Interface Manual [UM0438].pdf
//     Section 1.1 Application Binary Interface, PDF p. 11, printed p. 11.
//     The VLE programming model extends the PowerPC ABIs; VLE instructions
//     are supported only in big-endian mode; other topics follow the e500
//     ABI. The page does not define a compiler driver or tool chain.
//     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Extension%20Programming%20Interface%20Manual%20%5BUM0438%5D.pdf#page=11
//
// Applicability:
//   Clang driver, all bare-metal triples. No core or silicon revision is
//   checked here.
//
// Errata:
//   N/A
//
// Reference Assessment:
//   IMPLEMENTATION_DERIVED
//
// Verification:
//   clang/test/Driver/ppc-e200-baremetal.c (Verifies SRS106) and
//   clang/test/Driver/baremetal.cpp; not run for this comment.
//
// Known Gaps:
//   The adjacent-GCC sysroot probe in BareMetal.cpp is recorded as
//   DRD-BAREMETAL-CPP-002. Errata manuals were not applied. Independent
//   review has not been performed.
//
//===----------------------------------------------------------------------===//

#ifndef LLVM_CLANG_LIB_DRIVER_TOOLCHAINS_BAREMETAL_H
#define LLVM_CLANG_LIB_DRIVER_TOOLCHAINS_BAREMETAL_H

#include "ToolChains/Gnu.h"
#include "clang/Driver/Tool.h"
#include "clang/Driver/ToolChain.h"

#include <string>

namespace clang {
namespace driver {

namespace toolchains {

class LLVM_LIBRARY_VISIBILITY BareMetal : public Generic_ELF {
public:
  BareMetal(const Driver &D, const llvm::Triple &Triple,
            const llvm::opt::ArgList &Args);
  ~BareMetal() override = default;

  static bool handlesTarget(const llvm::Triple &Triple);

  void findMultilibs(const Driver &D, const llvm::Triple &Triple,
                     const llvm::opt::ArgList &Args);

protected:
  Tool *buildLinker() const override;
  Tool *buildStaticLibTool() const override;

public:
  bool initGCCInstallation(const llvm::Triple &Triple,
                           const llvm::opt::ArgList &Args);
  bool hasValidGCCInstallation() const { return IsGCCInstallationValid; }
  bool isBareMetal() const override { return true; }
  bool isCrossCompiling() const override { return true; }
  bool HasNativeLLVMSupport() const override { return true; }
  bool isPICDefault() const override { return false; }
  bool isPIEDefault(const llvm::opt::ArgList &Args) const override {
    return false;
  }
  bool isPICDefaultForced() const override { return false; }
  bool SupportsProfiling() const override { return false; }

  StringRef getOSLibName() const override { return "baremetal"; }

  UnwindTableLevel
  getDefaultUnwindTableLevel(const llvm::opt::ArgList &Args) const override {
    return UnwindTableLevel::None;
  }

  CXXStdlibType GetDefaultCXXStdlibType() const override;

  RuntimeLibType GetDefaultRuntimeLibType() const override;
  // Records the e200 behavior covered by BareMetal.
  // [Req: SRS106]

  const char *getDefaultLinker() const override;

  UnwindLibType GetUnwindLibType(const llvm::opt::ArgList &Args) const override;

  void
  AddClangSystemIncludeArgs(const llvm::opt::ArgList &DriverArgs,
                            llvm::opt::ArgStringList &CC1Args) const override;
  void
  addClangTargetOptions(const llvm::opt::ArgList &DriverArgs,
                        llvm::opt::ArgStringList &CC1Args, BoundArch BA,
                        Action::OffloadKind DeviceOffloadKind) const override;
  void AddClangCXXStdlibIncludeArgs(
      const llvm::opt::ArgList &DriverArgs,
      llvm::opt::ArgStringList &CC1Args) const override;
  void
  addLibStdCxxIncludePaths(const llvm::opt::ArgList &DriverArgs,
                           llvm::opt::ArgStringList &CC1Args) const override;
  std::string computeSysRoot() const override;
  std::string getCompilerRTPath() const override;
  SanitizerMask
  getSupportedSanitizers(BoundArch BA,
                         Action::OffloadKind DeviceOffloadKind) const override;

private:
  std::string SysRoot;

  bool IsGCCInstallationValid;
};

} // namespace toolchains

namespace tools {
namespace baremetal {

class LLVM_LIBRARY_VISIBILITY StaticLibTool : public Tool {
public:
  StaticLibTool(const ToolChain &TC)
      : Tool("baremetal::StaticLibTool", "llvm-ar", TC) {}

  bool hasIntegratedCPP() const override { return false; }
  bool isLinkJob() const override { return true; }

  void ConstructJob(Compilation &C, const JobAction &JA,
                    const InputInfo &Output, const InputInfoList &Inputs,
                    const llvm::opt::ArgList &TCArgs,
                    const char *LinkingOutput) const override;
};

class LLVM_LIBRARY_VISIBILITY Linker final : public Tool {
public:
  Linker(const ToolChain &TC) : Tool("baremetal::Linker", "linker", TC) {}
  bool isLinkJob() const override { return true; }
  bool hasIntegratedCPP() const override { return false; }
  void ConstructJob(Compilation &C, const JobAction &JA,
                    const InputInfo &Output, const InputInfoList &Inputs,
                    const llvm::opt::ArgList &TCArgs,
                    const char *LinkingOutput) const override;
};

} // namespace baremetal
} // namespace tools

} // namespace driver
} // namespace clang

#endif
