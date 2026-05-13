#include <xc.h>
#include "BOARD.h"
#include "pwm.h"
#include "IO_Ports.h"
#include "Drive.h"


// PWM pins 
#define PWM_FL  PWM_PORTY12
#define PWM_FR  PWM_PORTY10
#define PWM_BL  PWM_PORTY04
#define PWM_BR  PWM_PORTX11

// Direction pins all digital on PORTX 
#define FL_IN1_TRIS   PORTX03_TRIS
#define FL_IN1_LAT    PORTX03_LAT
#define FL_IN2_TRIS   PORTX04_TRIS
#define FL_IN2_LAT    PORTX04_LAT

#define FR_IN1_TRIS   PORTX05_TRIS
#define FR_IN1_LAT    PORTX05_LAT
#define FR_IN2_TRIS   PORTX06_TRIS
#define FR_IN2_LAT    PORTX06_LAT

#define BL_IN1_TRIS   PORTX07_TRIS
#define BL_IN1_LAT    PORTX07_LAT
#define BL_IN2_TRIS   PORTX08_TRIS
#define BL_IN2_LAT    PORTX08_LAT

#define BR_IN1_TRIS   PORTX09_TRIS
#define BR_IN1_LAT    PORTX09_LAT
#define BR_IN2_TRIS   PORTX10_TRIS
#define BR_IN2_LAT    PORTX10_LAT


typedef enum {
    MOTOR_FL = 0,
    MOTOR_FR = 1,
    MOTOR_BL = 2,
    MOTOR_BR = 3
} Motor_t;


static void SetMotor(Motor_t which, int16_t signed_speed)
{
    uint16_t mag;
    uint8_t  forward;

    if (signed_speed > 0) {
        forward = 1;
        mag = (uint16_t)signed_speed;
    } else if (signed_speed < 0) {
        forward = 0;
        mag = (uint16_t)(-signed_speed);
    } else {
        forward = 0;
        mag = 0;
    }

    if (mag > DRIVE_MAX_SPEED) mag = DRIVE_MAX_SPEED;

    switch (which) {
        case MOTOR_FL:
            FL_IN1_LAT = (signed_speed != 0) ?  forward : 0;
            FL_IN2_LAT = (signed_speed != 0) ? !forward : 0;
            PWM_SetDutyCycle(PWM_FL, mag);
            break;
        case MOTOR_FR:
            FR_IN1_LAT = (signed_speed != 0) ?  forward : 0;
            FR_IN2_LAT = (signed_speed != 0) ? !forward : 0;
            PWM_SetDutyCycle(PWM_FR, mag);
            break;
        case MOTOR_BL:
            BL_IN1_LAT = (signed_speed != 0) ?  forward : 0;
            BL_IN2_LAT = (signed_speed != 0) ? !forward : 0;
            PWM_SetDutyCycle(PWM_BL, mag);
            break;
        case MOTOR_BR:
            BR_IN1_LAT = (signed_speed != 0) ?  forward : 0;
            BR_IN2_LAT = (signed_speed != 0) ? !forward : 0;
            PWM_SetDutyCycle(PWM_BR, mag);
            break;
    }
}

uint8_t Drive_Init(void)
{
    // All direction pins as outputs 
    FL_IN1_TRIS = 0;  FL_IN2_TRIS = 0;
    FR_IN1_TRIS = 0;  FR_IN2_TRIS = 0;
    BL_IN1_TRIS = 0;  BL_IN2_TRIS = 0;
    BR_IN1_TRIS = 0;  BR_IN2_TRIS = 0;

    // Drive them low so motors are off at startup
    FL_IN1_LAT = 0;  FL_IN2_LAT = 0;
    FR_IN1_LAT = 0;  FR_IN2_LAT = 0;
    BL_IN1_LAT = 0;  BL_IN2_LAT = 0;
    BR_IN1_LAT = 0;  BR_IN2_LAT = 0;

    // PWM init - returns SUCCESS or ERROR (defined in BOARD.h) 
    if (PWM_Init() != SUCCESS) return 0;
    if (PWM_AddPins(PWM_FL | PWM_FR | PWM_BL | PWM_BR) != SUCCESS) return 0;
    PWM_SetFrequency(PWM_5KHZ);  

    PWM_SetDutyCycle(PWM_FL, 0);
    PWM_SetDutyCycle(PWM_FR, 0);
    PWM_SetDutyCycle(PWM_BL, 0);
    PWM_SetDutyCycle(PWM_BR, 0);

    return 1;
}

void Drive_Stop(void)
{
    SetMotor(MOTOR_FL, 0);
    SetMotor(MOTOR_FR, 0);
    SetMotor(MOTOR_BL, 0);
    SetMotor(MOTOR_BR, 0);
}

// Forward
void Drive_Forward(uint16_t speed)
{
    SetMotor(MOTOR_FL,  (int16_t)speed);
    SetMotor(MOTOR_FR,  (int16_t)speed);
    SetMotor(MOTOR_BL,  (int16_t)speed);
    SetMotor(MOTOR_BR,  (int16_t)speed);
}

// Backward
void Drive_Backward(uint16_t speed)
{
    SetMotor(MOTOR_FL, -(int16_t)speed);
    SetMotor(MOTOR_FR, -(int16_t)speed);
    SetMotor(MOTOR_BL, -(int16_t)speed);
    SetMotor(MOTOR_BR, -(int16_t)speed);
}

// Strafe left
void Drive_Left(uint16_t speed)
{
    SetMotor(MOTOR_FL, -(int16_t)speed);
    SetMotor(MOTOR_FR,  (int16_t)speed);
    SetMotor(MOTOR_BL,  (int16_t)speed);
    SetMotor(MOTOR_BR, -(int16_t)speed);
}

// Strafe right
void Drive_Right(uint16_t speed)
{
    SetMotor(MOTOR_FL,  (int16_t)speed);
    SetMotor(MOTOR_FR, -(int16_t)speed);
    SetMotor(MOTOR_BL, -(int16_t)speed);
    SetMotor(MOTOR_BR,  (int16_t)speed);
}