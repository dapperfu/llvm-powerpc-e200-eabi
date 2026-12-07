/**
 * @file app.c
 * @brief Entries for the three cores. Each link keeps only its own main.
 */

#include "shared.h"

extern float core_add(float left, float right);
extern int core0_hook(void);
extern int core1_hook(void);
extern int core2_hook(void);

int core_mark = 1;
volatile int core_log[4] = {1, 2, 3, 4};
volatile float core_sink;
int core_gap;

static void keep_add(void)
{
    core_sink = core_add(1.0f, 2.0f);
    core_log[0] = core_mark;
}

/**
 * @brief Entry for core 0.
 * @return 0.
 */
int main0(void)
{
    volatile unsigned *shared;

    keep_add();
    core_log[1] = core0_hook();
    core_log[2] = core_gap;
    shared = (volatile unsigned *)SHARED_BASE;
    *shared = 1u;
    return 0;
}

/**
 * @brief Entry for core 1.
 * @return 0.
 */
int main1(void)
{
    volatile unsigned *shared;

    keep_add();
    core_log[1] = core1_hook();
    core_log[2] = core_gap;
    shared = (volatile unsigned *)SHARED_BASE;
    *shared = 2u;
    return 0;
}

/**
 * @brief Entry for core 2.
 * @return 0.
 */
int main2(void)
{
    volatile unsigned *shared;

    keep_add();
    core_log[1] = core2_hook();
    core_log[2] = core_gap;
    shared = (volatile unsigned *)SHARED_BASE;
    *shared = 3u;
    return 0;
}
