# Runtime stack use

This document records the stack size of each runtime function named by IRS034. SRS140 requires that listed size to equal the measured value. SRS138 requires a hardware-floating-point variant and a software-floating-point variant. Both were measured for `-mcpu=e200z4251n3`.

The byte count is the second field of the `.su` file written by `-fstack-usage`. That field is the function's own frame. It does not include the frame of a function it calls. A function with no frame measures 0. Every successful `.su` line in this record has `static` in the third field, so the frame size is fixed at compile time.

The compiler was `clang version 24.0.0git (git@github.com:dapperfu/llvm-powerpc-e200-eabi.git 05cfda6ece3c31499c10bf2be891af113f5c7f95)`.

The two variants were compiled separately. For every function that produced a `.su` file, the hardware-float byte count and the software-float byte count were equal. Each column below is that variant's own measurement.

## Compiler-rt command

Hardware floating point:

```
clang -target powerpc-unknown-eabi -mcpu=e200z4251n3 -ffreestanding -fno-builtin -fomit-frame-pointer -O3 -fstack-usage -I compiler-rt/lib/builtins -c <source> -o <object>
```

Software floating point uses that command with `-msoft-float` added. The compiler binary was `build-stack-usage/bin/clang`. Each row in the compiler-rt tables was produced by that command on the source file that defines the function.

## 64-bit integer helpers

| Function | Hardware-float bytes | Software-float bytes |
| --- | ---: | ---: |
| `__ashldi3` | 0 | 0 |
| `__ashrdi3` | 0 | 0 |
| `__lshrdi3` | 0 | 0 |
| `__muldi3` | 0 | 0 |
| `__divdi3` | 16 | 16 |
| `__udivdi3` | 32 | 32 |
| `__umoddi3` | 32 | 32 |
| `__negdi2` | 0 | 0 |
| `__udivmoddi4` | 32 | 32 |
| `__mulodi4` | 48 | 48 |
| `__clzdi2` | 0 | 0 |
| `__ctzdi2` | 0 | 0 |
| `__popcountdi2` | 0 | 0 |
| `__cmpdi2` | 0 | 0 |
| `__ucmpdi2` | 0 | 0 |
| `__addvdi3` | 16 | 16 |
| `__subvdi3` | 16 | 16 |
| `__mulvdi3` | 48 | 48 |
| `__negvdi2` | 16 | 16 |
| `__absvdi2` | 16 | 16 |

## Floating-point arithmetic

| Function | Hardware-float bytes | Software-float bytes |
| --- | ---: | ---: |
| `__addsf3` | 32 | 32 |
| `__subsf3` | 16 | 16 |
| `__mulsf3` | 0 | 0 |
| `__divsf3` | 0 | 0 |
| `__negsf2` | 0 | 0 |
| `__adddf3` | 64 | 64 |
| `__subdf3` | 16 | 16 |
| `__muldf3` | 32 | 32 |
| `__divdf3` | 48 | 48 |
| `__negdf2` | 0 | 0 |
| `__powisf2` | 48 | 48 |
| `__powidf2` | 48 | 48 |

## Floating-point comparison

| Function | Hardware-float bytes | Software-float bytes |
| --- | ---: | ---: |
| `__lesf2` | 0 | 0 |
| `__gesf2` | 0 | 0 |
| `__unordsf2` | 0 | 0 |
| `__ledf2` | 0 | 0 |
| `__gedf2` | 0 | 0 |
| `__unorddf2` | 0 | 0 |

`comparesf2.c` and `comparedf2.c` also define aliases. `nm` on the hardware-float and software-float objects shows each alias at the same address as its primary. `-fstack-usage` names the primary. The alias uses that primary's byte count.

| Alias | Primary | Bytes, both variants |
| --- | --- | ---: |
| `__cmpsf2` | `__lesf2` | 0 |
| `__eqsf2` | `__lesf2` | 0 |
| `__ltsf2` | `__lesf2` | 0 |
| `__nesf2` | `__lesf2` | 0 |
| `__gtsf2` | `__gesf2` | 0 |
| `__cmpdf2` | `__ledf2` | 0 |
| `__eqdf2` | `__ledf2` | 0 |
| `__ltdf2` | `__ledf2` | 0 |
| `__nedf2` | `__ledf2` | 0 |
| `__gtdf2` | `__gedf2` | 0 |

## Floating-point conversion

| Function | Hardware-float bytes | Software-float bytes |
| --- | ---: | ---: |
| `__extendsfdf2` | 0 | 0 |
| `__truncdfsf2` | 0 | 0 |
| `__fixsfsi` | 0 | 0 |
| `__fixsfdi` | 16 | 16 |
| `__fixdfsi` | 0 | 0 |
| `__fixdfdi` | 32 | 32 |
| `__fixunssfsi` | 0 | 0 |
| `__fixunssfdi` | 32 | 32 |
| `__fixunsdfsi` | 0 | 0 |
| `__fixunsdfdi` | 32 | 32 |
| `__floatsisf` | 0 | 0 |
| `__floatsidf` | 0 | 0 |
| `__floatdisf` | 0 | 0 |
| `__floatdidf` | 16 | 16 |
| `__floatunsisf` | 0 | 0 |
| `__floatunsidf` | 0 | 0 |
| `__floatundisf` | 0 | 0 |
| `__floatundidf` | 16 | 16 |

