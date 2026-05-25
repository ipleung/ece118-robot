/*
 * File: AutoRobotHSM.c
 *
 * Top-level HSM. Only FirstStart is fully wired for now; everything after
 * is stubbed so you can flesh it out.
 *
 *   InitPState
 *      | ES_INIT
 *      v
 *   FirstStart                  (runs FirstStartSubHSM)
 *      | FIND_START_DONE
 *      v
 *   FindFrontEdge ... FindGoal  (stubs)
 */

#include "ES_Configure.h"
#include "ES_Framework.h"
#include "BOARD.h"
#include "AutoRobotHSM.h"
#include "FirstStartSubHSM.h"

typedef enum {
    InitPState,
    FirstStart,
    FindFrontEdge,
    FollowLine,
    FollowAvoidObject,
    FindBackEdge,
    FindGoal,
    InISZ,
} AutoRobotHSMState_t;

static const char *StateNames[] = {
    "InitPState",
    "FirstStart",
    "FindFrontEdge",
    "FollowLine",
    "FollowAvoidObject",
    "FindBackEdge",
    "FindGoal",
    "InISZ",
};

static AutoRobotHSMState_t CurrentState = InitPState;
static uint8_t MyPriority;


uint8_t InitAutoRobotHSM(uint8_t Priority)
{
    MyPriority = Priority;
    CurrentState = InitPState;
    if (ES_PostToService(MyPriority, INIT_EVENT) == TRUE) {
        return TRUE;
    }
    return FALSE;
}

uint8_t PostAutoRobotHSM(ES_Event ThisEvent)
{
    return ES_PostToService(MyPriority, ThisEvent);
}

ES_Event RunAutoRobotHSM(ES_Event ThisEvent)
{
    uint8_t makeTransition = FALSE;
    AutoRobotHSMState_t nextState;

    ES_Tattle();

    switch (CurrentState) {

    case InitPState:
        if (ThisEvent.EventType == ES_INIT) {
            InitFirstStartSubHSM();
            nextState = FirstStart;
            makeTransition = TRUE;
            ThisEvent.EventType = ES_NO_EVENT;
        }
        break;

    case FirstStart:
        ThisEvent = RunFirstStartSubHSM(ThisEvent);
        if (ThisEvent.EventType == FIND_START_DONE) {
            nextState = InISZ;
            makeTransition = TRUE;
            ThisEvent.EventType = ES_NO_EVENT;
        }
        break;

    case FindFrontEdge:
        switch (ThisEvent.EventType) {
        case ES_ENTRY: break;
        case ES_EXIT:  break;
        default:       break;
        }
        break;

    case FollowLine:
        switch (ThisEvent.EventType) {
        case ES_ENTRY: break;
        case ES_EXIT:  break;
        default:       break;
        }
        break;

    case FollowAvoidObject:
        switch (ThisEvent.EventType) {
        case ES_ENTRY: break;
        case ES_EXIT:  break;
        default:       break;
        }
        break;

    case FindBackEdge:
        switch (ThisEvent.EventType) {
        case ES_ENTRY: break;
        case ES_EXIT:  break;
        default:       break;
        }
        break;

    case FindGoal:
        switch (ThisEvent.EventType) {
        case ES_ENTRY: break;
        case ES_EXIT:  break;
        default:       break;
        }
        break;

    case InISZ:
        switch (ThisEvent.EventType) {
        case ES_ENTRY: break;
        default:       break;
        }
        break;

    default:
        break;
    }

    if (makeTransition == TRUE) {
        RunAutoRobotHSM(EXIT_EVENT);
        CurrentState = nextState;
        RunAutoRobotHSM(ENTRY_EVENT);
    }

    ES_Tail();
    return ThisEvent;
}