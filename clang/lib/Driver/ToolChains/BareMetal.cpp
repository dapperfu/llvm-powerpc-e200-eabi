//===-- BareMetal.cpp - Bare Metal ToolChain --------------------*- C++ -*-===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//

#include "BareMetal.h"

#include "Gnu.h"
#include "clang/Driver/CommonArgs.h"
#include "clang/Driver/InputInfo.h"

#include "Arch/AArch64.h"
#include "Arch/ARM.h"
#include "Arch/PPC.h"
#include "Arch/RISCV.h"
#include "clang/Driver/Compilation.h"
#include "clang/Driver/Driver.h"
#include "clang/Driver/MultilibBuilder.h"
#include "clang/Options/Options.h"
#include "llvm/Option/ArgList.h"
#include "llvm/Support/Path.h"
#include "llvm/TargetParser/PPCTargetParser.h"
#include "llvm/Support/VirtualFileSystem.h"

using namespace llvm::opt;
using namespace clang;
using namespace clang::driver;
using namespace clang::driver::tools;
using namespace clang::driver::toolchains;

/// Double Reference: isRISCVBareMetal.
/// True for riscv32/riscv64 with unknown vendor, unknown OS and
/// environment name "elf". Selects the RISC-V bare-metal path.
///
/// Requirements:
///   N/A - Internal Clang driver detail.
///   SRS106 admits this file; this unit does not implement or verify it.
///
/// References:
///   NXP/Freescale:
///     PPCEABI, PowerPC EABI Version 1.0, 01/10/95 (Freescale
///     Semiconductor; (c) 1995 Motorola; IBM contact also named).
///     e200_references/abi/PowerPC Embedded Application Binary Interface 32-Bit Implementation [PPCEABI].pdf
///     Chapter 1, Introduction and Overview, PDF p. 8, printed p. 1:
///     the EABI is the system interface for embedded 32-bit PowerPC implementations.
///     Closest section; the page does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/abi/PowerPC%20Embedded%20Application%20Binary%20Interface%2032-Bit%20Implementation%20%5BPPCEABI%5D.pdf#page=8
///   STMicroelectronics:
///     UM0438 Rev 1, July 2007, VLE programming interface manual.
///     e200_references/instructions/Variable-Length Encoding Extension Programming Interface Manual [UM0438].pdf
///     Section 1.1, Application Binary Interface, PDF p. 11, printed p. 11:
///     VLE extends the PowerPC ABIs; VLE instructions are big-endian only.
///     Closest section; the page does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Extension%20Programming%20Interface%20Manual%20%5BUM0438%5D.pdf#page=11
///
/// Applicability:
///   Clang driver on the host. Not reached for PowerPC EABI triples; no e200 core.
///
/// Errata:
///   N/A
///
/// Reference Assessment:
///   N/A
///   RISC-V triple test; neither manufacturer page defines it.
///
/// Verification:
///   Existing tests: clang/test/Driver/baremetal.cpp (RISC-V RUN lines).
///   This commit ran the comment-only check and did not run llvm-lit.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Configuration management of a Clang driver detail.
///   Review: Independent review not performed.
static bool isRISCVBareMetal(const llvm::Triple &Triple) {
  if (!Triple.isRISCV())
    return false;

  if (Triple.getVendor() != llvm::Triple::UnknownVendor)
    return false;

  if (Triple.getOS() != llvm::Triple::UnknownOS)
    return false;

  return Triple.getEnvironmentName() == "elf";
}

/// Is the triple powerpc[64][le]-*-none-eabi?
///
/// Double Reference: isPPCBareMetal.
/// True for powerpc, powerpcle, powerpc64 and powerpc64le with unknown
/// OS and EABI environment. Selects this toolchain for powerpc-unknown-eabi.
///
/// Requirements:
///   SRS106 admits this file. This unit takes part in the SRS106 path
///   (toolchain's own linker and runtime); it carries no Implements tag.
///
/// References:
///   NXP/Freescale:
///     PPCEABI, PowerPC EABI Version 1.0, 01/10/95 (Freescale
///     Semiconductor; (c) 1995 Motorola; IBM contact also named).
///     e200_references/abi/PowerPC Embedded Application Binary Interface 32-Bit Implementation [PPCEABI].pdf
///     Chapter 1, Introduction and Overview, PDF p. 8, printed p. 1:
///     the EABI is the system interface for embedded 32-bit PowerPC implementations.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/abi/PowerPC%20Embedded%20Application%20Binary%20Interface%2032-Bit%20Implementation%20%5BPPCEABI%5D.pdf#page=8
///   STMicroelectronics:
///     UM0438 Rev 1, July 2007, VLE programming interface manual.
///     e200_references/instructions/Variable-Length Encoding Extension Programming Interface Manual [UM0438].pdf
///     Section 1.1, Application Binary Interface, PDF p. 11, printed p. 11:
///     VLE extends the PowerPC ABIs; VLE instructions are big-endian only.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Extension%20Programming%20Interface%20Manual%20%5BUM0438%5D.pdf#page=11
///
/// Applicability:
///   Clang driver on the host for bare-metal triples. The PowerPC EABI
///   path applies to every e200 core through powerpc-unknown-eabi; the
///   MPC5744P (e200z4251n3) is the SRS106 target.
///
/// Errata:
///   NOT_ASSESSED
///
/// Reference Assessment:
///   DUAL_PARTIAL
///   Both pages support a bare-metal PowerPC EABI target: PPCEABI defines
///   the EABI for embedded 32-bit PowerPC, and UM0438 extends the PowerPC
///   ABIs for VLE, big-endian only. Neither covers the 64-bit or
///   little-endian triples this test also accepts (DRD-BAREMETAL-CPP-001).
///
/// Verification:
///   Existing tests: clang/test/Driver/ppc-e200-baremetal.c; clang/test/Driver/baremetal.cpp.
///   This commit ran the comment-only check and did not run llvm-lit.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Configuration management of a Clang driver detail.
///   Review: Independent review not performed.
///
/// Discrepancies: DRD-BAREMETAL-CPP-001 (see
///   plans/double-reference/files/clang__lib__Driver__ToolChains__BareMetal.cpp.md).
static bool isPPCBareMetal(const llvm::Triple &Triple) {
  return Triple.isPPC() && Triple.getOS() == llvm::Triple::UnknownOS &&
         Triple.getEnvironment() == llvm::Triple::EABI;
}

/// Is the triple {ix86,x86_64}-*-none-elf?
///
/// Double Reference: isX86BareMetal.
/// True for ix86/x86_64 with unknown OS and environment name "elf".
///
/// Requirements:
///   N/A - Internal Clang driver detail.
///   SRS106 admits this file; this unit does not implement or verify it.
///
/// References:
///   NXP/Freescale:
///     PPCEABI, PowerPC EABI Version 1.0, 01/10/95 (Freescale
///     Semiconductor; (c) 1995 Motorola; IBM contact also named).
///     e200_references/abi/PowerPC Embedded Application Binary Interface 32-Bit Implementation [PPCEABI].pdf
///     Chapter 1, Introduction and Overview, PDF p. 8, printed p. 1:
///     the EABI is the system interface for embedded 32-bit PowerPC implementations.
///     Closest section; the page does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/abi/PowerPC%20Embedded%20Application%20Binary%20Interface%2032-Bit%20Implementation%20%5BPPCEABI%5D.pdf#page=8
///   STMicroelectronics:
///     UM0438 Rev 1, July 2007, VLE programming interface manual.
///     e200_references/instructions/Variable-Length Encoding Extension Programming Interface Manual [UM0438].pdf
///     Section 1.1, Application Binary Interface, PDF p. 11, printed p. 11:
///     VLE extends the PowerPC ABIs; VLE instructions are big-endian only.
///     Closest section; the page does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Extension%20Programming%20Interface%20Manual%20%5BUM0438%5D.pdf#page=11
///
/// Applicability:
///   Clang driver on the host. Not reached for PowerPC EABI triples; no e200 core.
///
/// Errata:
///   N/A
///
/// Reference Assessment:
///   N/A
///   x86 triple test; neither manufacturer page defines it.
///
/// Verification:
///   Existing tests: clang/test/Driver/baremetal.cpp (x86 RUN lines).
///   This commit ran the comment-only check and did not run llvm-lit.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Configuration management of a Clang driver detail.
///   Review: Independent review not performed.
static bool isX86BareMetal(const llvm::Triple &Triple) {
  return Triple.isX86() && Triple.getOS() == llvm::Triple::UnknownOS &&
         Triple.getEnvironmentName() == "elf";
}

/// Is the triple loongarch{32,64}-*-none-elf?
///
/// Double Reference: isLoongArchBareMetal.
/// True for loongarch32/64 with unknown OS and environment name "elf".
///
/// Requirements:
///   N/A - Internal Clang driver detail.
///   SRS106 admits this file; this unit does not implement or verify it.
///
/// References:
///   NXP/Freescale:
///     PPCEABI, PowerPC EABI Version 1.0, 01/10/95 (Freescale
///     Semiconductor; (c) 1995 Motorola; IBM contact also named).
///     e200_references/abi/PowerPC Embedded Application Binary Interface 32-Bit Implementation [PPCEABI].pdf
///     Chapter 1, Introduction and Overview, PDF p. 8, printed p. 1:
///     the EABI is the system interface for embedded 32-bit PowerPC implementations.
///     Closest section; the page does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/abi/PowerPC%20Embedded%20Application%20Binary%20Interface%2032-Bit%20Implementation%20%5BPPCEABI%5D.pdf#page=8
///   STMicroelectronics:
///     UM0438 Rev 1, July 2007, VLE programming interface manual.
///     e200_references/instructions/Variable-Length Encoding Extension Programming Interface Manual [UM0438].pdf
///     Section 1.1, Application Binary Interface, PDF p. 11, printed p. 11:
///     VLE extends the PowerPC ABIs; VLE instructions are big-endian only.
///     Closest section; the page does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Extension%20Programming%20Interface%20Manual%20%5BUM0438%5D.pdf#page=11
///
/// Applicability:
///   Clang driver on the host. Not reached for PowerPC EABI triples; no e200 core.
///
/// Errata:
///   N/A
///
/// Reference Assessment:
///   N/A
///   LoongArch triple test; neither manufacturer page defines it.
///
/// Verification:
///   Existing tests: clang/test/Driver/baremetal.cpp (LoongArch RUN lines).
///   This commit ran the comment-only check and did not run llvm-lit.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Configuration management of a Clang driver detail.
///   Review: Independent review not performed.
static bool isLoongArchBareMetal(const llvm::Triple &Triple) {
  return Triple.isLoongArch() && Triple.getOS() == llvm::Triple::UnknownOS &&
         Triple.getEnvironmentName() == "elf";
}

/// Is the triple csky-*-none-*?
///
/// Double Reference: isCSKYBareMetal.
/// True for csky with unknown OS, any environment.
///
/// Requirements:
///   N/A - Internal Clang driver detail.
///   SRS106 admits this file; this unit does not implement or verify it.
///
/// References:
///   NXP/Freescale:
///     PPCEABI, PowerPC EABI Version 1.0, 01/10/95 (Freescale
///     Semiconductor; (c) 1995 Motorola; IBM contact also named).
///     e200_references/abi/PowerPC Embedded Application Binary Interface 32-Bit Implementation [PPCEABI].pdf
///     Chapter 1, Introduction and Overview, PDF p. 8, printed p. 1:
///     the EABI is the system interface for embedded 32-bit PowerPC implementations.
///     Closest section; the page does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/abi/PowerPC%20Embedded%20Application%20Binary%20Interface%2032-Bit%20Implementation%20%5BPPCEABI%5D.pdf#page=8
///   STMicroelectronics:
///     UM0438 Rev 1, July 2007, VLE programming interface manual.
///     e200_references/instructions/Variable-Length Encoding Extension Programming Interface Manual [UM0438].pdf
///     Section 1.1, Application Binary Interface, PDF p. 11, printed p. 11:
///     VLE extends the PowerPC ABIs; VLE instructions are big-endian only.
///     Closest section; the page does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Extension%20Programming%20Interface%20Manual%20%5BUM0438%5D.pdf#page=11
///
/// Applicability:
///   Clang driver on the host. Not reached for PowerPC EABI triples; no e200 core.
///
/// Errata:
///   N/A
///
/// Reference Assessment:
///   N/A
///   C-SKY triple test; neither manufacturer page defines it.
///
/// Verification:
///   Existing tests: clang/test/Driver/csky-toolchain.c.
///   This commit ran the comment-only check and did not run llvm-lit.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Configuration management of a Clang driver detail.
///   Review: Independent review not performed.
static bool isCSKYBareMetal(const llvm::Triple &Triple) {
  return Triple.isCSKY() && Triple.getOS() == llvm::Triple::UnknownOS;
}

