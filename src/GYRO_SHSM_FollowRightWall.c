#include <stdio.h>

#include "BOARD.h"
#include "ES_Configure.h"
#include "ES_Framework.h"
#include "GYRO.h"

typedef enum {
    InitPState,
    Right_ArcCW,
    Right_ArcCCW,
    Right_Reverse,
    Left_ArcCW,
    Left_ArcCCW,
    Left_Reverse,
    Done,

} SHSM_State_t;

static const char* StateNames[] = {
    "InitPSubState",
    "ArcCW",
    "ArcCCW",
    "Reverse",
    "Left_ArcCW",
    "Left_ArcCCW",
    "Left_Reverse",
    "Done"
};


static SHSM_State_t CurrentState = InitPState;
WallSide_t WallSide = RightWall;

void InitSHSM_FollowRightWall() {
    CurrentState = InitPState;

    printf("WallSide = %d\n", WallSide);
    fflush(stdout);
}

ES_Event RunSHSM_FollowRightWall(ES_Event ThisEvent) {
    PRINT_TRACE();


    uint8_t makeTransition = FALSE;
    SHSM_State_t nextState;

    switch (CurrentState) {
        case InitPState:
            switch (WallSide) {
                case RightWall: // Right Wall
                    if (ThisEvent.EventType != ES_EXIT) {
                        if (TapeService_IsOnTape(TAPE_B))
                            TRANSITION_TO(Right_ArcCW, ES_NO_EVENT);
                        else if (TapeService_IsOnTape(TAPE_FR))
                            TRANSITION_TO(Right_ArcCCW, ES_NO_EVENT);
                        else
                            TRANSITION_TO(Right_Reverse, ES_NO_EVENT);
                    }
                    break;
                case LeftWall: // Left Wall
                    if (ThisEvent.EventType != ES_EXIT) {
                        if (TapeService_IsOnTape(TAPE_B))
                            TRANSITION_TO(Left_ArcCCW, ES_NO_EVENT);
                        else if (TapeService_IsOnTape(TAPE_FL))
                            TRANSITION_TO(Left_ArcCW, ES_NO_EVENT);
                        else
                            TRANSITION_TO(Left_Reverse, ES_NO_EVENT);
                    }
                    break;
            }

            break;

        case Right_ArcCW:
            switch (ThisEvent.EventType) {
                case ES_ENTRY:
                    Drive_SetMecanum(-1000, 0, 100);
                    break;

                case TAPE_LOST:
                    if (ThisEvent.EventParam == TAPE_B)
                        TRANSITION_TO(Right_Reverse, ES_NO_EVENT);
                    break;

                case TAPE_DETECTED:
                    switch (ThisEvent.EventParam) {
                        case TAPE_BL:
                            TRANSITION_TO(Done, ES_NO_EVENT);
                            break;
                        case TAPE_R:
                            TRANSITION_TO(Right_ArcCCW, ES_NO_EVENT);
                            break;

                    }
                    break;

                case BUMP_PRESSED:
                    if (ThisEvent.EventParam == BUMP_BR || ThisEvent.EventParam == BUMP_BL) {

                        PostHSM((ES_Event) {
                            HSM_TRANSITION, 5
                        });
                    }
                    break;
            }
            break;

        case Left_ArcCCW:
            switch (ThisEvent.EventType) {
                case ES_ENTRY:
                    Drive_SetMecanum(-1000, 0, -100);
                    break;

                case TAPE_LOST:
                    if (ThisEvent.EventParam == TAPE_B)
                        TRANSITION_TO(Left_Reverse, ES_NO_EVENT);
                    break;

                case TAPE_DETECTED:
                    switch (ThisEvent.EventParam) {
                        case TAPE_BR:
                            TRANSITION_TO(Done, ES_NO_EVENT);
                            break;
                        case TAPE_L:
                            TRANSITION_TO(Left_ArcCW, ES_NO_EVENT);
                            break;

                    }
                    break;

                case BUMP_PRESSED:
                    if (ThisEvent.EventParam == BUMP_BR || ThisEvent.EventParam == BUMP_BL) {

                        PostHSM((ES_Event) {
                            HSM_TRANSITION, 5
                        });
                    }
                    break;
            }
            break;

        case Right_ArcCCW:
            switch (ThisEvent.EventType) {
                case ES_ENTRY:
                    Drive_SetMecanum(-1000, 0, -300);
                    break;

                case TAPE_LOST:
                    if (ThisEvent.EventParam == TAPE_R)
                        TRANSITION_TO(Right_Reverse, ES_NO_EVENT);
                    break;

                case TAPE_DETECTED:
                    switch (ThisEvent.EventParam) {
                        case TAPE_BL:
                            TRANSITION_TO(Done, ES_NO_EVENT);
                            break;
                        case TAPE_B:
                            TRANSITION_TO(Right_ArcCW, ES_NO_EVENT);
                            break;
                    }
                    break;

                case BUMP_PRESSED:
                    if (ThisEvent.EventParam == BUMP_BR || ThisEvent.EventParam == BUMP_BL) {

                        PostHSM((ES_Event) {
                            HSM_TRANSITION, 5
                        });
                    }
                    break;
            }
            break;

        case Left_ArcCW:
            switch (ThisEvent.EventType) {
                case ES_ENTRY:
                    Drive_SetMecanum(-1000, 0, 300);
                    break;

                case TAPE_LOST:
                    if (ThisEvent.EventParam == TAPE_L)
                        TRANSITION_TO(Left_Reverse, ES_NO_EVENT);
                    break;

                case TAPE_DETECTED:
                    switch (ThisEvent.EventParam) {
                        case TAPE_BR:
                            TRANSITION_TO(Done, ES_NO_EVENT);
                            break;
                        case TAPE_B:
                            TRANSITION_TO(Left_ArcCCW, ES_NO_EVENT);
                            break;
                    }
                    break;

                case BUMP_PRESSED:
                    if (ThisEvent.EventParam == BUMP_BR || ThisEvent.EventParam == BUMP_BL) {

                        PostHSM((ES_Event) {
                            HSM_TRANSITION, 5
                        });
                    }
                    break;
            }
            break;

        case Right_Reverse:
            switch (ThisEvent.EventType) {
                case ES_ENTRY:
                    Drive_SetMecanum(-1000, 0, 0);
                    break;

                case TAPE_DETECTED:
                    switch (ThisEvent.EventParam) {
                        case TAPE_B:
                            TRANSITION_TO(Right_ArcCW, ES_NO_EVENT);
                            break;
                        case TAPE_R:
                            TRANSITION_TO(Right_ArcCCW, ES_NO_EVENT);
                            break;
                        case TAPE_BL:
                            TRANSITION_TO(Done, ES_NO_EVENT);
                            break;
                    }
                    break;

                case BUMP_PRESSED:
                    if (ThisEvent.EventParam == BUMP_BR || ThisEvent.EventParam == BUMP_BL) {

                        PostHSM((ES_Event) {
                            HSM_TRANSITION, 5
                        });
                    }
                    break;
            }
            break;

        case Left_Reverse:
            switch (ThisEvent.EventType) {
                case ES_ENTRY:
                    Drive_SetMecanum(-1000, 0, 50);
                    break;

                case TAPE_DETECTED:
                    switch (ThisEvent.EventParam) {
                        case TAPE_B:
                            TRANSITION_TO(Left_ArcCCW, ES_NO_EVENT);
                            break;
                        case TAPE_L:
                            TRANSITION_TO(Left_ArcCW, ES_NO_EVENT);
                            break;
                        case TAPE_BR:
                            TRANSITION_TO(Done, ES_NO_EVENT);
                            break;
                    }
                    break;

                case BUMP_PRESSED:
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

    return ThisEvent;
}

/*******************************************************************************
 * PRIVATE FUNCTIONS                                                           *
 ******************************************************************************/
