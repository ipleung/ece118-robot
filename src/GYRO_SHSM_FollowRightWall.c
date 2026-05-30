#include <stdio.h>

#include "BOARD.h"
#include "ES_Configure.h"
#include "ES_Framework.h"
#include "GYRO.h"

typedef enum {
    InitPState,
    ArcCW,
    ArcCCW,
    Reverse,
    Done,

} SHSM_State_t;

static const char* StateNames[] = {
    "InitPSubState",
    "ArcCW",
    "ArcCCW",
    "Reverse",
    "Done"
};

static SHSM_State_t CurrentState = InitPState;

ES_Event RunSHSM_FollowRightWall(ES_Event ThisEvent) {
    uint8_t makeTransition = FALSE;
    SHSM_State_t nextState;

    ES_Tattle();

    if (ThisEvent.EventType == BUMP_PRESSED) {
        uint16_t eventParam = ThisEvent.EventParam;

    }


    switch (CurrentState) {
        case InitPState:
            if (ThisEvent.EventType != ES_EXIT) {
                TRANSITION_TO(Done, ES_NO_EVENT);
                printf("ENTERED INTO DONE\n");
                fflush(stdout);

                if (TapeService_IsOnTape(TAPE_B))
                    TRANSITION_TO(ArcCW, ES_NO_EVENT);
                else if (TapeService_IsOnTape(TAPE_FR))
                    TRANSITION_TO(ArcCCW, ES_NO_EVENT);
                else
                    TRANSITION_TO(Reverse, ES_NO_EVENT);
            }
            break;

        case ArcCW:
            switch (ThisEvent.EventType) {
                case ES_ENTRY:
                    printf("ARC CW\n");
                    fflush(stdout);
                    Drive_SetMecanum(-850, 0, 100);
                    break;

                case TAPE_LOST:
                    if (ThisEvent.EventParam == TAPE_B)
                        TRANSITION_TO(Reverse, ES_NO_EVENT);
                    break;

                case TAPE_DETECTED:
                    switch (ThisEvent.EventParam) {
                        case TAPE_BL:
                            TRANSITION_TO(Done, ES_NO_EVENT);
                            break;
                        case TAPE_R:
                            TRANSITION_TO(ArcCCW, ES_NO_EVENT);
                            break;

                    }
                    break;

                case BUMP_PRESSED:
                    printf("%d ja\n", ThisEvent.EventParam);
                    fflush(stdout);
                    if (ThisEvent.EventParam == BUMP_BR || ThisEvent.EventParam == BUMP_BL) {

                        PostHSM((ES_Event) {
                            HSM_TRANSITION, 5
                        });
                    }
                    break;
            }
            break;

        case ArcCCW:
            switch (ThisEvent.EventType) {
                case ES_ENTRY:
                    Drive_SetMecanum(-850, 0, -300);
                    break;

                case TAPE_LOST:
                    if (ThisEvent.EventParam == TAPE_R)
                        TRANSITION_TO(Reverse, ES_NO_EVENT);
                    break;

                case TAPE_DETECTED:
                    switch (ThisEvent.EventParam) {
                        case TAPE_BL:
                            TRANSITION_TO(Done, ES_NO_EVENT);
                            break;
                        case TAPE_B:
                            TRANSITION_TO(ArcCW, ES_NO_EVENT);
                            break;
                    }
                    break;

                case BUMP_PRESSED:
                    printf("%d ja\n", ThisEvent.EventParam);
                    fflush(stdout);
                    if (ThisEvent.EventParam == BUMP_BR || ThisEvent.EventParam == BUMP_BL) {

                        PostHSM((ES_Event) {
                            HSM_TRANSITION, 5
                        });
                    }
                    break;
            }
            break;

        case Reverse:
            switch (ThisEvent.EventType) {
                case ES_ENTRY:
                    Drive_SetMecanum(-850, 0, 0);
                    break;

                case TAPE_DETECTED:
                    switch (ThisEvent.EventParam) {
                        case TAPE_B:
                            TRANSITION_TO(ArcCW, ES_NO_EVENT);
                            break;
                        case TAPE_R:
                            TRANSITION_TO(ArcCCW, ES_NO_EVENT);
                            break;
                        case TAPE_BL:
                            TRANSITION_TO(Done, ES_NO_EVENT);
                            break;
                    }
                    break;

                case BUMP_PRESSED:
                    printf("%d ja\n", ThisEvent.EventParam);
                    fflush(stdout);
                    if (ThisEvent.EventParam == BUMP_BR || ThisEvent.EventParam == BUMP_BL) {

                        PostHSM((ES_Event) {
                            HSM_TRANSITION, 5
                        });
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
        Drive_Stop();
        RunSHSM_FollowRightWall(EXIT_EVENT);
        CurrentState = nextState;
        RunSHSM_FollowRightWall(ENTRY_EVENT);
    }

    ES_Tail(); // trace call stack end
    return ThisEvent;
}

/*******************************************************************************
 * PRIVATE FUNCTIONS                                                           *
 ******************************************************************************/
