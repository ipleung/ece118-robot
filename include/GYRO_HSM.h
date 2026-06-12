#ifndef GYRO_HSM_H
#define GYRO_HSM_H

#include "ES_Configure.h"
#include "ES_Events.h"
#include <xc.h>
#include <stdint.h>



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

void InitSHSM_FollowRightWall();

ES_Event RunSHSM_FollowRightWall(ES_Event ThisEvent);

//////////////
// Maneuver //
//////////////

void InitSHSM_Maneuver();

ES_Event RunSHSM_Maneuver(ES_Event ThisEvent);


//
//uint8_t  InitFollowAvoidObjectSubHSM(void);
//ES_Event RunFollowAvoidObjectSubHSM(ES_Event ThisEvent);


////////////////////////
// Line Up In the ISZ //
////////////////////////

ES_Event RunSHSM_AlignISZ(ES_Event ThisEvent);

////////////////////////
// Launch Steel Balls //
////////////////////////




// 







#endif /* AUTOROBOTHSM_H */