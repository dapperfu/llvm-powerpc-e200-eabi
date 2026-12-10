//===- IntrinsicsPowerPC.td - Defines PowerPC intrinsics ---*- tablegen -*-===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//
//
// This file defines all of the PowerPC-specific intrinsics.
//
//===----------------------------------------------------------------------===//

//===----------------------------------------------------------------------===//
// Definitions for all PowerPC intrinsics.
//

// Non-altivec intrinsics.
let TargetPrefix = "ppc" in {  // All intrinsics start with "llvm.ppc.".
  // dcba/dcbf/dcbi/dcbst/dcbt/dcbz/dcbzl(PPC970) instructions.
  def int_ppc_dcba  : Intrinsic<[], [llvm_ptr_ty], []>;
  def int_ppc_dcbf : ClangBuiltin<"__builtin_dcbf">,
                      Intrinsic<[], [llvm_ptr_ty], [IntrArgMemOnly]>;
  def int_ppc_dcbfps : Intrinsic<[], [llvm_ptr_ty], [IntrArgMemOnly]>;
  def int_ppc_dcbstps : Intrinsic<[], [llvm_ptr_ty], [IntrArgMemOnly]>;
  def int_ppc_dcbi  : Intrinsic<[], [llvm_ptr_ty], []>;
  def int_ppc_dcbt_with_hint: Intrinsic<[], [llvm_ptr_ty, llvm_i32_ty],
    [IntrArgMemOnly, NoCapture<ArgIndex<0>>, ImmArg<ArgIndex<1>>]>;
  def int_ppc_dcbtst_with_hint: Intrinsic<[], [llvm_ptr_ty, llvm_i32_ty],
    [IntrArgMemOnly, NoCapture<ArgIndex<0>>, ImmArg<ArgIndex<1>>]>;
  def int_ppc_dcbzl : Intrinsic<[], [llvm_ptr_ty], []>;

  // Emit pseudo instruction as fence of instruction motion
  def int_ppc_fence : ClangBuiltin<"__builtin_ppc_fence">,
                      DefaultAttrsIntrinsic<[], [],
                                            [IntrNoMerge, IntrHasSideEffects]>;

  // Get content from current FPSCR register
  def int_ppc_readflm : ClangBuiltin<"__builtin_readflm">,
                        DefaultAttrsIntrinsic<[llvm_double_ty], [],
                                              [IntrNoMerge, IntrHasSideEffects]>;
  def int_ppc_mffsl : ClangBuiltin<"__builtin_ppc_mffsl">,
                      DefaultAttrsIntrinsic<[llvm_double_ty], [],
                                            [IntrNoMerge, IntrHasSideEffects]>;

  // Set FPSCR register, and return previous content
  def int_ppc_setflm : ClangBuiltin<"__builtin_setflm">,
                       DefaultAttrsIntrinsic<[llvm_double_ty], [llvm_double_ty],
                                             [IntrHasSideEffects]>;

  // Intrinsics for [double]word extended forms of divide instructions
  def int_ppc_divwe : ClangBuiltin<"__builtin_divwe">,
      DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty],
                            [IntrNoMem]>;
  def int_ppc_divweu : ClangBuiltin<"__builtin_divweu">,
      DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty],
                            [IntrNoMem]>;
  def int_ppc_divde : ClangBuiltin<"__builtin_divde">,
      DefaultAttrsIntrinsic<[llvm_i64_ty], [llvm_i64_ty, llvm_i64_ty],
                            [IntrNoMem]>;
  def int_ppc_divdeu : ClangBuiltin<"__builtin_divdeu">,
      DefaultAttrsIntrinsic<[llvm_i64_ty], [llvm_i64_ty, llvm_i64_ty],
                            [IntrNoMem]>;

  def int_ppc_unpack_longdouble : ClangBuiltin<"__builtin_unpack_longdouble">,
      DefaultAttrsIntrinsic<[llvm_double_ty], [llvm_ppcf128_ty, llvm_i32_ty],
                            [IntrNoMem]>;
  def int_ppc_pack_longdouble : ClangBuiltin<"__builtin_pack_longdouble">,
      DefaultAttrsIntrinsic<[llvm_ppcf128_ty], [llvm_double_ty, llvm_double_ty],
                            [IntrNoMem]>;

  // Generate a random number
  def int_ppc_darn : ClangBuiltin<"__builtin_darn">,
                     DefaultAttrsIntrinsic<[llvm_i64_ty], [],
                                           [IntrNoMerge, IntrHasSideEffects]>;
  def int_ppc_darnraw : ClangBuiltin<"__builtin_darn_raw">,
                     DefaultAttrsIntrinsic<[llvm_i64_ty], [],
                                           [IntrNoMerge, IntrHasSideEffects]>;
  def int_ppc_darn32 : ClangBuiltin<"__builtin_darn_32">,
                     DefaultAttrsIntrinsic<[llvm_i32_ty], [],
                                           [IntrNoMerge, IntrHasSideEffects]>;

  // Bit permute doubleword
  def int_ppc_bpermd : ClangBuiltin<"__builtin_bpermd">,
      DefaultAttrsIntrinsic<[llvm_i64_ty], [llvm_i64_ty, llvm_i64_ty],
                            [IntrNoMem]>;

  // Parallel Bits Deposit/Extract Doubleword Builtins.
  def int_ppc_pdepd
      : ClangBuiltin<"__builtin_pdepd">,
        DefaultAttrsIntrinsic<[llvm_i64_ty], [llvm_i64_ty, llvm_i64_ty],
                              [IntrNoMem]>;
  def int_ppc_pextd
      : ClangBuiltin<"__builtin_pextd">,
        DefaultAttrsIntrinsic<[llvm_i64_ty], [llvm_i64_ty, llvm_i64_ty],
                              [IntrNoMem]>;

  // Centrifuge Doubleword Builtin.
  def int_ppc_cfuged
      : ClangBuiltin<"__builtin_cfuged">,
        DefaultAttrsIntrinsic<[llvm_i64_ty], [llvm_i64_ty, llvm_i64_ty],
                              [IntrNoMem]>;

  // Count Leading / Trailing Zeroes under bit Mask Builtins.
  def int_ppc_cntlzdm
      : ClangBuiltin<"__builtin_cntlzdm">,
        DefaultAttrsIntrinsic<[llvm_i64_ty], [llvm_i64_ty, llvm_i64_ty],
                              [IntrNoMem]>;
  def int_ppc_cnttzdm
      : ClangBuiltin<"__builtin_cnttzdm">,
        DefaultAttrsIntrinsic<[llvm_i64_ty], [llvm_i64_ty, llvm_i64_ty],
                              [IntrNoMem]>;

  def int_ppc_truncf128_round_to_odd
      : ClangBuiltin<"__builtin_truncf128_round_to_odd">,
        DefaultAttrsIntrinsic<[llvm_double_ty], [llvm_f128_ty], [IntrNoMem]>;
  def int_ppc_sqrtf128_round_to_odd
      : ClangBuiltin<"__builtin_sqrtf128_round_to_odd">,
        DefaultAttrsIntrinsic<[llvm_f128_ty], [llvm_f128_ty], [IntrNoMem]>;
  def int_ppc_addf128_round_to_odd
      : ClangBuiltin<"__builtin_addf128_round_to_odd">,
        DefaultAttrsIntrinsic<[llvm_f128_ty], [llvm_f128_ty,llvm_f128_ty],
                              [IntrNoMem]>;
  def int_ppc_subf128_round_to_odd
      : ClangBuiltin<"__builtin_subf128_round_to_odd">,
        DefaultAttrsIntrinsic<[llvm_f128_ty], [llvm_f128_ty,llvm_f128_ty],
                              [IntrNoMem]>;
  def int_ppc_mulf128_round_to_odd
      : ClangBuiltin<"__builtin_mulf128_round_to_odd">,
        DefaultAttrsIntrinsic<[llvm_f128_ty], [llvm_f128_ty,llvm_f128_ty],
                              [IntrNoMem]>;
  def int_ppc_divf128_round_to_odd
      : ClangBuiltin<"__builtin_divf128_round_to_odd">,
        DefaultAttrsIntrinsic<[llvm_f128_ty], [llvm_f128_ty,llvm_f128_ty],
                              [IntrNoMem]>;
  def int_ppc_fmaf128_round_to_odd
      : ClangBuiltin<"__builtin_fmaf128_round_to_odd">,
        DefaultAttrsIntrinsic<[llvm_f128_ty],
                              [llvm_f128_ty,llvm_f128_ty,llvm_f128_ty],
                              [IntrNoMem]>;
  def int_ppc_scalar_extract_expq
      : ClangBuiltin<"__builtin_vsx_scalar_extract_expq">,
        DefaultAttrsIntrinsic<[llvm_i64_ty], [llvm_f128_ty], [IntrNoMem]>;
  def int_ppc_scalar_insert_exp_qp
      : ClangBuiltin<"__builtin_vsx_scalar_insert_exp_qp">,
        DefaultAttrsIntrinsic<[llvm_f128_ty], [llvm_f128_ty, llvm_i64_ty],
                              [IntrNoMem]>;

  // Intrinsics defined to maintain XL compatibility
  def int_ppc_tdw
      : ClangBuiltin<"__builtin_ppc_tdw">,
        Intrinsic <[], [llvm_i64_ty, llvm_i64_ty, llvm_i32_ty], [ImmArg<ArgIndex<2>>]>;
  def int_ppc_tw
      : ClangBuiltin<"__builtin_ppc_tw">,
        Intrinsic <[], [llvm_i32_ty, llvm_i32_ty, llvm_i32_ty], [ImmArg<ArgIndex<2>>]>;
  def int_ppc_trapd
      : ClangBuiltin<"__builtin_ppc_trapd">,
        Intrinsic <[], [llvm_i64_ty], []>;
  def int_ppc_trap
      : ClangBuiltin<"__builtin_ppc_trap">,
        Intrinsic <[], [llvm_i32_ty], []>;
  def int_ppc_fcfid
      : ClangBuiltin<"__builtin_ppc_fcfid">,
        DefaultAttrsIntrinsic<[llvm_double_ty], [llvm_double_ty], [IntrNoMem]>;
  def int_ppc_fcfud
      : ClangBuiltin<"__builtin_ppc_fcfud">,
        DefaultAttrsIntrinsic<[llvm_double_ty], [llvm_double_ty], [IntrNoMem]>;
  def int_ppc_fctid
      : ClangBuiltin<"__builtin_ppc_fctid">,
        DefaultAttrsIntrinsic<[llvm_double_ty], [llvm_double_ty], [IntrNoMem]>;
  def int_ppc_fctidz
      : ClangBuiltin<"__builtin_ppc_fctidz">,
        DefaultAttrsIntrinsic<[llvm_double_ty], [llvm_double_ty], [IntrNoMem]>;
  def int_ppc_fctiw
      : ClangBuiltin<"__builtin_ppc_fctiw">,
        DefaultAttrsIntrinsic<[llvm_double_ty], [llvm_double_ty], [IntrNoMem]>;
  def int_ppc_fctiwz
      : ClangBuiltin<"__builtin_ppc_fctiwz">,
        DefaultAttrsIntrinsic<[llvm_double_ty], [llvm_double_ty], [IntrNoMem]>;
  def int_ppc_fctudz
      : ClangBuiltin<"__builtin_ppc_fctudz">,
        DefaultAttrsIntrinsic<[llvm_double_ty], [llvm_double_ty], [IntrNoMem]>;
  def int_ppc_fctuwz
      : ClangBuiltin<"__builtin_ppc_fctuwz">,
        DefaultAttrsIntrinsic<[llvm_double_ty], [llvm_double_ty], [IntrNoMem]>;
  def int_ppc_rlwimi
      : ClangBuiltin<"__builtin_ppc_rlwimi">,
        DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty, llvm_i32_ty, llvm_i32_ty],
                              [IntrNoMem, ImmArg<ArgIndex<2>>, ImmArg<ArgIndex<3>>]>;
  def int_ppc_rlwnm
      : ClangBuiltin<"__builtin_ppc_rlwnm">,
        DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty, llvm_i32_ty],
                              [IntrNoMem, ImmArg<ArgIndex<2>>]>;
  def int_ppc_rldimi
      : DefaultAttrsIntrinsic<[llvm_i64_ty], [llvm_i64_ty, llvm_i64_ty, llvm_i32_ty, llvm_i64_ty],
                              [IntrNoMem, ImmArg<ArgIndex<2>>, ImmArg<ArgIndex<3>>]>;

  // XL compatible select functions
  // TODO: Add llvm_f128_ty support.
  def int_ppc_maxfe
      : DefaultAttrsIntrinsic<
            [llvm_ppcf128_ty],
            [llvm_ppcf128_ty, llvm_ppcf128_ty, llvm_ppcf128_ty, llvm_vararg_ty],
            [IntrNoMem]>;
  def int_ppc_maxfl
      : DefaultAttrsIntrinsic<
            [llvm_double_ty],
            [llvm_double_ty, llvm_double_ty, llvm_double_ty, llvm_vararg_ty],
            [IntrNoMem]>;
  def int_ppc_maxfs
      : DefaultAttrsIntrinsic<
            [llvm_float_ty],
            [llvm_float_ty, llvm_float_ty, llvm_float_ty, llvm_vararg_ty],
            [IntrNoMem]>;
  def int_ppc_minfe
      : DefaultAttrsIntrinsic<
            [llvm_ppcf128_ty],
            [llvm_ppcf128_ty, llvm_ppcf128_ty, llvm_ppcf128_ty, llvm_vararg_ty],
            [IntrNoMem]>;
  def int_ppc_minfl
      : DefaultAttrsIntrinsic<
            [llvm_double_ty],
            [llvm_double_ty, llvm_double_ty, llvm_double_ty, llvm_vararg_ty],
            [IntrNoMem]>;
  def int_ppc_minfs
      : DefaultAttrsIntrinsic<
            [llvm_float_ty],
            [llvm_float_ty, llvm_float_ty, llvm_float_ty, llvm_vararg_ty],
            [IntrNoMem]>;
  // Load of a value provided by the system library at a fixed address. Used for
  // accessing things like the HWCAP word provided by Glibc. The immediate
  // argument is not an address but a value defined in
  // include/llvm/TargetParser/PPCTargetParser.def. Each of the values provided
  // by Glibc is a 32-bit word.
  def int_ppc_fixed_addr_ld
      : DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty],
                              [IntrInaccessibleMemOnly, ImmArg<ArgIndex<0>>]>;

}

let TargetPrefix = "ppc" in {  // All PPC intrinsics start with "llvm.ppc.".
  /// PowerPC_Vec_Intrinsic - Base class for all altivec intrinsics.
  class PowerPC_Vec_Intrinsic<string GCCIntSuffix, list<LLVMType> ret_types,
                              list<LLVMType> param_types,
                              list<IntrinsicProperty> properties>
    : ClangBuiltin<!strconcat("__builtin_altivec_", GCCIntSuffix)>,
      DefaultAttrsIntrinsic<ret_types, param_types, properties>;

  /// PowerPC_VSX_Intrinsic - Base class for all VSX intrinsics.
  class PowerPC_VSX_Intrinsic<string GCCIntSuffix, list<LLVMType> ret_types,
                              list<LLVMType> param_types,
                              list<IntrinsicProperty> properties>
    : ClangBuiltin<!strconcat("__builtin_vsx_", GCCIntSuffix)>,
      DefaultAttrsIntrinsic<ret_types, param_types, properties>;
}

//===----------------------------------------------------------------------===//
// PowerPC MMA Intrinsic Multi Class Definitions.
//

multiclass PowerPC_MMA_ACC_Intrinsic<list<LLVMType> args> {
  def NAME: DefaultAttrsIntrinsic<[llvm_v512i1_ty], args, [IntrNoMem]>;
  def pp : DefaultAttrsIntrinsic<[llvm_v512i1_ty],
                                 !listconcat([llvm_v512i1_ty], args),
                                 [IntrNoMem]>;
  def pn : DefaultAttrsIntrinsic<[llvm_v512i1_ty],
                                 !listconcat([llvm_v512i1_ty], args),
                                 [IntrNoMem]>;
  def np : DefaultAttrsIntrinsic<[llvm_v512i1_ty],
                                 !listconcat([llvm_v512i1_ty], args),
                                 [IntrNoMem]>;
  def nn : DefaultAttrsIntrinsic<[llvm_v512i1_ty],
                                 !listconcat([llvm_v512i1_ty], args),
                                 [IntrNoMem]>;
}

multiclass PowerPC_MMA_ACC_PP_Intrinsic<list<LLVMType> args> {
  def NAME: DefaultAttrsIntrinsic<[llvm_v512i1_ty], args, [IntrNoMem]>;
  def pp : DefaultAttrsIntrinsic<[llvm_v512i1_ty],
                                 !listconcat([llvm_v512i1_ty], args),
                                 [IntrNoMem]>;
}

multiclass PowerPC_MMA_DMR_Intrinsic<list<LLVMType> args> {
  def NAME: DefaultAttrsIntrinsic<[llvm_v1024i1_ty], args, [IntrNoMem]>;
  def pp : DefaultAttrsIntrinsic<[llvm_v1024i1_ty],
                                 !listconcat([llvm_v1024i1_ty], args),
                                 [IntrNoMem]>;
  def pn : DefaultAttrsIntrinsic<[llvm_v1024i1_ty],
                                 !listconcat([llvm_v1024i1_ty], args),
                                 [IntrNoMem]>;
  def np : DefaultAttrsIntrinsic<[llvm_v1024i1_ty],
                                 !listconcat([llvm_v1024i1_ty], args),
                                 [IntrNoMem]>;
  def nn : DefaultAttrsIntrinsic<[llvm_v1024i1_ty],
                                 !listconcat([llvm_v1024i1_ty], args),
                                 [IntrNoMem]>;
}

multiclass PowerPC_MMA_DMR_PP_Intrinsic<list<LLVMType> args> {
  def NAME: DefaultAttrsIntrinsic<[llvm_v1024i1_ty], args, [IntrNoMem]>;
  def pp : DefaultAttrsIntrinsic<[llvm_v1024i1_ty],
                                 !listconcat([llvm_v1024i1_ty], args),
                                 [IntrNoMem]>;
}

//===----------------------------------------------------------------------===//
// PowerPC Altivec Intrinsic Class Definitions.
//

/// PowerPC_Vec_FF_Intrinsic - A PowerPC intrinsic that takes one v4f32
/// vector and returns one.  These intrinsics have no side effects.
class PowerPC_Vec_FF_Intrinsic<string GCCIntSuffix>
  : PowerPC_Vec_Intrinsic<GCCIntSuffix,
                          [llvm_v4f32_ty], [llvm_v4f32_ty], [IntrNoMem]>;

/// PowerPC_Vec_FFF_Intrinsic - A PowerPC intrinsic that takes two v4f32
/// vectors and returns one.  These intrinsics have no side effects.
class PowerPC_Vec_FFF_Intrinsic<string GCCIntSuffix>
  : PowerPC_Vec_Intrinsic<GCCIntSuffix,
                          [llvm_v4f32_ty], [llvm_v4f32_ty, llvm_v4f32_ty],
                          [IntrNoMem]>;

/// PowerPC_Vec_BBB_Intrinsic - A PowerPC intrinsic that takes two v16i8
/// vectors and returns one.  These intrinsics have no side effects.
class PowerPC_Vec_BBB_Intrinsic<string GCCIntSuffix>
  : PowerPC_Vec_Intrinsic<GCCIntSuffix,
                          [llvm_v16i8_ty], [llvm_v16i8_ty, llvm_v16i8_ty],
                          [IntrNoMem]>;

/// PowerPC_Vec_HHH_Intrinsic - A PowerPC intrinsic that takes two v8i16
/// vectors and returns one.  These intrinsics have no side effects.
class PowerPC_Vec_HHH_Intrinsic<string GCCIntSuffix>
  : PowerPC_Vec_Intrinsic<GCCIntSuffix,
                          [llvm_v8i16_ty], [llvm_v8i16_ty, llvm_v8i16_ty],
                          [IntrNoMem]>;

/// PowerPC_Vec_WWW_Intrinsic - A PowerPC intrinsic that takes two v4i32
/// vectors and returns one.  These intrinsics have no side effects.
class PowerPC_Vec_WWW_Intrinsic<string GCCIntSuffix>
  : PowerPC_Vec_Intrinsic<GCCIntSuffix,
                          [llvm_v4i32_ty], [llvm_v4i32_ty, llvm_v4i32_ty],
                          [IntrNoMem]>;

/// PowerPC_Vec_DDD_Intrinsic - A PowerPC intrinsic that takes two v2i64
/// vectors and returns one.  These intrinsics have no side effects.
class PowerPC_Vec_DDD_Intrinsic<string GCCIntSuffix>
  : PowerPC_Vec_Intrinsic<GCCIntSuffix,
                          [llvm_v2i64_ty], [llvm_v2i64_ty, llvm_v2i64_ty],
                          [IntrNoMem]>;

/// PowerPC_Vec_QQQ_Intrinsic - A PowerPC intrinsic that takes two v1i128
/// vectors and returns one. These intrinsics have no side effects.
class PowerPC_Vec_QQQ_Intrinsic<string GCCIntSuffix>
  : PowerPC_Vec_Intrinsic<GCCIntSuffix,
                         [llvm_v1i128_ty], [llvm_v1i128_ty, llvm_v1i128_ty],
                         [IntrNoMem]>;

/// PowerPC_Vec_QDD_Intrinsic - A PowerPC intrinsic that takes two v2i64
/// vectors and returns one v1i128. These intrinsics have no side effects.
class PowerPC_Vec_QDD_Intrinsic<string GCCIntSuffix>
  : PowerPC_Vec_Intrinsic<GCCIntSuffix,
                          [llvm_v1i128_ty], [llvm_v2i64_ty, llvm_v2i64_ty],
                          [IntrNoMem]>;

//===----------------------------------------------------------------------===//
// PowerPC VSX Intrinsic Class Definitions.
//

/// PowerPC_VSX_Vec_DDD_Intrinsic - A PowerPC intrinsic that takes two v2f64
/// vectors and returns one.  These intrinsics have no side effects.
class PowerPC_VSX_Vec_DDD_Intrinsic<string GCCIntSuffix>
  : PowerPC_VSX_Intrinsic<GCCIntSuffix,
                          [llvm_v2f64_ty], [llvm_v2f64_ty, llvm_v2f64_ty],
                          [IntrNoMem]>;

/// PowerPC_VSX_Vec_FFF_Intrinsic - A PowerPC intrinsic that takes two v4f32
/// vectors and returns one.  These intrinsics have no side effects.
class PowerPC_VSX_Vec_FFF_Intrinsic<string GCCIntSuffix>
  : PowerPC_VSX_Intrinsic<GCCIntSuffix,
                          [llvm_v4f32_ty], [llvm_v4f32_ty, llvm_v4f32_ty],
                          [IntrNoMem]>;

/// PowerPC_VSX_Sca_DDD_Intrinsic - A PowerPC intrinsic that takes two f64
/// scalars and returns one.  These intrinsics have no side effects.
class PowerPC_VSX_Sca_DDD_Intrinsic<string GCCIntSuffix>
  : PowerPC_VSX_Intrinsic<GCCIntSuffix,
                          [llvm_double_ty], [llvm_double_ty, llvm_double_ty],
                          [IntrNoMem]>;

/// PowerPC_VSX_WWW_Intrinsic - A PowerPC intrinsic that takes two v4i32
/// vectors and returns one.  These intrinsics have no side effects.
class PowerPC_VSX_WWW_Intrinsic<string GCCIntSuffix>
  : PowerPC_VSX_Intrinsic<GCCIntSuffix,
                          [llvm_v4i32_ty], [llvm_v4i32_ty, llvm_v4i32_ty],
                          [IntrNoMem]>;
//===----------------------------------------------------------------------===//
// PowerPC Altivec Intrinsic Definitions.

let TargetPrefix = "ppc" in {  // All intrinsics start with "llvm.ppc.".
  // Data Stream Control.
  def int_ppc_altivec_dss : ClangBuiltin<"__builtin_altivec_dss">,
              Intrinsic<[], [llvm_i32_ty], []>;
  def int_ppc_altivec_dssall : ClangBuiltin<"__builtin_altivec_dssall">,
              Intrinsic<[], [], []>;
  def int_ppc_altivec_dst : ClangBuiltin<"__builtin_altivec_dst">,
              Intrinsic<[],
                        [llvm_ptr_ty, llvm_i32_ty, llvm_i32_ty],
                        []>;
  def int_ppc_altivec_dstt : ClangBuiltin<"__builtin_altivec_dstt">,
              Intrinsic<[],
                        [llvm_ptr_ty, llvm_i32_ty, llvm_i32_ty],
                        []>;
  def int_ppc_altivec_dstst : ClangBuiltin<"__builtin_altivec_dstst">,
              Intrinsic<[],
                        [llvm_ptr_ty, llvm_i32_ty, llvm_i32_ty],
                        []>;
  def int_ppc_altivec_dststt : ClangBuiltin<"__builtin_altivec_dststt">,
              Intrinsic<[],
                        [llvm_ptr_ty, llvm_i32_ty, llvm_i32_ty],
                        []>;

  // VSCR access.
  def int_ppc_altivec_mfvscr : ClangBuiltin<"__builtin_altivec_mfvscr">,
              Intrinsic<[llvm_v8i16_ty], [], [IntrNoMem, IntrHasSideEffects]>;
  def int_ppc_altivec_mtvscr : ClangBuiltin<"__builtin_altivec_mtvscr">,
              Intrinsic<[], [llvm_v4i32_ty], [IntrNoMem, IntrHasSideEffects]>;


  // Loads.  These don't map directly to GCC builtins because they represent the
  // source address with a single pointer.
  def int_ppc_altivec_lvx :
      DefaultAttrsIntrinsic<[llvm_v4i32_ty], [llvm_ptr_ty],
                            [IntrReadMem, IntrArgMemOnly]>;
  def int_ppc_altivec_lvxl :
      DefaultAttrsIntrinsic<[llvm_v4i32_ty], [llvm_ptr_ty],
                            [IntrReadMem, IntrArgMemOnly]>;
  def int_ppc_altivec_lvebx :
      DefaultAttrsIntrinsic<[llvm_v16i8_ty], [llvm_ptr_ty],
                            [IntrReadMem, IntrArgMemOnly]>;
  def int_ppc_altivec_lvehx :
      DefaultAttrsIntrinsic<[llvm_v8i16_ty], [llvm_ptr_ty],
                            [IntrReadMem, IntrArgMemOnly]>;
  def int_ppc_altivec_lvewx :
      DefaultAttrsIntrinsic<[llvm_v4i32_ty], [llvm_ptr_ty],
                            [IntrReadMem, IntrArgMemOnly]>;

  // Stores.  These don't map directly to GCC builtins because they represent the
  // source address with a single pointer.
  def int_ppc_altivec_stvx :
              DefaultAttrsIntrinsic<[], [llvm_v4i32_ty, llvm_ptr_ty],
                                    [IntrWriteMem, IntrArgMemOnly]>;
  def int_ppc_altivec_stvxl :
              DefaultAttrsIntrinsic<[], [llvm_v4i32_ty, llvm_ptr_ty],
                                    [IntrWriteMem, IntrArgMemOnly]>;
  def int_ppc_altivec_stvebx :
              DefaultAttrsIntrinsic<[], [llvm_v16i8_ty, llvm_ptr_ty],
                                    [IntrWriteMem, IntrArgMemOnly]>;
  def int_ppc_altivec_stvehx :
              DefaultAttrsIntrinsic<[], [llvm_v8i16_ty, llvm_ptr_ty],
                                    [IntrWriteMem, IntrArgMemOnly]>;
  def int_ppc_altivec_stvewx :
              DefaultAttrsIntrinsic<[], [llvm_v4i32_ty, llvm_ptr_ty],
                                    [IntrWriteMem, IntrArgMemOnly]>;

  // Comparisons setting a vector.
  def int_ppc_altivec_vcmpbfp : ClangBuiltin<"__builtin_altivec_vcmpbfp">,
      DefaultAttrsIntrinsic<[llvm_v4i32_ty], [llvm_v4f32_ty, llvm_v4f32_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vcmpeqfp : ClangBuiltin<"__builtin_altivec_vcmpeqfp">,
      DefaultAttrsIntrinsic<[llvm_v4i32_ty], [llvm_v4f32_ty, llvm_v4f32_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vcmpgefp : ClangBuiltin<"__builtin_altivec_vcmpgefp">,
      DefaultAttrsIntrinsic<[llvm_v4i32_ty], [llvm_v4f32_ty, llvm_v4f32_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vcmpgtfp : ClangBuiltin<"__builtin_altivec_vcmpgtfp">,
      DefaultAttrsIntrinsic<[llvm_v4i32_ty], [llvm_v4f32_ty, llvm_v4f32_ty],
                            [IntrNoMem]>;

  def int_ppc_altivec_vcmpequd : ClangBuiltin<"__builtin_altivec_vcmpequd">,
      DefaultAttrsIntrinsic<[llvm_v2i64_ty], [llvm_v2i64_ty, llvm_v2i64_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vcmpgtsd : ClangBuiltin<"__builtin_altivec_vcmpgtsd">,
      DefaultAttrsIntrinsic<[llvm_v2i64_ty], [llvm_v2i64_ty, llvm_v2i64_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vcmpgtud : ClangBuiltin<"__builtin_altivec_vcmpgtud">,
      DefaultAttrsIntrinsic<[llvm_v2i64_ty], [llvm_v2i64_ty, llvm_v2i64_ty],
                            [IntrNoMem]>;

  def int_ppc_altivec_vcmpequw : ClangBuiltin<"__builtin_altivec_vcmpequw">,
      DefaultAttrsIntrinsic<[llvm_v4i32_ty], [llvm_v4i32_ty, llvm_v4i32_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vcmpgtsw : ClangBuiltin<"__builtin_altivec_vcmpgtsw">,
      DefaultAttrsIntrinsic<[llvm_v4i32_ty], [llvm_v4i32_ty, llvm_v4i32_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vcmpgtuw : ClangBuiltin<"__builtin_altivec_vcmpgtuw">,
      DefaultAttrsIntrinsic<[llvm_v4i32_ty], [llvm_v4i32_ty, llvm_v4i32_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vcmpnew : ClangBuiltin<"__builtin_altivec_vcmpnew">,
      DefaultAttrsIntrinsic<[llvm_v4i32_ty], [llvm_v4i32_ty, llvm_v4i32_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vcmpnezw : ClangBuiltin<"__builtin_altivec_vcmpnezw">,
      DefaultAttrsIntrinsic<[llvm_v4i32_ty], [llvm_v4i32_ty, llvm_v4i32_ty],
                            [IntrNoMem]>;

  def int_ppc_altivec_vcmpequh : ClangBuiltin<"__builtin_altivec_vcmpequh">,
      DefaultAttrsIntrinsic<[llvm_v8i16_ty], [llvm_v8i16_ty, llvm_v8i16_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vcmpgtsh : ClangBuiltin<"__builtin_altivec_vcmpgtsh">,
      DefaultAttrsIntrinsic<[llvm_v8i16_ty], [llvm_v8i16_ty, llvm_v8i16_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vcmpgtuh : ClangBuiltin<"__builtin_altivec_vcmpgtuh">,
      DefaultAttrsIntrinsic<[llvm_v8i16_ty], [llvm_v8i16_ty, llvm_v8i16_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vcmpneh : ClangBuiltin<"__builtin_altivec_vcmpneh">,
      DefaultAttrsIntrinsic<[llvm_v8i16_ty], [llvm_v8i16_ty, llvm_v8i16_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vcmpnezh : ClangBuiltin<"__builtin_altivec_vcmpnezh">,
      DefaultAttrsIntrinsic<[llvm_v8i16_ty], [llvm_v8i16_ty, llvm_v8i16_ty],
                            [IntrNoMem]>;

  def int_ppc_altivec_vcmpequb : ClangBuiltin<"__builtin_altivec_vcmpequb">,
      DefaultAttrsIntrinsic<[llvm_v16i8_ty], [llvm_v16i8_ty, llvm_v16i8_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vcmpgtsb : ClangBuiltin<"__builtin_altivec_vcmpgtsb">,
      DefaultAttrsIntrinsic<[llvm_v16i8_ty], [llvm_v16i8_ty, llvm_v16i8_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vcmpgtub : ClangBuiltin<"__builtin_altivec_vcmpgtub">,
      DefaultAttrsIntrinsic<[llvm_v16i8_ty], [llvm_v16i8_ty, llvm_v16i8_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vcmpneb : ClangBuiltin<"__builtin_altivec_vcmpneb">,
      DefaultAttrsIntrinsic<[llvm_v16i8_ty], [llvm_v16i8_ty, llvm_v16i8_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vcmpnezb : ClangBuiltin<"__builtin_altivec_vcmpnezb">,
      DefaultAttrsIntrinsic<[llvm_v16i8_ty], [llvm_v16i8_ty, llvm_v16i8_ty],
                            [IntrNoMem]>;

  def int_ppc_altivec_vcmpequq : ClangBuiltin<"__builtin_altivec_vcmpequq">,
      DefaultAttrsIntrinsic<[llvm_v1i128_ty], [llvm_v1i128_ty, llvm_v1i128_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vcmpgtsq : ClangBuiltin<"__builtin_altivec_vcmpgtsq">,
      DefaultAttrsIntrinsic<[llvm_v1i128_ty], [llvm_v1i128_ty, llvm_v1i128_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vcmpgtuq : ClangBuiltin<"__builtin_altivec_vcmpgtuq">,
      DefaultAttrsIntrinsic<[llvm_v1i128_ty], [llvm_v1i128_ty, llvm_v1i128_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vcmpequq_p : ClangBuiltin<"__builtin_altivec_vcmpequq_p">,
      DefaultAttrsIntrinsic<[llvm_i32_ty],
                            [llvm_i32_ty,llvm_v1i128_ty,llvm_v1i128_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vcmpgtsq_p : ClangBuiltin<"__builtin_altivec_vcmpgtsq_p">,
      DefaultAttrsIntrinsic<[llvm_i32_ty],
                            [llvm_i32_ty,llvm_v1i128_ty,llvm_v1i128_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vcmpgtuq_p : ClangBuiltin<"__builtin_altivec_vcmpgtuq_p">,
      DefaultAttrsIntrinsic<[llvm_i32_ty],
                            [llvm_i32_ty,llvm_v1i128_ty,llvm_v1i128_ty],
                            [IntrNoMem]>;

  // Predicate Comparisons.  The first operand specifies interpretation of CR6.
  def int_ppc_altivec_vcmpbfp_p : ClangBuiltin<"__builtin_altivec_vcmpbfp_p">,
      DefaultAttrsIntrinsic<[llvm_i32_ty],
                            [llvm_i32_ty,llvm_v4f32_ty,llvm_v4f32_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vcmpeqfp_p : ClangBuiltin<"__builtin_altivec_vcmpeqfp_p">,
      DefaultAttrsIntrinsic<[llvm_i32_ty],
                            [llvm_i32_ty,llvm_v4f32_ty,llvm_v4f32_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vcmpgefp_p : ClangBuiltin<"__builtin_altivec_vcmpgefp_p">,
      DefaultAttrsIntrinsic<[llvm_i32_ty],
                            [llvm_i32_ty,llvm_v4f32_ty,llvm_v4f32_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vcmpgtfp_p : ClangBuiltin<"__builtin_altivec_vcmpgtfp_p">,
      DefaultAttrsIntrinsic<[llvm_i32_ty],
                            [llvm_i32_ty,llvm_v4f32_ty,llvm_v4f32_ty],
                            [IntrNoMem]>;

  def int_ppc_altivec_vcmpequd_p : ClangBuiltin<"__builtin_altivec_vcmpequd_p">,
      DefaultAttrsIntrinsic<[llvm_i32_ty],
                            [llvm_i32_ty,llvm_v2i64_ty,llvm_v2i64_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vcmpgtsd_p : ClangBuiltin<"__builtin_altivec_vcmpgtsd_p">,
      DefaultAttrsIntrinsic<[llvm_i32_ty],
                            [llvm_i32_ty,llvm_v2i64_ty,llvm_v2i64_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vcmpgtud_p : ClangBuiltin<"__builtin_altivec_vcmpgtud_p">,
      DefaultAttrsIntrinsic<[llvm_i32_ty],
                            [llvm_i32_ty,llvm_v2i64_ty,llvm_v2i64_ty],
                            [IntrNoMem]>;

  def int_ppc_altivec_vcmpequw_p : ClangBuiltin<"__builtin_altivec_vcmpequw_p">,
      DefaultAttrsIntrinsic<[llvm_i32_ty],
                            [llvm_i32_ty,llvm_v4i32_ty,llvm_v4i32_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vcmpgtsw_p : ClangBuiltin<"__builtin_altivec_vcmpgtsw_p">,
      DefaultAttrsIntrinsic<[llvm_i32_ty],
                            [llvm_i32_ty,llvm_v4i32_ty,llvm_v4i32_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vcmpgtuw_p : ClangBuiltin<"__builtin_altivec_vcmpgtuw_p">,
      DefaultAttrsIntrinsic<[llvm_i32_ty],
                            [llvm_i32_ty,llvm_v4i32_ty,llvm_v4i32_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vcmpnew_p : ClangBuiltin<"__builtin_altivec_vcmpnew_p">,
      DefaultAttrsIntrinsic<[llvm_i32_ty],
                            [llvm_i32_ty,llvm_v4i32_ty,llvm_v4i32_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vcmpnezw_p : ClangBuiltin<"__builtin_altivec_vcmpnezw_p">,
      DefaultAttrsIntrinsic<[llvm_i32_ty],
                            [llvm_i32_ty,llvm_v4i32_ty,llvm_v4i32_ty],
                            [IntrNoMem]>;

  def int_ppc_altivec_vcmpequh_p : ClangBuiltin<"__builtin_altivec_vcmpequh_p">,
      DefaultAttrsIntrinsic<[llvm_i32_ty],
                            [llvm_i32_ty,llvm_v8i16_ty,llvm_v8i16_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vcmpgtsh_p : ClangBuiltin<"__builtin_altivec_vcmpgtsh_p">,
      DefaultAttrsIntrinsic<[llvm_i32_ty],
                            [llvm_i32_ty,llvm_v8i16_ty,llvm_v8i16_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vcmpgtuh_p : ClangBuiltin<"__builtin_altivec_vcmpgtuh_p">,
      DefaultAttrsIntrinsic<[llvm_i32_ty],
                            [llvm_i32_ty,llvm_v8i16_ty,llvm_v8i16_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vcmpneh_p : ClangBuiltin<"__builtin_altivec_vcmpneh_p">,
      DefaultAttrsIntrinsic<[llvm_i32_ty],
                            [llvm_i32_ty,llvm_v8i16_ty,llvm_v8i16_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vcmpnezh_p : ClangBuiltin<"__builtin_altivec_vcmpnezh_p">,
      DefaultAttrsIntrinsic<[llvm_i32_ty],
                            [llvm_i32_ty,llvm_v8i16_ty,llvm_v8i16_ty],
                            [IntrNoMem]>;

  def int_ppc_altivec_vcmpequb_p : ClangBuiltin<"__builtin_altivec_vcmpequb_p">,
      DefaultAttrsIntrinsic<[llvm_i32_ty],
                            [llvm_i32_ty,llvm_v16i8_ty,llvm_v16i8_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vcmpgtsb_p : ClangBuiltin<"__builtin_altivec_vcmpgtsb_p">,
      DefaultAttrsIntrinsic<[llvm_i32_ty],
                            [llvm_i32_ty,llvm_v16i8_ty,llvm_v16i8_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vcmpgtub_p : ClangBuiltin<"__builtin_altivec_vcmpgtub_p">,
      DefaultAttrsIntrinsic<[llvm_i32_ty],
                            [llvm_i32_ty,llvm_v16i8_ty,llvm_v16i8_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vcmpneb_p : ClangBuiltin<"__builtin_altivec_vcmpneb_p">,
      DefaultAttrsIntrinsic<[llvm_i32_ty],
                            [llvm_i32_ty,llvm_v16i8_ty,llvm_v16i8_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vcmpnezb_p : ClangBuiltin<"__builtin_altivec_vcmpnezb_p">,
      DefaultAttrsIntrinsic<[llvm_i32_ty],
                            [llvm_i32_ty,llvm_v16i8_ty,llvm_v16i8_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vclzlsbb : ClangBuiltin<"__builtin_altivec_vclzlsbb">,
      DefaultAttrsIntrinsic<[llvm_i32_ty],[llvm_v16i8_ty],[IntrNoMem]>;
  def int_ppc_altivec_vctzlsbb : ClangBuiltin<"__builtin_altivec_vctzlsbb">,
      DefaultAttrsIntrinsic<[llvm_i32_ty],[llvm_v16i8_ty],[IntrNoMem]>;
  def int_ppc_altivec_vprtybw : ClangBuiltin<"__builtin_altivec_vprtybw">,
      DefaultAttrsIntrinsic<[llvm_v4i32_ty],[llvm_v4i32_ty],[IntrNoMem]>;
  def int_ppc_altivec_vprtybd : ClangBuiltin<"__builtin_altivec_vprtybd">,
      DefaultAttrsIntrinsic<[llvm_v2i64_ty],[llvm_v2i64_ty],[IntrNoMem]>;
  def int_ppc_altivec_vprtybq : ClangBuiltin<"__builtin_altivec_vprtybq">,
      DefaultAttrsIntrinsic<[llvm_v1i128_ty],[llvm_v1i128_ty],[IntrNoMem]>;

  // BCD intrinsics.
  def int_ppc_national2packed: ClangBuiltin<"__builtin_ppc_national2packed">,
    DefaultAttrsIntrinsic<[llvm_v16i8_ty],[llvm_v16i8_ty, llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<1>>]>;
  def int_ppc_packed2national: ClangBuiltin<"__builtin_ppc_packed2national">,
    DefaultAttrsIntrinsic<[llvm_v16i8_ty],[llvm_v16i8_ty], [IntrNoMem]>;
  def int_ppc_packed2zoned: ClangBuiltin<"__builtin_ppc_packed2zoned">,
    DefaultAttrsIntrinsic<[llvm_v16i8_ty],[llvm_v16i8_ty, llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<1>>]>;
  def int_ppc_zoned2packed: ClangBuiltin<"__builtin_ppc_zoned2packed">,
    DefaultAttrsIntrinsic<[llvm_v16i8_ty],[llvm_v16i8_ty, llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<1>>]>;
  def int_ppc_cdtbcdd : ClangBuiltin<"__builtin_ppc_cdtbcd">,
    DefaultAttrsIntrinsic<[llvm_i64_ty], [llvm_i64_ty], [IntrNoMem]>;
  def int_ppc_cbcdtdd: ClangBuiltin<"__builtin_ppc_cbcdtd">,
    DefaultAttrsIntrinsic<[llvm_i64_ty], [llvm_i64_ty], [IntrNoMem]>;
  def int_ppc_addg6sd: ClangBuiltin<"__builtin_ppc_addg6s">,
    DefaultAttrsIntrinsic<[llvm_i64_ty], [llvm_i64_ty, llvm_i64_ty], [IntrNoMem]>;
  def int_ppc_cdtbcd : ClangBuiltin<"__builtin_cdtbcd">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty], [IntrNoMem]>;
  def int_ppc_cbcdtd: ClangBuiltin<"__builtin_cbcdtd">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty], [IntrNoMem]>;
  def int_ppc_addg6s: ClangBuiltin<"__builtin_addg6s">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], [IntrNoMem]>;

  // BCD Format conversion intrinsics 
  def int_ppc_bcdcopysign : ClangBuiltin<"__builtin_ppc_bcdcopysign">,
    DefaultAttrsIntrinsic<[llvm_v16i8_ty], [llvm_v16i8_ty, llvm_v16i8_ty], [IntrNoMem]>; 
  def int_ppc_bcdsetsign : ClangBuiltin<"__builtin_ppc_bcdsetsign">,
    DefaultAttrsIntrinsic<[llvm_v16i8_ty], [llvm_v16i8_ty, llvm_i32_ty], 
    [IntrNoMem, ImmArg<ArgIndex<1>>]>;

  def int_ppc_bcdshift : ClangBuiltin<"__builtin_ppc_bcdshift">,
		DefaultAttrsIntrinsic<
		[llvm_v16i8_ty], [llvm_v16i8_ty, llvm_i32_ty, llvm_i32_ty],
		[IntrNoMem, ImmArg<ArgIndex<2>>]>;

	def int_ppc_bcdshiftround : ClangBuiltin<"__builtin_ppc_bcdshiftround">,
		DefaultAttrsIntrinsic<
    [llvm_v16i8_ty], [llvm_v16i8_ty, llvm_i32_ty, llvm_i32_ty],
		[IntrNoMem, ImmArg<ArgIndex<2>>]>;

	def int_ppc_bcdtruncate : ClangBuiltin<"__builtin_ppc_bcdtruncate">,
		DefaultAttrsIntrinsic<
		[llvm_v16i8_ty], [llvm_v16i8_ty, llvm_i32_ty, llvm_i32_ty],
		[IntrNoMem, ImmArg<ArgIndex<2>>]>;

	def int_ppc_bcdunsignedtruncate : ClangBuiltin<"__builtin_ppc_bcdunsignedtruncate">,
		DefaultAttrsIntrinsic<
		[llvm_v16i8_ty], [llvm_v16i8_ty, llvm_i32_ty],
		[IntrNoMem]>;

	def int_ppc_bcdunsignedshift : ClangBuiltin<"__builtin_ppc_bcdunsignedshift">,
		DefaultAttrsIntrinsic<
		[llvm_v16i8_ty], [llvm_v16i8_ty, llvm_i32_ty],
		[IntrNoMem]>;

  def int_ppc_bcdadd : ClangBuiltin<"__builtin_ppc_bcdadd">,
    DefaultAttrsIntrinsic<
    [llvm_v16i8_ty], [llvm_v16i8_ty, llvm_v16i8_ty, llvm_i32_ty],
    [IntrNoMem, ImmArg<ArgIndex<2>>]>;
  def int_ppc_bcdadd_p : ClangBuiltin<"__builtin_ppc_bcdadd_p">,
    DefaultAttrsIntrinsic<
    [llvm_i32_ty], [llvm_i32_ty, llvm_v16i8_ty, llvm_v16i8_ty],
    [IntrNoMem, ImmArg<ArgIndex<0>>]>;
  def int_ppc_bcdsub : ClangBuiltin<"__builtin_ppc_bcdsub">,
    DefaultAttrsIntrinsic<
    [llvm_v16i8_ty], [llvm_v16i8_ty, llvm_v16i8_ty, llvm_i32_ty],
    [IntrNoMem, ImmArg<ArgIndex<2>>]>;
  def int_ppc_bcdsub_p : ClangBuiltin<"__builtin_ppc_bcdsub_p">,
    DefaultAttrsIntrinsic<
    [llvm_i32_ty], [llvm_i32_ty, llvm_v16i8_ty, llvm_v16i8_ty],
    [IntrNoMem, ImmArg<ArgIndex<0>>]>;

  // P10 Vector Extract with Mask
  def int_ppc_altivec_vextractbm : ClangBuiltin<"__builtin_altivec_vextractbm">,
      DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_v16i8_ty], [IntrNoMem]>;
  def int_ppc_altivec_vextracthm : ClangBuiltin<"__builtin_altivec_vextracthm">,
      DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_v8i16_ty], [IntrNoMem]>;
  def int_ppc_altivec_vextractwm : ClangBuiltin<"__builtin_altivec_vextractwm">,
      DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_v4i32_ty], [IntrNoMem]>;
  def int_ppc_altivec_vextractdm : ClangBuiltin<"__builtin_altivec_vextractdm">,
      DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_v2i64_ty], [IntrNoMem]>;
  def int_ppc_altivec_vextractqm : ClangBuiltin<"__builtin_altivec_vextractqm">,
      DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_v1i128_ty], [IntrNoMem]>;

  // P10 Vector Expand with Mask
  def int_ppc_altivec_vexpandbm : ClangBuiltin<"__builtin_altivec_vexpandbm">,
      DefaultAttrsIntrinsic<[llvm_v16i8_ty], [llvm_v16i8_ty], [IntrNoMem]>;
  def int_ppc_altivec_vexpandhm : ClangBuiltin<"__builtin_altivec_vexpandhm">,
      DefaultAttrsIntrinsic<[llvm_v8i16_ty], [llvm_v8i16_ty], [IntrNoMem]>;
  def int_ppc_altivec_vexpandwm : ClangBuiltin<"__builtin_altivec_vexpandwm">,
      DefaultAttrsIntrinsic<[llvm_v4i32_ty], [llvm_v4i32_ty], [IntrNoMem]>;
  def int_ppc_altivec_vexpanddm : ClangBuiltin<"__builtin_altivec_vexpanddm">,
      DefaultAttrsIntrinsic<[llvm_v2i64_ty], [llvm_v2i64_ty], [IntrNoMem]>;
  def int_ppc_altivec_vexpandqm : ClangBuiltin<"__builtin_altivec_vexpandqm">,
      DefaultAttrsIntrinsic<[llvm_v1i128_ty], [llvm_v1i128_ty], [IntrNoMem]>;

  // P10 Vector Count with Mask intrinsics.
  def int_ppc_altivec_vcntmbb : ClangBuiltin<"__builtin_altivec_vcntmbb">,
      DefaultAttrsIntrinsic<[llvm_i64_ty], [llvm_v16i8_ty, llvm_i32_ty],
                            [IntrNoMem, ImmArg<ArgIndex<1>>]>;
  def int_ppc_altivec_vcntmbh : ClangBuiltin<"__builtin_altivec_vcntmbh">,
      DefaultAttrsIntrinsic<[llvm_i64_ty], [llvm_v8i16_ty, llvm_i32_ty],
                            [IntrNoMem, ImmArg<ArgIndex<1>>]>;
  def int_ppc_altivec_vcntmbw : ClangBuiltin<"__builtin_altivec_vcntmbw">,
      DefaultAttrsIntrinsic<[llvm_i64_ty], [llvm_v4i32_ty, llvm_i32_ty],
                            [IntrNoMem, ImmArg<ArgIndex<1>>]>;
  def int_ppc_altivec_vcntmbd : ClangBuiltin<"__builtin_altivec_vcntmbd">,
      DefaultAttrsIntrinsic<[llvm_i64_ty], [llvm_v2i64_ty, llvm_i32_ty],
                            [IntrNoMem, ImmArg<ArgIndex<1>>]>;

  // P10 Move to VSR with Mask Intrinsics.
  def int_ppc_altivec_mtvsrbm : ClangBuiltin<"__builtin_altivec_mtvsrbm">,
      DefaultAttrsIntrinsic<[llvm_v16i8_ty], [llvm_i64_ty], [IntrNoMem]>;
  def int_ppc_altivec_mtvsrhm : ClangBuiltin<"__builtin_altivec_mtvsrhm">,
      DefaultAttrsIntrinsic<[llvm_v8i16_ty], [llvm_i64_ty], [IntrNoMem]>;
  def int_ppc_altivec_mtvsrwm : ClangBuiltin<"__builtin_altivec_mtvsrwm">,
      DefaultAttrsIntrinsic<[llvm_v4i32_ty], [llvm_i64_ty], [IntrNoMem]>;
  def int_ppc_altivec_mtvsrdm : ClangBuiltin<"__builtin_altivec_mtvsrdm">,
      DefaultAttrsIntrinsic<[llvm_v2i64_ty], [llvm_i64_ty], [IntrNoMem]>;
  def int_ppc_altivec_mtvsrqm : ClangBuiltin<"__builtin_altivec_mtvsrqm">,
      DefaultAttrsIntrinsic<[llvm_v1i128_ty], [llvm_i64_ty], [IntrNoMem]>;

  // P10 Vector Parallel Bits Deposit/Extract Doubleword Builtins.
  def int_ppc_altivec_vpdepd : ClangBuiltin<"__builtin_altivec_vpdepd">,
      DefaultAttrsIntrinsic<[llvm_v2i64_ty], [llvm_v2i64_ty, llvm_v2i64_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vpextd : ClangBuiltin<"__builtin_altivec_vpextd">,
      DefaultAttrsIntrinsic<[llvm_v2i64_ty], [llvm_v2i64_ty, llvm_v2i64_ty],
                            [IntrNoMem]>;

  // P10 Vector String Isolate Intrinsics.
  def int_ppc_altivec_vstribr : ClangBuiltin<"__builtin_altivec_vstribr">,
      DefaultAttrsIntrinsic<[llvm_v16i8_ty], [llvm_v16i8_ty], [IntrNoMem]>;
  def int_ppc_altivec_vstribl : ClangBuiltin<"__builtin_altivec_vstribl">,
      DefaultAttrsIntrinsic<[llvm_v16i8_ty], [llvm_v16i8_ty], [IntrNoMem]>;
  def int_ppc_altivec_vstrihr : ClangBuiltin<"__builtin_altivec_vstrihr">,
      DefaultAttrsIntrinsic<[llvm_v8i16_ty], [llvm_v8i16_ty], [IntrNoMem]>;
  def int_ppc_altivec_vstrihl : ClangBuiltin<"__builtin_altivec_vstrihl">,
      DefaultAttrsIntrinsic<[llvm_v8i16_ty], [llvm_v8i16_ty], [IntrNoMem]>;
  // Predicate Intrinsics: The first operand specifies interpretation of CR6.
  def int_ppc_altivec_vstribr_p : ClangBuiltin<"__builtin_altivec_vstribr_p">,
      DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_v16i8_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vstribl_p : ClangBuiltin<"__builtin_altivec_vstribl_p">,
      DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_v16i8_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vstrihr_p : ClangBuiltin<"__builtin_altivec_vstrihr_p">,
      DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_v8i16_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vstrihl_p : ClangBuiltin<"__builtin_altivec_vstrihl_p">,
      DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_v8i16_ty],
                            [IntrNoMem]>;

  // P10 Vector Centrifuge Builtin.
  def int_ppc_altivec_vcfuged : ClangBuiltin<"__builtin_altivec_vcfuged">,
      DefaultAttrsIntrinsic<[llvm_v2i64_ty], [llvm_v2i64_ty, llvm_v2i64_ty],
                            [IntrNoMem]>;

  // P10 Vector Gather Every Nth Bit Builtin.
  def int_ppc_altivec_vgnb : ClangBuiltin<"__builtin_altivec_vgnb">,
      DefaultAttrsIntrinsic<[llvm_i64_ty], [llvm_v1i128_ty, llvm_i32_ty],
                            [IntrNoMem, ImmArg<ArgIndex<1>>]>;

   // P10 Vector Clear Bytes
   def int_ppc_altivec_vclrlb :  ClangBuiltin<"__builtin_altivec_vclrlb">,
       DefaultAttrsIntrinsic<[llvm_v16i8_ty], [llvm_v16i8_ty, llvm_i32_ty],
                             [IntrNoMem]>;
   def int_ppc_altivec_vclrrb :  ClangBuiltin<"__builtin_altivec_vclrrb">,
       DefaultAttrsIntrinsic<[llvm_v16i8_ty], [llvm_v16i8_ty, llvm_i32_ty],
                             [IntrNoMem]>;

  // P10 Vector Shift Double Bit Immediate.
  def int_ppc_altivec_vsldbi : ClangBuiltin<"__builtin_altivec_vsldbi">,
      DefaultAttrsIntrinsic<[llvm_v16i8_ty],
                            [llvm_v16i8_ty, llvm_v16i8_ty, llvm_i32_ty],
                            [IntrNoMem, ImmArg<ArgIndex<2>>]>;
  def int_ppc_altivec_vsrdbi : ClangBuiltin<"__builtin_altivec_vsrdbi">,
      DefaultAttrsIntrinsic<[llvm_v16i8_ty],
                            [llvm_v16i8_ty, llvm_v16i8_ty, llvm_i32_ty],
                            [IntrNoMem, ImmArg<ArgIndex<2>>]>;

  // P10 Vector Insert.
  def int_ppc_altivec_vinsblx : ClangBuiltin<"__builtin_altivec_vinsblx">,
      DefaultAttrsIntrinsic<[llvm_v16i8_ty],
                            [llvm_v16i8_ty, llvm_i32_ty, llvm_i32_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vinsbrx : ClangBuiltin<"__builtin_altivec_vinsbrx">,
      DefaultAttrsIntrinsic<[llvm_v16i8_ty],
                            [llvm_v16i8_ty, llvm_i32_ty, llvm_i32_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vinshlx : ClangBuiltin<"__builtin_altivec_vinshlx">,
      DefaultAttrsIntrinsic<[llvm_v8i16_ty],
                            [llvm_v8i16_ty, llvm_i32_ty, llvm_i32_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vinshrx : ClangBuiltin<"__builtin_altivec_vinshrx">,
      DefaultAttrsIntrinsic<[llvm_v8i16_ty],
                            [llvm_v8i16_ty, llvm_i32_ty, llvm_i32_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vinswlx : ClangBuiltin<"__builtin_altivec_vinswlx">,
      DefaultAttrsIntrinsic<[llvm_v4i32_ty],
                            [llvm_v4i32_ty, llvm_i32_ty, llvm_i32_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vinswrx : ClangBuiltin<"__builtin_altivec_vinswrx">,
      DefaultAttrsIntrinsic<[llvm_v4i32_ty],
                            [llvm_v4i32_ty, llvm_i32_ty, llvm_i32_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vinsdlx : ClangBuiltin<"__builtin_altivec_vinsdlx">,
      DefaultAttrsIntrinsic<[llvm_v2i64_ty],
                            [llvm_v2i64_ty, llvm_i64_ty, llvm_i64_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vinsdrx : ClangBuiltin<"__builtin_altivec_vinsdrx">,
      DefaultAttrsIntrinsic<[llvm_v2i64_ty],
                            [llvm_v2i64_ty, llvm_i64_ty, llvm_i64_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vinsbvlx : ClangBuiltin<"__builtin_altivec_vinsbvlx">,
      DefaultAttrsIntrinsic<[llvm_v16i8_ty],
                            [llvm_v16i8_ty, llvm_i32_ty, llvm_v16i8_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vinsbvrx : ClangBuiltin<"__builtin_altivec_vinsbvrx">,
      DefaultAttrsIntrinsic<[llvm_v16i8_ty],
                            [llvm_v16i8_ty, llvm_i32_ty, llvm_v16i8_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vinshvlx : ClangBuiltin<"__builtin_altivec_vinshvlx">,
      DefaultAttrsIntrinsic<[llvm_v8i16_ty],
                            [llvm_v8i16_ty, llvm_i32_ty, llvm_v8i16_ty],
                            [IntrNoMem]>;
 def int_ppc_altivec_vinshvrx : ClangBuiltin<"__builtin_altivec_vinshvrx">,
     DefaultAttrsIntrinsic<[llvm_v8i16_ty],
                            [llvm_v8i16_ty, llvm_i32_ty, llvm_v8i16_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vinswvlx : ClangBuiltin<"__builtin_altivec_vinswvlx">,
      DefaultAttrsIntrinsic<[llvm_v4i32_ty],
                            [llvm_v4i32_ty, llvm_i32_ty, llvm_v4i32_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vinswvrx : ClangBuiltin<"__builtin_altivec_vinswvrx">,
      DefaultAttrsIntrinsic<[llvm_v4i32_ty],
                            [llvm_v4i32_ty, llvm_i32_ty, llvm_v4i32_ty],
                            [IntrNoMem]>;
  // P10 Vector Insert with immediate.
  def int_ppc_altivec_vinsw :
      DefaultAttrsIntrinsic<[llvm_v4i32_ty],
                            [llvm_v4i32_ty, llvm_i32_ty, llvm_i32_ty],
                            [IntrNoMem, ImmArg<ArgIndex<2>>]>;
  def int_ppc_altivec_vinsd :
      DefaultAttrsIntrinsic<[llvm_v2i64_ty],
                            [llvm_v2i64_ty, llvm_i64_ty, llvm_i32_ty],
                            [IntrNoMem, ImmArg<ArgIndex<2>>]>;
  // P10 Vector Extract.
  def int_ppc_altivec_vextdubvlx : ClangBuiltin<"__builtin_altivec_vextdubvlx">,
      DefaultAttrsIntrinsic<[llvm_v2i64_ty],
                            [llvm_v16i8_ty, llvm_v16i8_ty, llvm_i32_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vextdubvrx : ClangBuiltin<"__builtin_altivec_vextdubvrx">,
      DefaultAttrsIntrinsic<[llvm_v2i64_ty],
                            [llvm_v16i8_ty, llvm_v16i8_ty, llvm_i32_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vextduhvlx : ClangBuiltin<"__builtin_altivec_vextduhvlx">,
      DefaultAttrsIntrinsic<[llvm_v2i64_ty],
                            [llvm_v8i16_ty, llvm_v8i16_ty, llvm_i32_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vextduhvrx : ClangBuiltin<"__builtin_altivec_vextduhvrx">,
      DefaultAttrsIntrinsic<[llvm_v2i64_ty],
                            [llvm_v8i16_ty, llvm_v8i16_ty, llvm_i32_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vextduwvlx : ClangBuiltin<"__builtin_altivec_vextduwvlx">,
      DefaultAttrsIntrinsic<[llvm_v2i64_ty],
                            [llvm_v4i32_ty, llvm_v4i32_ty, llvm_i32_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vextduwvrx : ClangBuiltin<"__builtin_altivec_vextduwvrx">,
      DefaultAttrsIntrinsic<[llvm_v2i64_ty],
                            [llvm_v4i32_ty, llvm_v4i32_ty, llvm_i32_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vextddvlx : ClangBuiltin<"__builtin_altivec_vextddvlx">,
      DefaultAttrsIntrinsic<[llvm_v2i64_ty],
                            [llvm_v2i64_ty, llvm_v2i64_ty, llvm_i32_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vextddvrx : ClangBuiltin<"__builtin_altivec_vextddvrx">,
      DefaultAttrsIntrinsic<[llvm_v2i64_ty],
                            [llvm_v2i64_ty, llvm_v2i64_ty, llvm_i32_ty],
                            [IntrNoMem]>;
}

// Vector average.
def int_ppc_altivec_vavgsb : PowerPC_Vec_BBB_Intrinsic<"vavgsb">;
def int_ppc_altivec_vavgsh : PowerPC_Vec_HHH_Intrinsic<"vavgsh">;
def int_ppc_altivec_vavgsw : PowerPC_Vec_WWW_Intrinsic<"vavgsw">;
def int_ppc_altivec_vavgub : PowerPC_Vec_BBB_Intrinsic<"vavgub">;
def int_ppc_altivec_vavguh : PowerPC_Vec_HHH_Intrinsic<"vavguh">;
def int_ppc_altivec_vavguw : PowerPC_Vec_WWW_Intrinsic<"vavguw">;

// Vector maximum.
def int_ppc_altivec_vmaxfp : PowerPC_Vec_FFF_Intrinsic<"vmaxfp">;
def int_ppc_altivec_vmaxsb : PowerPC_Vec_BBB_Intrinsic<"vmaxsb">;
def int_ppc_altivec_vmaxsh : PowerPC_Vec_HHH_Intrinsic<"vmaxsh">;
def int_ppc_altivec_vmaxsw : PowerPC_Vec_WWW_Intrinsic<"vmaxsw">;
def int_ppc_altivec_vmaxsd : PowerPC_Vec_DDD_Intrinsic<"vmaxsd">;
def int_ppc_altivec_vmaxub : PowerPC_Vec_BBB_Intrinsic<"vmaxub">;
def int_ppc_altivec_vmaxuh : PowerPC_Vec_HHH_Intrinsic<"vmaxuh">;
def int_ppc_altivec_vmaxuw : PowerPC_Vec_WWW_Intrinsic<"vmaxuw">;
def int_ppc_altivec_vmaxud : PowerPC_Vec_DDD_Intrinsic<"vmaxud">;

// Vector minimum.
def int_ppc_altivec_vminfp : PowerPC_Vec_FFF_Intrinsic<"vminfp">;
def int_ppc_altivec_vminsb : PowerPC_Vec_BBB_Intrinsic<"vminsb">;
def int_ppc_altivec_vminsh : PowerPC_Vec_HHH_Intrinsic<"vminsh">;
def int_ppc_altivec_vminsw : PowerPC_Vec_WWW_Intrinsic<"vminsw">;
def int_ppc_altivec_vminsd : PowerPC_Vec_DDD_Intrinsic<"vminsd">;
def int_ppc_altivec_vminub : PowerPC_Vec_BBB_Intrinsic<"vminub">;
def int_ppc_altivec_vminuh : PowerPC_Vec_HHH_Intrinsic<"vminuh">;
def int_ppc_altivec_vminuw : PowerPC_Vec_WWW_Intrinsic<"vminuw">;
def int_ppc_altivec_vminud : PowerPC_Vec_DDD_Intrinsic<"vminud">;

// Saturating adds.
def int_ppc_altivec_vaddubs : PowerPC_Vec_BBB_Intrinsic<"vaddubs">;
def int_ppc_altivec_vaddsbs : PowerPC_Vec_BBB_Intrinsic<"vaddsbs">;
def int_ppc_altivec_vadduhs : PowerPC_Vec_HHH_Intrinsic<"vadduhs">;
def int_ppc_altivec_vaddshs : PowerPC_Vec_HHH_Intrinsic<"vaddshs">;
def int_ppc_altivec_vadduws : PowerPC_Vec_WWW_Intrinsic<"vadduws">;
def int_ppc_altivec_vaddsws : PowerPC_Vec_WWW_Intrinsic<"vaddsws">;
def int_ppc_altivec_vaddcuw : PowerPC_Vec_WWW_Intrinsic<"vaddcuw">;
def int_ppc_altivec_vaddcuq : PowerPC_Vec_QQQ_Intrinsic<"vaddcuq">;

// Saturating subs.
def int_ppc_altivec_vsububs : PowerPC_Vec_BBB_Intrinsic<"vsububs">;
def int_ppc_altivec_vsubsbs : PowerPC_Vec_BBB_Intrinsic<"vsubsbs">;
def int_ppc_altivec_vsubuhs : PowerPC_Vec_HHH_Intrinsic<"vsubuhs">;
def int_ppc_altivec_vsubshs : PowerPC_Vec_HHH_Intrinsic<"vsubshs">;
def int_ppc_altivec_vsubuws : PowerPC_Vec_WWW_Intrinsic<"vsubuws">;
def int_ppc_altivec_vsubsws : PowerPC_Vec_WWW_Intrinsic<"vsubsws">;
def int_ppc_altivec_vsubcuw : PowerPC_Vec_WWW_Intrinsic<"vsubcuw">;
def int_ppc_altivec_vsubcuq : PowerPC_Vec_QQQ_Intrinsic<"vsubcuq">;

let TargetPrefix = "ppc" in {  // All PPC intrinsics start with "llvm.ppc.".
  // Saturating multiply-adds.
  def int_ppc_altivec_vmhaddshs : ClangBuiltin<"__builtin_altivec_vmhaddshs">,
      DefaultAttrsIntrinsic<[llvm_v8i16_ty], [llvm_v8i16_ty,
                             llvm_v8i16_ty, llvm_v8i16_ty],
                             [IntrNoMem, IntrHasSideEffects]>;
  def int_ppc_altivec_vmhraddshs : ClangBuiltin<"__builtin_altivec_vmhraddshs">,
      DefaultAttrsIntrinsic<[llvm_v8i16_ty], [llvm_v8i16_ty,
                             llvm_v8i16_ty, llvm_v8i16_ty],
                             [IntrNoMem, IntrHasSideEffects]>;

  def int_ppc_altivec_vmaddfp : ClangBuiltin<"__builtin_altivec_vmaddfp">,
      DefaultAttrsIntrinsic<[llvm_v4f32_ty], [llvm_v4f32_ty,
                             llvm_v4f32_ty, llvm_v4f32_ty], [IntrNoMem]>;
  def int_ppc_altivec_vnmsubfp : ClangBuiltin<"__builtin_altivec_vnmsubfp">,
      DefaultAttrsIntrinsic<[llvm_v4f32_ty], [llvm_v4f32_ty,
                             llvm_v4f32_ty, llvm_v4f32_ty], [IntrNoMem]>;

  // Vector Multiply Sum Instructions.
  def int_ppc_altivec_vmsummbm : ClangBuiltin<"__builtin_altivec_vmsummbm">,
      DefaultAttrsIntrinsic<[llvm_v4i32_ty], [llvm_v16i8_ty, llvm_v16i8_ty,
                             llvm_v4i32_ty], [IntrNoMem]>;
  def int_ppc_altivec_vmsumshm : ClangBuiltin<"__builtin_altivec_vmsumshm">,
      DefaultAttrsIntrinsic<[llvm_v4i32_ty], [llvm_v8i16_ty, llvm_v8i16_ty,
                             llvm_v4i32_ty], [IntrNoMem]>;
  def int_ppc_altivec_vmsumshs : ClangBuiltin<"__builtin_altivec_vmsumshs">,
      DefaultAttrsIntrinsic<[llvm_v4i32_ty], [llvm_v8i16_ty, llvm_v8i16_ty,
                             llvm_v4i32_ty], [IntrNoMem, IntrHasSideEffects]>;
  def int_ppc_altivec_vmsumubm : ClangBuiltin<"__builtin_altivec_vmsumubm">,
      DefaultAttrsIntrinsic<[llvm_v4i32_ty], [llvm_v16i8_ty, llvm_v16i8_ty,
                             llvm_v4i32_ty], [IntrNoMem]>;
  def int_ppc_altivec_vmsumuhm : ClangBuiltin<"__builtin_altivec_vmsumuhm">,
      DefaultAttrsIntrinsic<[llvm_v4i32_ty], [llvm_v8i16_ty, llvm_v8i16_ty,
                             llvm_v4i32_ty], [IntrNoMem]>;
  def int_ppc_altivec_vmsumudm : ClangBuiltin<"__builtin_altivec_vmsumudm">,
      DefaultAttrsIntrinsic<[llvm_v1i128_ty], [llvm_v2i64_ty, llvm_v2i64_ty,
                             llvm_v1i128_ty], [IntrNoMem]>;
  def int_ppc_altivec_vmsumuhs : ClangBuiltin<"__builtin_altivec_vmsumuhs">,
      DefaultAttrsIntrinsic<[llvm_v4i32_ty], [llvm_v8i16_ty, llvm_v8i16_ty,
                             llvm_v4i32_ty], [IntrNoMem, IntrHasSideEffects]>;
  def int_ppc_altivec_vmsumcud : ClangBuiltin<"__builtin_altivec_vmsumcud">,
      DefaultAttrsIntrinsic<[llvm_v1i128_ty],
                            [llvm_v2i64_ty, llvm_v2i64_ty, llvm_v1i128_ty],
                            [IntrNoMem]>;

  // Vector Multiply Instructions.
  def int_ppc_altivec_vmulesb : ClangBuiltin<"__builtin_altivec_vmulesb">,
      DefaultAttrsIntrinsic<[llvm_v8i16_ty], [llvm_v16i8_ty, llvm_v16i8_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vmulesh : ClangBuiltin<"__builtin_altivec_vmulesh">,
      DefaultAttrsIntrinsic<[llvm_v4i32_ty], [llvm_v8i16_ty, llvm_v8i16_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vmulesw : ClangBuiltin<"__builtin_altivec_vmulesw">,
      DefaultAttrsIntrinsic<[llvm_v2i64_ty], [llvm_v4i32_ty, llvm_v4i32_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vmulesd : PowerPC_Vec_QDD_Intrinsic<"vmulesd">;
  def int_ppc_altivec_vmuleub : ClangBuiltin<"__builtin_altivec_vmuleub">,
      DefaultAttrsIntrinsic<[llvm_v8i16_ty], [llvm_v16i8_ty, llvm_v16i8_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vmuleuh : ClangBuiltin<"__builtin_altivec_vmuleuh">,
      DefaultAttrsIntrinsic<[llvm_v4i32_ty], [llvm_v8i16_ty, llvm_v8i16_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vmuleuw : ClangBuiltin<"__builtin_altivec_vmuleuw">,
      DefaultAttrsIntrinsic<[llvm_v2i64_ty], [llvm_v4i32_ty, llvm_v4i32_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vmuleud : PowerPC_Vec_QDD_Intrinsic<"vmuleud">;

  def int_ppc_altivec_vmulosb : ClangBuiltin<"__builtin_altivec_vmulosb">,
      DefaultAttrsIntrinsic<[llvm_v8i16_ty], [llvm_v16i8_ty, llvm_v16i8_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vmulosh : ClangBuiltin<"__builtin_altivec_vmulosh">,
      DefaultAttrsIntrinsic<[llvm_v4i32_ty], [llvm_v8i16_ty, llvm_v8i16_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vmulosw : ClangBuiltin<"__builtin_altivec_vmulosw">,
      DefaultAttrsIntrinsic<[llvm_v2i64_ty], [llvm_v4i32_ty, llvm_v4i32_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vmulosd : PowerPC_Vec_QDD_Intrinsic<"vmulosd">;
  def int_ppc_altivec_vmuloub : ClangBuiltin<"__builtin_altivec_vmuloub">,
      DefaultAttrsIntrinsic<[llvm_v8i16_ty], [llvm_v16i8_ty, llvm_v16i8_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vmulouh : ClangBuiltin<"__builtin_altivec_vmulouh">,
      DefaultAttrsIntrinsic<[llvm_v4i32_ty], [llvm_v8i16_ty, llvm_v8i16_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vmulouw : ClangBuiltin<"__builtin_altivec_vmulouw">,
      DefaultAttrsIntrinsic<[llvm_v2i64_ty], [llvm_v4i32_ty, llvm_v4i32_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vmuloud : PowerPC_Vec_QDD_Intrinsic<"vmuloud">;

  // Vector Sum Instructions.
  def int_ppc_altivec_vsumsws : ClangBuiltin<"__builtin_altivec_vsumsws">,
      DefaultAttrsIntrinsic<[llvm_v4i32_ty], [llvm_v4i32_ty, llvm_v4i32_ty],
                            [IntrNoMem, IntrHasSideEffects]>;
  def int_ppc_altivec_vsum2sws : ClangBuiltin<"__builtin_altivec_vsum2sws">,
      DefaultAttrsIntrinsic<[llvm_v4i32_ty], [llvm_v4i32_ty, llvm_v4i32_ty],
                            [IntrNoMem, IntrHasSideEffects]>;
  def int_ppc_altivec_vsum4sbs : ClangBuiltin<"__builtin_altivec_vsum4sbs">,
      DefaultAttrsIntrinsic<[llvm_v4i32_ty], [llvm_v16i8_ty, llvm_v4i32_ty],
                            [IntrNoMem, IntrHasSideEffects]>;
  def int_ppc_altivec_vsum4shs : ClangBuiltin<"__builtin_altivec_vsum4shs">,
      DefaultAttrsIntrinsic<[llvm_v4i32_ty], [llvm_v8i16_ty, llvm_v4i32_ty],
                            [IntrNoMem, IntrHasSideEffects]>;
  def int_ppc_altivec_vsum4ubs : ClangBuiltin<"__builtin_altivec_vsum4ubs">,
      DefaultAttrsIntrinsic<[llvm_v4i32_ty], [llvm_v16i8_ty, llvm_v4i32_ty],
                            [IntrNoMem, IntrHasSideEffects]>;

  // Vector Sign Extension Instructions
  def int_ppc_altivec_vextsb2w : ClangBuiltin<"__builtin_altivec_vextsb2w">,
      DefaultAttrsIntrinsic<[llvm_v4i32_ty], [llvm_v16i8_ty], [IntrNoMem]>;
  def int_ppc_altivec_vextsb2d : ClangBuiltin<"__builtin_altivec_vextsb2d">,
      DefaultAttrsIntrinsic<[llvm_v2i64_ty], [llvm_v16i8_ty], [IntrNoMem]>;
  def int_ppc_altivec_vextsh2w : ClangBuiltin<"__builtin_altivec_vextsh2w">,
      DefaultAttrsIntrinsic<[llvm_v4i32_ty], [llvm_v8i16_ty], [IntrNoMem]>;
  def int_ppc_altivec_vextsh2d : ClangBuiltin<"__builtin_altivec_vextsh2d">,
      DefaultAttrsIntrinsic<[llvm_v2i64_ty], [llvm_v8i16_ty], [IntrNoMem]>;
  def int_ppc_altivec_vextsw2d : ClangBuiltin<"__builtin_altivec_vextsw2d">,
      DefaultAttrsIntrinsic<[llvm_v2i64_ty], [llvm_v4i32_ty], [IntrNoMem]>;
  def int_ppc_altivec_vextsd2q : ClangBuiltin<"__builtin_altivec_vextsd2q">,
      DefaultAttrsIntrinsic<[llvm_v1i128_ty], [llvm_v2i64_ty], [IntrNoMem]>;

  // Other multiplies.
  def int_ppc_altivec_vmladduhm : ClangBuiltin<"__builtin_altivec_vmladduhm">,
      DefaultAttrsIntrinsic<[llvm_v8i16_ty], [llvm_v8i16_ty, llvm_v8i16_ty,
                             llvm_v8i16_ty], [IntrNoMem]>;

  // Packs.
  def int_ppc_altivec_vpkpx : ClangBuiltin<"__builtin_altivec_vpkpx">,
      DefaultAttrsIntrinsic<[llvm_v8i16_ty], [llvm_v4i32_ty, llvm_v4i32_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vpkshss : ClangBuiltin<"__builtin_altivec_vpkshss">,
      DefaultAttrsIntrinsic<[llvm_v16i8_ty], [llvm_v8i16_ty, llvm_v8i16_ty],
                            [IntrNoMem, IntrHasSideEffects]>;
  def int_ppc_altivec_vpkshus : ClangBuiltin<"__builtin_altivec_vpkshus">,
      DefaultAttrsIntrinsic<[llvm_v16i8_ty], [llvm_v8i16_ty, llvm_v8i16_ty],
                            [IntrNoMem, IntrHasSideEffects]>;
  def int_ppc_altivec_vpkswss : ClangBuiltin<"__builtin_altivec_vpkswss">,
      DefaultAttrsIntrinsic<[llvm_v8i16_ty], [llvm_v4i32_ty, llvm_v4i32_ty],
                            [IntrNoMem, IntrHasSideEffects]>;
  def int_ppc_altivec_vpkswus : ClangBuiltin<"__builtin_altivec_vpkswus">,
      DefaultAttrsIntrinsic<[llvm_v8i16_ty], [llvm_v4i32_ty, llvm_v4i32_ty],
                            [IntrNoMem, IntrHasSideEffects]>;
  def int_ppc_altivec_vpksdss : ClangBuiltin<"__builtin_altivec_vpksdss">,
      DefaultAttrsIntrinsic<[llvm_v4i32_ty], [llvm_v2i64_ty, llvm_v2i64_ty],
                            [IntrNoMem, IntrHasSideEffects]>;
  def int_ppc_altivec_vpksdus : ClangBuiltin<"__builtin_altivec_vpksdus">,
      DefaultAttrsIntrinsic<[llvm_v4i32_ty], [llvm_v2i64_ty, llvm_v2i64_ty],
                            [IntrNoMem, IntrHasSideEffects]>;
  // vpkuhum is lowered to a shuffle.
  def int_ppc_altivec_vpkuhus : ClangBuiltin<"__builtin_altivec_vpkuhus">,
      DefaultAttrsIntrinsic<[llvm_v16i8_ty], [llvm_v8i16_ty, llvm_v8i16_ty],
                            [IntrNoMem, IntrHasSideEffects]>;
  // vpkuwum is lowered to a shuffle.
  def int_ppc_altivec_vpkuwus : ClangBuiltin<"__builtin_altivec_vpkuwus">,
      DefaultAttrsIntrinsic<[llvm_v8i16_ty], [llvm_v4i32_ty, llvm_v4i32_ty],
                            [IntrNoMem, IntrHasSideEffects]>;
  // vpkudum is lowered to a shuffle.
  def int_ppc_altivec_vpkudus : ClangBuiltin<"__builtin_altivec_vpkudus">,
      DefaultAttrsIntrinsic<[llvm_v4i32_ty], [llvm_v2i64_ty, llvm_v2i64_ty],
                            [IntrNoMem, IntrHasSideEffects]>;

  // Unpacks.
  def int_ppc_altivec_vupkhpx : ClangBuiltin<"__builtin_altivec_vupkhpx">,
      DefaultAttrsIntrinsic<[llvm_v4i32_ty], [llvm_v8i16_ty], [IntrNoMem]>;
  def int_ppc_altivec_vupkhsb : ClangBuiltin<"__builtin_altivec_vupkhsb">,
      DefaultAttrsIntrinsic<[llvm_v8i16_ty], [llvm_v16i8_ty], [IntrNoMem]>;
  def int_ppc_altivec_vupkhsh : ClangBuiltin<"__builtin_altivec_vupkhsh">,
      DefaultAttrsIntrinsic<[llvm_v4i32_ty], [llvm_v8i16_ty], [IntrNoMem]>;
  def int_ppc_altivec_vupkhsw : ClangBuiltin<"__builtin_altivec_vupkhsw">,
      DefaultAttrsIntrinsic<[llvm_v2i64_ty], [llvm_v4i32_ty], [IntrNoMem]>;
  def int_ppc_altivec_vupklpx : ClangBuiltin<"__builtin_altivec_vupklpx">,
      DefaultAttrsIntrinsic<[llvm_v4i32_ty], [llvm_v8i16_ty], [IntrNoMem]>;
  def int_ppc_altivec_vupklsb : ClangBuiltin<"__builtin_altivec_vupklsb">,
      DefaultAttrsIntrinsic<[llvm_v8i16_ty], [llvm_v16i8_ty], [IntrNoMem]>;
  def int_ppc_altivec_vupklsh : ClangBuiltin<"__builtin_altivec_vupklsh">,
      DefaultAttrsIntrinsic<[llvm_v4i32_ty], [llvm_v8i16_ty], [IntrNoMem]>;
  def int_ppc_altivec_vupklsw : ClangBuiltin<"__builtin_altivec_vupklsw">,
      DefaultAttrsIntrinsic<[llvm_v2i64_ty], [llvm_v4i32_ty], [IntrNoMem]>;


  // FP <-> integer conversion.
  def int_ppc_altivec_vcfsx : ClangBuiltin<"__builtin_altivec_vcfsx">,
      DefaultAttrsIntrinsic<[llvm_v4f32_ty], [llvm_v4i32_ty, llvm_i32_ty],
                            [IntrNoMem, ImmArg<ArgIndex<1>>]>;
  def int_ppc_altivec_vcfux : ClangBuiltin<"__builtin_altivec_vcfux">,
      DefaultAttrsIntrinsic<[llvm_v4f32_ty], [llvm_v4i32_ty, llvm_i32_ty],
                            [IntrNoMem, ImmArg<ArgIndex<1>>]>;
  def int_ppc_altivec_vctsxs : ClangBuiltin<"__builtin_altivec_vctsxs">,
      DefaultAttrsIntrinsic<[llvm_v4i32_ty], [llvm_v4f32_ty, llvm_i32_ty],
                            [IntrNoMem, ImmArg<ArgIndex<1>>]>;
  def int_ppc_altivec_vctuxs : ClangBuiltin<"__builtin_altivec_vctuxs">,
      DefaultAttrsIntrinsic<[llvm_v4i32_ty], [llvm_v4f32_ty, llvm_i32_ty],
                            [IntrNoMem, ImmArg<ArgIndex<1>>]>;

  def int_ppc_altivec_vrfim : ClangBuiltin<"__builtin_altivec_vrfim">,
      DefaultAttrsIntrinsic<[llvm_v4f32_ty], [llvm_v4f32_ty], [IntrNoMem]>;
  def int_ppc_altivec_vrfin : ClangBuiltin<"__builtin_altivec_vrfin">,
      DefaultAttrsIntrinsic<[llvm_v4f32_ty], [llvm_v4f32_ty], [IntrNoMem]>;
  def int_ppc_altivec_vrfip : ClangBuiltin<"__builtin_altivec_vrfip">,
      DefaultAttrsIntrinsic<[llvm_v4f32_ty], [llvm_v4f32_ty], [IntrNoMem]>;
  def int_ppc_altivec_vrfiz : ClangBuiltin<"__builtin_altivec_vrfiz">,
      DefaultAttrsIntrinsic<[llvm_v4f32_ty], [llvm_v4f32_ty], [IntrNoMem]>;

  // Add Extended Quadword
  def int_ppc_altivec_vaddeuqm : ClangBuiltin<"__builtin_altivec_vaddeuqm">,
      DefaultAttrsIntrinsic<[llvm_v1i128_ty],
                            [llvm_v1i128_ty, llvm_v1i128_ty, llvm_v1i128_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vaddecuq : ClangBuiltin<"__builtin_altivec_vaddecuq">,
      DefaultAttrsIntrinsic<[llvm_v1i128_ty],
                            [llvm_v1i128_ty, llvm_v1i128_ty, llvm_v1i128_ty],
                            [IntrNoMem]>;

  // Sub Extended Quadword
  def int_ppc_altivec_vsubeuqm : ClangBuiltin<"__builtin_altivec_vsubeuqm">,
      DefaultAttrsIntrinsic<[llvm_v1i128_ty],
                            [llvm_v1i128_ty, llvm_v1i128_ty, llvm_v1i128_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vsubecuq : ClangBuiltin<"__builtin_altivec_vsubecuq">,
      DefaultAttrsIntrinsic<[llvm_v1i128_ty],
                            [llvm_v1i128_ty, llvm_v1i128_ty, llvm_v1i128_ty],
                            [IntrNoMem]>;

  // P10 Vector Count Leading / Trailing Zeroes under bit Mask Builtins.
  def int_ppc_altivec_vclzdm : ClangBuiltin<"__builtin_altivec_vclzdm">,
      DefaultAttrsIntrinsic<[llvm_v2i64_ty], [llvm_v2i64_ty, llvm_v2i64_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vctzdm : ClangBuiltin<"__builtin_altivec_vctzdm">,
      DefaultAttrsIntrinsic<[llvm_v2i64_ty], [llvm_v2i64_ty, llvm_v2i64_ty],
                            [IntrNoMem]>;
}

def int_ppc_altivec_vsl   : PowerPC_Vec_WWW_Intrinsic<"vsl">;
def int_ppc_altivec_vslo  : PowerPC_Vec_WWW_Intrinsic<"vslo">;

def int_ppc_altivec_vslb  : PowerPC_Vec_BBB_Intrinsic<"vslb">;
def int_ppc_altivec_vslv  : PowerPC_Vec_BBB_Intrinsic<"vslv">;
def int_ppc_altivec_vsrv  : PowerPC_Vec_BBB_Intrinsic<"vsrv">;
def int_ppc_altivec_vslh  : PowerPC_Vec_HHH_Intrinsic<"vslh">;
def int_ppc_altivec_vslw  : PowerPC_Vec_WWW_Intrinsic<"vslw">;

// Right Shifts.
def int_ppc_altivec_vsr   : PowerPC_Vec_WWW_Intrinsic<"vsr">;
def int_ppc_altivec_vsro  : PowerPC_Vec_WWW_Intrinsic<"vsro">;

def int_ppc_altivec_vsrb  : PowerPC_Vec_BBB_Intrinsic<"vsrb">;
def int_ppc_altivec_vsrh  : PowerPC_Vec_HHH_Intrinsic<"vsrh">;
def int_ppc_altivec_vsrw  : PowerPC_Vec_WWW_Intrinsic<"vsrw">;
def int_ppc_altivec_vsrab : PowerPC_Vec_BBB_Intrinsic<"vsrab">;
def int_ppc_altivec_vsrah : PowerPC_Vec_HHH_Intrinsic<"vsrah">;
def int_ppc_altivec_vsraw : PowerPC_Vec_WWW_Intrinsic<"vsraw">;

// Rotates.
def int_ppc_altivec_vrlb  : PowerPC_Vec_BBB_Intrinsic<"vrlb">;
def int_ppc_altivec_vrlh  : PowerPC_Vec_HHH_Intrinsic<"vrlh">;
def int_ppc_altivec_vrlw  : PowerPC_Vec_WWW_Intrinsic<"vrlw">;
def int_ppc_vsx_xvrlw     : PowerPC_VSX_WWW_Intrinsic<"xvrlw">;
def int_ppc_altivec_vrld  : PowerPC_Vec_DDD_Intrinsic<"vrld">;

let TargetPrefix = "ppc" in {  // All PPC intrinsics start with "llvm.ppc.".
  // Miscellaneous.
  def int_ppc_altivec_lvsl :
      DefaultAttrsIntrinsic<[llvm_v16i8_ty], [llvm_ptr_ty], [IntrNoMem]>;
  def int_ppc_altivec_lvsr :
      DefaultAttrsIntrinsic<[llvm_v16i8_ty], [llvm_ptr_ty], [IntrNoMem]>;

  def int_ppc_altivec_vperm : ClangBuiltin<"__builtin_altivec_vperm_4si">,
      DefaultAttrsIntrinsic<[llvm_v4i32_ty], [llvm_v4i32_ty,
                             llvm_v4i32_ty, llvm_v16i8_ty], [IntrNoMem]>;
  def int_ppc_altivec_vsel : ClangBuiltin<"__builtin_altivec_vsel_4si">,
      DefaultAttrsIntrinsic<[llvm_v4i32_ty], [llvm_v4i32_ty,
                             llvm_v4i32_ty, llvm_v4i32_ty], [IntrNoMem]>;
  def int_ppc_altivec_vgbbd : ClangBuiltin<"__builtin_altivec_vgbbd">,
      DefaultAttrsIntrinsic<[llvm_v16i8_ty], [llvm_v16i8_ty], [IntrNoMem]>;
  def int_ppc_altivec_vbpermq : ClangBuiltin<"__builtin_altivec_vbpermq">,
      DefaultAttrsIntrinsic<[llvm_v2i64_ty], [llvm_v16i8_ty, llvm_v16i8_ty],
                            [IntrNoMem]>;
  def int_ppc_altivec_vbpermd : ClangBuiltin<"__builtin_altivec_vbpermd">,
      DefaultAttrsIntrinsic<[llvm_v2i64_ty], [llvm_v2i64_ty, llvm_v16i8_ty],
                            [IntrNoMem]>;
}

def int_ppc_altivec_vexptefp  : PowerPC_Vec_FF_Intrinsic<"vexptefp">;
def int_ppc_altivec_vlogefp   : PowerPC_Vec_FF_Intrinsic<"vlogefp">;
def int_ppc_altivec_vrefp     : PowerPC_Vec_FF_Intrinsic<"vrefp">;
def int_ppc_altivec_vrsqrtefp : PowerPC_Vec_FF_Intrinsic<"vrsqrtefp">;

// Power8 Intrinsics
// Crypto
let TargetPrefix = "ppc" in {  // All PPC intrinsics start with "llvm.ppc.".
  def int_ppc_altivec_crypto_vsbox :
      ClangBuiltin<"__builtin_altivec_crypto_vsbox">,
      DefaultAttrsIntrinsic<[llvm_v2i64_ty], [llvm_v2i64_ty], [IntrNoMem]>;
  def int_ppc_altivec_crypto_vpermxor :
      ClangBuiltin<"__builtin_altivec_crypto_vpermxor">,
      DefaultAttrsIntrinsic<[llvm_v16i8_ty], [llvm_v16i8_ty, llvm_v16i8_ty,
                             llvm_v16i8_ty], [IntrNoMem]>;
  def int_ppc_altivec_crypto_vpermxor_be :
      ClangBuiltin<"__builtin_altivec_crypto_vpermxor_be">,
      DefaultAttrsIntrinsic<[llvm_v16i8_ty], [llvm_v16i8_ty, llvm_v16i8_ty,
                             llvm_v16i8_ty], [IntrNoMem]>;

def int_ppc_altivec_crypto_vshasigmad :
    ClangBuiltin<"__builtin_altivec_crypto_vshasigmad">,
    DefaultAttrsIntrinsic<[llvm_v2i64_ty], [llvm_v2i64_ty, llvm_i32_ty,
                           llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<1>>,
                           ImmArg<ArgIndex<2>>]>;
def int_ppc_altivec_crypto_vshasigmaw :
    ClangBuiltin<"__builtin_altivec_crypto_vshasigmaw">,
    DefaultAttrsIntrinsic<[llvm_v4i32_ty], [llvm_v4i32_ty, llvm_i32_ty,
                           llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<1>>,
                           ImmArg<ArgIndex<2>>]>;
}
def int_ppc_altivec_crypto_vcipher :
            PowerPC_Vec_DDD_Intrinsic<"crypto_vcipher">;
def int_ppc_altivec_crypto_vcipherlast :
            PowerPC_Vec_DDD_Intrinsic<"crypto_vcipherlast">;
def int_ppc_altivec_crypto_vncipher :
            PowerPC_Vec_DDD_Intrinsic<"crypto_vncipher">;
def int_ppc_altivec_crypto_vncipherlast :
            PowerPC_Vec_DDD_Intrinsic<"crypto_vncipherlast">;
def int_ppc_altivec_crypto_vpmsumb :
            PowerPC_Vec_BBB_Intrinsic<"crypto_vpmsumb">;
def int_ppc_altivec_crypto_vpmsumh :
            PowerPC_Vec_HHH_Intrinsic<"crypto_vpmsumh">;
def int_ppc_altivec_crypto_vpmsumw :
            PowerPC_Vec_WWW_Intrinsic<"crypto_vpmsumw">;
def int_ppc_altivec_crypto_vpmsumd :
            PowerPC_Vec_DDD_Intrinsic<"crypto_vpmsumd">;

// Absolute Difference intrinsics
def int_ppc_altivec_vabsdub : PowerPC_Vec_BBB_Intrinsic<"vabsdub">;
def int_ppc_altivec_vabsduh : PowerPC_Vec_HHH_Intrinsic<"vabsduh">;
def int_ppc_altivec_vabsduw : PowerPC_Vec_WWW_Intrinsic<"vabsduw">;

// Vector rotates
def int_ppc_altivec_vrlwnm :
      PowerPC_Vec_Intrinsic<"vrlwnm", [llvm_v4i32_ty],
                            [llvm_v4i32_ty, llvm_v4i32_ty], [IntrNoMem]>;
def int_ppc_altivec_vrlwmi :
      PowerPC_Vec_Intrinsic<"vrlwmi", [llvm_v4i32_ty],
                            [llvm_v4i32_ty, llvm_v4i32_ty, llvm_v4i32_ty],
                            [IntrNoMem]>;
def int_ppc_altivec_vrldnm :
      PowerPC_Vec_Intrinsic<"vrldnm", [llvm_v2i64_ty],
                            [llvm_v2i64_ty, llvm_v2i64_ty], [IntrNoMem]>;
def int_ppc_altivec_vrldmi :
      PowerPC_Vec_Intrinsic<"vrldmi", [llvm_v2i64_ty],
                            [llvm_v2i64_ty, llvm_v2i64_ty, llvm_v2i64_ty],
                            [IntrNoMem]>;

def int_ppc_altivec_vrlqnm :
      PowerPC_Vec_Intrinsic<"vrlqnm", [llvm_v1i128_ty],
                           [llvm_v1i128_ty, llvm_v1i128_ty],
                            [IntrNoMem]>;
def int_ppc_altivec_vrlqmi :
      PowerPC_Vec_Intrinsic<"vrlqmi", [llvm_v1i128_ty],
                            [llvm_v1i128_ty, llvm_v1i128_ty, llvm_v1i128_ty],
                            [IntrNoMem]>;

// Vector Divide Extended Intrinsics.
def int_ppc_altivec_vdivesw : PowerPC_Vec_WWW_Intrinsic<"vdivesw">;
def int_ppc_altivec_vdiveuw : PowerPC_Vec_WWW_Intrinsic<"vdiveuw">;
def int_ppc_altivec_vdivesd : PowerPC_Vec_DDD_Intrinsic<"vdivesd">;
def int_ppc_altivec_vdiveud : PowerPC_Vec_DDD_Intrinsic<"vdiveud">;
def int_ppc_altivec_vdivesq : PowerPC_Vec_QQQ_Intrinsic<"vdivesq">;
def int_ppc_altivec_vdiveuq : PowerPC_Vec_QQQ_Intrinsic<"vdiveuq">;

// Vector Multiply High Intrinsics.
def int_ppc_altivec_vmulhsw : PowerPC_Vec_WWW_Intrinsic<"vmulhsw">;
def int_ppc_altivec_vmulhuw : PowerPC_Vec_WWW_Intrinsic<"vmulhuw">;
def int_ppc_altivec_vmulhsd : PowerPC_Vec_DDD_Intrinsic<"vmulhsd">;
def int_ppc_altivec_vmulhud : PowerPC_Vec_DDD_Intrinsic<"vmulhud">;

// Deeply Compressed Weights Intrinsics.
def int_ppc_altivec_vucmprhn : PowerPC_Vec_BBB_Intrinsic<"vucmprhn">;
def int_ppc_altivec_vucmprln : PowerPC_Vec_BBB_Intrinsic<"vucmprln">;
def int_ppc_altivec_vucmprhb : PowerPC_Vec_BBB_Intrinsic<"vucmprhb">;
def int_ppc_altivec_vucmprlb : PowerPC_Vec_BBB_Intrinsic<"vucmprlb">;
def int_ppc_altivec_vucmprhh : PowerPC_Vec_BBB_Intrinsic<"vucmprhh">;
def int_ppc_altivec_vucmprlh : PowerPC_Vec_BBB_Intrinsic<"vucmprlh">;
def int_ppc_altivec_vupkhsntob :
    PowerPC_Vec_Intrinsic<"vupkhsntob", [llvm_v16i8_ty],
                          [llvm_v16i8_ty], [IntrNoMem]>;
def int_ppc_altivec_vupklsntob :
    PowerPC_Vec_Intrinsic<"vupklsntob", [llvm_v16i8_ty],
                          [llvm_v16i8_ty], [IntrNoMem]>;
def int_ppc_altivec_vupkint4tobf16 :
    PowerPC_Vec_Intrinsic<"vupkint4tobf16", [llvm_v16i8_ty],
                          [llvm_v16i8_ty, llvm_i32_ty],
                          [IntrNoMem, ImmArg<ArgIndex<1>>]>;
def int_ppc_altivec_vupkint8tobf16 :
    PowerPC_Vec_Intrinsic<"vupkint8tobf16", [llvm_v16i8_ty],
                          [llvm_v16i8_ty, llvm_i32_ty],
                          [IntrNoMem, ImmArg<ArgIndex<1>>]>;
def int_ppc_altivec_vupkint4tofp32 :
    PowerPC_Vec_Intrinsic<"vupkint4tofp32", [llvm_v16i8_ty],
                          [llvm_v16i8_ty, llvm_i32_ty],
                          [IntrNoMem, ImmArg<ArgIndex<1>>]>;
def int_ppc_altivec_vupkint8tofp32 :
    PowerPC_Vec_Intrinsic<"vupkint8tofp32", [llvm_v16i8_ty],
                          [llvm_v16i8_ty, llvm_i32_ty],
                          [IntrNoMem, ImmArg<ArgIndex<1>>]>;

// Post Quantum Cryptography Acceleration.
def int_ppc_altivec_vmulhsh : PowerPC_Vec_HHH_Intrinsic<"vmulhsh">;
def int_ppc_altivec_vmulhuh : PowerPC_Vec_HHH_Intrinsic<"vmulhuh">;

//===----------------------------------------------------------------------===//
// PowerPC VSX Intrinsic Definitions.

let TargetPrefix = "ppc" in {  // All intrinsics start with "llvm.ppc.".

// Vector load.
def int_ppc_vsx_lxvw4x :
    DefaultAttrsIntrinsic<[llvm_v4i32_ty], [llvm_ptr_ty],
                          [IntrReadMem, IntrArgMemOnly]>;
def int_ppc_vsx_lxvd2x :
    DefaultAttrsIntrinsic<[llvm_v2f64_ty], [llvm_ptr_ty],
                          [IntrReadMem, IntrArgMemOnly]>;
def int_ppc_vsx_lxvw4x_be :
    DefaultAttrsIntrinsic<[llvm_v4i32_ty], [llvm_ptr_ty],
                          [IntrReadMem, IntrArgMemOnly]>;
def int_ppc_vsx_lxvd2x_be :
    DefaultAttrsIntrinsic<[llvm_v2f64_ty], [llvm_ptr_ty],
                          [IntrReadMem, IntrArgMemOnly]>;
def int_ppc_vsx_lxvl :
    DefaultAttrsIntrinsic<[llvm_v4i32_ty], [llvm_ptr_ty, llvm_i64_ty],
                          [IntrReadMem, IntrArgMemOnly]>;
def int_ppc_vsx_lxvll :
    DefaultAttrsIntrinsic<[llvm_v4i32_ty], [llvm_ptr_ty, llvm_i64_ty],
                          [IntrReadMem, IntrArgMemOnly]>;
def int_ppc_vsx_lxvp :
    DefaultAttrsIntrinsic<[llvm_v256i1_ty], [llvm_ptr_ty],
                          [IntrReadMem, IntrArgMemOnly]>;
def int_ppc_vsx_lxvrl :
    DefaultAttrsIntrinsic<[llvm_v4i32_ty], [llvm_ptr_ty, llvm_i64_ty],
                          [IntrReadMem, IntrArgMemOnly]>;
def int_ppc_vsx_lxvrll :
    DefaultAttrsIntrinsic<[llvm_v4i32_ty], [llvm_ptr_ty, llvm_i64_ty],
                          [IntrReadMem, IntrArgMemOnly]>;
def int_ppc_vsx_lxvprl :
    DefaultAttrsIntrinsic<[llvm_v256i1_ty], [llvm_ptr_ty, llvm_i64_ty],
                          [IntrReadMem, IntrArgMemOnly]>;
def int_ppc_vsx_lxvprll :
    DefaultAttrsIntrinsic<[llvm_v256i1_ty], [llvm_ptr_ty, llvm_i64_ty],
                          [IntrReadMem, IntrArgMemOnly]>;

// Vector store.
def int_ppc_vsx_stxvw4x : Intrinsic<[], [llvm_v4i32_ty, llvm_ptr_ty],
                                    [IntrWriteMem, IntrArgMemOnly]>;
def int_ppc_vsx_stxvd2x : Intrinsic<[], [llvm_v2f64_ty, llvm_ptr_ty],
                                    [IntrWriteMem, IntrArgMemOnly]>;
def int_ppc_vsx_stxvw4x_be : Intrinsic<[], [llvm_v4i32_ty, llvm_ptr_ty],
                                       [IntrWriteMem, IntrArgMemOnly]>;
def int_ppc_vsx_stxvd2x_be : Intrinsic<[], [llvm_v2f64_ty, llvm_ptr_ty],
                                       [IntrWriteMem, IntrArgMemOnly]>;
def int_ppc_vsx_stxvl :
      Intrinsic<[], [llvm_v4i32_ty, llvm_ptr_ty, llvm_i64_ty],
      [IntrWriteMem, IntrArgMemOnly]>;
def int_ppc_vsx_stxvll :
      Intrinsic<[], [llvm_v4i32_ty, llvm_ptr_ty, llvm_i64_ty],
      [IntrWriteMem, IntrArgMemOnly]>;
def int_ppc_vsx_stxvp :
      Intrinsic<[], [llvm_v256i1_ty, llvm_ptr_ty], [IntrWriteMem,
      IntrArgMemOnly]>;
def int_ppc_vsx_stxvrl :
      Intrinsic<[], [llvm_v4i32_ty, llvm_ptr_ty, llvm_i64_ty],
      [IntrWriteMem, IntrArgMemOnly]>;
def int_ppc_vsx_stxvrll :
      Intrinsic<[], [llvm_v4i32_ty, llvm_ptr_ty, llvm_i64_ty],
      [IntrWriteMem, IntrArgMemOnly]>;
def int_ppc_vsx_stxvprl :
      Intrinsic<[], [llvm_v256i1_ty, llvm_ptr_ty, llvm_i64_ty], [IntrWriteMem,
      IntrArgMemOnly]>;
def int_ppc_vsx_stxvprll :
      Intrinsic<[], [llvm_v256i1_ty, llvm_ptr_ty, llvm_i64_ty], [IntrWriteMem,
      IntrArgMemOnly]>;

// Vector and scalar maximum.
def int_ppc_vsx_xvmaxdp : PowerPC_VSX_Vec_DDD_Intrinsic<"xvmaxdp">;
def int_ppc_vsx_xvmaxsp : PowerPC_VSX_Vec_FFF_Intrinsic<"xvmaxsp">;
def int_ppc_vsx_xsmaxdp : PowerPC_VSX_Sca_DDD_Intrinsic<"xsmaxdp">;

// Vector and scalar minimum.
def int_ppc_vsx_xvmindp : PowerPC_VSX_Vec_DDD_Intrinsic<"xvmindp">;
def int_ppc_vsx_xvminsp : PowerPC_VSX_Vec_FFF_Intrinsic<"xvminsp">;
def int_ppc_vsx_xsmindp : PowerPC_VSX_Sca_DDD_Intrinsic<"xsmindp">;

// Vector divide.
def int_ppc_vsx_xvdivdp : PowerPC_VSX_Vec_DDD_Intrinsic<"xvdivdp">;
def int_ppc_vsx_xvdivsp : PowerPC_VSX_Vec_FFF_Intrinsic<"xvdivsp">;

// Vector round-to-infinity (ceil)
def int_ppc_vsx_xvrspip :
    DefaultAttrsIntrinsic<[llvm_v4f32_ty], [llvm_v4f32_ty], [IntrNoMem]>;
def int_ppc_vsx_xvrdpip :
    DefaultAttrsIntrinsic<[llvm_v2f64_ty], [llvm_v2f64_ty], [IntrNoMem]>;

// Vector reciprocal estimate
def int_ppc_vsx_xvresp : ClangBuiltin<"__builtin_vsx_xvresp">,
    DefaultAttrsIntrinsic<[llvm_v4f32_ty], [llvm_v4f32_ty], [IntrNoMem]>;
def int_ppc_vsx_xvredp : ClangBuiltin<"__builtin_vsx_xvredp">,
    DefaultAttrsIntrinsic<[llvm_v2f64_ty], [llvm_v2f64_ty], [IntrNoMem]>;

// Vector rsqrte
def int_ppc_vsx_xvrsqrtesp : ClangBuiltin<"__builtin_vsx_xvrsqrtesp">,
    DefaultAttrsIntrinsic<[llvm_v4f32_ty], [llvm_v4f32_ty], [IntrNoMem]>;
def int_ppc_vsx_xvrsqrtedp : ClangBuiltin<"__builtin_vsx_xvrsqrtedp">,
    DefaultAttrsIntrinsic<[llvm_v2f64_ty], [llvm_v2f64_ty], [IntrNoMem]>;

// Vector compare
def int_ppc_vsx_xvcmpeqdp :
      PowerPC_VSX_Intrinsic<"xvcmpeqdp", [llvm_v2i64_ty],
                            [llvm_v2f64_ty, llvm_v2f64_ty], [IntrNoMem]>;
def int_ppc_vsx_xvcmpeqdp_p : ClangBuiltin<"__builtin_vsx_xvcmpeqdp_p">,
    DefaultAttrsIntrinsic<[llvm_i32_ty],
                          [llvm_i32_ty,llvm_v2f64_ty,llvm_v2f64_ty],
                          [IntrNoMem]>;
def int_ppc_vsx_xvcmpeqsp :
      PowerPC_VSX_Intrinsic<"xvcmpeqsp", [llvm_v4i32_ty],
                            [llvm_v4f32_ty, llvm_v4f32_ty], [IntrNoMem]>;
def int_ppc_vsx_xvcmpeqsp_p : ClangBuiltin<"__builtin_vsx_xvcmpeqsp_p">,
    DefaultAttrsIntrinsic<[llvm_i32_ty],
                          [llvm_i32_ty,llvm_v4f32_ty,llvm_v4f32_ty],
                          [IntrNoMem]>;
def int_ppc_vsx_xvcmpgedp :
      PowerPC_VSX_Intrinsic<"xvcmpgedp", [llvm_v2i64_ty],
                            [llvm_v2f64_ty, llvm_v2f64_ty], [IntrNoMem]>;
def int_ppc_vsx_xvcmpgedp_p : ClangBuiltin<"__builtin_vsx_xvcmpgedp_p">,
    DefaultAttrsIntrinsic<[llvm_i32_ty],
                          [llvm_i32_ty,llvm_v2f64_ty,llvm_v2f64_ty],
                          [IntrNoMem]>;
def int_ppc_vsx_xvcmpgesp :
      PowerPC_VSX_Intrinsic<"xvcmpgesp", [llvm_v4i32_ty],
                            [llvm_v4f32_ty, llvm_v4f32_ty], [IntrNoMem]>;
def int_ppc_vsx_xvcmpgesp_p : ClangBuiltin<"__builtin_vsx_xvcmpgesp_p">,
    DefaultAttrsIntrinsic<[llvm_i32_ty],
                          [llvm_i32_ty,llvm_v4f32_ty,llvm_v4f32_ty],
                          [IntrNoMem]>;
def int_ppc_vsx_xvcmpgtdp :
      PowerPC_VSX_Intrinsic<"xvcmpgtdp", [llvm_v2i64_ty],
                            [llvm_v2f64_ty, llvm_v2f64_ty], [IntrNoMem]>;
def int_ppc_vsx_xvcmpgtdp_p : ClangBuiltin<"__builtin_vsx_xvcmpgtdp_p">,
    DefaultAttrsIntrinsic<[llvm_i32_ty],
                          [llvm_i32_ty,llvm_v2f64_ty,llvm_v2f64_ty],
                          [IntrNoMem]>;
def int_ppc_vsx_xvcmpgtsp :
      PowerPC_VSX_Intrinsic<"xvcmpgtsp", [llvm_v4i32_ty],
                            [llvm_v4f32_ty, llvm_v4f32_ty], [IntrNoMem]>;
def int_ppc_vsx_xvcmpgtsp_p : ClangBuiltin<"__builtin_vsx_xvcmpgtsp_p">,
    DefaultAttrsIntrinsic<[llvm_i32_ty],
                          [llvm_i32_ty,llvm_v4f32_ty,llvm_v4f32_ty],
                          [IntrNoMem]>;
def int_ppc_vsx_xxleqv :
      PowerPC_VSX_Intrinsic<"xxleqv", [llvm_v4i32_ty],
                            [llvm_v4i32_ty, llvm_v4i32_ty], [IntrNoMem]>;
def int_ppc_vsx_xviexpdp :
      PowerPC_VSX_Intrinsic<"xviexpdp",[llvm_v2f64_ty],
                            [llvm_v2i64_ty, llvm_v2i64_ty],[IntrNoMem]>;
def int_ppc_vsx_xviexpsp :
      PowerPC_VSX_Intrinsic<"xviexpsp",[llvm_v4f32_ty],
                            [llvm_v4i32_ty, llvm_v4i32_ty],[IntrNoMem]>;
def int_ppc_vsx_xvcvdpsxws :
      PowerPC_VSX_Intrinsic<"xvcvdpsxws", [llvm_v4i32_ty],
                            [llvm_v2f64_ty], [IntrNoMem]>;
def int_ppc_vsx_xvcvdpuxws :
      PowerPC_VSX_Intrinsic<"xvcvdpuxws", [llvm_v4i32_ty],
                            [llvm_v2f64_ty], [IntrNoMem]>;
def int_ppc_vsx_xvcvspsxds :
      PowerPC_VSX_Intrinsic<"xvcvspsxds", [llvm_v2i64_ty],
                            [llvm_v4f32_ty], [IntrNoMem]>;
def int_ppc_vsx_xvcvspuxds :
      PowerPC_VSX_Intrinsic<"xvcvspuxds", [llvm_v2i64_ty],
                            [llvm_v4f32_ty], [IntrNoMem]>;
def int_ppc_vsx_xvcvsxwdp :
      PowerPC_VSX_Intrinsic<"xvcvsxwdp", [llvm_v2f64_ty],
                            [llvm_v4i32_ty], [IntrNoMem]>;
def int_ppc_vsx_xvcvuxwdp :
      PowerPC_VSX_Intrinsic<"xvcvuxwdp", [llvm_v2f64_ty],
                            [llvm_v4i32_ty], [IntrNoMem]>;
def int_ppc_vsx_xvcvspdp :
      PowerPC_VSX_Intrinsic<"xvcvspdp", [llvm_v2f64_ty],
                            [llvm_v4f32_ty], [IntrNoMem]>;
def int_ppc_vsx_xvcvsxdsp :
      PowerPC_VSX_Intrinsic<"xvcvsxdsp", [llvm_v4f32_ty],
                            [llvm_v2i64_ty], [IntrNoMem]>;
def int_ppc_vsx_xvcvuxdsp :
      PowerPC_VSX_Intrinsic<"xvcvuxdsp", [llvm_v4f32_ty],
                            [llvm_v2i64_ty], [IntrNoMem]>;
def int_ppc_vsx_xvcvdpsp :
      PowerPC_VSX_Intrinsic<"xvcvdpsp", [llvm_v4f32_ty],
                            [llvm_v2f64_ty], [IntrNoMem]>;
def int_ppc_vsx_xvcvsphp :
      PowerPC_VSX_Intrinsic<"xvcvsphp", [llvm_v4f32_ty],
                            [llvm_v4f32_ty], [IntrNoMem]>;
def int_ppc_vsx_xvxexpdp :
      PowerPC_VSX_Intrinsic<"xvxexpdp", [llvm_v2i64_ty],
                            [llvm_v2f64_ty], [IntrNoMem]>;
def int_ppc_vsx_xvxexpsp :
      PowerPC_VSX_Intrinsic<"xvxexpsp", [llvm_v4i32_ty],
                            [llvm_v4f32_ty], [IntrNoMem]>;
def int_ppc_vsx_xvxsigdp :
      PowerPC_VSX_Intrinsic<"xvxsigdp", [llvm_v2i64_ty],
                            [llvm_v2f64_ty], [IntrNoMem]>;
def int_ppc_vsx_xvxsigsp :
      PowerPC_VSX_Intrinsic<"xvxsigsp", [llvm_v4i32_ty],
                            [llvm_v4f32_ty], [IntrNoMem]>;
def int_ppc_vsx_xvtstdcdp :
      PowerPC_VSX_Intrinsic<"xvtstdcdp", [llvm_v2i64_ty],
                            [llvm_v2f64_ty, llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<1>>]>;
def int_ppc_vsx_xvtstdcsp :
      PowerPC_VSX_Intrinsic<"xvtstdcsp", [llvm_v4i32_ty],
                            [llvm_v4f32_ty,llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<1>>]>;
def int_ppc_vsx_xvcvhpsp :
      PowerPC_VSX_Intrinsic<"xvcvhpsp", [llvm_v4f32_ty],
                            [llvm_v8i16_ty],[IntrNoMem]>;
def int_ppc_vsx_xvcvspbf16 :
      PowerPC_VSX_Intrinsic<"xvcvspbf16", [llvm_v16i8_ty],
                            [llvm_v16i8_ty], [IntrNoMem]>;
def int_ppc_vsx_xvcvbf16spn :
      PowerPC_VSX_Intrinsic<"xvcvbf16spn", [llvm_v16i8_ty],
                            [llvm_v16i8_ty], [IntrNoMem]>;
def int_ppc_vsx_xxextractuw :
      PowerPC_VSX_Intrinsic<"xxextractuw",[llvm_v2i64_ty],
                            [llvm_v2i64_ty,llvm_i32_ty], [IntrNoMem]>;
def int_ppc_vsx_xxinsertw :
      PowerPC_VSX_Intrinsic<"xxinsertw",[llvm_v4i32_ty],
                            [llvm_v4i32_ty,llvm_v2i64_ty,llvm_i32_ty],
                            [IntrNoMem]>;
def int_ppc_vsx_xvtlsbb :
      PowerPC_VSX_Intrinsic<"xvtlsbb", [llvm_i32_ty],
                            [llvm_v16i8_ty, llvm_i32_ty], [IntrNoMem]>;
def int_ppc_vsx_xvtdivdp :
      PowerPC_VSX_Intrinsic<"xvtdivdp", [llvm_i32_ty],
                            [llvm_v2f64_ty, llvm_v2f64_ty], [IntrNoMem]>;
def int_ppc_vsx_xvtdivsp :
      PowerPC_VSX_Intrinsic<"xvtdivsp", [llvm_i32_ty],
                            [llvm_v4f32_ty, llvm_v4f32_ty], [IntrNoMem]>;
def int_ppc_vsx_xvtsqrtdp :
      PowerPC_VSX_Intrinsic<"xvtsqrtdp", [llvm_i32_ty], [llvm_v2f64_ty], [IntrNoMem]>;
def int_ppc_vsx_xvtsqrtsp :
      PowerPC_VSX_Intrinsic<"xvtsqrtsp", [llvm_i32_ty], [llvm_v4f32_ty], [IntrNoMem]>;
def int_ppc_vsx_xxeval :
      PowerPC_VSX_Intrinsic<"xxeval", [llvm_v2i64_ty],
                           [llvm_v2i64_ty, llvm_v2i64_ty,
                            llvm_v2i64_ty, llvm_i32_ty],
                           [IntrNoMem, ImmArg<ArgIndex<3>>]>;
def int_ppc_vsx_xxgenpcvbm :
      PowerPC_VSX_Intrinsic<"xxgenpcvbm", [llvm_v16i8_ty],
                            [llvm_v16i8_ty, llvm_i32_ty], [IntrNoMem]>;
def int_ppc_vsx_xxgenpcvhm :
      PowerPC_VSX_Intrinsic<"xxgenpcvhm", [llvm_v8i16_ty],
                            [llvm_v8i16_ty, llvm_i32_ty], [IntrNoMem]>;
def int_ppc_vsx_xxgenpcvwm :
      PowerPC_VSX_Intrinsic<"xxgenpcvwm", [llvm_v4i32_ty],
                            [llvm_v4i32_ty, llvm_i32_ty], [IntrNoMem]>;
def int_ppc_vsx_xxgenpcvdm :
      PowerPC_VSX_Intrinsic<"xxgenpcvdm", [llvm_v2i64_ty],
                            [llvm_v2i64_ty, llvm_i32_ty], [IntrNoMem]>;

// P10 VSX Vector permute extended.
def int_ppc_vsx_xxpermx : 
    ClangBuiltin<"__builtin_vsx_xxpermx">,
    DefaultAttrsIntrinsic<[llvm_v16i8_ty],
                          [llvm_v16i8_ty,llvm_v16i8_ty,llvm_v16i8_ty,
                           llvm_i32_ty],
                          [IntrNoMem, ImmArg<ArgIndex<3>>]>;
// P10 VSX Vector Blend Variable.
def int_ppc_vsx_xxblendvb: ClangBuiltin<"__builtin_vsx_xxblendvb">,
    DefaultAttrsIntrinsic<[llvm_v16i8_ty],
                          [llvm_v16i8_ty, llvm_v16i8_ty, llvm_v16i8_ty],
                          [IntrNoMem]>;
def int_ppc_vsx_xxblendvh: ClangBuiltin<"__builtin_vsx_xxblendvh">,
    DefaultAttrsIntrinsic<[llvm_v8i16_ty],
                          [llvm_v8i16_ty, llvm_v8i16_ty,llvm_v8i16_ty],
                          [IntrNoMem]>;
def int_ppc_vsx_xxblendvw: ClangBuiltin<"__builtin_vsx_xxblendvw">,
    DefaultAttrsIntrinsic<[llvm_v4i32_ty],
                          [llvm_v4i32_ty, llvm_v4i32_ty, llvm_v4i32_ty],
                          [IntrNoMem]>;
def int_ppc_vsx_xxblendvd: ClangBuiltin<"__builtin_vsx_xxblendvd">,
    DefaultAttrsIntrinsic<[llvm_v2i64_ty],
                          [llvm_v2i64_ty, llvm_v2i64_ty, llvm_v2i64_ty],
                          [IntrNoMem]>;
}

//===----------------------------------------------------------------------===//
// PowerPC HTM Intrinsic Definitions.

let TargetPrefix = "ppc" in {  // All intrinsics start with "llvm.ppc.".

def int_ppc_tbegin : ClangBuiltin<"__builtin_tbegin">,
      Intrinsic<[llvm_i32_ty], [llvm_i32_ty], [ImmArg<ArgIndex<0>>]>;
def int_ppc_tend : ClangBuiltin<"__builtin_tend">,
      Intrinsic<[llvm_i32_ty], [llvm_i32_ty], [ImmArg<ArgIndex<0>>]>;

def int_ppc_tabort : ClangBuiltin<"__builtin_tabort">,
      Intrinsic<[llvm_i32_ty], [llvm_i32_ty], []>;
def int_ppc_tabortwc : ClangBuiltin<"__builtin_tabortwc">,
      Intrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty, llvm_i32_ty], []>;
def int_ppc_tabortwci : ClangBuiltin<"__builtin_tabortwci">,
      Intrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty, llvm_i32_ty], []>;
def int_ppc_tabortdc : ClangBuiltin<"__builtin_tabortdc">,
      Intrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty, llvm_i32_ty], []>;
def int_ppc_tabortdci : ClangBuiltin<"__builtin_tabortdci">,
      Intrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty, llvm_i32_ty], []>;

def int_ppc_tcheck : ClangBuiltin<"__builtin_tcheck">,
      Intrinsic<[llvm_i32_ty], [], []>;
def int_ppc_treclaim : ClangBuiltin<"__builtin_treclaim">,
      Intrinsic<[llvm_i32_ty], [llvm_i32_ty], []>;
def int_ppc_trechkpt : ClangBuiltin<"__builtin_trechkpt">,
      Intrinsic<[llvm_i32_ty], [], []>;
def int_ppc_tsr : ClangBuiltin<"__builtin_tsr">,
      Intrinsic<[llvm_i32_ty], [llvm_i32_ty], []>;

def int_ppc_get_texasr : ClangBuiltin<"__builtin_get_texasr">,
      Intrinsic<[llvm_i64_ty], [], []>;
def int_ppc_get_texasru : ClangBuiltin<"__builtin_get_texasru">,
      Intrinsic<[llvm_i64_ty], [], []>;
def int_ppc_get_tfhar : ClangBuiltin<"__builtin_get_tfhar">,
      Intrinsic<[llvm_i64_ty], [], []>;
def int_ppc_get_tfiar : ClangBuiltin<"__builtin_get_tfiar">,
      Intrinsic<[llvm_i64_ty], [], []>;

def int_ppc_set_texasr : ClangBuiltin<"__builtin_set_texasr">,
      Intrinsic<[], [llvm_i64_ty], []>;
def int_ppc_set_texasru : ClangBuiltin<"__builtin_set_texasru">,
      Intrinsic<[], [llvm_i64_ty], []>;
def int_ppc_set_tfhar : ClangBuiltin<"__builtin_set_tfhar">,
      Intrinsic<[], [llvm_i64_ty], []>;
def int_ppc_set_tfiar : ClangBuiltin<"__builtin_set_tfiar">,
      Intrinsic<[], [llvm_i64_ty], []>;

// Extended mnemonics
def int_ppc_tendall : ClangBuiltin<"__builtin_tendall">,
      Intrinsic<[llvm_i32_ty], [], []>;
def int_ppc_tresume : ClangBuiltin<"__builtin_tresume">,
      Intrinsic<[llvm_i32_ty], [], []>;
def int_ppc_tsuspend : ClangBuiltin<"__builtin_tsuspend">,
      Intrinsic<[llvm_i32_ty], [], []>;

def int_ppc_ttest : ClangBuiltin<"__builtin_ttest">,
      Intrinsic<[llvm_i64_ty], [], []>;

// We currently use llvm.ppc.cfence in the context of atomic load which
// in LLVM IR requires its type to be one of integer, pointer and
// float point type. So llvm_any_ty here refers to type mentioned above.
// Backend is supposed to lower these types to appropriate MVTs.
def int_ppc_cfence : Intrinsic<[], [llvm_any_ty], []>;

// PowerPC set FPSCR Intrinsic Definitions.
def int_ppc_setrnd : ClangBuiltin<"__builtin_setrnd">,
      DefaultAttrsIntrinsic<[llvm_double_ty], [llvm_i32_ty], [IntrHasSideEffects]>;
}

let TargetPrefix = "ppc" in {
  def int_ppc_vsx_assemble_pair :
      DefaultAttrsIntrinsic<[llvm_v256i1_ty],
                            [llvm_v16i8_ty, llvm_v16i8_ty], [IntrNoMem]>;

  def int_ppc_vsx_disassemble_pair :
      DefaultAttrsIntrinsic<[llvm_v16i8_ty, llvm_v16i8_ty],
                            [llvm_v256i1_ty], [IntrNoMem]>;

  // AES Encrypt Paired Instructions.
  def int_ppc_aes_encrypt_paired :
      DefaultAttrsIntrinsic<[llvm_v256i1_ty],
                            [llvm_v256i1_ty, llvm_v256i1_ty, llvm_i32_ty],
                            [IntrNoMem, ImmArg<ArgIndex<2>>]>;
  // AES Decrypt Paired Instructions.
  def int_ppc_aes_decrypt_paired :
      DefaultAttrsIntrinsic<[llvm_v256i1_ty],
                            [llvm_v256i1_ty, llvm_v256i1_ty, llvm_i32_ty],
                            [IntrNoMem, ImmArg<ArgIndex<2>>]>;
  // AES Generate Last Key Paired Instructions.
  def int_ppc_aes_genlastkey_paired :
      DefaultAttrsIntrinsic<[llvm_v256i1_ty],
                            [llvm_v256i1_ty, llvm_i32_ty],
                            [IntrNoMem, ImmArg<ArgIndex<1>>]>;
  // Galois Field Multiplication Instructions.
  def int_ppc_galois_field_mult :
      DefaultAttrsIntrinsic<[llvm_v16i8_ty],
                            [llvm_v16i8_ty, llvm_v16i8_ty, llvm_i32_ty],
                            [IntrNoMem, ImmArg<ArgIndex<2>>]>;

  def int_ppc_mma_assemble_acc :
      DefaultAttrsIntrinsic<[llvm_v512i1_ty],
                            [llvm_v16i8_ty, llvm_v16i8_ty, llvm_v16i8_ty,
                             llvm_v16i8_ty], [IntrNoMem]>;

  def int_ppc_mma_disassemble_acc :
      DefaultAttrsIntrinsic<[llvm_v16i8_ty, llvm_v16i8_ty, llvm_v16i8_ty,
                             llvm_v16i8_ty], [llvm_v512i1_ty], [IntrNoMem]>;

  def int_ppc_mma_xxmtacc :
      DefaultAttrsIntrinsic<[llvm_v512i1_ty], [llvm_v512i1_ty], [IntrNoMem]>;

  def int_ppc_mma_xxmfacc :
      DefaultAttrsIntrinsic<[llvm_v512i1_ty], [llvm_v512i1_ty], [IntrNoMem]>;

  def int_ppc_mma_xxsetaccz :
      DefaultAttrsIntrinsic<[llvm_v512i1_ty], [], [IntrNoMem]>;

  def int_ppc_dmsetdmrz :
      DefaultAttrsIntrinsic<[llvm_v1024i1_ty], [], [IntrNoMem]>;

  def int_ppc_dmmr :
      DefaultAttrsIntrinsic<[llvm_v1024i1_ty], [llvm_v1024i1_ty], [IntrNoMem]>;

  def int_ppc_dmxor :
      DefaultAttrsIntrinsic<[llvm_v1024i1_ty], [llvm_v1024i1_ty,
                             llvm_v1024i1_ty], [IntrNoMem]>;

  def int_ppc_mma_dmxxextfdmr512 :
      DefaultAttrsIntrinsic<[llvm_v256i1_ty, llvm_v256i1_ty], [llvm_v1024i1_ty,
                             llvm_i32_ty], [IntrNoMem]>;

  def int_ppc_mma_dmxxinstdmr512 :
      DefaultAttrsIntrinsic<[llvm_v1024i1_ty], [llvm_v1024i1_ty, llvm_v256i1_ty,
                             llvm_v256i1_ty, llvm_i32_ty], [IntrNoMem]>;

  def int_ppc_mma_dmxxextfdmr256 :
      DefaultAttrsIntrinsic<[llvm_v256i1_ty], [llvm_v1024i1_ty, llvm_i32_ty],
                            [IntrNoMem]>;

  def int_ppc_mma_dmxxinstdmr256 :
      DefaultAttrsIntrinsic<[llvm_v1024i1_ty], [llvm_v1024i1_ty, llvm_v256i1_ty,
                             llvm_i32_ty], [IntrNoMem]>;

  def int_ppc_disassemble_dmr :
      DefaultAttrsIntrinsic<[], [llvm_ptr_ty, llvm_v1024i1_ty],
                            [IntrWriteMem, IntrArgMemOnly]>;

  def int_ppc_build_dmr :
      DefaultAttrsIntrinsic<[llvm_v1024i1_ty], [llvm_v16i8_ty, llvm_v16i8_ty,
                             llvm_v16i8_ty, llvm_v16i8_ty, llvm_v16i8_ty,
                             llvm_v16i8_ty, llvm_v16i8_ty, llvm_v16i8_ty],
                            [IntrNoMem]>;

  // MMA Reduced-Precision: Outer Product Intrinsic Definitions.
  defm int_ppc_mma_xvi4ger8 :
        PowerPC_MMA_ACC_PP_Intrinsic<[llvm_v16i8_ty, llvm_v16i8_ty]>;
  defm int_ppc_mma_pmxvi4ger8 :
        PowerPC_MMA_ACC_PP_Intrinsic<[llvm_v16i8_ty, llvm_v16i8_ty, llvm_i32_ty,
                                      llvm_i32_ty, llvm_i32_ty]>;

  defm int_ppc_mma_xvi8ger4 :
       PowerPC_MMA_ACC_PP_Intrinsic<[llvm_v16i8_ty, llvm_v16i8_ty]>;
  defm int_ppc_mma_pmxvi8ger4 :
       PowerPC_MMA_ACC_PP_Intrinsic<[llvm_v16i8_ty, llvm_v16i8_ty, llvm_i32_ty,
                                     llvm_i32_ty, llvm_i32_ty]>;

  defm int_ppc_mma_xvi16ger2s :
       PowerPC_MMA_ACC_PP_Intrinsic<[llvm_v16i8_ty, llvm_v16i8_ty]>;
  defm int_ppc_mma_pmxvi16ger2s :
       PowerPC_MMA_ACC_PP_Intrinsic<[llvm_v16i8_ty, llvm_v16i8_ty, llvm_i32_ty,
                                     llvm_i32_ty, llvm_i32_ty]>;

  defm int_ppc_mma_xvf16ger2 :
       PowerPC_MMA_ACC_Intrinsic<[llvm_v16i8_ty, llvm_v16i8_ty]>;
  defm int_ppc_mma_pmxvf16ger2 :
       PowerPC_MMA_ACC_Intrinsic<[llvm_v16i8_ty, llvm_v16i8_ty, llvm_i32_ty,
                                  llvm_i32_ty, llvm_i32_ty]>;
  defm int_ppc_mma_xvf32ger :
       PowerPC_MMA_ACC_Intrinsic<[llvm_v16i8_ty, llvm_v16i8_ty]>;
  defm int_ppc_mma_pmxvf32ger :
       PowerPC_MMA_ACC_Intrinsic<[llvm_v16i8_ty, llvm_v16i8_ty, llvm_i32_ty,
                                  llvm_i32_ty]>;
  defm int_ppc_mma_xvf64ger :
       PowerPC_MMA_ACC_Intrinsic<[llvm_v256i1_ty, llvm_v16i8_ty]>;
  defm int_ppc_mma_pmxvf64ger :
       PowerPC_MMA_ACC_Intrinsic<[llvm_v256i1_ty, llvm_v16i8_ty, llvm_i32_ty,
                                  llvm_i32_ty]>;

  // MMA Reduced-Precision: bfloat16 Outer Product Intrinsic Definitions.
  defm int_ppc_mma_xvbf16ger2 :
         PowerPC_MMA_ACC_Intrinsic<[llvm_v16i8_ty, llvm_v16i8_ty]>;
  defm int_ppc_mma_pmxvbf16ger2 :
         PowerPC_MMA_ACC_Intrinsic<
           [llvm_v16i8_ty, llvm_v16i8_ty, llvm_i32_ty, llvm_i32_ty, llvm_i32_ty]>;

  // MMA Reduced-Precision: Missing Integer-based Outer Product Operations.
  defm int_ppc_mma_xvi16ger2 :
         PowerPC_MMA_ACC_PP_Intrinsic<[llvm_v16i8_ty, llvm_v16i8_ty]>;
  defm int_ppc_mma_pmxvi16ger2 :
         PowerPC_MMA_ACC_PP_Intrinsic<[llvm_v16i8_ty, llvm_v16i8_ty, llvm_i32_ty,
                                       llvm_i32_ty, llvm_i32_ty]>;
  def int_ppc_mma_xvi8ger4spp :
      DefaultAttrsIntrinsic<[llvm_v512i1_ty],
                            [llvm_v512i1_ty, llvm_v16i8_ty, llvm_v16i8_ty],
                            [IntrNoMem]>;
  def int_ppc_mma_pmxvi8ger4spp :
      DefaultAttrsIntrinsic<[llvm_v512i1_ty],
                            [llvm_v512i1_ty, llvm_v16i8_ty, llvm_v16i8_ty,
                             llvm_i32_ty, llvm_i32_ty, llvm_i32_ty],
                            [IntrNoMem]>;
  defm int_ppc_mma_dmxvi8gerx4 :
       PowerPC_MMA_DMR_PP_Intrinsic<[llvm_v256i1_ty, llvm_v16i8_ty]>;
  defm int_ppc_mma_pmdmxvi8gerx4 :
       PowerPC_MMA_DMR_PP_Intrinsic<[llvm_v256i1_ty, llvm_v16i8_ty, llvm_i32_ty,
                                     llvm_i32_ty, llvm_i32_ty]>;
  def int_ppc_mma_dmxvi8gerx4spp :
      DefaultAttrsIntrinsic<[llvm_v1024i1_ty],
                            [llvm_v1024i1_ty, llvm_v256i1_ty, llvm_v16i8_ty],
                            [IntrNoMem]>;
  def int_ppc_mma_pmdmxvi8gerx4spp :
      DefaultAttrsIntrinsic<[llvm_v1024i1_ty],
                            [llvm_v1024i1_ty, llvm_v256i1_ty, llvm_v16i8_ty,
                             llvm_i32_ty, llvm_i32_ty, llvm_i32_ty],
                            [IntrNoMem]>;

  // MMA+ Reduced-Precision: bfloat16 Outer Product Intrinsic Definitions.
  defm int_ppc_mma_dmxvbf16gerx2 :
       PowerPC_MMA_DMR_Intrinsic<[llvm_v256i1_ty, llvm_v16i8_ty]>;
  defm int_ppc_mma_pmdmxvbf16gerx2 :
       PowerPC_MMA_DMR_Intrinsic<[llvm_v256i1_ty, llvm_v16i8_ty, llvm_i32_ty,
                                     llvm_i32_ty, llvm_i32_ty]>;

  // MMA+ Half-precision Outer Product Intrinsic Definitions.
  defm int_ppc_mma_dmxvf16gerx2 :
       PowerPC_MMA_DMR_Intrinsic<[llvm_v256i1_ty, llvm_v16i8_ty]>;
  defm int_ppc_mma_pmdmxvf16gerx2 :
       PowerPC_MMA_DMR_Intrinsic<[llvm_v256i1_ty, llvm_v16i8_ty, llvm_i32_ty,
                                     llvm_i32_ty, llvm_i32_ty]>;
  def int_ppc_dmsha2hash :
      DefaultAttrsIntrinsic<[llvm_v1024i1_ty], [llvm_v1024i1_ty,
                             llvm_v1024i1_ty, llvm_i32_ty],
                            [IntrNoMem, ImmArg<ArgIndex<2>>]>;

  def int_ppc_dmsha3hash :
      DefaultAttrsIntrinsic<[llvm_v2048i1_ty], [llvm_v2048i1_ty,
                             llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<1>>]>;

  def int_ppc_dmxxshapad :
      DefaultAttrsIntrinsic<[llvm_v1024i1_ty], [llvm_v1024i1_ty,
                             llvm_v16i8_ty, llvm_i32_ty, llvm_i32_ty,
                             llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<2>>,
                             ImmArg<ArgIndex<3>>, ImmArg<ArgIndex<4>>]>;
}

// XL Compat intrinsics.
let TargetPrefix = "ppc" in {
  def int_ppc_dcbfl : ClangBuiltin<"__builtin_ppc_dcbfl">,
                      Intrinsic<[], [llvm_ptr_ty], [IntrArgMemOnly]>;
  def int_ppc_dcbflp : ClangBuiltin<"__builtin_ppc_dcbflp">,
                       Intrinsic<[], [llvm_ptr_ty], [IntrArgMemOnly]>;
  def int_ppc_dcbst : ClangBuiltin<"__builtin_ppc_dcbst">,
                      Intrinsic<[], [llvm_ptr_ty], []>;
  def int_ppc_dcbt  : ClangBuiltin<"__builtin_ppc_dcbt">,
                      Intrinsic<[], [llvm_ptr_ty],
    [IntrArgMemOnly, NoCapture<ArgIndex<0>>]>;
  def int_ppc_dcbtst : ClangBuiltin<"__builtin_ppc_dcbtst">,
                       Intrinsic<[], [llvm_ptr_ty],
    [IntrArgMemOnly, NoCapture<ArgIndex<0>>]>;
  def int_ppc_dcbz  : ClangBuiltin<"__builtin_ppc_dcbz">,
                      Intrinsic<[], [llvm_ptr_ty], []>;
  def int_ppc_icbt : ClangBuiltin<"__builtin_ppc_icbt">,
                     Intrinsic<[], [llvm_ptr_ty], []>;
  
  // Population Count in each Byte.
  def int_ppc_popcntb :
      DefaultAttrsIntrinsic<[llvm_anyint_ty], [llvm_anyint_ty], [IntrNoMem]>;
  
  // sync instruction (i.e. sync 0, a.k.a hwsync)
  def int_ppc_sync : ClangBuiltin<"__builtin_ppc_sync">,
                     Intrinsic<[], [], []>;
  def int_ppc_iospace_sync : ClangBuiltin<"__builtin_ppc_iospace_sync">,
                             Intrinsic<[], [], []>;
  // isync instruction
  def int_ppc_isync : ClangBuiltin<"__builtin_ppc_isync">,
                      Intrinsic<[], [], []>;
  // lwsync is sync 1
  def int_ppc_lwsync : ClangBuiltin<"__builtin_ppc_lwsync">,
                       Intrinsic<[], [], []>;
  def int_ppc_iospace_lwsync : ClangBuiltin<"__builtin_ppc_iospace_lwsync">,
                               Intrinsic<[], [], []>;
  // eieio instruction
  def int_ppc_eieio : ClangBuiltin<"__builtin_ppc_eieio">,
                      Intrinsic<[],[],[]>;
  def int_ppc_iospace_eieio : ClangBuiltin<"__builtin_ppc_iospace_eieio">,
                              Intrinsic<[],[],[]>;
  def int_ppc_lbarx :
    Intrinsic<[llvm_i32_ty], [llvm_ptr_ty], [IntrInaccessibleMemOrArgMemOnly]>;
  def int_ppc_lharx :
    Intrinsic<[llvm_i32_ty],[llvm_ptr_ty], [IntrInaccessibleMemOrArgMemOnly]>;
  def int_ppc_lwarx :
    Intrinsic<[llvm_i32_ty], [llvm_ptr_ty], [IntrInaccessibleMemOrArgMemOnly]>;
  def int_ppc_ldarx :
    Intrinsic<[llvm_i64_ty],[llvm_ptr_ty], [IntrInaccessibleMemOrArgMemOnly]>;

  def int_ppc_stdcx :
    ClangBuiltin<"__builtin_ppc_stdcx">,
    Intrinsic<[llvm_i32_ty], [llvm_ptr_ty, llvm_i64_ty],
              [IntrInaccessibleMemOrArgMemOnly, IntrNoDuplicate]>;
  def int_ppc_stwcx :
    ClangBuiltin<"__builtin_ppc_stwcx">,
    Intrinsic<[llvm_i32_ty], [llvm_ptr_ty, llvm_i32_ty],
              [IntrInaccessibleMemOrArgMemOnly, IntrNoDuplicate]>;
  def int_ppc_sthcx :
    Intrinsic<[llvm_i32_ty], [ llvm_ptr_ty, llvm_i32_ty],
              [IntrInaccessibleMemOrArgMemOnly, IntrNoDuplicate]>;
  def int_ppc_stbcx :
    ClangBuiltin<"__builtin_ppc_stbcx">,
    Intrinsic<[llvm_i32_ty], [llvm_ptr_ty, llvm_i32_ty],
              [IntrInaccessibleMemOrArgMemOnly, IntrNoDuplicate]>;
  def int_ppc_dcbtstt : ClangBuiltin<"__builtin_ppc_dcbtstt">,
                        Intrinsic<[], [llvm_ptr_ty],
                                  [IntrArgMemOnly, NoCapture<ArgIndex<0>>]>;
  def int_ppc_dcbtt : ClangBuiltin<"__builtin_ppc_dcbtt">,
                      Intrinsic<[], [llvm_ptr_ty],
                                [IntrArgMemOnly, NoCapture<ArgIndex<0>>]>;
  def int_ppc_mftbu : ClangBuiltin<"__builtin_ppc_mftbu">,
      DefaultAttrsIntrinsic<[llvm_i32_ty], [], [IntrNoMem]>;
  def int_ppc_mfmsr : ClangBuiltin<"__builtin_ppc_mfmsr">,
      DefaultAttrsIntrinsic<[llvm_i32_ty], [], [IntrNoMem]>;
  def int_ppc_mfspr
      : DefaultAttrsIntrinsic<[llvm_anyint_ty], [llvm_i32_ty], [ImmArg<ArgIndex<0>>]>;
  def int_ppc_mtmsr
      : ClangBuiltin<"__builtin_ppc_mtmsr">, Intrinsic<[], [llvm_i32_ty], []>;
  def int_ppc_mtspr
      : DefaultAttrsIntrinsic<[], [llvm_i32_ty, llvm_anyint_ty], [ImmArg<ArgIndex<0>>]>;
  def int_ppc_stfiw : ClangBuiltin<"__builtin_ppc_stfiw">,
                      DefaultAttrsIntrinsic<[], [llvm_ptr_ty, llvm_double_ty],
                                            [IntrWriteMem]>;
  // compare
  def int_ppc_cmpeqb
      : ClangBuiltin<"__builtin_ppc_cmpeqb">,
        DefaultAttrsIntrinsic<[llvm_i64_ty], [llvm_i64_ty, llvm_i64_ty],
                              [IntrNoMem]>;
  def int_ppc_cmprb
      : ClangBuiltin<"__builtin_ppc_cmprb">,
        DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty,
                              llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<0>>]>;
  def int_ppc_setb
      : ClangBuiltin<"__builtin_ppc_setb">,
        DefaultAttrsIntrinsic<[llvm_i64_ty], [llvm_i64_ty, llvm_i64_ty],
                              [IntrNoMem]>;
  def int_ppc_cmpb
      : DefaultAttrsIntrinsic<[llvm_anyint_ty],
                              [llvm_anyint_ty, llvm_anyint_ty], [IntrNoMem]>;
  // multiply
  def int_ppc_mulhd
      : ClangBuiltin<"__builtin_ppc_mulhd">,
        DefaultAttrsIntrinsic<[llvm_i64_ty], [llvm_i64_ty, llvm_i64_ty],
                              [IntrNoMem]>;
  def int_ppc_mulhdu
      : ClangBuiltin<"__builtin_ppc_mulhdu">,
        DefaultAttrsIntrinsic<[llvm_i64_ty], [llvm_i64_ty, llvm_i64_ty],
                              [IntrNoMem]>;
  def int_ppc_mulhw
      : ClangBuiltin<"__builtin_ppc_mulhw">,
        DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty],
                              [IntrNoMem]>;
  def int_ppc_mulhwu
      : ClangBuiltin<"__builtin_ppc_mulhwu">,
        DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty],
                              [IntrNoMem]>;
  def int_ppc_maddhd
      : ClangBuiltin<"__builtin_ppc_maddhd">,
        DefaultAttrsIntrinsic<[llvm_i64_ty], [llvm_i64_ty, llvm_i64_ty,
                               llvm_i64_ty], [IntrNoMem]>;
  def int_ppc_maddhdu
      : ClangBuiltin<"__builtin_ppc_maddhdu">,
        DefaultAttrsIntrinsic<[llvm_i64_ty], [llvm_i64_ty, llvm_i64_ty,
                               llvm_i64_ty], [IntrNoMem]>;
  def int_ppc_maddld
      : ClangBuiltin<"__builtin_ppc_maddld">,
        DefaultAttrsIntrinsic<[llvm_i64_ty], [llvm_i64_ty, llvm_i64_ty,
                               llvm_i64_ty], [IntrNoMem]>;
  // load
  def int_ppc_load2r
      : DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_ptr_ty],
                              [IntrReadMem, IntrArgMemOnly]>;
  def int_ppc_load4r
      : ClangBuiltin<"__builtin_ppc_load4r">,
        DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_ptr_ty],
                              [IntrReadMem, IntrArgMemOnly]>;
  def int_ppc_load8r
      : ClangBuiltin<"__builtin_ppc_load8r">,
        DefaultAttrsIntrinsic<[llvm_i64_ty], [llvm_ptr_ty],
                              [IntrReadMem, IntrArgMemOnly]>;
  // store
  def int_ppc_store2r
      : ClangBuiltin<"__builtin_ppc_store2r">,
        Intrinsic<[], [llvm_i32_ty, llvm_ptr_ty], [IntrWriteMem]>;
  def int_ppc_store4r
      : ClangBuiltin<"__builtin_ppc_store4r">,
        Intrinsic<[], [llvm_i32_ty, llvm_ptr_ty], [IntrWriteMem]>;
  def int_ppc_store8r
      : ClangBuiltin<"__builtin_ppc_store8r">,
        Intrinsic<[], [llvm_i64_ty, llvm_ptr_ty], [IntrWriteMem]>;
  def int_ppc_insert_exp
      : ClangBuiltin<"__builtin_ppc_insert_exp">,
        DefaultAttrsIntrinsic<[llvm_double_ty], [llvm_double_ty, llvm_i64_ty],
                              [IntrNoMem]>;
  def int_ppc_extract_exp
      : ClangBuiltin<"__builtin_ppc_extract_exp">,
        DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_double_ty], [IntrNoMem]>;
  def int_ppc_extract_sig
      : ClangBuiltin<"__builtin_ppc_extract_sig">,
        DefaultAttrsIntrinsic<[llvm_i64_ty], [llvm_double_ty], [IntrNoMem]>;
  def int_ppc_mtfsb0
      : ClangBuiltin<"__builtin_ppc_mtfsb0">,
        DefaultAttrsIntrinsic<[], [llvm_i32_ty],
                              [IntrNoMem, IntrHasSideEffects,
                               ImmArg<ArgIndex<0>>]>;
  def int_ppc_mtfsb1
      : ClangBuiltin<"__builtin_ppc_mtfsb1">,
        DefaultAttrsIntrinsic<[], [llvm_i32_ty],
                              [IntrNoMem, IntrHasSideEffects,
                               ImmArg<ArgIndex<0>>]>;
  def int_ppc_mtfsf :
        DefaultAttrsIntrinsic<[], [llvm_i32_ty, llvm_double_ty],
                              [IntrNoMem, IntrHasSideEffects,
                               ImmArg<ArgIndex<0>>]>;
  def int_ppc_mtfsfi
      : ClangBuiltin<"__builtin_ppc_mtfsfi">,
        DefaultAttrsIntrinsic<[], [llvm_i32_ty, llvm_i32_ty],
                              [IntrNoMem, IntrHasSideEffects,
                               ImmArg<ArgIndex<0>>,ImmArg<ArgIndex<1>>]>;
  def int_ppc_fmsub
      : ClangBuiltin<"__builtin_ppc_fmsub">,
        DefaultAttrsIntrinsic<[llvm_double_ty],
                              [llvm_double_ty, llvm_double_ty, llvm_double_ty],
                              [IntrNoMem]>;
  def int_ppc_fmsubs
      : ClangBuiltin<"__builtin_ppc_fmsubs">,
        DefaultAttrsIntrinsic<[llvm_float_ty],
                              [llvm_float_ty, llvm_float_ty, llvm_float_ty],
                              [IntrNoMem]>;
  def int_ppc_fnmadd
      : ClangBuiltin<"__builtin_ppc_fnmadd">,
        DefaultAttrsIntrinsic<[llvm_double_ty],
                              [llvm_double_ty, llvm_double_ty, llvm_double_ty],
                              [IntrNoMem]>;
  def int_ppc_fnmadds
      : ClangBuiltin<"__builtin_ppc_fnmadds">,
        DefaultAttrsIntrinsic<[llvm_float_ty],
                              [llvm_float_ty, llvm_float_ty, llvm_float_ty],
                              [IntrNoMem]>;
  def int_ppc_fnmsub
      : DefaultAttrsIntrinsic<[llvm_anyfloat_ty],
                              [LLVMMatchType<0>, LLVMMatchType<0>,
                               LLVMMatchType<0>],
                              [IntrNoMem]>;
  def int_ppc_fre
      : ClangBuiltin<"__builtin_ppc_fre">,
        DefaultAttrsIntrinsic<[llvm_double_ty], [llvm_double_ty], [IntrNoMem]>;
  def int_ppc_fres
      : ClangBuiltin<"__builtin_ppc_fres">,
        DefaultAttrsIntrinsic<[llvm_float_ty], [llvm_float_ty], [IntrNoMem]>;
  def int_ppc_addex
      : ClangBuiltin<"__builtin_ppc_addex">,
        DefaultAttrsIntrinsic<[llvm_i64_ty], [llvm_i64_ty, llvm_i64_ty, llvm_i32_ty],
                              [IntrNoMem, IntrHasSideEffects, ImmArg<ArgIndex<2>>]>;
  def int_ppc_fsel : ClangBuiltin<"__builtin_ppc_fsel">,
      DefaultAttrsIntrinsic<[llvm_double_ty], [llvm_double_ty, llvm_double_ty, 
                             llvm_double_ty], [IntrNoMem]>;
  def int_ppc_fsels : ClangBuiltin<"__builtin_ppc_fsels">,
      DefaultAttrsIntrinsic<[llvm_float_ty], [llvm_float_ty, llvm_float_ty,
                             llvm_float_ty], [IntrNoMem]>;
  def int_ppc_frsqrte : ClangBuiltin<"__builtin_ppc_frsqrte">,
      DefaultAttrsIntrinsic<[llvm_double_ty], [llvm_double_ty], [IntrNoMem]>;
  def int_ppc_frsqrtes : ClangBuiltin<"__builtin_ppc_frsqrtes">,
      DefaultAttrsIntrinsic<[llvm_float_ty], [llvm_float_ty], [IntrNoMem]>;
  def int_ppc_compare_exp_uo : ClangBuiltin<"__builtin_ppc_compare_exp_uo">,
      DefaultAttrsIntrinsic<[llvm_i32_ty],
                            [llvm_double_ty, llvm_double_ty],
                            [IntrNoMem]>;
  def int_ppc_compare_exp_lt : ClangBuiltin<"__builtin_ppc_compare_exp_lt">,
      DefaultAttrsIntrinsic<[llvm_i32_ty], 
                            [llvm_double_ty, llvm_double_ty],
                            [IntrNoMem]>;
  def int_ppc_compare_exp_gt : ClangBuiltin<"__builtin_ppc_compare_exp_gt">,
      DefaultAttrsIntrinsic<[llvm_i32_ty],
                            [llvm_double_ty, llvm_double_ty],
                            [IntrNoMem]>;
  def int_ppc_compare_exp_eq : ClangBuiltin<"__builtin_ppc_compare_exp_eq">,
      DefaultAttrsIntrinsic<[llvm_i32_ty], 
                            [llvm_double_ty, llvm_double_ty],
                            [IntrNoMem]>;
  def int_ppc_test_data_class
      : DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_anyfloat_ty, llvm_i32_ty],
                              [IntrNoMem, ImmArg<ArgIndex<1>>]>;
  def int_ppc_fnabs
      : ClangBuiltin<"__builtin_ppc_fnabs">,
        DefaultAttrsIntrinsic<[llvm_double_ty], [llvm_double_ty], [IntrNoMem]>;
  def int_ppc_fnabss
      : ClangBuiltin<"__builtin_ppc_fnabss">,
        DefaultAttrsIntrinsic<[llvm_float_ty], [llvm_float_ty], [IntrNoMem]>;

  def int_ppc_convert_f128_to_ppcf128
      : DefaultAttrsIntrinsic<[llvm_ppcf128_ty], [llvm_f128_ty], [IntrNoMem]>;
  def int_ppc_convert_ppcf128_to_f128
      : DefaultAttrsIntrinsic<[llvm_f128_ty], [llvm_ppcf128_ty], [IntrNoMem]>;
}

//===----------------------------------------------------------------------===//
// PowerPC Atomic Intrinsic Definitions.
let TargetPrefix = "ppc" in {
  class AtomicRMW128Intrinsic
    : Intrinsic<[llvm_i64_ty, llvm_i64_ty],
                [llvm_ptr_ty, llvm_i64_ty, llvm_i64_ty],
                [IntrArgMemOnly, NoCapture<ArgIndex<0>>]>;
  def int_ppc_atomicrmw_xchg_i128 : AtomicRMW128Intrinsic;
  def int_ppc_atomicrmw_add_i128  : AtomicRMW128Intrinsic;
  def int_ppc_atomicrmw_sub_i128  : AtomicRMW128Intrinsic;
  def int_ppc_atomicrmw_and_i128  : AtomicRMW128Intrinsic;
  def int_ppc_atomicrmw_or_i128   : AtomicRMW128Intrinsic;
  def int_ppc_atomicrmw_xor_i128  : AtomicRMW128Intrinsic;
  def int_ppc_atomicrmw_nand_i128 : AtomicRMW128Intrinsic;
  def int_ppc_cmpxchg_i128 : Intrinsic<[llvm_i64_ty, llvm_i64_ty],
                                       [llvm_ptr_ty,
                                        llvm_i64_ty, llvm_i64_ty,
                                        llvm_i64_ty, llvm_i64_ty],
                                       [IntrArgMemOnly, NoCapture<ArgIndex<0>>]>;
  def int_ppc_atomic_load_i128 :
    Intrinsic<[llvm_i64_ty, llvm_i64_ty],
              [llvm_ptr_ty],
              [IntrArgMemOnly, IntrReadMem, NoCapture<ArgIndex<0>>]>;
  def int_ppc_atomic_store_i128 :
    Intrinsic<[], [llvm_i64_ty, llvm_i64_ty, llvm_ptr_ty],
              [IntrArgMemOnly, IntrWriteMem, NoCapture<ArgIndex<2>>]>;
}

// AMO intrisics
let TargetPrefix = "ppc" in {
 def int_ppc_amo_lwat : ClangBuiltin<"__builtin_amo_lwat">,
    DefaultAttrsIntrinsic<[llvm_i32_ty],[llvm_ptr_ty,
                           llvm_i32_ty, llvm_i32_ty],
                          [IntrArgMemOnly, ImmArg<ArgIndex<2>>]>;
 def int_ppc_amo_ldat : ClangBuiltin<"__builtin_amo_ldat">,
    DefaultAttrsIntrinsic<[llvm_i64_ty],[llvm_ptr_ty,
                           llvm_i64_ty, llvm_i32_ty],
                          [IntrArgMemOnly, ImmArg<ArgIndex<2>>]>;
  def int_ppc_amo_lwat_cond : ClangBuiltin<"__builtin_amo_lwat_cond">,
    DefaultAttrsIntrinsic<[llvm_i32_ty],[llvm_ptr_ty,
                           llvm_i32_ty],
                          [IntrArgMemOnly, ImmArg<ArgIndex<1>>]>;
 def int_ppc_amo_ldat_cond : ClangBuiltin<"__builtin_amo_ldat_cond">,
    DefaultAttrsIntrinsic<[llvm_i64_ty],[llvm_ptr_ty,
                           llvm_i32_ty],
                          [IntrArgMemOnly, ImmArg<ArgIndex<1>>]>;

  def int_ppc_amo_stwat : ClangBuiltin<"__builtin_amo_stwat">,
    DefaultAttrsIntrinsic<[],[llvm_ptr_ty,
                           llvm_i32_ty, llvm_i32_ty],
                          [IntrArgMemOnly, ImmArg<ArgIndex<2>>]>;
 def int_ppc_amo_stdat : ClangBuiltin<"__builtin_amo_stdat">,
    DefaultAttrsIntrinsic<[],[llvm_ptr_ty,
                           llvm_i64_ty, llvm_i32_ty],
                          [IntrArgMemOnly, ImmArg<ArgIndex<2>>]>;
 def int_ppc_amo_lwat_csne : ClangBuiltin<"__builtin_amo_lwat_csne">,
    DefaultAttrsIntrinsic<[llvm_i32_ty],[llvm_ptr_ty,
                           llvm_i32_ty, llvm_i32_ty],
                          [IntrArgMemOnly]>;
 def int_ppc_amo_ldat_csne : ClangBuiltin<"__builtin_amo_ldat_csne">,
    DefaultAttrsIntrinsic<[llvm_i64_ty],[llvm_ptr_ty,
                           llvm_i64_ty, llvm_i64_ty],
                          [IntrArgMemOnly]>;

  // Elliptic Curve Cryptography Intrinsics
  def int_ppc_xxmulmul : ClangBuiltin<"__builtin_xxmulmul">,
      DefaultAttrsIntrinsic<[llvm_v16i8_ty],
                            [llvm_v16i8_ty, llvm_v16i8_ty, llvm_i32_ty],
                            [IntrNoMem, ImmArg<ArgIndex<2>>]>;
  def int_ppc_xxmulmulhiadd : ClangBuiltin<"__builtin_xxmulmulhiadd">,
      DefaultAttrsIntrinsic<[llvm_v16i8_ty],
                            [llvm_v16i8_ty, llvm_v16i8_ty, llvm_i32_ty,
                             llvm_i32_ty, llvm_i32_ty],
                            [IntrNoMem, ImmArg<ArgIndex<2>>,
                             ImmArg<ArgIndex<3>>, ImmArg<ArgIndex<4>>]>;
  def int_ppc_xxmulmulloadd : ClangBuiltin<"__builtin_xxmulmulloadd">,
      DefaultAttrsIntrinsic<[llvm_v16i8_ty],
                            [llvm_v16i8_ty, llvm_v16i8_ty, llvm_i32_ty,
                             llvm_i32_ty],
                            [IntrNoMem, ImmArg<ArgIndex<2>>,
                             ImmArg<ArgIndex<3>>]>;
  def int_ppc_xxssumudm : ClangBuiltin<"__builtin_xxssumudm">,
      DefaultAttrsIntrinsic<[llvm_v16i8_ty],
                            [llvm_v16i8_ty, llvm_v16i8_ty, llvm_i32_ty],
                            [IntrNoMem, ImmArg<ArgIndex<2>>]>;
  def int_ppc_xxssumudmc : ClangBuiltin<"__builtin_xxssumudmc">,
      DefaultAttrsIntrinsic<[llvm_v16i8_ty],
                            [llvm_v16i8_ty, llvm_v16i8_ty, llvm_i32_ty],
                            [IntrNoMem, ImmArg<ArgIndex<2>>]>;
  def int_ppc_xxssumudmcext : ClangBuiltin<"__builtin_xxssumudmcext">,
      DefaultAttrsIntrinsic<[llvm_v16i8_ty],
                            [llvm_v16i8_ty, llvm_v16i8_ty, llvm_v16i8_ty,
                             llvm_i32_ty],
                            [IntrNoMem, ImmArg<ArgIndex<3>>]>;
  def int_ppc_xsaddadduqm : ClangBuiltin<"__builtin_xsaddadduqm">,
      DefaultAttrsIntrinsic<[llvm_v16i8_ty],
                            [llvm_v16i8_ty, llvm_v16i8_ty],
                            [IntrNoMem]>;
  def int_ppc_xsaddaddsuqm : ClangBuiltin<"__builtin_xsaddaddsuqm">,
      DefaultAttrsIntrinsic<[llvm_v16i8_ty],
                            [llvm_v16i8_ty, llvm_v16i8_ty],
                            [IntrNoMem]>;
  def int_ppc_xsaddsubuqm : ClangBuiltin<"__builtin_xsaddsubuqm">,
      DefaultAttrsIntrinsic<[llvm_v16i8_ty],
                            [llvm_v16i8_ty, llvm_v16i8_ty],
                            [IntrNoMem]>;
  def int_ppc_xsaddsubsuqm : ClangBuiltin<"__builtin_xsaddsubsuqm">,
      DefaultAttrsIntrinsic<[llvm_v16i8_ty],
                            [llvm_v16i8_ty, llvm_v16i8_ty],
                            [IntrNoMem]>;
  def int_ppc_xsmerge2t1uqm : ClangBuiltin<"__builtin_xsmerge2t1uqm">,
      DefaultAttrsIntrinsic<[llvm_v16i8_ty],
                            [llvm_v16i8_ty, llvm_v16i8_ty],
                            [IntrNoMem]>;
  def int_ppc_xsmerge2t2uqm : ClangBuiltin<"__builtin_xsmerge2t2uqm">,
      DefaultAttrsIntrinsic<[llvm_v16i8_ty],
                            [llvm_v16i8_ty, llvm_v16i8_ty],
                            [IntrNoMem]>;
  def int_ppc_xsmerge2t3uqm : ClangBuiltin<"__builtin_xsmerge2t3uqm">,
      DefaultAttrsIntrinsic<[llvm_v16i8_ty],
                            [llvm_v16i8_ty, llvm_v16i8_ty],
                            [IntrNoMem]>;
  def int_ppc_xsmerge3t1uqm : ClangBuiltin<"__builtin_xsmerge3t1uqm">,
      DefaultAttrsIntrinsic<[llvm_v16i8_ty],
                            [llvm_v16i8_ty, llvm_v16i8_ty],
                            [IntrNoMem]>;
  def int_ppc_xsrebase2t1uqm : ClangBuiltin<"__builtin_xsrebase2t1uqm">,
      DefaultAttrsIntrinsic<[llvm_v16i8_ty],
                            [llvm_v16i8_ty, llvm_v16i8_ty],
                            [IntrNoMem]>;
  def int_ppc_xsrebase2t2uqm : ClangBuiltin<"__builtin_xsrebase2t2uqm">,
      DefaultAttrsIntrinsic<[llvm_v16i8_ty],
                            [llvm_v16i8_ty, llvm_v16i8_ty],
                            [IntrNoMem]>;
  def int_ppc_xsrebase2t3uqm : ClangBuiltin<"__builtin_xsrebase2t3uqm">,
      DefaultAttrsIntrinsic<[llvm_v16i8_ty],
                            [llvm_v16i8_ty, llvm_v16i8_ty],
                            [IntrNoMem]>;
  def int_ppc_xsrebase2t4uqm : ClangBuiltin<"__builtin_xsrebase2t4uqm">,
      DefaultAttrsIntrinsic<[llvm_v16i8_ty],
                            [llvm_v16i8_ty, llvm_v16i8_ty],
                            [IntrNoMem]>;
  def int_ppc_xsrebase3t1uqm : ClangBuiltin<"__builtin_xsrebase3t1uqm">,
      DefaultAttrsIntrinsic<[llvm_v16i8_ty],
                            [llvm_v16i8_ty, llvm_v16i8_ty],
                            [IntrNoMem]>;
  def int_ppc_xsrebase3t2uqm : ClangBuiltin<"__builtin_xsrebase3t2uqm">,
      DefaultAttrsIntrinsic<[llvm_v16i8_ty],
                            [llvm_v16i8_ty, llvm_v16i8_ty],
                            [IntrNoMem]>;
  def int_ppc_xsrebase3t3uqm : ClangBuiltin<"__builtin_xsrebase3t3uqm">,
      DefaultAttrsIntrinsic<[llvm_v16i8_ty],
                            [llvm_v16i8_ty, llvm_v16i8_ty],
                            [IntrNoMem]>;
}

//===----------------------------------------------------------------------===//
// SPE operations (SPE2PIM 3.7.1 and 3.7.2) on 64-bit SPE vectors, as <2 x i32>.
// The ones that read or write the accumulator access inaccessible memory.

// BEGIN SPE intrinsics (generated by plans/tools/gen_spe_intrinsics.py)
let TargetPrefix = "ppc" in {
// Defines the __builtin_spe_brinc instruction.
def int_ppc_spe_brinc : ClangBuiltin<"__builtin_spe_brinc">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_circinc instruction.
def int_ppc_spe_circinc : ClangBuiltin<"__builtin_spe_circinc">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evabs instruction.
def int_ppc_spe_evabs : ClangBuiltin<"__builtin_spe_evabs">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evabsb instruction.
def int_ppc_spe_evabsb : ClangBuiltin<"__builtin_spe_evabsb">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evabsbs instruction.
def int_ppc_spe_evabsbs : ClangBuiltin<"__builtin_spe_evabsbs">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evabsd instruction.
def int_ppc_spe_evabsd : ClangBuiltin<"__builtin_spe_evabsd">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evabsdifsb instruction.
def int_ppc_spe_evabsdifsb : ClangBuiltin<"__builtin_spe_evabsdifsb">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evabsdifsh instruction.
def int_ppc_spe_evabsdifsh : ClangBuiltin<"__builtin_spe_evabsdifsh">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evabsdifsw instruction.
def int_ppc_spe_evabsdifsw : ClangBuiltin<"__builtin_spe_evabsdifsw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evabsdifub instruction.
def int_ppc_spe_evabsdifub : ClangBuiltin<"__builtin_spe_evabsdifub">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evabsdifuh instruction.
def int_ppc_spe_evabsdifuh : ClangBuiltin<"__builtin_spe_evabsdifuh">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evabsdifuw instruction.
def int_ppc_spe_evabsdifuw : ClangBuiltin<"__builtin_spe_evabsdifuw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evabsds instruction.
def int_ppc_spe_evabsds : ClangBuiltin<"__builtin_spe_evabsds">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evabsh instruction.
def int_ppc_spe_evabsh : ClangBuiltin<"__builtin_spe_evabsh">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evabshs instruction.
def int_ppc_spe_evabshs : ClangBuiltin<"__builtin_spe_evabshs">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evabss instruction.
def int_ppc_spe_evabss : ClangBuiltin<"__builtin_spe_evabss">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evadd2subf2h instruction.
def int_ppc_spe_evadd2subf2h : ClangBuiltin<"__builtin_spe_evadd2subf2h">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evadd2subf2hss instruction.
def int_ppc_spe_evadd2subf2hss : ClangBuiltin<"__builtin_spe_evadd2subf2hss">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evaddb instruction.
def int_ppc_spe_evaddb : ClangBuiltin<"__builtin_spe_evaddb">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evaddbss instruction.
def int_ppc_spe_evaddbss : ClangBuiltin<"__builtin_spe_evaddbss">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evaddbus instruction.
def int_ppc_spe_evaddbus : ClangBuiltin<"__builtin_spe_evaddbus">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evaddd instruction.
def int_ppc_spe_evaddd : ClangBuiltin<"__builtin_spe_evaddd">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evadddss instruction.
def int_ppc_spe_evadddss : ClangBuiltin<"__builtin_spe_evadddss">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evadddus instruction.
def int_ppc_spe_evadddus : ClangBuiltin<"__builtin_spe_evadddus">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evaddh instruction.
def int_ppc_spe_evaddh : ClangBuiltin<"__builtin_spe_evaddh">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evaddhhisw instruction.
def int_ppc_spe_evaddhhisw : ClangBuiltin<"__builtin_spe_evaddhhisw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evaddhhiuw instruction.
def int_ppc_spe_evaddhhiuw : ClangBuiltin<"__builtin_spe_evaddhhiuw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evaddhlosw instruction.
def int_ppc_spe_evaddhlosw : ClangBuiltin<"__builtin_spe_evaddhlosw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evaddhlouw instruction.
def int_ppc_spe_evaddhlouw : ClangBuiltin<"__builtin_spe_evaddhlouw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evaddhss instruction.
def int_ppc_spe_evaddhss : ClangBuiltin<"__builtin_spe_evaddhss">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evaddhus instruction.
def int_ppc_spe_evaddhus : ClangBuiltin<"__builtin_spe_evaddhus">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evaddhx instruction.
def int_ppc_spe_evaddhx : ClangBuiltin<"__builtin_spe_evaddhx">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evaddhxss instruction.
def int_ppc_spe_evaddhxss : ClangBuiltin<"__builtin_spe_evaddhxss">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evaddhxus instruction.
def int_ppc_spe_evaddhxus : ClangBuiltin<"__builtin_spe_evaddhxus">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evaddib instruction.
def int_ppc_spe_evaddib : ClangBuiltin<"__builtin_spe_evaddib">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<1>>]>;
// Defines the __builtin_spe_evaddih instruction.
def int_ppc_spe_evaddih : ClangBuiltin<"__builtin_spe_evaddih">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<1>>]>;
// Defines the __builtin_spe_evaddiw instruction.
def int_ppc_spe_evaddiw : ClangBuiltin<"__builtin_spe_evaddiw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<1>>]>;
// Defines the __builtin_spe_evaddsmiaa instruction.
def int_ppc_spe_evaddsmiaa : ClangBuiltin<"__builtin_spe_evaddsmiaa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evaddsmiaaw instruction.
def int_ppc_spe_evaddsmiaaw : ClangBuiltin<"__builtin_spe_evaddsmiaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evaddssiaa instruction.
def int_ppc_spe_evaddssiaa : ClangBuiltin<"__builtin_spe_evaddssiaa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evaddssiaaw instruction.
def int_ppc_spe_evaddssiaaw : ClangBuiltin<"__builtin_spe_evaddssiaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evaddsubfh instruction.
def int_ppc_spe_evaddsubfh : ClangBuiltin<"__builtin_spe_evaddsubfh">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evaddsubfhss instruction.
def int_ppc_spe_evaddsubfhss : ClangBuiltin<"__builtin_spe_evaddsubfhss">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evaddsubfhx instruction.
def int_ppc_spe_evaddsubfhx : ClangBuiltin<"__builtin_spe_evaddsubfhx">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evaddsubfhxss instruction.
def int_ppc_spe_evaddsubfhxss : ClangBuiltin<"__builtin_spe_evaddsubfhxss">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evaddsubfw instruction.
def int_ppc_spe_evaddsubfw : ClangBuiltin<"__builtin_spe_evaddsubfw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evaddsubfwss instruction.
def int_ppc_spe_evaddsubfwss : ClangBuiltin<"__builtin_spe_evaddsubfwss">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evaddsubfwx instruction.
def int_ppc_spe_evaddsubfwx : ClangBuiltin<"__builtin_spe_evaddsubfwx">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evaddsubfwxss instruction.
def int_ppc_spe_evaddsubfwxss : ClangBuiltin<"__builtin_spe_evaddsubfwxss">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evaddumiaaw instruction.
def int_ppc_spe_evaddumiaaw : ClangBuiltin<"__builtin_spe_evaddumiaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evaddusiaa instruction.
def int_ppc_spe_evaddusiaa : ClangBuiltin<"__builtin_spe_evaddusiaa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evaddusiaaw instruction.
def int_ppc_spe_evaddusiaaw : ClangBuiltin<"__builtin_spe_evaddusiaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evaddw instruction.
def int_ppc_spe_evaddw : ClangBuiltin<"__builtin_spe_evaddw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evaddwegsf instruction.
def int_ppc_spe_evaddwegsf : ClangBuiltin<"__builtin_spe_evaddwegsf">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evaddwegsi instruction.
def int_ppc_spe_evaddwegsi : ClangBuiltin<"__builtin_spe_evaddwegsi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evaddwogsf instruction.
def int_ppc_spe_evaddwogsf : ClangBuiltin<"__builtin_spe_evaddwogsf">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evaddwogsi instruction.
def int_ppc_spe_evaddwogsi : ClangBuiltin<"__builtin_spe_evaddwogsi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evaddwss instruction.
def int_ppc_spe_evaddwss : ClangBuiltin<"__builtin_spe_evaddwss">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evaddwus instruction.
def int_ppc_spe_evaddwus : ClangBuiltin<"__builtin_spe_evaddwus">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evaddwx instruction.
def int_ppc_spe_evaddwx : ClangBuiltin<"__builtin_spe_evaddwx">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evaddwxss instruction.
def int_ppc_spe_evaddwxss : ClangBuiltin<"__builtin_spe_evaddwxss">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evaddwxus instruction.
def int_ppc_spe_evaddwxus : ClangBuiltin<"__builtin_spe_evaddwxus">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evand instruction.
def int_ppc_spe_evand : ClangBuiltin<"__builtin_spe_evand">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evandc instruction.
def int_ppc_spe_evandc : ClangBuiltin<"__builtin_spe_evandc">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evavgbs instruction.
def int_ppc_spe_evavgbs : ClangBuiltin<"__builtin_spe_evavgbs">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evavgbsr instruction.
def int_ppc_spe_evavgbsr : ClangBuiltin<"__builtin_spe_evavgbsr">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evavgbu instruction.
def int_ppc_spe_evavgbu : ClangBuiltin<"__builtin_spe_evavgbu">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evavgbur instruction.
def int_ppc_spe_evavgbur : ClangBuiltin<"__builtin_spe_evavgbur">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evavgds instruction.
def int_ppc_spe_evavgds : ClangBuiltin<"__builtin_spe_evavgds">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evavgdsr instruction.
def int_ppc_spe_evavgdsr : ClangBuiltin<"__builtin_spe_evavgdsr">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evavgdu instruction.
def int_ppc_spe_evavgdu : ClangBuiltin<"__builtin_spe_evavgdu">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evavgdur instruction.
def int_ppc_spe_evavgdur : ClangBuiltin<"__builtin_spe_evavgdur">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evavghs instruction.
def int_ppc_spe_evavghs : ClangBuiltin<"__builtin_spe_evavghs">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evavghsr instruction.
def int_ppc_spe_evavghsr : ClangBuiltin<"__builtin_spe_evavghsr">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evavghu instruction.
def int_ppc_spe_evavghu : ClangBuiltin<"__builtin_spe_evavghu">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evavghur instruction.
def int_ppc_spe_evavghur : ClangBuiltin<"__builtin_spe_evavghur">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evavgws instruction.
def int_ppc_spe_evavgws : ClangBuiltin<"__builtin_spe_evavgws">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evavgwsr instruction.
def int_ppc_spe_evavgwsr : ClangBuiltin<"__builtin_spe_evavgwsr">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evavgwu instruction.
def int_ppc_spe_evavgwu : ClangBuiltin<"__builtin_spe_evavgwu">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evavgwur instruction.
def int_ppc_spe_evavgwur : ClangBuiltin<"__builtin_spe_evavgwur">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evclrbe instruction.
def int_ppc_spe_evclrbe : ClangBuiltin<"__builtin_spe_evclrbe">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<1>>]>;
// Defines the __builtin_spe_evclrbo instruction.
def int_ppc_spe_evclrbo : ClangBuiltin<"__builtin_spe_evclrbo">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<1>>]>;
// Defines the __builtin_spe_evclrh instruction.
def int_ppc_spe_evclrh : ClangBuiltin<"__builtin_spe_evclrh">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<1>>]>;
// Defines the __builtin_spe_evcmpeq instruction.
def int_ppc_spe_evcmpeq : ClangBuiltin<"__builtin_spe_evcmpeq">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem, ImmArg<ArgIndex<0>>]>;
// Defines the __builtin_spe_evcmpgts instruction.
def int_ppc_spe_evcmpgts : ClangBuiltin<"__builtin_spe_evcmpgts">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem, ImmArg<ArgIndex<0>>]>;
// Defines the __builtin_spe_evcmpgtu instruction.
def int_ppc_spe_evcmpgtu : ClangBuiltin<"__builtin_spe_evcmpgtu">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem, ImmArg<ArgIndex<0>>]>;
// Defines the __builtin_spe_evcmplts instruction.
def int_ppc_spe_evcmplts : ClangBuiltin<"__builtin_spe_evcmplts">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem, ImmArg<ArgIndex<0>>]>;
// Defines the __builtin_spe_evcmpltu instruction.
def int_ppc_spe_evcmpltu : ClangBuiltin<"__builtin_spe_evcmpltu">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem, ImmArg<ArgIndex<0>>]>;
// Defines the __builtin_spe_evcntlsh instruction.
def int_ppc_spe_evcntlsh : ClangBuiltin<"__builtin_spe_evcntlsh">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evcntlsw instruction.
def int_ppc_spe_evcntlsw : ClangBuiltin<"__builtin_spe_evcntlsw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evcntlzh instruction.
def int_ppc_spe_evcntlzh : ClangBuiltin<"__builtin_spe_evcntlzh">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evcntlzw instruction.
def int_ppc_spe_evcntlzw : ClangBuiltin<"__builtin_spe_evcntlzw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdiff2his instruction.
def int_ppc_spe_evdiff2his : ClangBuiltin<"__builtin_spe_evdiff2his">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdiff2hisa instruction.
def int_ppc_spe_evdiff2hisa : ClangBuiltin<"__builtin_spe_evdiff2hisa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdiff2hisaaw instruction.
def int_ppc_spe_evdiff2hisaaw : ClangBuiltin<"__builtin_spe_evdiff2hisaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdivs instruction.
def int_ppc_spe_evdivs : ClangBuiltin<"__builtin_spe_evdivs">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdivu instruction.
def int_ppc_spe_evdivu : ClangBuiltin<"__builtin_spe_evdivu">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdivws instruction.
def int_ppc_spe_evdivws : ClangBuiltin<"__builtin_spe_evdivws">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdivwsf instruction.
def int_ppc_spe_evdivwsf : ClangBuiltin<"__builtin_spe_evdivwsf">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdivwu instruction.
def int_ppc_spe_evdivwu : ClangBuiltin<"__builtin_spe_evdivwu">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdivwuf instruction.
def int_ppc_spe_evdivwuf : ClangBuiltin<"__builtin_spe_evdivwuf">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdlveb instruction.
def int_ppc_spe_evdlveb : ClangBuiltin<"__builtin_spe_evdlveb">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdlveh instruction.
def int_ppc_spe_evdlveh : ClangBuiltin<"__builtin_spe_evdlveh">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdlveob instruction.
def int_ppc_spe_evdlveob : ClangBuiltin<"__builtin_spe_evdlveob">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdlveoh instruction.
def int_ppc_spe_evdlveoh : ClangBuiltin<"__builtin_spe_evdlveoh">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdlvob instruction.
def int_ppc_spe_evdlvob : ClangBuiltin<"__builtin_spe_evdlvob">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdlvoeb instruction.
def int_ppc_spe_evdlvoeb : ClangBuiltin<"__builtin_spe_evdlvoeb">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdlvoeh instruction.
def int_ppc_spe_evdlvoeh : ClangBuiltin<"__builtin_spe_evdlvoeh">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdlvoh instruction.
def int_ppc_spe_evdlvoh : ClangBuiltin<"__builtin_spe_evdlvoh">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdotp4hgasmf instruction.
def int_ppc_spe_evdotp4hgasmf : ClangBuiltin<"__builtin_spe_evdotp4hgasmf">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdotp4hgasmfa instruction.
def int_ppc_spe_evdotp4hgasmfa : ClangBuiltin<"__builtin_spe_evdotp4hgasmfa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotp4hgasmfaa instruction.
def int_ppc_spe_evdotp4hgasmfaa : ClangBuiltin<"__builtin_spe_evdotp4hgasmfaa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotp4hgasmfaa3 instruction.
def int_ppc_spe_evdotp4hgasmfaa3 : ClangBuiltin<"__builtin_spe_evdotp4hgasmfaa3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotp4hgasmi instruction.
def int_ppc_spe_evdotp4hgasmi : ClangBuiltin<"__builtin_spe_evdotp4hgasmi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdotp4hgasmia instruction.
def int_ppc_spe_evdotp4hgasmia : ClangBuiltin<"__builtin_spe_evdotp4hgasmia">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotp4hgasmiaa instruction.
def int_ppc_spe_evdotp4hgasmiaa : ClangBuiltin<"__builtin_spe_evdotp4hgasmiaa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotp4hgasmiaa3 instruction.
def int_ppc_spe_evdotp4hgasmiaa3 : ClangBuiltin<"__builtin_spe_evdotp4hgasmiaa3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotp4hgasumi instruction.
def int_ppc_spe_evdotp4hgasumi : ClangBuiltin<"__builtin_spe_evdotp4hgasumi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdotp4hgasumia instruction.
def int_ppc_spe_evdotp4hgasumia : ClangBuiltin<"__builtin_spe_evdotp4hgasumia">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotp4hgasumiaa instruction.
def int_ppc_spe_evdotp4hgasumiaa : ClangBuiltin<"__builtin_spe_evdotp4hgasumiaa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotp4hgasumiaa3 instruction.
def int_ppc_spe_evdotp4hgasumiaa3 : ClangBuiltin<"__builtin_spe_evdotp4hgasumiaa3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotp4hgaumi instruction.
def int_ppc_spe_evdotp4hgaumi : ClangBuiltin<"__builtin_spe_evdotp4hgaumi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdotp4hgaumia instruction.
def int_ppc_spe_evdotp4hgaumia : ClangBuiltin<"__builtin_spe_evdotp4hgaumia">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotp4hgaumiaa instruction.
def int_ppc_spe_evdotp4hgaumiaa : ClangBuiltin<"__builtin_spe_evdotp4hgaumiaa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotp4hgaumiaa3 instruction.
def int_ppc_spe_evdotp4hgaumiaa3 : ClangBuiltin<"__builtin_spe_evdotp4hgaumiaa3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotp4hgssmf instruction.
def int_ppc_spe_evdotp4hgssmf : ClangBuiltin<"__builtin_spe_evdotp4hgssmf">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdotp4hgssmfa instruction.
def int_ppc_spe_evdotp4hgssmfa : ClangBuiltin<"__builtin_spe_evdotp4hgssmfa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotp4hgssmfaa instruction.
def int_ppc_spe_evdotp4hgssmfaa : ClangBuiltin<"__builtin_spe_evdotp4hgssmfaa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotp4hgssmfaa3 instruction.
def int_ppc_spe_evdotp4hgssmfaa3 : ClangBuiltin<"__builtin_spe_evdotp4hgssmfaa3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotp4hgssmi instruction.
def int_ppc_spe_evdotp4hgssmi : ClangBuiltin<"__builtin_spe_evdotp4hgssmi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdotp4hgssmia instruction.
def int_ppc_spe_evdotp4hgssmia : ClangBuiltin<"__builtin_spe_evdotp4hgssmia">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotp4hgssmiaa instruction.
def int_ppc_spe_evdotp4hgssmiaa : ClangBuiltin<"__builtin_spe_evdotp4hgssmiaa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotp4hgssmiaa3 instruction.
def int_ppc_spe_evdotp4hgssmiaa3 : ClangBuiltin<"__builtin_spe_evdotp4hgssmiaa3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotp4hxgasmf instruction.
def int_ppc_spe_evdotp4hxgasmf : ClangBuiltin<"__builtin_spe_evdotp4hxgasmf">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdotp4hxgasmfa instruction.
def int_ppc_spe_evdotp4hxgasmfa : ClangBuiltin<"__builtin_spe_evdotp4hxgasmfa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotp4hxgasmfaa instruction.
def int_ppc_spe_evdotp4hxgasmfaa : ClangBuiltin<"__builtin_spe_evdotp4hxgasmfaa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotp4hxgasmfaa3 instruction.
def int_ppc_spe_evdotp4hxgasmfaa3 : ClangBuiltin<"__builtin_spe_evdotp4hxgasmfaa3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotp4hxgasmi instruction.
def int_ppc_spe_evdotp4hxgasmi : ClangBuiltin<"__builtin_spe_evdotp4hxgasmi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdotp4hxgasmia instruction.
def int_ppc_spe_evdotp4hxgasmia : ClangBuiltin<"__builtin_spe_evdotp4hxgasmia">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotp4hxgasmiaa instruction.
def int_ppc_spe_evdotp4hxgasmiaa : ClangBuiltin<"__builtin_spe_evdotp4hxgasmiaa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotp4hxgasmiaa3 instruction.
def int_ppc_spe_evdotp4hxgasmiaa3 : ClangBuiltin<"__builtin_spe_evdotp4hxgasmiaa3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotp4hxgssmf instruction.
def int_ppc_spe_evdotp4hxgssmf : ClangBuiltin<"__builtin_spe_evdotp4hxgssmf">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdotp4hxgssmfa instruction.
def int_ppc_spe_evdotp4hxgssmfa : ClangBuiltin<"__builtin_spe_evdotp4hxgssmfa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotp4hxgssmfaa instruction.
def int_ppc_spe_evdotp4hxgssmfaa : ClangBuiltin<"__builtin_spe_evdotp4hxgssmfaa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotp4hxgssmfaa3 instruction.
def int_ppc_spe_evdotp4hxgssmfaa3 : ClangBuiltin<"__builtin_spe_evdotp4hxgssmfaa3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotp4hxgssmi instruction.
def int_ppc_spe_evdotp4hxgssmi : ClangBuiltin<"__builtin_spe_evdotp4hxgssmi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdotp4hxgssmia instruction.
def int_ppc_spe_evdotp4hxgssmia : ClangBuiltin<"__builtin_spe_evdotp4hxgssmia">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotp4hxgssmiaa instruction.
def int_ppc_spe_evdotp4hxgssmiaa : ClangBuiltin<"__builtin_spe_evdotp4hxgssmiaa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotp4hxgssmiaa3 instruction.
def int_ppc_spe_evdotp4hxgssmiaa3 : ClangBuiltin<"__builtin_spe_evdotp4hxgssmiaa3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpbasmi instruction.
def int_ppc_spe_evdotpbasmi : ClangBuiltin<"__builtin_spe_evdotpbasmi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdotpbasmia instruction.
def int_ppc_spe_evdotpbasmia : ClangBuiltin<"__builtin_spe_evdotpbasmia">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpbasmiaaw instruction.
def int_ppc_spe_evdotpbasmiaaw : ClangBuiltin<"__builtin_spe_evdotpbasmiaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpbasmiaaw3 instruction.
def int_ppc_spe_evdotpbasmiaaw3 : ClangBuiltin<"__builtin_spe_evdotpbasmiaaw3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpbasumi instruction.
def int_ppc_spe_evdotpbasumi : ClangBuiltin<"__builtin_spe_evdotpbasumi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdotpbasumia instruction.
def int_ppc_spe_evdotpbasumia : ClangBuiltin<"__builtin_spe_evdotpbasumia">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpbasumiaaw instruction.
def int_ppc_spe_evdotpbasumiaaw : ClangBuiltin<"__builtin_spe_evdotpbasumiaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpbasumiaaw3 instruction.
def int_ppc_spe_evdotpbasumiaaw3 : ClangBuiltin<"__builtin_spe_evdotpbasumiaaw3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpbaumi instruction.
def int_ppc_spe_evdotpbaumi : ClangBuiltin<"__builtin_spe_evdotpbaumi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdotpbaumia instruction.
def int_ppc_spe_evdotpbaumia : ClangBuiltin<"__builtin_spe_evdotpbaumia">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpbaumiaaw instruction.
def int_ppc_spe_evdotpbaumiaaw : ClangBuiltin<"__builtin_spe_evdotpbaumiaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpbaumiaaw3 instruction.
def int_ppc_spe_evdotpbaumiaaw3 : ClangBuiltin<"__builtin_spe_evdotpbaumiaaw3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotphasmi instruction.
def int_ppc_spe_evdotphasmi : ClangBuiltin<"__builtin_spe_evdotphasmi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdotphasmia instruction.
def int_ppc_spe_evdotphasmia : ClangBuiltin<"__builtin_spe_evdotphasmia">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotphasmiaaw instruction.
def int_ppc_spe_evdotphasmiaaw : ClangBuiltin<"__builtin_spe_evdotphasmiaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotphasmiaaw3 instruction.
def int_ppc_spe_evdotphasmiaaw3 : ClangBuiltin<"__builtin_spe_evdotphasmiaaw3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotphassf instruction.
def int_ppc_spe_evdotphassf : ClangBuiltin<"__builtin_spe_evdotphassf">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdotphassfa instruction.
def int_ppc_spe_evdotphassfa : ClangBuiltin<"__builtin_spe_evdotphassfa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotphassfaaw instruction.
def int_ppc_spe_evdotphassfaaw : ClangBuiltin<"__builtin_spe_evdotphassfaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotphassfaaw3 instruction.
def int_ppc_spe_evdotphassfaaw3 : ClangBuiltin<"__builtin_spe_evdotphassfaaw3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotphassfr instruction.
def int_ppc_spe_evdotphassfr : ClangBuiltin<"__builtin_spe_evdotphassfr">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdotphassfra instruction.
def int_ppc_spe_evdotphassfra : ClangBuiltin<"__builtin_spe_evdotphassfra">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotphassfraaw instruction.
def int_ppc_spe_evdotphassfraaw : ClangBuiltin<"__builtin_spe_evdotphassfraaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotphassfraaw3 instruction.
def int_ppc_spe_evdotphassfraaw3 : ClangBuiltin<"__builtin_spe_evdotphassfraaw3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotphassi instruction.
def int_ppc_spe_evdotphassi : ClangBuiltin<"__builtin_spe_evdotphassi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdotphassia instruction.
def int_ppc_spe_evdotphassia : ClangBuiltin<"__builtin_spe_evdotphassia">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotphassiaaw instruction.
def int_ppc_spe_evdotphassiaaw : ClangBuiltin<"__builtin_spe_evdotphassiaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotphassiaaw3 instruction.
def int_ppc_spe_evdotphassiaaw3 : ClangBuiltin<"__builtin_spe_evdotphassiaaw3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotphasumi instruction.
def int_ppc_spe_evdotphasumi : ClangBuiltin<"__builtin_spe_evdotphasumi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdotphasumia instruction.
def int_ppc_spe_evdotphasumia : ClangBuiltin<"__builtin_spe_evdotphasumia">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotphasumiaaw instruction.
def int_ppc_spe_evdotphasumiaaw : ClangBuiltin<"__builtin_spe_evdotphasumiaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotphasumiaaw3 instruction.
def int_ppc_spe_evdotphasumiaaw3 : ClangBuiltin<"__builtin_spe_evdotphasumiaaw3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotphasusi instruction.
def int_ppc_spe_evdotphasusi : ClangBuiltin<"__builtin_spe_evdotphasusi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdotphasusia instruction.
def int_ppc_spe_evdotphasusia : ClangBuiltin<"__builtin_spe_evdotphasusia">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotphasusiaaw instruction.
def int_ppc_spe_evdotphasusiaaw : ClangBuiltin<"__builtin_spe_evdotphasusiaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotphasusiaaw3 instruction.
def int_ppc_spe_evdotphasusiaaw3 : ClangBuiltin<"__builtin_spe_evdotphasusiaaw3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotphaumi instruction.
def int_ppc_spe_evdotphaumi : ClangBuiltin<"__builtin_spe_evdotphaumi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdotphaumia instruction.
def int_ppc_spe_evdotphaumia : ClangBuiltin<"__builtin_spe_evdotphaumia">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotphaumiaaw instruction.
def int_ppc_spe_evdotphaumiaaw : ClangBuiltin<"__builtin_spe_evdotphaumiaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotphaumiaaw3 instruction.
def int_ppc_spe_evdotphaumiaaw3 : ClangBuiltin<"__builtin_spe_evdotphaumiaaw3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotphausi instruction.
def int_ppc_spe_evdotphausi : ClangBuiltin<"__builtin_spe_evdotphausi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdotphausia instruction.
def int_ppc_spe_evdotphausia : ClangBuiltin<"__builtin_spe_evdotphausia">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotphausiaaw instruction.
def int_ppc_spe_evdotphausiaaw : ClangBuiltin<"__builtin_spe_evdotphausiaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotphausiaaw3 instruction.
def int_ppc_spe_evdotphausiaaw3 : ClangBuiltin<"__builtin_spe_evdotphausiaaw3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotphihcsmi instruction.
def int_ppc_spe_evdotphihcsmi : ClangBuiltin<"__builtin_spe_evdotphihcsmi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdotphihcsmia instruction.
def int_ppc_spe_evdotphihcsmia : ClangBuiltin<"__builtin_spe_evdotphihcsmia">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotphihcsmiaaw instruction.
def int_ppc_spe_evdotphihcsmiaaw : ClangBuiltin<"__builtin_spe_evdotphihcsmiaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotphihcsmiaaw3 instruction.
def int_ppc_spe_evdotphihcsmiaaw3 : ClangBuiltin<"__builtin_spe_evdotphihcsmiaaw3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotphihcssf instruction.
def int_ppc_spe_evdotphihcssf : ClangBuiltin<"__builtin_spe_evdotphihcssf">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdotphihcssfa instruction.
def int_ppc_spe_evdotphihcssfa : ClangBuiltin<"__builtin_spe_evdotphihcssfa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotphihcssfaaw instruction.
def int_ppc_spe_evdotphihcssfaaw : ClangBuiltin<"__builtin_spe_evdotphihcssfaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotphihcssfaaw3 instruction.
def int_ppc_spe_evdotphihcssfaaw3 : ClangBuiltin<"__builtin_spe_evdotphihcssfaaw3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotphihcssfr instruction.
def int_ppc_spe_evdotphihcssfr : ClangBuiltin<"__builtin_spe_evdotphihcssfr">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdotphihcssfra instruction.
def int_ppc_spe_evdotphihcssfra : ClangBuiltin<"__builtin_spe_evdotphihcssfra">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotphihcssfraaw instruction.
def int_ppc_spe_evdotphihcssfraaw : ClangBuiltin<"__builtin_spe_evdotphihcssfraaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotphihcssfraaw3 instruction.
def int_ppc_spe_evdotphihcssfraaw3 : ClangBuiltin<"__builtin_spe_evdotphihcssfraaw3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotphihcssi instruction.
def int_ppc_spe_evdotphihcssi : ClangBuiltin<"__builtin_spe_evdotphihcssi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdotphihcssia instruction.
def int_ppc_spe_evdotphihcssia : ClangBuiltin<"__builtin_spe_evdotphihcssia">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotphihcssiaaw instruction.
def int_ppc_spe_evdotphihcssiaaw : ClangBuiltin<"__builtin_spe_evdotphihcssiaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotphihcssiaaw3 instruction.
def int_ppc_spe_evdotphihcssiaaw3 : ClangBuiltin<"__builtin_spe_evdotphihcssiaaw3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotphssmi instruction.
def int_ppc_spe_evdotphssmi : ClangBuiltin<"__builtin_spe_evdotphssmi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdotphssmia instruction.
def int_ppc_spe_evdotphssmia : ClangBuiltin<"__builtin_spe_evdotphssmia">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotphssmiaaw instruction.
def int_ppc_spe_evdotphssmiaaw : ClangBuiltin<"__builtin_spe_evdotphssmiaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotphssmiaaw3 instruction.
def int_ppc_spe_evdotphssmiaaw3 : ClangBuiltin<"__builtin_spe_evdotphssmiaaw3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotphsssf instruction.
def int_ppc_spe_evdotphsssf : ClangBuiltin<"__builtin_spe_evdotphsssf">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdotphsssfa instruction.
def int_ppc_spe_evdotphsssfa : ClangBuiltin<"__builtin_spe_evdotphsssfa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotphsssfaaw instruction.
def int_ppc_spe_evdotphsssfaaw : ClangBuiltin<"__builtin_spe_evdotphsssfaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotphsssfaaw3 instruction.
def int_ppc_spe_evdotphsssfaaw3 : ClangBuiltin<"__builtin_spe_evdotphsssfaaw3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotphsssfr instruction.
def int_ppc_spe_evdotphsssfr : ClangBuiltin<"__builtin_spe_evdotphsssfr">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdotphsssfra instruction.
def int_ppc_spe_evdotphsssfra : ClangBuiltin<"__builtin_spe_evdotphsssfra">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotphsssfraaw instruction.
def int_ppc_spe_evdotphsssfraaw : ClangBuiltin<"__builtin_spe_evdotphsssfraaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotphsssfraaw3 instruction.
def int_ppc_spe_evdotphsssfraaw3 : ClangBuiltin<"__builtin_spe_evdotphsssfraaw3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotphsssiaaw instruction.
def int_ppc_spe_evdotphsssiaaw : ClangBuiltin<"__builtin_spe_evdotphsssiaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotphsssiaaw3 instruction.
def int_ppc_spe_evdotphsssiaaw3 : ClangBuiltin<"__builtin_spe_evdotphsssiaaw3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotplohcsmi instruction.
def int_ppc_spe_evdotplohcsmi : ClangBuiltin<"__builtin_spe_evdotplohcsmi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdotplohcsmia instruction.
def int_ppc_spe_evdotplohcsmia : ClangBuiltin<"__builtin_spe_evdotplohcsmia">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotplohcsmiaaw instruction.
def int_ppc_spe_evdotplohcsmiaaw : ClangBuiltin<"__builtin_spe_evdotplohcsmiaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotplohcsmiaaw3 instruction.
def int_ppc_spe_evdotplohcsmiaaw3 : ClangBuiltin<"__builtin_spe_evdotplohcsmiaaw3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotplohcssf instruction.
def int_ppc_spe_evdotplohcssf : ClangBuiltin<"__builtin_spe_evdotplohcssf">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdotplohcssfa instruction.
def int_ppc_spe_evdotplohcssfa : ClangBuiltin<"__builtin_spe_evdotplohcssfa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotplohcssfaaw instruction.
def int_ppc_spe_evdotplohcssfaaw : ClangBuiltin<"__builtin_spe_evdotplohcssfaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotplohcssfaaw3 instruction.
def int_ppc_spe_evdotplohcssfaaw3 : ClangBuiltin<"__builtin_spe_evdotplohcssfaaw3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotplohcssfr instruction.
def int_ppc_spe_evdotplohcssfr : ClangBuiltin<"__builtin_spe_evdotplohcssfr">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdotplohcssfra instruction.
def int_ppc_spe_evdotplohcssfra : ClangBuiltin<"__builtin_spe_evdotplohcssfra">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotplohcssfraaw instruction.
def int_ppc_spe_evdotplohcssfraaw : ClangBuiltin<"__builtin_spe_evdotplohcssfraaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotplohcssfraaw3 instruction.
def int_ppc_spe_evdotplohcssfraaw3 : ClangBuiltin<"__builtin_spe_evdotplohcssfraaw3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotplohcssi instruction.
def int_ppc_spe_evdotplohcssi : ClangBuiltin<"__builtin_spe_evdotplohcssi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdotplohcssia instruction.
def int_ppc_spe_evdotplohcssia : ClangBuiltin<"__builtin_spe_evdotplohcssia">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotplohcssiaaw instruction.
def int_ppc_spe_evdotplohcssiaaw : ClangBuiltin<"__builtin_spe_evdotplohcssiaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotplohcssiaaw3 instruction.
def int_ppc_spe_evdotplohcssiaaw3 : ClangBuiltin<"__builtin_spe_evdotplohcssiaaw3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpwasmi instruction.
def int_ppc_spe_evdotpwasmi : ClangBuiltin<"__builtin_spe_evdotpwasmi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdotpwasmia instruction.
def int_ppc_spe_evdotpwasmia : ClangBuiltin<"__builtin_spe_evdotpwasmia">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpwasmiaa instruction.
def int_ppc_spe_evdotpwasmiaa : ClangBuiltin<"__builtin_spe_evdotpwasmiaa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpwasmiaa3 instruction.
def int_ppc_spe_evdotpwasmiaa3 : ClangBuiltin<"__builtin_spe_evdotpwasmiaa3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpwassi instruction.
def int_ppc_spe_evdotpwassi : ClangBuiltin<"__builtin_spe_evdotpwassi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdotpwassia instruction.
def int_ppc_spe_evdotpwassia : ClangBuiltin<"__builtin_spe_evdotpwassia">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpwassiaa instruction.
def int_ppc_spe_evdotpwassiaa : ClangBuiltin<"__builtin_spe_evdotpwassiaa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpwassiaa3 instruction.
def int_ppc_spe_evdotpwassiaa3 : ClangBuiltin<"__builtin_spe_evdotpwassiaa3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpwasumi instruction.
def int_ppc_spe_evdotpwasumi : ClangBuiltin<"__builtin_spe_evdotpwasumi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdotpwasumia instruction.
def int_ppc_spe_evdotpwasumia : ClangBuiltin<"__builtin_spe_evdotpwasumia">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpwasumiaa instruction.
def int_ppc_spe_evdotpwasumiaa : ClangBuiltin<"__builtin_spe_evdotpwasumiaa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpwasumiaa3 instruction.
def int_ppc_spe_evdotpwasumiaa3 : ClangBuiltin<"__builtin_spe_evdotpwasumiaa3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpwasusi instruction.
def int_ppc_spe_evdotpwasusi : ClangBuiltin<"__builtin_spe_evdotpwasusi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdotpwasusia instruction.
def int_ppc_spe_evdotpwasusia : ClangBuiltin<"__builtin_spe_evdotpwasusia">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpwasusiaa instruction.
def int_ppc_spe_evdotpwasusiaa : ClangBuiltin<"__builtin_spe_evdotpwasusiaa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpwasusiaa3 instruction.
def int_ppc_spe_evdotpwasusiaa3 : ClangBuiltin<"__builtin_spe_evdotpwasusiaa3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpwaumi instruction.
def int_ppc_spe_evdotpwaumi : ClangBuiltin<"__builtin_spe_evdotpwaumi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdotpwaumia instruction.
def int_ppc_spe_evdotpwaumia : ClangBuiltin<"__builtin_spe_evdotpwaumia">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpwaumiaa instruction.
def int_ppc_spe_evdotpwaumiaa : ClangBuiltin<"__builtin_spe_evdotpwaumiaa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpwaumiaa3 instruction.
def int_ppc_spe_evdotpwaumiaa3 : ClangBuiltin<"__builtin_spe_evdotpwaumiaa3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpwausi instruction.
def int_ppc_spe_evdotpwausi : ClangBuiltin<"__builtin_spe_evdotpwausi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdotpwausia instruction.
def int_ppc_spe_evdotpwausia : ClangBuiltin<"__builtin_spe_evdotpwausia">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpwausiaa instruction.
def int_ppc_spe_evdotpwausiaa : ClangBuiltin<"__builtin_spe_evdotpwausiaa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpwausiaa3 instruction.
def int_ppc_spe_evdotpwausiaa3 : ClangBuiltin<"__builtin_spe_evdotpwausiaa3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpwcsmi instruction.
def int_ppc_spe_evdotpwcsmi : ClangBuiltin<"__builtin_spe_evdotpwcsmi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdotpwcsmia instruction.
def int_ppc_spe_evdotpwcsmia : ClangBuiltin<"__builtin_spe_evdotpwcsmia">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpwcsmiaaw instruction.
def int_ppc_spe_evdotpwcsmiaaw : ClangBuiltin<"__builtin_spe_evdotpwcsmiaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpwcsmiaaw3 instruction.
def int_ppc_spe_evdotpwcsmiaaw3 : ClangBuiltin<"__builtin_spe_evdotpwcsmiaaw3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpwcssf instruction.
def int_ppc_spe_evdotpwcssf : ClangBuiltin<"__builtin_spe_evdotpwcssf">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdotpwcssfa instruction.
def int_ppc_spe_evdotpwcssfa : ClangBuiltin<"__builtin_spe_evdotpwcssfa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpwcssfaaw instruction.
def int_ppc_spe_evdotpwcssfaaw : ClangBuiltin<"__builtin_spe_evdotpwcssfaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpwcssfaaw3 instruction.
def int_ppc_spe_evdotpwcssfaaw3 : ClangBuiltin<"__builtin_spe_evdotpwcssfaaw3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpwcssfr instruction.
def int_ppc_spe_evdotpwcssfr : ClangBuiltin<"__builtin_spe_evdotpwcssfr">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdotpwcssfra instruction.
def int_ppc_spe_evdotpwcssfra : ClangBuiltin<"__builtin_spe_evdotpwcssfra">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpwcssfraaw instruction.
def int_ppc_spe_evdotpwcssfraaw : ClangBuiltin<"__builtin_spe_evdotpwcssfraaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpwcssfraaw3 instruction.
def int_ppc_spe_evdotpwcssfraaw3 : ClangBuiltin<"__builtin_spe_evdotpwcssfraaw3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpwcssi instruction.
def int_ppc_spe_evdotpwcssi : ClangBuiltin<"__builtin_spe_evdotpwcssi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdotpwcssia instruction.
def int_ppc_spe_evdotpwcssia : ClangBuiltin<"__builtin_spe_evdotpwcssia">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpwcssiaaw instruction.
def int_ppc_spe_evdotpwcssiaaw : ClangBuiltin<"__builtin_spe_evdotpwcssiaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpwcssiaaw3 instruction.
def int_ppc_spe_evdotpwcssiaaw3 : ClangBuiltin<"__builtin_spe_evdotpwcssiaaw3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpwgasmf instruction.
def int_ppc_spe_evdotpwgasmf : ClangBuiltin<"__builtin_spe_evdotpwgasmf">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdotpwgasmfa instruction.
def int_ppc_spe_evdotpwgasmfa : ClangBuiltin<"__builtin_spe_evdotpwgasmfa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpwgasmfaa instruction.
def int_ppc_spe_evdotpwgasmfaa : ClangBuiltin<"__builtin_spe_evdotpwgasmfaa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpwgasmfaa3 instruction.
def int_ppc_spe_evdotpwgasmfaa3 : ClangBuiltin<"__builtin_spe_evdotpwgasmfaa3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpwgasmfr instruction.
def int_ppc_spe_evdotpwgasmfr : ClangBuiltin<"__builtin_spe_evdotpwgasmfr">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdotpwgasmfra instruction.
def int_ppc_spe_evdotpwgasmfra : ClangBuiltin<"__builtin_spe_evdotpwgasmfra">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpwgasmfraa instruction.
def int_ppc_spe_evdotpwgasmfraa : ClangBuiltin<"__builtin_spe_evdotpwgasmfraa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpwgasmfraa3 instruction.
def int_ppc_spe_evdotpwgasmfraa3 : ClangBuiltin<"__builtin_spe_evdotpwgasmfraa3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpwgssmf instruction.
def int_ppc_spe_evdotpwgssmf : ClangBuiltin<"__builtin_spe_evdotpwgssmf">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdotpwgssmfa instruction.
def int_ppc_spe_evdotpwgssmfa : ClangBuiltin<"__builtin_spe_evdotpwgssmfa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpwgssmfaa instruction.
def int_ppc_spe_evdotpwgssmfaa : ClangBuiltin<"__builtin_spe_evdotpwgssmfaa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpwgssmfaa3 instruction.
def int_ppc_spe_evdotpwgssmfaa3 : ClangBuiltin<"__builtin_spe_evdotpwgssmfaa3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpwgssmfr instruction.
def int_ppc_spe_evdotpwgssmfr : ClangBuiltin<"__builtin_spe_evdotpwgssmfr">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdotpwgssmfra instruction.
def int_ppc_spe_evdotpwgssmfra : ClangBuiltin<"__builtin_spe_evdotpwgssmfra">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpwgssmfraa instruction.
def int_ppc_spe_evdotpwgssmfraa : ClangBuiltin<"__builtin_spe_evdotpwgssmfraa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpwgssmfraa3 instruction.
def int_ppc_spe_evdotpwgssmfraa3 : ClangBuiltin<"__builtin_spe_evdotpwgssmfraa3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpwssmi instruction.
def int_ppc_spe_evdotpwssmi : ClangBuiltin<"__builtin_spe_evdotpwssmi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdotpwssmia instruction.
def int_ppc_spe_evdotpwssmia : ClangBuiltin<"__builtin_spe_evdotpwssmia">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpwssmiaa instruction.
def int_ppc_spe_evdotpwssmiaa : ClangBuiltin<"__builtin_spe_evdotpwssmiaa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpwssmiaa3 instruction.
def int_ppc_spe_evdotpwssmiaa3 : ClangBuiltin<"__builtin_spe_evdotpwssmiaa3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpwsssiaa instruction.
def int_ppc_spe_evdotpwsssiaa : ClangBuiltin<"__builtin_spe_evdotpwsssiaa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpwsssiaa3 instruction.
def int_ppc_spe_evdotpwsssiaa3 : ClangBuiltin<"__builtin_spe_evdotpwsssiaa3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpwxgasmf instruction.
def int_ppc_spe_evdotpwxgasmf : ClangBuiltin<"__builtin_spe_evdotpwxgasmf">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdotpwxgasmfa instruction.
def int_ppc_spe_evdotpwxgasmfa : ClangBuiltin<"__builtin_spe_evdotpwxgasmfa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpwxgasmfaa instruction.
def int_ppc_spe_evdotpwxgasmfaa : ClangBuiltin<"__builtin_spe_evdotpwxgasmfaa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpwxgasmfaa3 instruction.
def int_ppc_spe_evdotpwxgasmfaa3 : ClangBuiltin<"__builtin_spe_evdotpwxgasmfaa3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpwxgasmfr instruction.
def int_ppc_spe_evdotpwxgasmfr : ClangBuiltin<"__builtin_spe_evdotpwxgasmfr">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdotpwxgasmfra instruction.
def int_ppc_spe_evdotpwxgasmfra : ClangBuiltin<"__builtin_spe_evdotpwxgasmfra">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpwxgasmfraa instruction.
def int_ppc_spe_evdotpwxgasmfraa : ClangBuiltin<"__builtin_spe_evdotpwxgasmfraa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpwxgasmfraa3 instruction.
def int_ppc_spe_evdotpwxgasmfraa3 : ClangBuiltin<"__builtin_spe_evdotpwxgasmfraa3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpwxgssmf instruction.
def int_ppc_spe_evdotpwxgssmf : ClangBuiltin<"__builtin_spe_evdotpwxgssmf">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdotpwxgssmfa instruction.
def int_ppc_spe_evdotpwxgssmfa : ClangBuiltin<"__builtin_spe_evdotpwxgssmfa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpwxgssmfaa instruction.
def int_ppc_spe_evdotpwxgssmfaa : ClangBuiltin<"__builtin_spe_evdotpwxgssmfaa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpwxgssmfaa3 instruction.
def int_ppc_spe_evdotpwxgssmfaa3 : ClangBuiltin<"__builtin_spe_evdotpwxgssmfaa3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpwxgssmfr instruction.
def int_ppc_spe_evdotpwxgssmfr : ClangBuiltin<"__builtin_spe_evdotpwxgssmfr">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evdotpwxgssmfra instruction.
def int_ppc_spe_evdotpwxgssmfra : ClangBuiltin<"__builtin_spe_evdotpwxgssmfra">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpwxgssmfraa instruction.
def int_ppc_spe_evdotpwxgssmfraa : ClangBuiltin<"__builtin_spe_evdotpwxgssmfraa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evdotpwxgssmfraa3 instruction.
def int_ppc_spe_evdotpwxgssmfraa3 : ClangBuiltin<"__builtin_spe_evdotpwxgssmfraa3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_eveqv instruction.
def int_ppc_spe_eveqv : ClangBuiltin<"__builtin_spe_eveqv">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evextsb instruction.
def int_ppc_spe_evextsb : ClangBuiltin<"__builtin_spe_evextsb">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evextsbh instruction.
def int_ppc_spe_evextsbh : ClangBuiltin<"__builtin_spe_evextsbh">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evextsh instruction.
def int_ppc_spe_evextsh : ClangBuiltin<"__builtin_spe_evextsh">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evextsw instruction.
def int_ppc_spe_evextsw : ClangBuiltin<"__builtin_spe_evextsw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evextzb instruction.
def int_ppc_spe_evextzb : ClangBuiltin<"__builtin_spe_evextzb">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evfsabs instruction.
def int_ppc_spe_evfsabs : ClangBuiltin<"__builtin_spe_evfsabs">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evfsadd instruction.
def int_ppc_spe_evfsadd : ClangBuiltin<"__builtin_spe_evfsadd">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evfsaddsub instruction.
def int_ppc_spe_evfsaddsub : ClangBuiltin<"__builtin_spe_evfsaddsub">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evfsaddsubx instruction.
def int_ppc_spe_evfsaddsubx : ClangBuiltin<"__builtin_spe_evfsaddsubx">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evfsaddx instruction.
def int_ppc_spe_evfsaddx : ClangBuiltin<"__builtin_spe_evfsaddx">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evfscfsf instruction.
def int_ppc_spe_evfscfsf : ClangBuiltin<"__builtin_spe_evfscfsf">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evfscfsi instruction.
def int_ppc_spe_evfscfsi : ClangBuiltin<"__builtin_spe_evfscfsi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evfscfuf instruction.
def int_ppc_spe_evfscfuf : ClangBuiltin<"__builtin_spe_evfscfuf">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evfscfui instruction.
def int_ppc_spe_evfscfui : ClangBuiltin<"__builtin_spe_evfscfui">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evfscmpeq instruction.
def int_ppc_spe_evfscmpeq : ClangBuiltin<"__builtin_spe_evfscmpeq">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem, ImmArg<ArgIndex<0>>]>;
// Defines the __builtin_spe_evfscmpgt instruction.
def int_ppc_spe_evfscmpgt : ClangBuiltin<"__builtin_spe_evfscmpgt">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem, ImmArg<ArgIndex<0>>]>;
// Defines the __builtin_spe_evfscmplt instruction.
def int_ppc_spe_evfscmplt : ClangBuiltin<"__builtin_spe_evfscmplt">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem, ImmArg<ArgIndex<0>>]>;
// Defines the __builtin_spe_evfsctsf instruction.
def int_ppc_spe_evfsctsf : ClangBuiltin<"__builtin_spe_evfsctsf">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evfsctsi instruction.
def int_ppc_spe_evfsctsi : ClangBuiltin<"__builtin_spe_evfsctsi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evfsctsiz instruction.
def int_ppc_spe_evfsctsiz : ClangBuiltin<"__builtin_spe_evfsctsiz">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evfsctuf instruction.
def int_ppc_spe_evfsctuf : ClangBuiltin<"__builtin_spe_evfsctuf">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evfsctui instruction.
def int_ppc_spe_evfsctui : ClangBuiltin<"__builtin_spe_evfsctui">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evfsctuiz instruction.
def int_ppc_spe_evfsctuiz : ClangBuiltin<"__builtin_spe_evfsctuiz">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evfsdiff instruction.
def int_ppc_spe_evfsdiff : ClangBuiltin<"__builtin_spe_evfsdiff">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evfsdiffsum instruction.
def int_ppc_spe_evfsdiffsum : ClangBuiltin<"__builtin_spe_evfsdiffsum">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evfsdiv instruction.
def int_ppc_spe_evfsdiv : ClangBuiltin<"__builtin_spe_evfsdiv">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evfsmax instruction.
def int_ppc_spe_evfsmax : ClangBuiltin<"__builtin_spe_evfsmax">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evfsmin instruction.
def int_ppc_spe_evfsmin : ClangBuiltin<"__builtin_spe_evfsmin">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evfsmul instruction.
def int_ppc_spe_evfsmul : ClangBuiltin<"__builtin_spe_evfsmul">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evfsmule instruction.
def int_ppc_spe_evfsmule : ClangBuiltin<"__builtin_spe_evfsmule">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evfsmulo instruction.
def int_ppc_spe_evfsmulo : ClangBuiltin<"__builtin_spe_evfsmulo">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evfsmulx instruction.
def int_ppc_spe_evfsmulx : ClangBuiltin<"__builtin_spe_evfsmulx">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evfsnabs instruction.
def int_ppc_spe_evfsnabs : ClangBuiltin<"__builtin_spe_evfsnabs">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evfsneg instruction.
def int_ppc_spe_evfsneg : ClangBuiltin<"__builtin_spe_evfsneg">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evfssqrt instruction.
def int_ppc_spe_evfssqrt : ClangBuiltin<"__builtin_spe_evfssqrt">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evfssub instruction.
def int_ppc_spe_evfssub : ClangBuiltin<"__builtin_spe_evfssub">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evfssubadd instruction.
def int_ppc_spe_evfssubadd : ClangBuiltin<"__builtin_spe_evfssubadd">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evfssubaddx instruction.
def int_ppc_spe_evfssubaddx : ClangBuiltin<"__builtin_spe_evfssubaddx">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evfssubx instruction.
def int_ppc_spe_evfssubx : ClangBuiltin<"__builtin_spe_evfssubx">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evfssum instruction.
def int_ppc_spe_evfssum : ClangBuiltin<"__builtin_spe_evfssum">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evfssumdiff instruction.
def int_ppc_spe_evfssumdiff : ClangBuiltin<"__builtin_spe_evfssumdiff">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evfststeq instruction.
def int_ppc_spe_evfststeq : ClangBuiltin<"__builtin_spe_evfststeq">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem, ImmArg<ArgIndex<0>>]>;
// Defines the __builtin_spe_evfststgt instruction.
def int_ppc_spe_evfststgt : ClangBuiltin<"__builtin_spe_evfststgt">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem, ImmArg<ArgIndex<0>>]>;
// Defines the __builtin_spe_evfststlt instruction.
def int_ppc_spe_evfststlt : ClangBuiltin<"__builtin_spe_evfststlt">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem, ImmArg<ArgIndex<0>>]>;
// Defines the __builtin_spe_evilveh instruction.
def int_ppc_spe_evilveh : ClangBuiltin<"__builtin_spe_evilveh">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evilveoh instruction.
def int_ppc_spe_evilveoh : ClangBuiltin<"__builtin_spe_evilveoh">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evilvhih instruction.
def int_ppc_spe_evilvhih : ClangBuiltin<"__builtin_spe_evilvhih">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evilvhiloh instruction.
def int_ppc_spe_evilvhiloh : ClangBuiltin<"__builtin_spe_evilvhiloh">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evilvloh instruction.
def int_ppc_spe_evilvloh : ClangBuiltin<"__builtin_spe_evilvloh">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evilvlohih instruction.
def int_ppc_spe_evilvlohih : ClangBuiltin<"__builtin_spe_evilvlohih">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evilvoeh instruction.
def int_ppc_spe_evilvoeh : ClangBuiltin<"__builtin_spe_evilvoeh">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evilvoh instruction.
def int_ppc_spe_evilvoh : ClangBuiltin<"__builtin_spe_evilvoh">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evinsb instruction.
def int_ppc_spe_evinsb : ClangBuiltin<"__builtin_spe_evinsb">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_i32_ty, llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<2>>, ImmArg<ArgIndex<3>>]>;
// Defines the __builtin_spe_evinsh instruction.
def int_ppc_spe_evinsh : ClangBuiltin<"__builtin_spe_evinsh">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_i32_ty, llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<2>>, ImmArg<ArgIndex<3>>]>;
// Defines the __builtin_spe_evlbbsplatb instruction.
def int_ppc_spe_evlbbsplatb : ClangBuiltin<"__builtin_spe_evlbbsplatb">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_ptr_ty], [IntrReadMem, IntrArgMemOnly]>;
// Defines the int ppc spe evlbbsplatbmx definition used by the e200 PowerPC target.
def int_ppc_spe_evlbbsplatbmx : DefaultAttrsIntrinsic<[llvm_v2i32_ty, llvm_v2i32_ty], [llvm_v2i32_ty, llvm_i32_ty], [IntrReadMem]>;
// Defines the int ppc spe evlbbsplatbu definition used by the e200 PowerPC target.
def int_ppc_spe_evlbbsplatbu : DefaultAttrsIntrinsic<[llvm_v2i32_ty, llvm_ptr_ty], [llvm_ptr_ty, llvm_i32_ty], [IntrReadMem, IntrArgMemOnly, ImmArg<ArgIndex<1>>]>;
// Defines the __builtin_spe_evldb instruction.
def int_ppc_spe_evldb : ClangBuiltin<"__builtin_spe_evldb">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_ptr_ty], [IntrReadMem, IntrArgMemOnly]>;
// Defines the int ppc spe evldbmx definition used by the e200 PowerPC target.
def int_ppc_spe_evldbmx : DefaultAttrsIntrinsic<[llvm_v2i32_ty, llvm_v2i32_ty], [llvm_v2i32_ty, llvm_i32_ty], [IntrReadMem]>;
// Defines the int ppc spe evldbu definition used by the e200 PowerPC target.
def int_ppc_spe_evldbu : DefaultAttrsIntrinsic<[llvm_v2i32_ty, llvm_ptr_ty], [llvm_ptr_ty, llvm_i32_ty], [IntrReadMem, IntrArgMemOnly, ImmArg<ArgIndex<1>>]>;
// Defines the __builtin_spe_evldd instruction.
def int_ppc_spe_evldd : ClangBuiltin<"__builtin_spe_evldd">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_ptr_ty], [IntrReadMem, IntrArgMemOnly]>;
// Defines the int ppc spe evlddmx definition used by the e200 PowerPC target.
def int_ppc_spe_evlddmx : DefaultAttrsIntrinsic<[llvm_v2i32_ty, llvm_v2i32_ty], [llvm_v2i32_ty, llvm_i32_ty], [IntrReadMem]>;
// Defines the int ppc spe evlddu definition used by the e200 PowerPC target.
def int_ppc_spe_evlddu : DefaultAttrsIntrinsic<[llvm_v2i32_ty, llvm_ptr_ty], [llvm_ptr_ty, llvm_i32_ty], [IntrReadMem, IntrArgMemOnly, ImmArg<ArgIndex<1>>]>;
// Defines the __builtin_spe_evldh instruction.
def int_ppc_spe_evldh : ClangBuiltin<"__builtin_spe_evldh">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_ptr_ty], [IntrReadMem, IntrArgMemOnly]>;
// Defines the int ppc spe evldhmx definition used by the e200 PowerPC target.
def int_ppc_spe_evldhmx : DefaultAttrsIntrinsic<[llvm_v2i32_ty, llvm_v2i32_ty], [llvm_v2i32_ty, llvm_i32_ty], [IntrReadMem]>;
// Defines the int ppc spe evldhu definition used by the e200 PowerPC target.
def int_ppc_spe_evldhu : DefaultAttrsIntrinsic<[llvm_v2i32_ty, llvm_ptr_ty], [llvm_ptr_ty, llvm_i32_ty], [IntrReadMem, IntrArgMemOnly, ImmArg<ArgIndex<1>>]>;
// Defines the __builtin_spe_evldw instruction.
def int_ppc_spe_evldw : ClangBuiltin<"__builtin_spe_evldw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_ptr_ty], [IntrReadMem, IntrArgMemOnly]>;
// Defines the int ppc spe evldwmx definition used by the e200 PowerPC target.
def int_ppc_spe_evldwmx : DefaultAttrsIntrinsic<[llvm_v2i32_ty, llvm_v2i32_ty], [llvm_v2i32_ty, llvm_i32_ty], [IntrReadMem]>;
// Defines the int ppc spe evldwu definition used by the e200 PowerPC target.
def int_ppc_spe_evldwu : DefaultAttrsIntrinsic<[llvm_v2i32_ty, llvm_ptr_ty], [llvm_ptr_ty, llvm_i32_ty], [IntrReadMem, IntrArgMemOnly, ImmArg<ArgIndex<1>>]>;
// Defines the __builtin_spe_evlhhesplat instruction.
def int_ppc_spe_evlhhesplat : ClangBuiltin<"__builtin_spe_evlhhesplat">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_ptr_ty], [IntrReadMem, IntrArgMemOnly]>;
// Defines the int ppc spe evlhhesplatmx definition used by the e200 PowerPC target.
def int_ppc_spe_evlhhesplatmx : DefaultAttrsIntrinsic<[llvm_v2i32_ty, llvm_v2i32_ty], [llvm_v2i32_ty, llvm_i32_ty], [IntrReadMem]>;
// Defines the int ppc spe evlhhesplatu definition used by the e200 PowerPC target.
def int_ppc_spe_evlhhesplatu : DefaultAttrsIntrinsic<[llvm_v2i32_ty, llvm_ptr_ty], [llvm_ptr_ty, llvm_i32_ty], [IntrReadMem, IntrArgMemOnly, ImmArg<ArgIndex<1>>]>;
// Defines the __builtin_spe_evlhhossplat instruction.
def int_ppc_spe_evlhhossplat : ClangBuiltin<"__builtin_spe_evlhhossplat">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_ptr_ty], [IntrReadMem, IntrArgMemOnly]>;
// Defines the int ppc spe evlhhossplatmx definition used by the e200 PowerPC target.
def int_ppc_spe_evlhhossplatmx : DefaultAttrsIntrinsic<[llvm_v2i32_ty, llvm_v2i32_ty], [llvm_v2i32_ty, llvm_i32_ty], [IntrReadMem]>;
// Defines the int ppc spe evlhhossplatu definition used by the e200 PowerPC target.
def int_ppc_spe_evlhhossplatu : DefaultAttrsIntrinsic<[llvm_v2i32_ty, llvm_ptr_ty], [llvm_ptr_ty, llvm_i32_ty], [IntrReadMem, IntrArgMemOnly, ImmArg<ArgIndex<1>>]>;
// Defines the __builtin_spe_evlhhousplat instruction.
def int_ppc_spe_evlhhousplat : ClangBuiltin<"__builtin_spe_evlhhousplat">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_ptr_ty], [IntrReadMem, IntrArgMemOnly]>;
// Defines the int ppc spe evlhhousplatmx definition used by the e200 PowerPC target.
def int_ppc_spe_evlhhousplatmx : DefaultAttrsIntrinsic<[llvm_v2i32_ty, llvm_v2i32_ty], [llvm_v2i32_ty, llvm_i32_ty], [IntrReadMem]>;
// Defines the int ppc spe evlhhousplatu definition used by the e200 PowerPC target.
def int_ppc_spe_evlhhousplatu : DefaultAttrsIntrinsic<[llvm_v2i32_ty, llvm_ptr_ty], [llvm_ptr_ty, llvm_i32_ty], [IntrReadMem, IntrArgMemOnly, ImmArg<ArgIndex<1>>]>;
// Defines the __builtin_spe_evlhhsplath instruction.
def int_ppc_spe_evlhhsplath : ClangBuiltin<"__builtin_spe_evlhhsplath">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_ptr_ty], [IntrReadMem, IntrArgMemOnly]>;
// Defines the int ppc spe evlhhsplathmx definition used by the e200 PowerPC target.
def int_ppc_spe_evlhhsplathmx : DefaultAttrsIntrinsic<[llvm_v2i32_ty, llvm_v2i32_ty], [llvm_v2i32_ty, llvm_i32_ty], [IntrReadMem]>;
// Defines the int ppc spe evlhhsplathu definition used by the e200 PowerPC target.
def int_ppc_spe_evlhhsplathu : DefaultAttrsIntrinsic<[llvm_v2i32_ty, llvm_ptr_ty], [llvm_ptr_ty, llvm_i32_ty], [IntrReadMem, IntrArgMemOnly, ImmArg<ArgIndex<1>>]>;
// Defines the __builtin_spe_evlvsl instruction.
def int_ppc_spe_evlvsl : ClangBuiltin<"__builtin_spe_evlvsl">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evlvsr instruction.
def int_ppc_spe_evlvsr : ClangBuiltin<"__builtin_spe_evlvsr">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evlwbe instruction.
def int_ppc_spe_evlwbe : ClangBuiltin<"__builtin_spe_evlwbe">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_ptr_ty], [IntrReadMem, IntrArgMemOnly]>;
// Defines the int ppc spe evlwbemx definition used by the e200 PowerPC target.
def int_ppc_spe_evlwbemx : DefaultAttrsIntrinsic<[llvm_v2i32_ty, llvm_v2i32_ty], [llvm_v2i32_ty, llvm_i32_ty], [IntrReadMem]>;
// Defines the int ppc spe evlwbeu definition used by the e200 PowerPC target.
def int_ppc_spe_evlwbeu : DefaultAttrsIntrinsic<[llvm_v2i32_ty, llvm_ptr_ty], [llvm_ptr_ty, llvm_i32_ty], [IntrReadMem, IntrArgMemOnly, ImmArg<ArgIndex<1>>]>;
// Defines the __builtin_spe_evlwbos instruction.
def int_ppc_spe_evlwbos : ClangBuiltin<"__builtin_spe_evlwbos">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_ptr_ty], [IntrReadMem, IntrArgMemOnly]>;
// Defines the int ppc spe evlwbosmx definition used by the e200 PowerPC target.
def int_ppc_spe_evlwbosmx : DefaultAttrsIntrinsic<[llvm_v2i32_ty, llvm_v2i32_ty], [llvm_v2i32_ty, llvm_i32_ty], [IntrReadMem]>;
// Defines the int ppc spe evlwbosu definition used by the e200 PowerPC target.
def int_ppc_spe_evlwbosu : DefaultAttrsIntrinsic<[llvm_v2i32_ty, llvm_ptr_ty], [llvm_ptr_ty, llvm_i32_ty], [IntrReadMem, IntrArgMemOnly, ImmArg<ArgIndex<1>>]>;
// Defines the __builtin_spe_evlwbou instruction.
def int_ppc_spe_evlwbou : ClangBuiltin<"__builtin_spe_evlwbou">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_ptr_ty], [IntrReadMem, IntrArgMemOnly]>;
// Defines the int ppc spe evlwboumx definition used by the e200 PowerPC target.
def int_ppc_spe_evlwboumx : DefaultAttrsIntrinsic<[llvm_v2i32_ty, llvm_v2i32_ty], [llvm_v2i32_ty, llvm_i32_ty], [IntrReadMem]>;
// Defines the int ppc spe evlwbouu definition used by the e200 PowerPC target.
def int_ppc_spe_evlwbouu : DefaultAttrsIntrinsic<[llvm_v2i32_ty, llvm_ptr_ty], [llvm_ptr_ty, llvm_i32_ty], [IntrReadMem, IntrArgMemOnly, ImmArg<ArgIndex<1>>]>;
// Defines the __builtin_spe_evlwbsplatw instruction.
def int_ppc_spe_evlwbsplatw : ClangBuiltin<"__builtin_spe_evlwbsplatw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_ptr_ty], [IntrReadMem, IntrArgMemOnly]>;
// Defines the int ppc spe evlwbsplatwmx definition used by the e200 PowerPC target.
def int_ppc_spe_evlwbsplatwmx : DefaultAttrsIntrinsic<[llvm_v2i32_ty, llvm_v2i32_ty], [llvm_v2i32_ty, llvm_i32_ty], [IntrReadMem]>;
// Defines the int ppc spe evlwbsplatwu definition used by the e200 PowerPC target.
def int_ppc_spe_evlwbsplatwu : DefaultAttrsIntrinsic<[llvm_v2i32_ty, llvm_ptr_ty], [llvm_ptr_ty, llvm_i32_ty], [IntrReadMem, IntrArgMemOnly, ImmArg<ArgIndex<1>>]>;
// Defines the __builtin_spe_evlwhe instruction.
def int_ppc_spe_evlwhe : ClangBuiltin<"__builtin_spe_evlwhe">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_ptr_ty], [IntrReadMem, IntrArgMemOnly]>;
// Defines the int ppc spe evlwhemx definition used by the e200 PowerPC target.
def int_ppc_spe_evlwhemx : DefaultAttrsIntrinsic<[llvm_v2i32_ty, llvm_v2i32_ty], [llvm_v2i32_ty, llvm_i32_ty], [IntrReadMem]>;
// Defines the int ppc spe evlwheu definition used by the e200 PowerPC target.
def int_ppc_spe_evlwheu : DefaultAttrsIntrinsic<[llvm_v2i32_ty, llvm_ptr_ty], [llvm_ptr_ty, llvm_i32_ty], [IntrReadMem, IntrArgMemOnly, ImmArg<ArgIndex<1>>]>;
// Defines the __builtin_spe_evlwhos instruction.
def int_ppc_spe_evlwhos : ClangBuiltin<"__builtin_spe_evlwhos">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_ptr_ty], [IntrReadMem, IntrArgMemOnly]>;
// Defines the int ppc spe evlwhosmx definition used by the e200 PowerPC target.
def int_ppc_spe_evlwhosmx : DefaultAttrsIntrinsic<[llvm_v2i32_ty, llvm_v2i32_ty], [llvm_v2i32_ty, llvm_i32_ty], [IntrReadMem]>;
// Defines the int ppc spe evlwhosu definition used by the e200 PowerPC target.
def int_ppc_spe_evlwhosu : DefaultAttrsIntrinsic<[llvm_v2i32_ty, llvm_ptr_ty], [llvm_ptr_ty, llvm_i32_ty], [IntrReadMem, IntrArgMemOnly, ImmArg<ArgIndex<1>>]>;
// Defines the __builtin_spe_evlwhou instruction.
def int_ppc_spe_evlwhou : ClangBuiltin<"__builtin_spe_evlwhou">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_ptr_ty], [IntrReadMem, IntrArgMemOnly]>;
// Defines the int ppc spe evlwhoumx definition used by the e200 PowerPC target.
def int_ppc_spe_evlwhoumx : DefaultAttrsIntrinsic<[llvm_v2i32_ty, llvm_v2i32_ty], [llvm_v2i32_ty, llvm_i32_ty], [IntrReadMem]>;
// Defines the int ppc spe evlwhouu definition used by the e200 PowerPC target.
def int_ppc_spe_evlwhouu : DefaultAttrsIntrinsic<[llvm_v2i32_ty, llvm_ptr_ty], [llvm_ptr_ty, llvm_i32_ty], [IntrReadMem, IntrArgMemOnly, ImmArg<ArgIndex<1>>]>;
// Defines the __builtin_spe_evlwhsplat instruction.
def int_ppc_spe_evlwhsplat : ClangBuiltin<"__builtin_spe_evlwhsplat">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_ptr_ty], [IntrReadMem, IntrArgMemOnly]>;
// Defines the int ppc spe evlwhsplatmx definition used by the e200 PowerPC target.
def int_ppc_spe_evlwhsplatmx : DefaultAttrsIntrinsic<[llvm_v2i32_ty, llvm_v2i32_ty], [llvm_v2i32_ty, llvm_i32_ty], [IntrReadMem]>;
// Defines the int ppc spe evlwhsplatu definition used by the e200 PowerPC target.
def int_ppc_spe_evlwhsplatu : DefaultAttrsIntrinsic<[llvm_v2i32_ty, llvm_ptr_ty], [llvm_ptr_ty, llvm_i32_ty], [IntrReadMem, IntrArgMemOnly, ImmArg<ArgIndex<1>>]>;
// Defines the __builtin_spe_evlwhsplatw instruction.
def int_ppc_spe_evlwhsplatw : ClangBuiltin<"__builtin_spe_evlwhsplatw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_ptr_ty], [IntrReadMem, IntrArgMemOnly]>;
// Defines the int ppc spe evlwhsplatwmx definition used by the e200 PowerPC target.
def int_ppc_spe_evlwhsplatwmx : DefaultAttrsIntrinsic<[llvm_v2i32_ty, llvm_v2i32_ty], [llvm_v2i32_ty, llvm_i32_ty], [IntrReadMem]>;
// Defines the int ppc spe evlwhsplatwu definition used by the e200 PowerPC target.
def int_ppc_spe_evlwhsplatwu : DefaultAttrsIntrinsic<[llvm_v2i32_ty, llvm_ptr_ty], [llvm_ptr_ty, llvm_i32_ty], [IntrReadMem, IntrArgMemOnly, ImmArg<ArgIndex<1>>]>;
// Defines the __builtin_spe_evlwwsplat instruction.
def int_ppc_spe_evlwwsplat : ClangBuiltin<"__builtin_spe_evlwwsplat">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_ptr_ty], [IntrReadMem, IntrArgMemOnly]>;
// Defines the int ppc spe evlwwsplatmx definition used by the e200 PowerPC target.
def int_ppc_spe_evlwwsplatmx : DefaultAttrsIntrinsic<[llvm_v2i32_ty, llvm_v2i32_ty], [llvm_v2i32_ty, llvm_i32_ty], [IntrReadMem]>;
// Defines the int ppc spe evlwwsplatu definition used by the e200 PowerPC target.
def int_ppc_spe_evlwwsplatu : DefaultAttrsIntrinsic<[llvm_v2i32_ty, llvm_ptr_ty], [llvm_ptr_ty, llvm_i32_ty], [IntrReadMem, IntrArgMemOnly, ImmArg<ArgIndex<1>>]>;
// Defines the __builtin_spe_evmar instruction.
def int_ppc_spe_evmar : ClangBuiltin<"__builtin_spe_evmar">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmaxbpsh instruction.
def int_ppc_spe_evmaxbpsh : ClangBuiltin<"__builtin_spe_evmaxbpsh">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evmaxbpuh instruction.
def int_ppc_spe_evmaxbpuh : ClangBuiltin<"__builtin_spe_evmaxbpuh">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evmaxbs instruction.
def int_ppc_spe_evmaxbs : ClangBuiltin<"__builtin_spe_evmaxbs">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evmaxbu instruction.
def int_ppc_spe_evmaxbu : ClangBuiltin<"__builtin_spe_evmaxbu">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evmaxds instruction.
def int_ppc_spe_evmaxds : ClangBuiltin<"__builtin_spe_evmaxds">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evmaxdu instruction.
def int_ppc_spe_evmaxdu : ClangBuiltin<"__builtin_spe_evmaxdu">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evmaxhpsw instruction.
def int_ppc_spe_evmaxhpsw : ClangBuiltin<"__builtin_spe_evmaxhpsw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evmaxhpuw instruction.
def int_ppc_spe_evmaxhpuw : ClangBuiltin<"__builtin_spe_evmaxhpuw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evmaxhs instruction.
def int_ppc_spe_evmaxhs : ClangBuiltin<"__builtin_spe_evmaxhs">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evmaxhu instruction.
def int_ppc_spe_evmaxhu : ClangBuiltin<"__builtin_spe_evmaxhu">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evmaxmagws instruction.
def int_ppc_spe_evmaxmagws : ClangBuiltin<"__builtin_spe_evmaxmagws">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evmaxwpsd instruction.
def int_ppc_spe_evmaxwpsd : ClangBuiltin<"__builtin_spe_evmaxwpsd">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evmaxwpud instruction.
def int_ppc_spe_evmaxwpud : ClangBuiltin<"__builtin_spe_evmaxwpud">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evmaxws instruction.
def int_ppc_spe_evmaxws : ClangBuiltin<"__builtin_spe_evmaxws">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evmaxwu instruction.
def int_ppc_spe_evmaxwu : ClangBuiltin<"__builtin_spe_evmaxwu">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evmbesmi instruction.
def int_ppc_spe_evmbesmi : ClangBuiltin<"__builtin_spe_evmbesmi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evmbesmia instruction.
def int_ppc_spe_evmbesmia : ClangBuiltin<"__builtin_spe_evmbesmia">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmbesmiaah instruction.
def int_ppc_spe_evmbesmiaah : ClangBuiltin<"__builtin_spe_evmbesmiaah">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmbesmianh instruction.
def int_ppc_spe_evmbesmianh : ClangBuiltin<"__builtin_spe_evmbesmianh">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmbessiaah instruction.
def int_ppc_spe_evmbessiaah : ClangBuiltin<"__builtin_spe_evmbessiaah">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmbessianh instruction.
def int_ppc_spe_evmbessianh : ClangBuiltin<"__builtin_spe_evmbessianh">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmbesumi instruction.
def int_ppc_spe_evmbesumi : ClangBuiltin<"__builtin_spe_evmbesumi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evmbesumia instruction.
def int_ppc_spe_evmbesumia : ClangBuiltin<"__builtin_spe_evmbesumia">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmbesumiaah instruction.
def int_ppc_spe_evmbesumiaah : ClangBuiltin<"__builtin_spe_evmbesumiaah">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmbesumianh instruction.
def int_ppc_spe_evmbesumianh : ClangBuiltin<"__builtin_spe_evmbesumianh">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmbesusiaah instruction.
def int_ppc_spe_evmbesusiaah : ClangBuiltin<"__builtin_spe_evmbesusiaah">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmbesusianh instruction.
def int_ppc_spe_evmbesusianh : ClangBuiltin<"__builtin_spe_evmbesusianh">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmbeumi instruction.
def int_ppc_spe_evmbeumi : ClangBuiltin<"__builtin_spe_evmbeumi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evmbeumia instruction.
def int_ppc_spe_evmbeumia : ClangBuiltin<"__builtin_spe_evmbeumia">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmbeumiaah instruction.
def int_ppc_spe_evmbeumiaah : ClangBuiltin<"__builtin_spe_evmbeumiaah">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmbeumianh instruction.
def int_ppc_spe_evmbeumianh : ClangBuiltin<"__builtin_spe_evmbeumianh">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmbeusiaah instruction.
def int_ppc_spe_evmbeusiaah : ClangBuiltin<"__builtin_spe_evmbeusiaah">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmbeusianh instruction.
def int_ppc_spe_evmbeusianh : ClangBuiltin<"__builtin_spe_evmbeusianh">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmbosmi instruction.
def int_ppc_spe_evmbosmi : ClangBuiltin<"__builtin_spe_evmbosmi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evmbosmia instruction.
def int_ppc_spe_evmbosmia : ClangBuiltin<"__builtin_spe_evmbosmia">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmbosmiaah instruction.
def int_ppc_spe_evmbosmiaah : ClangBuiltin<"__builtin_spe_evmbosmiaah">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmbosmianh instruction.
def int_ppc_spe_evmbosmianh : ClangBuiltin<"__builtin_spe_evmbosmianh">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmbossiaah instruction.
def int_ppc_spe_evmbossiaah : ClangBuiltin<"__builtin_spe_evmbossiaah">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmbossianh instruction.
def int_ppc_spe_evmbossianh : ClangBuiltin<"__builtin_spe_evmbossianh">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmbosumi instruction.
def int_ppc_spe_evmbosumi : ClangBuiltin<"__builtin_spe_evmbosumi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evmbosumia instruction.
def int_ppc_spe_evmbosumia : ClangBuiltin<"__builtin_spe_evmbosumia">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmbosumiaah instruction.
def int_ppc_spe_evmbosumiaah : ClangBuiltin<"__builtin_spe_evmbosumiaah">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmbosumianh instruction.
def int_ppc_spe_evmbosumianh : ClangBuiltin<"__builtin_spe_evmbosumianh">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmbosusiaah instruction.
def int_ppc_spe_evmbosusiaah : ClangBuiltin<"__builtin_spe_evmbosusiaah">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmbosusianh instruction.
def int_ppc_spe_evmbosusianh : ClangBuiltin<"__builtin_spe_evmbosusianh">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmboumi instruction.
def int_ppc_spe_evmboumi : ClangBuiltin<"__builtin_spe_evmboumi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evmboumia instruction.
def int_ppc_spe_evmboumia : ClangBuiltin<"__builtin_spe_evmboumia">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmboumiaah instruction.
def int_ppc_spe_evmboumiaah : ClangBuiltin<"__builtin_spe_evmboumiaah">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmboumianh instruction.
def int_ppc_spe_evmboumianh : ClangBuiltin<"__builtin_spe_evmboumianh">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmbousiaah instruction.
def int_ppc_spe_evmbousiaah : ClangBuiltin<"__builtin_spe_evmbousiaah">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmbousianh instruction.
def int_ppc_spe_evmbousianh : ClangBuiltin<"__builtin_spe_evmbousianh">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmergehi instruction.
def int_ppc_spe_evmergehi : ClangBuiltin<"__builtin_spe_evmergehi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evmergehilo instruction.
def int_ppc_spe_evmergehilo : ClangBuiltin<"__builtin_spe_evmergehilo">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evmergelo instruction.
def int_ppc_spe_evmergelo : ClangBuiltin<"__builtin_spe_evmergelo">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evmergelohi instruction.
def int_ppc_spe_evmergelohi : ClangBuiltin<"__builtin_spe_evmergelohi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evmhegsmfaa instruction.
def int_ppc_spe_evmhegsmfaa : ClangBuiltin<"__builtin_spe_evmhegsmfaa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmhegsmfan instruction.
def int_ppc_spe_evmhegsmfan : ClangBuiltin<"__builtin_spe_evmhegsmfan">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmhegsmiaa instruction.
def int_ppc_spe_evmhegsmiaa : ClangBuiltin<"__builtin_spe_evmhegsmiaa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmhegsmian instruction.
def int_ppc_spe_evmhegsmian : ClangBuiltin<"__builtin_spe_evmhegsmian">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmhegumiaa instruction.
def int_ppc_spe_evmhegumiaa : ClangBuiltin<"__builtin_spe_evmhegumiaa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmhegumian instruction.
def int_ppc_spe_evmhegumian : ClangBuiltin<"__builtin_spe_evmhegumian">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmhesmf instruction.
def int_ppc_spe_evmhesmf : ClangBuiltin<"__builtin_spe_evmhesmf">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evmhesmfa instruction.
def int_ppc_spe_evmhesmfa : ClangBuiltin<"__builtin_spe_evmhesmfa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmhesmfaaw instruction.
def int_ppc_spe_evmhesmfaaw : ClangBuiltin<"__builtin_spe_evmhesmfaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmhesmfanw instruction.
def int_ppc_spe_evmhesmfanw : ClangBuiltin<"__builtin_spe_evmhesmfanw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmhesmi instruction.
def int_ppc_spe_evmhesmi : ClangBuiltin<"__builtin_spe_evmhesmi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evmhesmia instruction.
def int_ppc_spe_evmhesmia : ClangBuiltin<"__builtin_spe_evmhesmia">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmhesmiaaw instruction.
def int_ppc_spe_evmhesmiaaw : ClangBuiltin<"__builtin_spe_evmhesmiaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmhesmianw instruction.
def int_ppc_spe_evmhesmianw : ClangBuiltin<"__builtin_spe_evmhesmianw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmhessf instruction.
def int_ppc_spe_evmhessf : ClangBuiltin<"__builtin_spe_evmhessf">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evmhessfa instruction.
def int_ppc_spe_evmhessfa : ClangBuiltin<"__builtin_spe_evmhessfa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmhessfaaw instruction.
def int_ppc_spe_evmhessfaaw : ClangBuiltin<"__builtin_spe_evmhessfaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmhessfanw instruction.
def int_ppc_spe_evmhessfanw : ClangBuiltin<"__builtin_spe_evmhessfanw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmhessiaaw instruction.
def int_ppc_spe_evmhessiaaw : ClangBuiltin<"__builtin_spe_evmhessiaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmhessianw instruction.
def int_ppc_spe_evmhessianw : ClangBuiltin<"__builtin_spe_evmhessianw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmhesumi instruction.
def int_ppc_spe_evmhesumi : ClangBuiltin<"__builtin_spe_evmhesumi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evmhesumia instruction.
def int_ppc_spe_evmhesumia : ClangBuiltin<"__builtin_spe_evmhesumia">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmhesumiaaw instruction.
def int_ppc_spe_evmhesumiaaw : ClangBuiltin<"__builtin_spe_evmhesumiaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmhesumianw instruction.
def int_ppc_spe_evmhesumianw : ClangBuiltin<"__builtin_spe_evmhesumianw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmhesusiaaw instruction.
def int_ppc_spe_evmhesusiaaw : ClangBuiltin<"__builtin_spe_evmhesusiaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmhesusianw instruction.
def int_ppc_spe_evmhesusianw : ClangBuiltin<"__builtin_spe_evmhesusianw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmheumi instruction.
def int_ppc_spe_evmheumi : ClangBuiltin<"__builtin_spe_evmheumi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evmheumia instruction.
def int_ppc_spe_evmheumia : ClangBuiltin<"__builtin_spe_evmheumia">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmheumiaaw instruction.
def int_ppc_spe_evmheumiaaw : ClangBuiltin<"__builtin_spe_evmheumiaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmheumianw instruction.
def int_ppc_spe_evmheumianw : ClangBuiltin<"__builtin_spe_evmheumianw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmheusiaaw instruction.
def int_ppc_spe_evmheusiaaw : ClangBuiltin<"__builtin_spe_evmheusiaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmheusianw instruction.
def int_ppc_spe_evmheusianw : ClangBuiltin<"__builtin_spe_evmheusianw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmhogsmfaa instruction.
def int_ppc_spe_evmhogsmfaa : ClangBuiltin<"__builtin_spe_evmhogsmfaa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmhogsmfan instruction.
def int_ppc_spe_evmhogsmfan : ClangBuiltin<"__builtin_spe_evmhogsmfan">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmhogsmiaa instruction.
def int_ppc_spe_evmhogsmiaa : ClangBuiltin<"__builtin_spe_evmhogsmiaa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmhogsmian instruction.
def int_ppc_spe_evmhogsmian : ClangBuiltin<"__builtin_spe_evmhogsmian">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmhogumiaa instruction.
def int_ppc_spe_evmhogumiaa : ClangBuiltin<"__builtin_spe_evmhogumiaa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmhogumian instruction.
def int_ppc_spe_evmhogumian : ClangBuiltin<"__builtin_spe_evmhogumian">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmhosmf instruction.
def int_ppc_spe_evmhosmf : ClangBuiltin<"__builtin_spe_evmhosmf">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evmhosmfa instruction.
def int_ppc_spe_evmhosmfa : ClangBuiltin<"__builtin_spe_evmhosmfa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmhosmfaaw instruction.
def int_ppc_spe_evmhosmfaaw : ClangBuiltin<"__builtin_spe_evmhosmfaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmhosmfanw instruction.
def int_ppc_spe_evmhosmfanw : ClangBuiltin<"__builtin_spe_evmhosmfanw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmhosmi instruction.
def int_ppc_spe_evmhosmi : ClangBuiltin<"__builtin_spe_evmhosmi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evmhosmia instruction.
def int_ppc_spe_evmhosmia : ClangBuiltin<"__builtin_spe_evmhosmia">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmhosmiaaw instruction.
def int_ppc_spe_evmhosmiaaw : ClangBuiltin<"__builtin_spe_evmhosmiaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmhosmianw instruction.
def int_ppc_spe_evmhosmianw : ClangBuiltin<"__builtin_spe_evmhosmianw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmhossf instruction.
def int_ppc_spe_evmhossf : ClangBuiltin<"__builtin_spe_evmhossf">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evmhossfa instruction.
def int_ppc_spe_evmhossfa : ClangBuiltin<"__builtin_spe_evmhossfa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmhossfaaw instruction.
def int_ppc_spe_evmhossfaaw : ClangBuiltin<"__builtin_spe_evmhossfaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmhossfanw instruction.
def int_ppc_spe_evmhossfanw : ClangBuiltin<"__builtin_spe_evmhossfanw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmhossiaaw instruction.
def int_ppc_spe_evmhossiaaw : ClangBuiltin<"__builtin_spe_evmhossiaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmhossianw instruction.
def int_ppc_spe_evmhossianw : ClangBuiltin<"__builtin_spe_evmhossianw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmhosumi instruction.
def int_ppc_spe_evmhosumi : ClangBuiltin<"__builtin_spe_evmhosumi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evmhosumia instruction.
def int_ppc_spe_evmhosumia : ClangBuiltin<"__builtin_spe_evmhosumia">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmhosumiaaw instruction.
def int_ppc_spe_evmhosumiaaw : ClangBuiltin<"__builtin_spe_evmhosumiaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmhosumianw instruction.
def int_ppc_spe_evmhosumianw : ClangBuiltin<"__builtin_spe_evmhosumianw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmhosusiaaw instruction.
def int_ppc_spe_evmhosusiaaw : ClangBuiltin<"__builtin_spe_evmhosusiaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmhosusianw instruction.
def int_ppc_spe_evmhosusianw : ClangBuiltin<"__builtin_spe_evmhosusianw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmhoumi instruction.
def int_ppc_spe_evmhoumi : ClangBuiltin<"__builtin_spe_evmhoumi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evmhoumia instruction.
def int_ppc_spe_evmhoumia : ClangBuiltin<"__builtin_spe_evmhoumia">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmhoumiaaw instruction.
def int_ppc_spe_evmhoumiaaw : ClangBuiltin<"__builtin_spe_evmhoumiaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmhoumianw instruction.
def int_ppc_spe_evmhoumianw : ClangBuiltin<"__builtin_spe_evmhoumianw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmhousiaaw instruction.
def int_ppc_spe_evmhousiaaw : ClangBuiltin<"__builtin_spe_evmhousiaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmhousianw instruction.
def int_ppc_spe_evmhousianw : ClangBuiltin<"__builtin_spe_evmhousianw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmhssf instruction.
def int_ppc_spe_evmhssf : ClangBuiltin<"__builtin_spe_evmhssf">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evmhssfr instruction.
def int_ppc_spe_evmhssfr : ClangBuiltin<"__builtin_spe_evmhssfr">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evmhssi instruction.
def int_ppc_spe_evmhssi : ClangBuiltin<"__builtin_spe_evmhssi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evmhsusi instruction.
def int_ppc_spe_evmhsusi : ClangBuiltin<"__builtin_spe_evmhsusi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evmhumi instruction.
def int_ppc_spe_evmhumi : ClangBuiltin<"__builtin_spe_evmhumi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evmhusi instruction.
def int_ppc_spe_evmhusi : ClangBuiltin<"__builtin_spe_evmhusi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evminbpsh instruction.
def int_ppc_spe_evminbpsh : ClangBuiltin<"__builtin_spe_evminbpsh">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evminbpuh instruction.
def int_ppc_spe_evminbpuh : ClangBuiltin<"__builtin_spe_evminbpuh">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evminbs instruction.
def int_ppc_spe_evminbs : ClangBuiltin<"__builtin_spe_evminbs">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evminbu instruction.
def int_ppc_spe_evminbu : ClangBuiltin<"__builtin_spe_evminbu">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evminds instruction.
def int_ppc_spe_evminds : ClangBuiltin<"__builtin_spe_evminds">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evmindu instruction.
def int_ppc_spe_evmindu : ClangBuiltin<"__builtin_spe_evmindu">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evminhpsw instruction.
def int_ppc_spe_evminhpsw : ClangBuiltin<"__builtin_spe_evminhpsw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evminhpuw instruction.
def int_ppc_spe_evminhpuw : ClangBuiltin<"__builtin_spe_evminhpuw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evminhs instruction.
def int_ppc_spe_evminhs : ClangBuiltin<"__builtin_spe_evminhs">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evminhu instruction.
def int_ppc_spe_evminhu : ClangBuiltin<"__builtin_spe_evminhu">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evminwpsd instruction.
def int_ppc_spe_evminwpsd : ClangBuiltin<"__builtin_spe_evminwpsd">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evminwpud instruction.
def int_ppc_spe_evminwpud : ClangBuiltin<"__builtin_spe_evminwpud">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evminws instruction.
def int_ppc_spe_evminws : ClangBuiltin<"__builtin_spe_evminws">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evminwu instruction.
def int_ppc_spe_evminwu : ClangBuiltin<"__builtin_spe_evminwu">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evmra instruction.
def int_ppc_spe_evmra : ClangBuiltin<"__builtin_spe_evmra">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmwehgsmf instruction.
def int_ppc_spe_evmwehgsmf : ClangBuiltin<"__builtin_spe_evmwehgsmf">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evmwehgsmfa instruction.
def int_ppc_spe_evmwehgsmfa : ClangBuiltin<"__builtin_spe_evmwehgsmfa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmwehgsmfaa instruction.
def int_ppc_spe_evmwehgsmfaa : ClangBuiltin<"__builtin_spe_evmwehgsmfaa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmwehgsmfan instruction.
def int_ppc_spe_evmwehgsmfan : ClangBuiltin<"__builtin_spe_evmwehgsmfan">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmwehgsmfr instruction.
def int_ppc_spe_evmwehgsmfr : ClangBuiltin<"__builtin_spe_evmwehgsmfr">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evmwehgsmfra instruction.
def int_ppc_spe_evmwehgsmfra : ClangBuiltin<"__builtin_spe_evmwehgsmfra">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmwehgsmfraa instruction.
def int_ppc_spe_evmwehgsmfraa : ClangBuiltin<"__builtin_spe_evmwehgsmfraa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmwehgsmfran instruction.
def int_ppc_spe_evmwehgsmfran : ClangBuiltin<"__builtin_spe_evmwehgsmfran">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmwhsmf instruction.
def int_ppc_spe_evmwhsmf : ClangBuiltin<"__builtin_spe_evmwhsmf">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evmwhsmfa instruction.
def int_ppc_spe_evmwhsmfa : ClangBuiltin<"__builtin_spe_evmwhsmfa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmwhsmi instruction.
def int_ppc_spe_evmwhsmi : ClangBuiltin<"__builtin_spe_evmwhsmi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evmwhsmia instruction.
def int_ppc_spe_evmwhsmia : ClangBuiltin<"__builtin_spe_evmwhsmia">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmwhssf instruction.
def int_ppc_spe_evmwhssf : ClangBuiltin<"__builtin_spe_evmwhssf">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evmwhssfa instruction.
def int_ppc_spe_evmwhssfa : ClangBuiltin<"__builtin_spe_evmwhssfa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmwhssfaaw instruction.
def int_ppc_spe_evmwhssfaaw : ClangBuiltin<"__builtin_spe_evmwhssfaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmwhssfaaw3 instruction.
def int_ppc_spe_evmwhssfaaw3 : ClangBuiltin<"__builtin_spe_evmwhssfaaw3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmwhssfanw instruction.
def int_ppc_spe_evmwhssfanw : ClangBuiltin<"__builtin_spe_evmwhssfanw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmwhssfanw3 instruction.
def int_ppc_spe_evmwhssfanw3 : ClangBuiltin<"__builtin_spe_evmwhssfanw3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmwhssfr instruction.
def int_ppc_spe_evmwhssfr : ClangBuiltin<"__builtin_spe_evmwhssfr">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evmwhssfra instruction.
def int_ppc_spe_evmwhssfra : ClangBuiltin<"__builtin_spe_evmwhssfra">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmwhssfraaw instruction.
def int_ppc_spe_evmwhssfraaw : ClangBuiltin<"__builtin_spe_evmwhssfraaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmwhssfraaw3 instruction.
def int_ppc_spe_evmwhssfraaw3 : ClangBuiltin<"__builtin_spe_evmwhssfraaw3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmwhssfranw instruction.
def int_ppc_spe_evmwhssfranw : ClangBuiltin<"__builtin_spe_evmwhssfranw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmwhssfranw3 instruction.
def int_ppc_spe_evmwhssfranw3 : ClangBuiltin<"__builtin_spe_evmwhssfranw3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmwhumi instruction.
def int_ppc_spe_evmwhumi : ClangBuiltin<"__builtin_spe_evmwhumi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evmwlsmiaaw instruction.
def int_ppc_spe_evmwlsmiaaw : ClangBuiltin<"__builtin_spe_evmwlsmiaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmwlsmiaaw3 instruction.
def int_ppc_spe_evmwlsmiaaw3 : ClangBuiltin<"__builtin_spe_evmwlsmiaaw3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmwlsmianw instruction.
def int_ppc_spe_evmwlsmianw : ClangBuiltin<"__builtin_spe_evmwlsmianw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmwlsmianw3 instruction.
def int_ppc_spe_evmwlsmianw3 : ClangBuiltin<"__builtin_spe_evmwlsmianw3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmwlssiaaw instruction.
def int_ppc_spe_evmwlssiaaw : ClangBuiltin<"__builtin_spe_evmwlssiaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmwlssiaaw3 instruction.
def int_ppc_spe_evmwlssiaaw3 : ClangBuiltin<"__builtin_spe_evmwlssiaaw3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmwlssianw instruction.
def int_ppc_spe_evmwlssianw : ClangBuiltin<"__builtin_spe_evmwlssianw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmwlssianw3 instruction.
def int_ppc_spe_evmwlssianw3 : ClangBuiltin<"__builtin_spe_evmwlssianw3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmwlumi instruction.
def int_ppc_spe_evmwlumi : ClangBuiltin<"__builtin_spe_evmwlumi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evmwlumia instruction.
def int_ppc_spe_evmwlumia : ClangBuiltin<"__builtin_spe_evmwlumia">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmwlumiaaw instruction.
def int_ppc_spe_evmwlumiaaw : ClangBuiltin<"__builtin_spe_evmwlumiaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmwlumiaaw3 instruction.
def int_ppc_spe_evmwlumiaaw3 : ClangBuiltin<"__builtin_spe_evmwlumiaaw3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmwlumianw instruction.
def int_ppc_spe_evmwlumianw : ClangBuiltin<"__builtin_spe_evmwlumianw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmwlumianw3 instruction.
def int_ppc_spe_evmwlumianw3 : ClangBuiltin<"__builtin_spe_evmwlumianw3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmwlusiaaw instruction.
def int_ppc_spe_evmwlusiaaw : ClangBuiltin<"__builtin_spe_evmwlusiaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmwlusiaaw3 instruction.
def int_ppc_spe_evmwlusiaaw3 : ClangBuiltin<"__builtin_spe_evmwlusiaaw3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmwlusianw instruction.
def int_ppc_spe_evmwlusianw : ClangBuiltin<"__builtin_spe_evmwlusianw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmwlusianw3 instruction.
def int_ppc_spe_evmwlusianw3 : ClangBuiltin<"__builtin_spe_evmwlusianw3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmwohgsmf instruction.
def int_ppc_spe_evmwohgsmf : ClangBuiltin<"__builtin_spe_evmwohgsmf">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evmwohgsmfa instruction.
def int_ppc_spe_evmwohgsmfa : ClangBuiltin<"__builtin_spe_evmwohgsmfa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmwohgsmfaa instruction.
def int_ppc_spe_evmwohgsmfaa : ClangBuiltin<"__builtin_spe_evmwohgsmfaa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmwohgsmfan instruction.
def int_ppc_spe_evmwohgsmfan : ClangBuiltin<"__builtin_spe_evmwohgsmfan">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmwohgsmfr instruction.
def int_ppc_spe_evmwohgsmfr : ClangBuiltin<"__builtin_spe_evmwohgsmfr">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evmwohgsmfra instruction.
def int_ppc_spe_evmwohgsmfra : ClangBuiltin<"__builtin_spe_evmwohgsmfra">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmwohgsmfraa instruction.
def int_ppc_spe_evmwohgsmfraa : ClangBuiltin<"__builtin_spe_evmwohgsmfraa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmwohgsmfran instruction.
def int_ppc_spe_evmwohgsmfran : ClangBuiltin<"__builtin_spe_evmwohgsmfran">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmwsmf instruction.
def int_ppc_spe_evmwsmf : ClangBuiltin<"__builtin_spe_evmwsmf">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evmwsmfa instruction.
def int_ppc_spe_evmwsmfa : ClangBuiltin<"__builtin_spe_evmwsmfa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmwsmfaa instruction.
def int_ppc_spe_evmwsmfaa : ClangBuiltin<"__builtin_spe_evmwsmfaa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmwsmfan instruction.
def int_ppc_spe_evmwsmfan : ClangBuiltin<"__builtin_spe_evmwsmfan">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmwsmi instruction.
def int_ppc_spe_evmwsmi : ClangBuiltin<"__builtin_spe_evmwsmi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evmwsmia instruction.
def int_ppc_spe_evmwsmia : ClangBuiltin<"__builtin_spe_evmwsmia">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmwsmiaa instruction.
def int_ppc_spe_evmwsmiaa : ClangBuiltin<"__builtin_spe_evmwsmiaa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmwsmian instruction.
def int_ppc_spe_evmwsmian : ClangBuiltin<"__builtin_spe_evmwsmian">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmwssf instruction.
def int_ppc_spe_evmwssf : ClangBuiltin<"__builtin_spe_evmwssf">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evmwssfa instruction.
def int_ppc_spe_evmwssfa : ClangBuiltin<"__builtin_spe_evmwssfa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmwssfaa instruction.
def int_ppc_spe_evmwssfaa : ClangBuiltin<"__builtin_spe_evmwssfaa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmwssfan instruction.
def int_ppc_spe_evmwssfan : ClangBuiltin<"__builtin_spe_evmwssfan">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmwssiaa instruction.
def int_ppc_spe_evmwssiaa : ClangBuiltin<"__builtin_spe_evmwssiaa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmwssian instruction.
def int_ppc_spe_evmwssian : ClangBuiltin<"__builtin_spe_evmwssian">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmwssiw instruction.
def int_ppc_spe_evmwssiw : ClangBuiltin<"__builtin_spe_evmwssiw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmwumi instruction.
def int_ppc_spe_evmwumi : ClangBuiltin<"__builtin_spe_evmwumi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evmwumia instruction.
def int_ppc_spe_evmwumia : ClangBuiltin<"__builtin_spe_evmwumia">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmwumiaa instruction.
def int_ppc_spe_evmwumiaa : ClangBuiltin<"__builtin_spe_evmwumiaa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmwumian instruction.
def int_ppc_spe_evmwumian : ClangBuiltin<"__builtin_spe_evmwumian">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmwusiaa instruction.
def int_ppc_spe_evmwusiaa : ClangBuiltin<"__builtin_spe_evmwusiaa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmwusian instruction.
def int_ppc_spe_evmwusian : ClangBuiltin<"__builtin_spe_evmwusian">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evmwusiw instruction.
def int_ppc_spe_evmwusiw : ClangBuiltin<"__builtin_spe_evmwusiw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evnand instruction.
def int_ppc_spe_evnand : ClangBuiltin<"__builtin_spe_evnand">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evneg instruction.
def int_ppc_spe_evneg : ClangBuiltin<"__builtin_spe_evneg">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evnegb instruction.
def int_ppc_spe_evnegb : ClangBuiltin<"__builtin_spe_evnegb">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evnegbo instruction.
def int_ppc_spe_evnegbo : ClangBuiltin<"__builtin_spe_evnegbo">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evnegbos instruction.
def int_ppc_spe_evnegbos : ClangBuiltin<"__builtin_spe_evnegbos">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evnegbs instruction.
def int_ppc_spe_evnegbs : ClangBuiltin<"__builtin_spe_evnegbs">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evnegd instruction.
def int_ppc_spe_evnegd : ClangBuiltin<"__builtin_spe_evnegd">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evnegds instruction.
def int_ppc_spe_evnegds : ClangBuiltin<"__builtin_spe_evnegds">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evnegh instruction.
def int_ppc_spe_evnegh : ClangBuiltin<"__builtin_spe_evnegh">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evnegho instruction.
def int_ppc_spe_evnegho : ClangBuiltin<"__builtin_spe_evnegho">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evneghos instruction.
def int_ppc_spe_evneghos : ClangBuiltin<"__builtin_spe_evneghos">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evneghs instruction.
def int_ppc_spe_evneghs : ClangBuiltin<"__builtin_spe_evneghs">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evnegs instruction.
def int_ppc_spe_evnegs : ClangBuiltin<"__builtin_spe_evnegs">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evnegwo instruction.
def int_ppc_spe_evnegwo : ClangBuiltin<"__builtin_spe_evnegwo">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evnegwos instruction.
def int_ppc_spe_evnegwos : ClangBuiltin<"__builtin_spe_evnegwos">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evnor instruction.
def int_ppc_spe_evnor : ClangBuiltin<"__builtin_spe_evnor">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evor instruction.
def int_ppc_spe_evor : ClangBuiltin<"__builtin_spe_evor">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evorc instruction.
def int_ppc_spe_evorc : ClangBuiltin<"__builtin_spe_evorc">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evperm instruction.
def int_ppc_spe_evperm : ClangBuiltin<"__builtin_spe_evperm">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evperm2 instruction.
def int_ppc_spe_evperm2 : ClangBuiltin<"__builtin_spe_evperm2">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evperm3 instruction.
def int_ppc_spe_evperm3 : ClangBuiltin<"__builtin_spe_evperm3">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evpksdshefrs instruction.
def int_ppc_spe_evpksdshefrs : ClangBuiltin<"__builtin_spe_evpksdshefrs">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evpksdswfrs instruction.
def int_ppc_spe_evpksdswfrs : ClangBuiltin<"__builtin_spe_evpksdswfrs">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evpksdsws instruction.
def int_ppc_spe_evpksdsws : ClangBuiltin<"__builtin_spe_evpksdsws">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evpkshsbs instruction.
def int_ppc_spe_evpkshsbs : ClangBuiltin<"__builtin_spe_evpkshsbs">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evpkshubs instruction.
def int_ppc_spe_evpkshubs : ClangBuiltin<"__builtin_spe_evpkshubs">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evpkswgswfrs instruction.
def int_ppc_spe_evpkswgswfrs : ClangBuiltin<"__builtin_spe_evpkswgswfrs">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evpkswshfrs instruction.
def int_ppc_spe_evpkswshfrs : ClangBuiltin<"__builtin_spe_evpkswshfrs">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evpkswshilvfrs instruction.
def int_ppc_spe_evpkswshilvfrs : ClangBuiltin<"__builtin_spe_evpkswshilvfrs">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evpkswshilvs instruction.
def int_ppc_spe_evpkswshilvs : ClangBuiltin<"__builtin_spe_evpkswshilvs">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evpkswshs instruction.
def int_ppc_spe_evpkswshs : ClangBuiltin<"__builtin_spe_evpkswshs">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evpkswuhs instruction.
def int_ppc_spe_evpkswuhs : ClangBuiltin<"__builtin_spe_evpkswuhs">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evpkuduws instruction.
def int_ppc_spe_evpkuduws : ClangBuiltin<"__builtin_spe_evpkuduws">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evpkuhubs instruction.
def int_ppc_spe_evpkuhubs : ClangBuiltin<"__builtin_spe_evpkuhubs">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evpkuwuhs instruction.
def int_ppc_spe_evpkuwuhs : ClangBuiltin<"__builtin_spe_evpkuwuhs">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evpopcntb instruction.
def int_ppc_spe_evpopcntb : ClangBuiltin<"__builtin_spe_evpopcntb">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evrlb instruction.
def int_ppc_spe_evrlb : ClangBuiltin<"__builtin_spe_evrlb">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evrlbi instruction.
def int_ppc_spe_evrlbi : ClangBuiltin<"__builtin_spe_evrlbi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<1>>]>;
// Defines the __builtin_spe_evrlh instruction.
def int_ppc_spe_evrlh : ClangBuiltin<"__builtin_spe_evrlh">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evrlhi instruction.
def int_ppc_spe_evrlhi : ClangBuiltin<"__builtin_spe_evrlhi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<1>>]>;
// Defines the __builtin_spe_evrlw instruction.
def int_ppc_spe_evrlw : ClangBuiltin<"__builtin_spe_evrlw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evrlwi instruction.
def int_ppc_spe_evrlwi : ClangBuiltin<"__builtin_spe_evrlwi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<1>>]>;
// Defines the __builtin_spe_evrnddnw instruction.
def int_ppc_spe_evrnddnw : ClangBuiltin<"__builtin_spe_evrnddnw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evrnddnwss instruction.
def int_ppc_spe_evrnddnwss : ClangBuiltin<"__builtin_spe_evrnddnwss">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evrnddnwus instruction.
def int_ppc_spe_evrnddnwus : ClangBuiltin<"__builtin_spe_evrnddnwus">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evrnddw instruction.
def int_ppc_spe_evrnddw : ClangBuiltin<"__builtin_spe_evrnddw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evrnddwss instruction.
def int_ppc_spe_evrnddwss : ClangBuiltin<"__builtin_spe_evrnddwss">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evrnddwus instruction.
def int_ppc_spe_evrnddwus : ClangBuiltin<"__builtin_spe_evrnddwus">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evrndhb instruction.
def int_ppc_spe_evrndhb : ClangBuiltin<"__builtin_spe_evrndhb">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evrndhbss instruction.
def int_ppc_spe_evrndhbss : ClangBuiltin<"__builtin_spe_evrndhbss">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evrndhbus instruction.
def int_ppc_spe_evrndhbus : ClangBuiltin<"__builtin_spe_evrndhbus">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evrndhnb instruction.
def int_ppc_spe_evrndhnb : ClangBuiltin<"__builtin_spe_evrndhnb">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evrndhnbss instruction.
def int_ppc_spe_evrndhnbss : ClangBuiltin<"__builtin_spe_evrndhnbss">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evrndhnbus instruction.
def int_ppc_spe_evrndhnbus : ClangBuiltin<"__builtin_spe_evrndhnbus">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evrndw instruction.
def int_ppc_spe_evrndw : ClangBuiltin<"__builtin_spe_evrndw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evrndwhss instruction.
def int_ppc_spe_evrndwhss : ClangBuiltin<"__builtin_spe_evrndwhss">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evrndwhus instruction.
def int_ppc_spe_evrndwhus : ClangBuiltin<"__builtin_spe_evrndwhus">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evrndwnh instruction.
def int_ppc_spe_evrndwnh : ClangBuiltin<"__builtin_spe_evrndwnh">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evrndwnhss instruction.
def int_ppc_spe_evrndwnhss : ClangBuiltin<"__builtin_spe_evrndwnhss">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evrndwnhus instruction.
def int_ppc_spe_evrndwnhus : ClangBuiltin<"__builtin_spe_evrndwnhus">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsad2sh instruction.
def int_ppc_spe_evsad2sh : ClangBuiltin<"__builtin_spe_evsad2sh">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsad2sha instruction.
def int_ppc_spe_evsad2sha : ClangBuiltin<"__builtin_spe_evsad2sha">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evsad2shaaw instruction.
def int_ppc_spe_evsad2shaaw : ClangBuiltin<"__builtin_spe_evsad2shaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evsad2uh instruction.
def int_ppc_spe_evsad2uh : ClangBuiltin<"__builtin_spe_evsad2uh">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsad2uha instruction.
def int_ppc_spe_evsad2uha : ClangBuiltin<"__builtin_spe_evsad2uha">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evsad2uhaaw instruction.
def int_ppc_spe_evsad2uhaaw : ClangBuiltin<"__builtin_spe_evsad2uhaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evsad4sb instruction.
def int_ppc_spe_evsad4sb : ClangBuiltin<"__builtin_spe_evsad4sb">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsad4sba instruction.
def int_ppc_spe_evsad4sba : ClangBuiltin<"__builtin_spe_evsad4sba">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evsad4sbaaw instruction.
def int_ppc_spe_evsad4sbaaw : ClangBuiltin<"__builtin_spe_evsad4sbaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evsad4ub instruction.
def int_ppc_spe_evsad4ub : ClangBuiltin<"__builtin_spe_evsad4ub">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsad4uba instruction.
def int_ppc_spe_evsad4uba : ClangBuiltin<"__builtin_spe_evsad4uba">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evsad4ubaaw instruction.
def int_ppc_spe_evsad4ubaaw : ClangBuiltin<"__builtin_spe_evsad4ubaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evsadsw instruction.
def int_ppc_spe_evsadsw : ClangBuiltin<"__builtin_spe_evsadsw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsadswa instruction.
def int_ppc_spe_evsadswa : ClangBuiltin<"__builtin_spe_evsadswa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evsadswaa instruction.
def int_ppc_spe_evsadswaa : ClangBuiltin<"__builtin_spe_evsadswaa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evsaduw instruction.
def int_ppc_spe_evsaduw : ClangBuiltin<"__builtin_spe_evsaduw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsaduwa instruction.
def int_ppc_spe_evsaduwa : ClangBuiltin<"__builtin_spe_evsaduwa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evsaduwaa instruction.
def int_ppc_spe_evsaduwaa : ClangBuiltin<"__builtin_spe_evsaduwaa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evsatsbub instruction.
def int_ppc_spe_evsatsbub : ClangBuiltin<"__builtin_spe_evsatsbub">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsatsdsw instruction.
def int_ppc_spe_evsatsdsw : ClangBuiltin<"__builtin_spe_evsatsdsw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsatsduw instruction.
def int_ppc_spe_evsatsduw : ClangBuiltin<"__builtin_spe_evsatsduw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsatshsb instruction.
def int_ppc_spe_evsatshsb : ClangBuiltin<"__builtin_spe_evsatshsb">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsatshub instruction.
def int_ppc_spe_evsatshub : ClangBuiltin<"__builtin_spe_evsatshub">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsatshuh instruction.
def int_ppc_spe_evsatshuh : ClangBuiltin<"__builtin_spe_evsatshuh">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsatswgsdf instruction.
def int_ppc_spe_evsatswgsdf : ClangBuiltin<"__builtin_spe_evsatswgsdf">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsatswsh instruction.
def int_ppc_spe_evsatswsh : ClangBuiltin<"__builtin_spe_evsatswsh">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsatswuh instruction.
def int_ppc_spe_evsatswuh : ClangBuiltin<"__builtin_spe_evsatswuh">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsatswuw instruction.
def int_ppc_spe_evsatswuw : ClangBuiltin<"__builtin_spe_evsatswuw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsatubsb instruction.
def int_ppc_spe_evsatubsb : ClangBuiltin<"__builtin_spe_evsatubsb">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsatuduw instruction.
def int_ppc_spe_evsatuduw : ClangBuiltin<"__builtin_spe_evsatuduw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsatuhsh instruction.
def int_ppc_spe_evsatuhsh : ClangBuiltin<"__builtin_spe_evsatuhsh">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsatuhub instruction.
def int_ppc_spe_evsatuhub : ClangBuiltin<"__builtin_spe_evsatuhub">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsatuwsw instruction.
def int_ppc_spe_evsatuwsw : ClangBuiltin<"__builtin_spe_evsatuwsw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsatuwuh instruction.
def int_ppc_spe_evsatuwuh : ClangBuiltin<"__builtin_spe_evsatuwuh">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsel_eq instruction.
def int_ppc_spe_evsel_eq : ClangBuiltin<"__builtin_spe_evsel_eq">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsel_fseq instruction.
def int_ppc_spe_evsel_fseq : ClangBuiltin<"__builtin_spe_evsel_fseq">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsel_fsgt instruction.
def int_ppc_spe_evsel_fsgt : ClangBuiltin<"__builtin_spe_evsel_fsgt">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsel_fslt instruction.
def int_ppc_spe_evsel_fslt : ClangBuiltin<"__builtin_spe_evsel_fslt">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsel_fststeq instruction.
def int_ppc_spe_evsel_fststeq : ClangBuiltin<"__builtin_spe_evsel_fststeq">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsel_fststgt instruction.
def int_ppc_spe_evsel_fststgt : ClangBuiltin<"__builtin_spe_evsel_fststgt">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsel_fststlt instruction.
def int_ppc_spe_evsel_fststlt : ClangBuiltin<"__builtin_spe_evsel_fststlt">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsel_gts instruction.
def int_ppc_spe_evsel_gts : ClangBuiltin<"__builtin_spe_evsel_gts">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsel_gtu instruction.
def int_ppc_spe_evsel_gtu : ClangBuiltin<"__builtin_spe_evsel_gtu">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsel_lts instruction.
def int_ppc_spe_evsel_lts : ClangBuiltin<"__builtin_spe_evsel_lts">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsel_ltu instruction.
def int_ppc_spe_evsel_ltu : ClangBuiltin<"__builtin_spe_evsel_ltu">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evselbit instruction.
def int_ppc_spe_evselbit : ClangBuiltin<"__builtin_spe_evselbit">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evselbitm0 instruction.
def int_ppc_spe_evselbitm0 : ClangBuiltin<"__builtin_spe_evselbitm0">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evselbitm1 instruction.
def int_ppc_spe_evselbitm1 : ClangBuiltin<"__builtin_spe_evselbitm1">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evseteqb instruction.
def int_ppc_spe_evseteqb : ClangBuiltin<"__builtin_spe_evseteqb">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evseteqb_rc instruction.
def int_ppc_spe_evseteqb_rc : ClangBuiltin<"__builtin_spe_evseteqb_rc">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evseteqh instruction.
def int_ppc_spe_evseteqh : ClangBuiltin<"__builtin_spe_evseteqh">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evseteqh_rc instruction.
def int_ppc_spe_evseteqh_rc : ClangBuiltin<"__builtin_spe_evseteqh_rc">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evseteqw instruction.
def int_ppc_spe_evseteqw : ClangBuiltin<"__builtin_spe_evseteqw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evseteqw_rc instruction.
def int_ppc_spe_evseteqw_rc : ClangBuiltin<"__builtin_spe_evseteqw_rc">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsetgtbs instruction.
def int_ppc_spe_evsetgtbs : ClangBuiltin<"__builtin_spe_evsetgtbs">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsetgtbs_rc instruction.
def int_ppc_spe_evsetgtbs_rc : ClangBuiltin<"__builtin_spe_evsetgtbs_rc">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsetgtbu instruction.
def int_ppc_spe_evsetgtbu : ClangBuiltin<"__builtin_spe_evsetgtbu">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsetgtbu_rc instruction.
def int_ppc_spe_evsetgtbu_rc : ClangBuiltin<"__builtin_spe_evsetgtbu_rc">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsetgths instruction.
def int_ppc_spe_evsetgths : ClangBuiltin<"__builtin_spe_evsetgths">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsetgths_rc instruction.
def int_ppc_spe_evsetgths_rc : ClangBuiltin<"__builtin_spe_evsetgths_rc">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsetgthu instruction.
def int_ppc_spe_evsetgthu : ClangBuiltin<"__builtin_spe_evsetgthu">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsetgthu_rc instruction.
def int_ppc_spe_evsetgthu_rc : ClangBuiltin<"__builtin_spe_evsetgthu_rc">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsetgtws instruction.
def int_ppc_spe_evsetgtws : ClangBuiltin<"__builtin_spe_evsetgtws">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsetgtws_rc instruction.
def int_ppc_spe_evsetgtws_rc : ClangBuiltin<"__builtin_spe_evsetgtws_rc">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsetgtwu instruction.
def int_ppc_spe_evsetgtwu : ClangBuiltin<"__builtin_spe_evsetgtwu">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsetgtwu_rc instruction.
def int_ppc_spe_evsetgtwu_rc : ClangBuiltin<"__builtin_spe_evsetgtwu_rc">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsetltbs instruction.
def int_ppc_spe_evsetltbs : ClangBuiltin<"__builtin_spe_evsetltbs">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsetltbs_rc instruction.
def int_ppc_spe_evsetltbs_rc : ClangBuiltin<"__builtin_spe_evsetltbs_rc">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsetltbu instruction.
def int_ppc_spe_evsetltbu : ClangBuiltin<"__builtin_spe_evsetltbu">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsetltbu_rc instruction.
def int_ppc_spe_evsetltbu_rc : ClangBuiltin<"__builtin_spe_evsetltbu_rc">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsetlths instruction.
def int_ppc_spe_evsetlths : ClangBuiltin<"__builtin_spe_evsetlths">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsetlths_rc instruction.
def int_ppc_spe_evsetlths_rc : ClangBuiltin<"__builtin_spe_evsetlths_rc">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsetlthu instruction.
def int_ppc_spe_evsetlthu : ClangBuiltin<"__builtin_spe_evsetlthu">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsetlthu_rc instruction.
def int_ppc_spe_evsetlthu_rc : ClangBuiltin<"__builtin_spe_evsetlthu_rc">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsetltws instruction.
def int_ppc_spe_evsetltws : ClangBuiltin<"__builtin_spe_evsetltws">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsetltws_rc instruction.
def int_ppc_spe_evsetltws_rc : ClangBuiltin<"__builtin_spe_evsetltws_rc">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsetltwu instruction.
def int_ppc_spe_evsetltwu : ClangBuiltin<"__builtin_spe_evsetltwu">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsetltwu_rc instruction.
def int_ppc_spe_evsetltwu_rc : ClangBuiltin<"__builtin_spe_evsetltwu_rc">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsl instruction.
def int_ppc_spe_evsl : ClangBuiltin<"__builtin_spe_evsl">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evslb instruction.
def int_ppc_spe_evslb : ClangBuiltin<"__builtin_spe_evslb">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evslbi instruction.
def int_ppc_spe_evslbi : ClangBuiltin<"__builtin_spe_evslbi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<1>>]>;
// Defines the __builtin_spe_evslh instruction.
def int_ppc_spe_evslh : ClangBuiltin<"__builtin_spe_evslh">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evslhi instruction.
def int_ppc_spe_evslhi : ClangBuiltin<"__builtin_spe_evslhi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<1>>]>;
// Defines the __builtin_spe_evsli instruction.
def int_ppc_spe_evsli : ClangBuiltin<"__builtin_spe_evsli">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<1>>]>;
// Defines the __builtin_spe_evsloi instruction.
def int_ppc_spe_evsloi : ClangBuiltin<"__builtin_spe_evsloi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<1>>]>;
// Defines the __builtin_spe_evslw instruction.
def int_ppc_spe_evslw : ClangBuiltin<"__builtin_spe_evslw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evslwi instruction.
def int_ppc_spe_evslwi : ClangBuiltin<"__builtin_spe_evslwi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<1>>]>;
// Defines the __builtin_spe_evsplatb instruction.
def int_ppc_spe_evsplatb : ClangBuiltin<"__builtin_spe_evsplatb">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<1>>]>;
// Defines the __builtin_spe_evsplatfi instruction.
def int_ppc_spe_evsplatfi : ClangBuiltin<"__builtin_spe_evsplatfi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<0>>]>;
// Defines the __builtin_spe_evsplatfia instruction.
def int_ppc_spe_evsplatfia : ClangBuiltin<"__builtin_spe_evsplatfia">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<0>>]>;
// Defines the __builtin_spe_evsplatfib instruction.
def int_ppc_spe_evsplatfib : ClangBuiltin<"__builtin_spe_evsplatfib">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<0>>]>;
// Defines the __builtin_spe_evsplatfiba instruction.
def int_ppc_spe_evsplatfiba : ClangBuiltin<"__builtin_spe_evsplatfiba">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<0>>]>;
// Defines the __builtin_spe_evsplatfibo instruction.
def int_ppc_spe_evsplatfibo : ClangBuiltin<"__builtin_spe_evsplatfibo">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<0>>]>;
// Defines the __builtin_spe_evsplatfiboa instruction.
def int_ppc_spe_evsplatfiboa : ClangBuiltin<"__builtin_spe_evsplatfiboa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<0>>]>;
// Defines the __builtin_spe_evsplatfid instruction.
def int_ppc_spe_evsplatfid : ClangBuiltin<"__builtin_spe_evsplatfid">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<0>>]>;
// Defines the __builtin_spe_evsplatfida instruction.
def int_ppc_spe_evsplatfida : ClangBuiltin<"__builtin_spe_evsplatfida">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<0>>]>;
// Defines the __builtin_spe_evsplatfih instruction.
def int_ppc_spe_evsplatfih : ClangBuiltin<"__builtin_spe_evsplatfih">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<0>>]>;
// Defines the __builtin_spe_evsplatfiha instruction.
def int_ppc_spe_evsplatfiha : ClangBuiltin<"__builtin_spe_evsplatfiha">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<0>>]>;
// Defines the __builtin_spe_evsplatfiho instruction.
def int_ppc_spe_evsplatfiho : ClangBuiltin<"__builtin_spe_evsplatfiho">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<0>>]>;
// Defines the __builtin_spe_evsplatfihoa instruction.
def int_ppc_spe_evsplatfihoa : ClangBuiltin<"__builtin_spe_evsplatfihoa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<0>>]>;
// Defines the __builtin_spe_evsplatfio instruction.
def int_ppc_spe_evsplatfio : ClangBuiltin<"__builtin_spe_evsplatfio">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<0>>]>;
// Defines the __builtin_spe_evsplatfioa instruction.
def int_ppc_spe_evsplatfioa : ClangBuiltin<"__builtin_spe_evsplatfioa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<0>>]>;
// Defines the __builtin_spe_evsplath instruction.
def int_ppc_spe_evsplath : ClangBuiltin<"__builtin_spe_evsplath">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<1>>]>;
// Defines the __builtin_spe_evsplati instruction.
def int_ppc_spe_evsplati : ClangBuiltin<"__builtin_spe_evsplati">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<0>>]>;
// Defines the __builtin_spe_evsplatia instruction.
def int_ppc_spe_evsplatia : ClangBuiltin<"__builtin_spe_evsplatia">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<0>>]>;
// Defines the __builtin_spe_evsplatib instruction.
def int_ppc_spe_evsplatib : ClangBuiltin<"__builtin_spe_evsplatib">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<0>>]>;
// Defines the __builtin_spe_evsplatiba instruction.
def int_ppc_spe_evsplatiba : ClangBuiltin<"__builtin_spe_evsplatiba">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<0>>]>;
// Defines the __builtin_spe_evsplatibe instruction.
def int_ppc_spe_evsplatibe : ClangBuiltin<"__builtin_spe_evsplatibe">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<0>>]>;
// Defines the __builtin_spe_evsplatibea instruction.
def int_ppc_spe_evsplatibea : ClangBuiltin<"__builtin_spe_evsplatibea">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<0>>]>;
// Defines the __builtin_spe_evsplatid instruction.
def int_ppc_spe_evsplatid : ClangBuiltin<"__builtin_spe_evsplatid">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<0>>]>;
// Defines the __builtin_spe_evsplatida instruction.
def int_ppc_spe_evsplatida : ClangBuiltin<"__builtin_spe_evsplatida">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<0>>]>;
// Defines the __builtin_spe_evsplatie instruction.
def int_ppc_spe_evsplatie : ClangBuiltin<"__builtin_spe_evsplatie">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<0>>]>;
// Defines the __builtin_spe_evsplatiea instruction.
def int_ppc_spe_evsplatiea : ClangBuiltin<"__builtin_spe_evsplatiea">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<0>>]>;
// Defines the __builtin_spe_evsplatih instruction.
def int_ppc_spe_evsplatih : ClangBuiltin<"__builtin_spe_evsplatih">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<0>>]>;
// Defines the __builtin_spe_evsplatiha instruction.
def int_ppc_spe_evsplatiha : ClangBuiltin<"__builtin_spe_evsplatiha">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<0>>]>;
// Defines the __builtin_spe_evsplatihe instruction.
def int_ppc_spe_evsplatihe : ClangBuiltin<"__builtin_spe_evsplatihe">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<0>>]>;
// Defines the __builtin_spe_evsplatihea instruction.
def int_ppc_spe_evsplatihea : ClangBuiltin<"__builtin_spe_evsplatihea">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<0>>]>;
// Defines the __builtin_spe_evsrbis instruction.
def int_ppc_spe_evsrbis : ClangBuiltin<"__builtin_spe_evsrbis">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<1>>]>;
// Defines the __builtin_spe_evsrbiu instruction.
def int_ppc_spe_evsrbiu : ClangBuiltin<"__builtin_spe_evsrbiu">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<1>>]>;
// Defines the __builtin_spe_evsrbs instruction.
def int_ppc_spe_evsrbs : ClangBuiltin<"__builtin_spe_evsrbs">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsrbu instruction.
def int_ppc_spe_evsrbu : ClangBuiltin<"__builtin_spe_evsrbu">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsrhis instruction.
def int_ppc_spe_evsrhis : ClangBuiltin<"__builtin_spe_evsrhis">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<1>>]>;
// Defines the __builtin_spe_evsrhiu instruction.
def int_ppc_spe_evsrhiu : ClangBuiltin<"__builtin_spe_evsrhiu">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<1>>]>;
// Defines the __builtin_spe_evsrhs instruction.
def int_ppc_spe_evsrhs : ClangBuiltin<"__builtin_spe_evsrhs">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsrhu instruction.
def int_ppc_spe_evsrhu : ClangBuiltin<"__builtin_spe_evsrhu">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsris instruction.
def int_ppc_spe_evsris : ClangBuiltin<"__builtin_spe_evsris">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<1>>]>;
// Defines the __builtin_spe_evsriu instruction.
def int_ppc_spe_evsriu : ClangBuiltin<"__builtin_spe_evsriu">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<1>>]>;
// Defines the __builtin_spe_evsrois instruction.
def int_ppc_spe_evsrois : ClangBuiltin<"__builtin_spe_evsrois">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<1>>]>;
// Defines the __builtin_spe_evsroiu instruction.
def int_ppc_spe_evsroiu : ClangBuiltin<"__builtin_spe_evsroiu">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<1>>]>;
// Defines the __builtin_spe_evsrs instruction.
def int_ppc_spe_evsrs : ClangBuiltin<"__builtin_spe_evsrs">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsru instruction.
def int_ppc_spe_evsru : ClangBuiltin<"__builtin_spe_evsru">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsrwis instruction.
def int_ppc_spe_evsrwis : ClangBuiltin<"__builtin_spe_evsrwis">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<1>>]>;
// Defines the __builtin_spe_evsrwiu instruction.
def int_ppc_spe_evsrwiu : ClangBuiltin<"__builtin_spe_evsrwiu">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<1>>]>;
// Defines the __builtin_spe_evsrws instruction.
def int_ppc_spe_evsrws : ClangBuiltin<"__builtin_spe_evsrws">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsrwu instruction.
def int_ppc_spe_evsrwu : ClangBuiltin<"__builtin_spe_evsrwu">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evstdb instruction.
def int_ppc_spe_evstdb : ClangBuiltin<"__builtin_spe_evstdb">,
    DefaultAttrsIntrinsic<[], [llvm_v2i32_ty, llvm_ptr_ty], [IntrWriteMem, IntrArgMemOnly]>;
// Defines the int ppc spe evstdbmx definition used by the e200 PowerPC target.
def int_ppc_spe_evstdbmx : DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_i32_ty], [IntrWriteMem]>;
// Defines the int ppc spe evstdbu definition used by the e200 PowerPC target.
def int_ppc_spe_evstdbu : DefaultAttrsIntrinsic<[llvm_ptr_ty], [llvm_v2i32_ty, llvm_ptr_ty, llvm_i32_ty], [IntrWriteMem, IntrArgMemOnly, ImmArg<ArgIndex<2>>]>;
// Defines the __builtin_spe_evstdd instruction.
def int_ppc_spe_evstdd : ClangBuiltin<"__builtin_spe_evstdd">,
    DefaultAttrsIntrinsic<[], [llvm_v2i32_ty, llvm_ptr_ty], [IntrWriteMem, IntrArgMemOnly]>;
// Defines the int ppc spe evstddmx definition used by the e200 PowerPC target.
def int_ppc_spe_evstddmx : DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_i32_ty], [IntrWriteMem]>;
// Defines the int ppc spe evstddu definition used by the e200 PowerPC target.
def int_ppc_spe_evstddu : DefaultAttrsIntrinsic<[llvm_ptr_ty], [llvm_v2i32_ty, llvm_ptr_ty, llvm_i32_ty], [IntrWriteMem, IntrArgMemOnly, ImmArg<ArgIndex<2>>]>;
// Defines the __builtin_spe_evstdh instruction.
def int_ppc_spe_evstdh : ClangBuiltin<"__builtin_spe_evstdh">,
    DefaultAttrsIntrinsic<[], [llvm_v2i32_ty, llvm_ptr_ty], [IntrWriteMem, IntrArgMemOnly]>;
// Defines the int ppc spe evstdhmx definition used by the e200 PowerPC target.
def int_ppc_spe_evstdhmx : DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_i32_ty], [IntrWriteMem]>;
// Defines the int ppc spe evstdhu definition used by the e200 PowerPC target.
def int_ppc_spe_evstdhu : DefaultAttrsIntrinsic<[llvm_ptr_ty], [llvm_v2i32_ty, llvm_ptr_ty, llvm_i32_ty], [IntrWriteMem, IntrArgMemOnly, ImmArg<ArgIndex<2>>]>;
// Defines the __builtin_spe_evstdw instruction.
def int_ppc_spe_evstdw : ClangBuiltin<"__builtin_spe_evstdw">,
    DefaultAttrsIntrinsic<[], [llvm_v2i32_ty, llvm_ptr_ty], [IntrWriteMem, IntrArgMemOnly]>;
// Defines the int ppc spe evstdwmx definition used by the e200 PowerPC target.
def int_ppc_spe_evstdwmx : DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_i32_ty], [IntrWriteMem]>;
// Defines the int ppc spe evstdwu definition used by the e200 PowerPC target.
def int_ppc_spe_evstdwu : DefaultAttrsIntrinsic<[llvm_ptr_ty], [llvm_v2i32_ty, llvm_ptr_ty, llvm_i32_ty], [IntrWriteMem, IntrArgMemOnly, ImmArg<ArgIndex<2>>]>;
// Defines the __builtin_spe_evsthb instruction.
def int_ppc_spe_evsthb : ClangBuiltin<"__builtin_spe_evsthb">,
    DefaultAttrsIntrinsic<[], [llvm_v2i32_ty, llvm_ptr_ty], [IntrWriteMem, IntrArgMemOnly]>;
// Defines the int ppc spe evsthbmx definition used by the e200 PowerPC target.
def int_ppc_spe_evsthbmx : DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_i32_ty], [IntrWriteMem]>;
// Defines the int ppc spe evsthbu definition used by the e200 PowerPC target.
def int_ppc_spe_evsthbu : DefaultAttrsIntrinsic<[llvm_ptr_ty], [llvm_v2i32_ty, llvm_ptr_ty, llvm_i32_ty], [IntrWriteMem, IntrArgMemOnly, ImmArg<ArgIndex<2>>]>;
// Defines the __builtin_spe_evstwb instruction.
def int_ppc_spe_evstwb : ClangBuiltin<"__builtin_spe_evstwb">,
    DefaultAttrsIntrinsic<[], [llvm_v2i32_ty, llvm_ptr_ty], [IntrWriteMem, IntrArgMemOnly]>;
// Defines the __builtin_spe_evstwbe instruction.
def int_ppc_spe_evstwbe : ClangBuiltin<"__builtin_spe_evstwbe">,
    DefaultAttrsIntrinsic<[], [llvm_v2i32_ty, llvm_ptr_ty], [IntrWriteMem, IntrArgMemOnly]>;
// Defines the int ppc spe evstwbemx definition used by the e200 PowerPC target.
def int_ppc_spe_evstwbemx : DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_i32_ty], [IntrWriteMem]>;
// Defines the int ppc spe evstwbeu definition used by the e200 PowerPC target.
def int_ppc_spe_evstwbeu : DefaultAttrsIntrinsic<[llvm_ptr_ty], [llvm_v2i32_ty, llvm_ptr_ty, llvm_i32_ty], [IntrWriteMem, IntrArgMemOnly, ImmArg<ArgIndex<2>>]>;
// Defines the int ppc spe evstwbmx definition used by the e200 PowerPC target.
def int_ppc_spe_evstwbmx : DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_i32_ty], [IntrWriteMem]>;
// Defines the __builtin_spe_evstwbo instruction.
def int_ppc_spe_evstwbo : ClangBuiltin<"__builtin_spe_evstwbo">,
    DefaultAttrsIntrinsic<[], [llvm_v2i32_ty, llvm_ptr_ty], [IntrWriteMem, IntrArgMemOnly]>;
// Defines the int ppc spe evstwbomx definition used by the e200 PowerPC target.
def int_ppc_spe_evstwbomx : DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_i32_ty], [IntrWriteMem]>;
// Defines the int ppc spe evstwbou definition used by the e200 PowerPC target.
def int_ppc_spe_evstwbou : DefaultAttrsIntrinsic<[llvm_ptr_ty], [llvm_v2i32_ty, llvm_ptr_ty, llvm_i32_ty], [IntrWriteMem, IntrArgMemOnly, ImmArg<ArgIndex<2>>]>;
// Defines the int ppc spe evstwbu definition used by the e200 PowerPC target.
def int_ppc_spe_evstwbu : DefaultAttrsIntrinsic<[llvm_ptr_ty], [llvm_v2i32_ty, llvm_ptr_ty, llvm_i32_ty], [IntrWriteMem, IntrArgMemOnly, ImmArg<ArgIndex<2>>]>;
// Defines the __builtin_spe_evstwhe instruction.
def int_ppc_spe_evstwhe : ClangBuiltin<"__builtin_spe_evstwhe">,
    DefaultAttrsIntrinsic<[], [llvm_v2i32_ty, llvm_ptr_ty], [IntrWriteMem, IntrArgMemOnly]>;
// Defines the int ppc spe evstwhemx definition used by the e200 PowerPC target.
def int_ppc_spe_evstwhemx : DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_i32_ty], [IntrWriteMem]>;
// Defines the int ppc spe evstwheu definition used by the e200 PowerPC target.
def int_ppc_spe_evstwheu : DefaultAttrsIntrinsic<[llvm_ptr_ty], [llvm_v2i32_ty, llvm_ptr_ty, llvm_i32_ty], [IntrWriteMem, IntrArgMemOnly, ImmArg<ArgIndex<2>>]>;
// Defines the __builtin_spe_evstwho instruction.
def int_ppc_spe_evstwho : ClangBuiltin<"__builtin_spe_evstwho">,
    DefaultAttrsIntrinsic<[], [llvm_v2i32_ty, llvm_ptr_ty], [IntrWriteMem, IntrArgMemOnly]>;
// Defines the int ppc spe evstwhomx definition used by the e200 PowerPC target.
def int_ppc_spe_evstwhomx : DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_i32_ty], [IntrWriteMem]>;
// Defines the int ppc spe evstwhou definition used by the e200 PowerPC target.
def int_ppc_spe_evstwhou : DefaultAttrsIntrinsic<[llvm_ptr_ty], [llvm_v2i32_ty, llvm_ptr_ty, llvm_i32_ty], [IntrWriteMem, IntrArgMemOnly, ImmArg<ArgIndex<2>>]>;
// Defines the __builtin_spe_evstwwe instruction.
def int_ppc_spe_evstwwe : ClangBuiltin<"__builtin_spe_evstwwe">,
    DefaultAttrsIntrinsic<[], [llvm_v2i32_ty, llvm_ptr_ty], [IntrWriteMem, IntrArgMemOnly]>;
// Defines the int ppc spe evstwwemx definition used by the e200 PowerPC target.
def int_ppc_spe_evstwwemx : DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_i32_ty], [IntrWriteMem]>;
// Defines the int ppc spe evstwweu definition used by the e200 PowerPC target.
def int_ppc_spe_evstwweu : DefaultAttrsIntrinsic<[llvm_ptr_ty], [llvm_v2i32_ty, llvm_ptr_ty, llvm_i32_ty], [IntrWriteMem, IntrArgMemOnly, ImmArg<ArgIndex<2>>]>;
// Defines the __builtin_spe_evstwwo instruction.
def int_ppc_spe_evstwwo : ClangBuiltin<"__builtin_spe_evstwwo">,
    DefaultAttrsIntrinsic<[], [llvm_v2i32_ty, llvm_ptr_ty], [IntrWriteMem, IntrArgMemOnly]>;
// Defines the int ppc spe evstwwomx definition used by the e200 PowerPC target.
def int_ppc_spe_evstwwomx : DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_i32_ty], [IntrWriteMem]>;
// Defines the int ppc spe evstwwou definition used by the e200 PowerPC target.
def int_ppc_spe_evstwwou : DefaultAttrsIntrinsic<[llvm_ptr_ty], [llvm_v2i32_ty, llvm_ptr_ty, llvm_i32_ty], [IntrWriteMem, IntrArgMemOnly, ImmArg<ArgIndex<2>>]>;
// Defines the __builtin_spe_evsubf2add2h instruction.
def int_ppc_spe_evsubf2add2h : ClangBuiltin<"__builtin_spe_evsubf2add2h">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsubf2add2hss instruction.
def int_ppc_spe_evsubf2add2hss : ClangBuiltin<"__builtin_spe_evsubf2add2hss">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsubfaddh instruction.
def int_ppc_spe_evsubfaddh : ClangBuiltin<"__builtin_spe_evsubfaddh">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsubfaddhss instruction.
def int_ppc_spe_evsubfaddhss : ClangBuiltin<"__builtin_spe_evsubfaddhss">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsubfaddhx instruction.
def int_ppc_spe_evsubfaddhx : ClangBuiltin<"__builtin_spe_evsubfaddhx">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsubfaddhxss instruction.
def int_ppc_spe_evsubfaddhxss : ClangBuiltin<"__builtin_spe_evsubfaddhxss">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsubfaddw instruction.
def int_ppc_spe_evsubfaddw : ClangBuiltin<"__builtin_spe_evsubfaddw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsubfaddwss instruction.
def int_ppc_spe_evsubfaddwss : ClangBuiltin<"__builtin_spe_evsubfaddwss">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsubfaddwx instruction.
def int_ppc_spe_evsubfaddwx : ClangBuiltin<"__builtin_spe_evsubfaddwx">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsubfb instruction.
def int_ppc_spe_evsubfb : ClangBuiltin<"__builtin_spe_evsubfb">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsubfbss instruction.
def int_ppc_spe_evsubfbss : ClangBuiltin<"__builtin_spe_evsubfbss">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsubfbus instruction.
def int_ppc_spe_evsubfbus : ClangBuiltin<"__builtin_spe_evsubfbus">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsubfd instruction.
def int_ppc_spe_evsubfd : ClangBuiltin<"__builtin_spe_evsubfd">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsubfdss instruction.
def int_ppc_spe_evsubfdss : ClangBuiltin<"__builtin_spe_evsubfdss">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsubfdus instruction.
def int_ppc_spe_evsubfdus : ClangBuiltin<"__builtin_spe_evsubfdus">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsubfh instruction.
def int_ppc_spe_evsubfh : ClangBuiltin<"__builtin_spe_evsubfh">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsubfhhisw instruction.
def int_ppc_spe_evsubfhhisw : ClangBuiltin<"__builtin_spe_evsubfhhisw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsubfhhiuw instruction.
def int_ppc_spe_evsubfhhiuw : ClangBuiltin<"__builtin_spe_evsubfhhiuw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsubfhlosw instruction.
def int_ppc_spe_evsubfhlosw : ClangBuiltin<"__builtin_spe_evsubfhlosw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsubfhlouw instruction.
def int_ppc_spe_evsubfhlouw : ClangBuiltin<"__builtin_spe_evsubfhlouw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsubfhss instruction.
def int_ppc_spe_evsubfhss : ClangBuiltin<"__builtin_spe_evsubfhss">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsubfhus instruction.
def int_ppc_spe_evsubfhus : ClangBuiltin<"__builtin_spe_evsubfhus">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsubfhx instruction.
def int_ppc_spe_evsubfhx : ClangBuiltin<"__builtin_spe_evsubfhx">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsubfhxss instruction.
def int_ppc_spe_evsubfhxss : ClangBuiltin<"__builtin_spe_evsubfhxss">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsubfhxus instruction.
def int_ppc_spe_evsubfhxus : ClangBuiltin<"__builtin_spe_evsubfhxus">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsubfsmiaa instruction.
def int_ppc_spe_evsubfsmiaa : ClangBuiltin<"__builtin_spe_evsubfsmiaa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evsubfsmiaaw instruction.
def int_ppc_spe_evsubfsmiaaw : ClangBuiltin<"__builtin_spe_evsubfsmiaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evsubfssiaa instruction.
def int_ppc_spe_evsubfssiaa : ClangBuiltin<"__builtin_spe_evsubfssiaa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evsubfssiaaw instruction.
def int_ppc_spe_evsubfssiaaw : ClangBuiltin<"__builtin_spe_evsubfssiaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evsubfumiaaw instruction.
def int_ppc_spe_evsubfumiaaw : ClangBuiltin<"__builtin_spe_evsubfumiaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evsubfusiaa instruction.
def int_ppc_spe_evsubfusiaa : ClangBuiltin<"__builtin_spe_evsubfusiaa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evsubfusiaaw instruction.
def int_ppc_spe_evsubfusiaaw : ClangBuiltin<"__builtin_spe_evsubfusiaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evsubfw instruction.
def int_ppc_spe_evsubfw : ClangBuiltin<"__builtin_spe_evsubfw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsubfwegsf instruction.
def int_ppc_spe_evsubfwegsf : ClangBuiltin<"__builtin_spe_evsubfwegsf">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsubfwegsi instruction.
def int_ppc_spe_evsubfwegsi : ClangBuiltin<"__builtin_spe_evsubfwegsi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsubfwogsf instruction.
def int_ppc_spe_evsubfwogsf : ClangBuiltin<"__builtin_spe_evsubfwogsf">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsubfwogsi instruction.
def int_ppc_spe_evsubfwogsi : ClangBuiltin<"__builtin_spe_evsubfwogsi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsubfwss instruction.
def int_ppc_spe_evsubfwss : ClangBuiltin<"__builtin_spe_evsubfwss">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsubfwus instruction.
def int_ppc_spe_evsubfwus : ClangBuiltin<"__builtin_spe_evsubfwus">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsubfwx instruction.
def int_ppc_spe_evsubfwx : ClangBuiltin<"__builtin_spe_evsubfwx">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsubfwxss instruction.
def int_ppc_spe_evsubfwxss : ClangBuiltin<"__builtin_spe_evsubfwxss">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsubfwxus instruction.
def int_ppc_spe_evsubfwxus : ClangBuiltin<"__builtin_spe_evsubfwxus">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsubifb instruction.
def int_ppc_spe_evsubifb : ClangBuiltin<"__builtin_spe_evsubifb">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<1>>]>;
// Defines the __builtin_spe_evsubifh instruction.
def int_ppc_spe_evsubifh : ClangBuiltin<"__builtin_spe_evsubifh">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<1>>]>;
// Defines the __builtin_spe_evsubifw instruction.
def int_ppc_spe_evsubifw : ClangBuiltin<"__builtin_spe_evsubifw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<1>>]>;
// Defines the __builtin_spe_evsum2his instruction.
def int_ppc_spe_evsum2his : ClangBuiltin<"__builtin_spe_evsum2his">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsum2hisa instruction.
def int_ppc_spe_evsum2hisa : ClangBuiltin<"__builtin_spe_evsum2hisa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evsum2hisaaw instruction.
def int_ppc_spe_evsum2hisaaw : ClangBuiltin<"__builtin_spe_evsum2hisaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evsum2hs instruction.
def int_ppc_spe_evsum2hs : ClangBuiltin<"__builtin_spe_evsum2hs">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsum2hsa instruction.
def int_ppc_spe_evsum2hsa : ClangBuiltin<"__builtin_spe_evsum2hsa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evsum2hsaaw instruction.
def int_ppc_spe_evsum2hsaaw : ClangBuiltin<"__builtin_spe_evsum2hsaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evsum2hu instruction.
def int_ppc_spe_evsum2hu : ClangBuiltin<"__builtin_spe_evsum2hu">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsum2hua instruction.
def int_ppc_spe_evsum2hua : ClangBuiltin<"__builtin_spe_evsum2hua">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evsum2huaaw instruction.
def int_ppc_spe_evsum2huaaw : ClangBuiltin<"__builtin_spe_evsum2huaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evsum4bs instruction.
def int_ppc_spe_evsum4bs : ClangBuiltin<"__builtin_spe_evsum4bs">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsum4bsa instruction.
def int_ppc_spe_evsum4bsa : ClangBuiltin<"__builtin_spe_evsum4bsa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evsum4bsaaw instruction.
def int_ppc_spe_evsum4bsaaw : ClangBuiltin<"__builtin_spe_evsum4bsaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evsum4bu instruction.
def int_ppc_spe_evsum4bu : ClangBuiltin<"__builtin_spe_evsum4bu">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsum4bua instruction.
def int_ppc_spe_evsum4bua : ClangBuiltin<"__builtin_spe_evsum4bua">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evsum4buaaw instruction.
def int_ppc_spe_evsum4buaaw : ClangBuiltin<"__builtin_spe_evsum4buaaw">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evsumws instruction.
def int_ppc_spe_evsumws : ClangBuiltin<"__builtin_spe_evsumws">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsumwsa instruction.
def int_ppc_spe_evsumwsa : ClangBuiltin<"__builtin_spe_evsumwsa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evsumwsaa instruction.
def int_ppc_spe_evsumwsaa : ClangBuiltin<"__builtin_spe_evsumwsaa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evsumwu instruction.
def int_ppc_spe_evsumwu : ClangBuiltin<"__builtin_spe_evsumwu">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evsumwua instruction.
def int_ppc_spe_evsumwua : ClangBuiltin<"__builtin_spe_evsumwua">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evsumwuaa instruction.
def int_ppc_spe_evsumwuaa : ClangBuiltin<"__builtin_spe_evsumwuaa">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrInaccessibleMemOnly]>;
// Defines the __builtin_spe_evswapbhilo instruction.
def int_ppc_spe_evswapbhilo : ClangBuiltin<"__builtin_spe_evswapbhilo">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evswapblohi instruction.
def int_ppc_spe_evswapblohi : ClangBuiltin<"__builtin_spe_evswapblohi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evswaphe instruction.
def int_ppc_spe_evswaphe : ClangBuiltin<"__builtin_spe_evswaphe">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evswaphhi instruction.
def int_ppc_spe_evswaphhi : ClangBuiltin<"__builtin_spe_evswaphhi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evswaphhilo instruction.
def int_ppc_spe_evswaphhilo : ClangBuiltin<"__builtin_spe_evswaphhilo">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evswaphlo instruction.
def int_ppc_spe_evswaphlo : ClangBuiltin<"__builtin_spe_evswaphlo">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evswaphlohi instruction.
def int_ppc_spe_evswaphlohi : ClangBuiltin<"__builtin_spe_evswaphlohi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evswapho instruction.
def int_ppc_spe_evswapho : ClangBuiltin<"__builtin_spe_evswapho">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evunpkhibsi instruction.
def int_ppc_spe_evunpkhibsi : ClangBuiltin<"__builtin_spe_evunpkhibsi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evunpkhibui instruction.
def int_ppc_spe_evunpkhibui : ClangBuiltin<"__builtin_spe_evunpkhibui">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evunpkhihf instruction.
def int_ppc_spe_evunpkhihf : ClangBuiltin<"__builtin_spe_evunpkhihf">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evunpkhihsi instruction.
def int_ppc_spe_evunpkhihsi : ClangBuiltin<"__builtin_spe_evunpkhihsi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evunpkhihui instruction.
def int_ppc_spe_evunpkhihui : ClangBuiltin<"__builtin_spe_evunpkhihui">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evunpkhiwgsf instruction.
def int_ppc_spe_evunpkhiwgsf : ClangBuiltin<"__builtin_spe_evunpkhiwgsf">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evunpklobsi instruction.
def int_ppc_spe_evunpklobsi : ClangBuiltin<"__builtin_spe_evunpklobsi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evunpklobui instruction.
def int_ppc_spe_evunpklobui : ClangBuiltin<"__builtin_spe_evunpklobui">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evunpklohf instruction.
def int_ppc_spe_evunpklohf : ClangBuiltin<"__builtin_spe_evunpklohf">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evunpklohsi instruction.
def int_ppc_spe_evunpklohsi : ClangBuiltin<"__builtin_spe_evunpklohsi">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evunpklohui instruction.
def int_ppc_spe_evunpklohui : ClangBuiltin<"__builtin_spe_evunpklohui">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evunpklowgsf instruction.
def int_ppc_spe_evunpklowgsf : ClangBuiltin<"__builtin_spe_evunpklowgsf">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evxor instruction.
def int_ppc_spe_evxor : ClangBuiltin<"__builtin_spe_evxor">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty], [IntrNoMem]>;
// Defines the __builtin_spe_evxtrb instruction.
def int_ppc_spe_evxtrb : ClangBuiltin<"__builtin_spe_evxtrb">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_i32_ty, llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<1>>, ImmArg<ArgIndex<2>>]>;
// Defines the __builtin_spe_evxtrd instruction.
def int_ppc_spe_evxtrd : ClangBuiltin<"__builtin_spe_evxtrd">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_v2i32_ty, llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<2>>]>;
// Defines the __builtin_spe_evxtrh instruction.
def int_ppc_spe_evxtrh : ClangBuiltin<"__builtin_spe_evxtrh">,
    DefaultAttrsIntrinsic<[llvm_v2i32_ty], [llvm_v2i32_ty, llvm_i32_ty, llvm_i32_ty], [IntrNoMem, ImmArg<ArgIndex<1>>, ImmArg<ArgIndex<2>>]>;
}
// END SPE intrinsics

// BEGIN LSP intrinsics (generated by plans/tools/gen_lsp_intrinsics.py)
// Declares the LSP intrinsics selected to LSPAPURM instructions.
// [Req: SRS240]
let TargetPrefix = "ppc" in {
// Declares the llvm.ppc.lsp.zvaddih intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvaddih : ClangBuiltin<"__builtin_lsp_zvaddih">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zvsubifh intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvsubifh : ClangBuiltin<"__builtin_lsp_zvsubifh">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zvaddh intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvaddh : ClangBuiltin<"__builtin_lsp_zvaddh">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zvsubfh intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvsubfh : ClangBuiltin<"__builtin_lsp_zvsubfh">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zvaddsubfh intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvaddsubfh : ClangBuiltin<"__builtin_lsp_zvaddsubfh">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zvsubfaddh intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvsubfaddh : ClangBuiltin<"__builtin_lsp_zvsubfaddh">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zvaddhx intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvaddhx : ClangBuiltin<"__builtin_lsp_zvaddhx">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zvsubfhx intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvsubfhx : ClangBuiltin<"__builtin_lsp_zvsubfhx">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zvaddsubfhx intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvaddsubfhx : ClangBuiltin<"__builtin_lsp_zvaddsubfhx">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zvsubfaddhx intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvsubfaddhx : ClangBuiltin<"__builtin_lsp_zvsubfaddhx">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zaddwus intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zaddwus : ClangBuiltin<"__builtin_lsp_zaddwus">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zsubfwus intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zsubfwus : ClangBuiltin<"__builtin_lsp_zsubfwus">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zaddwss intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zaddwss : ClangBuiltin<"__builtin_lsp_zaddwss">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zsubfwss intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zsubfwss : ClangBuiltin<"__builtin_lsp_zsubfwss">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvaddhus intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvaddhus : ClangBuiltin<"__builtin_lsp_zvaddhus">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvsubfhus intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvsubfhus : ClangBuiltin<"__builtin_lsp_zvsubfhus">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvaddhss intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvaddhss : ClangBuiltin<"__builtin_lsp_zvaddhss">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvsubfhss intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvsubfhss : ClangBuiltin<"__builtin_lsp_zvsubfhss">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvaddsubfhss intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvaddsubfhss : ClangBuiltin<"__builtin_lsp_zvaddsubfhss">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvsubfaddhss intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvsubfaddhss : ClangBuiltin<"__builtin_lsp_zvsubfaddhss">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvaddhxss intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvaddhxss : ClangBuiltin<"__builtin_lsp_zvaddhxss">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvsubfhxss intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvsubfhxss : ClangBuiltin<"__builtin_lsp_zvsubfhxss">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvaddsubfhxss intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvaddsubfhxss : ClangBuiltin<"__builtin_lsp_zvaddsubfhxss">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvsubfaddhxss intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvsubfaddhxss : ClangBuiltin<"__builtin_lsp_zvsubfaddhxss">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zaddheuw intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zaddheuw : ClangBuiltin<"__builtin_lsp_zaddheuw">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zsubfheuw intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zsubfheuw : ClangBuiltin<"__builtin_lsp_zsubfheuw">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zaddhesw intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zaddhesw : ClangBuiltin<"__builtin_lsp_zaddhesw">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zsubfhesw intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zsubfhesw : ClangBuiltin<"__builtin_lsp_zsubfhesw">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zaddhouw intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zaddhouw : ClangBuiltin<"__builtin_lsp_zaddhouw">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zsubfhouw intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zsubfhouw : ClangBuiltin<"__builtin_lsp_zsubfhouw">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zaddhosw intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zaddhosw : ClangBuiltin<"__builtin_lsp_zaddhosw">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zsubfhosw intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zsubfhosw : ClangBuiltin<"__builtin_lsp_zsubfhosw">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zvmergehih intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmergehih : ClangBuiltin<"__builtin_lsp_zvmergehih">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmergeloh intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmergeloh : ClangBuiltin<"__builtin_lsp_zvmergeloh">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmergehiloh intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmergehiloh : ClangBuiltin<"__builtin_lsp_zvmergehiloh">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmergelohih intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmergelohih : ClangBuiltin<"__builtin_lsp_zvmergelohih">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvcmpgthu intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvcmpgthu : ClangBuiltin<"__builtin_lsp_zvcmpgthu">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zvcmpgths intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvcmpgths : ClangBuiltin<"__builtin_lsp_zvcmpgths">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zvcmplthu intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvcmplthu : ClangBuiltin<"__builtin_lsp_zvcmplthu">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zvcmplths intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvcmplths : ClangBuiltin<"__builtin_lsp_zvcmplths">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zvcmpeqh intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvcmpeqh : ClangBuiltin<"__builtin_lsp_zvcmpeqh">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zpkswgshfrs intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zpkswgshfrs : ClangBuiltin<"__builtin_lsp_zpkswgshfrs">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zpkswgswfrs intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zpkswgswfrs : ClangBuiltin<"__builtin_lsp_zpkswgswfrs">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zvpkshgwshfrs intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvpkshgwshfrs : ClangBuiltin<"__builtin_lsp_zvpkshgwshfrs">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zvpkswshfrs intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvpkswshfrs : ClangBuiltin<"__builtin_lsp_zvpkswshfrs">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zvpkswuhs intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvpkswuhs : ClangBuiltin<"__builtin_lsp_zvpkswuhs">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zvpkswshs intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvpkswshs : ClangBuiltin<"__builtin_lsp_zvpkswshs">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zvpkuwuhs intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvpkuwuhs : ClangBuiltin<"__builtin_lsp_zvpkuwuhs">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zvsplatih intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvsplatih : ClangBuiltin<"__builtin_lsp_zvsplatih">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zvsplatfih intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvsplatfih : ClangBuiltin<"__builtin_lsp_zvsplatfih">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zcntlsw intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zcntlsw : ClangBuiltin<"__builtin_lsp_zcntlsw">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zvcntlzh intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvcntlzh : ClangBuiltin<"__builtin_lsp_zvcntlzh">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zvcntlsh intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvcntlsh : ClangBuiltin<"__builtin_lsp_zvcntlsh">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.znegws intrinsic.
// [Req: SRS240]
def int_ppc_lsp_znegws : ClangBuiltin<"__builtin_lsp_znegws">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zvnegh intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvnegh : ClangBuiltin<"__builtin_lsp_zvnegh">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zvneghs intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvneghs : ClangBuiltin<"__builtin_lsp_zvneghs">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zvnegho intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvnegho : ClangBuiltin<"__builtin_lsp_zvnegho">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zvneghos intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvneghos : ClangBuiltin<"__builtin_lsp_zvneghos">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zrndwh intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zrndwh : ClangBuiltin<"__builtin_lsp_zrndwh">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zrndwhss intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zrndwhss : ClangBuiltin<"__builtin_lsp_zrndwhss">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvabsh intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvabsh : ClangBuiltin<"__builtin_lsp_zvabsh">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zvabshs intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvabshs : ClangBuiltin<"__builtin_lsp_zvabshs">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zabsw intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zabsw : ClangBuiltin<"__builtin_lsp_zabsw">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zabsws intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zabsws : ClangBuiltin<"__builtin_lsp_zabsws">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zsatswuw intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zsatswuw : ClangBuiltin<"__builtin_lsp_zsatswuw">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zsatuwsw intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zsatuwsw : ClangBuiltin<"__builtin_lsp_zsatuwsw">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zsatswuh intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zsatswuh : ClangBuiltin<"__builtin_lsp_zsatswuh">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zsatswsh intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zsatswsh : ClangBuiltin<"__builtin_lsp_zsatswsh">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvsatshuh intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvsatshuh : ClangBuiltin<"__builtin_lsp_zvsatshuh">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvsatuhsh intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvsatuhsh : ClangBuiltin<"__builtin_lsp_zvsatuhsh">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zsatuwuh intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zsatuwuh : ClangBuiltin<"__builtin_lsp_zsatuwuh">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zsatuwsh intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zsatuwsh : ClangBuiltin<"__builtin_lsp_zsatuwsh">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zsatsduw intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zsatsduw : ClangBuiltin<"__builtin_lsp_zsatsduw">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zsatsdsw intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zsatsdsw : ClangBuiltin<"__builtin_lsp_zsatsdsw">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zsatuduw intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zsatuduw : ClangBuiltin<"__builtin_lsp_zsatuduw">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvselh intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvselh : ClangBuiltin<"__builtin_lsp_zvselh">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zbrminc intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zbrminc : ClangBuiltin<"__builtin_lsp_zbrminc">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zcircinc intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zcircinc : ClangBuiltin<"__builtin_lsp_zcircinc">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zdivwsf intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zdivwsf : ClangBuiltin<"__builtin_lsp_zdivwsf">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvsrhu intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvsrhu : ClangBuiltin<"__builtin_lsp_zvsrhu">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zvsrhs intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvsrhs : ClangBuiltin<"__builtin_lsp_zvsrhs">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zvsrhiu intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvsrhiu : ClangBuiltin<"__builtin_lsp_zvsrhiu">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zvsrhis intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvsrhis : ClangBuiltin<"__builtin_lsp_zvsrhis">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zvslh intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvslh : ClangBuiltin<"__builtin_lsp_zvslh">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zvrlh intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvrlh : ClangBuiltin<"__builtin_lsp_zvrlh">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zvslhi intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvslhi : ClangBuiltin<"__builtin_lsp_zvslhi">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zvrlhi intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvrlhi : ClangBuiltin<"__builtin_lsp_zvrlhi">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zvslhus intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvslhus : ClangBuiltin<"__builtin_lsp_zvslhus">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvslhss intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvslhss : ClangBuiltin<"__builtin_lsp_zvslhss">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvslhius intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvslhius : ClangBuiltin<"__builtin_lsp_zvslhius">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvslhiss intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvslhiss : ClangBuiltin<"__builtin_lsp_zvslhiss">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zslwus intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zslwus : ClangBuiltin<"__builtin_lsp_zslwus">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zslwss intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zslwss : ClangBuiltin<"__builtin_lsp_zslwss">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zslwius intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zslwius : ClangBuiltin<"__builtin_lsp_zslwius">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zslwiss intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zslwiss : ClangBuiltin<"__builtin_lsp_zslwiss">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zaddwgui intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zaddwgui : ClangBuiltin<"__builtin_lsp_zaddwgui">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zsubfwgui intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zsubfwgui : ClangBuiltin<"__builtin_lsp_zsubfwgui">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zaddd intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zaddd : ClangBuiltin<"__builtin_lsp_zaddd">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zsubfd intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zsubfd : ClangBuiltin<"__builtin_lsp_zsubfd">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zvaddsubfw intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvaddsubfw : ClangBuiltin<"__builtin_lsp_zvaddsubfw">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zvsubfaddw intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvsubfaddw : ClangBuiltin<"__builtin_lsp_zvsubfaddw">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zvaddw intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvaddw : ClangBuiltin<"__builtin_lsp_zvaddw">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zvsubfw intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvsubfw : ClangBuiltin<"__builtin_lsp_zvsubfw">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zaddwgsi intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zaddwgsi : ClangBuiltin<"__builtin_lsp_zaddwgsi">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zsubfwgsi intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zsubfwgsi : ClangBuiltin<"__builtin_lsp_zsubfwgsi">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zadddss intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zadddss : ClangBuiltin<"__builtin_lsp_zadddss">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zsubfdss intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zsubfdss : ClangBuiltin<"__builtin_lsp_zsubfdss">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvaddsubfwss intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvaddsubfwss : ClangBuiltin<"__builtin_lsp_zvaddsubfwss">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvsubfaddwss intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvsubfaddwss : ClangBuiltin<"__builtin_lsp_zvsubfaddwss">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvaddwss intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvaddwss : ClangBuiltin<"__builtin_lsp_zvaddwss">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvsubfwss intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvsubfwss : ClangBuiltin<"__builtin_lsp_zvsubfwss">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zaddwgsf intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zaddwgsf : ClangBuiltin<"__builtin_lsp_zaddwgsf">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zsubfwgsf intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zsubfwgsf : ClangBuiltin<"__builtin_lsp_zsubfwgsf">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zadddus intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zadddus : ClangBuiltin<"__builtin_lsp_zadddus">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zsubfdus intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zsubfdus : ClangBuiltin<"__builtin_lsp_zsubfdus">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvaddwus intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvaddwus : ClangBuiltin<"__builtin_lsp_zvaddwus">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvsubfwus intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvsubfwus : ClangBuiltin<"__builtin_lsp_zvsubfwus">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvunpkhgwsf intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvunpkhgwsf : ClangBuiltin<"__builtin_lsp_zvunpkhgwsf">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zvunpkhsf intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvunpkhsf : ClangBuiltin<"__builtin_lsp_zvunpkhsf">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zvunpkhui intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvunpkhui : ClangBuiltin<"__builtin_lsp_zvunpkhui">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zvunpkhsi intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvunpkhsi : ClangBuiltin<"__builtin_lsp_zvunpkhsi">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zunpkwgsf intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zunpkwgsf : ClangBuiltin<"__builtin_lsp_zunpkwgsf">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty], [IntrNoMem]>;
// Declares the llvm.ppc.lsp.zvdotphgwasmf intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphgwasmf : ClangBuiltin<"__builtin_lsp_zvdotphgwasmf">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphgwasmfr intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphgwasmfr : ClangBuiltin<"__builtin_lsp_zvdotphgwasmfr">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphgwasmfaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphgwasmfaa : ClangBuiltin<"__builtin_lsp_zvdotphgwasmfaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphgwasmfraa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphgwasmfraa : ClangBuiltin<"__builtin_lsp_zvdotphgwasmfraa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphgwasmfan intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphgwasmfan : ClangBuiltin<"__builtin_lsp_zvdotphgwasmfan">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphgwasmfran intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphgwasmfran : ClangBuiltin<"__builtin_lsp_zvdotphgwasmfran">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhulgwsmf intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhulgwsmf : ClangBuiltin<"__builtin_lsp_zvmhulgwsmf">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhulgwsmfr intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhulgwsmfr : ClangBuiltin<"__builtin_lsp_zvmhulgwsmfr">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhulgwsmfaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhulgwsmfaa : ClangBuiltin<"__builtin_lsp_zvmhulgwsmfaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhulgwsmfraa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhulgwsmfraa : ClangBuiltin<"__builtin_lsp_zvmhulgwsmfraa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhulgwsmfan intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhulgwsmfan : ClangBuiltin<"__builtin_lsp_zvmhulgwsmfan">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhulgwsmfran intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhulgwsmfran : ClangBuiltin<"__builtin_lsp_zvmhulgwsmfran">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhulgwsmfanp intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhulgwsmfanp : ClangBuiltin<"__builtin_lsp_zvmhulgwsmfanp">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhulgwsmfranp intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhulgwsmfranp : ClangBuiltin<"__builtin_lsp_zvmhulgwsmfranp">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhegwsmf intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhegwsmf : ClangBuiltin<"__builtin_lsp_zmhegwsmf">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhegwsmfr intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhegwsmfr : ClangBuiltin<"__builtin_lsp_zmhegwsmfr">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhegwsmfaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhegwsmfaa : ClangBuiltin<"__builtin_lsp_zmhegwsmfaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhegwsmfraa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhegwsmfraa : ClangBuiltin<"__builtin_lsp_zmhegwsmfraa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhegwsmfan intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhegwsmfan : ClangBuiltin<"__builtin_lsp_zmhegwsmfan">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhegwsmfran intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhegwsmfran : ClangBuiltin<"__builtin_lsp_zmhegwsmfran">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphxgwasmf intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphxgwasmf : ClangBuiltin<"__builtin_lsp_zvdotphxgwasmf">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphxgwasmfr intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphxgwasmfr : ClangBuiltin<"__builtin_lsp_zvdotphxgwasmfr">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphxgwasmfaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphxgwasmfaa : ClangBuiltin<"__builtin_lsp_zvdotphxgwasmfaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphxgwasmfraa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphxgwasmfraa : ClangBuiltin<"__builtin_lsp_zvdotphxgwasmfraa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphxgwasmfan intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphxgwasmfan : ClangBuiltin<"__builtin_lsp_zvdotphxgwasmfan">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphxgwasmfran intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphxgwasmfran : ClangBuiltin<"__builtin_lsp_zvdotphxgwasmfran">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhllgwsmf intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhllgwsmf : ClangBuiltin<"__builtin_lsp_zvmhllgwsmf">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhllgwsmfr intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhllgwsmfr : ClangBuiltin<"__builtin_lsp_zvmhllgwsmfr">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhllgwsmfaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhllgwsmfaa : ClangBuiltin<"__builtin_lsp_zvmhllgwsmfaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhllgwsmfraa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhllgwsmfraa : ClangBuiltin<"__builtin_lsp_zvmhllgwsmfraa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhllgwsmfan intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhllgwsmfan : ClangBuiltin<"__builtin_lsp_zvmhllgwsmfan">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhllgwsmfran intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhllgwsmfran : ClangBuiltin<"__builtin_lsp_zvmhllgwsmfran">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhllgwsmfanp intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhllgwsmfanp : ClangBuiltin<"__builtin_lsp_zvmhllgwsmfanp">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhllgwsmfranp intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhllgwsmfranp : ClangBuiltin<"__builtin_lsp_zvmhllgwsmfranp">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmheogwsmf intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmheogwsmf : ClangBuiltin<"__builtin_lsp_zmheogwsmf">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmheogwsmfr intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmheogwsmfr : ClangBuiltin<"__builtin_lsp_zmheogwsmfr">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmheogwsmfaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmheogwsmfaa : ClangBuiltin<"__builtin_lsp_zmheogwsmfaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmheogwsmfraa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmheogwsmfraa : ClangBuiltin<"__builtin_lsp_zmheogwsmfraa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmheogwsmfan intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmheogwsmfan : ClangBuiltin<"__builtin_lsp_zmheogwsmfan">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmheogwsmfran intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmheogwsmfran : ClangBuiltin<"__builtin_lsp_zmheogwsmfran">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphgwssmf intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphgwssmf : ClangBuiltin<"__builtin_lsp_zvdotphgwssmf">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphgwssmfr intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphgwssmfr : ClangBuiltin<"__builtin_lsp_zvdotphgwssmfr">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphgwssmfaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphgwssmfaa : ClangBuiltin<"__builtin_lsp_zvdotphgwssmfaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphgwssmfraa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphgwssmfraa : ClangBuiltin<"__builtin_lsp_zvdotphgwssmfraa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphgwssmfan intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphgwssmfan : ClangBuiltin<"__builtin_lsp_zvdotphgwssmfan">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphgwssmfran intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphgwssmfran : ClangBuiltin<"__builtin_lsp_zvdotphgwssmfran">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhuugwsmf intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhuugwsmf : ClangBuiltin<"__builtin_lsp_zvmhuugwsmf">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhuugwsmfr intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhuugwsmfr : ClangBuiltin<"__builtin_lsp_zvmhuugwsmfr">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhuugwsmfaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhuugwsmfaa : ClangBuiltin<"__builtin_lsp_zvmhuugwsmfaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhuugwsmfraa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhuugwsmfraa : ClangBuiltin<"__builtin_lsp_zvmhuugwsmfraa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhuugwsmfan intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhuugwsmfan : ClangBuiltin<"__builtin_lsp_zvmhuugwsmfan">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhuugwsmfran intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhuugwsmfran : ClangBuiltin<"__builtin_lsp_zvmhuugwsmfran">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhuugwsmfanp intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhuugwsmfanp : ClangBuiltin<"__builtin_lsp_zvmhuugwsmfanp">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhuugwsmfranp intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhuugwsmfranp : ClangBuiltin<"__builtin_lsp_zvmhuugwsmfranp">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhogwsmf intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhogwsmf : ClangBuiltin<"__builtin_lsp_zmhogwsmf">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhogwsmfr intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhogwsmfr : ClangBuiltin<"__builtin_lsp_zmhogwsmfr">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhogwsmfaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhogwsmfaa : ClangBuiltin<"__builtin_lsp_zmhogwsmfaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhogwsmfraa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhogwsmfraa : ClangBuiltin<"__builtin_lsp_zmhogwsmfraa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhogwsmfan intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhogwsmfan : ClangBuiltin<"__builtin_lsp_zmhogwsmfan">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhogwsmfran intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhogwsmfran : ClangBuiltin<"__builtin_lsp_zmhogwsmfran">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhxlgwsmf intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhxlgwsmf : ClangBuiltin<"__builtin_lsp_zvmhxlgwsmf">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhxlgwsmfr intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhxlgwsmfr : ClangBuiltin<"__builtin_lsp_zvmhxlgwsmfr">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhxlgwsmfaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhxlgwsmfaa : ClangBuiltin<"__builtin_lsp_zvmhxlgwsmfaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhxlgwsmfraa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhxlgwsmfraa : ClangBuiltin<"__builtin_lsp_zvmhxlgwsmfraa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhxlgwsmfan intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhxlgwsmfan : ClangBuiltin<"__builtin_lsp_zvmhxlgwsmfan">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhxlgwsmfran intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhxlgwsmfran : ClangBuiltin<"__builtin_lsp_zvmhxlgwsmfran">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhxlgwsmfanp intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhxlgwsmfanp : ClangBuiltin<"__builtin_lsp_zvmhxlgwsmfanp">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhxlgwsmfranp intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhxlgwsmfranp : ClangBuiltin<"__builtin_lsp_zvmhxlgwsmfranp">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhegui intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhegui : ClangBuiltin<"__builtin_lsp_zmhegui">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphgaui intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphgaui : ClangBuiltin<"__builtin_lsp_zvdotphgaui">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmheguiaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmheguiaa : ClangBuiltin<"__builtin_lsp_zmheguiaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphgauiaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphgauiaa : ClangBuiltin<"__builtin_lsp_zvdotphgauiaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmheguian intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmheguian : ClangBuiltin<"__builtin_lsp_zmheguian">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphgauian intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphgauian : ClangBuiltin<"__builtin_lsp_zvdotphgauian">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhegsi intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhegsi : ClangBuiltin<"__builtin_lsp_zmhegsi">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphgasi intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphgasi : ClangBuiltin<"__builtin_lsp_zvdotphgasi">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhegsiaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhegsiaa : ClangBuiltin<"__builtin_lsp_zmhegsiaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphgasiaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphgasiaa : ClangBuiltin<"__builtin_lsp_zvdotphgasiaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhegsian intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhegsian : ClangBuiltin<"__builtin_lsp_zmhegsian">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphgasian intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphgasian : ClangBuiltin<"__builtin_lsp_zvdotphgasian">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhegsui intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhegsui : ClangBuiltin<"__builtin_lsp_zmhegsui">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphgasui intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphgasui : ClangBuiltin<"__builtin_lsp_zvdotphgasui">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhegsuiaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhegsuiaa : ClangBuiltin<"__builtin_lsp_zmhegsuiaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphgasuiaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphgasuiaa : ClangBuiltin<"__builtin_lsp_zvdotphgasuiaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhegsuian intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhegsuian : ClangBuiltin<"__builtin_lsp_zmhegsuian">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphgasuian intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphgasuian : ClangBuiltin<"__builtin_lsp_zvdotphgasuian">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhegsmf intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhegsmf : ClangBuiltin<"__builtin_lsp_zmhegsmf">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphgasmf intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphgasmf : ClangBuiltin<"__builtin_lsp_zvdotphgasmf">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhegsmfaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhegsmfaa : ClangBuiltin<"__builtin_lsp_zmhegsmfaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphgasmfaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphgasmfaa : ClangBuiltin<"__builtin_lsp_zvdotphgasmfaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhegsmfan intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhegsmfan : ClangBuiltin<"__builtin_lsp_zmhegsmfan">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphgasmfan intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphgasmfan : ClangBuiltin<"__builtin_lsp_zvdotphgasmfan">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmheogui intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmheogui : ClangBuiltin<"__builtin_lsp_zmheogui">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphxgaui intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphxgaui : ClangBuiltin<"__builtin_lsp_zvdotphxgaui">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmheoguiaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmheoguiaa : ClangBuiltin<"__builtin_lsp_zmheoguiaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphxgauiaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphxgauiaa : ClangBuiltin<"__builtin_lsp_zvdotphxgauiaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmheoguian intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmheoguian : ClangBuiltin<"__builtin_lsp_zmheoguian">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphxgauian intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphxgauian : ClangBuiltin<"__builtin_lsp_zvdotphxgauian">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmheogsi intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmheogsi : ClangBuiltin<"__builtin_lsp_zmheogsi">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphxgasi intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphxgasi : ClangBuiltin<"__builtin_lsp_zvdotphxgasi">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmheogsiaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmheogsiaa : ClangBuiltin<"__builtin_lsp_zmheogsiaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphxgasiaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphxgasiaa : ClangBuiltin<"__builtin_lsp_zvdotphxgasiaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmheogsian intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmheogsian : ClangBuiltin<"__builtin_lsp_zmheogsian">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphxgasian intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphxgasian : ClangBuiltin<"__builtin_lsp_zvdotphxgasian">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmheogsui intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmheogsui : ClangBuiltin<"__builtin_lsp_zmheogsui">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphxgasui intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphxgasui : ClangBuiltin<"__builtin_lsp_zvdotphxgasui">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmheogsuiaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmheogsuiaa : ClangBuiltin<"__builtin_lsp_zmheogsuiaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphxgasuiaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphxgasuiaa : ClangBuiltin<"__builtin_lsp_zvdotphxgasuiaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmheogsuian intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmheogsuian : ClangBuiltin<"__builtin_lsp_zmheogsuian">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphxgasuian intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphxgasuian : ClangBuiltin<"__builtin_lsp_zvdotphxgasuian">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmheogsmf intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmheogsmf : ClangBuiltin<"__builtin_lsp_zmheogsmf">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphxgasmf intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphxgasmf : ClangBuiltin<"__builtin_lsp_zvdotphxgasmf">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmheogsmfaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmheogsmfaa : ClangBuiltin<"__builtin_lsp_zmheogsmfaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphxgasmfaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphxgasmfaa : ClangBuiltin<"__builtin_lsp_zvdotphxgasmfaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmheogsmfan intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmheogsmfan : ClangBuiltin<"__builtin_lsp_zmheogsmfan">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphxgasmfan intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphxgasmfan : ClangBuiltin<"__builtin_lsp_zvdotphxgasmfan">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhogui intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhogui : ClangBuiltin<"__builtin_lsp_zmhogui">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphgsui intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphgsui : ClangBuiltin<"__builtin_lsp_zvdotphgsui">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhoguiaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhoguiaa : ClangBuiltin<"__builtin_lsp_zmhoguiaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphgsuiaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphgsuiaa : ClangBuiltin<"__builtin_lsp_zvdotphgsuiaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhoguian intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhoguian : ClangBuiltin<"__builtin_lsp_zmhoguian">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphgsuian intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphgsuian : ClangBuiltin<"__builtin_lsp_zvdotphgsuian">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhogsi intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhogsi : ClangBuiltin<"__builtin_lsp_zmhogsi">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphgssi intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphgssi : ClangBuiltin<"__builtin_lsp_zvdotphgssi">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhogsiaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhogsiaa : ClangBuiltin<"__builtin_lsp_zmhogsiaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphgssiaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphgssiaa : ClangBuiltin<"__builtin_lsp_zvdotphgssiaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhogsian intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhogsian : ClangBuiltin<"__builtin_lsp_zmhogsian">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphgssian intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphgssian : ClangBuiltin<"__builtin_lsp_zvdotphgssian">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhogsui intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhogsui : ClangBuiltin<"__builtin_lsp_zmhogsui">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphgssui intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphgssui : ClangBuiltin<"__builtin_lsp_zvdotphgssui">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhogsuiaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhogsuiaa : ClangBuiltin<"__builtin_lsp_zmhogsuiaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphgssuiaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphgssuiaa : ClangBuiltin<"__builtin_lsp_zvdotphgssuiaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhogsuian intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhogsuian : ClangBuiltin<"__builtin_lsp_zmhogsuian">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphgssuian intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphgssuian : ClangBuiltin<"__builtin_lsp_zvdotphgssuian">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhogsmf intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhogsmf : ClangBuiltin<"__builtin_lsp_zmhogsmf">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphgssmf intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphgssmf : ClangBuiltin<"__builtin_lsp_zvdotphgssmf">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhogsmfaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhogsmfaa : ClangBuiltin<"__builtin_lsp_zmhogsmfaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphgssmfaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphgssmfaa : ClangBuiltin<"__builtin_lsp_zvdotphgssmfaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhogsmfan intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhogsmfan : ClangBuiltin<"__builtin_lsp_zmhogsmfan">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphgssmfan intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphgssmfan : ClangBuiltin<"__builtin_lsp_zvdotphgssmfan">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmwgui intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmwgui : ClangBuiltin<"__builtin_lsp_zmwgui">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmwguiaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmwguiaa : ClangBuiltin<"__builtin_lsp_zmwguiaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmwguiaas intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmwguiaas : ClangBuiltin<"__builtin_lsp_zmwguiaas">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmwguian intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmwguian : ClangBuiltin<"__builtin_lsp_zmwguian">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmwguians intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmwguians : ClangBuiltin<"__builtin_lsp_zmwguians">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmwgsi intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmwgsi : ClangBuiltin<"__builtin_lsp_zmwgsi">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmwgsiaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmwgsiaa : ClangBuiltin<"__builtin_lsp_zmwgsiaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmwgsiaas intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmwgsiaas : ClangBuiltin<"__builtin_lsp_zmwgsiaas">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmwgsian intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmwgsian : ClangBuiltin<"__builtin_lsp_zmwgsian">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmwgsians intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmwgsians : ClangBuiltin<"__builtin_lsp_zmwgsians">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmwgsui intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmwgsui : ClangBuiltin<"__builtin_lsp_zmwgsui">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmwgsuiaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmwgsuiaa : ClangBuiltin<"__builtin_lsp_zmwgsuiaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmwgsuiaas intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmwgsuiaas : ClangBuiltin<"__builtin_lsp_zmwgsuiaas">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmwgsuian intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmwgsuian : ClangBuiltin<"__builtin_lsp_zmwgsuian">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmwgsuians intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmwgsuians : ClangBuiltin<"__builtin_lsp_zmwgsuians">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmwgsmf intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmwgsmf : ClangBuiltin<"__builtin_lsp_zmwgsmf">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmwgsmfr intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmwgsmfr : ClangBuiltin<"__builtin_lsp_zmwgsmfr">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmwgsmfaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmwgsmfaa : ClangBuiltin<"__builtin_lsp_zmwgsmfaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmwgsmfraa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmwgsmfraa : ClangBuiltin<"__builtin_lsp_zmwgsmfraa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmwgsmfan intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmwgsmfan : ClangBuiltin<"__builtin_lsp_zmwgsmfan">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmwgsmfran intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmwgsmfran : ClangBuiltin<"__builtin_lsp_zmwgsmfran">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhului intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhului : ClangBuiltin<"__builtin_lsp_zvmhului">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhuluiaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhuluiaa : ClangBuiltin<"__builtin_lsp_zvmhuluiaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhuluiaas intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhuluiaas : ClangBuiltin<"__builtin_lsp_zvmhuluiaas">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhuluian intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhuluian : ClangBuiltin<"__builtin_lsp_zvmhuluian">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhuluians intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhuluians : ClangBuiltin<"__builtin_lsp_zvmhuluians">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhuluianp intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhuluianp : ClangBuiltin<"__builtin_lsp_zvmhuluianp">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhuluianps intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhuluianps : ClangBuiltin<"__builtin_lsp_zvmhuluianps">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhulsi intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhulsi : ClangBuiltin<"__builtin_lsp_zvmhulsi">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhulsiaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhulsiaa : ClangBuiltin<"__builtin_lsp_zvmhulsiaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhulsiaas intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhulsiaas : ClangBuiltin<"__builtin_lsp_zvmhulsiaas">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhulsian intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhulsian : ClangBuiltin<"__builtin_lsp_zvmhulsian">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhulsians intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhulsians : ClangBuiltin<"__builtin_lsp_zvmhulsians">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhulsianp intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhulsianp : ClangBuiltin<"__builtin_lsp_zvmhulsianp">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhulsianps intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhulsianps : ClangBuiltin<"__builtin_lsp_zvmhulsianps">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhulsui intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhulsui : ClangBuiltin<"__builtin_lsp_zvmhulsui">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhulsuiaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhulsuiaa : ClangBuiltin<"__builtin_lsp_zvmhulsuiaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhulsuiaas intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhulsuiaas : ClangBuiltin<"__builtin_lsp_zvmhulsuiaas">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhulsuian intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhulsuian : ClangBuiltin<"__builtin_lsp_zvmhulsuian">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhulsuians intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhulsuians : ClangBuiltin<"__builtin_lsp_zvmhulsuians">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhulsuianp intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhulsuianp : ClangBuiltin<"__builtin_lsp_zvmhulsuianp">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhulsuianps intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhulsuianps : ClangBuiltin<"__builtin_lsp_zvmhulsuianps">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhulsf intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhulsf : ClangBuiltin<"__builtin_lsp_zvmhulsf">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhulsfr intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhulsfr : ClangBuiltin<"__builtin_lsp_zvmhulsfr">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhulsfaas intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhulsfaas : ClangBuiltin<"__builtin_lsp_zvmhulsfaas">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhulsfraas intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhulsfraas : ClangBuiltin<"__builtin_lsp_zvmhulsfraas">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhulsfans intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhulsfans : ClangBuiltin<"__builtin_lsp_zvmhulsfans">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhulsfrans intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhulsfrans : ClangBuiltin<"__builtin_lsp_zvmhulsfrans">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhulsfanps intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhulsfanps : ClangBuiltin<"__builtin_lsp_zvmhulsfanps">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhulsfranps intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhulsfranps : ClangBuiltin<"__builtin_lsp_zvmhulsfranps">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhllui intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhllui : ClangBuiltin<"__builtin_lsp_zvmhllui">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhlluiaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhlluiaa : ClangBuiltin<"__builtin_lsp_zvmhlluiaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhlluiaas intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhlluiaas : ClangBuiltin<"__builtin_lsp_zvmhlluiaas">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhlluian intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhlluian : ClangBuiltin<"__builtin_lsp_zvmhlluian">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhlluians intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhlluians : ClangBuiltin<"__builtin_lsp_zvmhlluians">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhlluianp intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhlluianp : ClangBuiltin<"__builtin_lsp_zvmhlluianp">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhlluianps intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhlluianps : ClangBuiltin<"__builtin_lsp_zvmhlluianps">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhllsi intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhllsi : ClangBuiltin<"__builtin_lsp_zvmhllsi">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhllsiaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhllsiaa : ClangBuiltin<"__builtin_lsp_zvmhllsiaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhllsiaas intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhllsiaas : ClangBuiltin<"__builtin_lsp_zvmhllsiaas">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhllsian intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhllsian : ClangBuiltin<"__builtin_lsp_zvmhllsian">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhllsians intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhllsians : ClangBuiltin<"__builtin_lsp_zvmhllsians">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhllsianp intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhllsianp : ClangBuiltin<"__builtin_lsp_zvmhllsianp">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhllsianps intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhllsianps : ClangBuiltin<"__builtin_lsp_zvmhllsianps">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhllsui intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhllsui : ClangBuiltin<"__builtin_lsp_zvmhllsui">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhllsuiaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhllsuiaa : ClangBuiltin<"__builtin_lsp_zvmhllsuiaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhllsuiaas intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhllsuiaas : ClangBuiltin<"__builtin_lsp_zvmhllsuiaas">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhllsuian intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhllsuian : ClangBuiltin<"__builtin_lsp_zvmhllsuian">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhllsuians intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhllsuians : ClangBuiltin<"__builtin_lsp_zvmhllsuians">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhllsuianp intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhllsuianp : ClangBuiltin<"__builtin_lsp_zvmhllsuianp">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhllsuianps intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhllsuianps : ClangBuiltin<"__builtin_lsp_zvmhllsuianps">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhllsf intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhllsf : ClangBuiltin<"__builtin_lsp_zvmhllsf">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhllsfr intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhllsfr : ClangBuiltin<"__builtin_lsp_zvmhllsfr">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhllsfaas intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhllsfaas : ClangBuiltin<"__builtin_lsp_zvmhllsfaas">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhllsfraas intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhllsfraas : ClangBuiltin<"__builtin_lsp_zvmhllsfraas">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhllsfans intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhllsfans : ClangBuiltin<"__builtin_lsp_zvmhllsfans">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhllsfrans intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhllsfrans : ClangBuiltin<"__builtin_lsp_zvmhllsfrans">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhllsfanps intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhllsfanps : ClangBuiltin<"__builtin_lsp_zvmhllsfanps">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhllsfranps intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhllsfranps : ClangBuiltin<"__builtin_lsp_zvmhllsfranps">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhuuui intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhuuui : ClangBuiltin<"__builtin_lsp_zvmhuuui">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhuuuiaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhuuuiaa : ClangBuiltin<"__builtin_lsp_zvmhuuuiaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhuuuiaas intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhuuuiaas : ClangBuiltin<"__builtin_lsp_zvmhuuuiaas">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhuuuian intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhuuuian : ClangBuiltin<"__builtin_lsp_zvmhuuuian">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhuuuians intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhuuuians : ClangBuiltin<"__builtin_lsp_zvmhuuuians">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhuuuianp intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhuuuianp : ClangBuiltin<"__builtin_lsp_zvmhuuuianp">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhuuuianps intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhuuuianps : ClangBuiltin<"__builtin_lsp_zvmhuuuianps">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhuusi intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhuusi : ClangBuiltin<"__builtin_lsp_zvmhuusi">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhuusiaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhuusiaa : ClangBuiltin<"__builtin_lsp_zvmhuusiaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhuusiaas intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhuusiaas : ClangBuiltin<"__builtin_lsp_zvmhuusiaas">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhuusian intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhuusian : ClangBuiltin<"__builtin_lsp_zvmhuusian">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhuusians intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhuusians : ClangBuiltin<"__builtin_lsp_zvmhuusians">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhuusianp intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhuusianp : ClangBuiltin<"__builtin_lsp_zvmhuusianp">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhuusianps intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhuusianps : ClangBuiltin<"__builtin_lsp_zvmhuusianps">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhuusui intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhuusui : ClangBuiltin<"__builtin_lsp_zvmhuusui">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhuusuiaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhuusuiaa : ClangBuiltin<"__builtin_lsp_zvmhuusuiaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhuusuiaas intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhuusuiaas : ClangBuiltin<"__builtin_lsp_zvmhuusuiaas">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhuusuian intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhuusuian : ClangBuiltin<"__builtin_lsp_zvmhuusuian">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhuusuians intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhuusuians : ClangBuiltin<"__builtin_lsp_zvmhuusuians">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhuusuianp intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhuusuianp : ClangBuiltin<"__builtin_lsp_zvmhuusuianp">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhuusuianps intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhuusuianps : ClangBuiltin<"__builtin_lsp_zvmhuusuianps">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhuusf intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhuusf : ClangBuiltin<"__builtin_lsp_zvmhuusf">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhuusfr intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhuusfr : ClangBuiltin<"__builtin_lsp_zvmhuusfr">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhuusfaas intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhuusfaas : ClangBuiltin<"__builtin_lsp_zvmhuusfaas">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhuusfraas intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhuusfraas : ClangBuiltin<"__builtin_lsp_zvmhuusfraas">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhuusfans intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhuusfans : ClangBuiltin<"__builtin_lsp_zvmhuusfans">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhuusfrans intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhuusfrans : ClangBuiltin<"__builtin_lsp_zvmhuusfrans">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhuusfanps intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhuusfanps : ClangBuiltin<"__builtin_lsp_zvmhuusfanps">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhuusfranps intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhuusfranps : ClangBuiltin<"__builtin_lsp_zvmhuusfranps">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhxlui intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhxlui : ClangBuiltin<"__builtin_lsp_zvmhxlui">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhxluiaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhxluiaa : ClangBuiltin<"__builtin_lsp_zvmhxluiaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhxluiaas intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhxluiaas : ClangBuiltin<"__builtin_lsp_zvmhxluiaas">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhxluian intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhxluian : ClangBuiltin<"__builtin_lsp_zvmhxluian">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhxluians intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhxluians : ClangBuiltin<"__builtin_lsp_zvmhxluians">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhxluianp intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhxluianp : ClangBuiltin<"__builtin_lsp_zvmhxluianp">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhxluianps intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhxluianps : ClangBuiltin<"__builtin_lsp_zvmhxluianps">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhxlsi intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhxlsi : ClangBuiltin<"__builtin_lsp_zvmhxlsi">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhxlsiaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhxlsiaa : ClangBuiltin<"__builtin_lsp_zvmhxlsiaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhxlsiaas intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhxlsiaas : ClangBuiltin<"__builtin_lsp_zvmhxlsiaas">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhxlsian intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhxlsian : ClangBuiltin<"__builtin_lsp_zvmhxlsian">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhxlsians intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhxlsians : ClangBuiltin<"__builtin_lsp_zvmhxlsians">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhxlsianp intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhxlsianp : ClangBuiltin<"__builtin_lsp_zvmhxlsianp">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhxlsianps intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhxlsianps : ClangBuiltin<"__builtin_lsp_zvmhxlsianps">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhxlsui intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhxlsui : ClangBuiltin<"__builtin_lsp_zvmhxlsui">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhxlsuiaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhxlsuiaa : ClangBuiltin<"__builtin_lsp_zvmhxlsuiaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhxlsuiaas intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhxlsuiaas : ClangBuiltin<"__builtin_lsp_zvmhxlsuiaas">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhxlsuian intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhxlsuian : ClangBuiltin<"__builtin_lsp_zvmhxlsuian">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhxlsuians intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhxlsuians : ClangBuiltin<"__builtin_lsp_zvmhxlsuians">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhxlsuianp intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhxlsuianp : ClangBuiltin<"__builtin_lsp_zvmhxlsuianp">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhxlsuianps intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhxlsuianps : ClangBuiltin<"__builtin_lsp_zvmhxlsuianps">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhxlsf intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhxlsf : ClangBuiltin<"__builtin_lsp_zvmhxlsf">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhxlsfr intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhxlsfr : ClangBuiltin<"__builtin_lsp_zvmhxlsfr">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhxlsfaas intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhxlsfaas : ClangBuiltin<"__builtin_lsp_zvmhxlsfaas">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhxlsfraas intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhxlsfraas : ClangBuiltin<"__builtin_lsp_zvmhxlsfraas">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhxlsfans intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhxlsfans : ClangBuiltin<"__builtin_lsp_zvmhxlsfans">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhxlsfrans intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhxlsfrans : ClangBuiltin<"__builtin_lsp_zvmhxlsfrans">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhxlsfanps intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhxlsfanps : ClangBuiltin<"__builtin_lsp_zvmhxlsfanps">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhxlsfranps intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhxlsfranps : ClangBuiltin<"__builtin_lsp_zvmhxlsfranps">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmheui intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmheui : ClangBuiltin<"__builtin_lsp_zmheui">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmheuiaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmheuiaa : ClangBuiltin<"__builtin_lsp_zmheuiaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmheuiaas intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmheuiaas : ClangBuiltin<"__builtin_lsp_zmheuiaas">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmheuian intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmheuian : ClangBuiltin<"__builtin_lsp_zmheuian">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmheuians intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmheuians : ClangBuiltin<"__builtin_lsp_zmheuians">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhesi intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhesi : ClangBuiltin<"__builtin_lsp_zmhesi">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhesiaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhesiaa : ClangBuiltin<"__builtin_lsp_zmhesiaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhesiaas intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhesiaas : ClangBuiltin<"__builtin_lsp_zmhesiaas">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhesian intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhesian : ClangBuiltin<"__builtin_lsp_zmhesian">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhesians intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhesians : ClangBuiltin<"__builtin_lsp_zmhesians">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhesui intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhesui : ClangBuiltin<"__builtin_lsp_zmhesui">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhesuiaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhesuiaa : ClangBuiltin<"__builtin_lsp_zmhesuiaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhesuiaas intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhesuiaas : ClangBuiltin<"__builtin_lsp_zmhesuiaas">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhesuian intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhesuian : ClangBuiltin<"__builtin_lsp_zmhesuian">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhesuians intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhesuians : ClangBuiltin<"__builtin_lsp_zmhesuians">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhesf intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhesf : ClangBuiltin<"__builtin_lsp_zmhesf">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhesfr intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhesfr : ClangBuiltin<"__builtin_lsp_zmhesfr">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhesfaas intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhesfaas : ClangBuiltin<"__builtin_lsp_zmhesfaas">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhesfraas intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhesfraas : ClangBuiltin<"__builtin_lsp_zmhesfraas">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhesfans intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhesfans : ClangBuiltin<"__builtin_lsp_zmhesfans">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhesfrans intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhesfrans : ClangBuiltin<"__builtin_lsp_zmhesfrans">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmheoui intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmheoui : ClangBuiltin<"__builtin_lsp_zmheoui">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmheouiaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmheouiaa : ClangBuiltin<"__builtin_lsp_zmheouiaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmheouiaas intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmheouiaas : ClangBuiltin<"__builtin_lsp_zmheouiaas">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmheouian intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmheouian : ClangBuiltin<"__builtin_lsp_zmheouian">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmheouians intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmheouians : ClangBuiltin<"__builtin_lsp_zmheouians">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmheosi intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmheosi : ClangBuiltin<"__builtin_lsp_zmheosi">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmheosiaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmheosiaa : ClangBuiltin<"__builtin_lsp_zmheosiaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmheosiaas intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmheosiaas : ClangBuiltin<"__builtin_lsp_zmheosiaas">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmheosian intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmheosian : ClangBuiltin<"__builtin_lsp_zmheosian">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmheosians intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmheosians : ClangBuiltin<"__builtin_lsp_zmheosians">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmheosui intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmheosui : ClangBuiltin<"__builtin_lsp_zmheosui">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmheosuiaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmheosuiaa : ClangBuiltin<"__builtin_lsp_zmheosuiaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmheosuiaas intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmheosuiaas : ClangBuiltin<"__builtin_lsp_zmheosuiaas">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmheosuian intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmheosuian : ClangBuiltin<"__builtin_lsp_zmheosuian">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmheosuians intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmheosuians : ClangBuiltin<"__builtin_lsp_zmheosuians">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmheosf intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmheosf : ClangBuiltin<"__builtin_lsp_zmheosf">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmheosfr intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmheosfr : ClangBuiltin<"__builtin_lsp_zmheosfr">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmheosfaas intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmheosfaas : ClangBuiltin<"__builtin_lsp_zmheosfaas">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmheosfraas intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmheosfraas : ClangBuiltin<"__builtin_lsp_zmheosfraas">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmheosfans intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmheosfans : ClangBuiltin<"__builtin_lsp_zmheosfans">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmheosfrans intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmheosfrans : ClangBuiltin<"__builtin_lsp_zmheosfrans">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhoui intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhoui : ClangBuiltin<"__builtin_lsp_zmhoui">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhouiaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhouiaa : ClangBuiltin<"__builtin_lsp_zmhouiaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhouiaas intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhouiaas : ClangBuiltin<"__builtin_lsp_zmhouiaas">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhouian intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhouian : ClangBuiltin<"__builtin_lsp_zmhouian">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhouians intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhouians : ClangBuiltin<"__builtin_lsp_zmhouians">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhosi intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhosi : ClangBuiltin<"__builtin_lsp_zmhosi">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhosiaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhosiaa : ClangBuiltin<"__builtin_lsp_zmhosiaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhosiaas intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhosiaas : ClangBuiltin<"__builtin_lsp_zmhosiaas">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhosian intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhosian : ClangBuiltin<"__builtin_lsp_zmhosian">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhosians intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhosians : ClangBuiltin<"__builtin_lsp_zmhosians">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhosui intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhosui : ClangBuiltin<"__builtin_lsp_zmhosui">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhosuiaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhosuiaa : ClangBuiltin<"__builtin_lsp_zmhosuiaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhosuiaas intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhosuiaas : ClangBuiltin<"__builtin_lsp_zmhosuiaas">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhosuian intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhosuian : ClangBuiltin<"__builtin_lsp_zmhosuian">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhosuians intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhosuians : ClangBuiltin<"__builtin_lsp_zmhosuians">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhosf intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhosf : ClangBuiltin<"__builtin_lsp_zmhosf">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhosfr intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhosfr : ClangBuiltin<"__builtin_lsp_zmhosfr">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhosfaas intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhosfaas : ClangBuiltin<"__builtin_lsp_zmhosfaas">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhosfraas intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhosfraas : ClangBuiltin<"__builtin_lsp_zmhosfraas">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhosfans intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhosfans : ClangBuiltin<"__builtin_lsp_zmhosfans">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmhosfrans intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmhosfrans : ClangBuiltin<"__builtin_lsp_zmhosfrans">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhuih intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhuih : ClangBuiltin<"__builtin_lsp_zvmhuih">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhuihs intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhuihs : ClangBuiltin<"__builtin_lsp_zvmhuihs">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhuiaah intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhuiaah : ClangBuiltin<"__builtin_lsp_zvmhuiaah">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhuiaahs intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhuiaahs : ClangBuiltin<"__builtin_lsp_zvmhuiaahs">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhuianh intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhuianh : ClangBuiltin<"__builtin_lsp_zvmhuianh">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhuianhs intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhuianhs : ClangBuiltin<"__builtin_lsp_zvmhuianhs">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhsihs intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhsihs : ClangBuiltin<"__builtin_lsp_zvmhsihs">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhsiaahs intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhsiaahs : ClangBuiltin<"__builtin_lsp_zvmhsiaahs">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhsianhs intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhsianhs : ClangBuiltin<"__builtin_lsp_zvmhsianhs">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhsuihs intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhsuihs : ClangBuiltin<"__builtin_lsp_zvmhsuihs">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhsuiaahs intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhsuiaahs : ClangBuiltin<"__builtin_lsp_zvmhsuiaahs">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhsuianhs intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhsuianhs : ClangBuiltin<"__builtin_lsp_zvmhsuianhs">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhsfh intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhsfh : ClangBuiltin<"__builtin_lsp_zvmhsfh">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhsfrh intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhsfrh : ClangBuiltin<"__builtin_lsp_zvmhsfrh">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhsfaahs intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhsfaahs : ClangBuiltin<"__builtin_lsp_zvmhsfaahs">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhsfraahs intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhsfraahs : ClangBuiltin<"__builtin_lsp_zvmhsfraahs">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhsfanhs intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhsfanhs : ClangBuiltin<"__builtin_lsp_zvmhsfanhs">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvmhsfranhs intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvmhsfranhs : ClangBuiltin<"__builtin_lsp_zvmhsfranhs">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphaui intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphaui : ClangBuiltin<"__builtin_lsp_zvdotphaui">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphauis intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphauis : ClangBuiltin<"__builtin_lsp_zvdotphauis">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphauiaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphauiaa : ClangBuiltin<"__builtin_lsp_zvdotphauiaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphauiaas intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphauiaas : ClangBuiltin<"__builtin_lsp_zvdotphauiaas">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphauian intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphauian : ClangBuiltin<"__builtin_lsp_zvdotphauian">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphauians intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphauians : ClangBuiltin<"__builtin_lsp_zvdotphauians">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphasi intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphasi : ClangBuiltin<"__builtin_lsp_zvdotphasi">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphasis intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphasis : ClangBuiltin<"__builtin_lsp_zvdotphasis">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphasiaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphasiaa : ClangBuiltin<"__builtin_lsp_zvdotphasiaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphasiaas intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphasiaas : ClangBuiltin<"__builtin_lsp_zvdotphasiaas">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphasian intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphasian : ClangBuiltin<"__builtin_lsp_zvdotphasian">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphasians intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphasians : ClangBuiltin<"__builtin_lsp_zvdotphasians">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphasui intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphasui : ClangBuiltin<"__builtin_lsp_zvdotphasui">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphasuis intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphasuis : ClangBuiltin<"__builtin_lsp_zvdotphasuis">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphasuiaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphasuiaa : ClangBuiltin<"__builtin_lsp_zvdotphasuiaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphasuiaas intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphasuiaas : ClangBuiltin<"__builtin_lsp_zvdotphasuiaas">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphasuian intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphasuian : ClangBuiltin<"__builtin_lsp_zvdotphasuian">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphasuians intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphasuians : ClangBuiltin<"__builtin_lsp_zvdotphasuians">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphasfs intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphasfs : ClangBuiltin<"__builtin_lsp_zvdotphasfs">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphasfrs intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphasfrs : ClangBuiltin<"__builtin_lsp_zvdotphasfrs">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphasfaas intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphasfaas : ClangBuiltin<"__builtin_lsp_zvdotphasfaas">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphasfraas intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphasfraas : ClangBuiltin<"__builtin_lsp_zvdotphasfraas">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphasfans intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphasfans : ClangBuiltin<"__builtin_lsp_zvdotphasfans">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphasfrans intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphasfrans : ClangBuiltin<"__builtin_lsp_zvdotphasfrans">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphxaui intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphxaui : ClangBuiltin<"__builtin_lsp_zvdotphxaui">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphxauis intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphxauis : ClangBuiltin<"__builtin_lsp_zvdotphxauis">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphxauiaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphxauiaa : ClangBuiltin<"__builtin_lsp_zvdotphxauiaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphxauiaas intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphxauiaas : ClangBuiltin<"__builtin_lsp_zvdotphxauiaas">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphxauian intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphxauian : ClangBuiltin<"__builtin_lsp_zvdotphxauian">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphxauians intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphxauians : ClangBuiltin<"__builtin_lsp_zvdotphxauians">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphxasi intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphxasi : ClangBuiltin<"__builtin_lsp_zvdotphxasi">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphxasis intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphxasis : ClangBuiltin<"__builtin_lsp_zvdotphxasis">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphxasiaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphxasiaa : ClangBuiltin<"__builtin_lsp_zvdotphxasiaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphxasiaas intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphxasiaas : ClangBuiltin<"__builtin_lsp_zvdotphxasiaas">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphxasian intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphxasian : ClangBuiltin<"__builtin_lsp_zvdotphxasian">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphxasians intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphxasians : ClangBuiltin<"__builtin_lsp_zvdotphxasians">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphxasui intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphxasui : ClangBuiltin<"__builtin_lsp_zvdotphxasui">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphxasuis intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphxasuis : ClangBuiltin<"__builtin_lsp_zvdotphxasuis">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphxasuiaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphxasuiaa : ClangBuiltin<"__builtin_lsp_zvdotphxasuiaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphxasuiaas intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphxasuiaas : ClangBuiltin<"__builtin_lsp_zvdotphxasuiaas">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphxasuian intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphxasuian : ClangBuiltin<"__builtin_lsp_zvdotphxasuian">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphxasuians intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphxasuians : ClangBuiltin<"__builtin_lsp_zvdotphxasuians">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphxasfs intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphxasfs : ClangBuiltin<"__builtin_lsp_zvdotphxasfs">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphxasfrs intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphxasfrs : ClangBuiltin<"__builtin_lsp_zvdotphxasfrs">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphxasfaas intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphxasfaas : ClangBuiltin<"__builtin_lsp_zvdotphxasfaas">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphxasfraas intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphxasfraas : ClangBuiltin<"__builtin_lsp_zvdotphxasfraas">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphxasfans intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphxasfans : ClangBuiltin<"__builtin_lsp_zvdotphxasfans">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphxasfrans intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphxasfrans : ClangBuiltin<"__builtin_lsp_zvdotphxasfrans">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphsui intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphsui : ClangBuiltin<"__builtin_lsp_zvdotphsui">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphsuis intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphsuis : ClangBuiltin<"__builtin_lsp_zvdotphsuis">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphsuiaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphsuiaa : ClangBuiltin<"__builtin_lsp_zvdotphsuiaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphsuiaas intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphsuiaas : ClangBuiltin<"__builtin_lsp_zvdotphsuiaas">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphsuian intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphsuian : ClangBuiltin<"__builtin_lsp_zvdotphsuian">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphsuians intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphsuians : ClangBuiltin<"__builtin_lsp_zvdotphsuians">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphssi intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphssi : ClangBuiltin<"__builtin_lsp_zvdotphssi">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphssis intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphssis : ClangBuiltin<"__builtin_lsp_zvdotphssis">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphssiaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphssiaa : ClangBuiltin<"__builtin_lsp_zvdotphssiaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphssiaas intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphssiaas : ClangBuiltin<"__builtin_lsp_zvdotphssiaas">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphssian intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphssian : ClangBuiltin<"__builtin_lsp_zvdotphssian">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphssians intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphssians : ClangBuiltin<"__builtin_lsp_zvdotphssians">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphssui intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphssui : ClangBuiltin<"__builtin_lsp_zvdotphssui">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphssuis intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphssuis : ClangBuiltin<"__builtin_lsp_zvdotphssuis">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphssuiaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphssuiaa : ClangBuiltin<"__builtin_lsp_zvdotphssuiaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphssuiaas intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphssuiaas : ClangBuiltin<"__builtin_lsp_zvdotphssuiaas">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphssuian intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphssuian : ClangBuiltin<"__builtin_lsp_zvdotphssuian">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphssuians intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphssuians : ClangBuiltin<"__builtin_lsp_zvdotphssuians">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphssfs intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphssfs : ClangBuiltin<"__builtin_lsp_zvdotphssfs">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphssfrs intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphssfrs : ClangBuiltin<"__builtin_lsp_zvdotphssfrs">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphssfaas intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphssfaas : ClangBuiltin<"__builtin_lsp_zvdotphssfaas">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphssfraas intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphssfraas : ClangBuiltin<"__builtin_lsp_zvdotphssfraas">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphssfans intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphssfans : ClangBuiltin<"__builtin_lsp_zvdotphssfans">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zvdotphssfrans intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zvdotphssfrans : ClangBuiltin<"__builtin_lsp_zvdotphssfrans">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmwluis intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmwluis : ClangBuiltin<"__builtin_lsp_zmwluis">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmwluiaa intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmwluiaa : ClangBuiltin<"__builtin_lsp_zmwluiaa">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmwluiaas intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmwluiaas : ClangBuiltin<"__builtin_lsp_zmwluiaas">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmwluian intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmwluian : ClangBuiltin<"__builtin_lsp_zmwluian">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmwluians intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmwluians : ClangBuiltin<"__builtin_lsp_zmwluians">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmwlsis intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmwlsis : ClangBuiltin<"__builtin_lsp_zmwlsis">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmwlsiaas intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmwlsiaas : ClangBuiltin<"__builtin_lsp_zmwlsiaas">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmwlsians intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmwlsians : ClangBuiltin<"__builtin_lsp_zmwlsians">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmwlsuis intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmwlsuis : ClangBuiltin<"__builtin_lsp_zmwlsuis">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmwlsuiaas intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmwlsuiaas : ClangBuiltin<"__builtin_lsp_zmwlsuiaas">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmwlsuians intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmwlsuians : ClangBuiltin<"__builtin_lsp_zmwlsuians">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmwsf intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmwsf : ClangBuiltin<"__builtin_lsp_zmwsf">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmwsfr intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmwsfr : ClangBuiltin<"__builtin_lsp_zmwsfr">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmwsfaas intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmwsfaas : ClangBuiltin<"__builtin_lsp_zmwsfaas">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmwsfraas intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmwsfraas : ClangBuiltin<"__builtin_lsp_zmwsfraas">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmwsfans intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmwsfans : ClangBuiltin<"__builtin_lsp_zmwsfans">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zmwsfrans intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zmwsfrans : ClangBuiltin<"__builtin_lsp_zmwsfrans">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlddx intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlddx : ClangBuiltin<"__builtin_lsp_zlddx">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zldd intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zldd : ClangBuiltin<"__builtin_lsp_zldd">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zldwx intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zldwx : ClangBuiltin<"__builtin_lsp_zldwx">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zldw intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zldw : ClangBuiltin<"__builtin_lsp_zldw">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zldhx intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zldhx : ClangBuiltin<"__builtin_lsp_zldhx">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zldh intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zldh : ClangBuiltin<"__builtin_lsp_zldh">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlwgsfdx intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlwgsfdx : ClangBuiltin<"__builtin_lsp_zlwgsfdx">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlwgsfd intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlwgsfd : ClangBuiltin<"__builtin_lsp_zlwgsfd">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlwwosdx intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlwwosdx : ClangBuiltin<"__builtin_lsp_zlwwosdx">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlwwosd intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlwwosd : ClangBuiltin<"__builtin_lsp_zlwwosd">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlwhsplatwdx intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlwhsplatwdx : ClangBuiltin<"__builtin_lsp_zlwhsplatwdx">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlwhsplatwd intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlwhsplatwd : ClangBuiltin<"__builtin_lsp_zlwhsplatwd">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlwhsplatdx intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlwhsplatdx : ClangBuiltin<"__builtin_lsp_zlwhsplatdx">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlwhsplatd intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlwhsplatd : ClangBuiltin<"__builtin_lsp_zlwhsplatd">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlwhgwsfdx intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlwhgwsfdx : ClangBuiltin<"__builtin_lsp_zlwhgwsfdx">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlwhgwsfd intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlwhgwsfd : ClangBuiltin<"__builtin_lsp_zlwhgwsfd">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlwhedx intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlwhedx : ClangBuiltin<"__builtin_lsp_zlwhedx">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlwhed intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlwhed : ClangBuiltin<"__builtin_lsp_zlwhed">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlwhosdx intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlwhosdx : ClangBuiltin<"__builtin_lsp_zlwhosdx">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlwhosd intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlwhosd : ClangBuiltin<"__builtin_lsp_zlwhosd">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlwhoudx intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlwhoudx : ClangBuiltin<"__builtin_lsp_zlwhoudx">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlwhoud intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlwhoud : ClangBuiltin<"__builtin_lsp_zlwhoud">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlwhx intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlwhx : ClangBuiltin<"__builtin_lsp_zlwhx">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlwh intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlwh : ClangBuiltin<"__builtin_lsp_zlwh">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlwwx intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlwwx : ClangBuiltin<"__builtin_lsp_zlwwx">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlww intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlww : ClangBuiltin<"__builtin_lsp_zlww">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlhgwsfx intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlhgwsfx : ClangBuiltin<"__builtin_lsp_zlhgwsfx">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlhgwsf intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlhgwsf : ClangBuiltin<"__builtin_lsp_zlhgwsf">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlhhsplatx intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlhhsplatx : ClangBuiltin<"__builtin_lsp_zlhhsplatx">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlhhsplat intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlhhsplat : ClangBuiltin<"__builtin_lsp_zlhhsplat">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zstddx intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zstddx : ClangBuiltin<"__builtin_lsp_zstddx">,
    DefaultAttrsIntrinsic<[llvm_void_ty], [llvm_i32_ty, llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zstdd intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zstdd : ClangBuiltin<"__builtin_lsp_zstdd">,
    DefaultAttrsIntrinsic<[llvm_void_ty], [llvm_i32_ty, llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zstdwx intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zstdwx : ClangBuiltin<"__builtin_lsp_zstdwx">,
    DefaultAttrsIntrinsic<[llvm_void_ty], [llvm_i32_ty, llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zstdw intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zstdw : ClangBuiltin<"__builtin_lsp_zstdw">,
    DefaultAttrsIntrinsic<[llvm_void_ty], [llvm_i32_ty, llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zstdhx intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zstdhx : ClangBuiltin<"__builtin_lsp_zstdhx">,
    DefaultAttrsIntrinsic<[llvm_void_ty], [llvm_i32_ty, llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zstdh intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zstdh : ClangBuiltin<"__builtin_lsp_zstdh">,
    DefaultAttrsIntrinsic<[llvm_void_ty], [llvm_i32_ty, llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zstwhedx intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zstwhedx : ClangBuiltin<"__builtin_lsp_zstwhedx">,
    DefaultAttrsIntrinsic<[llvm_void_ty], [llvm_i32_ty, llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zstwhed intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zstwhed : ClangBuiltin<"__builtin_lsp_zstwhed">,
    DefaultAttrsIntrinsic<[llvm_void_ty], [llvm_i32_ty, llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zstwhodx intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zstwhodx : ClangBuiltin<"__builtin_lsp_zstwhodx">,
    DefaultAttrsIntrinsic<[llvm_void_ty], [llvm_i32_ty, llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zstwhod intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zstwhod : ClangBuiltin<"__builtin_lsp_zstwhod">,
    DefaultAttrsIntrinsic<[llvm_void_ty], [llvm_i32_ty, llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlhhex intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlhhex : ClangBuiltin<"__builtin_lsp_zlhhex">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlhhe intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlhhe : ClangBuiltin<"__builtin_lsp_zlhhe">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlhhosx intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlhhosx : ClangBuiltin<"__builtin_lsp_zlhhosx">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlhhos intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlhhos : ClangBuiltin<"__builtin_lsp_zlhhos">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlhhoux intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlhhoux : ClangBuiltin<"__builtin_lsp_zlhhoux">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlhhou intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlhhou : ClangBuiltin<"__builtin_lsp_zlhhou">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zsthex intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zsthex : ClangBuiltin<"__builtin_lsp_zsthex">,
    DefaultAttrsIntrinsic<[llvm_void_ty], [llvm_i32_ty, llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zsthe intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zsthe : ClangBuiltin<"__builtin_lsp_zsthe">,
    DefaultAttrsIntrinsic<[llvm_void_ty], [llvm_i32_ty, llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zsthox intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zsthox : ClangBuiltin<"__builtin_lsp_zsthox">,
    DefaultAttrsIntrinsic<[llvm_void_ty], [llvm_i32_ty, llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zstho intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zstho : ClangBuiltin<"__builtin_lsp_zstho">,
    DefaultAttrsIntrinsic<[llvm_void_ty], [llvm_i32_ty, llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zstwhx intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zstwhx : ClangBuiltin<"__builtin_lsp_zstwhx">,
    DefaultAttrsIntrinsic<[llvm_void_ty], [llvm_i32_ty, llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zstwh intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zstwh : ClangBuiltin<"__builtin_lsp_zstwh">,
    DefaultAttrsIntrinsic<[llvm_void_ty], [llvm_i32_ty, llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zstwwx intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zstwwx : ClangBuiltin<"__builtin_lsp_zstwwx">,
    DefaultAttrsIntrinsic<[llvm_void_ty], [llvm_i32_ty, llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zstww intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zstww : ClangBuiltin<"__builtin_lsp_zstww">,
    DefaultAttrsIntrinsic<[llvm_void_ty], [llvm_i32_ty, llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlddmx intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlddmx : ClangBuiltin<"__builtin_lsp_zlddmx">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlddu intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlddu : ClangBuiltin<"__builtin_lsp_zlddu">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zldwmx intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zldwmx : ClangBuiltin<"__builtin_lsp_zldwmx">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zldwu intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zldwu : ClangBuiltin<"__builtin_lsp_zldwu">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zldhmx intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zldhmx : ClangBuiltin<"__builtin_lsp_zldhmx">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zldhu intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zldhu : ClangBuiltin<"__builtin_lsp_zldhu">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlwgsfdmx intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlwgsfdmx : ClangBuiltin<"__builtin_lsp_zlwgsfdmx">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlwgsfdu intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlwgsfdu : ClangBuiltin<"__builtin_lsp_zlwgsfdu">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlwwosdmx intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlwwosdmx : ClangBuiltin<"__builtin_lsp_zlwwosdmx">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlwwosdu intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlwwosdu : ClangBuiltin<"__builtin_lsp_zlwwosdu">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlwhsplatwdmx intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlwhsplatwdmx : ClangBuiltin<"__builtin_lsp_zlwhsplatwdmx">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlwhsplatwdu intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlwhsplatwdu : ClangBuiltin<"__builtin_lsp_zlwhsplatwdu">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlwhsplatdmx intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlwhsplatdmx : ClangBuiltin<"__builtin_lsp_zlwhsplatdmx">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlwhsplatdu intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlwhsplatdu : ClangBuiltin<"__builtin_lsp_zlwhsplatdu">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlwhgwsfdmx intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlwhgwsfdmx : ClangBuiltin<"__builtin_lsp_zlwhgwsfdmx">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlwhgwsfdu intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlwhgwsfdu : ClangBuiltin<"__builtin_lsp_zlwhgwsfdu">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlwhedmx intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlwhedmx : ClangBuiltin<"__builtin_lsp_zlwhedmx">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlwhedu intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlwhedu : ClangBuiltin<"__builtin_lsp_zlwhedu">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlwhosdmx intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlwhosdmx : ClangBuiltin<"__builtin_lsp_zlwhosdmx">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlwhosdu intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlwhosdu : ClangBuiltin<"__builtin_lsp_zlwhosdu">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlwhoudmx intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlwhoudmx : ClangBuiltin<"__builtin_lsp_zlwhoudmx">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlwhoudu intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlwhoudu : ClangBuiltin<"__builtin_lsp_zlwhoudu">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlwhmx intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlwhmx : ClangBuiltin<"__builtin_lsp_zlwhmx">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlwhu intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlwhu : ClangBuiltin<"__builtin_lsp_zlwhu">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlwwmx intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlwwmx : ClangBuiltin<"__builtin_lsp_zlwwmx">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlwwu intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlwwu : ClangBuiltin<"__builtin_lsp_zlwwu">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlhgwsfmx intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlhgwsfmx : ClangBuiltin<"__builtin_lsp_zlhgwsfmx">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlhgwsfu intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlhgwsfu : ClangBuiltin<"__builtin_lsp_zlhgwsfu">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlhhsplatmx intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlhhsplatmx : ClangBuiltin<"__builtin_lsp_zlhhsplatmx">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlhhsplatu intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlhhsplatu : ClangBuiltin<"__builtin_lsp_zlhhsplatu">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zstddmx intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zstddmx : ClangBuiltin<"__builtin_lsp_zstddmx">,
    DefaultAttrsIntrinsic<[llvm_void_ty], [llvm_i32_ty, llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zstddu intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zstddu : ClangBuiltin<"__builtin_lsp_zstddu">,
    DefaultAttrsIntrinsic<[llvm_void_ty], [llvm_i32_ty, llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zstdwmx intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zstdwmx : ClangBuiltin<"__builtin_lsp_zstdwmx">,
    DefaultAttrsIntrinsic<[llvm_void_ty], [llvm_i32_ty, llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zstdwu intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zstdwu : ClangBuiltin<"__builtin_lsp_zstdwu">,
    DefaultAttrsIntrinsic<[llvm_void_ty], [llvm_i32_ty, llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zstdhmx intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zstdhmx : ClangBuiltin<"__builtin_lsp_zstdhmx">,
    DefaultAttrsIntrinsic<[llvm_void_ty], [llvm_i32_ty, llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zstdhu intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zstdhu : ClangBuiltin<"__builtin_lsp_zstdhu">,
    DefaultAttrsIntrinsic<[llvm_void_ty], [llvm_i32_ty, llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zstwhedmx intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zstwhedmx : ClangBuiltin<"__builtin_lsp_zstwhedmx">,
    DefaultAttrsIntrinsic<[llvm_void_ty], [llvm_i32_ty, llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zstwhedu intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zstwhedu : ClangBuiltin<"__builtin_lsp_zstwhedu">,
    DefaultAttrsIntrinsic<[llvm_void_ty], [llvm_i32_ty, llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zstwhodmx intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zstwhodmx : ClangBuiltin<"__builtin_lsp_zstwhodmx">,
    DefaultAttrsIntrinsic<[llvm_void_ty], [llvm_i32_ty, llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zstwhodu intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zstwhodu : ClangBuiltin<"__builtin_lsp_zstwhodu">,
    DefaultAttrsIntrinsic<[llvm_void_ty], [llvm_i32_ty, llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlhhemx intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlhhemx : ClangBuiltin<"__builtin_lsp_zlhhemx">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlhheu intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlhheu : ClangBuiltin<"__builtin_lsp_zlhheu">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlhhosmx intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlhhosmx : ClangBuiltin<"__builtin_lsp_zlhhosmx">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlhhosu intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlhhosu : ClangBuiltin<"__builtin_lsp_zlhhosu">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlhhoumx intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlhhoumx : ClangBuiltin<"__builtin_lsp_zlhhoumx">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zlhhouu intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zlhhouu : ClangBuiltin<"__builtin_lsp_zlhhouu">,
    DefaultAttrsIntrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zsthemx intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zsthemx : ClangBuiltin<"__builtin_lsp_zsthemx">,
    DefaultAttrsIntrinsic<[llvm_void_ty], [llvm_i32_ty, llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zstheu intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zstheu : ClangBuiltin<"__builtin_lsp_zstheu">,
    DefaultAttrsIntrinsic<[llvm_void_ty], [llvm_i32_ty, llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zsthomx intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zsthomx : ClangBuiltin<"__builtin_lsp_zsthomx">,
    DefaultAttrsIntrinsic<[llvm_void_ty], [llvm_i32_ty, llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zsthou intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zsthou : ClangBuiltin<"__builtin_lsp_zsthou">,
    DefaultAttrsIntrinsic<[llvm_void_ty], [llvm_i32_ty, llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zstwhmx intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zstwhmx : ClangBuiltin<"__builtin_lsp_zstwhmx">,
    DefaultAttrsIntrinsic<[llvm_void_ty], [llvm_i32_ty, llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zstwhu intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zstwhu : ClangBuiltin<"__builtin_lsp_zstwhu">,
    DefaultAttrsIntrinsic<[llvm_void_ty], [llvm_i32_ty, llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zstwwmx intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zstwwmx : ClangBuiltin<"__builtin_lsp_zstwwmx">,
    DefaultAttrsIntrinsic<[llvm_void_ty], [llvm_i32_ty, llvm_i32_ty, llvm_i32_ty], []>;
// Declares the llvm.ppc.lsp.zstwwu intrinsic.
// [Req: SRS240]
def int_ppc_lsp_zstwwu : ClangBuiltin<"__builtin_lsp_zstwwu">,
    DefaultAttrsIntrinsic<[llvm_void_ty], [llvm_i32_ty, llvm_i32_ty, llvm_i32_ty], []>;
}
// END LSP intrinsics
