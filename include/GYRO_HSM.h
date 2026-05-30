#ifndef GYRO_HSM_H
#define GYRO_HSM_H

#include <stdint.h>
#include <xc.h>

#include "ES_Configure.h"
#include "ES_Events.h"

///////////////////////////
// HSM Service functions //
///////////////////////////

uint8_t InitHSM(uint8_t Priority);
uint8_t PostHSM(ES_Event ThisEvent);
ES_Event RunHSM(ES_Event ThisEvent);

///////////////////
// Locate Beacon //
///////////////////

ES_Event RunSHSM_LocateBeacon(ES_Event ThisEvent);

//////////////////////
// Align Front Wall //
//////////////////////

ES_Event RunSHSM_AlignFrontWall(ES_Event ThisEvent);

////////////////////
// Align Top Wall //
////////////////////

ES_Event RunSHSM_FollowFrontWall(ES_Event ThisEvent);

///////////////////////
// Follow Right Wall //
///////////////////////

ES_Event RunSHSM_FollowRightWall(ES_Event ThisEvent);

//////////////
// Maneuver //
//////////////

ES_Event RunSHSM_Maneuver(ES_Event ThisEvent);



////////////////////////
// Launch  Balls      //
////////////////////////

ES_Event RunShootingTestSubHSM(ES_Event ThisEvent);

// uint8_t  InitFollowAvoidObjectSubHSM(void);
// ES_Event RunFollowAvoidObjectSubHSM(ES_Event ThisEvent);

#endif /* AUTOROBOTHSM_H */