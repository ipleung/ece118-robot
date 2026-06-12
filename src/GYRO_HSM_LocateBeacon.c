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

#define BEACON_SPIN_TIME 50000

typedef enum {
    InitPState,
    TurnTowardsBeacon,
    Rotate90,
    Done
} HSM_State_t;

static const char *StateNames[] = {
    "InitPSubState",
    "TurnTowardsBeacon",
    "Rotate90",
    "Done"
};

static HSM_State_t CurrentState = InitPState;

static int RotateDir = 0;

ES_Event RunSHSM_LocateBeacon(ES_Event ThisEvent) {
    PRINT_TRACE();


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
                    Drive_SetMecanum(0, 0, -1000);
                    ES_Timer_InitTimer(MAIN_TIMER, 3600);
                    ThisEvent.EventType = ES_NO_EVENT;
                    break;

                case ES_TIMEOUT:
                    if (ThisEvent.EventParam == MAIN_TIMER) {
                        LowerBeaconThresh();
                        Drive_SetMecanum(0, 0, RotateDir == 0 ? 1000 : -1000);
                        RotateDir = 1 - RotateDir;
                        ES_Timer_InitTimer(MAIN_TIMER, 3600);
                        ThisEvent.EventType = ES_NO_EVENT;
                    }
                    // do something
                    break;

                case BEACON_DETECTED:
                    ES_Timer_InitTimer(MAIN_TIMER, 3600);
                    Drive_SetMecanum(0, 0, ThisEvent.EventParam == BeaconOnRight ? 800 : -800);
                    break;

                case BEACON_LOST:
                    ES_Timer_InitTimer(MAIN_TIMER, 3600);
                    Drive_SetMecanum(0, 0, ThisEvent.EventParam == BeaconOnRight ? 1000 : 1000);

                    break;

                case BEACON_CROSSED:
                    TRANSITION_TO(Rotate90, ES_NO_EVENT);
                    break;

            }
            break;

        case Rotate90:
            switch (ThisEvent.EventType) {
                case ES_ENTRY:
                    Drive_SetMecanum(0, 0, -1000);
                    ES_Timer_InitTimer(MAIN_TIMER, 750);
                    break;
                case ES_TIMEOUT:
                    TRANSITION_TO(Done, ES_NO_EVENT);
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

    // Execute transition cleanly if flagged
    if (makeTransition) {
        Drive_Stop();
        ES_Timer_StopTimer(MAIN_TIMER);
        RunSHSM_LocateBeacon(EXIT_EVENT);
        CurrentState = nextState;
        RunSHSM_LocateBeacon(ENTRY_EVENT);
    }

    ES_Tail();
    return ThisEvent;
}