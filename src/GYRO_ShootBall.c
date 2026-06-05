#include "BOARD.h"
#include "ES_Configure.h"
#include "ES_Framework.h"
#include "GYRO_ShootBall.h"
#include "GYRO_HSM.h"
#include "IO_Ports.h"
#include "RC_Servo.h"

#define BLDC_TOP RC_PORTV03
#define BLDC_BOTTOM RC_PORTV04

#define INIT_SPEED 1000
#define SHOOT_SPEED 1250

#define INIT_LOADER IO_PortsSetPortOutputs(PORTW, PIN3)
#define DRIVE_LOADER IO_PortsSetPortBits(PORTW, PIN3)
#define STOP_LOADER IO_PortsClearPortBits(PORTW, PIN3)

typedef enum {
    InitPState,
    Idle,
    Shooting,
} ShootBallState_t;

static const char* StateNames[] = {
    "InitPState",
    "Idle",
    "Shooting",
};

static ShootBallState_t CurrentState = InitPState;
static uint8_t MyPriority;

uint8_t InitShootBall(uint8_t Priority) {
    MyPriority = Priority;
    CurrentState = InitPState;
    return ES_PostToService(MyPriority, (ES_Event){ES_INIT, 0});
}

uint8_t PostShootBall(ES_Event ThisEvent) {
    return ES_PostToService(MyPriority, ThisEvent);
}

ES_Event RunShootBall(ES_Event ThisEvent) {
    uint8_t makeTransition = FALSE;
    ShootBallState_t nextState = CurrentState;

    ES_Tattle();

    switch (CurrentState) {
        case InitPState:
            if (ThisEvent.EventType == ES_INIT) {
                (void)RC_Init();
                (void)RC_AddPins(BLDC_BOTTOM | BLDC_TOP);
                (void)RC_SetPulseTime(BLDC_BOTTOM, INIT_SPEED);
                (void)RC_SetPulseTime(BLDC_TOP, INIT_SPEED);
                INIT_LOADER;
                STOP_LOADER;
                TRANSITION_TO(Idle, ES_NO_EVENT);
            }
            break;

        case Idle:
            if (ThisEvent.EventType == SHOOT_BALL) {
                TRANSITION_TO(Shooting, ES_NO_EVENT);
            }
            break;

        case Shooting:
            switch (ThisEvent.EventType) {
                case ES_ENTRY:
                    RC_SetPulseTime(BLDC_BOTTOM, SHOOT_SPEED);
                    RC_SetPulseTime(BLDC_TOP, SHOOT_SPEED);
                    ES_Timer_InitTimer(SHOOT_MAIN_TIMER, 500);
                    // we could initialize this timer at the beginning of round
                    // if the timer goes off, we just stop the robot at end of match
                    // could make a global timer for this?
                    ES_Timer_InitTimer(SHOOT_PERIOD_TIMER, 300000);
                    break;

                case ES_TIMEOUT:
                    switch (ThisEvent.EventParam) {
                        case SHOOT_MAIN_TIMER:
                            DRIVE_LOADER;
                            ES_Timer_InitTimer(SHOOT_SECOND_TIMER, 40);
                            ThisEvent.EventType = ES_NO_EVENT;
                            break;

                        case SHOOT_SECOND_TIMER:
                            STOP_LOADER;
                            ES_Timer_InitTimer(SHOOT_MAIN_TIMER, 1000);
                            ThisEvent.EventType = ES_NO_EVENT;
                            break;

                        case SHOOT_PERIOD_TIMER:
                            PostHSM((ES_Event){SHOOT_BALL_DONE, 0});
                            TRANSITION_TO(Idle, ES_NO_EVENT);
                            break;
                    }
                    break;

                case ES_EXIT:
                    RC_SetPulseTime(BLDC_BOTTOM, INIT_SPEED);
                    RC_SetPulseTime(BLDC_TOP, INIT_SPEED);
                    STOP_LOADER;
                    break;
            }
            break;
    }

    if (makeTransition == TRUE) {
        ES_Timer_StopTimer(SHOOT_MAIN_TIMER);
        ES_Timer_StopTimer(SHOOT_SECOND_TIMER);
        ES_Timer_StopTimer(SHOOT_PERIOD_TIMER);
        RunShootBall((ES_Event){ES_EXIT, 0});
        CurrentState = nextState;
        RunShootBall((ES_Event){ES_ENTRY, 0});
    }

    ES_Tail();
    return ThisEvent;
}
