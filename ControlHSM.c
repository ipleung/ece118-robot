#include "ControlHSM.h"
#include <stdint.h>
#include <stdbool.h>
#include "ES_Configure.h"



// State variable definition
ControlHSMState_t CurrentState = InitPState;
uint8_t MyPriority;

// --- State Name Array (Optional but kept for structure) ---
const char *StateNames[] = {
	"InitPState",
	"State_FindStart",
	"State_GotoSideWall",
	"State_FollowSideWall",
	"State_AvoidObstacle",
	"State_FindEnd",
    "FinishedState"
};


/**
 * @Function InitControlHSM(uint8_t Priority)
 * @brief Initializes the ControlHSM.
 */
uint8_t InitControlHSM(uint8_t Priority)
{
    MyPriority = Priority;
    // put us into the Initial PseudoState
    CurrentState = InitPState;
    // post the initial transition event
    if (ES_PostToService(MyPriority, INIT_EVENT) == TRUE) {
        return TRUE;
    } else {
        return FALSE;
    }
}

/**
 * @Function PostControlHSM(ES_Event Event)
 * @brief Posts an event to the ControlHSM queue.
 */
uint8_t PostControlHSM(ES_Event Event)
{
    return ES_PostToService(MyPriority, Event);
}

/**
 * @Function RunControlHSM(ES_Event Event)
 * @brief Implements the entire Control HSM logic.
 * @note This function orchestrates the transitions between all sub-states.
 */
ES_Event RunControlHSM(ES_Event Event)
{
    uint8_t makeTransition = FALSE;
    ControlHSMState_t nextState = CurrentState;
    ES_Event propagatedEvent = Event;

    ES_Tattle(); // trace call stack

    // --- State Logic Dispatch ---
    switch (CurrentState) {

    case InitPState: // Initial Pseudo State
        if (Event.EventType == ES_INIT)
        {
            // 1. Initialize all sub-state machines
            // Assuming a function exists to initialize all sub-HSMs, similar to InitTemplateSubHSM()
            // For now, we'll assume calling a consolidated initialization function.
            // If you have a specific initialization function, please replace this line.
            // InitAllSubHSMs(); 
            
            // 2. Transition to the first active state
            nextState = State_FindStart;
            makeTransition = TRUE;
            // Consume the ES_INIT event type, as it's just a trigger.
            propagatedEvent.EventType = ES_NO_EVENT; 
            ES_Tail(); 
            // Fall through to transition handling below
        }
        break;

    case State_FindStart:
        // Run the sub-state machine for FindStart.
        // It handles its own internal logic and returns an event if a transition is needed.
        propagatedEvent = RunFindStart(propagatedEvent);

        // Check if FindStart determined the next major state transition
        if (propagatedEvent.EventType == EVENT_GO_TO_SIDE_WALL) // Example event returned by FindStart
        {
            nextState = State_GotoSideWall;
            makeTransition = TRUE;
            // The event is consumed as the transition itself is the signal.
        }
        break;

    case State_GotoSideWall:
        // Run the sub-state machine for GotoSideWall.
        propagatedEvent = RunGotoSideWall(propagatedEvent);
        
        // Check if GotoSideWall finished its task and moved to the next logical state
        if (propagatedEvent.EventType == EVENT_SUCCESS_GOTO_SIDE_WALL) // Example transition signal
        {
            nextState = State_FollowSideWall;
            makeTransition = TRUE;
        }
        break;

    case State_FollowSideWall:
        // Run the sub-state machine for FollowSideWall.
        propagatedEvent = RunFollowSideWall(propagatedEvent);

        // Check if following the wall determines the next action
        if (propagatedEvent.EventType == EVENT_WALL_LOST) // Example signal
        {
            nextState = State_AvoidObstacle;
            makeTransition = TRUE;
        }
        break;

    case State_AvoidObstacle:
        // Run the sub-state machine for AvoidObstacle.
        propagatedEvent = RunAvoidObstacle(propagatedEvent);

        // Check if obstacle avoidance is complete and we can proceed
        if (propagatedEvent.EventType == EVENT_OBSTACLE_CLEARED) // Example signal
        {
            nextState = State_FindEnd;
            makeTransition = TRUE;
        }
        break;

    case State_FindEnd:
        // Run the sub-state machine for FindEnd.
        propagatedEvent = RunFindEnd(propagatedEvent);

        // Check if the end goal has been reached
        if (propagatedEvent.EventType == EVENT_END_TARGET_REACHED) // Example signal
        {
            nextState = FinishedState;
            makeTransition = TRUE;
            // If the end is reached, we might also want to post a final event.
        }
        break;
        
    case FinishedState:
        // In the finished state, only respond to explicit reset events.
        if (Event.EventType == ES_RESET)
        {
             // Reset logic here
             nextState = InitPState;
             makeTransition = TRUE;
        }
        break;

    default:
        // Unhandled state
        break;
    } // end switch on Current State

    // --- Transition Handling ---
    if (makeTransition == TRUE) {
        // Exit current state
        ES_Event exitEvent = RunControlHSM(EXIT_EVENT); // Note: Recursive call pattern from template
        
        // Change state
        CurrentState = nextState;
        
        // Enter new state
        ES_Event entryEvent = RunControlHSM(ENTRY_EVENT); // Note: Recursive call pattern from template
        
        // The event that caused the transition (propagatedEvent) is now handled or consumed.
        return ES_NO_EVENT; 
    }

    // If no transition occurred, propagate the event or return the resulting event.
    return propagatedEvent;
}


/*******************************************************************************
 * PRIVATE FUNCTION PROTOTYPES (For sub-HSMs)
 ************************************************************
 * Note: These must match the actual function signatures in your sub-state headers.
 * ES_Event RunFindStart(ES_Event Event);
 * ES_Event RunGotoSideWall(ES_Event Event);
 * ES_Event RunFollowSideWall(ES_Event Event);
 * ES_Event RunAvoidObstacle(ES_Event Event);
 * ES_Event RunFindEnd(ES_Event Event);
 ************************************************************/
// Add prototypes here if needed, or rely on header includes.