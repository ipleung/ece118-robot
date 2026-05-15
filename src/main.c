#include <xc.h>
#include "BOARD.h"
#include "Drive.h"
#include <stdio.h>

/*
 * Cycle test: forward -> back -> left -> right, repeat.
 * Each motion runs for 2 sec, with a 0.5 sec stop between.
 *
 * BL on PORTZ:
 *   PWM=Z06, IN1=Z03, IN2=Z04
 * BR direction on PORTZ:
 *   IN1=Z05, IN2=Z07 (PWM still on X11)
 */

static void delay_ms(uint32_t ms)
{
    uint32_t i;
    for (i = 0; i < ms * 8000; i++) {
        ;
    }
}

int main(void)
{
    BOARD_Init();

    if (!Drive_Init()) {
        printf("Drive_Init FAILED\r\n");
        while (1) ;
    }

    printf("\r\n=== Drive cycle test ===\r\n");
    while (1) {
        Drive_Right(1000);
    }

    return 0;
}