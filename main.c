/* main.c - your program: setup once, then loop forever. */

#include "board.h"

static void setup(void)
{
    board_init();
    /* One-time initialisation goes here. */
}

static void loop(void)
{
    /* Code that repeats forever goes here. */
}

int main(void)
{
    setup();
    while (1) {
        loop();
    }
}