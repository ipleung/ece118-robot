#include <stdio.h>

#include "BOARD.h"
#include "ES_Configure.h"
#include "ES_Framework.h"
#include "GYRO.h"
#include "GYRO_ShootBall.h"

typedef enum {
    InitPState,
    MoveOutCorner,
    TurnTowardsBeacon,
    WaitShootDone,
    Strafe,
    Done,

} SHSM_State_t;

static const char* StateNames[] = {
    "InitPSubState",
    "MoveOutCorner",
    "TurnTowardsBeacon",
    "WaitShootDone",
    "Strafe",
    "Done",
};

static SHSM_State_t CurrentState = InitPState;
static int LeftMS = 0;
static uint32_t StartLeftTime = 0;
static int OBJS_Cleared = 0;

ES_Event RunSHSM_AlignISZ(ES_Event ThisEvent) {
    uint8_t makeTransition = FALSE;
    SHSM_State_t nextState = CurrentState;

    ES_Tattle();
    switch (CurrentState) {
        case InitPState:
            if (ThisEvent.EventType != ES_EXIT) {
                OBJS_Cleared = 0;
                UpdateMinCrossingValue();
                TRANSITION_TO(MoveOutCorner, ES_NO_EVENT);
            }
            break;

        case MoveOutCorner:
            switch (ThisEvent.EventType) {
                case ES_ENTRY:
                    Drive_SetMecanum(1000, 1000, 0);
                    ES_Timer_InitTimer(MAIN_TIMER, 1600);
                    ThisEvent.EventType = ES_NO_EVENT;
                    break;

                case ES_TIMEOUT:
                    if (ThisEvent.EventParam != MAIN_TIMER) break;
                    TRANSITION_TO(TurnTowardsBeacon, ES_NO_EVENT);
                    break;
            }
            break;

        case TurnTowardsBeacon:
            switch (ThisEvent.EventType) {
                case ES_ENTRY:
                    Drive_SetMecanum(0, 0, -1000);
                    ThisEvent.EventType = ES_NO_EVENT;
                    break;

                case BEACON_DETECTED:
                    Drive_SetMecanum(0, 0, ThisEvent.EventParam == BeaconOnRight ? 800 : -800);
                    break;

                case BEACON_LOST:
                    Drive_SetMecanum(0, 0, ThisEvent.EventParam == BeaconOnRight ? 1000 : 1000);
                    break;

                case BEACON_CROSSED:
                    PostShootBall((ES_Event){SHOOT_BALL, 0});
                    TRANSITION_TO(WaitShootDone, ES_NO_EVENT);
                    break;
            }
            break;
        case WaitShootDone:
        // can modify this state to make micro-adjustments to motors to get better alignment in ISZ
            if (ThisEvent.EventType == SHOOT_BALL_DONE) {
                TRANSITION_TO(Done, ES_NO_EVENT);
            }
            break;

        case Done:
            if (ThisEvent.EventType == ES_ENTRY) PostHSM((ES_Event){SHSM_DONE, 0});
            ThisEvent.EventType = ES_NO_EVENT;
            break;
    }

    if (makeTransition == TRUE) {
        ES_Timer_StopTimer(MAIN_TIMER);
        Drive_Stop();
        RunSHSM_AlignISZ(EXIT_EVENT);
        CurrentState = nextState;
        RunSHSM_AlignISZ(ENTRY_EVENT);
    }

    ES_Tail();
    return ThisEvent;
}
