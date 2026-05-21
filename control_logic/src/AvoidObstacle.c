/*
 * File: AvoidObstacle.c
 * Author: Generated from template
 * Modified: [Your Name]
 *
 * Template file for AvoidObstacle SubState Machine.
 */

/*******************************************************************************
 * MODULE #INCLUDE                                                             *
 ******************************************************************************/

#include "ES_Configure.h"
#include "ES_Framework.h"
#include "BOARD.h"
#include "AvoidObstacle.h"
#include "TemplateSubHSM.h"

/*****************************************************************************************
 * MODULE #DEFINES                                                                        *
 ************************************************************************************/
typedef enum {
    InitPSubState,
    SubFirstState,
} AvoidObstacleState_t;

static const char *StateNames[] = {
	"InitPSubState",
	"SubFirstState",
};

/*****************************************************************************************
 * PRIVATE FUNCTION PROTOTYPES                                                          *
 *******************************************************************************************/
// Prototypes for private functions related to AvoidObstacle

// Initial state/variable declarations
static AvoidObstacleState_t CurrentState = InitPSubState; // Example state variable
static uint8_t MyPriority;


/****************************************************************************************
 * PUBLIC FUNCTIONS                                                                        *
 ******************************************************************************************/

/**
 * @Function InitAvoidObstacle(void)
 * @brief Initializes the AvoidObstacle state machine.
 */
uint8_t InitAvoidObstacle(void)
{
    ES_Event returnEvent;

    CurrentState = InitPSubState;
    returnEvent = RunTemplateSubHSM(INIT_EVENT);
    if (returnEvent.EventType == ES_NO_EVENT) {
        return TRUE;
    }
    return FALSE;
}

/**
 * @Function RunAvoidObstacle(ES_Event ThisEvent)
 * @brief Handles all events for the AvoidObstacle state machine.
 * @param ThisEvent The incoming event.
 * @return ES_Event The event to pass up or ES_NO_EVENT.
 */
ES_Event RunAvoidObstacle(ES_Event ThisEvent)
{
    // Implementation of the state machine logic
    // Use switch statement based on CurrentState
    
    // Example transition logic placeholder:
    if (ThisEvent.EventType == ES_INIT) {
        // Transition from initial pseudo-state to first actual state
    }

    // ... state machine logic ...

    // Return event, possibly after calling EXIT/ENTRY events if transition occurs
    return ThisEvent;
}


/*
 * PRIVATE FUNCTIONS
 * ... existing code ...
*/