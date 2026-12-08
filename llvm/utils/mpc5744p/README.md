# MPC5744P lockstep reference application

One ELF for the independent application core `e200z4251n3`. The checker
`e200z424` shares that image (lockstep). Addresses and the RCHW layout come
from `reference/chips/MPC5744P/MPC5744PRM-6.1.pdf`.

```
make app flash CLANG=clang LLD=ld.lld OBJCOPY=llvm-objcopy
```

`flash.srec` is a single-image `llvm-objcopy` S-record. Multi-ELF composition
with `srec_cat` (as in `llvm/utils/mpc5748g/multicore`) is not required here.
`srec_cat` is not on `PATH` in the build environment used for this effort; any
future multi-image merge remains blocked until that tool is installed.