/// Double Reference: findRISCVMultilibs.
/// Builds the hard-wired RISC-V multilib set from -march/-mabi and selects
/// the matching variant.
///
/// Requirements:
///   N/A - Internal Clang driver detail.
///   SRS106 admits this file; this unit does not implement or verify it.
///
/// References:
///   NXP/Freescale:
///     PPCEABI, PowerPC EABI Version 1.0, 01/10/95 (Freescale
///     Semiconductor; (c) 1995 Motorola; IBM contact also named).
///     e200_references/abi/PowerPC Embedded Application Binary Interface 32-Bit Implementation [PPCEABI].pdf
///     Chapter 2, Software Installation, PDF p. 10, printed p. 3:
///     the EABI requires no media, software format, or layout of files.
///     Closest section; the page does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/abi/PowerPC%20Embedded%20Application%20Binary%20Interface%2032-Bit%20Implementation%20%5BPPCEABI%5D.pdf#page=10
///   STMicroelectronics:
///     UM0438 Rev 1, July 2007, VLE programming interface manual.
///     e200_references/instructions/Variable-Length Encoding Extension Programming Interface Manual [UM0438].pdf
///     Sections 2.1 and 2.2, ELF object files, PDF p. 12, printed p. 12:
///     VLE and Book E code sit in separate ELF sections; other topics follow the e500 ABI.
///     Closest section; the page does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Extension%20Programming%20Interface%20Manual%20%5BUM0438%5D.pdf#page=12
///
/// Applicability:
///   Clang driver on the host. Not reached for PowerPC EABI triples; no e200 core.
///
/// Errata:
///   N/A
///
/// Reference Assessment:
///   N/A
///   RISC-V library-variant selection; neither manufacturer page defines it.
///
/// Verification:
///   Existing tests: clang/test/Driver/riscv32-toolchain.c, riscv64-toolchain.c.
///   This commit ran the comment-only check and did not run llvm-lit.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Configuration management of a Clang driver detail.
///   Review: Independent review not performed.
static bool findRISCVMultilibs(const Driver &D,
                               const llvm::Triple &TargetTriple,
                               const ArgList &Args, DetectedMultilibs &Result) {
  Multilib::flags_list Flags;
  std::string Arch = riscv::getRISCVArch(Args, TargetTriple);
  StringRef Abi = tools::riscv::getRISCVABI(Args, TargetTriple);

  if (TargetTriple.isRISCV64()) {
    MultilibBuilder Imac =
        MultilibBuilder().flag("-march=rv64imac").flag("-mabi=lp64");
    MultilibBuilder Imafdc = MultilibBuilder("/rv64imafdc/lp64d")
                                 .flag("-march=rv64imafdc")
                                 .flag("-mabi=lp64d");

    // Multilib reuse
    bool UseImafdc =
        (Arch == "rv64imafdc") || (Arch == "rv64gc"); // gc => imafdc

    addMultilibFlag((Arch == "rv64imac"), "-march=rv64imac", Flags);
    addMultilibFlag(UseImafdc, "-march=rv64imafdc", Flags);
    addMultilibFlag(Abi == "lp64", "-mabi=lp64", Flags);
    addMultilibFlag(Abi == "lp64d", "-mabi=lp64d", Flags);

    Result.Multilibs =
        MultilibSetBuilder().Either(Imac, Imafdc).makeMultilibSet();
    return Result.Multilibs.select(D, Flags, Result.SelectedMultilibs);
  }
  if (TargetTriple.isRISCV32()) {
    MultilibBuilder Imac =
        MultilibBuilder().flag("-march=rv32imac").flag("-mabi=ilp32");
    MultilibBuilder I = MultilibBuilder("/rv32i/ilp32")
                            .flag("-march=rv32i")
                            .flag("-mabi=ilp32");
    MultilibBuilder Im = MultilibBuilder("/rv32im/ilp32")
                             .flag("-march=rv32im")
                             .flag("-mabi=ilp32");
    MultilibBuilder Iac = MultilibBuilder("/rv32iac/ilp32")
                              .flag("-march=rv32iac")
                              .flag("-mabi=ilp32");
    MultilibBuilder Imafc = MultilibBuilder("/rv32imafc/ilp32f")
                                .flag("-march=rv32imafc")
                                .flag("-mabi=ilp32f");

    // Multilib reuse
    bool UseI = (Arch == "rv32i") || (Arch == "rv32ic");    // ic => i
    bool UseIm = (Arch == "rv32im") || (Arch == "rv32imc"); // imc => im
    bool UseImafc = (Arch == "rv32imafc") || (Arch == "rv32imafdc") ||
                    (Arch == "rv32gc"); // imafdc,gc => imafc

    addMultilibFlag(UseI, "-march=rv32i", Flags);
    addMultilibFlag(UseIm, "-march=rv32im", Flags);
    addMultilibFlag((Arch == "rv32iac"), "-march=rv32iac", Flags);
    addMultilibFlag((Arch == "rv32imac"), "-march=rv32imac", Flags);
    addMultilibFlag(UseImafc, "-march=rv32imafc", Flags);
    addMultilibFlag(Abi == "ilp32", "-mabi=ilp32", Flags);
    addMultilibFlag(Abi == "ilp32f", "-mabi=ilp32f", Flags);

    Result.Multilibs =
        MultilibSetBuilder().Either(I, Im, Iac, Imac, Imafc).makeMultilibSet();
    return Result.Multilibs.select(D, Flags, Result.SelectedMultilibs);
  }
  return false;
}

/// Double Reference: computeClangRuntimesSysRoot.
/// Returns --sysroot if given, else <clang bin>/../lib/clang-runtimes,
/// optionally followed by the target triple.
///
/// Requirements:
///   SRS106 admits this file. This unit takes part in the SRS106 path
///   (toolchain's own linker and runtime); it carries no Implements tag.
///
/// References:
///   NXP/Freescale:
///     PPCEABI, PowerPC EABI Version 1.0, 01/10/95 (Freescale
///     Semiconductor; (c) 1995 Motorola; IBM contact also named).
///     e200_references/abi/PowerPC Embedded Application Binary Interface 32-Bit Implementation [PPCEABI].pdf
///     Chapter 2, Software Installation, PDF p. 10, printed p. 3:
///     the EABI requires no media, software format, or layout of files.
///     Closest section; the page does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/abi/PowerPC%20Embedded%20Application%20Binary%20Interface%2032-Bit%20Implementation%20%5BPPCEABI%5D.pdf#page=10
///   STMicroelectronics:
///     UM0438 Rev 1, July 2007, VLE programming interface manual.
///     e200_references/instructions/Variable-Length Encoding Extension Programming Interface Manual [UM0438].pdf
///     Sections 2.1 and 2.2, ELF object files, PDF p. 12, printed p. 12:
///     VLE and Book E code sit in separate ELF sections; other topics follow the e500 ABI.
///     Closest section; the page does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Extension%20Programming%20Interface%20Manual%20%5BUM0438%5D.pdf#page=12
///
/// Applicability:
///   Clang driver on the host for bare-metal triples. The PowerPC EABI
///   path applies to every e200 core through powerpc-unknown-eabi; the
///   MPC5744P (e200z4251n3) is the SRS106 target.
///
/// Errata:
///   N/A
///
/// Reference Assessment:
///   N/A
///   Install layout of the toolchain's own runtimes. PPCEABI Chapter 2
///   requires no file layout; UM0438 does not address it.
///
/// Verification:
///   Existing tests: clang/test/Driver/ppc-e200-baremetal.c (clang-runtimes/powerpc-unknown-eabi/lib).
///   This commit ran the comment-only check and did not run llvm-lit.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Configuration management of a Clang driver detail.
///   Review: Independent review not performed.
static std::string computeClangRuntimesSysRoot(const Driver &D,
                                               bool IncludeTriple) {
  if (!D.SysRoot.empty())
    return D.SysRoot;

  SmallString<128> SysRootDir(D.Dir);
  llvm::sys::path::append(SysRootDir, "..", "lib", "clang-runtimes");

  if (IncludeTriple)
    llvm::sys::path::append(SysRootDir, D.getTargetTriple());

  return std::string(SysRootDir);
}

// Only consider the GCC toolchain based on the values provided through the
// `--gcc-toolchain` and `--gcc-install-dir` flags. The function below returns
// whether the GCC toolchain was initialized successfully.
///
/// Double Reference: BareMetal::initGCCInstallation.
/// Initializes GCCInstallation only when --gcc-toolchain or
/// --gcc-install-dir is given, and returns whether it is valid.
///
/// Requirements:
///   SRS106 admits this file. This unit takes part in the SRS106 path
///   (toolchain's own linker and runtime); it carries no Implements tag.
///
/// References:
///   NXP/Freescale:
///     PPCEABI, PowerPC EABI Version 1.0, 01/10/95 (Freescale
///     Semiconductor; (c) 1995 Motorola; IBM contact also named).
///     e200_references/abi/PowerPC Embedded Application Binary Interface 32-Bit Implementation [PPCEABI].pdf
///     Chapter 2, Software Installation, PDF p. 10, printed p. 3:
///     the EABI requires no media, software format, or layout of files.
///     Closest section; the page does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/abi/PowerPC%20Embedded%20Application%20Binary%20Interface%2032-Bit%20Implementation%20%5BPPCEABI%5D.pdf#page=10
///   STMicroelectronics:
///     UM0438 Rev 1, July 2007, VLE programming interface manual.
///     e200_references/instructions/Variable-Length Encoding Extension Programming Interface Manual [UM0438].pdf
///     Sections 2.1 and 2.2, ELF object files, PDF p. 12, printed p. 12:
///     VLE and Book E code sit in separate ELF sections; other topics follow the e500 ABI.
///     Closest section; the page does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Extension%20Programming%20Interface%20Manual%20%5BUM0438%5D.pdf#page=12
///
/// Applicability:
///   Clang driver on the host, all bare-metal triples including
///   powerpc-unknown-eabi. No e200 core is selected by this unit.
///
/// Errata:
///   N/A
///
/// Reference Assessment:
///   N/A
///   Use of a GCC installation the user names explicitly. Neither page
///   defines it. Related to DRD-BAREMETAL-CPP-002.
///
/// Verification:
///   Existing tests: clang/test/Driver/riscv32-toolchain.c, riscv64-toolchain.c, csky-toolchain.c (--gcc-toolchain).
///   This commit ran the comment-only check and did not run llvm-lit.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Configuration management of a Clang driver detail.
///   Review: Independent review not performed.
///
/// Discrepancies: DRD-BAREMETAL-CPP-002 (see
///   plans/double-reference/files/clang__lib__Driver__ToolChains__BareMetal.cpp.md).
bool BareMetal::initGCCInstallation(const llvm::Triple &Triple,
                                    const llvm::opt::ArgList &Args) {
  if (Args.getLastArg(options::OPT_gcc_toolchain) ||
      Args.getLastArg(clang::options::OPT_gcc_install_dir_EQ)) {
    GCCInstallation.init(Triple, Args);
    return GCCInstallation.isValid();
  }
  return false;
}

