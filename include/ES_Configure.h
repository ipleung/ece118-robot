/****************************************************************************
 ES_Configure.h - Tape + drive test harness (TapeService only)
 *****************************************************************************/

#ifndef CONFIGURE_H
#define CONFIGURE_H

#define USE_TATTLETALE_DISABLED

/* No battery sense on this robot: skip undervoltage lockout in AD.c */
#define IGNORE_BATTERY

/* When running this project as a standalone shootball test harness,
 * don't rely on the top-level HSM being present. */
#define SHOOT_BALL_TEST_NO_HSM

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

    // bump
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

static const char* EventNames[] __attribute__((unused)) = {
    "ES_NO_EVENT",    "ES_ERROR",        "ES_INIT",           "ES_ENTRY",
    "ES_EXIT",        "ES_KEYINPUT",     "ES_LISTEVENTS",     "ES_TIMEOUT",
    "ES_TIMERACTIVE", "ES_TIMERSTOPPED", "BATTERY_CONNECTED", "BATTERY_DISCONNECTED",
    "TAPE_DETECTED",  "TAPE_LOST",       "BUMP_PRESSED",      "BUMP_LOST",
    "BEACON_CROSSED", "BEACON_DETECTED", "BEACON_LOST",       "SHOOT_BALL",
    "SHOOT_BALL_DONE", "SHSM_DONE",      "HSM_TRANSITION",    "NUMBEROFEVENTS",
};

/****************************************************************************/
#define EVENT_CHECK_HEADER <GYRO_Eventchecker.h>
#define EVENT_CHECK_LIST CheckDriveKeys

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
#define TIMER7_RESP_FUNC TIMER_UNUSED
#define TIMER8_RESP_FUNC PostShootBall
#define TIMER9_RESP_FUNC PostShootBall
#define TIMER10_RESP_FUNC PostShootBall
#define TIMER11_RESP_FUNC PostHSM
#define TIMER12_RESP_FUNC PostHSM
#define TIMER13_RESP_FUNC PostHSM
#define TIMER14_RESP_FUNC PostHSM
#define TIMER15_RESP_FUNC TIMER_UNUSED

#define TAPE_SAMPLE_TIMER 1
// #define ADC_TIMER 2 ..

#define BEACON_STUB_TIMER 3
#define GYROS_EYES_TIMER 7
/* Timers dedicated to the shoot-ball FSM (wired to PostShootBall in ES_Configure.h) */
#define SHOOT_MAIN_TIMER 8
#define SHOOT_SECOND_TIMER 9
#define SHOOT_PERIOD_TIMER 10
// time for the POSTHSM
#define MAIN_TIMER 11
#define SECOND_TIMER 12
#define SHOOTING_PERIOD 13
#define ISZ_TOGGLE_FEED 14

/****************************************************************************/
#define MAX_NUM_SERVICES 8
#define NUM_SERVICES 2

/* slot 0 - tape */
#define SERV_0_HEADER "GYRO_TapeService.h"
#define SERV_0_INIT InitTapeService
#define SERV_0_RUN RunTapeService
#define SERV_0_QUEUE_SIZE 8

/* slot 1 - shoot-ball */
#define SERV_1_HEADER "GYRO_ShootBall.h"
#define SERV_1_INIT InitShootBall
#define SERV_1_RUN RunShootBall
#define SERV_1_QUEUE_SIZE 8

/****************************************************************************/
#define POST_KEY_FUNC ES_PostAll
#define NUM_DIST_LISTS 0

#endif /* CONFIGURE_H */