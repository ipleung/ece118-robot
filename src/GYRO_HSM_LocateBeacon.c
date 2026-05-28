/*
 * File: FindStartSubHSM.c
 *
 * Design:
 * - SpinInPlace: CCW spin, polls beacon or waits for stub timer.
 * - Backup: Reverses for 800ms to clear space.
 * - FrontCorrection: Delegates to FindFrontEdgeSubHSM for final alignment.
 */

#include "BOARD.h"
#include "GYRO.h"
#include <ES_Configure.h>
#include "ES_Framework.h"
#include <stdio.h>

// Speed and Timing Constants
#define SPIN_SPEED 1000
#define BACK_SPEED 1000

#define BEACON_STUB_MS 2000 /* Temporary fake beacon delay */

#define BACKUP_TIMER 4
#define BACKUP_DURATION_MS 800 /* Duration to back away from beacon */

#define FAKE_BEACON

#define SKIP_LOCATE_BEACON

typedef enum {
    InitPState,
    TurnTowardsBeacon,
    Done
} HSM_State_t;

static const char *StateNames[] = {
    "InitPSubState",
    "TurnTowardsBeacon",
    "Done"
};

static HSM_State_t CurrentState = InitPState;

ES_Event RunSHSM_LocateBeacon(ES_Event ThisEvent) {

#ifdef SKIP_LOCATE_BEACON
    if (ThisEvent.EventType == ES_ENTRY)
        return (ES_Event) {
        SHSM_DONE, 0
    };
#endif

    uint8_t makeTransition = FALSE;
    HSM_State_t nextState;

    ES_Tattle();

    switch (CurrentState) {
        case InitPState:
            if (ThisEvent.EventType != ES_EXIT)
                TRANSITION_TO(TurnTowardsBeacon, ES_NO_EVENT);
            break;

        case TurnTowardsBeacon:
            switch (ThisEvent.EventType) {

                case ES_ENTRY:
                    Drive_SetMecanum(0, 0, SPIN_SPEED);
                    printf("JIT\n");
                    ES_Timer_InitTimer(BEACON_STUB_TIMER, BEACON_STUB_MS);
                    ThisEvent.EventType = ES_NO_EVENT;
                    break;

                case ES_TIMEOUT:
                    if (ThisEvent.EventParam != BEACON_STUB_TIMER)
                        TRANSITION_TO(BEACON_CROSSED, ES_NO_EVENT);
                    // do something
                    break;

                case BEACON_CROSSED:
                    nextState = Done;
                    makeTransition = TRUE;
                    ThisEvent.EventType = ES_NO_EVENT;
                    break;

                case ES_EXIT:
                    ES_Timer_StopTimer(BEACON_STUB_TIMER);
                    Drive_Stop();
                    ThisEvent.EventType = ES_NO_EVENT;
                    break;
            }
            break;

        case Done:
            ThisEvent.EventType = SHSM_DONE;
            return ThisEvent;
    }

    // Execute transition cleanly if flagged
    if (makeTransition) {
        printf("F\n");
        fflush(stdout);
        // Execute Exit actions of current state safely without recursion
        RunSHSM_LocateBeacon(EXIT_EVENT);
        printf("G\n");
        fflush(stdout);
        CurrentState = nextState;
        // Execute Entry actions of next state
        RunSHSM_LocateBeacon(ENTRY_EVENT);
    }

    ES_Tail();
    return ThisEvent;
}