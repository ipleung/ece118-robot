//#include <stdio.h>
//#include "BOARD.h"
//#include "ES_Configure.h"
//#include "ES_Framework.h"
//#include "GYRO.h"
//
//#define K_TRANS 0.4f
//#define K_ROT 0.3f
//
//typedef enum {
//    InitPSubState,
//    // line following and adjustments
//    followLine, // default following state
//    RecoverCW, // recover clockwise
//    RecoverCCW, // recover counterclockwise
//    // object avoidance and recovery
//    AvoidDown, // go around object
//    AvoidForward, // go above object
//    AboidBack, // go back to line
//
//} TopWallAlignState_t;
//
//static const char* StateNames[] = {
//    "InitPSubState", //
//    "followLine", //
//    "RecoverCW", //
//    "RecoverCCW", //
//};
//
//static TopWallAlignState_t CurrentState = InitPSubState;
//static uint8_t MyPriority;
//
//uint8_t InitSHSM_FollowTopWall(void) {
//    ES_Event returnEvent;
//
//    CurrentState = InitPSubState;
//    returnEvent = RunSHSM_FollowTopWall(INIT_EVENT);
//    if (returnEvent.EventType == ES_NO_EVENT) {
//        return TRUE;
//    }
//    return FALSE;
//}
//
//ES_Event RunSHSM_FollowTopWall(ES_Event ThisEvent) {
//    uint8_t makeTransition = FALSE; // use to flag transition
//    TopWallAlignState_t nextState; // <- change type to correct enum
//
//    ES_Tattle(); // trace call stack
//
//    switch (CurrentState) {
//        case InitPSubState: // If current state is initial Psedudo State
//            if (ThisEvent.EventType == ES_INIT) // only respond to ES_Init
//            {
//                // Transition logic from Initial Pseudo-State
//                // Attempt to enter the first active state (SearchingForLine)
//                TRANSITION_TO(followLine, ES_NO_EVENT);
//            }
//            break;
//        case followLine:
//            switch (ThisEvent.EventType) {
//                case ES_ENTRY:
//                    Drive_SetMecanum(1000, 0, 0);
//                    ThisEvent.EventType = ES_NO_EVENT;
//                    break;
//                case TAPE_DETECTED:
//                    switch (ThisEvent.EventParam) {
//                        case TAPE_FR:
//                            TRANSITION_TO(RecoverCCW, ES_NO_EVENT);
//                            break;
//                        case TAPE_R:
//                            TRANSITION_TO(RecoverCW, ES_NO_EVENT);
//                            break;
//                    }
//                    break;
//                case ES_EXIT:
//                    Drive_SetMecanum(0, 0, 0);
//                    ThisEvent.EventType = ES_NO_EVENT;
//                    break;
//            }
//            break;
//
//        case RecoverCW:
//            if (ThisEvent.EventType == ES_ENTRY) {
//                // init timer for holding the turn (optional)
//                // start turning
//                Drive_SetMecanum(0, 1000, 600);
//                ThisEvent.EventType = ES_NO_EVENT;
//            } else if (ThisEvent.EventType == TAPE_LOST) { // do check for timer
//                // end the timer event (if needed)
//                // stop the turn
//                TRANSITION_TO(followLine, ES_NO_EVENT);
//            } else if (ThisEvent.EventType == ES_EXIT) {
//                Drive_SetMecanum(0, 0, 0);
//                ThisEvent.EventType = ES_NO_EVENT;
//            }
//            break;
//
//        case RecoverCCW:
//            if (ThisEvent.EventType == ES_ENTRY) {
//                // init timer for holding the turn (optional)
//                // start turning
//                Drive_SetMecanum(0, 1000, -600);
//                ThisEvent.EventType = ES_NO_EVENT;
//            } else if (ThisEvent.EventType == TAPE_LOST) {
//                // Check specifically if the loss occurred on the front right sensor
//                if (ThisEvent.EventParam == TAPE_FR) {
//                    // Action: Stop the turn and transition to followLine state
//                    TRANSITION_TO(followLine, ES_NO_EVENT);
//                }
//            } else if (ThisEvent.EventType == ES_EXIT) {
//                Drive_SetMecanum(0, 0, 0);
//                ThisEvent.EventType = ES_NO_EVENT;
//            }
//            break;
//
//        default: // all unhandled states fall into here
//            break;
//    } // end switch on Current State
//
//    if (makeTransition ==
//            TRUE) { // making a state transition, send EXIT and ENTRY
//        // 1. Exit current state
//        RunSHSM_FollowTopWall(EXIT_EVENT);
//        // 2. Change state
//        CurrentState = nextState;
//        // 3. Enter new state
//        RunSHSM_FollowTopWall(ENTRY_EVENT);
//    }
//
//    ES_Tail(); // trace call stack end
//    return ThisEvent;
//}
//
///*******************************************************************************
// * PRIVATE FUNCTIONS                                                           *
// ******************************************************************************/
