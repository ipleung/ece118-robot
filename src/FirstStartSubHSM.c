/*
 * File: FirstStartSubHSM.c
 *
 * SpinInPlace        entry: Drive_SetMecanum(0,0,-spin), polls beacon stub
 * Backup             entry: Drive_Backward + timer, on TIMEOUT -> FindFrontEdge
 * FrontCorrection    runs FindFrontEdgeSubHSM (the FCR vector/angle logic),
 *                    on FRONT_CORRECTION_DONE -> SubDone
 * SubDone            posts FIND_START_DONE back to AutoRobotHSM
 *
 * Beacon detection is currently a stub: BEACON_FOUND auto-fires
 * BEACON_STUB_MS after entering SpinInPlace.
 */

#include "ES_Configure.h"
#include "ES_Framework.h"
#include "BOARD.h"
#include "AutoRobotHSM.h"
#include "FirstStartSubHSM.h"
#include "FindFrontEdgeSubHSM.h"
#include "Drive.h"

#define SPIN_SPEED         700
#define BACK_SPEED         700

#define BEACON_STUB_TIMER    3
#define BEACON_STUB_MS    2000   /* fake beacon found after this long      */

#define BACKUP_TIMER         4
#define BACKUP_DURATION_MS 800   /* how long to reverse after beacon       */

typedef enum {
    InitPSubState,
    SpinInPlace,
    Backup,
    FrontCorrection,
    SubDone,
} FirstStartSubHSMState_t;

static const char *StateNames[] = {
    "InitPSubState",
    "SpinInPlace",
    "Backup",
    "FrontCorrection",
    "SubDone",
};

static FirstStartSubHSMState_t CurrentState = InitPSubState;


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
        if (ThisEvent.EventType == ES_INIT) {
            nextState = SpinInPlace;
            makeTransition = TRUE;
            ThisEvent.EventType = ES_NO_EVENT;
        }
        break;

    case SpinInPlace:
        switch (ThisEvent.EventType) {
        case ES_ENTRY:
            /* CCW spin in place. Flip sign if your bot spins the wrong way. */
            Drive_SetMecanum(0, 0, -SPIN_SPEED);
            /* Stub: simulate beacon found after 2s. Replace this with real
             * beacon detection later (Input Capture on the IR phototransistor
             * + 2kHz bandpass). */
            ES_Timer_InitTimer(BEACON_STUB_TIMER, BEACON_STUB_MS);
            break;
        case ES_TIMEOUT:
            if (ThisEvent.EventParam == BEACON_STUB_TIMER) {
                /* Pretend beacon was found */
                nextState = Backup;
                makeTransition = TRUE;
                ThisEvent.EventType = ES_NO_EVENT;
            }
            break;
        case BEACON_FOUND:
            /* When real beacon detection is added, this is the real path */
            nextState = Backup;
            makeTransition = TRUE;
            ThisEvent.EventType = ES_NO_EVENT;
            break;
        case ES_EXIT:
            ES_Timer_StopTimer(BEACON_STUB_TIMER);
            Drive_Stop();
            break;
        default:
            break;
        }
        break;

    case Backup:
        switch (ThisEvent.EventType) {
        case ES_ENTRY:
            ES_Timer_InitTimer(BACKUP_TIMER, BACKUP_DURATION_MS);
            Drive_SetMecanum(-BACK_SPEED, 0, 0);
            break;
        case ES_TIMEOUT:
            if (ThisEvent.EventParam == BACKUP_TIMER) {
                nextState = FrontCorrection;
                makeTransition = TRUE;
                ThisEvent.EventType = ES_NO_EVENT;
            }
            break;
        case ES_EXIT:
            ES_Timer_StopTimer(BACKUP_TIMER);
            Drive_Stop();
            break;
        default:
            break;
        }
        break;

    case FrontCorrection:
        if (ThisEvent.EventType == ES_ENTRY) {
            InitFindFrontEdgeSubHSM();
        } else if (ThisEvent.EventType == ES_EXIT) {
            /* Nothing to clean up here - FindFrontEdgeSubHSM handles its own */
        } else {
            ThisEvent = RunFindFrontEdgeSubHSM(ThisEvent);
            if (ThisEvent.EventType == FRONT_CORRECTION_DONE) {
                nextState = SubDone;
                makeTransition = TRUE;
                ThisEvent.EventType = ES_NO_EVENT;
            }
        }
        break;

    case SubDone:
        if (ThisEvent.EventType == ES_ENTRY) {
            /* Bubble up to AutoRobotHSM */
            ThisEvent.EventType  = FIND_START_DONE;
            ThisEvent.EventParam = 0;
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