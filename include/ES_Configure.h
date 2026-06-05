/****************************************************************************
 ES_Configure.h - Sluggers Droid HSM, 3 services (Keyboard, Tape, AutoRobot)
 *****************************************************************************/

#ifndef CONFIGURE_H
#define CONFIGURE_H

//#define USE_TATTLETALE

/****************************************************************************/

/* Event types */
typedef enum {
    ES_NO_EVENT,
    ES_ERROR,
    ES_INIT,
    ES_ENTRY,
    ES_EXIT,
    ES_KEYINPUT,
    ES_LISTEVENTS,
    ES_TIMEOUT,
    ES_TIMERACTIVE,
    ES_TIMERSTOPPED,

    BATTERY_CONNECTED,
    BATTERY_DISCONNECTED,

    /* tape */
    TAPE_DETECTED,
    TAPE_LOST,

    /* bump */ 
    BUMP_PRESSED,
    BUMP_LOST,

    /* beacon (stubbed inside FindStartSubHSM for now) */
    BEACON_CROSSED,
    BEACON_DETECTED,
    BEACON_LOST,

    /* shoot-ball service */
    SHOOT_BALL,
    SHOOT_BALL_DONE,

    /* HSM completion events */
    SHSM_DONE,
    HSM_TRANSITION,

    NUMBEROFEVENTS,
} ES_EventTyp_t;

static const char *EventNames[] __attribute__((unused)) = {
    "ES_NO_EVENT",
    "ES_ERROR",
    "ES_INIT",
    "ES_ENTRY",
    "ES_EXIT",
    "ES_KEYINPUT",
    "ES_LISTEVENTS",
    "ES_TIMEOUT",
    "ES_TIMERACTIVE",
    "ES_TIMERSTOPPED",
    "BATTERY_CONNECTED",
    "BATTERY_DISCONNECTED",
    "TAPE_DETECTED",
    "TAPE_LOST",
    "BUMP_PRESSED",
    "BUMP_LOST",
    "BEACON_CROSSED",
    "BEACON_DETECTED",
    "BEACON_LOST",
    "SHSM_DONE",
    "HSM_TRANSITION",
    "NUMBEROFEVENTS",
};

/****************************************************************************/
#define EVENT_CHECK_HEADER <GYRO.h>
#define EVENT_CHECK_LIST SampleADCPins

/****************************************************************************/
/* Timer wiring
 *   Timer 0: top-level HSM (general use)
 *   Timer 1: TapeService 2ms sample
 *   Timer 2: unused (was beacon)
 *   Timer 3: FindStart beacon stub
 *   Timer 4: FindStart backup duration
 *   Timer 5: FindFrontEdge recovery
 *   Timer 6: FindFrontEdge tick (50ms re-check)
 */
#define TIMER_UNUSED ((pPostFunc)0)
#define TIMER0_RESP_FUNC PostHSM
#define TIMER1_RESP_FUNC PostTapeService
#define TIMER2_RESP_FUNC TIMER_UNUSED
#define TIMER3_RESP_FUNC PostHSM
#define TIMER4_RESP_FUNC PostHSM
#define TIMER5_RESP_FUNC PostHSM
#define TIMER6_RESP_FUNC PostHSM
#define TIMER7_RESP_FUNC PostGyrosEyes
#define TIMER8_RESP_FUNC PostShootBall
#define TIMER9_RESP_FUNC PostShootBall
#define TIMER10_RESP_FUNC PostShootBall
#define TIMER11_RESP_FUNC PostHSM
#define TIMER12_RESP_FUNC PostHSM
#define TIMER13_RESP_FUNC TIMER_UNUSED
#define TIMER14_RESP_FUNC TIMER_UNUSED
#define TIMER15_RESP_FUNC TIMER_UNUSED

#define TAPE_SAMPLE_TIMER 1
#define ADC_TIMER 2

#define BEACON_STUB_TIMER 3

#define GYROS_EYES_TIMER 7

/* Timers dedicated to the shoot-ball FSM (wired to PostShootBall in ES_Configure.h) */
#define SHOOT_MAIN_TIMER 8
#define SHOOT_SECOND_TIMER 9
#define SHOOT_PERIOD_TIMER 10

#define MAIN_TIMER 11
#define SECOND_TIMER 12
#define ISZ_TOGGLE_FEED 14



/****************************************************************************/
#define MAX_NUM_SERVICES 8
#define NUM_SERVICES 4

/* slot 0 - keyboard, lowest priority */
#define SERV_0_HEADER "ES_KeyboardInput.h"
#define SERV_0_INIT InitKeyboardInput
#define SERV_0_RUN RunKeyboardInput
#define SERV_0_QUEUE_SIZE 9

/* slot 1 - tape */
#if NUM_SERVICES > 1
#define SERV_1_HEADER "GYRO_TapeService.h"
#define SERV_1_INIT InitTapeService
#define SERV_1_RUN RunTapeService
#define SERV_1_QUEUE_SIZE 8
#endif

/* slot 2 - top-level HSM */
#if NUM_SERVICES > 2
#define SERV_2_HEADER "GYRO_HSM.h"
#define SERV_2_INIT InitHSM
#define SERV_2_RUN RunHSM
#define SERV_2_QUEUE_SIZE 16
#endif

#if NUM_SERVICES > 3
#define SERV_3_HEADER "GYRO_ShootBall.h"
#define SERV_3_INIT InitShootBall
#define SERV_3_RUN RunShootBall
#define SERV_3_QUEUE_SIZE 3
#endif
#if NUM_SERVICES > 4
#define SERV_4_HEADER "TestService.h"
#define SERV_4_INIT TestServiceInit
#define SERV_4_RUN TestServiceRun
#define SERV_4_QUEUE_SIZE 3
#endif
#if NUM_SERVICES > 5
#define SERV_5_HEADER "TestService.h"
#define SERV_5_INIT TestServiceInit
#define SERV_5_RUN TestServiceRun
#define SERV_5_QUEUE_SIZE 3
#endif
#if NUM_SERVICES > 6
#define SERV_6_HEADER "TestService.h"
#define SERV_6_INIT TestServiceInit
#define SERV_6_RUN TestServiceRun
#define SERV_6_QUEUE_SIZE 3
#endif
#if NUM_SERVICES > 7
#define SERV_7_HEADER "TestService.h"
#define SERV_7_INIT TestServiceInit
#define SERV_7_RUN TestServiceRun
#define SERV_7_QUEUE_SIZE 3
#endif

/****************************************************************************/
#define POST_KEY_FUNC ES_PostAll
#define NUM_DIST_LISTS 0

#endif /* CONFIGURE_H */