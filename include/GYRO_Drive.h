#ifndef GYRO_Drive_H
#define GYRO_Drive_H

#include "ES_Configure.h"
#include <stdint.h>
#include <xc.h>

#define DRIVE_MAX_SPEED 1000

uint8_t Drive_Init(void);

/* Stop all 4 motors. */
void Drive_Stop(void);

/* All 4 wheels spin forward. */
void Drive_Forward(uint16_t speed);

/* All 4 wheels spin reverse. */
void Drive_Backward(uint16_t speed);

/* Strafe left (slide sideways without rotating). */
void Drive_Left(uint16_t speed);

/* Strafe right (slide sideways without rotating). */
void Drive_Right(uint16_t speed);

void Drive_SetMecanum(int16_t y, int16_t x, int16_t spin);

/* wheelNum 1=FL, 2=FR, 3=BL, 4=BR; other wheels stopped */
void Drive_SetWheel(uint8_t wheelNum, int16_t speed);

#endif