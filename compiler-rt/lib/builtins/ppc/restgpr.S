//===-- restgpr.S - Restore nonvolatile GPRs for 32-bit PowerPC -----------===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//
//
// The register restoring functions of the Power Architecture 32-bit ABI
// Supplement 1.0 Embedded (3.3.4, 6.1.2), which libgcc provides for
// GCC. Each loads r(m) through r31 from the 32-bit general register save area,
// which ends at the back chain word whose address is in r11:
//  - _restgpr_m returns.
//  - _restgpr_m_x also loads the LR save word into the LR, removes the stack
//    frame and returns to the caller's caller.
//  - _restgpr_m_t also loads the LR save word into r0 and removes the stack
//    frame, so that its caller can tail-call.
//
//===----------------------------------------------------------------------===//
//
// File unit: restgpr.S (the 54 _restgpr_m, _restgpr_m_x and _restgpr_m_t
// entry points, m = 14..31).
// Register r(m) is loaded from -4*(32-m)(r11), so r31 is the word just below
// the back chain word. The _x and _t tails load the LR save word at 4(r11),
// set r1 to r11 and return; r11 is not changed.
//
// Requirements:
//   SRS133: The runtime library SHALL define every function of the IRS
//   runtime interface that compiler-generated code can call.
//   (Implements comment at the end of this file.)
//
// References:
//   NXP/Freescale:
//     Power Architecture 32-bit ABI Supplement 1.0 - Embedded, 1.3,
//     April 19, 2011 (Freescale Semiconductor and IBM, with other authors)
//     e200_references/abi/Power Architecture 32-bit Application Binary Interface Supplement 1.0 Embedded.pdf
//     Section 3.3.4 Register Saving and Restoring Functions, r11 holds the
//     back chain word address and is not modified, PDF p. 50, printed p. 42
//     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/abi/Power%20Architecture%2032-bit%20Application%20Binary%20Interface%20Supplement%201.0%20Embedded.pdf#page=50
//     Section 3.3.4.1 simple, exit (_x) and tail (_t) restore families,
//     PDF p. 53, printed p. 45
//     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/abi/Power%20Architecture%2032-bit%20Application%20Binary%20Interface%20Supplement%201.0%20Embedded.pdf#page=53
//     Section 6.1.2 _x and _t qualifiers, PDF p. 99, printed p. 91
//     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/abi/Power%20Architecture%2032-bit%20Application%20Binary%20Interface%20Supplement%201.0%20Embedded.pdf#page=99
//     VLEPEM, Rev. 0, 07/2007 (Freescale Semiconductor)
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     e_lwz, PDF p. 76, printed p. 3-44
//     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Programming%20Environments%20Manual%20%5BVLEPEM%5D.pdf#page=76
//   STMicroelectronics:
//     RM0004, DocID13694 Rev 2, May 2015
//     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf
//     lwz and e_lwz, PDF p. 609-610, printed p. 609-610
//     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Programmer's%20Reference%20Manual%20for%20Book%20E%20Processors%20%5BRM0004%5D.pdf#page=610
//     UM0438, Rev 1, July 2007
//     e200_references/instructions/Variable-Length Encoding Extension Programming Interface Manual [UM0438].pdf
//     Section 2, the VLE ABI follows the e500 ABI for the calling sequence
//     and stack frames, PDF p. 12, printed p. 12
//     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Extension%20Programming%20Interface%20Manual%20%5BUM0438%5D.pdf#page=12
//   The ST pages do not define the _restgpr functions. They define only the
//   lwz and e_lwz loads that this file uses. SSS 2.1 has not admitted RM0004.
//
// Applicability:
//   32-bit PowerPC ELF (powerpc*-unknown-eabi); VLE builds (__VLE__) use
//   e_lwz and se_blr. Not checked against a core or silicon revision.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   SINGLE_NXP
//
// Verification:
//   No test calls _restgpr_*. Verification gap.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Runtime library routine called by generated epilogues.
//   Review: Independent review not performed.
//
/*
 * Purpose: Provide the EABI helpers that restore r14 through r31, including the exit and tail forms.
 * Rationale: Compiler-generated epilogues call _restgpr_m, _restgpr_m_x, and _restgpr_m_t, and a VLE build must emit VLE loads and returns.
 * Assumptions: r11 holds the address of the back-chain word and is not modified. The LR save word is at 4(r11).
 * Constraints: __VLE__ selects e_lwz and se_blr. The three families cover m from 14 through 31.
 * Reference: e200_references/abi/Power Architecture 32-bit Application Binary Interface Supplement 1.0 Embedded.pdf, Section 3.3.4
 * Reference: [Req: SRS133], plans/20261211_111737_working-target-runtimes.md
 */

#include "../assembly.h"

#if defined(__powerpc__) && !defined(__powerpc64__) && defined(__ELF__)

// VLE code calls these functions with e_bl, so a VLE build has VLE versions
// (VLE Programming Environments Manual, Rev. 0, ch. 3): e_lwz and e_stw for
// lwz and stw, se_blr for blr. mr and mtlr keep their encoding.
#if defined(__VLE__)
#define LWZ e_lwz
#define STW e_stw
#define BLR se_blr
#else
#define LWZ lwz
#define STW stw
#define BLR blr
#endif

