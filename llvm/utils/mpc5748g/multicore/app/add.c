/**
 * @file add.c
 * @brief Single-precision add compiled once per core.
 */

/**
 * @brief Add two single-precision values.
 * @param left First addend.
 * @param right Second addend.
 * @return The sum.
 */
float core_add(float left, float right)
{
    return left + right;
}
