# SPC58NH92 lockstep reference application

One ELF for the independent application core `e200z4256n3`. The checker
`e200z4246` shares that image (lockstep). Addresses and the RCHW layout come
from `reference/chips/SPC58NH92/RM0452_SPC58NH92.pdf` (flash map Table 6,
RCHW in the SSCM boot chapter).

```
make app flash CLANG=clang LLD=ld.lld OBJCOPY=llvm-objcopy
```

`flash.srec` is a single-image `llvm-objcopy` S-record. Multi-ELF composition
with `srec_cat` (as in `llvm/utils/mpc5748g/multicore`) is not required here.
`srec_cat` is not on `PATH` in the build environment used for this effort; any
future multi-image merge remains blocked until that tool is installed.
