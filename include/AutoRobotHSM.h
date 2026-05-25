#ifndef AUTOROBOTHSM_H
#define AUTOROBOTHSM_H

#include "ES_Configure.h"
#include "ES_Events.h"

uint8_t  InitAutoRobotHSM(uint8_t Priority);
uint8_t  PostAutoRobotHSM(ES_Event ThisEvent);
ES_Event RunAutoRobotHSM(ES_Event ThisEvent);

#endif /* AUTOROBOTHSM_H */