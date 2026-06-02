#ifndef GYRO_SHOOTBALL_H
#define GYRO_SHOOTBALL_H

#include "ES_Configure.h"
#include "ES_Framework.h"


uint8_t InitShootBall(uint8_t Priority);
uint8_t PostShootBall(ES_Event ThisEvent);
ES_Event RunShootBall(ES_Event ThisEvent);

#endif /* GYRO_SHOOTBALL_H */
