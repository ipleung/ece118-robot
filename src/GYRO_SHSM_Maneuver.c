#include <stdio.h>

#include "BOARD.h"
#include "ES_Configure.h"
#include "ES_Framework.h"
#include "GYRO.h"

typedef enum {
    InitPState,
    BehindOBJLeft,
    BehindOBJRight,
    DriftLeft,
    CrabLeft,
    DriftRight,
    CrabRight,
    Done
} SHSM_State_t;

static const char* StateNames[] = {
    "InitPState",
    "BehindOBJLeft",
    "BehindOBJRight",
    "DriftLeft",
    "CrabLeft",
    "DriftRight",
    "CrabRight",
    "Done"
};

static SHSM_State_t CurrentState = InitPState;
static int LeftMS = 0; // the amount of time spent drifting left
static uint32_t StartLeftTime = 0;
static int OBJS_Cleared = 0;

void InitSHSM_Maneuver() {
    CurrentState = InitPState;
}

ES_Event RunSHSM_Maneuver(ES_Event ThisEvent) {
    PRINT_TRACE();


    uint8_t makeTransition = FALSE;
    SHSM_State_t nextState;

    switch (CurrentState) {
        case InitPState:
            if (ThisEvent.EventType != ES_EXIT) {
                OBJS_Cleared = 0;
                switch (WallSide) {
                    case RightWall:
                        TRANSITION_TO(BehindOBJLeft, ES_NO_EVENT);
                        break;
                    case LeftWall:
                        TRANSITION_TO(BehindOBJRight, ES_NO_EVENT);
                        break;
                }
            }
            break;

        case BehindOBJLeft:
            switch (ThisEvent.EventType) {
                case ES_ENTRY:
                    Drive_SetMecanum(-50, 1000, 0);
                    ES_Timer_InitTimer(MAIN_TIMER, 2250);

                    break;

                case BUMP_LOST:
                    switch (ThisEvent.EventParam) {
                        case BUMP_BR:
                        case BUMP_BL:
                            if (!BumpService_IsPressed(BUMP_BR) && !BumpService_IsPressed(BUMP_BL))
                                Drive_SetMecanum(-200, 1000, 0);
                            break;
                    }
                    break;

                case ES_TIMEOUT:
                    if (ThisEvent.EventParam != MAIN_TIMER) break;
                    TRANSITION_TO(DriftLeft, ES_NO_EVENT);
                    break;
            }
            break;

        case BehindOBJRight:
            switch (ThisEvent.EventType) {
                case ES_ENTRY:
                    Drive_SetMecanum(-50, -1000, -50);
                    ES_Timer_InitTimer(MAIN_TIMER, 2250);

                    break;

                case BUMP_LOST:
                    switch (ThisEvent.EventParam) {
                        case BUMP_BR:
                        case BUMP_BL:
                            if (!BumpService_IsPressed(BUMP_BR) && !BumpService_IsPressed(BUMP_BL))
                                Drive_SetMecanum(-100, -1000, 0);
                            break;
                    }
                    break;

                case ES_TIMEOUT:
                    if (ThisEvent.EventParam != MAIN_TIMER) break;
                    TRANSITION_TO(DriftRight, ES_NO_EVENT);
                    break;
            }
            break;


        case DriftRight:
            switch (ThisEvent.EventType) {
                case ES_ENTRY:
                    Drive_SetMecanum(50, -1000, 0);
                    ThisEvent.EventType = ES_NO_EVENT;
                    break;
                case TAPE_DETECTED:
                    if (ThisEvent.EventParam == TAPE_R)
                        TRANSITION_TO(CrabRight, ES_NO_EVENT);
                    break;
            }
            ThisEvent.EventType = ES_NO_EVENT;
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

        case DriftLeft:
            switch (ThisEvent.EventType) {
                case ES_ENTRY:
                    Drive_SetMecanum(50, 1000, 0);
                    ThisEvent.EventType = ES_NO_EVENT;
                    break;
                case TAPE_DETECTED:
                    if (ThisEvent.EventParam == TAPE_L)
                        TRANSITION_TO(CrabLeft, ES_NO_EVENT);
                    break;
            }
            ThisEvent.EventType = ES_NO_EVENT;
            break;

        case CrabLeft:
            switch (ThisEvent.EventType) {
                case ES_ENTRY:
                    Drive_SetMecanum(0, 800, 0);
                    ThisEvent.EventType = ES_NO_EVENT;
                    break;
                case TAPE_LOST:
                    if (ThisEvent.EventParam == TAPE_L) {
                        TRANSITION_TO(Done, ES_NO_EVENT);
                    }
                    break;
            }
            break;

        case Done:
            switch (ThisEvent.EventType) {

                case ES_ENTRY:
                    WallSide = WallSide == RightWall ? LeftWall : RightWall;
                    
                    PostHSM((ES_Event) {
                        SHSM_DONE, 0
                    });
                    break;

                case ES_EXIT:
                    ThisEvent.EventType = ES_NO_EVENT;
                    break;

                default:
                    ThisEvent.EventType = SHSM_DONE;
                    break;
            }
            break;
    }

    if (makeTransition == TRUE) {
        ES_Timer_StopTimer(MAIN_TIMER);
        Drive_Stop();
        RunSHSM_Maneuver(EXIT_EVENT);
        CurrentState = nextState;
        RunSHSM_Maneuver(ENTRY_EVENT);
    }

    return ThisEvent;
}

/*******************************************************************************
 * PRIVATE FUNCTIONS                                                           *
 ******************************************************************************/
