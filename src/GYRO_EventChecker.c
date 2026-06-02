#include <stdint.h>
#include "BOARD.h"
#include "ES_Configure.h"
#include "ES_Framework.h"
#include "GYRO.h"
#include "GYRO_Drive.h"
#include "GYRO_ShootBall.h"
#include "RC_Servo.h"
#include "IO_Ports.h"
#include "serial.h"
#include <AD.h>

//#define PRINT_OUTPUT
#ifdef USE_TATTLETALE
#undef PRINT_OUTPUT
#endif

// #define PRINT_DEBUG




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
static float lerpRate = 0.1;
static float minCrossingValue = 10.f; // 30 when close
static float minCrossingValueFar = 3.f; // 30 when close
static uint8_t beaconDetected = 0;




static int crossedCW = 0;
static BeaconDir_t beaconLastSeen = BeaconOnRight;


//#define AD_PORTV3 (1<<2)
//#define AD_PORTV4 (1<<3)
//#define AD_PORTV5 (1<<4)
//#define AD_PORTV6 (1<<5)

uint8_t InitEventChecker(void) {
    return 0;
}

uint8_t CheckDriveKeys(void) {
    /* Parse semicolon-terminated commands over UART:
     *   bNNNN;  set BLDC bottom pulse (RC_PORTW08)
     *   tNNNN;  set BLDC top pulse    (RC_PORTW07)
     *   l0; / l1; loader on/off (PORTW pin3)
     * Single-char commands:
     *   f/1/2/3/4/0: mecanum drive tests
     *   s/S: run shootball FSM once (posts SHOOT_BALL)
     *   x/X: stop BLDCs (set to 1000uSec) and turn loader off
     */

    static char parseMode = 0; /* 'b', 't', or 'l' */
    static uint32_t accum = 0;
    static uint8_t sawDigit = 0;

    while (!IsReceiveEmpty()) {
        char key = (char) GetChar();

        /* cancel any in-progress numeric parse */
        if (key == 's' || key == 'S') {
            (void)PostShootBall((ES_Event){SHOOT_BALL, 0});
            parseMode = 0;
            accum = 0;
            sawDigit = 0;
            return TRUE;
        }
        if (key == 'x' || key == 'X') {
            /* "off" value matches ShootBall.c INIT_SPEED */
            (void)RC_SetPulseTime(RC_PORTW08, 1000);
            (void)RC_SetPulseTime(RC_PORTW07, 1000);
            IO_PortsSetPortOutputs(PORTW, PIN3);
            IO_PortsClearPortBits(PORTW, PIN3);
            parseMode = 0;
            accum = 0;
            sawDigit = 0;
            return TRUE;
        }

        /* mecanum drive single-char commands */
        if (parseMode == 0) {
            switch (key) {
                case 'f':
                case 'F':
                    Drive_SetMecanum(-DRIVE_MAX_SPEED, 0, 0);
                    return TRUE;
                case '1':
                    Drive_SetWheel(1, DRIVE_MAX_SPEED);
                    return TRUE;
                case '2':
                    Drive_SetWheel(2, DRIVE_MAX_SPEED);
                    return TRUE;
                case '3':
                    Drive_SetWheel(3, DRIVE_MAX_SPEED);
                    return TRUE;
                case '4':
                    Drive_SetWheel(4, DRIVE_MAX_SPEED);
                    return TRUE;
                case '0':
                    Drive_Stop();
                    return TRUE;
                default:
                    break;
            }
        }

        /* start numeric parsing */
        if (key == 'b' || key == 'B') {
            parseMode = 'b';
            accum = 0;
            sawDigit = 0;
            continue;
        }
        if (key == 't' || key == 'T') {
            parseMode = 't';
            accum = 0;
            sawDigit = 0;
            continue;
        }
        if (key == 'l' || key == 'L') {
            parseMode = 'l';
            accum = 0;
            sawDigit = 0;
            continue;
        }

        if (parseMode == 0) {
            /* unrecognized char when not parsing */
            continue;
        }

        if (key == ';') {
            if (!sawDigit) {
                parseMode = 0;
                accum = 0;
                sawDigit = 0;
                continue;
            }

            /* clamp to RC_SetPulseTime() supported range */
            if (accum > 2000) accum = 2000;

            if (parseMode == 'b') {
                (void)RC_SetPulseTime(RC_PORTW08, (unsigned short int)accum);
            } else if (parseMode == 't') {
                (void)RC_SetPulseTime(RC_PORTW07, (unsigned short int)accum);
            } else if (parseMode == 'l') {
                IO_PortsSetPortOutputs(PORTW, PIN3);
                if (accum) {
                    IO_PortsSetPortBits(PORTW, PIN3);
                } else {
                    IO_PortsClearPortBits(PORTW, PIN3);
                }
            }

            parseMode = 0;
            accum = 0;
            sawDigit = 0;
            return TRUE;
        }

        /* digits */
        if (key >= '0' && key <= '9') {
            sawDigit = 1;
            accum = accum * 10 + (uint32_t)(key - '0');
            continue;
        }

        /* ignore other chars while parsing (but reset to be forgiving) */
        parseMode = 0;
        accum = 0;
        sawDigit = 0;
    }

    return FALSE;
}

uint8_t SampleADCPins() {

    //    uint32_t sampleTime = ES_Timer_GetTime();
    //    if (sampleTime - lastSampleTime > 10000) { // equilivant to 8khz
    //        // only print 1/100 slow samples to not cause crash
    //        if (sampleTime % 100 == 67) printf("SLOW ADC SAMPLE!\n");
    //    }
    //    lastSampleTime = sampleTime;

    if (!AD_IsNewDataReady()) return 0;

    buff0[buffIDX] = AD_ReadADPin(AD_PORTV6);
    buff1[buffIDX] = AD_ReadADPin(AD_PORTV8);
    buff2[buffIDX] = AD_ReadADPin(AD_PORTV5);
    buff3[buffIDX] = AD_ReadADPin(AD_PORTV7);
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

uint8_t UpdateMinCrossingValue() {
    minCrossingValue = minCrossingValueFar;
    return 0;
}
