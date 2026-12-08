/**
 * @file main.c
 * @brief Minimal freestanding entry for the MPC5744P lockstep core.
 */

volatile int app_sink;

int main(void)
{
    app_sink = 1;
    return 0;
}
