/*
 * File: FindFrontEdgeSubHSM.c
 *
 * Implements the Front Correction Routine (FCR) from the state diagram.
 * Aligns the bot's front edge against tape by reading 4 front sensors
 * collapsed into L / M / R:
 *
 *   L = TAPE_FRONT_LEFT       (sensor 0)
 *   M = MID_LEFT OR MID_RIGHT (sensors 1 OR 2 on tape)
 *   R = TAPE_FRONT_RIGHT      (sensor 3)
 *
 * VectorCorrection (default):
 *     L && M && R   -> AngleLock
 *     !L && !M && !R -> Recovery
 *     L && M && !R  -> crab right
 *     !L && M && R  -> crab left
 *     L && !M && !R -> hard crab right
 *     !L && !M && R -> hard crab left
 *     else          -> nudge forward
 *
 * AngleLock:
 *     L && M && R   -> DONE (FRONT_CORRECTION_DONE)
 *     !M            -> back to VectorCorrection
 *     L only        -> swing tail right
 *     R only        -> swing tail left
 *
 * Recovery:
 *     Drive backward briefly, then VectorCorrection.
 */

#include "ES_Configure.h"
#include "ES_Framework.h"
#include "BOARD.h"
#include "AutoRobotHSM.h"
#include "FindFrontEdgeSubHSM.h"
#include "TapeService.h"
#include "Drive.h"

#define FC_FWD_SPEED      650
#define FC_CRAB_SPEED     650
#define FC_SWING_SPEED    500
#define FC_SWING_SPIN     400

#define RECOVERY_TIMER      5
#define RECOVERY_MS       700
#define TICK_TIMER          6
#define TICK_MS            50

typedef enum {
    InitPSubState,
    VectorCorrection,
    AngleLock,
    Recovery,
    FCDone,
} FindFrontEdgeSubHSMState_t;

static const char *StateNames[] = {
    "InitPSubState",
    "VectorCorrection",
    "AngleLock",
    "Recovery",
    "FCDone",
};

static FindFrontEdgeSubHSMState_t CurrentState = InitPSubState;

static void ReadLMR(uint8_t *L, uint8_t *M, uint8_t *R)
{
    uint8_t l  = TapeService_IsOnTape(0);
    uint8_t ml = TapeService_IsOnTape(1);
    uint8_t mr = TapeService_IsOnTape(2);
    uint8_t r  = TapeService_IsOnTape(3);

    *L = l;
    *M = (ml || mr) ? 1 : 0;
    *R = r;
}


uint8_t InitFindFrontEdgeSubHSM(void)
{
    ES_Event returnEvent;
    CurrentState = InitPSubState;
    returnEvent = RunFindFrontEdgeSubHSM(INIT_EVENT);
    if (returnEvent.EventType == ES_NO_EVENT) {
        return TRUE;
    }
    return FALSE;
}

