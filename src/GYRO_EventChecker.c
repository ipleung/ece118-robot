#include <stdint.h>
#include "BOARD.h"
#include "ES_Configure.h"
#include "ES_Framework.h"
#include "GYRO.h"
#include <AD.h>

// #define PRINT_OUTPUT
#ifdef USE_TATTLETALE
#undef PRINT_OUTPUT
#endif

//#define PRINT_DEBUG




#define buffSIZE 128
static uint16_t buff[buffSIZE * 4];
static uint16_t* buff0 = buff + 0;
static uint16_t* buff1 = buff + buffSIZE;
static uint16_t* buff2 = buff + buffSIZE * 2;
static uint16_t* buff3 = buff + buffSIZE * 3;
static uint16_t buffIDX = 0;
static uint32_t lastSampleTime = 0;

static float lerpVals[4] = {0, 0, 0, 0};
static float prevLerpVals[4] = {0, 0, 0, 0};
static float scales[4] = {1, 1, 0, 0};
static float lerpRate = 0.15;
static float minCrossingValue = 100.f; // 30 when close
static float minCrossingValueFar = 40.f; // 30 when close
static uint8_t beaconDetected = 0;




static int crossedCW = 0;
BeaconDir_t beaconLastSeen = BeaconOnRight;


uint8_t InitEventChecker() {
    AD_AddPins(AD_PORTV5 | AD_PORTV6 | AD_PORTV7 | AD_PORTV8);
    //    ES_Timer_InitTimer(ADC_TIMER, 100);

    return 0;
}

uint8_t SampleADCPins() {

    //    uint32_t sampleTime = ES_Timer_GetTime();
    //    if (sampleTime - lastSampleTime > 10000) { // equilivant to 8khz
    //        // only print 1/100 slow samples to not cause crash
    //        if (sampleTime % 100 == 67) printf("SLOW ADC SAMPLE!\n");
    //    }
    //    lastSampleTime = sampleTime;

    if (!AD_IsNewDataReady()) return 0;

    buff0[buffIDX] = AD_ReadADPin(AD_PORTV5);
    buff1[buffIDX] = AD_ReadADPin(AD_PORTV6);
    buff2[buffIDX] = AD_ReadADPin(AD_PORTV7);
    buff3[buffIDX] = AD_ReadADPin(AD_PORTV8);
    buffIDX++;

    if (buffIDX != buffSIZE) return 0;

    // buffers are full calculate magnitudes
#ifdef PRINT_OUTPUT
    printf("%c", 0x03);
#endif

    for (int sensorIDX = 0; sensorIDX < 2; sensorIDX++) {
        uint16_t* sensorBuff = buff + buffSIZE * sensorIDX;

        float A_sum = 0;
        for (int i = 0; i < buffSIZE; i++) A_sum += sensorBuff[i];
        A_sum /= buffSIZE;

        float A_sin = 0;
        float A_cos = 0;
        float sinVals[4] = {0, 1, 0, -1};
        float cosVals[4] = {1, 0, -1, 0};


        for (int i = 0; i < buffSIZE; i++) {
            float val = sensorBuff[i] - A_sum;
            A_sin += val * sinVals[i & 0x3];
            A_cos += val * cosVals[i & 0x3];
        }

        A_sin = 2.0f * A_sin / buffSIZE;
        A_cos = 2.0f * A_cos / buffSIZE;

        float A = sqrtf(A_sin * A_sin + A_cos * A_cos) * scales[sensorIDX];

        prevLerpVals[sensorIDX] = lerpVals[sensorIDX];
        lerpVals[sensorIDX] = (1 - lerpRate) * lerpVals[sensorIDX] + lerpRate * A;



#ifdef PRINT_OUTPUT
        uint8_t *floatBytes = (uint8_t *) & lerpVals[sensorIDX];

        printf("%c%c%c%c", floatBytes[0], floatBytes[1], floatBytes[2], floatBytes[3]);
#endif
    }

#ifdef PRINT_OUTPUT
    printf("%c", 0xFC);
#endif

    buffIDX = 0;

    // check if beacon is seen
    uint8_t newBeaconDetected = lerpVals[IR_Right] > minCrossingValue || lerpVals[IR_Left] > minCrossingValue;
    uint8_t prevRightLess = prevLerpVals[IR_Right] < prevLerpVals[IR_Left];
    uint8_t rightLess = lerpVals[IR_Right] < lerpVals[IR_Left];

#ifdef PRINT_DEBUG
    printf("%f, %f\n", lerpVals[IR_Right], lerpVals[IR_Left]);
    fflush(stdout);
#endif

    if (!beaconDetected && newBeaconDetected)
        PostHSM((ES_Event) {
            BEACON_DETECTED, rightLess ? BeaconOnLeft : BeaconOnRight
        });

    if (beaconDetected && !newBeaconDetected)
        PostHSM((ES_Event) {
            BEACON_LOST, beaconLastSeen
        });

    beaconDetected = newBeaconDetected;
    if (!beaconDetected) return 0;
    else beaconLastSeen = rightLess ? BeaconOnLeft : BeaconOnRight;

    // check if beacon is crossed

    if (prevRightLess != rightLess)
        PostHSM((ES_Event) {
            BEACON_CROSSED, beaconLastSeen
        });




    return 0;
}

uint8_t LowerBeaconThresh() {
    minCrossingValue /= 1.2f;
    minCrossingValueFar /= 1.2f;
}


uint8_t UpdateMinCrossingValue() {
    minCrossingValue = minCrossingValueFar;
    return 0;
}