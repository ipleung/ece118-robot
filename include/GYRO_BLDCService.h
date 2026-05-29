#ifndef BLDCService_H  // <- This should be changed to your own guard on both
#define BLDCService_H  //    of these lines


/*******************************************************************************
 * PUBLIC #INCLUDES                                                            *
 ******************************************************************************/

#include "ES_Configure.h"   // defines ES_Event, INIT_EVENT, ENTRY_EVENT, and EXIT_EVENT

/*******************************************************************************
 * PUBLIC #DEFINES                                                             *
 ******************************************************************************/
/* Motor channel IDs passed to BLDC_SetMotor() --------------------------------*/
#define MOTOR_1     1
#define MOTOR_2     2
 
/* PWM pulse widths (µs) ------------------------------------------------------
 * Standard RC / BLDC ESC convention:
 *   1000 µs = full reverse,  1500 µs = neutral,  2000 µs = full forward      */
#define BLDC_PULSE_BACKWARD   1000u   /* full reverse                          */
#define BLDC_PULSE_NEUTRAL    1500u   /* stop / neutral / arm point            */
#define BLDC_PULSE_FORWARD    2000u   /* full forward                          */
 
/* ES_Event.EventParam values sent with BLDC_CMD events ----------------------*/
#define BLDC_FORWARD    0x01u
#define BLDC_STOP       0x02u
#define BLDC_BACKWARD   0x03u


/*******************************************************************************
 * PUBLIC TYPEDEFS                                                             *
 ******************************************************************************/

 /* The service reuses ES_Event with EventType = BLDC_CMD (defined in
 * ES_Configure.h) and packs motor + direction into EventParam:
 *
 *   Bits [15:8]  = motor channel (MOTOR_1 or MOTOR_2)
 *   Bits  [7:0]  = direction     (BLDC_FORWARD / BLDC_STOP / BLDC_BACKWARD)
 *
 * Helper macro to build the param:                                            */
#define BLDC_MAKE_PARAM(motor, dir)   (((uint16_t)(motor) << 8) | (uint8_t)(dir))
#define BLDC_PARAM_MOTOR(param)       (((param) >> 8) & 0xFF)
#define BLDC_PARAM_DIR(param)         ((param) & 0xFF)

/*******************************************************************************
 * PUBLIC FUNCTION PROTOTYPES                                                  *
 ******************************************************************************/

 
/**
 * @Function InitBLDCService(uint8_t Priority)
 * @param    Priority – ES_Framework service priority slot
 * @return   TRUE on success, FALSE otherwise
 * @brief    Initialises RC_Servo hardware (TIMER4), arms both motor channels
 *           to neutral (1500 µs), and posts ES_INIT into the service queue.
 *           Must be called once before any other BLDC function.
 */
uint8_t InitBLDCService(uint8_t Priority);
 
/**
 * @Function PostBLDCService(ES_Event ThisEvent)
 * @param    ThisEvent – event to enqueue (typically EventType = BLDC_CMD)
 * @return   TRUE on success, FALSE otherwise
 * @brief    Thin wrapper around ES_PostToService() for this service's queue.
 */
uint8_t PostBLDCService(ES_Event ThisEvent);
 
/**
 * @Function RunBLDCService(ES_Event ThisEvent)
 * @param    ThisEvent – event dequeued by the framework
 * @return   ES_Event  – ES_NO_EVENT if consumed, otherwise an error event
 * @brief    Event handler.  On BLDC_CMD it calls BLDC_SetMotor() to update
 *           the PWM pulse for the requested motor and direction.
 */
ES_Event RunBLDCService(ES_Event ThisEvent);
 
/**
 * @Function BLDC_SetMotor(uint8_t motor, uint8_t direction)
 * @param    motor     – MOTOR_1 or MOTOR_2
 * @param    direction – BLDC_FORWARD, BLDC_STOP, or BLDC_BACKWARD
 * @return   SUCCESS (0) or ERROR (-1)
 * @brief    Directly sets the PWM pulse width for one motor channel.
 *           Can be called from outside the service if preferred.
 */
int8_t BLDC_SetMotor(uint8_t motor, uint8_t direction);
 
/**
 * @Function BLDC_GetDirection(uint8_t motor)
 * @param    motor – MOTOR_1 or MOTOR_2
 * @return   BLDC_FORWARD, BLDC_STOP, BLDC_BACKWARD, or ERROR if invalid
 * @brief    Returns the last commanded direction for the given motor.
 */
int8_t BLDC_GetDirection(uint8_t motor);



#endif /* BLDCService_H */

