#ifndef GYRO_TAPESERVICE_H
#define GYRO_TAPESERVICE_H

#include <ES_Configure.h>
#include <stdint.h>
#include "ES_Framework.h"
#include "IO_Ports.h"
#include "GYRO.h"

typedef enum {
    TAPE_BL_PIN = PIN3,
    TAPE_B_PIN = PIN4,
    TAPE_BR_PIN = PIN5,
    TAPE_R_PIN = PIN6,
    TAPE_FR_PIN = PIN8,
    TAPE_F_PIN = PIN10,
    TAPE_FL_PIN = PIN11,
    TAPE_L_PIN = PIN12
} TapeSensorPin_t;

static const TapeSensorPin_t TapeSensorPins[] = {TAPE_BL_PIN, TAPE_B_PIN, TAPE_BR_PIN, TAPE_R_PIN, TAPE_FR_PIN, TAPE_F_PIN, TAPE_FL_PIN, TAPE_L_PIN};

static const uint16_t TapeSensorPinBitmask = TAPE_BL_PIN | TAPE_B_PIN | TAPE_BR_PIN | TAPE_R_PIN | TAPE_FR_PIN | TAPE_F_PIN | TAPE_FL_PIN | TAPE_L_PIN;

typedef enum {
    TAPE_BL = 0,
    TAPE_B = 1,
    TAPE_BR = 2,
    TAPE_R = 3,
    TAPE_FR = 4,
    TAPE_F = 5,
    TAPE_FL = 6,
    TAPE_L = 7
} TapeSensor_t;


uint8_t InitTapeService(uint8_t Priority);

uint8_t PostTapeService(ES_Event ThisEvent);

ES_Event RunTapeService(ES_Event ThisEvent);

uint8_t TapeService_IsOnTape(TapeSensor_t sensor);

void SampleTapeSensors(void);

// bump sensors

typedef enum {
    BUMP_BL_PIN = PIN5,
    BUMP_BR_PIN = PIN6,
    BUMP_FR_PIN = PIN7,
    BUMP_FL_PIN = PIN8,

} BumpSensorPin_t;

static const BumpSensorPin_t BumpSensorPins[] = {BUMP_BL_PIN, BUMP_BR_PIN, BUMP_FR_PIN, BUMP_FL_PIN};

static const uint16_t BumpSensorPinBitmask = BUMP_BL_PIN | BUMP_BR_PIN | BUMP_FR_PIN | BUMP_FL_PIN;

typedef enum {
    BUMP_BL,
    BUMP_BR,
    BUMP_FR,
    BUMP_FL,

} BumpSensor_t;

uint8_t InitBumpService(uint8_t Priority);

uint8_t PostBumpService(ES_Event ThisEvent);

ES_Event RunBumpService(ES_Event ThisEvent);

uint8_t BumpService_IsPressed(BumpSensor_t bumpSensor);

void SampleBumpSensors(void);

#endif