; Every general-purpose register except r1, r2 and r13 is clobbered.
define i32 @none_free() nounwind {
  %v = call i32 asm sideeffect "e_li $0, 1", "=r,~{r0},~{r3},~{r4},~{r5},~{r6},~{r7},~{r8},~{r9},~{r10},~{r11},~{r12},~{r14},~{r15},~{r16},~{r17},~{r18},~{r19},~{r20},~{r21},~{r22},~{r23},~{r24},~{r25},~{r26},~{r27},~{r28},~{r29},~{r30},~{r31}"()
  ret i32 %v
}
