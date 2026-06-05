#include <xc.h>
#include "BOARD.h"
#include "IO_Ports.h"
#include <stdio.h>
#include "BOARD.h"
#include "ES_Configure.h"
#include "ES_Framework.h"
#include "GYRO.h"


int main(void) {
    BOARD_Init();


    printf("\r\n\r\n=== GYRO ZEPPELI ===\r\n");

    if (!Drive_Init()) {
        printf("FATAL: Drive_Init failed\r\n");
        while (1);
    }



    printf("Drive: OK\r\n");

    if (ES_Initialize() != Success) {
        printf("FATAL: ES_Initialize failed\r\n");
        while (1);
    }
    printf("Framework: OK. Running...\r\n");

#ifdef TEST_DRIVING
//    TestDriving();
//    printf("DONE");
//    return 0;
    
    (void)RC_Init();
    (void)RC_AddPins(RC_PORTV03 | RC_PORTV04);
    (void)RC_SetPulseTime(RC_PORTV03, 1000);
    (void)RC_SetPulseTime(RC_PORTV04, 1000);
    for (unsigned int start = _CP0_GET_COUNT(); _CP0_GET_COUNT() - start < 160000000;);
    (void)RC_SetPulseTime(RC_PORTV03, 1250);
    (void)RC_SetPulseTime(RC_PORTV04, 1250);
while(1);    


    
#endif



    ES_Run(); /* never returns */
   

    printf("DONE");
    return 0;

}

