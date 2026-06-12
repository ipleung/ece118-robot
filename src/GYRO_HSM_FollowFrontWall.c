/*
 * File: FollowLineSubHSM.c
 *
 * Stub. Fill in when implementing wall-follow / side-line tracking.
 */

#include "ES_Configure.h"
#include "ES_Framework.h"
#include "BOARD.h"
#include "GYRO_HSM.h"

typedef enum {
    InitPState,
    DriftRight,
    CrabRight,
    Done
} SHSM_State_t;

static const char *StateNames[] = {
    "InitPState",
    "DriftRight",
    "CrabRight",
    "Done"
};

static SHSM_State_t CurrentState = InitPState;

ES_Event RunSHSM_FollowFrontWall(ES_Event ThisEvent) {
    PRINT_TRACE();


    uint8_t makeTransition = FALSE;
    SHSM_State_t nextState;

    ES_Tattle();

    switch (CurrentState) {
        case InitPState:
            if (ThisEvent.EventType != ES_EXIT)
                TRANSITION_TO(DriftRight, ES_NO_EVENT);
            break;

        case DriftRight:
            switch (ThisEvent.EventType) {
                case ES_ENTRY:
                    Drive_SetMecanum(-100, -1000, 0);
                    ThisEvent.EventType = ES_NO_EVENT;
                    break;
                case TAPE_DETECTED:
                    if (ThisEvent.EventParam == TAPE_R)
                        TRANSITION_TO(CrabRight, ES_NO_EVENT);
                    break;
            }
            break;

        case CrabRight:
            switch (ThisEvent.EventType) {
                case ES_ENTRY:
                    Drive_SetMecanum(0, -800, 0);
                    ThisEvent.EventType = ES_NO_EVENT;
                    break;
                case TAPE_LOST:
                    if (ThisEvent.EventParam == TAPE_R) {
                        TRANSITION_TO(Done, ES_NO_EVENT);
                        printf("TAPE LOST\n");
                        fflush(stdout);
                    }
                    break;
            }
            break;

        case Done:
            if (ThisEvent.EventType == ES_ENTRY) {

                PostHSM((ES_Event) {
                    SHSM_DONE, 0
                });
            }
            ThisEvent.EventType != ES_EXIT ? SHSM_DONE : ES_NO_EVENT;
            break;
    }

    if (makeTransition == TRUE) {
        Drive_Stop();
        RunSHSM_FollowFrontWall(EXIT_EVENT);
        CurrentState = nextState;
        ThisEvent = RunSHSM_FollowFrontWall(ENTRY_EVENT);
    }

    ES_Tail();
    return ThisEvent;
}