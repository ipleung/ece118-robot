/*
 * File: AutoRobotHSM.c
 *
 * Top-level HSM. Only FindStart is fully wired for now; everything after
 * is stubbed so you can flesh it out.
 *
 *   InitPState
 *      | ES_INIT
 *      v
 *   FindStart                  (runs FindStartSubHSM)
 *      | FIND_START_DONE
 *      v
 *   FindFrontEdge ... FindGoal  (stubs)
 */

#include "GYRO.h"
#include "BOARD.h"
#include "ES_Configure.h"
#include "ES_Framework.h"

typedef enum {
    InitPState = 0,
    LocateBeacon = 1,
    AlignFrontWall = 2,
    FollowFrontWall = 3,
    FollowRightWall = 4,
    Maneuver = 5,
    AlignISZ = 6,
    Done = 7,
} HSM_State_t;

static const char *StateNames[] = {
    "InitPState",
    "LocateBeacon",
    "AlignFrontWall",
    "FollowFrontWall",
    "FollowRightWall",
    "Maneuver",
    "AlignISZ",
    "Done"
};

static HSM_State_t CurrentState = InitPState;
static uint8_t MyPriority;

uint8_t InitHSM(uint8_t Priority) {
    MyPriority = Priority;
    CurrentState = InitPState;
    InitEventChecker();


    if (ES_PostToService(MyPriority, INIT_EVENT) == TRUE) {
        return TRUE;
    }
    return FALSE;
}

uint8_t PostHSM(ES_Event ThisEvent) {
    return ES_PostToService(MyPriority, ThisEvent);
}

ES_Event RunHSM(ES_Event ThisEvent) {
    PRINT_TRACE();


    uint8_t makeTransition = FALSE;
    HSM_State_t nextState;

    ES_Tattle();
    // lower SHSM tells top level to switch event
    if (ThisEvent.EventType == HSM_TRANSITION) {
        TRANSITION_TO((HSM_State_t) ThisEvent.EventParam, ES_NO_EVENT);
    }

    switch (CurrentState) {
        case InitPState:
            if (ThisEvent.EventType == ES_INIT) {
                TRANSITION_TO(FIRST_STATE, ES_NO_EVENT);
            }
            break;

        case LocateBeacon:
            ThisEvent = RunSHSM_LocateBeacon(ThisEvent);
            if (ThisEvent.EventType == SHSM_DONE) {
                TRANSITION_TO(AlignFrontWall, ES_NO_EVENT);
            }
            break;

        case AlignFrontWall:
            ThisEvent = RunSHSM_AlignFrontWall(ThisEvent);
            if (ThisEvent.EventType == SHSM_DONE) {
                TRANSITION_TO(FollowFrontWall, ES_NO_EVENT);
            }
            break;

        case FollowFrontWall:
            ThisEvent = RunSHSM_FollowFrontWall(ThisEvent);
            fflush(stdout);

            if (ThisEvent.EventType == SHSM_DONE) {
                TRANSITION_TO(FollowRightWall, ES_NO_EVENT);
            }
            break;

        case FollowRightWall:

            switch (ThisEvent.EventType) {
                case ES_ENTRY:
                    InitSHSM_FollowRightWall();
                    ThisEvent = RunSHSM_FollowRightWall(ThisEvent);
                    break;
                case SHSM_DONE:
                    TRANSITION_TO(AlignISZ, ES_NO_EVENT);
                    break;
                default:
                    ThisEvent = RunSHSM_FollowRightWall(ThisEvent);
                    break;
            }

            break;

        case Maneuver:
            switch (ThisEvent.EventType) {
                case ES_ENTRY:
                    InitSHSM_Maneuver();
                    ThisEvent = RunSHSM_Maneuver(ThisEvent);
                    break;
                case SHSM_DONE:
                    TRANSITION_TO(FollowRightWall, ES_NO_EVENT);
                    break;
                default:
                    ThisEvent = RunSHSM_Maneuver(ThisEvent);
                    break;
            }
            break;

        case AlignISZ:
            ThisEvent = RunSHSM_AlignISZ(ThisEvent);

            if (ThisEvent.EventType == SHSM_DONE) {
                TRANSITION_TO(Done, ES_NO_EVENT);
            }
            break;
        case Done:
            ThisEvent.EventType = ES_NO_EVENT;
            break;
    }

    if (makeTransition == TRUE) {
        RunHSM(EXIT_EVENT);
        CurrentState = nextState;
        RunHSM(ENTRY_EVENT);
    }

    ES_Tail();
    return ThisEvent;
}