ES_Event RunFindFrontEdgeSubHSM(ES_Event ThisEvent)
{
    uint8_t makeTransition = FALSE;
    FindFrontEdgeSubHSMState_t nextState;
    uint8_t L, M, R;

    ES_Tattle();

    switch (CurrentState) {

    case InitPSubState:
        if (ThisEvent.EventType == ES_INIT) {
            nextState = VectorCorrection;
            makeTransition = TRUE;
            ThisEvent.EventType = ES_NO_EVENT;
        }
        break;

    case VectorCorrection:
        switch (ThisEvent.EventType) {
        case ES_ENTRY:
            ES_Timer_InitTimer(TICK_TIMER, TICK_MS);
            Drive_SetMecanum(FC_FWD_SPEED, 0, 0);
            break;
        case ES_TIMEOUT:
            if (ThisEvent.EventParam == TICK_TIMER) {
                ReadLMR(&L, &M, &R);

                if (L && M && R) {
                    nextState = AngleLock;
                    makeTransition = TRUE;
                    ThisEvent.EventType = ES_NO_EVENT;
                } else if (!L && !M && !R) {
                    nextState = Recovery;
                    makeTransition = TRUE;
                    ThisEvent.EventType = ES_NO_EVENT;
                } else if (L && M && !R) {
                    Drive_SetMecanum(FC_FWD_SPEED,  FC_CRAB_SPEED, 0);
                    ES_Timer_InitTimer(TICK_TIMER, TICK_MS);
                } else if (!L && M && R) {
                    Drive_SetMecanum(FC_FWD_SPEED, -FC_CRAB_SPEED, 0);
                    ES_Timer_InitTimer(TICK_TIMER, TICK_MS);
                } else if (L && !M && !R) {
                    Drive_SetMecanum(FC_FWD_SPEED / 2,  FC_CRAB_SPEED, 0);
                    ES_Timer_InitTimer(TICK_TIMER, TICK_MS);
                } else if (!L && !M && R) {
                    Drive_SetMecanum(FC_FWD_SPEED / 2, -FC_CRAB_SPEED, 0);
                    ES_Timer_InitTimer(TICK_TIMER, TICK_MS);
                } else {
                    Drive_SetMecanum(FC_FWD_SPEED, 0, 0);
                    ES_Timer_InitTimer(TICK_TIMER, TICK_MS);
                }
            }
            break;
        case ES_EXIT:
            ES_Timer_StopTimer(TICK_TIMER);
            Drive_Stop();
            break;
        default:
            break;
        }
        break;

    case AngleLock:
        switch (ThisEvent.EventType) {
        case ES_ENTRY:
            ES_Timer_InitTimer(TICK_TIMER, TICK_MS);
            Drive_Stop();
            break;
        case ES_TIMEOUT:
            if (ThisEvent.EventParam == TICK_TIMER) {
                ReadLMR(&L, &M, &R);

                if (L && M && R) {
                    nextState = FCDone;
                    makeTransition = TRUE;
                    ThisEvent.EventType = ES_NO_EVENT;
                } else if (!M) {
                    nextState = VectorCorrection;
                    makeTransition = TRUE;
                    ThisEvent.EventType = ES_NO_EVENT;
                } else if (L && !R) {
                    Drive_SetMecanum(FC_SWING_SPEED, 0, -FC_SWING_SPIN);
                    ES_Timer_InitTimer(TICK_TIMER, TICK_MS);
                } else if (!L && R) {
                    Drive_SetMecanum(FC_SWING_SPEED, 0,  FC_SWING_SPIN);
                    ES_Timer_InitTimer(TICK_TIMER, TICK_MS);
                } else {
                    Drive_SetMecanum(FC_SWING_SPEED, 0, 0);
                    ES_Timer_InitTimer(TICK_TIMER, TICK_MS);
                }
            }
            break;
        case ES_EXIT:
            ES_Timer_StopTimer(TICK_TIMER);
            Drive_Stop();
            break;
        default:
            break;
        }
        break;

    case Recovery:
        switch (ThisEvent.EventType) {
        case ES_ENTRY:
            ES_Timer_InitTimer(RECOVERY_TIMER, RECOVERY_MS);
            Drive_SetMecanum(-FC_FWD_SPEED, 0, 0);
            break;
        case ES_TIMEOUT:
            if (ThisEvent.EventParam == RECOVERY_TIMER) {
                nextState = VectorCorrection;
                makeTransition = TRUE;
                ThisEvent.EventType = ES_NO_EVENT;
            }
            break;
        case ES_EXIT:
            ES_Timer_StopTimer(RECOVERY_TIMER);
            Drive_Stop();
            break;
        default:
            break;
        }
        break;

    case FCDone:
        if (ThisEvent.EventType == ES_ENTRY) {
            ThisEvent.EventType  = FRONT_CORRECTION_DONE;
            ThisEvent.EventParam = 0;
        }
        break;

    default:
        break;
    }

    if (makeTransition == TRUE) {
        RunFindFrontEdgeSubHSM(EXIT_EVENT);
        CurrentState = nextState;
        RunFindFrontEdgeSubHSM(ENTRY_EVENT);
    }

    ES_Tail();
    return ThisEvent;
}