// This logic is adapted from RISCVToolChain.cpp as part of the ongoing effort
// to merge RISCVToolChain into the Baremetal toolchain. It infers the presence
// of a valid GCC toolchain by checking whether the `crt0.o` file exists in the
// `bin/../<target-triple>/lib` directory.
///
/// Double Reference: detectGCCToolchainAdjacent.
/// Returns true if <clang bin>/../<target triple>/lib/crt0.o exists, i.e.
/// a GCC-style tree is installed next to clang. Runs for every
/// bare-metal triple, including powerpc-unknown-eabi.
///
/// Requirements:
///   SRS106 admits this file. This probe looks for another toolchain's
///   files by default, which SRS106 forbids for the MPC5744P
///   (DRD-BAREMETAL-CPP-002). No Implements tag.
///
/// References:
///   NXP/Freescale:
///     PPCEABI, PowerPC EABI Version 1.0, 01/10/95 (Freescale
///     Semiconductor; (c) 1995 Motorola; IBM contact also named).
///     e200_references/abi/PowerPC Embedded Application Binary Interface 32-Bit Implementation [PPCEABI].pdf
///     Chapter 2, Software Installation, PDF p. 10, printed p. 3:
///     the EABI requires no media, software format, or layout of files.
///     Closest section; the page does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/abi/PowerPC%20Embedded%20Application%20Binary%20Interface%2032-Bit%20Implementation%20%5BPPCEABI%5D.pdf#page=10
///   STMicroelectronics:
///     UM0438 Rev 1, July 2007, VLE programming interface manual.
///     e200_references/instructions/Variable-Length Encoding Extension Programming Interface Manual [UM0438].pdf
///     Sections 2.1 and 2.2, ELF object files, PDF p. 12, printed p. 12:
///     VLE and Book E code sit in separate ELF sections; other topics follow the e500 ABI.
///     Closest section; the page does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Extension%20Programming%20Interface%20Manual%20%5BUM0438%5D.pdf#page=12
///
/// Applicability:
///   Clang driver on the host, all bare-metal triples including
///   powerpc-unknown-eabi. No e200 core is selected by this unit.
///
/// Errata:
///   N/A
///
/// Reference Assessment:
///   N/A
///   File-system probe of an install layout; neither page defines it.
///   The open item is against SRS106, not against a manual.
///
/// Verification:
///   Existing tests: None creates an adjacent <triple>/lib/crt0.o for powerpc-unknown-eabi.
///   This commit ran the comment-only check and did not run llvm-lit.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Configuration management of a Clang driver detail.
///   Review: Independent review not performed.
///
/// Discrepancies: DRD-BAREMETAL-CPP-002 (see
///   plans/double-reference/files/clang__lib__Driver__ToolChains__BareMetal.cpp.md).
static bool detectGCCToolchainAdjacent(const Driver &D) {
  SmallString<128> GCCDir;
  llvm::sys::path::append(GCCDir, D.Dir, "..", D.getTargetTriple(),
                          "lib/crt0.o");
  return llvm::sys::fs::exists(GCCDir);
}

// If no sysroot is provided the driver will first attempt to infer it from the
// values of `--gcc-install-dir` or `--gcc-toolchain`, which specify the
// location of a GCC toolchain.
// If neither flag is used, the sysroot defaults to either:
//    - `bin/../<target-triple>`
//    - `bin/../lib/clang-runtimes/<target-triple>`
//
// To use the `clang-runtimes` path, ensure that `../<target-triple>/lib/crt0.o`
// does not exist relative to the driver.
///
/// Double Reference: BareMetal::computeSysRoot.
/// Sysroot order: cached SysRoot, --sysroot, the valid GCC installation,
/// an adjacent <triple> tree if it exists, else clang-runtimes/<triple>.
///
/// Requirements:
///   SRS106 admits this file. This unit takes part in the SRS106 path
///   (toolchain's own linker and runtime); it carries no Implements tag.
///
/// References:
///   NXP/Freescale:
///     PPCEABI, PowerPC EABI Version 1.0, 01/10/95 (Freescale
///     Semiconductor; (c) 1995 Motorola; IBM contact also named).
///     e200_references/abi/PowerPC Embedded Application Binary Interface 32-Bit Implementation [PPCEABI].pdf
///     Chapter 2, Software Installation, PDF p. 10, printed p. 3:
///     the EABI requires no media, software format, or layout of files.
///     Closest section; the page does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/abi/PowerPC%20Embedded%20Application%20Binary%20Interface%2032-Bit%20Implementation%20%5BPPCEABI%5D.pdf#page=10
///   STMicroelectronics:
///     UM0438 Rev 1, July 2007, VLE programming interface manual.
///     e200_references/instructions/Variable-Length Encoding Extension Programming Interface Manual [UM0438].pdf
///     Sections 2.1 and 2.2, ELF object files, PDF p. 12, printed p. 12:
///     VLE and Book E code sit in separate ELF sections; other topics follow the e500 ABI.
///     Closest section; the page does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Extension%20Programming%20Interface%20Manual%20%5BUM0438%5D.pdf#page=12
///
/// Applicability:
///   Clang driver on the host, all bare-metal triples including
///   powerpc-unknown-eabi. No e200 core is selected by this unit.
///
/// Errata:
///   N/A
///
/// Reference Assessment:
///   N/A
///   Install layout; PPCEABI Chapter 2 requires none and UM0438 does not
///   address it. The adjacent-tree step is DRD-BAREMETAL-CPP-002.
///
/// Verification:
///   Existing tests: clang/test/Driver/ppc-e200-baremetal.c; clang/test/Driver/baremetal.cpp.
///   This commit ran the comment-only check and did not run llvm-lit.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Configuration management of a Clang driver detail.
///   Review: Independent review not performed.
///
/// Discrepancies: DRD-BAREMETAL-CPP-002 (see
///   plans/double-reference/files/clang__lib__Driver__ToolChains__BareMetal.cpp.md).
std::string BareMetal::computeSysRoot() const {
  // Use Baremetal::sysroot if it has already been set.
  if (!SysRoot.empty())
    return SysRoot;

  // Use the sysroot specified via the `--sysroot` command-line flag, if
  // provided.
  const Driver &D = getDriver();
  if (!D.SysRoot.empty())
    return D.SysRoot;

  // Attempt to infer sysroot from a valid GCC installation.
  // If no valid GCC installation, check for a GCC toolchain alongside Clang.
  SmallString<128> inferredSysRoot;
  if (IsGCCInstallationValid) {
    llvm::sys::path::append(inferredSysRoot, GCCInstallation.getParentLibPath(),
                            "..", GCCInstallation.getTriple().str());
  } else if (detectGCCToolchainAdjacent(D)) {
    // Use the triple as provided to the driver. Unlike the parsed triple
    // this has not been normalized to always contain every field.
    llvm::sys::path::append(inferredSysRoot, D.Dir, "..", D.getTargetTriple());
  }
  // If a valid sysroot was inferred and exists, use it
  if (!inferredSysRoot.empty() && llvm::sys::fs::exists(inferredSysRoot))
    return std::string(inferredSysRoot);

  // Use the clang-runtimes path.
  return computeClangRuntimesSysRoot(D, /*IncludeTriple*/ true);
}

/// Double Reference: BareMetal::getCompilerRTPath.
/// With a GCC installation or adjacent GCC tree, compiler-rt is looked up
/// in <resource dir>/lib; otherwise the generic ToolChain path is used.
///
/// Requirements:
///   SRS106 admits this file. This unit takes part in the SRS106 path
///   (toolchain's own linker and runtime); it carries no Implements tag.
///
/// References:
///   NXP/Freescale:
///     PPCEABI, PowerPC EABI Version 1.0, 01/10/95 (Freescale
///     Semiconductor; (c) 1995 Motorola; IBM contact also named).
///     e200_references/abi/PowerPC Embedded Application Binary Interface 32-Bit Implementation [PPCEABI].pdf
///     Chapter 6, SVR4 Library Routines, PDF p. 27, printed p. 20:
///     library routines named by the SVR4 ABI keep their SVR4 interface.
///     Closest section; the page does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/abi/PowerPC%20Embedded%20Application%20Binary%20Interface%2032-Bit%20Implementation%20%5BPPCEABI%5D.pdf#page=27
///   STMicroelectronics:
///     UM0438 Rev 1, July 2007, VLE programming interface manual.
///     e200_references/instructions/Variable-Length Encoding Extension Programming Interface Manual [UM0438].pdf
///     Sections 2.1 and 2.2, ELF object files, PDF p. 12, printed p. 12:
///     VLE and Book E code sit in separate ELF sections; other topics follow the e500 ABI.
///     Closest section; the page does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Extension%20Programming%20Interface%20Manual%20%5BUM0438%5D.pdf#page=12
///
/// Applicability:
///   Clang driver on the host, all bare-metal triples including
///   powerpc-unknown-eabi. No e200 core is selected by this unit.
///
/// Errata:
///   N/A
///
/// Reference Assessment:
///   N/A
///   Runtime library location. PPCEABI Chapter 6 names library routines,
///   not where they are installed; UM0438 defers to the e500 ABI.
///
/// Verification:
///   Existing tests: clang/test/Driver/baremetal.cpp.
///   This commit ran the comment-only check and did not run llvm-lit.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Configuration management of a Clang driver detail.
///   Review: Independent review not performed.
///
/// Discrepancies: DRD-BAREMETAL-CPP-002 (see
///   plans/double-reference/files/clang__lib__Driver__ToolChains__BareMetal.cpp.md).
std::string BareMetal::getCompilerRTPath() const {
  const Driver &D = getDriver();
  if (IsGCCInstallationValid || detectGCCToolchainAdjacent(getDriver())) {
    SmallString<128> Path(D.ResourceDir);
    llvm::sys::path::append(Path, "lib");
    return std::string(Path.str());
  }
  return ToolChain::getCompilerRTPath();
}

/// Returns <cpu>/<encoding>/<float ABI> for 32-bit PowerPC when -mcpu names
/// an e200 processor, or nothing for any other processor.
///
/// -mcpu=mpc5744p is looked up as e200z4251n3. The float ABI is the one
/// ppc::getPPCFloatABI chooses: hard unless -msoft-float is given or the
/// processor has no floating-point unit. The encoding is vle when the
/// processor defaults to VLE or -mvle is given, and booke when -mno-vle is
/// given. A processor that has no classic encoding stays vle; one without
/// VLE stays booke. The VLE-only list matches the one in
/// clang/lib/Basic/Targets/PPC.cpp.
// Implements: SRS284
static std::optional<std::string>
getE200RuntimeSubdir(const Driver &D, const llvm::Triple &Triple,
                     const ArgList &Args) {
  if (Triple.getArch() != llvm::Triple::ppc)
    return std::nullopt;
  const Arg *A = Args.getLastArg(options::OPT_mcpu_EQ);
  if (!A)
    return std::nullopt;
  std::string CPU = StringRef(A->getValue()).lower();
  if (CPU == "mpc5744p")
    CPU = "e200z4251n3";
  else
    CPU = A->getValue();
  if (!StringRef(CPU).starts_with("e200"))
    return std::nullopt;

  std::optional<llvm::StringMap<bool>> Defaults =
      llvm::PPC::getPPCDefaultTargetFeatures(Triple, CPU);
  bool HasVLE = Defaults && Defaults->lookup("vle");
  bool ClassicOptional = CPU == "e200z446n3" || CPU == "e200z448n3" ||
                         CPU == "e200z4d";
  bool VLEOnly = llvm::is_contained(
      {"e200z4251n3", "e200z425n3", "e200z4256n3", "e200z0", "e200z0h",
       "e200z4201n3", "e200z7260n3"},
      CPU);
  bool NoVLE = !HasVLE && !ClassicOptional;

  bool UseVLE = HasVLE;
  if (const Arg *V = Args.getLastArg(options::OPT_mvle, options::OPT_mno_vle))
    UseVLE = V->getOption().matches(options::OPT_mvle);
  if (VLEOnly)
    UseVLE = true;
  if (NoVLE)
    UseVLE = false;

  bool Hard = ppc::getPPCFloatABI(D, Triple, Args) != ppc::FloatABI::Soft;
  return CPU + "/" + (UseVLE ? "vle" : "booke") + "/" +
         (Hard ? "hard" : "soft");
}

