#ifndef GYRO_EVENT_CHECKER_H
#define GYRO_EVENT_CHECKER_H

#include <stdint.h>

typedef enum {
    BeaconOnLeft,
    BeaconOnRight
} BeaconDir_t;

typedef enum {
    IR_Right,
    IR_Left,
    IR_Right_10,
    IR_Left_10
} IRSensor_t;

extern BeaconDir_t beaconLastSeen;

uint8_t InitEventChecker();

uint8_t SampleADCPins();

uint8_t UpdateMinCrossingValue();

uint8_t LowerBeaconThresh();

#endif