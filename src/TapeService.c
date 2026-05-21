#include "BOARD.h"
#include <ES_Configure.h>
#include "ES_Framework.h"
#include "IO_Ports.h"
#include "TapeService.h"
#include <stdio.h>

#define POST_TAPE_EVENT(ev)    PostTapeService(ev)

#define TAPE_SAMPLE_MS 2
#define TAPE_DEBOUNCE_COUNT 3
#define TAPE_ACTIVE_LEVEL  1

#define TAPE_SAMPLE_TIMER 1

//Set up the 10 sensor pins as inputs
static void     ConfigurePins(void);
// Read one sensor's pin right now. Returns 1 if on tape, 0 if not.
static uint8_t  ReadSensorRaw(uint8_t which);
//Sample all 10 sensors, run them through the debouncer, post events, called every TAPE_SAMPLE_MS milliseconds by a timer.
static void     SampleAllSensors(void);



// The ES_Framework assigns each service a priority number. 
static uint8_t MyPriority;

// rawState[i] = the most recent raw sample of sensor i (1 = on tape).
static uint8_t rawState[NUMBER_OF_TAPESENSORS];

// TAPE_DEBOUNCE_COUNT we trust the reading enough to commit it.
static uint8_t streakCount[NUMBER_OF_TAPESENSORS];

static uint8_t debouncedState[NUMBER_OF_TAPESENSORS];


uint8_t InitTapeService(uint8_t Priority)
{
    ES_Event ThisEvent;
    uint8_t i;
 
    MyPriority = Priority;
 
    ConfigurePins();
 
    // Seed the debounce arrays with the current reading of each sensor.
    for (i = 0; i < NUMBER_OF_TAPESENSORS; ++i) {
        uint8_t s = ReadSensorRaw(i);
        rawState[i]       = s;
        debouncedState[i] = s;
        streakCount[i]    = TAPE_DEBOUNCE_COUNT;
    }

    ES_Timer_InitTimer(TAPE_SAMPLE_TIMER, TAPE_SAMPLE_MS);
    ThisEvent.EventType = ES_INIT;

    if (ES_PostToService(MyPriority, ThisEvent) == TRUE) {
        return TRUE;
    } else {
        return FALSE;
    }
}

uint8_t PostTapeService(ES_Event ThisEvent)
{
    return ES_PostToService(MyPriority, ThisEvent);
}

ES_Event RunTapeService(ES_Event ThisEvent)
{
    ES_Event ReturnEvent;
    ReturnEvent.EventType = ES_NO_EVENT;  // no event 
 
    switch (ThisEvent.EventType) {
 
    case ES_INIT:
        break;
 
    case ES_TIMEOUT:
        // Timer expires 
        if (ThisEvent.EventParam == TAPE_SAMPLE_TIMER) {
            SampleAllSensors();
            // reset timers every 2ms
            ES_Timer_InitTimer(TAPE_SAMPLE_TIMER, TAPE_SAMPLE_MS);
        }
        break;
    default:
        break;
    }
 
    return ReturnEvent;
}

// returns 1 if sensor `which` is currently on tape, 0 if not.
uint8_t TapeService_IsOnTape(TapeSensorIndex_t which)
{
    if ((uint8_t)which >= NUMBER_OF_TAPESENSORS) return 0;
    return debouncedState[(uint8_t)which];
}

// Returns a 10-bit bitmask bit N is set if sensor N is on tape.
uint16_t TapeService_GetMask(void)
{
    uint16_t mask = 0;
    uint8_t i;
    for (i = 0; i < NUMBER_OF_TAPESENSORS; ++i) {
        if (debouncedState[i]) mask |= (1u << i);
    }
    return mask;
}

// Returns 1 if ANY sensor is currently on tape. 0 if no sensors are on tape.
uint8_t TapeService_AnyOnTape(void)
{
    uint8_t i;
    for (i = 0; i < NUMBER_OF_TAPESENSORS; ++i) {
        if (debouncedState[i]) return 1;
    }
    return 0;
}

static void ConfigurePins(void)
{
    PORTV03_TRIS = 1;   // Sensor 0   TAPE_FRONT_LEFT
    PORTV04_TRIS = 1;   // Sensor 1   TAPE_FRONT_1
    PORTV05_TRIS = 1;   // Sensor 2   TAPE_FRONT_RIGHT
    PORTV06_TRIS = 1;   // Sensor 3   TAPE_LEFT
    PORTV07_TRIS = 1;   // Sensor 4   TAPE_LEFT_REAR
    PORTV08_TRIS = 1;   // Sensor 5   TAPE_RIGHT
    PORTW03_TRIS = 1;   // Sensor 6   TAPE_RIGHT_REAR
    PORTW04_TRIS = 1;   // Sensor 7   TAPE_REAR
}



static uint8_t ReadSensorRaw(uint8_t which)
{
    uint8_t pin = 0;
 
    switch (which) {
        case 0: pin = (PORTV03_BIT) ? 1 : 0; break;
        case 1: pin = (PORTV04_BIT) ? 1 : 0; break;
        case 2: pin = (PORTV05_BIT) ? 1 : 0; break;
        case 3: pin = (PORTV06_BIT) ? 1 : 0; break;
        case 4: pin = (PORTV07_BIT) ? 1 : 0; break;
        case 5: pin = (PORTV08_BIT) ? 1 : 0; break;
        case 6: pin = (PORTW03_BIT) ? 1 : 0; break;
        case 7: pin = (PORTW04_BIT) ? 1 : 0; break;
        case 8: pin = (PORTW05_BIT) ? 1 : 0; break;
        case 9: pin = (PORTW06_BIT) ? 1 : 0; break;
        default: return 0;  
    }
 
#if TAPE_ACTIVE_LEVEL == 1
    return pin;          // HIGH pin = on tape 
#else
    return pin ? 0 : 1;  // LOW pin = on tape 
#endif
}


static void SampleAllSensors(void)
{
    static uint8_t anyOnTapePrev = 0;
 
    uint8_t anyOnTapeNow = 0;
    uint8_t i;
 
    for (i = 0; i < NUMBER_OF_TAPESENSORS; ++i) {
        uint8_t sample = ReadSensorRaw(i);
 
        // Debouncer step 
        if (sample == rawState[i]) {
            // Same reading as last time increase the streak 
            if (streakCount[i] < TAPE_DEBOUNCE_COUNT) {
                streakCount[i]++;
            }
        } else {
            // Reading flipped the previous streak is broken. 
            // Remember the new raw value and restart counting at 1.
            rawState[i] = sample;
            streakCount[i] = 1;
        }
 
        // Commit step 
        if (streakCount[i] >= TAPE_DEBOUNCE_COUNT &&
            rawState[i] != debouncedState[i])
        {
            ES_Event ev;
            debouncedState[i] = rawState[i];  
 
            // Choose event type based on which direction we transitioned.
            ev.EventType  = debouncedState[i] ? TAPE_DETECTED : TAPE_LOST;
            ev.EventParam = (uint16_t)i;
            POST_TAPE_EVENT(ev);
        }
         if (debouncedState[i]) {
            anyOnTapeNow = 1;
        }
    }
    if (anyOnTapeNow != anyOnTapePrev) {
        ES_Event ev;
        ev.EventType  = anyOnTapeNow ? TAPE_ANY : TAPE_NONE;
        ev.EventParam = TapeService_GetMask();
        POST_TAPE_EVENT(ev);
        anyOnTapePrev = anyOnTapeNow;
    }
}