/// Double Reference: addMultilibsFilePaths.
/// Adds the file paths the multilib set's callback returns for the
/// selected multilib, if they exist under the install path.
///
/// Requirements:
///   N/A - Internal Clang driver detail.
///   SRS106 admits this file; this unit does not implement or verify it.
///
/// References:
///   NXP/Freescale:
///     PPCEABI, PowerPC EABI Version 1.0, 01/10/95 (Freescale
///     Semiconductor; (c) 1995 Motorola; IBM contact also named).
///     e200_references/abi/PowerPC Embedded Application Binary Interface 32-Bit Implementation [PPCEABI].pdf
///     Chapter 2, Software Installation, PDF p. 10, printed p. 3:
///     the EABI requires no media, software format, or layout of files.
///     Closest section; the page does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/abi/PowerPC%20Embedded%20Application%20Binary%20Interface%2032-Bit%20Implementation%20%5BPPCEABI%5D.pdf#page=10
///   STMicroelectronics:
///     UM0438 Rev 1, July 2007, VLE programming interface manual.
///     e200_references/instructions/Variable-Length Encoding Extension Programming Interface Manual [UM0438].pdf
///     Sections 2.1 and 2.2, ELF object files, PDF p. 12, printed p. 12:
///     VLE and Book E code sit in separate ELF sections; other topics follow the e500 ABI.
///     Closest section; the page does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Extension%20Programming%20Interface%20Manual%20%5BUM0438%5D.pdf#page=12
///
/// Applicability:
///   Clang driver on the host, all bare-metal triples including
///   powerpc-unknown-eabi. No e200 core is selected by this unit.
///
/// Errata:
///   N/A
///
/// Reference Assessment:
///   N/A
///   Multilib path plumbing; neither page defines it.
///
/// Verification:
///   Existing tests: clang/test/Driver/riscv32-toolchain.c, csky-toolchain.c (--gcc-toolchain).
///   This commit ran the comment-only check and did not run llvm-lit.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Configuration management of a Clang driver detail.
///   Review: Independent review not performed.
static void addMultilibsFilePaths(const Driver &D, const MultilibSet &Multilibs,
                                  const Multilib &Multilib,
                                  StringRef InstallPath,
                                  ToolChain::path_list &Paths) {
  if (const auto &PathsCallback = Multilibs.filePathsCallback())
    for (const auto &Path : PathsCallback(Multilib))
      addPathIfExists(D, InstallPath + Path, Paths);
}

// GCC mutltilibs will only work for those targets that have their multlib
// structure encoded into GCCInstallation. Of the targets supported by the
// Baremetal toolchain only RISCV and CSKY have GCC multilibs hardcoded in
// GCCInstallation.
///
/// Double Reference: BareMetal::BareMetal (constructor, with its Generic_ELF base initializer).
/// Constructs the toolchain on Generic_ELF. With a valid GCC installation
/// it warns unless RISC-V/C-SKY, takes GCC multilibs and adds GCC file
/// and program paths. Otherwise it puts the clang bin directory on the
/// program path, finds multilibs, and adds <sysroot>/<multilib>/lib to
/// the file and library paths. Inventory unit 14 (Generic_ELF, the base
/// initializer on the next line) is covered by this header.
///
/// Requirements:
///   SRS106 admits this file. This unit takes part in the SRS106 path
///   (toolchain's own linker and runtime); it carries no Implements tag.
///
/// References:
///   NXP/Freescale:
///     PPCEABI, PowerPC EABI Version 1.0, 01/10/95 (Freescale
///     Semiconductor; (c) 1995 Motorola; IBM contact also named).
///     e200_references/abi/PowerPC Embedded Application Binary Interface 32-Bit Implementation [PPCEABI].pdf
///     Chapter 2, Software Installation, PDF p. 10, printed p. 3:
///     the EABI requires no media, software format, or layout of files.
///     Closest section; the page does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/abi/PowerPC%20Embedded%20Application%20Binary%20Interface%2032-Bit%20Implementation%20%5BPPCEABI%5D.pdf#page=10
///   STMicroelectronics:
///     UM0438 Rev 1, July 2007, VLE programming interface manual.
///     e200_references/instructions/Variable-Length Encoding Extension Programming Interface Manual [UM0438].pdf
///     Sections 2.1 and 2.2, ELF object files, PDF p. 12, printed p. 12:
///     VLE and Book E code sit in separate ELF sections; other topics follow the e500 ABI.
///     Closest section; the page does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Extension%20Programming%20Interface%20Manual%20%5BUM0438%5D.pdf#page=12
///
/// Applicability:
///   Clang driver on the host for bare-metal triples. The PowerPC EABI
///   path applies to every e200 core through powerpc-unknown-eabi; the
///   MPC5744P (e200z4251n3) is the SRS106 target.
///
/// Errata:
///   N/A
///
/// Reference Assessment:
///   N/A
///   Search-path set-up; PPCEABI Chapter 2 requires no layout and UM0438
///   does not address it. GCC paths relate to DRD-BAREMETAL-CPP-002.
///
/// Verification:
///   Existing tests: clang/test/Driver/ppc-e200-baremetal.c; clang/test/Driver/baremetal.cpp.
///   This commit ran the comment-only check and did not run llvm-lit.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Configuration management of a Clang driver detail.
///   Review: Independent review not performed.
///
/// Discrepancies: DRD-BAREMETAL-CPP-002 (see
///   plans/double-reference/files/clang__lib__Driver__ToolChains__BareMetal.cpp.md).
BareMetal::BareMetal(const Driver &D, const llvm::Triple &Triple,
                     const ArgList &Args)
    : Generic_ELF(D, Triple, Args) {
  IsGCCInstallationValid = initGCCInstallation(Triple, Args);
  std::string ComputedSysRoot = computeSysRoot();
  if (IsGCCInstallationValid) {
    if (!isRISCVBareMetal(Triple) && !isCSKYBareMetal(Triple))
      D.Diag(clang::diag::warn_drv_multilib_not_available_for_target);

    Multilibs = GCCInstallation.getMultilibs();
    SelectedMultilibs.assign({GCCInstallation.getMultilib()});

    path_list &Paths = getFilePaths();
    // Add toolchain/multilib specific file paths. Multilib layouts that do
    // not provide their own file paths (e.g. CSKY) use the OS suffix of the
    // selected multilib instead.
    std::string MultilibSuffix;
    if (Multilibs.filePathsCallback())
      addMultilibsFilePaths(D, Multilibs, SelectedMultilibs.back(),
                            GCCInstallation.getInstallPath(), Paths);
    else
      MultilibSuffix = SelectedMultilibs.back().osSuffix();
    // Adding filepath for locating crt{begin,end}.o files.
    Paths.push_back(GCCInstallation.getInstallPath().str() + MultilibSuffix);
    // Adding filepath for locating crt0.o file.
    Paths.push_back(ComputedSysRoot + "/lib" + MultilibSuffix);

    ToolChain::path_list &PPaths = getProgramPaths();
    // Multilib cross-compiler GCC installations put ld in a triple-prefixed
    // directory off of the parent of the GCC installation.
    PPaths.push_back(Twine(GCCInstallation.getParentLibPath() + "/../" +
                           GCCInstallation.getTriple().str() + "/bin")
                         .str());
    PPaths.push_back((GCCInstallation.getParentLibPath() + "/../bin").str());
  } else {
    getProgramPaths().push_back(getDriver().Dir);
    // An e200 processor has its runtime libraries one directory deeper than
    // the target's runtime directory, so search that directory first.
    if (std::optional<std::string> Sub =
            getE200RuntimeSubdir(D, Triple, Args))
      if (std::optional<std::string> RuntimeDir = getRuntimePath()) {
        SmallString<128> Dir(*RuntimeDir);
        llvm::sys::path::append(Dir, *Sub);
        getLibraryPaths().insert(getLibraryPaths().begin(), std::string(Dir));
      }
    findMultilibs(D, Triple, Args);
    const SmallString<128> SysRootDir(computeSysRoot());
    if (!SysRootDir.empty()) {
      for (const Multilib &M : getOrderedMultilibs()) {
        SmallString<128> Dir(SysRootDir);
        llvm::sys::path::append(Dir, M.osSuffix(), "lib");
        getFilePaths().push_back(std::string(Dir));
        getLibraryPaths().push_back(std::string(Dir));
      }
    }
  }
}

/// Double Reference: BareMetal::findMultilibs.
/// Loads multilib.yaml from clang-runtimes first (and then uses that
/// directory as sysroot); else the RISC-V hard-wired set when no adjacent
/// GCC tree exists.
///
/// Requirements:
///   SRS106 admits this file. This unit takes part in the SRS106 path
///   (toolchain's own linker and runtime); it carries no Implements tag.
///
/// References:
///   NXP/Freescale:
///     PPCEABI, PowerPC EABI Version 1.0, 01/10/95 (Freescale
///     Semiconductor; (c) 1995 Motorola; IBM contact also named).
///     e200_references/abi/PowerPC Embedded Application Binary Interface 32-Bit Implementation [PPCEABI].pdf
///     Chapter 2, Software Installation, PDF p. 10, printed p. 3:
///     the EABI requires no media, software format, or layout of files.
///     Closest section; the page does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/abi/PowerPC%20Embedded%20Application%20Binary%20Interface%2032-Bit%20Implementation%20%5BPPCEABI%5D.pdf#page=10
///   STMicroelectronics:
///     UM0438 Rev 1, July 2007, VLE programming interface manual.
///     e200_references/instructions/Variable-Length Encoding Extension Programming Interface Manual [UM0438].pdf
///     Sections 2.1 and 2.2, ELF object files, PDF p. 12, printed p. 12:
///     VLE and Book E code sit in separate ELF sections; other topics follow the e500 ABI.
///     Closest section; the page does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Extension%20Programming%20Interface%20Manual%20%5BUM0438%5D.pdf#page=12
///
/// Applicability:
///   Clang driver on the host for bare-metal triples. The PowerPC EABI
///   path applies to every e200 core through powerpc-unknown-eabi; the
///   MPC5744P (e200z4251n3) is the SRS106 target.
///
/// Errata:
///   N/A
///
/// Reference Assessment:
///   N/A
///   Library-variant selection; neither page defines it.
///
/// Verification:
///   Existing tests: clang/test/Driver/baremetal-multilib-ppc-e200.yaml; baremetal-multilib.yaml.
///   This commit ran the comment-only check and did not run llvm-lit.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Configuration management of a Clang driver detail.
///   Review: Independent review not performed.
void BareMetal::findMultilibs(const Driver &D, const llvm::Triple &Triple,
                              const ArgList &Args) {
  // Look for a multilib.yaml before trying target-specific hardwired logic.
  std::string FallbackDir =
      computeClangRuntimesSysRoot(D, /*IncludeTriple=*/false);
  if (loadMultilibsFromYAML(Args, D, FallbackDir)) {
    SysRoot = FallbackDir;
  } else if (isRISCVBareMetal(Triple) && !detectGCCToolchainAdjacent(D)) {
    DetectedMultilibs Result;
    if (findRISCVMultilibs(D, Triple, Args, Result)) {
      SelectedMultilibs = Result.SelectedMultilibs;
      Multilibs = Result.Multilibs;
    }
  }
}

