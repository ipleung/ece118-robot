#include <stdio.h>

#include "BOARD.h"
#include "ES_Configure.h"
#include "ES_Framework.h"
#include "GYRO.h"

typedef enum {
    InitPState,
    BehindOBJFoward,
    BehindOBJReverse,
    BehindOBJLeft,
    DriftRight,
    CrabRight,
    Done,

} SHSM_State_t;

static const char* StateNames[] = {
    "InitPSubState",
    "BehindOBJFoward",
    "BehindOBJReverse",
    "BehindOBJLeft",
    "DriftRight",
    "CrabRight",
    "Done"
};

static SHSM_State_t CurrentState = InitPState;

ES_Event RunSHSM_Maneuver(ES_Event ThisEvent) {
    uint8_t makeTransition = FALSE;
    SHSM_State_t nextState;

    ES_Tattle();
    switch (CurrentState) {
        case InitPState:
            if (ThisEvent.EventType != ES_EXIT)
                TRANSITION_TO(BehindOBJFoward, ES_NO_EVENT);
            break;

        case BehindOBJFoward:
            switch (ThisEvent.EventType) {
                case ES_ENTRY:
                    Drive_SetMecanum(1000, 0, 0);
                    ES_Timer_InitTimer(MAIN_TIMER, 700);
                    break;

                case ES_TIMEOUT:
                    if (ThisEvent.EventParam == MAIN_TIMER)
                        TRANSITION_TO(BehindOBJLeft, ES_NO_EVENT);
                    break;
            }
            break;

        case BehindOBJLeft:
            switch (ThisEvent.EventType) {
                case ES_ENTRY:
                    Drive_SetMecanum(0, 1000, 0);
                    ES_Timer_InitTimer(MAIN_TIMER, 1500);
                    break;

                case ES_TIMEOUT:
                    if (ThisEvent.EventParam == MAIN_TIMER)
                        TRANSITION_TO(BehindOBJReverse, ES_NO_EVENT);
                    break;

                case BUMP_PRESSED:
                    switch (ThisEvent.EventParam) {
                        case BUMP_BR:
                        case BUMP_BL:
                            TRANSITION_TO(BehindOBJFoward, ES_NO_EVENT);
                            break;
                    }
                    break;
            }
            break;

        case BehindOBJReverse:
            switch (ThisEvent.EventType) {
                case ES_ENTRY:
                    Drive_SetMecanum(-1000, 0, 0);
                    ES_Timer_InitTimer(MAIN_TIMER, 12000);
                    break;

                case ES_TIMEOUT:
                    if (ThisEvent.EventParam == MAIN_TIMER)
                        TRANSITION_TO(DriftRight, ES_NO_EVENT);
                    break;

                case BUMP_PRESSED:
                    switch (ThisEvent.EventParam) {
                        case BUMP_BR:
                        case BUMP_BL:
                            TRANSITION_TO(BehindOBJFoward, ES_NO_EVENT);
                            break;
                    }
                    break;
            }
            break;


        case DriftRight:
            switch (ThisEvent.EventType) {
                case ES_ENTRY:
                    Drive_SetMecanum(-100, -1000, 0);
                    ThisEvent.EventType = ES_NO_EVENT;
                    break;
                case TAPE_DETECTED:
                    if (ThisEvent.EventParam == TAPE_BR)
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
        ES_Timer_StopTimer(MAIN_TIMER);
        ES_Timer_StopTimer(SECOND_TIMER);
        Drive_Stop();
        RunSHSM_Maneuver(EXIT_EVENT);
        CurrentState = nextState;
        RunSHSM_Maneuver(ENTRY_EVENT);
    }

    ES_Tail(); // trace call stack end
    return ThisEvent;
}

/*******************************************************************************
 * PRIVATE FUNCTIONS                                                           *
 ******************************************************************************/