// Each entry point falls through to the next one.
#define DEFINE_ENTRY(name)                                                     \
  .globl SYMBOL_NAME(name) SEPARATOR                                           \
  SYMBOL_IS_FUNC(SYMBOL_NAME(name)) SEPARATOR                                  \
  DECLARE_SYMBOL_VISIBILITY(name)                                              \
  SYMBOL_NAME(name):

  TEXT_SECTION
  .p2align 2

DEFINE_ENTRY(_restgpr_14)
  LWZ 14, -72(11)
DEFINE_ENTRY(_restgpr_15)
  LWZ 15, -68(11)
DEFINE_ENTRY(_restgpr_16)
  LWZ 16, -64(11)
DEFINE_ENTRY(_restgpr_17)
  LWZ 17, -60(11)
DEFINE_ENTRY(_restgpr_18)
  LWZ 18, -56(11)
DEFINE_ENTRY(_restgpr_19)
  LWZ 19, -52(11)
DEFINE_ENTRY(_restgpr_20)
  LWZ 20, -48(11)
DEFINE_ENTRY(_restgpr_21)
  LWZ 21, -44(11)
DEFINE_ENTRY(_restgpr_22)
  LWZ 22, -40(11)
DEFINE_ENTRY(_restgpr_23)
  LWZ 23, -36(11)
DEFINE_ENTRY(_restgpr_24)
  LWZ 24, -32(11)
DEFINE_ENTRY(_restgpr_25)
  LWZ 25, -28(11)
DEFINE_ENTRY(_restgpr_26)
  LWZ 26, -24(11)
DEFINE_ENTRY(_restgpr_27)
  LWZ 27, -20(11)
DEFINE_ENTRY(_restgpr_28)
  LWZ 28, -16(11)
DEFINE_ENTRY(_restgpr_29)
  LWZ 29, -12(11)
DEFINE_ENTRY(_restgpr_30)
  LWZ 30, -8(11)
DEFINE_ENTRY(_restgpr_31)
  LWZ 31, -4(11)
  BLR

DEFINE_ENTRY(_restgpr_14_x)
  LWZ 14, -72(11)
DEFINE_ENTRY(_restgpr_15_x)
  LWZ 15, -68(11)
DEFINE_ENTRY(_restgpr_16_x)
  LWZ 16, -64(11)
DEFINE_ENTRY(_restgpr_17_x)
  LWZ 17, -60(11)
DEFINE_ENTRY(_restgpr_18_x)
  LWZ 18, -56(11)
DEFINE_ENTRY(_restgpr_19_x)
  LWZ 19, -52(11)
DEFINE_ENTRY(_restgpr_20_x)
  LWZ 20, -48(11)
DEFINE_ENTRY(_restgpr_21_x)
  LWZ 21, -44(11)
DEFINE_ENTRY(_restgpr_22_x)
  LWZ 22, -40(11)
DEFINE_ENTRY(_restgpr_23_x)
  LWZ 23, -36(11)
DEFINE_ENTRY(_restgpr_24_x)
  LWZ 24, -32(11)
DEFINE_ENTRY(_restgpr_25_x)
  LWZ 25, -28(11)
DEFINE_ENTRY(_restgpr_26_x)
  LWZ 26, -24(11)
DEFINE_ENTRY(_restgpr_27_x)
  LWZ 27, -20(11)
DEFINE_ENTRY(_restgpr_28_x)
  LWZ 28, -16(11)
DEFINE_ENTRY(_restgpr_29_x)
  LWZ 29, -12(11)
DEFINE_ENTRY(_restgpr_30_x)
  LWZ 30, -8(11)
DEFINE_ENTRY(_restgpr_31_x)
  LWZ 31, -4(11)
  LWZ 0, 4(11)
  mr 1, 11
  mtlr 0
  BLR

DEFINE_ENTRY(_restgpr_14_t)
  LWZ 14, -72(11)
DEFINE_ENTRY(_restgpr_15_t)
  LWZ 15, -68(11)
DEFINE_ENTRY(_restgpr_16_t)
  LWZ 16, -64(11)
DEFINE_ENTRY(_restgpr_17_t)
  LWZ 17, -60(11)
DEFINE_ENTRY(_restgpr_18_t)
  LWZ 18, -56(11)
DEFINE_ENTRY(_restgpr_19_t)
  LWZ 19, -52(11)
DEFINE_ENTRY(_restgpr_20_t)
  LWZ 20, -48(11)
DEFINE_ENTRY(_restgpr_21_t)
  LWZ 21, -44(11)
DEFINE_ENTRY(_restgpr_22_t)
  LWZ 22, -40(11)
DEFINE_ENTRY(_restgpr_23_t)
  LWZ 23, -36(11)
DEFINE_ENTRY(_restgpr_24_t)
  LWZ 24, -32(11)
DEFINE_ENTRY(_restgpr_25_t)
  LWZ 25, -28(11)
DEFINE_ENTRY(_restgpr_26_t)
  LWZ 26, -24(11)
DEFINE_ENTRY(_restgpr_27_t)
  LWZ 27, -20(11)
DEFINE_ENTRY(_restgpr_28_t)
  LWZ 28, -16(11)
DEFINE_ENTRY(_restgpr_29_t)
  LWZ 29, -12(11)
DEFINE_ENTRY(_restgpr_30_t)
  LWZ 30, -8(11)
DEFINE_ENTRY(_restgpr_31_t)
  LWZ 31, -4(11)
  LWZ 0, 4(11)
  mr 1, 11
  BLR

#endif

NO_EXEC_STACK_DIRECTIVE
// Records the e200 behavior covered by restgpr.
// [Req: SRS133]
