#include "BOARD.h"
#include <ES_Configure.h>
#include "ES_Framework.h"
#include "IO_Ports.h"
#include <GYRO.h>
#include <stdio.h>
#include <math.h>
#include <AD.h>

#define PRINT_OUTPUT

static uint8_t MyPriority;

uint8_t InitGyrosEyes(uint8_t Priority) {
    ES_Event ThisEvent;

    MyPriority = Priority;

    ES_Timer_InitTimer(GYROS_EYES_TIMER, 1);
    ThisEvent.EventType = ES_INIT;
    
    if (ERROR == AD_AddPins(AD_PORTV3 | AD_PORTV4 | AD_PORTV5 | AD_PORTV6)) {
        printf("Failed to allocate AD pins for Gyro's Eyes\n");
    }

    return ES_PostToService(MyPriority, ThisEvent);
}

uint8_t PostGyrosEyes(ES_Event ThisEvent) {
    return ES_PostToService(MyPriority, ThisEvent);
}

ES_Event RunGyrosEyes(ES_Event ThisEvent) {
    ES_Event ReturnEvent;
    ReturnEvent.EventType = ES_NO_EVENT; // no event 

    switch (ThisEvent.EventType) {
        
        case ES_TIMEOUT:
            // Timer expires 
            if (ThisEvent.EventParam == GYROS_EYES_TIMER) {
                ES_Timer_InitTimer(GYROS_EYES_TIMER, EYE_SAMPLE_US);
                SampleADCPins();
            }
            break;
        default:
            break;
    }

    return ReturnEvent;
}

#define buffSIZE 128
static uint16_t buff[buffSIZE * 4];
static uint16_t* buff0 = buff + 0;
static uint16_t* buff1 = buff + buffSIZE;
static uint16_t* buff2 = buff + buffSIZE * 2;
static uint16_t* buff3 = buff + buffSIZE * 3;
static uint16_t buffIDX = 0;
static float eyeVals[4];
static uint32_t lastSampleTime = 0;

#define AD_PORTV3 (1<<0)
#define AD_PORTV4 (1<<1)
#define AD_PORTV5 (1<<2)
#define AD_PORTV6 (1<<3)
//
//uint8_t SampleADCPins() {
//    uint32_t sampleTime = ES_Timer_GetTime();
//    if (sampleTime - lastSampleTime > 10000) { // equilivant to 8khz
//        // only print 1/100 slow samples to not cause crash
//        if (sampleTime % 100 == 67) printf("SLOW ADC SAMPLE!\n");
//    } 
//    lastSampleTime = sampleTime;
//    
//    if (!AD_IsNewDataReady()) return;
//
//    buff0[buffIDX] = AD_ReadADPin(AD_PORTV3);
//    buff1[buffIDX] = AD_ReadADPin(AD_PORTV4);
//    buff2[buffIDX] = AD_ReadADPin(AD_PORTV5);
//    buff3[buffIDX] = AD_ReadADPin(AD_PORTV6);
//    buffIDX++;
//
//    if (buffIDX != buffSIZE) return;
//
//    // buffers are full calculate magnitudes
//#ifdef PRINT_OUTPUT
//    printf("%c", 0x03);
//#endif
//    
//    for (int sensorIDX = 0; sensorIDX < 2; sensorIDX++) {
//        uint16_t* sensorBuff = buff + buffSIZE * sensorIDX;
//
//        float A_sum = 0;
//        for (int i = 0; i < buffSIZE; i++) A_sum += sensorBuff[i];
//        A_sum /= buffSIZE;
//
//        float A_sin = 0;
//        float A_cos = 0;
//        float sinVals[4] = {0, 1, 0, -1};
//        float cosVals[4] = {1, 0, -1, 0};
//
//
//        for (int i = 0; i < buffSIZE; i++) {
//            float val = sensorBuff[i] - A_sum;
//            A_sin += val * sinVals[i & 0x3];
//            A_cos += val * cosVals[i & 0x3];
//        }
//
//        A_sin = 2.0f * A_sin / buffSIZE;
//        A_cos = 2.0f * A_cos / buffSIZE;
//
//        float A = sqrtf(A_sin * A_sin + A_cos * A_cos);
//
//        uint8_t *floatBytes = (uint8_t *) & A;
//        
//        eyeVals[sensorIDX] = A;
//        
//#ifdef PRINT_OUTPUT
//        printf("%c%c%c%c", floatBytes[0], floatBytes[1], floatBytes[2], floatBytes[3]);
//#endif
//    }
//
//#ifdef PRINT_OUTPUT
//    printf("%c", 0xFC);
//#endif
//    
//    buffIDX = 0;
//
//    return 0;
//}