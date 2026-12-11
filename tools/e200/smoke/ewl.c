/**
 * @file    ewl.c
 * @brief   EWL link check for one VLE hard-float e200 variant.
 * @details Inputs:  none. Outputs: text through EWL's printf.
 *          printf and sqrt come from libc99.a and libm.a through the libc.a
 *          linker script, and the console from libhosted.a.
 *          History: version control, git log -- tools/e200/smoke/ewl.c
 */
/* Verifies: SRS291 */
#include <math.h>
#include <stdio.h>

/** Operand kept volatile so sqrt is called. */
volatile double smoke_value = 2.0;

/**
 * @brief  Entry point: print a square root.
 * @return Always 0.
 */
int _start(void)
{
    (void)printf("%f\n", sqrt(smoke_value));
    return 0;
}
