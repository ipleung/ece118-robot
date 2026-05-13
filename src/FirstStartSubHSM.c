/*
 * File: FirstStartSubHSM.c
 * Author: J. Edward Carryer
 * Modified: Gabriel H Elkaim
 */

#include "ES_Configure.h"
#include "ES_Framework.h"
#include "BOARD.h"
#include "AutoRobotHSM.h"
#include "FirstStartSubHSM.h"

typedef enum {
    InitPSubState,
    SubFirstState,
} FirstStartSubHSMState_t;

static const char *StateNames[] = {
	"InitPSubState",
	"SubFirstState",
};

static FirstStartSubHSMState_t CurrentState = InitPSubState;
static uint8_t MyPriority;

uint8_t InitFirstStartSubHSM(void)
{
    ES_Event returnEvent;
    CurrentState = InitPSubState;
    returnEvent = RunFirstStartSubHSM(INIT_EVENT);
    if (returnEvent.EventType == ES_NO_EVENT) {
        return TRUE;
    }
    return FALSE;
}

ES_Event RunFirstStartSubHSM(ES_Event ThisEvent)
{
    uint8_t makeTransition = FALSE;
    FirstStartSubHSMState_t nextState;

    ES_Tattle();

    switch (CurrentState) {
    case InitPSubState:
        if (ThisEvent.EventType == ES_INIT)
        {
            nextState = SubFirstState;
            makeTransition = TRUE;
            ThisEvent.EventType = ES_NO_EVENT;
        }
        break;

    case SubFirstState:
        switch (ThisEvent.EventType) {
        case ES_NO_EVENT:
        default:
            break;
        }
        break;
        
    default:
        break;
    }

    if (makeTransition == TRUE) {
        RunFirstStartSubHSM(EXIT_EVENT);
        CurrentState = nextState;
        RunFirstStartSubHSM(ENTRY_EVENT);
    }

    ES_Tail();
    return ThisEvent;
}
