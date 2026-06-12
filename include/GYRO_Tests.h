#ifndef GYRO_CONFIG_H
#define GYRO_CONFIG_H


#include <Gyro.h>
#include <stdio.h>

// #define TEST_DRIVING
#ifdef TEST_DRIVING
void TestDriving();
#endif

// Prevent the bot from moving and log sensor events
// #define TEST_SENSORS

#define FIRST_STATE AlignISZ
//#define FIRST_STATE LocateBeacon

#ifdef TEST_SENSORS
#undef FIRST_STATE
#define FIRST_STATE Done
#endif

typedef enum {
    RightWall = 0,
    LeftWall = 1
} WallSide_t;

extern WallSide_t WallSide;

#endif