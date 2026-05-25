/*
 * File: main.c
 */

#include <xc.h>
#include <stdio.h>
#include "BOARD.h"
#include "ES_Configure.h"
#include "ES_Framework.h"
#include "Drive.h"

int main(void)
{
    BOARD_Init();

    printf("\r\n\r\n=== Sluggers Droid ===\r\n");

    if (!Drive_Init()) {
        printf("FATAL: Drive_Init failed\r\n");
        while (1) ;
    }
    Drive_Stop();
    printf("Drive: OK\r\n");

    if (ES_Initialize() != Success) {
        printf("FATAL: ES_Initialize failed\r\n");
        while (1) ;
    }
    printf("Framework: OK. Running...\r\n");

    ES_Run();   /* never returns */
    return 0;
}