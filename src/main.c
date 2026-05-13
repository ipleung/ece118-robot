#include <xc.h>
#include "BOARD.h"
#include "Drive.h"
#include <stdio.h>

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
        printf("Drive_Init failed!\r\n");
        while (1) ;
    }

    printf("\r\n Mecanum Drive Test\r\n");

    while (1) {
        printf("FORWARD\r\n");
        Drive_Forward(500);
        delay_ms(2000);
        Drive_Stop();
        delay_ms(1000);

        printf("BACKWARD\r\n");
        Drive_Backward(500);
        delay_ms(2000);
        Drive_Stop();
        delay_ms(1000);

        printf("LEFT\r\n");
        Drive_Left(500);
        delay_ms(2000);
        Drive_Stop();
        delay_ms(1000);

        printf("RIGHT\r\n");
        Drive_Right(500);
        delay_ms(2000);
        Drive_Stop();
        delay_ms(1000);
    }

    return 0;
}