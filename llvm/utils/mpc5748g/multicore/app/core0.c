/**
 * @file core0.c
 * @brief Hook linked only into the core 0 image.
 */

/**
 * @brief Return the core 0 marker.
 * @return 10.
 */
int core0_hook(void)
{
    return 10;
}
