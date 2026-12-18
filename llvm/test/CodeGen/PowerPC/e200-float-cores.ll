; Purpose: Check the floating point each e200 core selects without the driver.
; Rationale: No e200 manual has the classic FPU or efd. SPE, EFPU2, and scalar embedded floating point run f32 as efs in GPRs, and f64 calls the soft-float library.
; Reference: e200_references/cores, e200z3, e200z4, e200z6, e200z759n3, and e200z760n3 manuals
; Reference: e200_references/instructions/AN4802.pdf, Table 3

; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z3 -verify-machineinstrs < %s | FileCheck %s --check-prefix=EFS --implicit-check-not=lfs --implicit-check-not=stfs --implicit-check-not=efd --implicit-check-not=evstdd --implicit-check-not=evldd
; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z446n3 -verify-machineinstrs < %s | FileCheck %s --check-prefix=EFS --implicit-check-not=lfs --implicit-check-not=stfs --implicit-check-not=efd --implicit-check-not=evstdd --implicit-check-not=evldd
; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z448n3 -verify-machineinstrs < %s | FileCheck %s --check-prefix=EFS --implicit-check-not=lfs --implicit-check-not=stfs --implicit-check-not=efd --implicit-check-not=evstdd --implicit-check-not=evldd
; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z4251n3 -verify-machineinstrs < %s | FileCheck %s --check-prefix=EFS --implicit-check-not=lfs --implicit-check-not=stfs --implicit-check-not=efd --implicit-check-not=evstdd --implicit-check-not=evldd
; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z425n3 -verify-machineinstrs < %s | FileCheck %s --check-prefix=EFS --implicit-check-not=lfs --implicit-check-not=stfs --implicit-check-not=efd --implicit-check-not=evstdd --implicit-check-not=evldd
; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z4256n3 -verify-machineinstrs < %s | FileCheck %s --check-prefix=EFS --implicit-check-not=lfs --implicit-check-not=stfs --implicit-check-not=efd --implicit-check-not=evstdd --implicit-check-not=evldd
; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z4204n3 -verify-machineinstrs < %s | FileCheck %s --check-prefix=EFS --implicit-check-not=lfs --implicit-check-not=stfs --implicit-check-not=efd --implicit-check-not=evstdd --implicit-check-not=evldd
; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z4201n3 -verify-machineinstrs < %s | FileCheck %s --check-prefix=EFS --implicit-check-not=lfs --implicit-check-not=stfs --implicit-check-not=efd --implicit-check-not=evstdd --implicit-check-not=evldd
; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z6 -verify-machineinstrs < %s | FileCheck %s --check-prefix=EFS --implicit-check-not=lfs --implicit-check-not=stfs --implicit-check-not=efd --implicit-check-not=evstdd --implicit-check-not=evldd
; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z6vle -verify-machineinstrs < %s | FileCheck %s --check-prefix=EFS --implicit-check-not=lfs --implicit-check-not=stfs --implicit-check-not=efd --implicit-check-not=evstdd --implicit-check-not=evldd
; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z759n3 -verify-machineinstrs < %s | FileCheck %s --check-prefix=EFS --implicit-check-not=lfs --implicit-check-not=stfs --implicit-check-not=efd --implicit-check-not=evstdd --implicit-check-not=evldd
; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z760 -verify-machineinstrs < %s | FileCheck %s --check-prefix=EFS --implicit-check-not=lfs --implicit-check-not=stfs --implicit-check-not=efd --implicit-check-not=evstdd --implicit-check-not=evldd
; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z7260n3 -verify-machineinstrs < %s | FileCheck %s --check-prefix=EFS --implicit-check-not=lfs --implicit-check-not=stfs --implicit-check-not=efd --implicit-check-not=evstdd --implicit-check-not=evldd
; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z4d -verify-machineinstrs < %s | FileCheck %s --check-prefix=EFS --implicit-check-not=lfs --implicit-check-not=stfs --implicit-check-not=efd --implicit-check-not=evstdd --implicit-check-not=evldd
; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z710n3 -verify-machineinstrs < %s | FileCheck %s --check-prefix=EFS --implicit-check-not=lfs --implicit-check-not=stfs --implicit-check-not=efd --implicit-check-not=evstdd --implicit-check-not=evldd
; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z425Bn3 -verify-machineinstrs < %s | FileCheck %s --check-prefix=EFS --implicit-check-not=lfs --implicit-check-not=stfs --implicit-check-not=efd --implicit-check-not=evstdd --implicit-check-not=evldd
; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z0 -verify-machineinstrs < %s | FileCheck %s --check-prefix=SOFT --implicit-check-not=lfs --implicit-check-not=efs
; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z0h -verify-machineinstrs < %s | FileCheck %s --check-prefix=SOFT --implicit-check-not=lfs --implicit-check-not=efs
; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z1 -verify-machineinstrs < %s | FileCheck %s --check-prefix=SOFT --implicit-check-not=lfs --implicit-check-not=efs
; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z210n3 -verify-machineinstrs < %s | FileCheck %s --check-prefix=SOFT --implicit-check-not=lfs --implicit-check-not=efs

; EFS-LABEL: fmul_add:
; EFS: efsmul
; EFS: efsadd
; SOFT-LABEL: fmul_add:
; SOFT: __mulsf3
; SOFT: __addsf3
define float @fmul_add(float %a, float %b) {
  %m = fmul float %a, %b
  %r = fadd float %m, %a
  ret float %r
}

; EFS-LABEL: dmul_add:
; EFS: __muldf3
; EFS: __adddf3
; SOFT-LABEL: dmul_add:
; SOFT: __muldf3
define double @dmul_add(double %a, double %b) {
  %m = fmul double %a, %b
  %r = fadd double %m, %a
  ret double %r
}

; EFS-LABEL: conv:
; EFS: efscfsi
; SOFT-LABEL: conv:
; SOFT: __floatsisf
define float @conv(i32 %i) {
  %f = sitofp i32 %i to float
  ret float %f
}
