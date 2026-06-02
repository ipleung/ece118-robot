#include <xc.h>
#include "BOARD.h"
#include "pwm.h"
#include "IO_Ports.h"
#include "GYRO.h"

/* PWM pins - each motor on its own */
#define PWM_FL  PWM_PORTY12
#define PWM_FR  PWM_PORTY04
#define PWM_BL  PWM_PORTZ06
#define PWM_BR  PWM_PORTY10

/* Direction pins */
#define FL_IN1_TRIS   PORTZ04_TRIS
#define FL_IN1_LAT    PORTZ04_LAT
#define FL_IN2_TRIS   PORTZ03_TRIS
#define FL_IN2_LAT    PORTZ03_LAT

#define FR_IN1_TRIS   PORTY06_TRIS
#define FR_IN1_LAT    PORTY06_LAT
#define FR_IN2_TRIS   PORTY05_TRIS
#define FR_IN2_LAT    PORTY05_LAT


#define BL_IN1_TRIS   PORTZ08_TRIS
#define BL_IN1_LAT    PORTZ08_LAT
#define BL_IN2_TRIS   PORTZ07_TRIS
#define BL_IN2_LAT    PORTZ07_LAT

#define BR_IN1_TRIS   PORTY08_TRIS
#define BR_IN1_LAT    PORTY08_LAT
#define BR_IN2_TRIS   PORTY07_TRIS
#define BR_IN2_LAT    PORTY07_LAT
/*
 * Per-motor calibration factors (scale 0..1000 where 1000 = no scaling).
 * Computed as: scale = slowest_RPM / this_motor_RPM * 1000
 *
 * Measured RPMs (3.3 second test):
 *   FR = 2.30 (slowest, baseline)
 *   FL = 2.80  -> 2.30/2.80 = 821
 *   BL = 3.15  -> 2.30/3.15 = 730
 *   BR = 2.60  -> 2.30/2.60 = 885
 *
 * Re-measure if battery, surface, or motors change.
 */
#define SCALE_FL    942
#define SCALE_FR    925
#define SCALE_BL    888
#define SCALE_BR    897

typedef enum {
    MOTOR_FL = 0,
    MOTOR_FR = 1,
    MOTOR_BL = 2,
    MOTOR_BR = 3
} Motor_t;

static void SetMotor(Motor_t which, int16_t signed_speed) {
    uint16_t mag;
    uint8_t forward;
    uint16_t scale;

    if (signed_speed > 0) {
        forward = 1;
        mag = (uint16_t) signed_speed;
    } else if (signed_speed < 0) {
        forward = 0;
        mag = (uint16_t) (-signed_speed);
    } else {
        forward = 0;
        mag = 0;
    }

    if (mag > DRIVE_MAX_SPEED) mag = DRIVE_MAX_SPEED;

    /* Apply per-motor calibration scaling */
    switch (which) {
        case MOTOR_FL: scale = SCALE_FL;
            break;
        case MOTOR_FR: scale = SCALE_FR;
            break;
        case MOTOR_BL: scale = SCALE_BL;
            break;
        case MOTOR_BR: scale = SCALE_BR;
            break;
        default: scale = 1000;
            break;
    }
    mag = (uint16_t) (((uint32_t) mag * scale) / 1000);

    switch (which) {
        case MOTOR_FL:
            FL_IN1_LAT = (signed_speed != 0) ? forward : 0;
            FL_IN2_LAT = (signed_speed != 0) ? !forward : 0;
            PWM_SetDutyCycle(PWM_FL, mag);
            break;
        case MOTOR_FR:
            FR_IN1_LAT = (signed_speed != 0) ? forward : 0;
            FR_IN2_LAT = (signed_speed != 0) ? !forward : 0;
            PWM_SetDutyCycle(PWM_FR, mag);
            break;
        case MOTOR_BL:
            BL_IN1_LAT = (signed_speed != 0) ? forward : 0;
            BL_IN2_LAT = (signed_speed != 0) ? !forward : 0;
            PWM_SetDutyCycle(PWM_BL, mag);
            break;
        case MOTOR_BR:
            BR_IN1_LAT = (signed_speed != 0) ? forward : 0;
            BR_IN2_LAT = (signed_speed != 0) ? !forward : 0;
            PWM_SetDutyCycle(PWM_BR, mag);
            break;
    }
}