/// Double Reference: BareMetal::handlesTarget.
/// True if any bare-metal triple test matches, including isPPCBareMetal.
/// The Driver uses it to pick this toolchain.
///
/// Requirements:
///   SRS106 admits this file. This unit takes part in the SRS106 path
///   (toolchain's own linker and runtime); it carries no Implements tag.
///
/// References:
///   NXP/Freescale:
///     PPCEABI, PowerPC EABI Version 1.0, 01/10/95 (Freescale
///     Semiconductor; (c) 1995 Motorola; IBM contact also named).
///     e200_references/abi/PowerPC Embedded Application Binary Interface 32-Bit Implementation [PPCEABI].pdf
///     Chapter 1, Introduction and Overview, PDF p. 8, printed p. 1:
///     the EABI is the system interface for embedded 32-bit PowerPC implementations.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/abi/PowerPC%20Embedded%20Application%20Binary%20Interface%2032-Bit%20Implementation%20%5BPPCEABI%5D.pdf#page=8
///   STMicroelectronics:
///     UM0438 Rev 1, July 2007, VLE programming interface manual.
///     e200_references/instructions/Variable-Length Encoding Extension Programming Interface Manual [UM0438].pdf
///     Section 1.1, Application Binary Interface, PDF p. 11, printed p. 11:
///     VLE extends the PowerPC ABIs; VLE instructions are big-endian only.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Extension%20Programming%20Interface%20Manual%20%5BUM0438%5D.pdf#page=11
///
/// Applicability:
///   Clang driver on the host for bare-metal triples. The PowerPC EABI
///   path applies to every e200 core through powerpc-unknown-eabi; the
///   MPC5744P (e200z4251n3) is the SRS106 target.
///
/// Errata:
///   NOT_ASSESSED
///
/// Reference Assessment:
///   IMPLEMENTATION_DERIVED
///   Routing powerpc-*-none-eabi here follows from the EABI being an
///   embedded, bare-metal interface (PPCEABI Ch. 1; UM0438 1.1). The
///   dispatch itself is LLVM's. Triple set: DRD-BAREMETAL-CPP-001.
///
/// Verification:
///   Existing tests: clang/test/Driver/ppc-e200-baremetal.c; clang/test/Driver/baremetal.cpp.
///   This commit ran the comment-only check and did not run llvm-lit.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Configuration management of a Clang driver detail.
///   Review: Independent review not performed.
///
/// Discrepancies: DRD-BAREMETAL-CPP-001 (see
///   plans/double-reference/files/clang__lib__Driver__ToolChains__BareMetal.cpp.md).
bool BareMetal::handlesTarget(const llvm::Triple &Triple) {
  return arm::isARMEABIBareMetal(Triple) ||
         aarch64::isAArch64BareMetal(Triple) || isRISCVBareMetal(Triple) ||
         isPPCBareMetal(Triple) || isX86BareMetal(Triple) ||
         isLoongArchBareMetal(Triple) || isCSKYBareMetal(Triple);
}

/// Double Reference: BareMetal::buildLinker.
/// Creates the baremetal::Linker tool.
///
/// Requirements:
///   SRS106 admits this file. This unit takes part in the SRS106 path
///   (toolchain's own linker and runtime); it carries no Implements tag.
///
/// References:
///   NXP/Freescale:
///     PPCEABI, PowerPC EABI Version 1.0, 01/10/95 (Freescale
///     Semiconductor; (c) 1995 Motorola; IBM contact also named).
///     e200_references/abi/PowerPC Embedded Application Binary Interface 32-Bit Implementation [PPCEABI].pdf
///     Chapter 4, Object File Processing, PDF p. 17, printed p. 10:
///     an EABI static linker accepts EABI and SVR4 relocatable objects and produces EABI objects.
///     Closest section; the page does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/abi/PowerPC%20Embedded%20Application%20Binary%20Interface%2032-Bit%20Implementation%20%5BPPCEABI%5D.pdf#page=17
///   STMicroelectronics:
///     UM0438 Rev 1, July 2007, VLE programming interface manual.
///     e200_references/instructions/Variable-Length Encoding Extension Programming Interface Manual [UM0438].pdf
///     Section 2.2.2, VLE identification, PDF p. 15, printed p. 15:
///     the linker keeps SHF_PPC_VLE sections in separate output sections.
///     Closest section; the page does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Extension%20Programming%20Interface%20Manual%20%5BUM0438%5D.pdf#page=15
///
/// Applicability:
///   Clang driver on the host, all bare-metal triples including
///   powerpc-unknown-eabi. No e200 core is selected by this unit.
///
/// Errata:
///   N/A
///
/// Reference Assessment:
///   N/A
///   Tool object factory; neither page defines it.
///
/// Verification:
///   Existing tests: clang/test/Driver/ppc-e200-baremetal.c.
///   This commit ran the comment-only check and did not run llvm-lit.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Configuration management of a Clang driver detail.
///   Review: Independent review not performed.
Tool *BareMetal::buildLinker() const {
  return new tools::baremetal::Linker(*this);
}

/// Double Reference: BareMetal::buildStaticLibTool.
/// Creates the baremetal::StaticLibTool (archiver) tool.
///
/// Requirements:
///   N/A - Internal Clang driver detail.
///   SRS106 admits this file; this unit does not implement or verify it.
///
/// References:
///   NXP/Freescale:
///     PPCEABI, PowerPC EABI Version 1.0, 01/10/95 (Freescale
///     Semiconductor; (c) 1995 Motorola; IBM contact also named).
///     e200_references/abi/PowerPC Embedded Application Binary Interface 32-Bit Implementation [PPCEABI].pdf
///     Chapter 4, Object File Processing, PDF p. 17, printed p. 10:
///     an EABI static linker accepts EABI and SVR4 relocatable objects and produces EABI objects.
///     Closest section; the page does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/abi/PowerPC%20Embedded%20Application%20Binary%20Interface%2032-Bit%20Implementation%20%5BPPCEABI%5D.pdf#page=17
///   STMicroelectronics:
///     UM0438 Rev 1, July 2007, VLE programming interface manual.
///     e200_references/instructions/Variable-Length Encoding Extension Programming Interface Manual [UM0438].pdf
///     Sections 2.1 and 2.2, ELF object files, PDF p. 12, printed p. 12:
///     VLE and Book E code sit in separate ELF sections; other topics follow the e500 ABI.
///     Closest section; the page does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Extension%20Programming%20Interface%20Manual%20%5BUM0438%5D.pdf#page=12
///
/// Applicability:
///   Clang driver on the host, all bare-metal triples including
///   powerpc-unknown-eabi. No e200 core is selected by this unit.
///
/// Errata:
///   N/A
///
/// Reference Assessment:
///   N/A
///   Archiver factory; neither page defines archives.
///
/// Verification:
///   Existing tests: clang/test/Driver/baremetal.cpp (--emit-static-lib RUN lines).
///   This commit ran the comment-only check and did not run llvm-lit.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Configuration management of a Clang driver detail.
///   Review: Independent review not performed.
Tool *BareMetal::buildStaticLibTool() const {
  return new tools::baremetal::StaticLibTool(*this);
}

/// Double Reference: BareMetal::GetDefaultCXXStdlibType.
/// libstdc++ for RISC-V/C-SKY with a valid GCC installation; libc++
/// otherwise, so libc++ for powerpc-unknown-eabi.
///
/// Requirements:
///   SRS106 admits this file. This unit takes part in the SRS106 path
///   (toolchain's own linker and runtime); it carries no Implements tag.
///
/// References:
///   NXP/Freescale:
///     PPCEABI, PowerPC EABI Version 1.0, 01/10/95 (Freescale
///     Semiconductor; (c) 1995 Motorola; IBM contact also named).
///     e200_references/abi/PowerPC Embedded Application Binary Interface 32-Bit Implementation [PPCEABI].pdf
///     Chapter 6, SVR4 Library Routines, PDF p. 27, printed p. 20:
///     library routines named by the SVR4 ABI keep their SVR4 interface.
///     Closest section; the page does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/abi/PowerPC%20Embedded%20Application%20Binary%20Interface%2032-Bit%20Implementation%20%5BPPCEABI%5D.pdf#page=27
///   STMicroelectronics:
///     UM0438 Rev 1, July 2007, VLE programming interface manual.
///     e200_references/instructions/Variable-Length Encoding Extension Programming Interface Manual [UM0438].pdf
///     Sections 2.1 and 2.2, ELF object files, PDF p. 12, printed p. 12:
///     VLE and Book E code sit in separate ELF sections; other topics follow the e500 ABI.
///     Closest section; the page does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Extension%20Programming%20Interface%20Manual%20%5BUM0438%5D.pdf#page=12
///
/// Applicability:
///   Clang driver on the host, all bare-metal triples including
///   powerpc-unknown-eabi. No e200 core is selected by this unit.
///
/// Errata:
///   N/A
///
/// Reference Assessment:
///   N/A
///   C++ library choice; PPCEABI Ch. 6 and UM0438 do not define it.
///
/// Verification:
///   Existing tests: clang/test/Driver/baremetal.cpp.
///   This commit ran the comment-only check and did not run llvm-lit.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Configuration management of a Clang driver detail.
///   Review: Independent review not performed.
ToolChain::CXXStdlibType BareMetal::GetDefaultCXXStdlibType() const {
  if ((getTriple().isRISCV() || getTriple().isCSKY()) && IsGCCInstallationValid)
    return ToolChain::CST_Libstdcxx;
  return ToolChain::CST_Libcxx;
}

// The PowerPC EABI targets link with lld, which handles the embedded PowerPC
// and VLE relocations and sections, so that no GNU toolchain is needed. Like
// the other bare-metal targets they use compiler-rt.
///
/// Double Reference: BareMetal::getDefaultLinker.
/// Returns "ld.lld" for PowerPC EABI triples, else the Generic_ELF default.
///
/// Requirements:
///   SRS106 (existing Implements: SRS106 tag on this definition).
///
/// References:
///   NXP/Freescale:
///     PPCEABI, PowerPC EABI Version 1.0, 01/10/95 (Freescale
///     Semiconductor; (c) 1995 Motorola; IBM contact also named).
///     e200_references/abi/PowerPC Embedded Application Binary Interface 32-Bit Implementation [PPCEABI].pdf
///     Chapter 4, Object File Processing, PDF p. 17, printed p. 10:
///     an EABI static linker accepts EABI and SVR4 relocatable objects and produces EABI objects.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/abi/PowerPC%20Embedded%20Application%20Binary%20Interface%2032-Bit%20Implementation%20%5BPPCEABI%5D.pdf#page=17
///   STMicroelectronics:
///     UM0438 Rev 1, July 2007, VLE programming interface manual.
///     e200_references/instructions/Variable-Length Encoding Extension Programming Interface Manual [UM0438].pdf
///     Section 2.2.2, VLE identification, PDF p. 15, printed p. 15:
///     the linker keeps SHF_PPC_VLE sections in separate output sections.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Extension%20Programming%20Interface%20Manual%20%5BUM0438%5D.pdf#page=15
///
/// Applicability:
///   Clang driver on the host for bare-metal triples. The PowerPC EABI
///   path applies to every e200 core through powerpc-unknown-eabi; the
///   MPC5744P (e200z4251n3) is the SRS106 target.
///
/// Errata:
///   NOT_ASSESSED
///
/// Reference Assessment:
///   IMPLEMENTATION_DERIVED
///   The default must be a static linker that accepts EABI objects
///   (PPCEABI Ch. 4) and keeps VLE sections in their own output sections
///   (UM0438 2.2.2). Choosing ld.lld is LLVM's; that lld meets both is
///   not verified here (lld/ELF/Arch/PPC.cpp).
///
/// Verification:
///   Existing tests: clang/test/Driver/ppc-e200-baremetal.c (Verifies: SRS106).
///   This commit ran the comment-only check and did not run llvm-lit.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Configuration management of a Clang driver detail.
///   Review: Independent review not performed.
// [Req: SRS106]

// Returns the default linker for the e200 code generator.
// [Req: SRS106]
const char *BareMetal::getDefaultLinker() const {
  if (isPPCBareMetal(getTriple()))
    return "ld.lld";
  return Generic_ELF::getDefaultLinker();
}

