#include <ES_Configure.h>
#include <stdint.h>

#include "BOARD.h"
#include "ES_Framework.h"
#include "GYRO.h"
#include <stdio.h>
#include <IO_Ports.h>

#define SENSOR_SAMPLE_PERIOD 20

// Tape Sensors
#define NUMBER_OF_TAPESENSORS 8
#define TAPE_HIGH 1
#define TAPE_LOW 0
#define TAPE_PORT PORTX

static uint8_t tapeStateBits[NUMBER_OF_TAPESENSORS];


//#define DEBUG_TAPE_SENSORS

// Bump Sensors
#define NUMBER_OF_BUMPSENSORS 4
#define BUMP_DEBOUNCE_COUNT 5
#define BUMP_HIGH 1
#define BUMP_LOW  0
#define BUMP_PORT PORTW

static uint8_t bumpStateBits[NUMBER_OF_BUMPSENSORS];
static uint8_t candidateBits[NUMBER_OF_BUMPSENSORS];
static uint8_t debounceCount[NUMBER_OF_BUMPSENSORS];

//#define DEBUG_BUMP_SENSORS

static uint8_t MyPriority;


uint8_t InitTapeService(uint8_t Priority) {

    MyPriority = Priority;

    // Tape sensors
    IO_PortsSetPortInputs(TAPE_PORT, TapeSensorPinBitmask);
    uint16_t sensorBits = IO_PortsReadPort(TAPE_PORT) & TapeSensorPinBitmask;
    for (uint8_t i = 0; i < NUMBER_OF_TAPESENSORS; i++) tapeStateBits[i] = sensorBits & TapeSensorPins[i] ? 1 : 0;


    // Bump sensors
    IO_PortsSetPortInputs(BUMP_PORT, BumpSensorPinBitmask);
    sensorBits = IO_PortsReadPort(BUMP_PORT) & BumpSensorPinBitmask;
    for (uint8_t i = 0; i < NUMBER_OF_BUMPSENSORS; i++) {
        uint8_t bit = sensorBits & BumpSensorPins[i] ? 1 : 0;
        bumpStateBits[i] = bit;
        candidateBits[i] = bit;
        debounceCount[i] = BUMP_DEBOUNCE_COUNT;
    }

    ES_Timer_InitTimer(TAPE_SAMPLE_TIMER, SENSOR_SAMPLE_PERIOD);
    return ES_PostToService(MyPriority, EVENT_INIT);
}

uint8_t PostTapeService(ES_Event ThisEvent) {
    return ES_PostToService(MyPriority, ThisEvent);
}

ES_Event RunTapeService(ES_Event ThisEvent) {
    if (ThisEvent.EventType != ES_TIMEOUT || ThisEvent.EventParam != TAPE_SAMPLE_TIMER)
        return EVENT_NO_EVENT;

    ES_Timer_InitTimer(TAPE_SAMPLE_TIMER, SENSOR_SAMPLE_PERIOD);
    SampleTapeSensors();

    return EVENT_NO_EVENT;
}

uint8_t TapeService_IsOnTape(TapeSensor_t tapeSensor) {
    return tapeStateBits[tapeSensor] == TAPE_HIGH;
}

void SampleTapeSensors(void) {
    uint16_t sensorBits = IO_PortsReadPort(TAPE_PORT) & TapeSensorPinBitmask;
    for (uint16_t i = 0; i < NUMBER_OF_TAPESENSORS; i++) {
        uint8_t newBit = sensorBits & TapeSensorPins[i] ? 1 : 0;

#ifdef DEBUG_TAPE_SENSORS
        printf("%d ", newBit);
#endif

        if (newBit != tapeStateBits[i]) {
            static const char *const TapeNames[] = {
                "TAPE_BL", "TAPE_B", "TAPE_BR", "TAPE_R",
                "TAPE_FR", "TAPE_F", "TAPE_FL", "TAPE_L"
            };
            printf("%s %s\r\n",
                   newBit == TAPE_HIGH ? "TAPE_DETECTED" : "TAPE_LOST",
                   TapeNames[i]);
            fflush(stdout);
        }
        tapeStateBits[i] = newBit;
    }

#ifdef DEBUG_TAPE_SENSORS
    printf("\n");
    fflush(stdout);
#endif
}

//////////////////
// Bump Sensors //
//////////////////


uint8_t BumpService_IsPressed(BumpSensor_t bumpSensor) {
    return bumpStateBits[bumpSensor] == BUMP_HIGH;
}

void SampleBumpSensors(void) {
    uint16_t sensorBits = IO_PortsReadPort(BUMP_PORT) & BumpSensorPinBitmask;
    for (uint16_t i = 0; i < NUMBER_OF_BUMPSENSORS; i++) {
        uint8_t newBit = sensorBits & BumpSensorPins[i] ? 1 : 0;


#ifdef DEBUG_BUMP_SENSORS
        printf("%d ", newBit);
#endif


        if (newBit == candidateBits[i]) {
            if (debounceCount[i] < BUMP_DEBOUNCE_COUNT) debounceCount[i]++;
        } else {
            candidateBits[i] = newBit;
            debounceCount[i] = 1;
        }
        if (debounceCount[i] >= BUMP_DEBOUNCE_COUNT && candidateBits[i] != bumpStateBits[i]) {
            bumpStateBits[i] = candidateBits[i];

            PostHSM((ES_Event) {
                candidateBits[i] == BUMP_HIGH ? BUMP_PRESSED : BUMP_LOST, i
            });
        }
    }


#ifdef DEBUG_BUMP_SENSORS
    printf("\n");
    fflush(stdout);
#endif
}