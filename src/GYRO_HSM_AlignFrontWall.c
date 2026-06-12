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
 * 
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

#include <ES_Timers.h>

#include "BOARD.h"
#include "ES_Configure.h"
#include "ES_Framework.h"
#include "GYRO.h"

typedef enum {
    InitPSubState, Reverse, Foward, Done
} SHSM_State_t;

static const char *StateNames[] = {
    "InitPSubState", "Reverse", "Forward", "Done"
};

static SHSM_State_t CurrentState = InitPSubState;

ES_Event RunSHSM_AlignFrontWall(ES_Event ThisEvent) {
    PRINT_TRACE();


    uint8_t makeTransition = FALSE;
    SHSM_State_t nextState;

    ES_Tattle();

    switch (CurrentState) {
        case InitPSubState:
            if (ThisEvent.EventType == ES_EXIT) break;
            printf("E\n");
            fflush(stdout);
            TRANSITION_TO(Reverse, ES_NO_EVENT);
            break;
        case Reverse:
            switch (ThisEvent.EventType) {
                case ES_ENTRY:
                    Drive_SetMecanum(-850, 0, 0);
                    ES_Timer_InitTimer(MAIN_TIMER, 900);
                    ThisEvent.EventType = ES_NO_EVENT;
                    break;
                case ES_TIMEOUT:
                    if (ThisEvent.EventParam != MAIN_TIMER) {
                        printf("WRONG TIMER EXPIRED!\n");
                        break;
                    }
                    TRANSITION_TO(Foward, ES_NO_EVENT);
                    break;
                case ES_EXIT:
                    Drive_Stop();
                    break;
            }
            break;

        case Foward:
            switch (ThisEvent.EventType) {
                case ES_ENTRY:
                    Drive_SetMecanum(850, 0, 0);
                    break;
                case TAPE_DETECTED:
                    ES_Timer_StopTimer(MAIN_TIMER);
                    switch (ThisEvent.EventParam) {
                        case TAPE_FL:
                            printf(
                                    "FL Detected FR is %d\n",
                                    TapeService_IsOnTape(TAPE_FR)
                                    );
                            if (TapeService_IsOnTape(TAPE_FR)) {
                                TRANSITION_TO(Done, ES_NO_EVENT);
                                break;
                            }
                            Drive_SetMecanum(-200, 0, -650);
                            break;
                        case TAPE_FR:
                            printf(
                                    "FR Detected FL is %d\n",
                                    TapeService_IsOnTape(TAPE_FL)
                                    );
                            if (TapeService_IsOnTape(TAPE_FL)) {
                                TRANSITION_TO(Done, ES_NO_EVENT);
                                break;
                            }
                            Drive_SetMecanum(-200, 0, 650);
                            break;
                    }
                    ThisEvent.EventType = ES_NO_EVENT;
                    break;
                case TAPE_LOST:
                    switch (ThisEvent.EventParam) {
                        case TAPE_FL:
                        case TAPE_FR:
                            Drive_SetMecanum(800, 0, 0);
                            break;
                    }
                    break;
                    ThisEvent.EventType = ES_NO_EVENT;
                case ES_EXIT:
                    Drive_Stop();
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
        RunSHSM_AlignFrontWall(EXIT_EVENT);
        CurrentState = nextState;
        RunSHSM_AlignFrontWall(ENTRY_EVENT);
    }

    ES_Tail();
    return ThisEvent;
}