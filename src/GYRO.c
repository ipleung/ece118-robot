/*
 * Tape-sensor and drive test harness.
 *
 * Prints TAPE_DETECTED / TAPE_LOST only (see GYRO_TapeService.c).
 * UART keys (115200):
 *   f  all mecanum wheels forward
 *   1  front-left  full speed
 *   2  front-right full speed
 *   3  back-left   full speed
 *   4  back-right  full speed
 *   0  stop all motors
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

    printf("\r\n=== Tape + drive test harness ===\r\n");
    printf("  f     all wheels forward\r\n");
    printf("  1-4   single wheel full speed (FL, FR, BL, BR)\r\n");
    printf("  0     stop all motors\r\n\r\n");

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
