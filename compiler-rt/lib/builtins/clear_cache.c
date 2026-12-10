//===-- clear_cache.c - Implement __clear_cache ---------------------------===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//

#include "int_lib.h"
#if defined(__linux__)
#include <assert.h>
#endif
#include <stddef.h>

#if __APPLE__
#include <libkern/OSCacheControl.h>
#endif

#if defined(_WIN32)
// Forward declare Win32 APIs since the GCC mode driver does not handle the
// newer SDKs as well as needed.
uint32_t FlushInstructionCache(uintptr_t hProcess, void *lpBaseAddress,
                               uintptr_t dwSize);
uintptr_t GetCurrentProcess(void);
#endif

#if defined(__FreeBSD__) && defined(__arm__)
// clang-format off
#include <sys/types.h>
#include <machine/sysarch.h>
// clang-format on
#endif

#if defined(__NetBSD__) && defined(__arm__)
#include <machine/sysarch.h>
#endif

#if defined(__OpenBSD__) && (defined(__arm__) || defined(__mips__) || defined(__riscv))
// clang-format off
#include <sys/types.h>
#include <machine/sysarch.h>
// clang-format on
#endif

#if defined(__linux__) && defined(__mips__)
#include <sys/cachectl.h>
#include <sys/syscall.h>
#include <unistd.h>
#endif

// The compiler generates calls to __clear_cache() when creating
// trampoline functions on the stack for use with nested functions.
// It is expected to invalidate the instruction cache for the
// specified range.

/// __clear_cache makes new instructions stored in [start, end) visible to File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
/// instruction fetch. The compiler calls it after it writes a trampoline. On File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
/// PowerPC it flushes each 32-byte data cache block with dcbf, orders the File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
/// flushes with sync, invalidates each 32-byte instruction cache block with File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
/// icbi, and discards prefetched instructions with isync, or with se_isync File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
/// when __VLE__ is defined. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
/// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
/// Requirements: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
///   SRS134: The runtime library SHALL consist only of VLE code that is built File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
///   for the e200z4251n3 processor by the toolchain itself. The __VLE__ File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
///   se_isync branch serves it. The Implements line below is unchanged. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
///   MISSING - no requirement in reqs/ states the cache synchronization File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
///   sequence of __clear_cache. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
///   N/A - the non-PowerPC branches are upstream compiler-rt. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
/// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
/// References: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
///   NXP/Freescale: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
///     EREF 2.0, Rev. 0, 09/2011, document EREF_RM. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
///     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
///     Section 4.5.4.2.1 Self-Modifying Code, PDF p. 224, printed p. 4-16. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
///     dcbst (or dcbf) per line, sync, icbi per line, sync, isync. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/EREF%202.0%20Programmer's%20Reference%20Manual%20for%20Freescale%20Power%20Architecture%20Processors%20%5BEREFRM%5D.pdf#page=224 File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
///     e200z4 Power Architecture Core Reference Manual, Rev. 0, 10/2009, e200z4RM. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
///     e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
///     Section 9.12 Self-Modifying Code Requirements, PDF p. 567, printed File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
///     p. 9-25. dcbf, icbi, msync, isync. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/cores/e200z4%20Power%20Architecture%20Core%20Reference%20Manual%20%5Be200z4RM%5D.pdf#page=567 File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
///     Section 9.1 Overview, PDF p. 543, printed p. 9-1. 32-byte line size. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/cores/e200z4%20Power%20Architecture%20Core%20Reference%20Manual%20%5Be200z4RM%5D.pdf#page=543 File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
///     VLEPEM, Rev. 0, 07/2007. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
///     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
///     Sections 2.5.1 and 2.5.2, PDF p. 30, printed p. 2-10. se_isync has the File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
///     semantics of isync. sync, dcbf and icbi are available in VLE with the File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
///     VEA semantics. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Programming%20Environments%20Manual%20%5BVLEPEM%5D.pdf#page=30 File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
///   STMicroelectronics: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
///     RM0004, DocID13694 Rev 2, May 2015. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
///     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
///     Section 4.3.1.8.1 Self-modifying code, PDF p. 158, printed p. 158. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
///     dcbst (or dcbf), msync, icbi, msync, isync. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Programmer's%20Reference%20Manual%20for%20Book%20E%20Processors%20%5BRM0004%5D.pdf#page=158 File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
///     Section 4.3.1.8.1 (continued), PDF p. 159, printed p. 159. The msync File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
///     after icbi is required so that the icbi invalidation has completed. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
///     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Programmer's%20Reference%20Manual%20for%20Book%20E%20Processors%20%5BRM0004%5D.pdf#page=159 File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
///     RM0004 does not define se_isync. UM0438 has no text on it. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
///     SSS 2.1 names EREF, VLEPEM and e200z4RM. It does not name the RM0004 File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
///     filename. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
/// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
/// Applicability: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
///   The __powerpc__ branch; se_isync only when __VLE__ is defined. e200z4RM File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
///   covers the e200z446n3 core; no e200z4251n3 page was opened. One File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
///   processor only: the manuals require more synchronization when another File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
///   processor executes the modified instructions. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
/// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
/// Errata: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
///   NOT_ASSESSED File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
/// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
/// Reference Assessment: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
///   DUAL_PARTIAL File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
///   Both manufacturers support dcbf, sync before icbi, icbi per line, isync File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
///   and the 32-byte line. Both also place sync (msync) after the icbi loop File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
///   and before isync. The code has no sync there: DRD-CLEAR-CACHE-C-001, File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
///   recorded and not fixed in this commit. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
/// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
/// Verification: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
///   This commit ran the comment-only check and did not run llvm-lit. No File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
///   test checks the PowerPC instruction sequence of __clear_cache. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
/// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
/// Functional Safety: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
///   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
///   Evidence: Configuration management of a runtime library function. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
///   Review: Independent review not performed. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 30; e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf PDF p. 543, 567; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 224; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 158, 159
// Records the e200 behavior covered by clear cache.
// [Req: SRS134]

