#ifndef GYRO_EYESSERVICE_H
#define GYRO_EYESSERVICE_H

#include "ES_Configure.h"
#include "IO_Ports.h"
#include "ES_Events.h"

#include "BOARD.h"
#include <ES_Configure.h>
#include "ES_Framework.h"
#include "IO_Ports.h"
#include "GYRO.h"
#include <stdio.h>
#include <math.h>

#define EYE_SAMPLE_US 120
static uint8_t MyPriority;

uint8_t InitGyrosEyes(uint8_t Priority);

uint8_t PostGyrosEyes(ES_Event ThisEvent);

ES_Event RunGyrosEyes(ES_Event ThisEvent);

//void SampleADCPins();

#endif