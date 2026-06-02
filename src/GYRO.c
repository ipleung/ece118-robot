/*
 * Tape-sensor + drive + shootball test harness.
 *
 * Tape transitions are printed from GYRO_TapeService.c.
 *
 * UART (115200) commands:
 *   f          all mecanum wheels forward
 *   1-4        single mecanum wheel full speed (FL, FR, BL, BR)
 *   0          stop all mecanum wheels
 *
 *   bNNNN;     set BLDC bottom pulse width (RC_PORTW08)
 *   tNNNN;     set BLDC top pulse width (RC_PORTW07)
 *   l0; / l1;  loader motor on/off (PORTW pin 3)
 *   s;         run shootball FSM once (posts SHOOT_BALL)
 */

#include <BOARD.h>
#include <stdio.h>
#include "ES_Configure.h"
#include "ES_Framework.h"
#include "GYRO_Drive.h"

void main(void)
{
    ES_Return_t ErrorType;

    BOARD_Init();

    if (!Drive_Init()) {
        printf("Drive_Init failed\r\n");
        for (;;)
            ;
    }

    printf("\r\n=== Tape + shootball + drive test harness ===\r\n");
    printf("  f     all wheels forward\r\n");
    printf("  1-4   single wheel full speed (FL, FR, BL, BR)\r\n");
    printf("  0     stop all mecanum wheels\r\n");
    printf("  bNNNN; set BLDC bottom pulse (RC_PORTW08)\r\n");
    printf("  tNNNN; set BLDC top pulse    (RC_PORTW07)\r\n");
    printf("  l0; / l1; loader motor PORTW pin3\r\n");
    printf("  s;    run shootball FSM\r\n\r\n");

    ErrorType = ES_Initialize();
    if (ErrorType == Success) {
        ErrorType = ES_Run();
    }

    switch (ErrorType) {
    case FailedPointer:
        printf("Failed on NULL pointer\r\n");
        break;
    case FailedInit:
        printf("Failed initialization\r\n");
        break;
    default:
        printf("Framework error: %d\r\n", ErrorType);
        break;
    }
    for (;;)
        ;
}