void __clear_cache(void *start, void *end) {
#if defined(_WIN32) &&                                                         \
    (defined(__arm__) || defined(__aarch64__) || defined(__arm64ec__))
  FlushInstructionCache(GetCurrentProcess(), start, end - start);
#elif __i386__ || __x86_64__ || defined(_M_IX86) || defined(_M_X64)
// Intel processors have a unified instruction and data cache
// so there is nothing to do
#elif defined(__s390__)
// no-op
#elif defined(__arm__) && !defined(__APPLE__)
#if defined(__FreeBSD__) || defined(__NetBSD__) || defined(__OpenBSD__)
  struct arm_sync_icache_args arg;

  arg.addr = (uintptr_t)start;
  arg.len = (uintptr_t)end - (uintptr_t)start;

  sysarch(ARM_SYNC_ICACHE, &arg);
#elif defined(__linux__)
// We used to include asm/unistd.h for the __ARM_NR_cacheflush define, but
// it also brought many other unused defines, as well as a dependency on
// kernel headers to be installed.
//
// This value is stable at least since Linux 3.13 and should remain so for
// compatibility reasons, warranting it's re-definition here.
#define __ARM_NR_cacheflush 0x0f0002
  register int start_reg __asm("r0") = (int)(intptr_t)start;
  const register int end_reg __asm("r1") = (int)(intptr_t)end;
  const register int flags __asm("r2") = 0;
  const register int syscall_nr __asm("r7") = __ARM_NR_cacheflush;
  __asm __volatile("svc 0x0"
                   : "=r"(start_reg)
                   : "r"(syscall_nr), "r"(start_reg), "r"(end_reg), "r"(flags));
  assert(start_reg == 0 && "Cache flush syscall failed.");
#else
  compilerrt_abort();
#endif
#elif defined(__loongarch__)
  __asm__ volatile("ibar 0");
#elif defined(__mips__)
  const uintptr_t start_int = (uintptr_t)start;
  const uintptr_t end_int = (uintptr_t)end;
#if defined(__linux__) && __mips_isa_rev >= 6
  uintptr_t synci_step;
  __asm__ volatile("rdhwr %0, $1" : "=r"(synci_step));
  if (synci_step != 0) {
    for (uintptr_t p = start_int; p < end_int; p += synci_step)
      __asm__ volatile("synci 0(%0)" : : "r"(p));

    // The last "move $at, $0" is the target of jr.hb instead of delay slot.
    __asm__ volatile(".set noat\n"
                     "sync\n"
                     "addiupc $at, 12\n"
                     "jr.hb $at\n"
                     "move $at, $0\n"
                     ".set at");
  }
#elif defined(__linux__) || defined(__OpenBSD__)
    // Pre-R6 may not be globalized. And some implementations may give strange
    // synci_step. So, let's use libc call for it.
    _flush_cache(start, end_int - start_int, BCACHE);
#else
    (void)start_int;
    (void)end_int;
    compilerrt_abort();
#endif
#elif defined(__aarch64__) && !defined(__APPLE__)
  uint64_t xstart = (uint64_t)(uintptr_t)start;
  uint64_t xend = (uint64_t)(uintptr_t)end;

  // Get Cache Type Info.
  static uint64_t ctr_el0 = 0;
  if (ctr_el0 == 0)
    __asm __volatile("mrs %0, ctr_el0" : "=r"(ctr_el0));

  // The DC and IC instructions must use 64-bit registers so we don't use
  // uintptr_t in case this runs in an IPL32 environment.
  uint64_t addr;

  // If CTR_EL0.IDC is set, data cache cleaning to the point of unification
  // is not required for instruction to data coherence.
  if (((ctr_el0 >> 28) & 0x1) == 0x0) {
    const size_t dcache_line_size = 4 << ((ctr_el0 >> 16) & 15);
    for (addr = xstart & ~(dcache_line_size - 1); addr < xend;
         addr += dcache_line_size)
      __asm __volatile("dc cvau, %0" ::"r"(addr));
  }
  __asm __volatile("dsb ish");

  // If CTR_EL0.DIC is set, instruction cache invalidation to the point of
  // unification is not required for instruction to data coherence.
  if (((ctr_el0 >> 29) & 0x1) == 0x0) {
    const size_t icache_line_size = 4 << ((ctr_el0 >> 0) & 15);
    for (addr = xstart & ~(icache_line_size - 1); addr < xend;
         addr += icache_line_size)
      __asm __volatile("ic ivau, %0" ::"r"(addr));
    __asm __volatile("dsb ish");
  }
  __asm __volatile("isb sy");
#elif defined(__powerpc__)
  // Newer CPUs have a bigger line size made of multiple blocks, so the
  // following value is a minimal common denominator for what used to be
  // a single block cache line and is therefore inneficient.
  const size_t line_size = 32;
  const size_t len = (uintptr_t)end - (uintptr_t)start;

  const uintptr_t mask = ~(line_size - 1);
  const uintptr_t start_line = ((uintptr_t)start) & mask;
  const uintptr_t end_line = ((uintptr_t)start + len + line_size - 1) & mask;

  for (uintptr_t line = start_line; line < end_line; line += line_size)
    __asm__ volatile("dcbf 0, %0" : : "r"(line));
  __asm__ volatile("sync");

  for (uintptr_t line = start_line; line < end_line; line += line_size)
    __asm__ volatile("icbi 0, %0" : : "r"(line));
// Environments Manual, Rev. 0, 2.5.1). dcbf, sync and icbi are shared.
#if defined(__VLE__)
  // VLE has no isync; se_isync has its semantics (VLE Programming
  // Environments Manual, Rev. 0, 2.5.1). dcbf, sync and icbi are shared.
  __asm__ volatile("se_isync");
#else
  __asm__ volatile("isync");
#endif
#elif defined(__sparc__)
  const size_t dword_size = 8;
  const size_t len = (uintptr_t)end - (uintptr_t)start;

  const uintptr_t mask = ~(dword_size - 1);
  const uintptr_t start_dword = ((uintptr_t)start) & mask;
  const uintptr_t end_dword = ((uintptr_t)start + len + dword_size - 1) & mask;

  for (uintptr_t dword = start_dword; dword < end_dword; dword += dword_size)
    __asm__ volatile("flush %0" : : "r"(dword));
#elif defined(__riscv) && defined(__linux__)
  // Inlined for the same reason as __ARM_NR_cacheflush above.
#ifndef __NR_riscv_flush_icache
#define __NR_riscv_flush_icache 259
#endif
  // See: arch/riscv/include/asm/cacheflush.h, arch/riscv/kernel/sys_riscv.c
  register void *start_reg __asm("a0") = start;
  const register void *end_reg __asm("a1") = end;
  // "0" means that we clear cache for all threads (SYS_RISCV_FLUSH_ICACHE_ALL)
  const register long flags __asm("a2") = 0;
  const register long syscall_nr __asm("a7") = __NR_riscv_flush_icache;
  __asm __volatile("ecall"
                   : "=r"(start_reg)
                   : "r"(start_reg), "r"(end_reg), "r"(flags), "r"(syscall_nr));
  assert(start_reg == 0 && "Cache flush syscall failed.");
#elif defined(__riscv) && defined(__OpenBSD__)
  struct riscv_sync_icache_args arg;

  arg.addr = (uintptr_t)start;
  arg.len = (uintptr_t)end - (uintptr_t)start;

  sysarch(RISCV_SYNC_ICACHE, &arg);
#elif defined(__ve__)
  __asm__ volatile("fencec 2");
#elif defined(__hexagon__)
  // Hexagon has separate instruction and data caches.
  const size_t line_size = __GCC_DESTRUCTIVE_SIZE;
  const uintptr_t mask = ~(line_size - 1);
  const uintptr_t start_line = (uintptr_t)start & mask;
  const uintptr_t end_addr = (uintptr_t)end;

  // Clean and invalidate data cache to push new code to memory and
  // invalidate stale lines in the L2 cache.
  for (uintptr_t addr = start_line; addr < end_addr; addr += line_size)
    __builtin_HEXAGON_Y2_dccleaninva((void *)addr);

  // Invalidate instruction cache so it re-fetches from memory.
  for (uintptr_t addr = start_line; addr < end_addr; addr += line_size)
    __asm__ volatile("icinva(%[a])" : : [a] "r"((void *)addr));

  // Instruction sync barrier ensures subsequent fetches see the new code.
  __asm__ volatile("isync");
#else
#if __APPLE__
  // On Darwin, sys_icache_invalidate() provides this functionality
  sys_icache_invalidate(start, end - start);
#else
  compilerrt_abort();
#endif
#endif
}
