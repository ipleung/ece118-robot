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
    Done
} SHSM_State_t;

static const char *StateNames[] = {
    "InitPState",
    "DriftRight",
    "Done"
};

static SHSM_State_t CurrentState = InitPState;

ES_Event RunSHSM_FollowFrontWall(ES_Event ThisEvent) {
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
                    break;
                case TAPE_DETECTED:
                    if (ThisEvent.EventParam == TAPE_BL)
                        TRANSITION_TO(DONE, ES_NO_EVENT);
                    break;
            }
            break;

        case Done:
            ThisEvent.EventType = ThisEvent.EventType == ES_EXIT ? ES_NO_EVENT : SHSM_DONE;
            return ThisEvent;
    }

    if (makeTransition == TRUE) {
        RunSHSM_FollowFrontWall(EXIT_EVENT);
        CurrentState = nextState;
        RunSHSM_FollowFrontWall(ENTRY_EVENT);
    }

    ES_Tail();
    return ThisEvent;
}