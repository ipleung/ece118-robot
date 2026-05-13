#ifndef Drive_H
#define Drive_H

#include "ES_Configure.h"

#define DRIVE_MAX_SPEED 1000

/*
 Call once at startup. Configures the 4 PWM channels and 8 direction
 */
uint8_t Drive_Init(void);

/*
  Stop all 4 motors immediately.
*/
void Drive_Stop(void);

/*
  Drive forward at the given speed (0 to DRIVE_MAX_SPEED).
  All four wheels spin forward at the same speed.
 */
void Drive_Forward(uint16_t speed);

/*
  Drive backward at the given speed (0 to DRIVE_MAX_SPEED).
  All four wheels spin in reverse.
 */
void Drive_Backward(uint16_t speed);

/*
  Strafe left at the given speed (0 to DRIVE_MAX_SPEED).
  FL & BR reverse, FR & BL forward.
 */
void Drive_Left(uint16_t speed);

/*
  Strafe right at the given speed (0 to DRIVE_MAX_SPEED).
  FL & BR forward, FR & BL reverse.
 */
void Drive_Right(uint16_t speed);

#endif 