## Complex floating point

| Function | Hardware-float bytes | Software-float bytes |
| --- | ---: | ---: |
| `__mulsc3` | 80 | 80 |
| `__divsc3` | 64 | 64 |

## Atomic operations

| Function | Hardware-float bytes | Software-float bytes |
| --- | ---: | ---: |
| `__atomic_is_lock_free` | 0 | 0 |
| `__atomic_load` | 16 | 16 |
| `__atomic_store` | 16 | 16 |
| `__atomic_compare_exchange` | 32 | 32 |
| `__atomic_exchange` | 32 | 32 |
| `__atomic_load_1` | 0 | 0 |
| `__atomic_load_2` | 0 | 0 |
| `__atomic_load_4` | 0 | 0 |
| `__atomic_load_8` | 0 | 0 |
| `__atomic_store_1` | 0 | 0 |
| `__atomic_store_2` | 0 | 0 |
| `__atomic_store_4` | 0 | 0 |
| `__atomic_store_8` | 0 | 0 |
| `__atomic_exchange_1` | 0 | 0 |
| `__atomic_exchange_2` | 0 | 0 |
| `__atomic_exchange_4` | 0 | 0 |
| `__atomic_exchange_8` | 0 | 0 |
| `__atomic_compare_exchange_1` | 0 | 0 |
| `__atomic_compare_exchange_2` | 0 | 0 |
| `__atomic_compare_exchange_4` | 0 | 0 |
| `__atomic_compare_exchange_8` | 0 | 0 |
| `__atomic_fetch_add_1` | 0 | 0 |
| `__atomic_fetch_add_2` | 0 | 0 |
| `__atomic_fetch_add_4` | 0 | 0 |
| `__atomic_fetch_add_8` | 0 | 0 |
| `__atomic_fetch_sub_1` | 0 | 0 |
| `__atomic_fetch_sub_2` | 0 | 0 |
| `__atomic_fetch_sub_4` | 0 | 0 |
| `__atomic_fetch_sub_8` | 0 | 0 |
| `__atomic_fetch_and_1` | 0 | 0 |
| `__atomic_fetch_and_2` | 0 | 0 |
| `__atomic_fetch_and_4` | 0 | 0 |
| `__atomic_fetch_and_8` | 0 | 0 |
| `__atomic_fetch_or_1` | 0 | 0 |
| `__atomic_fetch_or_2` | 0 | 0 |
| `__atomic_fetch_or_4` | 0 | 0 |
| `__atomic_fetch_or_8` | 0 | 0 |
| `__atomic_fetch_xor_1` | 0 | 0 |
| `__atomic_fetch_xor_2` | 0 | 0 |
| `__atomic_fetch_xor_4` | 0 | 0 |
| `__atomic_fetch_xor_8` | 0 | 0 |
| `__atomic_fetch_nand_1` | 0 | 0 |
| `__atomic_fetch_nand_2` | 0 | 0 |
| `__atomic_fetch_nand_4` | 0 | 0 |
| `__atomic_fetch_nand_8` | 0 | 0 |

`clang/lib/Basic/Targets/PPC.h` sets `MaxAtomicInlineWidth` to 32 for PPC32, so a width of 1, 2, or 4 bytes is inlined. The library still defines those entry points, and their measured frames are the zeros above. The generic `__atomic_load`, `__atomic_store`, `__atomic_exchange`, and `__atomic_compare_exchange` functions, and the 8-byte entry points, are the calls used for a wider operation. The object defines no 16-byte `__atomic` function and no symbol whose name begins with `__sync_`. Those names are absent from this runtime build, and this record gives them no byte count.

## Memory functions

SSS074 delivers EWL for the hardware-floating-point library. These rows are the EWL definitions compiled for `-mcpu=e200z4251n3`. `lib_ewl.prefix` does not set `_EMBEDDED_WARRIOR_MEMFUNCS`, and the command defines `__PPC_EABI__`.

Hardware floating point:

```
clang -target powerpc-unknown-eabi -mcpu=e200z4251n3 -mvle -funsigned-char -D__PPC_EABI__=1 -D__PPC_VLE__=1 -Os -ffunction-sections -fdata-sections -fno-builtin -fstack-usage -nostdinc -std=gnu89 -include lib_ewl.prefix -I third-party/e200_ewl2/EWL_C/include -I third-party/e200_ewl2/EWL_C/src -I third-party/e200_ewl2/EWL_C/include/sun_math -I third-party/e200_ewl2/EWL_Runtime/include -c <source> -o <object>
```

