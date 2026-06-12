#ifndef GYRO_H
#define GYRO_H

#include <GYRO_HSM.h>
#include <GYRO_Drive.h>
#include <GYRO_TapeService.h>
#include <GYRO_Eventchecker.h>
#include "GYRO_ShootBall.h"
#include <GYRO_EyesService.h>
#include <GYRO_Tests.h>

#define EVENT_NO_EVENT (ES_Event){ES_NO_EVENT, 0}
#define EVENT_INIT (ES_Event){ES_INIT, 0}

#define TRANSITION_TO(targetState, eventType) \
    do { \
        nextState = (targetState); \
        makeTransition = TRUE; \
        ThisEvent.EventType = (eventType); \
    } while(0)

#define SHSM_DONE() PostHSM((ES_Event) {SHSM_DONE, 0})

#define ENABLE_PRINT_TRACE
#ifdef ENABLE_PRINT_TRACE

#define PRINT_TRACE() do { \
    printf("%s: %s %s %d\n", __FILE__, StateNames[CurrentState], EventNames[ThisEvent.EventType], ThisEvent.EventParam); \
    fflush(stdout); \
} while(0)

#else
#define PRINT_TRACE() ((void)0)
#endif

// #define debug

#endif