uint8_t Drive_Init(void) {
    /* All direction pins as outputs */
    FL_IN1_TRIS = 0;
    FL_IN2_TRIS = 0;
    FR_IN1_TRIS = 0;
    FR_IN2_TRIS = 0;
    BL_IN1_TRIS = 0;
    BL_IN2_TRIS = 0;
    BR_IN1_TRIS = 0;
    BR_IN2_TRIS = 0;

    FL_IN1_LAT = 0;
    FL_IN2_LAT = 0;
    FR_IN1_LAT = 0;
    FR_IN2_LAT = 0;
    BL_IN1_LAT = 0;
    BL_IN2_LAT = 0;
    BR_IN1_LAT = 0;
    BR_IN2_LAT = 0;

    if (PWM_Init() != SUCCESS) return 0;
    if (PWM_AddPins(PWM_FL | PWM_FR | PWM_BL | PWM_BR) != SUCCESS) return 0;
    PWM_SetFrequency(PWM_5KHZ);

    /* Start with motors OFF, not at full speed */
    PWM_SetDutyCycle(PWM_FL, 0);
    PWM_SetDutyCycle(PWM_FR, 0);
    PWM_SetDutyCycle(PWM_BL, 0);
    PWM_SetDutyCycle(PWM_BR, 0);
    return 1;
}

void Drive_Stop(void) {
    SetMotor(MOTOR_FL, 0);
    SetMotor(MOTOR_FR, 0);
    SetMotor(MOTOR_BL, 0);
    SetMotor(MOTOR_BR, 0);
}

void Drive_SetWheel(uint8_t wheelNum, int16_t speed) {
    Drive_Stop();
    switch (wheelNum) {
        case 1: SetMotor(MOTOR_FL, speed); break;
        case 2: SetMotor(MOTOR_FR, speed); break;
        case 3: SetMotor(MOTOR_BL, speed); break;
        case 4: SetMotor(MOTOR_BR, speed); break;
        default: break;
    }
}
//
//void Drive_Forward(uint16_t speed) {
//    SetMotor(MOTOR_FL,  (int16_t)speed);
//    SetMotor(MOTOR_FR,  (int16_t)speed);
//    SetMotor(MOTOR_BL,  (int16_t)speed);
//    SetMotor(MOTOR_BR,  (int16_t)speed);
//}
//
//void Drive_Backward(uint16_t speed) {
//    SetMotor(MOTOR_FL, -(int16_t)speed);
//    SetMotor(MOTOR_FR, -(int16_t)speed);
//    SetMotor(MOTOR_BL, -(int16_t)speed);
//    SetMotor(MOTOR_BR, -(int16_t)speed);
//}
//
//void Drive_Left(uint16_t speed) {
//    SetMotor(MOTOR_FL, -(int16_t)speed);
//    SetMotor(MOTOR_FR,  (int16_t)speed);
//    SetMotor(MOTOR_BL,  (int16_t)speed);
//    SetMotor(MOTOR_BR, -(int16_t)speed);
//}
//
//void Drive_Right(uint16_t speed) {
//    SetMotor(MOTOR_FL,  (int16_t)speed);
//    SetMotor(MOTOR_FR, -(int16_t)speed);
//    SetMotor(MOTOR_BL, -(int16_t)speed);
//    SetMotor(MOTOR_BR,  (int16_t)speed);
//}

void Drive_SetMecanum(int16_t y, int16_t x, int16_t spin) {
    // x = x;
    // y = -y;
    int16_t fl = y + x + spin;
    int16_t fr = y - x - spin;
    int16_t bl = y - x + spin;
    int16_t br = y + x - spin;

    int16_t maxMag = DRIVE_MAX_SPEED;
    int16_t absFL = (fl < 0) ? -fl : fl;
    int16_t absFR = (fr < 0) ? -fr : fr;
    int16_t absBL = (bl < 0) ? -bl : bl;
    int16_t absBR = (br < 0) ? -br : br;

    int16_t peak = absFL;
    if (absFR > peak) peak = absFR;
    if (absBL > peak) peak = absBL;
    if (absBR > peak) peak = absBR;

    if (peak > maxMag) {
        fl = (int16_t) (((int32_t) fl * maxMag) / peak);
        fr = (int16_t) (((int32_t) fr * maxMag) / peak);
        bl = (int16_t) (((int32_t) bl * maxMag) / peak);
        br = (int16_t) (((int32_t) br * maxMag) / peak);
    }

    SetMotor(MOTOR_FL, fl);
    SetMotor(MOTOR_FR, fr);
    SetMotor(MOTOR_BL, bl);
    SetMotor(MOTOR_BR, br);
}
