/*
 * File: FollowAvoidObjectSubHSM.h
 * Author: J. Edward Carryer
 * Modified: Gabriel H Elkaim and Soja-Marie Morgens
 */

#ifndef SUB_FOLLOWAVOIDOBJECT_HSM_H
#define SUB_FOLLOWAVOIDOBJECT_HSM_H

#include "ES_Configure.h"
#include "ES_Framework.h"

uint8_t InitFollowAvoidObjectSubHSM(void);
ES_Event RunFollowAvoidObjectSubHSM(ES_Event ThisEvent);

#endif