Software floating point uses that command with `-msoft-float` added.

| Function | Hardware-float bytes | Software-float bytes |
| --- | ---: | ---: |
| `memcpy` | 0 | 0 |
| `memmove` | 16 | 16 |
| `memset` | 16 | 16 |
| `memcmp` | 0 | 0 |

`memcpy` is the function at `memcpy.c:37`. The object has no undefined callee, so 0 is the whole function. `memcmp` likewise has no callee. `memset` calls `__fill_mem`. `memmove` calls one of the four long-copy functions when the length is at least `_EWL_LONG_COPY_MIN`, which `mem_funcs.h` sets to 32. The callee frames are listed below. Each row is that function's own `.su` count. The caller's count and the callee's count stay separate.

`__fill_mem` is `__filll_mem.c`. The four long-copy functions are `__copy_long_mem.c`. Both files were compiled with the EWL command above.

| Function | Hardware-float bytes | Software-float bytes | Called from |
| --- | ---: | ---: | --- |
| `__fill_mem` | 0 | 0 | `memset` |
| `__copy_longs_aligned` | 0 | 0 | `memmove`, when the length is at least 32 and the low two bits of the two addresses are equal |
| `__copy_longs_rev_aligned` | 0 | 0 | `memmove`, when the length is at least 32, the low two bits of the two addresses are equal, and the source address is below the destination address |
| `__copy_longs_unaligned` | 32 | 32 | `memmove`, when the length is at least 32 and the low two bits of the two addresses differ |
| `__copy_longs_rev_unaligned` | 16 | 16 | `memmove`, when the length is at least 32, the low two bits of the two addresses differ, and the source address is below the destination address |

`nm` on each long-copy object shows no undefined callee, so those counts are the whole function. `__fill_mem` also has no undefined callee.

`__copy_mem` and `__move_mem` are the bodies compiled when `_EMBEDDED_WARRIOR_MEMFUNCS` is set. This prefix leaves that macro unset, so `memcpy` and `memmove` do not use them. Their measured frames are recorded here so they stay distinct from the functions the link uses.

| Function | Hardware-float bytes | Software-float bytes |
| --- | ---: | ---: |
| `__copy_mem` | 16 | 16 |
| `__move_mem` | 16 | 16 |

`__copy_mem` can call `__copy_longs_aligned` or `__copy_longs_unaligned`. `__move_mem` can call any of the four long-copy functions. Those callee frames are the ones already listed.

## Compiler crash

`clang` crashes during code generation on these four sources for both variants. The crash occurs at `-O0`, `-O1`, `-Os`, `-O2`, and `-O3`. No object file and no `.su` file are produced. This record gives no byte count for them.

| Function | Source | Hardware-float | Software-float |
| --- | --- | --- | --- |
| `__moddi3` | `moddi3.c` | no `.su` file | no `.su` file |
| `__divmoddi4` | `divmoddi4.c` | no `.su` file | no `.su` file |
| `__muldc3` | `muldc3.c` | no `.su` file | no `.su` file |
| `__divdc3` | `divdc3.c` | no `.su` file | no `.su` file |

The command is the compiler-rt command above, on that source.

## Symbols this runtime build does not define

`compiler-rt/lib/builtins/CMakeLists.txt` sets `powerpc_SOURCES` to the generic sources plus `ppc/e200_version.c`. The `ppc/gcc_q*.c` and `ppc/*tf*` files are in `powerpc64_SOURCES`. The 32-bit runtime build does not define these symbols. Both variants are absent.

| Function | Hardware-float | Software-float |
| --- | --- | --- |
| `__gcc_qadd` | absent | absent |
| `__gcc_qsub` | absent | absent |
| `__gcc_qmul` | absent | absent |
| `__gcc_qdiv` | absent | absent |
| `__gcc_stoq` | absent | absent |
| `__gcc_dtoq` | absent | absent |
| `__gcc_qtos` | absent | absent |
| `__gcc_qtod` | absent | absent |
| `__gcc_itoq` | absent | absent |
| `__gcc_utoq` | absent | absent |
| `__gcc_qeq` | absent | absent |
| `__gcc_qne` | absent | absent |
| `__gcc_qge` | absent | absent |
| `__gcc_qlt` | absent | absent |
| `__gcc_qle` | absent | absent |
| `__gcc_qgt` | absent | absent |
| `__gcc_qunord` | absent | absent |
| `__fixtfdi` | absent | absent |
| `__fixunstfdi` | absent | absent |
| `__floatditf` | absent | absent |
| `__floatunditf` | absent | absent |
| `__powitf2` | absent | absent |

Reference: Req: SRS140, SRS138, /keg/cursor/.cursor/plans/startup_and_stack_use_ffadfe5b.plan.md