/// Double Reference: BareMetal::GetDefaultRuntimeLibType.
/// libgcc for RISC-V/C-SKY with a valid GCC installation; compiler-rt
/// otherwise, so compiler-rt for powerpc-unknown-eabi.
///
/// Requirements:
///   SRS106 admits this file. This unit takes part in the SRS106 path
///   (toolchain's own linker and runtime); it carries no Implements tag.
///
/// References:
///   NXP/Freescale:
///     PPCEABI, PowerPC EABI Version 1.0, 01/10/95 (Freescale
///     Semiconductor; (c) 1995 Motorola; IBM contact also named).
///     e200_references/abi/PowerPC Embedded Application Binary Interface 32-Bit Implementation [PPCEABI].pdf
///     Chapter 6, SVR4 Library Routines, PDF p. 27, printed p. 20:
///     library routines named by the SVR4 ABI keep their SVR4 interface.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/abi/PowerPC%20Embedded%20Application%20Binary%20Interface%2032-Bit%20Implementation%20%5BPPCEABI%5D.pdf#page=27
///   STMicroelectronics:
///     UM0438 Rev 1, July 2007, VLE programming interface manual.
///     e200_references/instructions/Variable-Length Encoding Extension Programming Interface Manual [UM0438].pdf
///     Sections 2.1 and 2.2, ELF object files, PDF p. 12, printed p. 12:
///     VLE and Book E code sit in separate ELF sections; other topics follow the e500 ABI.
///     Closest section; the page does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Extension%20Programming%20Interface%20Manual%20%5BUM0438%5D.pdf#page=12
///
/// Applicability:
///   Clang driver on the host for bare-metal triples. The PowerPC EABI
///   path applies to every e200 core through powerpc-unknown-eabi; the
///   MPC5744P (e200z4251n3) is the SRS106 target.
///
/// Errata:
///   NOT_ASSESSED
///
/// Reference Assessment:
///   IMPLEMENTATION_DERIVED
///   PPCEABI Ch. 6 states what library routines must provide; the choice
///   of compiler-rt to provide them is LLVM's. UM0438 does not define
///   libraries. That compiler-rt provides the Ch. 6 routines is not
///   verified here.
///
/// Verification:
///   Existing tests: clang/test/Driver/ppc-e200-baremetal.c.
///   This commit ran the comment-only check and did not run llvm-lit.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Configuration management of a Clang driver detail.
///   Review: Independent review not performed.
ToolChain::RuntimeLibType BareMetal::GetDefaultRuntimeLibType() const {
  if ((getTriple().isRISCV() || getTriple().isCSKY()) && IsGCCInstallationValid)
    return ToolChain::RLT_Libgcc;
  return ToolChain::RLT_CompilerRT;
}

/// Double Reference: BareMetal::GetUnwindLibType.
/// No unwind library for RISC-V/C-SKY; the generic ToolChain choice
/// otherwise (PowerPC EABI included).
///
/// Requirements:
///   N/A - Internal Clang driver detail.
///   SRS106 admits this file; this unit does not implement or verify it.
///
/// References:
///   NXP/Freescale:
///     PPCEABI, PowerPC EABI Version 1.0, 01/10/95 (Freescale
///     Semiconductor; (c) 1995 Motorola; IBM contact also named).
///     e200_references/abi/PowerPC Embedded Application Binary Interface 32-Bit Implementation [PPCEABI].pdf
///     Chapter 6, SVR4 Library Routines, PDF p. 27, printed p. 20:
///     library routines named by the SVR4 ABI keep their SVR4 interface.
///     Closest section; the page does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/abi/PowerPC%20Embedded%20Application%20Binary%20Interface%2032-Bit%20Implementation%20%5BPPCEABI%5D.pdf#page=27
///   STMicroelectronics:
///     UM0438 Rev 1, July 2007, VLE programming interface manual.
///     e200_references/instructions/Variable-Length Encoding Extension Programming Interface Manual [UM0438].pdf
///     Sections 2.1 and 2.2, ELF object files, PDF p. 12, printed p. 12:
///     VLE and Book E code sit in separate ELF sections; other topics follow the e500 ABI.
///     Closest section; the page does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Extension%20Programming%20Interface%20Manual%20%5BUM0438%5D.pdf#page=12
///
/// Applicability:
///   Clang driver on the host, all bare-metal triples including
///   powerpc-unknown-eabi. No e200 core is selected by this unit.
///
/// Errata:
///   N/A
///
/// Reference Assessment:
///   N/A
///   Unwinder choice; neither page defines it.
///
/// Verification:
///   Existing tests: clang/test/Driver/baremetal.cpp.
///   This commit ran the comment-only check and did not run llvm-lit.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Configuration management of a Clang driver detail.
///   Review: Independent review not performed.
// TODO: Add a validity check for GCCInstallation.
//       If valid, use `UNW_Libgcc`; otherwise, use `UNW_None`.
ToolChain::UnwindLibType
BareMetal::GetUnwindLibType(const llvm::opt::ArgList &Args) const {
  if (getTriple().isRISCV() || getTriple().isCSKY())
    return ToolChain::UNW_None;

  return ToolChain::GetUnwindLibType(Args);
}

/// Double Reference: BareMetal::AddClangSystemIncludeArgs.
/// Adds the clang resource include directory, the stdlib include path,
/// <sysroot>/<multilib>/include (C-SKY: include and sys-include) and
/// <sysroot>/<triple>/include if it exists, honouring -nostdinc,
/// -nobuiltininc and -nostdlibinc.
///
/// Requirements:
///   N/A - Internal Clang driver detail.
///   SRS106 admits this file; this unit does not implement or verify it.
///
/// References:
///   NXP/Freescale:
///     PPCEABI, PowerPC EABI Version 1.0, 01/10/95 (Freescale
///     Semiconductor; (c) 1995 Motorola; IBM contact also named).
///     e200_references/abi/PowerPC Embedded Application Binary Interface 32-Bit Implementation [PPCEABI].pdf
///     Chapter 2, Software Installation, PDF p. 10, printed p. 3:
///     the EABI requires no media, software format, or layout of files.
///     Closest section; the page does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/abi/PowerPC%20Embedded%20Application%20Binary%20Interface%2032-Bit%20Implementation%20%5BPPCEABI%5D.pdf#page=10
///   STMicroelectronics:
///     UM0438 Rev 1, July 2007, VLE programming interface manual.
///     e200_references/instructions/Variable-Length Encoding Extension Programming Interface Manual [UM0438].pdf
///     Sections 2.1 and 2.2, ELF object files, PDF p. 12, printed p. 12:
///     VLE and Book E code sit in separate ELF sections; other topics follow the e500 ABI.
///     Closest section; the page does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Extension%20Programming%20Interface%20Manual%20%5BUM0438%5D.pdf#page=12
///
/// Applicability:
///   Clang driver on the host, all bare-metal triples including
///   powerpc-unknown-eabi. No e200 core is selected by this unit.
///
/// Errata:
///   N/A
///
/// Reference Assessment:
///   N/A
///   Header search order; neither page defines it.
///
/// Verification:
///   Existing tests: clang/test/Driver/baremetal.cpp.
///   This commit ran the comment-only check and did not run llvm-lit.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Configuration management of a Clang driver detail.
///   Review: Independent review not performed.
void BareMetal::AddClangSystemIncludeArgs(const ArgList &DriverArgs,
                                          ArgStringList &CC1Args) const {
  if (DriverArgs.hasArg(options::OPT_nostdinc))
    return;

  if (!DriverArgs.hasArg(options::OPT_nobuiltininc)) {
    // The builtin include directory does not include any multilib path, as the
    // builtin include files come from clang's build, not a runtimes build.
    SmallString<128> Dir(getDriver().ResourceDir);
    llvm::sys::path::append(Dir, "include");
    addSystemInclude(DriverArgs, CC1Args, Dir.str());
  }

  if (DriverArgs.hasArg(options::OPT_nostdlibinc))
    return;

  const Driver &D = getDriver();

  if (std::optional<std::string> Path = getStdlibIncludePath())
    addSystemInclude(DriverArgs, CC1Args, *Path);

  const SmallString<128> SysRootDir(computeSysRoot());
  if (!SysRootDir.empty()) {
    if (getTriple().isCSKY()) {
      // CSKY GCC toolchains share their headers between multilibs and keep
      // fixed headers in sys-include.
      SmallString<128> Dir(SysRootDir);
      llvm::sys::path::append(Dir, "include");
      addSystemInclude(DriverArgs, CC1Args, Dir.str());
      SmallString<128> SysDir(SysRootDir);
      llvm::sys::path::append(SysDir, "sys-include");
      addSystemInclude(DriverArgs, CC1Args, SysDir.str());
    } else {
      for (const Multilib &M : getOrderedMultilibs()) {
        SmallString<128> Dir(SysRootDir);
        llvm::sys::path::append(Dir, M.includeSuffix());
        llvm::sys::path::append(Dir, "include");
        addSystemInclude(DriverArgs, CC1Args, Dir.str());
      }
    }
    SmallString<128> Dir(SysRootDir);
    llvm::sys::path::append(Dir, getTripleString());
    if (D.getVFS().exists(Dir)) {
      llvm::sys::path::append(Dir, "include");
      addSystemInclude(DriverArgs, CC1Args, Dir.str());
    }
  }
}

/// Double Reference: BareMetal::addClangTargetOptions.
/// Adds -nostdsysteminc to every cc1 job, so the host's /usr/include is
/// never searched.
///
/// Requirements:
///   SRS106 admits this file. This unit takes part in the SRS106 path
///   (toolchain's own linker and runtime); it carries no Implements tag.
///
/// References:
///   NXP/Freescale:
///     PPCEABI, PowerPC EABI Version 1.0, 01/10/95 (Freescale
///     Semiconductor; (c) 1995 Motorola; IBM contact also named).
///     e200_references/abi/PowerPC Embedded Application Binary Interface 32-Bit Implementation [PPCEABI].pdf
///     Chapter 2, Software Installation, PDF p. 10, printed p. 3:
///     the EABI requires no media, software format, or layout of files.
///     Closest section; the page does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/abi/PowerPC%20Embedded%20Application%20Binary%20Interface%2032-Bit%20Implementation%20%5BPPCEABI%5D.pdf#page=10
///   STMicroelectronics:
///     UM0438 Rev 1, July 2007, VLE programming interface manual.
///     e200_references/instructions/Variable-Length Encoding Extension Programming Interface Manual [UM0438].pdf
///     Sections 2.1 and 2.2, ELF object files, PDF p. 12, printed p. 12:
///     VLE and Book E code sit in separate ELF sections; other topics follow the e500 ABI.
///     Closest section; the page does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Extension%20Programming%20Interface%20Manual%20%5BUM0438%5D.pdf#page=12
///
/// Applicability:
///   Clang driver on the host, all bare-metal triples including
///   powerpc-unknown-eabi. No e200 core is selected by this unit.
///
/// Errata:
///   N/A
///
/// Reference Assessment:
///   N/A
///   Host header isolation; neither page defines it.
///
/// Verification:
///   Existing tests: clang/test/Driver/baremetal.cpp.
///   This commit ran the comment-only check and did not run llvm-lit.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Configuration management of a Clang driver detail.
///   Review: Independent review not performed.
void BareMetal::addClangTargetOptions(const ArgList &DriverArgs,
                                      ArgStringList &CC1Args, BoundArch BA,
                                      Action::OffloadKind) const {
  CC1Args.push_back("-nostdsysteminc");
}

/// Double Reference: BareMetal::addLibStdCxxIncludePaths.
/// With a valid GCC installation, adds the libstdc++ include directories
/// under <sysroot>/include/c++/<GCC version>.
///
/// Requirements:
///   N/A - Internal Clang driver detail.
///   SRS106 admits this file; this unit does not implement or verify it.
///
/// References:
///   NXP/Freescale:
///     PPCEABI, PowerPC EABI Version 1.0, 01/10/95 (Freescale
///     Semiconductor; (c) 1995 Motorola; IBM contact also named).
///     e200_references/abi/PowerPC Embedded Application Binary Interface 32-Bit Implementation [PPCEABI].pdf
///     Chapter 2, Software Installation, PDF p. 10, printed p. 3:
///     the EABI requires no media, software format, or layout of files.
///     Closest section; the page does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/abi/PowerPC%20Embedded%20Application%20Binary%20Interface%2032-Bit%20Implementation%20%5BPPCEABI%5D.pdf#page=10
///   STMicroelectronics:
///     UM0438 Rev 1, July 2007, VLE programming interface manual.
///     e200_references/instructions/Variable-Length Encoding Extension Programming Interface Manual [UM0438].pdf
///     Sections 2.1 and 2.2, ELF object files, PDF p. 12, printed p. 12:
///     VLE and Book E code sit in separate ELF sections; other topics follow the e500 ABI.
///     Closest section; the page does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Extension%20Programming%20Interface%20Manual%20%5BUM0438%5D.pdf#page=12
///
/// Applicability:
///   Clang driver on the host, all bare-metal triples including
///   powerpc-unknown-eabi. No e200 core is selected by this unit.
///
/// Errata:
///   N/A
///
/// Reference Assessment:
///   N/A
///   GCC header layout; neither page defines it.
///
/// Verification:
///   Existing tests: clang/test/Driver/riscv32-toolchain.c, csky-toolchain.c (--gcc-toolchain).
///   This commit ran the comment-only check and did not run llvm-lit.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Configuration management of a Clang driver detail.
///   Review: Independent review not performed.
void BareMetal::addLibStdCxxIncludePaths(
    const llvm::opt::ArgList &DriverArgs,
    llvm::opt::ArgStringList &CC1Args) const {
  if (!IsGCCInstallationValid)
    return;
  const GCCVersion &Version = GCCInstallation.getVersion();
  StringRef TripleStr = GCCInstallation.getTriple().str();
  const Multilib &Multilib = GCCInstallation.getMultilib();
  addLibStdCXXIncludePaths(computeSysRoot() + "/include/c++/" + Version.Text,
                           TripleStr, Multilib.includeSuffix(), DriverArgs,
                           CC1Args);
}

