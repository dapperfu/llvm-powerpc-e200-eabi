/**
 * @file    freestanding.c
 * @brief   Freestanding link check for one e200 builtins archive.
 * @details Inputs:  none. Outputs: none; the program is only linked.
 *          Dividing two long long values needs __divdi3 from
 *          libclang_rt.builtins.a, so the link fails without it.
 *          History: version control, git log -- tools/e200/smoke/freestanding.c
 */
/* Verifies: SRS291 */

/** Operands kept volatile so the division is not folded. */
volatile long long smoke_numerator = 1234567890123LL;
volatile long long smoke_denominator = 97LL;
volatile long long smoke_quotient;

/**
 * @brief  Entry point: divide two long long values.
 * @return Always 0.
 */
int _start(void)
{
    smoke_quotient = smoke_numerator / smoke_denominator;
    return 0;
}
