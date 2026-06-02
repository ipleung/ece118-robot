#include <stdio.h>

#include "BOARD.h"
#include "ES_Configure.h"
#include "ES_Framework.h"
#include "GYRO.h"

typedef enum {
    InitPState,
    //    BehindOBJFoward,
    BehindOBJReverse,
    BehindOBJLeft,
    LeftOBJ,
    BehindOBJRight,
    DriftRight,
    CrabRight,
    Done,

} SHSM_State_t;

static const char* StateNames[] = {
    "InitPSubState",
    //    "BehindOBJFoward",
    "BehindOBJReverse",
    "BehindOBJLeft",
    "LeftOBJ",
    "BehindOBJRight",
    "DriftRight",
    "CrabRight",
    "Done"
};

static SHSM_State_t CurrentState = InitPState;
static int LeftMS = 0; // the amount of time spent drifting left
static uint32_t StartLeftTime = 0;
static int OBJS_Cleared = 0;

ES_Event RunSHSM_Maneuver(ES_Event ThisEvent) {
    uint8_t makeTransition = FALSE;
    SHSM_State_t nextState;

    ES_Tattle();
    switch (CurrentState) {
        case InitPState:
            if (ThisEvent.EventType != ES_EXIT) {
                OBJS_Cleared = 0;
                TRANSITION_TO(BehindOBJLeft, ES_NO_EVENT);
            }
            break;

        case BehindOBJLeft:
            switch (ThisEvent.EventType) {
                case ES_ENTRY:
                    Drive_SetMecanum(-100, 1000, 0);
                    StartLeftTime = ES_Timer_GetTime();
                    break;

                case ES_EXIT:
                    LeftMS += ES_Timer_GetTime() - StartLeftTime;
                    break;

                case BUMP_LOST:
                    switch (ThisEvent.EventParam) {
                        case BUMP_BR:
                        case BUMP_BL:
                            if (!BumpService_IsPressed(BUMP_BR) && !BumpService_IsPressed(BUMP_BL))
                                TRANSITION_TO(BehindOBJReverse, ES_NO_EVENT);
                            break;
                    }
                    break;
            }
            break;

        case BehindOBJReverse:
            switch (ThisEvent.EventType) {
                case ES_ENTRY:
                    Drive_SetMecanum(-1000, 0, 0);
                    ES_Timer_InitTimer(MAIN_TIMER, 800);
                    ThisEvent.EventType = ES_NO_EVENT;
                    break;

                case ES_TIMEOUT:
                    if (ThisEvent.EventParam != MAIN_TIMER) break;

                    TRANSITION_TO(LeftOBJ, ES_NO_EVENT);
                    break;

                case BUMP_PRESSED:
                    switch (ThisEvent.EventParam) {
                        case BUMP_BR:
                        case BUMP_BL:
                            TRANSITION_TO(BehindOBJLeft, ES_NO_EVENT);
                            break;
                    }
                    break;
            }
            break;

        case LeftOBJ:
            switch (ThisEvent.EventType) {
                case ES_ENTRY:
                    OBJS_Cleared++;
                    Drive_SetMecanum(-1000, -100, 50);
                    ES_Timer_InitTimer(MAIN_TIMER, 800);
                    ThisEvent.EventType = ES_NO_EVENT;
                    break;

                case ES_TIMEOUT:
                    if (ThisEvent.EventParam == MAIN_TIMER)
                        TRANSITION_TO(DriftRight, ES_NO_EVENT);
                    break;

                case BUMP_PRESSED:
                    switch (ThisEvent.EventParam) {
                        case BUMP_FL:
                            if (OBJS_Cleared == 1)
                                TRANSITION_TO(BehindOBJLeft, ES_NO_EVENT);
                            else
                                TRANSITION_TO(BehindOBJRight, ES_NO_EVENT);
                            break;
                        case BUMP_FR:
                            TRANSITION_TO(BehindOBJRight, ES_NO_EVENT);
                            break;
                    }

                    break;
            }
            break;

        case BehindOBJRight:
            switch (ThisEvent.EventType) {
                case ES_ENTRY:
                    Drive_SetMecanum(-100, -650, 0);

                    uint32_t RightMS = LeftMS > 500 ? LeftMS - 500 : 0;
                    RightMS = (RightMS * 2) / 3;
                    if (RightMS == 0)
                        TRANSITION_TO(DriftRight, ES_NO_EVENT);
                    else
                        ES_Timer_InitTimer(MAIN_TIMER, RightMS); // go left the amount of time drifted right - 500 ms before checking for tape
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
                    Drive_SetMecanum(100, -1000, 0);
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
            switch (ThisEvent.EventType) {

                case ES_ENTRY:
                    PostHSM((ES_Event) {
                        SHSM_DONE, 0
                    });
                    break;

                case ES_EXIT:
                    ThisEvent.EventType = ES_NO_EVENT;
                    break;

                case ES_INIT:
                    TRANSITION_TO(InitPState, ES_NO_EVENT);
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

    ES_Tail(); // trace call stack end
    return ThisEvent;
}

/*******************************************************************************
 * PRIVATE FUNCTIONS                                                           *
 ******************************************************************************/