/// Double Reference: BareMetal::AddClangCXXStdlibIncludeArgs.
/// Adds C++ standard library include directories: libc++ next to clang
/// and per multilib under the sysroot, or the newest libstdc++ version
/// directory, unless -nostdinc, -nostdlibinc or -nostdinc++.
///
/// Requirements:
///   N/A - Internal Clang driver detail.
///   SRS106 admits this file; this unit does not implement or verify it.
///
/// References:
///   NXP/Freescale:
///     PPCEABI, PowerPC EABI Version 1.0, 01/10/95 (Freescale
///     Semiconductor; (c) 1995 Motorola; IBM contact also named).
///     e200_references/abi/PowerPC Embedded Application Binary Interface 32-Bit Implementation [PPCEABI].pdf
///     Chapter 2, Software Installation, PDF p. 10, printed p. 3:
///     the EABI requires no media, software format, or layout of files.
///     Closest section; the page does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/abi/PowerPC%20Embedded%20Application%20Binary%20Interface%2032-Bit%20Implementation%20%5BPPCEABI%5D.pdf#page=10
///   STMicroelectronics:
///     UM0438 Rev 1, July 2007, VLE programming interface manual.
///     e200_references/instructions/Variable-Length Encoding Extension Programming Interface Manual [UM0438].pdf
///     Sections 2.1 and 2.2, ELF object files, PDF p. 12, printed p. 12:
///     VLE and Book E code sit in separate ELF sections; other topics follow the e500 ABI.
///     Closest section; the page does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Extension%20Programming%20Interface%20Manual%20%5BUM0438%5D.pdf#page=12
///
/// Applicability:
///   Clang driver on the host, all bare-metal triples including
///   powerpc-unknown-eabi. No e200 core is selected by this unit.
///
/// Errata:
///   N/A
///
/// Reference Assessment:
///   N/A
///   Header search order; neither page defines it.
///
/// Verification:
///   Existing tests: clang/test/Driver/baremetal.cpp.
///   This commit ran the comment-only check and did not run llvm-lit.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Configuration management of a Clang driver detail.
///   Review: Independent review not performed.
void BareMetal::AddClangCXXStdlibIncludeArgs(const ArgList &DriverArgs,
                                             ArgStringList &CC1Args) const {
  if (DriverArgs.hasArg(options::OPT_nostdinc, options::OPT_nostdlibinc,
                        options::OPT_nostdincxx))
    return;

  const Driver &D = getDriver();
  StringRef Target = getTripleString();

  auto AddCXXIncludePath = [&](StringRef Path) {
    std::string Version = detectLibcxxVersion(Path);
    if (Version.empty())
      return;

    {
      // First the per-target include dir: include/<target>/c++/v1.
      SmallString<128> TargetDir(Path);
      llvm::sys::path::append(TargetDir, Target, "c++", Version);
      addSystemInclude(DriverArgs, CC1Args, TargetDir);
    }

    {
      // Then the generic dir: include/c++/v1.
      SmallString<128> Dir(Path);
      llvm::sys::path::append(Dir, "c++", Version);
      addSystemInclude(DriverArgs, CC1Args, Dir);
    }
  };

  switch (GetCXXStdlibType(DriverArgs)) {
  case ToolChain::CST_Libcxx: {
    SmallString<128> P(D.Dir);
    llvm::sys::path::append(P, "..", "include");
    AddCXXIncludePath(P);
    break;
  }
  case ToolChain::CST_Libstdcxx:
    addLibStdCxxIncludePaths(DriverArgs, CC1Args);
    break;
  }

  std::string SysRootDir(computeSysRoot());
  if (SysRootDir.empty())
    return;

  for (const Multilib &M : getOrderedMultilibs()) {
    SmallString<128> Dir(SysRootDir);
    llvm::sys::path::append(Dir, M.gccSuffix());
    switch (GetCXXStdlibType(DriverArgs)) {
    case ToolChain::CST_Libcxx: {
      // First check sysroot/usr/include/c++/v1 if it exists.
      SmallString<128> TargetDir(Dir);
      llvm::sys::path::append(TargetDir, "usr", "include", "c++", "v1");
      if (D.getVFS().exists(TargetDir)) {
        addSystemInclude(DriverArgs, CC1Args, TargetDir.str());
        break;
      }
      // Add generic paths if nothing else succeeded so far.
      llvm::sys::path::append(Dir, "include", "c++", "v1");
      addSystemInclude(DriverArgs, CC1Args, Dir.str());
      break;
    }
    case ToolChain::CST_Libstdcxx: {
      llvm::sys::path::append(Dir, "include", "c++");
      std::error_code EC;
      Generic_GCC::GCCVersion Version = {"", -1, -1, -1, "", "", ""};
      // Walk the subdirs, and find the one with the newest gcc version:
      for (llvm::vfs::directory_iterator
               LI = D.getVFS().dir_begin(Dir.str(), EC),
               LE;
           !EC && LI != LE; LI = LI.increment(EC)) {
        StringRef VersionText = llvm::sys::path::filename(LI->path());
        auto CandidateVersion = Generic_GCC::GCCVersion::Parse(VersionText);
        if (CandidateVersion.Major == -1)
          continue;
        if (CandidateVersion <= Version)
          continue;
        Version = CandidateVersion;
      }
      if (Version.Major != -1) {
        llvm::sys::path::append(Dir, Version.Text);
        addSystemInclude(DriverArgs, CC1Args, Dir.str());
      }
      break;
    }
    }
  }
  switch (GetCXXStdlibType(DriverArgs)) {
  case ToolChain::CST_Libcxx: {
    SmallString<128> Dir(SysRootDir);
    llvm::sys::path::append(Dir, Target, "include", "c++", "v1");
    if (D.getVFS().exists(Dir))
      addSystemInclude(DriverArgs, CC1Args, Dir.str());
    break;
  }
  case ToolChain::CST_Libstdcxx:
    break;
  }
}

/// Double Reference: baremetal::StaticLibTool::ConstructJob.
/// Builds the archiver command "rcsD <output> <inputs>" (deterministic
/// index), removing an existing output archive first.
///
/// Requirements:
///   N/A - Internal Clang driver detail.
///   SRS106 admits this file; this unit does not implement or verify it.
///
/// References:
///   NXP/Freescale:
///     PPCEABI, PowerPC EABI Version 1.0, 01/10/95 (Freescale
///     Semiconductor; (c) 1995 Motorola; IBM contact also named).
///     e200_references/abi/PowerPC Embedded Application Binary Interface 32-Bit Implementation [PPCEABI].pdf
///     Chapter 4, Object File Processing, PDF p. 17, printed p. 10:
///     an EABI static linker accepts EABI and SVR4 relocatable objects and produces EABI objects.
///     Closest section; the page does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/abi/PowerPC%20Embedded%20Application%20Binary%20Interface%2032-Bit%20Implementation%20%5BPPCEABI%5D.pdf#page=17
///   STMicroelectronics:
///     UM0438 Rev 1, July 2007, VLE programming interface manual.
///     e200_references/instructions/Variable-Length Encoding Extension Programming Interface Manual [UM0438].pdf
///     Sections 2.1 and 2.2, ELF object files, PDF p. 12, printed p. 12:
///     VLE and Book E code sit in separate ELF sections; other topics follow the e500 ABI.
///     Closest section; the page does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Extension%20Programming%20Interface%20Manual%20%5BUM0438%5D.pdf#page=12
///
/// Applicability:
///   Clang driver on the host, all bare-metal triples including
///   powerpc-unknown-eabi. No e200 core is selected by this unit.
///
/// Errata:
///   N/A
///
/// Reference Assessment:
///   N/A
///   Archive creation; neither page defines archives.
///
/// Verification:
///   Existing tests: clang/test/Driver/baremetal.cpp (--emit-static-lib RUN lines).
///   This commit ran the comment-only check and did not run llvm-lit.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Configuration management of a Clang driver detail.
///   Review: Independent review not performed.
void baremetal::StaticLibTool::ConstructJob(Compilation &C, const JobAction &JA,
                                            const InputInfo &Output,
                                            const InputInfoList &Inputs,
                                            const ArgList &Args,
                                            const char *LinkingOutput) const {
  const Driver &D = getToolChain().getDriver();

  // Silence warning for "clang -g foo.o -o foo"
  Args.ClaimAllArgs(options::OPT_g_Group);
  // and "clang -emit-llvm foo.o -o foo"
  Args.ClaimAllArgs(options::OPT_emit_llvm);
  // and for "clang -w foo.o -o foo". Other warning options are already
  // handled somewhere else.
  Args.ClaimAllArgs(options::OPT_w);
  // Silence warnings when linking C code with a C++ '-stdlib' argument.
  Args.ClaimAllArgs(options::OPT_stdlib_EQ);

  // ar tool command "llvm-ar <options> <output_file> <input_files>".
  ArgStringList CmdArgs;
  // Create and insert file members with a deterministic index.
  CmdArgs.push_back("rcsD");
  Args.AddAllArgValues(CmdArgs, options::OPT_Xstatic_lib_tool);
  CmdArgs.push_back(Output.getFilename());

  for (const auto &II : Inputs) {
    if (II.isFilename()) {
      CmdArgs.push_back(II.getFilename());
    }
  }

  // Delete old output archive file if it already exists before generating a new
  // archive file.
  const char *OutputFileName = Output.getFilename();
  if (Output.isFilename() && llvm::sys::fs::exists(OutputFileName)) {
    if (std::error_code EC = llvm::sys::fs::remove(OutputFileName)) {
      D.Diag(diag::err_drv_unable_to_remove_file) << EC.message();
      return;
    }
  }

  const char *Exec = Args.MakeArgString(getToolChain().GetStaticLibToolPath());
  C.addCommand(std::make_unique<Command>(JA, *this,
                                         ResponseFileSupport::AtFileCurCP(),
                                         Exec, CmdArgs, Inputs, Output));
}

