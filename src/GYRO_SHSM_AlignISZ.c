#include <stdio.h>

#include "BOARD.h"
#include "ES_Configure.h"
#include "ES_Framework.h"
#include "GYRO.h"

typedef enum {
    InitPState,
    MoveOutCorner,
    TurnTowardsBeacon,
    Shoot,
    Strafe,
    Done,

} SHSM_State_t;

static const char* StateNames[] = {
    "InitPSubState", "MoveOutCorner", "TurnTowardsBeacon",
    "Shoot", "Strafe", "Done"
};

static SHSM_State_t CurrentState = InitPState;
static int LeftMS = 0; // the amount of time spent drifting left
static uint32_t StartLeftTime = 0;
static int OBJS_Cleared = 0;

static uint8_t AdjustCounter = 0;

static int RotateDir = 0;

ES_Event RunSHSM_AlignISZ(ES_Event ThisEvent) {
    PRINT_TRACE();

    uint8_t makeTransition = FALSE;
    SHSM_State_t nextState;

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
                    switch (WallSide) {
                        case RightWall:
                            Drive_SetMecanum(1000, 1000, 0);
                            break;
                        case LeftWall:
                            Drive_SetMecanum(1000, -1000, 0);
                            break;
                    }
                    ES_Timer_InitTimer(MAIN_TIMER, 800);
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
                    ES_Timer_InitTimer(MAIN_TIMER, 4000);
                    ThisEvent.EventType = ES_NO_EVENT;
                    break;

                case ES_TIMEOUT:
                    if (ThisEvent.EventParam == MAIN_TIMER) {
                        LowerBeaconThresh();
                        Drive_SetMecanum(0, 0, RotateDir == 0 ? 1000 : -1000);
                        RotateDir = 1 - RotateDir;
                        ES_Timer_InitTimer(MAIN_TIMER, 4000);
                        ThisEvent.EventType = ES_NO_EVENT;
                    }
                    break;

                case BEACON_DETECTED:
                    Drive_SetMecanum(
                            0, 0, ThisEvent.EventParam == BeaconOnRight ? 750 : -750
                            );
                    break;

                case BEACON_LOST:
                    Drive_SetMecanum(
                            0,
                            0,
                            ThisEvent.EventParam == BeaconOnRight ? 1000 : 1000
                            );
                    break;

                case BEACON_CROSSED:
                    //                    PostShootBall((ES_Event) {
                    //                        SHOOT_BALL, 0
                    //                    });
                    TRANSITION_TO(Shoot, ES_NO_EVENT);
                    break;
            }
            break;

        case Shoot:
            switch (ThisEvent.EventType) {
                case ES_ENTRY:
                    Drive_Stop();
                    ES_Timer_InitTimer(MAIN_TIMER, 900);
                    ThisEvent.EventType = ES_NO_EVENT;
                    break;
                case ES_TIMEOUT:
                    switch (ThisEvent.EventParam) {
                        case MAIN_TIMER:
                            uint16_t dir =
                                    beaconLastSeen == BeaconOnRight ? 800 : -800;
                            Drive_SetMecanum(0, 0, dir);
                            ES_Timer_InitTimer(MAIN_TIMER, 180); // shoot frequency timer
                            ES_Timer_InitTimer(SECOND_TIMER, 10);

                            // shoot 1 out of every 4 updates
                            if (AdjustCounter % 4 == 0) {
                                PostShootBall((ES_Event) {
                                    SHOOT_BALL, 0
                                });
                            }
                            AdjustCounter++;



                            ThisEvent.EventType = ES_NO_EVENT;

                            break;
                        case SECOND_TIMER:
                            Drive_Stop();
                            ThisEvent.EventType = ES_NO_EVENT;
                            break;
                    }
                    break;

                case SHOOT_BALL_DONE:
                    TRANSITION_TO(Done, ES_NO_EVENT);
                    break;
            }
        case Done:

            if (ThisEvent.EventType == ES_ENTRY)
                PostHSM((ES_Event) {
                    SHSM_DONE, 0
                });

            ThisEvent.EventType != ES_EXIT ? SHSM_DONE : ES_NO_EVENT;
            break;
    }

    if (makeTransition == TRUE) {
        ES_Timer_StopTimer(MAIN_TIMER);
        Drive_Stop();
        RunSHSM_AlignISZ(EXIT_EVENT);
        CurrentState = nextState;
        RunSHSM_AlignISZ(ENTRY_EVENT);
    }

    ES_Tail(); // trace call stack end
    return ThisEvent;
}

/*******************************************************************************
 * PRIVATE FUNCTIONS                                                           *
 ******************************************************************************/
