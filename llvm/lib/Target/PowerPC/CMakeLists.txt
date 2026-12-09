#===-- CMakeLists.txt - PowerPC target build description ------------------===#
#
# CMakeLists.txt registers the PowerPC target with the LLVM build system. It
# declares the PowerPC component group (with JIT), runs llvm-tblgen on PPC.td,
# PPCOptions.td and MCTargetDesc/PPCMCOptions.td to produce the PPCGen*.inc
# tables, builds the PowerPCCodeGen library from the listed sources (including
# the e200 VLE passes PPCVLEBaseSelect, PPCVLEConversion, PPCVLEPrepare and
# PPCVLESizeReduction), names its link components, and adds the AsmParser,
# Disassembler, MCTargetDesc and TargetInfo subdirectories. The target is
# built only when PowerPC is in LLVM_TARGETS_TO_BUILD.
#
# Requirements:
#   SRS151: The MPC5744P support SHALL be included in a build by the standard
#   target selection of the LLVM build system, and the default target and
#   processor of the built tools SHALL be settable by build configuration.
#   Carried by the existing "Implements: SRS151" comment in the source list.
#   The default-target half of SRS151 is not in this file (LLVM top-level
#   CMake); see DRD-PPC-CMAKELISTS-001 in the file note.
#
# References:
#   NXP/Freescale:
#     Variable-Length Encoding (VLE) Programming Environments Manual (VLEPEM),
#     Rev. 0, 07/2007, Freescale Semiconductor.
#     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
#     Chapter 1 Introduction, 1.1 Overview, PDF p. 19, printed p. 1-1. VLE is
#     a 16/32-bit re-encoding of much of the Power instruction set, defined as
#     a supplement to the Power ISA; VLE pages must be big-endian. This is
#     the instruction set the VLE passes listed here produce. The page does
#     not define a build system, a library or a TableGen step.
#     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Programming%20Environments%20Manual%20%5BVLEPEM%5D.pdf#page=19
#   STMicroelectronics:
#     UM0438, VLE extension programming interface manual, Rev 1, July 2007.
#     e200_references/instructions/Variable-Length Encoding Extension Programming Interface Manual [UM0438].pdf
#     Chapter 1 Overview, 1.1 to 1.3, PDF p. 11, printed p. 11. Defines the
#     VLE ABI, assembly language interface and simplified mnemonics, and says
#     the VLE ABI otherwise follows the e500 ABI. The page does not define a
#     build system, a library or a TableGen step.
#     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Extension%20Programming%20Interface%20Manual%20%5BUM0438%5D.pdf#page=11
#
# Applicability:
#   LLVM build system, all PowerPC subtargets. No core or silicon revision is
#   selected here.
#
# Errata:
#   N/A
#
# Reference Assessment:
#   IMPLEMENTATION_DERIVED
#
# Verification:
#   Every .cpp in the add_llvm_target list exists, and every .cpp in this
#   directory and GISel/ is listed (shell check, 2026-12-08). No CMake
#   configure or ninja build was run for this comment.
#
# Known Gaps:
#   The PPCGen*.inc outputs are generated and are not hand-commented. Errata
#   manuals were not applied. Independent review has not been performed.
#
#===------------------------------------------------------------------------===#
add_llvm_component_group(PowerPC HAS_JIT)

set(LLVM_TARGET_DEFINITIONS PPC.td)

llvm_tablegen(PPCGenAsmMatcher.inc -gen-asm-matcher)
llvm_tablegen(PPCGenAsmWriter.inc -gen-asm-writer)
llvm_tablegen(PPCGenCallingConv.inc -gen-callingconv)
llvm_tablegen(PPCGenDAGISel.inc -gen-dag-isel)
llvm_tablegen(PPCGenDisassemblerTables.inc -gen-disassembler)
llvm_tablegen(PPCGenFastISel.inc -gen-fast-isel)
llvm_tablegen(PPCGenInstrInfo.inc -gen-instr-info)
llvm_tablegen(PPCGenMCCodeEmitter.inc -gen-emitter)
llvm_tablegen(PPCGenRegisterInfo.inc -gen-register-info)
llvm_tablegen(PPCGenSDNodeInfo.inc -gen-sd-node-info)
llvm_tablegen(PPCGenSubtargetInfo.inc -gen-subtarget)
llvm_tablegen(PPCGenExegesis.inc -gen-exegesis)
llvm_tablegen(PPCGenRegisterBank.inc -gen-register-bank)
llvm_tablegen(PPCGenGlobalISel.inc -gen-global-isel)

set(LLVM_TARGET_DEFINITIONS PPCOptions.td)
llvm_tablegen(PPCOptions.inc -gen-opt-parser-defs)

set(LLVM_TARGET_DEFINITIONS MCTargetDesc/PPCMCOptions.td)
llvm_tablegen(PPCMCOptions.inc -gen-opt-parser-defs)

add_public_tablegen_target(PowerPCCommonTableGen)

add_llvm_target(PowerPCCodeGen
  GISel/PPCInstructionSelector.cpp
  PPCBoolRetToInt.cpp
  PPCAsmPrinter.cpp
  PPCBranchSelector.cpp
  PPCBranchCoalescing.cpp
  PPCCallingConv.cpp
  PPCCodeGenPassBuilder.cpp
  PPCCTRLoops.cpp
  PPCCTRLoopsVerify.cpp
  PPCExpandAtomicPseudoInsts.cpp
  PPCHazardRecognizers.cpp
  PPCInstrInfo.cpp
  PPCISelDAGToDAG.cpp
  PPCISelLowering.cpp
  PPCEarlyReturn.cpp
  PPCFastISel.cpp
  PPCFrameLowering.cpp
  PPCLoopInstrFormPrep.cpp
  PPCMCInstLower.cpp
  PPCMachineFunctionInfo.cpp
  PPCMachineScheduler.cpp
  PPCMacroFusion.cpp
  PPCMIPeephole.cpp
  PPCPrepareIFuncsOnAIX.cpp
  PPCRegisterInfo.cpp
  PPCSelectionDAGInfo.cpp
  PPCSubtarget.cpp
  PPCTargetMachine.cpp
  PPCTargetObjectFile.cpp
  PPCTargetTransformInfo.cpp
  PPCTOCRegDeps.cpp
  PPCTLSDynamicCall.cpp
  PPCVLEBaseSelect.cpp
  # Implements: SRS151
  PPCVLEConversion.cpp
  PPCVLEPrepare.cpp
  PPCVLESizeReduction.cpp
  PPCVSXWACCCopy.cpp
  PPCReduceCRLogicals.cpp
  PPCVSXFMAMutate.cpp
  PPCVSXSwapRemoval.cpp
  PPCPreEmitPeephole.cpp
  PPCLowerMASSVEntries.cpp
  PPCGenScalarMASSEntries.cpp
  GISel/PPCCallLowering.cpp
  GISel/PPCRegisterBankInfo.cpp
  GISel/PPCLegalizerInfo.cpp

  LINK_COMPONENTS
  Analysis
  AsmPrinter
  BinaryFormat
  CodeGen
  CodeGenTypes
  Core
  GlobalISel
  MC
  Option
  Passes
  PowerPCDesc
  PowerPCInfo
  Scalar
  SelectionDAG
  Support
  Target
  TargetParser
  TransformUtils

  ADD_TO_COMPONENT
  PowerPC
  )

add_subdirectory(AsmParser)
add_subdirectory(Disassembler)
add_subdirectory(MCTargetDesc)
add_subdirectory(TargetInfo)