/// Double Reference: baremetal::Linker::ConstructJob.
/// Builds the link command: --sysroot, -Bstatic (static-pie adds -pie
/// --no-dynamic-linker -z text), -m <emulation> (elf32ppc for
/// powerpc-unknown-eabi), crt0.o, optional crtbegin/crtend and -lgloss
/// when a GCC tree is present, -L paths, inputs, C++ library, then
/// --start-group runtime -lc --end-group, and -o.
///
/// Requirements:
///   SRS106 admits this file. This unit takes part in the SRS106 path
///   (toolchain's own linker and runtime); it carries no Implements tag.
///
/// References:
///   NXP/Freescale:
///     PPCEABI, PowerPC EABI Version 1.0, 01/10/95 (Freescale
///     Semiconductor; (c) 1995 Motorola; IBM contact also named).
///     e200_references/abi/PowerPC Embedded Application Binary Interface 32-Bit Implementation [PPCEABI].pdf
///     Chapter 3, SVR4 ABI Execution Support, PDF p. 11, printed p. 4:
///     base EABI conformance has no requirements on dynamic linking, GOT, PLT, or shared objects.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/abi/PowerPC%20Embedded%20Application%20Binary%20Interface%2032-Bit%20Implementation%20%5BPPCEABI%5D.pdf#page=11
///   STMicroelectronics:
///     UM0438 Rev 1, July 2007, VLE programming interface manual.
///     e200_references/instructions/Variable-Length Encoding Extension Programming Interface Manual [UM0438].pdf
///     Section 2.2.2, VLE identification, PDF p. 15, printed p. 15:
///     the linker keeps SHF_PPC_VLE sections in separate output sections.
///     Closest section; the page does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Extension%20Programming%20Interface%20Manual%20%5BUM0438%5D.pdf#page=15
///
/// Applicability:
///   Clang driver on the host for bare-metal triples. The PowerPC EABI
///   path applies to every e200 core through powerpc-unknown-eabi; the
///   MPC5744P (e200z4251n3) is the SRS106 target.
///
/// Errata:
///   NOT_ASSESSED
///
/// Reference Assessment:
///   IMPLEMENTATION_DERIVED
///   -Bstatic with no program interpreter matches the base EABI, which
///   has no dynamic-linking or shared-object requirements (PPCEABI Ch. 3;
///   Ch. 5, PDF p. 26, printed p. 19, also read). UM0438 2.2.2 governs
///   what the linker does with VLE sections, not this command line. The
///   GCC-tree branch relates to DRD-BAREMETAL-CPP-002.
///
/// Verification:
///   Existing tests: clang/test/Driver/ppc-e200-baremetal.c; clang/test/Driver/baremetal.cpp.
///   This commit ran the comment-only check and did not run llvm-lit.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Configuration management of a Clang driver detail.
///   Review: Independent review not performed.
///
/// Discrepancies: DRD-BAREMETAL-CPP-002 (see
///   plans/double-reference/files/clang__lib__Driver__ToolChains__BareMetal.cpp.md).
void baremetal::Linker::ConstructJob(Compilation &C, const JobAction &JA,
                                     const InputInfo &Output,
                                     const InputInfoList &Inputs,
                                     const ArgList &Args,
                                     const char *LinkingOutput) const {
  ArgStringList CmdArgs;

  auto &TC = static_cast<const toolchains::BareMetal &>(getToolChain());
  const Driver &D = getToolChain().getDriver();
  const llvm::Triple::ArchType Arch = TC.getArch();
  const llvm::Triple &Triple = getToolChain().getEffectiveTriple();
  const bool IsStaticPIE = getStaticPIE(Args, TC);

  if (!D.SysRoot.empty())
    CmdArgs.push_back(Args.MakeArgString("--sysroot=" + D.SysRoot));

  CmdArgs.push_back("-Bstatic");
  if (IsStaticPIE) {
    CmdArgs.push_back("-pie");
    CmdArgs.push_back("--no-dynamic-linker");
    CmdArgs.push_back("-z");
    CmdArgs.push_back("text");
  }

  if (const char *LDMOption = getLDMOption(TC.getTriple(), Args)) {
    CmdArgs.push_back("-m");
    CmdArgs.push_back(LDMOption);
  } else {
    D.Diag(diag::err_target_unknown_triple) << Triple.str();
    return;
  }

  if (Triple.isLoongArch() || Triple.isRISCV()) {
    CmdArgs.push_back("-X");
    if (Args.hasArg(options::OPT_mno_relax))
      CmdArgs.push_back("--no-relax");
  }

  if (Triple.isARM() || Triple.isThumb()) {
    bool IsBigEndian = arm::isARMBigEndian(Triple, Args);
    if (IsBigEndian)
      arm::appendBE8LinkFlag(Args, CmdArgs, Triple);
    CmdArgs.push_back(IsBigEndian ? "-EB" : "-EL");
  } else if (Triple.isAArch64()) {
    CmdArgs.push_back(Arch == llvm::Triple::aarch64_be ? "-EB" : "-EL");
  }

  bool NeedCRTs =
      !Args.hasArg(options::OPT_nostdlib, options::OPT_nostartfiles);

  const char *CRTBegin, *CRTEnd;
  if (NeedCRTs) {
    if (!Args.hasArg(options::OPT_r)) {
      const char *crt = "crt0.o";
      if (IsStaticPIE)
        crt = "rcrt1.o";
      CmdArgs.push_back(Args.MakeArgString(TC.GetFilePath(crt)));
    }
    if (TC.hasValidGCCInstallation() || detectGCCToolchainAdjacent(D)) {
      if (Triple.isCSKY())
        CmdArgs.push_back(Args.MakeArgString(TC.GetFilePath("crti.o")));
      auto RuntimeLib = TC.GetRuntimeLibType(Args);
      switch (RuntimeLib) {
      case ToolChain::RLT_None:
        CRTBegin = nullptr;
        CRTEnd = nullptr;
        break;
      case ToolChain::RLT_Libgcc:
        CRTBegin = IsStaticPIE ? "crtbeginS.o" : "crtbegin.o";
        CRTEnd = IsStaticPIE ? "crtendS.o" : "crtend.o";
        break;
      case ToolChain::RLT_CompilerRT:
        CRTBegin =
            TC.getCompilerRTArgString(Args, "crtbegin", ToolChain::FT_Object);
        CRTEnd =
            TC.getCompilerRTArgString(Args, "crtend", ToolChain::FT_Object);
        break;
      }
      if (CRTBegin)
        CmdArgs.push_back(Args.MakeArgString(TC.GetFilePath(CRTBegin)));
    }
  }

  Args.addAllArgs(CmdArgs, {options::OPT_L});
  TC.AddFilePathLibArgs(Args, CmdArgs);
  Args.addAllArgs(CmdArgs, {options::OPT_u, options::OPT_T_Group,
                            options::OPT_s, options::OPT_t, options::OPT_r});

  for (const auto &LibPath : TC.getLibraryPaths())
    CmdArgs.push_back(Args.MakeArgString(llvm::Twine("-L", LibPath)));

  if (auto LTO = TC.getLTOMode(Args); LTO != LTOK_None)
    addLTOOptions(TC, Args, CmdArgs, Output, Inputs, LTO == LTOK_Thin);

  AddLinkerInputs(TC, Inputs, Args, CmdArgs, JA);
  TC.addProfileRTLibs(Args, CmdArgs);

  if (TC.ShouldLinkCXXStdlib(Args)) {
    bool OnlyLibstdcxxStatic = Args.hasArg(options::OPT_static_libstdcxx) &&
                               !Args.hasArg(options::OPT_static);
    if (OnlyLibstdcxxStatic)
      CmdArgs.push_back("-Bstatic");
    TC.AddCXXStdlibLibArgs(Args, CmdArgs);
    if (OnlyLibstdcxxStatic)
      CmdArgs.push_back("-Bdynamic");
    CmdArgs.push_back("-lm");
  }

  if (!Args.hasArg(options::OPT_nostdlib, options::OPT_nodefaultlibs)) {
    CmdArgs.push_back("--start-group");
    AddRunTimeLibs(TC, D, CmdArgs, Args);
    if (!Args.hasArg(options::OPT_nolibc))
      CmdArgs.push_back("-lc");
    if (Triple.isCSKY())
      CmdArgs.push_back(Args.hasArg(options::OPT_msim) ? "-lsemi" : "-lnosys");
    else if (TC.hasValidGCCInstallation() || detectGCCToolchainAdjacent(D))
      CmdArgs.push_back("-lgloss");
    CmdArgs.push_back("--end-group");
  }

  if ((TC.hasValidGCCInstallation() || detectGCCToolchainAdjacent(D)) &&
      NeedCRTs) {
    if (CRTEnd)
      CmdArgs.push_back(Args.MakeArgString(TC.GetFilePath(CRTEnd)));
    if (Triple.isCSKY())
      CmdArgs.push_back(Args.MakeArgString(TC.GetFilePath("crtn.o")));
  }

  // The R_ARM_TARGET2 relocation must be treated as R_ARM_REL32 on arm*-*-elf
  // and arm*-*-eabi (the default is R_ARM_GOT_PREL, used on arm*-*-linux and
  // arm*-*-*bsd).
  if (arm::isARMEABIBareMetal(TC.getTriple()))
    CmdArgs.push_back("--target2=rel");

  CmdArgs.push_back("-o");
  CmdArgs.push_back(Output.getFilename());

  C.addCommand(std::make_unique<Command>(
      JA, *this, ResponseFileSupport::AtFileCurCP(),
      Args.MakeArgString(TC.GetLinkerPath()), CmdArgs, Inputs, Output));
}

// BareMetal toolchain allows all sanitizers where the compiler generates valid
// code, ignoring all runtime library support issues on the assumption that
// baremetal targets typically implement their own runtime support.
///
/// Double Reference: BareMetal::getSupportedSanitizers.
/// Allows ASan, KASan, pointer compare/subtract, fuzzer, vptr, SafeStack,
/// TSan and Scudo for all bare-metal triples, plus HWASan on x86_64,
/// AArch64 and RISC-V 64; runtime support is left to the user.
///
/// Requirements:
///   N/A - Internal Clang driver detail.
///   SRS106 admits this file; this unit does not implement or verify it.
///
/// References:
///   NXP/Freescale:
///     PPCEABI, PowerPC EABI Version 1.0, 01/10/95 (Freescale
///     Semiconductor; (c) 1995 Motorola; IBM contact also named).
///     e200_references/abi/PowerPC Embedded Application Binary Interface 32-Bit Implementation [PPCEABI].pdf
///     Chapter 1, Introduction and Overview, PDF p. 8, printed p. 1:
///     the EABI is the system interface for embedded 32-bit PowerPC implementations.
///     Closest section; the page does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/abi/PowerPC%20Embedded%20Application%20Binary%20Interface%2032-Bit%20Implementation%20%5BPPCEABI%5D.pdf#page=8
///   STMicroelectronics:
///     UM0438 Rev 1, July 2007, VLE programming interface manual.
///     e200_references/instructions/Variable-Length Encoding Extension Programming Interface Manual [UM0438].pdf
///     Section 1.1, Application Binary Interface, PDF p. 11, printed p. 11:
///     VLE extends the PowerPC ABIs; VLE instructions are big-endian only.
///     Closest section; the page does not define this unit.
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Extension%20Programming%20Interface%20Manual%20%5BUM0438%5D.pdf#page=11
///
/// Applicability:
///   Clang driver on the host, all bare-metal triples including
///   powerpc-unknown-eabi. No e200 core is selected by this unit.
///
/// Errata:
///   N/A
///
/// Reference Assessment:
///   N/A
///   Sanitizer set; neither page defines it.
///
/// Verification:
///   Existing tests: None found by grep for -fsanitize in clang/test/Driver/baremetal*.
///   This commit ran the comment-only check and did not run llvm-lit.
///
/// Functional Safety:
///   Objective: ASIL-D / SIL 4 tool qualification support.
///   Evidence: Configuration management of a Clang driver detail.
///   Review: Independent review not performed.
SanitizerMask
BareMetal::getSupportedSanitizers(BoundArch BA,
                                  Action::OffloadKind DeviceOffloadKind) const {
  const bool IsX86_64 = getTriple().getArch() == llvm::Triple::x86_64;
  const bool IsAArch64 = getTriple().getArch() == llvm::Triple::aarch64 ||
                         getTriple().getArch() == llvm::Triple::aarch64_be;
  const bool IsRISCV64 = getTriple().isRISCV64();
  SanitizerMask Res = ToolChain::getSupportedSanitizers(BA, DeviceOffloadKind);
  Res |= SanitizerKind::Address;
  Res |= SanitizerKind::KernelAddress;
  Res |= SanitizerKind::PointerCompare;
  Res |= SanitizerKind::PointerSubtract;
  Res |= SanitizerKind::Fuzzer;
  Res |= SanitizerKind::FuzzerNoLink;
  Res |= SanitizerKind::Vptr;
  Res |= SanitizerKind::SafeStack;
  Res |= SanitizerKind::Thread;
  Res |= SanitizerKind::Scudo;
  if (IsX86_64 || IsAArch64 || IsRISCV64) {
    Res |= SanitizerKind::HWAddress;
    Res |= SanitizerKind::KernelHWAddress;
  }
  return Res;
}
