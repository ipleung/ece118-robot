/*
 * File: FollowAvoidObjectSubHSM.c
 *
 * Stub. Fill in when adding obstacle avoidance to line follow.
 */

#include <stdint.h>

#include "BOARD.h"
#include "ES_Configure.h"
#include "ES_Framework.h"
#include "GYRO.h"
#include "GYRO_HSM.h"
#include "RC_Servo.h"

typedef enum {
    InitPSubState,
    ArmMotor,
    DriveMotor,
    StopMotor,
} SHSM_State_t;

static const char* StateNames[] = {
    "InitPSubState",  //
    "ArmMotor",       //
    "DriveMotor",     //
    "StopMotor"       //
};

static SHSM_State_t CurrentState = InitPSubState;

ES_Event RunShootingTestSubHSM(ES_Event ThisEvent) {
    uint8_t makeTransition = FALSE;
    SHSM_State_t nextState;

    ES_Tattle();

    switch (CurrentState) {
        case InitPSubState:
            if (ThisEvent.EventType == ES_EXIT) break;
            (void)RC_Init();
            (void)RC_AddPins(RC_PORTW07 | RC_PORTW08);
            TRANSITION_TO(ArmMotor, ES_NO_EVENT);
            break;

        case ArmMotor:
            switch (ThisEvent.EventType) {
                case ES_ENTRY:
                    RC_SetPulseTime(RC_PORTW07, MINPULSE);
                    RC_SetPulseTime(RC_PORTW08, MINPULSE);
                    ES_Timer_InitTimer(MAIN_TIMER, 50000);
                    break;
                case ES_TIMEOUT:
                    if (ThisEvent.EventParam == MAIN_TIMER) {
                        TRANSITION_TO(DriveMotor, ES_NO_EVENT);
                    }
                    break;
                case ES_EXIT:
                    ThisEvent.EventType = ES_NO_EVENT;
                    break;
            }
            break;
        case DriveMotor:
            switch (ThisEvent.EventType) {
                case ES_ENTRY:
                    RC_SetPulseTime(RC_PORTW07, 1250);
                    RC_SetPulseTime(RC_PORTW08, 1250);
                    ES_Timer_InitTimer(MAIN_TIMER, 5000000 * 5);
                    ThisEvent.EventType = ES_NO_EVENT;
                    break;
                case ES_TIMEOUT:
                    if (ThisEvent.EventParam == MAIN_TIMER) {
                        TRANSITION_TO(StopMotor, ES_NO_EVENT);
                    }
                    break;
                case ES_EXIT:
                    ThisEvent.EventType = ES_NO_EVENT;
                    break;
            }
            break;
        case StopMotor:
            switch (ThisEvent.EventType) {
                case ES_ENTRY:
                    RC_SetPulseTime(RC_PORTW07, 1000);
                    RC_SetPulseTime(RC_PORTW08, 1000);
                    break;
                case ES_EXIT:
                    ThisEvent.EventType = ES_NO_EVENT;
                    break;
            }
            break;

        default:
            break;
    }

    if (makeTransition == TRUE) {
        RunShootingTestSubHSM(EXIT_EVENT);
        CurrentState = nextState;
        RunShootingTestSubHSM(ENTRY_EVENT);
    }

    ES_Tail();
    return ThisEvent;
}