#
# Generated Makefile - do not edit!
#
# Edit the Makefile in the project folder instead (../Makefile). Each target
# has a -pre and a -post target defined where you can add customized code.
#
# This makefile implements configuration specific macros and targets.


# Include project Makefile
ifeq "${IGNORE_LOCAL}" "TRUE"
# do not include local makefile. User is passing all local related variables already
else
include Makefile
# Include makefile containing local settings
ifeq "$(wildcard nbproject/Makefile-local-default.mk)" "nbproject/Makefile-local-default.mk"
include nbproject/Makefile-local-default.mk
endif
endif

# Environment
MKDIR=gnumkdir -p
RM=rm -f 
MV=mv 
CP=cp 

# Macros
CND_CONF=default
ifeq ($(TYPE_IMAGE), DEBUG_RUN)
IMAGE_TYPE=debug
OUTPUT_SUFFIX=elf
DEBUGGABLE_SUFFIX=elf
FINAL_IMAGE=${DISTDIR}/template.X.${IMAGE_TYPE}.${OUTPUT_SUFFIX}
else
IMAGE_TYPE=production
OUTPUT_SUFFIX=hex
DEBUGGABLE_SUFFIX=elf
FINAL_IMAGE=${DISTDIR}/template.X.${IMAGE_TYPE}.${OUTPUT_SUFFIX}
endif

ifeq ($(COMPARE_BUILD), true)
COMPARISON_BUILD=-mafrlcsj
else
COMPARISON_BUILD=
endif

# Object Directory
OBJECTDIR=build/${CND_CONF}/${IMAGE_TYPE}

# Distribution Directory
DISTDIR=dist/${CND_CONF}/${IMAGE_TYPE}

# Source Files Quoted if spaced
SOURCEFILES_QUOTED_IF_SPACED=../../src/GYRO_HSM.c ../../src/GYRO_HSM_LocateBeacon.c ../../src/GYRO_HSM_FollowFrontWall.c ../../src/GYRO_HSM_AlignFrontWall.c ../../src/GYRO_SHSM_FollowRightWall.c ../../src/GYRO_SHSM_Maneuver.c ../../src/GYRO_SHSM_AlignISZ.c ../../ece118-library/src/AD.c ../../ece118-library/src/BOARD.c ../../ece118-library/src/ES_CheckEvents.c ../../ece118-library/src/ES_Framework.c ../../ece118-library/src/ES_KeyboardInput.c ../../ece118-library/src/ES_PostList.c ../../ece118-library/src/ES_Queue.c ../../ece118-library/src/ES_TattleTale.c ../../ece118-library/src/ES_Timers.c ../../ece118-library/src/IO_Ports.c ../../ece118-library/src/LED.c ../../ece118-library/src/pwm.c ../../ece118-library/src/RC_Servo.c ../../ece118-library/src/serial.c ../../ece118-library/src/timers.c ../../src/GYRO_Drive.c ../../src/GYRO_TapeService.c ../../src/GYRO_EventChecker.c ../../src/GYRO.c ../../src/GYRO_EyesService.c ../../ece118-library/include/GYRO_Tests.c ../../src/GYRO_ShootBall.c

# Object Files Quoted if spaced
OBJECTFILES_QUOTED_IF_SPACED=${OBJECTDIR}/_ext/1445274692/GYRO_HSM.o ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_LocateBeacon.o ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_FollowFrontWall.o ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_AlignFrontWall.o ${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_FollowRightWall.o ${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_Maneuver.o ${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_AlignISZ.o ${OBJECTDIR}/_ext/2091811436/AD.o ${OBJECTDIR}/_ext/2091811436/BOARD.o ${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o ${OBJECTDIR}/_ext/2091811436/ES_Framework.o ${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o ${OBJECTDIR}/_ext/2091811436/ES_PostList.o ${OBJECTDIR}/_ext/2091811436/ES_Queue.o ${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o ${OBJECTDIR}/_ext/2091811436/ES_Timers.o ${OBJECTDIR}/_ext/2091811436/IO_Ports.o ${OBJECTDIR}/_ext/2091811436/LED.o ${OBJECTDIR}/_ext/2091811436/pwm.o ${OBJECTDIR}/_ext/2091811436/RC_Servo.o ${OBJECTDIR}/_ext/2091811436/serial.o ${OBJECTDIR}/_ext/2091811436/timers.o ${OBJECTDIR}/_ext/1445274692/GYRO_Drive.o ${OBJECTDIR}/_ext/1445274692/GYRO_TapeService.o ${OBJECTDIR}/_ext/1445274692/GYRO_EventChecker.o ${OBJECTDIR}/_ext/1445274692/GYRO.o ${OBJECTDIR}/_ext/1445274692/GYRO_EyesService.o ${OBJECTDIR}/_ext/1154595928/GYRO_Tests.o ${OBJECTDIR}/_ext/1445274692/GYRO_ShootBall.o
POSSIBLE_DEPFILES=${OBJECTDIR}/_ext/1445274692/GYRO_HSM.o.d ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_LocateBeacon.o.d ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_FollowFrontWall.o.d ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_AlignFrontWall.o.d ${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_FollowRightWall.o.d ${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_Maneuver.o.d ${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_AlignISZ.o.d ${OBJECTDIR}/_ext/2091811436/AD.o.d ${OBJECTDIR}/_ext/2091811436/BOARD.o.d ${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o.d ${OBJECTDIR}/_ext/2091811436/ES_Framework.o.d ${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o.d ${OBJECTDIR}/_ext/2091811436/ES_PostList.o.d ${OBJECTDIR}/_ext/2091811436/ES_Queue.o.d ${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o.d ${OBJECTDIR}/_ext/2091811436/ES_Timers.o.d ${OBJECTDIR}/_ext/2091811436/IO_Ports.o.d ${OBJECTDIR}/_ext/2091811436/LED.o.d ${OBJECTDIR}/_ext/2091811436/pwm.o.d ${OBJECTDIR}/_ext/2091811436/RC_Servo.o.d ${OBJECTDIR}/_ext/2091811436/serial.o.d ${OBJECTDIR}/_ext/2091811436/timers.o.d ${OBJECTDIR}/_ext/1445274692/GYRO_Drive.o.d ${OBJECTDIR}/_ext/1445274692/GYRO_TapeService.o.d ${OBJECTDIR}/_ext/1445274692/GYRO_EventChecker.o.d ${OBJECTDIR}/_ext/1445274692/GYRO.o.d ${OBJECTDIR}/_ext/1445274692/GYRO_EyesService.o.d ${OBJECTDIR}/_ext/1154595928/GYRO_Tests.o.d ${OBJECTDIR}/_ext/1445274692/GYRO_ShootBall.o.d

# Object Files
OBJECTFILES=${OBJECTDIR}/_ext/1445274692/GYRO_HSM.o ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_LocateBeacon.o ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_FollowFrontWall.o ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_AlignFrontWall.o ${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_FollowRightWall.o ${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_Maneuver.o ${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_AlignISZ.o ${OBJECTDIR}/_ext/2091811436/AD.o ${OBJECTDIR}/_ext/2091811436/BOARD.o ${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o ${OBJECTDIR}/_ext/2091811436/ES_Framework.o ${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o ${OBJECTDIR}/_ext/2091811436/ES_PostList.o ${OBJECTDIR}/_ext/2091811436/ES_Queue.o ${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o ${OBJECTDIR}/_ext/2091811436/ES_Timers.o ${OBJECTDIR}/_ext/2091811436/IO_Ports.o ${OBJECTDIR}/_ext/2091811436/LED.o ${OBJECTDIR}/_ext/2091811436/pwm.o ${OBJECTDIR}/_ext/2091811436/RC_Servo.o ${OBJECTDIR}/_ext/2091811436/serial.o ${OBJECTDIR}/_ext/2091811436/timers.o ${OBJECTDIR}/_ext/1445274692/GYRO_Drive.o ${OBJECTDIR}/_ext/1445274692/GYRO_TapeService.o ${OBJECTDIR}/_ext/1445274692/GYRO_EventChecker.o ${OBJECTDIR}/_ext/1445274692/GYRO.o ${OBJECTDIR}/_ext/1445274692/GYRO_EyesService.o ${OBJECTDIR}/_ext/1154595928/GYRO_Tests.o ${OBJECTDIR}/_ext/1445274692/GYRO_ShootBall.o

# Source Files
SOURCEFILES=../../src/GYRO_HSM.c ../../src/GYRO_HSM_LocateBeacon.c ../../src/GYRO_HSM_FollowFrontWall.c ../../src/GYRO_HSM_AlignFrontWall.c ../../src/GYRO_SHSM_FollowRightWall.c ../../src/GYRO_SHSM_Maneuver.c ../../src/GYRO_SHSM_AlignISZ.c ../../ece118-library/src/AD.c ../../ece118-library/src/BOARD.c ../../ece118-library/src/ES_CheckEvents.c ../../ece118-library/src/ES_Framework.c ../../ece118-library/src/ES_KeyboardInput.c ../../ece118-library/src/ES_PostList.c ../../ece118-library/src/ES_Queue.c ../../ece118-library/src/ES_TattleTale.c ../../ece118-library/src/ES_Timers.c ../../ece118-library/src/IO_Ports.c ../../ece118-library/src/LED.c ../../ece118-library/src/pwm.c ../../ece118-library/src/RC_Servo.c ../../ece118-library/src/serial.c ../../ece118-library/src/timers.c ../../src/GYRO_Drive.c ../../src/GYRO_TapeService.c ../../src/GYRO_EventChecker.c ../../src/GYRO.c ../../src/GYRO_EyesService.c ../../ece118-library/include/GYRO_Tests.c ../../src/GYRO_ShootBall.c



CFLAGS=
ASFLAGS=
LDLIBSOPTIONS=

############# Tool locations ##########################################
# If you copy a project from one host to another, the path where the  #
# compiler is installed may be different.                             #
# If you open this project with MPLAB X in the new host, this         #
# makefile will be regenerated and the paths will be corrected.       #
#######################################################################
# fixDeps replaces a bunch of sed/cat/printf statements that slow down the build
FIXDEPS=fixDeps

.build-conf:  ${BUILD_SUBPROJECTS}
ifneq ($(INFORMATION_MESSAGE), )
	@echo $(INFORMATION_MESSAGE)
endif
	${MAKE}  -f nbproject/Makefile-default.mk ${DISTDIR}/template.X.${IMAGE_TYPE}.${OUTPUT_SUFFIX}

MP_PROCESSOR_OPTION=32MX320F128H
MP_LINKER_FILE_OPTION=,--script="..\..\ece118-library\bootloader\bootloader320.ld"
# ------------------------------------------------------------------------------------
# Rules for buildStep: assemble
ifeq ($(TYPE_IMAGE), DEBUG_RUN)
else
endif

# ------------------------------------------------------------------------------------
# Rules for buildStep: assembleWithPreprocess
ifeq ($(TYPE_IMAGE), DEBUG_RUN)
else
endif

# ------------------------------------------------------------------------------------
# Rules for buildStep: compile
ifeq ($(TYPE_IMAGE), DEBUG_RUN)
${OBJECTDIR}/_ext/1445274692/GYRO_HSM.o: ../../src/GYRO_HSM.c  .generated_files/flags/default/d462dbb232e0596c87be5031c4c85116ccf25784 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_HSM.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_HSM.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_HSM.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_HSM.o ../../src/GYRO_HSM.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/GYRO_HSM_LocateBeacon.o: ../../src/GYRO_HSM_LocateBeacon.c  .generated_files/flags/default/4f9e6c480c69bb85640bf90d063f7efb1c5b136f .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_LocateBeacon.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_LocateBeacon.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_HSM_LocateBeacon.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_LocateBeacon.o ../../src/GYRO_HSM_LocateBeacon.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/GYRO_HSM_FollowFrontWall.o: ../../src/GYRO_HSM_FollowFrontWall.c  .generated_files/flags/default/89dd2d76591a3712d3e9f1a7f16c0155f23c128c .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_FollowFrontWall.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_FollowFrontWall.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_HSM_FollowFrontWall.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_FollowFrontWall.o ../../src/GYRO_HSM_FollowFrontWall.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/GYRO_HSM_AlignFrontWall.o: ../../src/GYRO_HSM_AlignFrontWall.c  .generated_files/flags/default/be6b102db0c7103daae26278492e015ea02f142a .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_AlignFrontWall.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_AlignFrontWall.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_HSM_AlignFrontWall.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_AlignFrontWall.o ../../src/GYRO_HSM_AlignFrontWall.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_FollowRightWall.o: ../../src/GYRO_SHSM_FollowRightWall.c  .generated_files/flags/default/b17605ab319106a79b2745f24f4ae49a5c87fd5a .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_FollowRightWall.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_FollowRightWall.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_FollowRightWall.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_FollowRightWall.o ../../src/GYRO_SHSM_FollowRightWall.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_Maneuver.o: ../../src/GYRO_SHSM_Maneuver.c  .generated_files/flags/default/225936876bf798f291b64e24ee94698ed7d58bfd .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_Maneuver.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_Maneuver.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_Maneuver.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_Maneuver.o ../../src/GYRO_SHSM_Maneuver.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_AlignISZ.o: ../../src/GYRO_SHSM_AlignISZ.c  .generated_files/flags/default/14e2972c1250cb5c9d536b42b2ee7f7bee5f2fd4 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_AlignISZ.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_AlignISZ.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_AlignISZ.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_AlignISZ.o ../../src/GYRO_SHSM_AlignISZ.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/AD.o: ../../ece118-library/src/AD.c  .generated_files/flags/default/81969752abe9e563e68aec7bc69ba35dab081209 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/AD.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/AD.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/AD.o.d" -o ${OBJECTDIR}/_ext/2091811436/AD.o ../../ece118-library/src/AD.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/BOARD.o: ../../ece118-library/src/BOARD.c  .generated_files/flags/default/a2d9252973ff5af04218b2644dd5081c27a9395 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/BOARD.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/BOARD.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/BOARD.o.d" -o ${OBJECTDIR}/_ext/2091811436/BOARD.o ../../ece118-library/src/BOARD.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o: ../../ece118-library/src/ES_CheckEvents.c  .generated_files/flags/default/10eb4d722ec73022b9e4c5dde3435089698b04c4 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o ../../ece118-library/src/ES_CheckEvents.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_Framework.o: ../../ece118-library/src/ES_Framework.c  .generated_files/flags/default/a523ee6251030260688de4cd67389c260794ff3c .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_Framework.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_Framework.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_Framework.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_Framework.o ../../ece118-library/src/ES_Framework.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o: ../../ece118-library/src/ES_KeyboardInput.c  .generated_files/flags/default/27065fa9add1d9180ae03deb66b44ade866db4e9 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o ../../ece118-library/src/ES_KeyboardInput.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_PostList.o: ../../ece118-library/src/ES_PostList.c  .generated_files/flags/default/8d3aaaa2fe4ecfe0b9df25c081e584975aaf3c17 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_PostList.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_PostList.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_PostList.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_PostList.o ../../ece118-library/src/ES_PostList.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_Queue.o: ../../ece118-library/src/ES_Queue.c  .generated_files/flags/default/4b3afe650afe477aabfca12c37a3a18450bab523 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_Queue.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_Queue.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_Queue.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_Queue.o ../../ece118-library/src/ES_Queue.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o: ../../ece118-library/src/ES_TattleTale.c  .generated_files/flags/default/3da5547b10aa262464045fac0e51130be61561b6 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o ../../ece118-library/src/ES_TattleTale.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_Timers.o: ../../ece118-library/src/ES_Timers.c  .generated_files/flags/default/8118e86eceb4ed0e16f5e83aad78a90569238987 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_Timers.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_Timers.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_Timers.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_Timers.o ../../ece118-library/src/ES_Timers.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/IO_Ports.o: ../../ece118-library/src/IO_Ports.c  .generated_files/flags/default/dccdc4cd724e3eea1d5b8625f4ca376745999c91 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/IO_Ports.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/IO_Ports.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/IO_Ports.o.d" -o ${OBJECTDIR}/_ext/2091811436/IO_Ports.o ../../ece118-library/src/IO_Ports.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/LED.o: ../../ece118-library/src/LED.c  .generated_files/flags/default/aeed64b0df400e974893f28591a9353b6c75dbee .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/LED.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/LED.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/LED.o.d" -o ${OBJECTDIR}/_ext/2091811436/LED.o ../../ece118-library/src/LED.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/pwm.o: ../../ece118-library/src/pwm.c  .generated_files/flags/default/85b34072c8ef1e8359a7fbab9cf90de6e3e6c747 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/pwm.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/pwm.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/pwm.o.d" -o ${OBJECTDIR}/_ext/2091811436/pwm.o ../../ece118-library/src/pwm.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/RC_Servo.o: ../../ece118-library/src/RC_Servo.c  .generated_files/flags/default/6c74493f2b49881d2bba3a21de6eec1c78558824 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/RC_Servo.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/RC_Servo.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/RC_Servo.o.d" -o ${OBJECTDIR}/_ext/2091811436/RC_Servo.o ../../ece118-library/src/RC_Servo.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/serial.o: ../../ece118-library/src/serial.c  .generated_files/flags/default/bb438b197712edc6d99965cf339c98c612d1a6b2 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/serial.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/serial.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/serial.o.d" -o ${OBJECTDIR}/_ext/2091811436/serial.o ../../ece118-library/src/serial.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/timers.o: ../../ece118-library/src/timers.c  .generated_files/flags/default/5a344bfb99b02d938d7d53863fe535fda49d65aa .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/timers.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/timers.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/timers.o.d" -o ${OBJECTDIR}/_ext/2091811436/timers.o ../../ece118-library/src/timers.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/GYRO_Drive.o: ../../src/GYRO_Drive.c  .generated_files/flags/default/70a112c48f73e5b6f3b2c1f63d2defb5ecdc6291 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_Drive.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_Drive.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_Drive.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_Drive.o ../../src/GYRO_Drive.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/GYRO_TapeService.o: ../../src/GYRO_TapeService.c  .generated_files/flags/default/38a1bdda5ba43ded0a396215ea9c936f04379209 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_TapeService.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_TapeService.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_TapeService.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_TapeService.o ../../src/GYRO_TapeService.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/GYRO_EventChecker.o: ../../src/GYRO_EventChecker.c  .generated_files/flags/default/f6c4fff517ddd3d70cd16913750e1e5d15f7b5b9 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_EventChecker.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_EventChecker.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_EventChecker.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_EventChecker.o ../../src/GYRO_EventChecker.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/GYRO.o: ../../src/GYRO.c  .generated_files/flags/default/3ef3db3b39aff3db65c2a88fde79f5742455487f .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO.o ../../src/GYRO.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/GYRO_EyesService.o: ../../src/GYRO_EyesService.c  .generated_files/flags/default/4f1eaf9cd34a5b5cb37984b0cd0aa7b30ca3204e .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_EyesService.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_EyesService.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_EyesService.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_EyesService.o ../../src/GYRO_EyesService.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1154595928/GYRO_Tests.o: ../../ece118-library/include/GYRO_Tests.c  .generated_files/flags/default/1da3de478eca4a400c4d7619426826b5b7afed36 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1154595928" 
	@${RM} ${OBJECTDIR}/_ext/1154595928/GYRO_Tests.o.d 
	@${RM} ${OBJECTDIR}/_ext/1154595928/GYRO_Tests.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/1154595928/GYRO_Tests.o.d" -o ${OBJECTDIR}/_ext/1154595928/GYRO_Tests.o ../../ece118-library/include/GYRO_Tests.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/GYRO_ShootBall.o: ../../src/GYRO_ShootBall.c  .generated_files/flags/default/9653b35c5b6b351fdb1e9a0f78fa9b72b687d985 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_ShootBall.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_ShootBall.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_ShootBall.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_ShootBall.o ../../src/GYRO_ShootBall.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
else
${OBJECTDIR}/_ext/1445274692/GYRO_HSM.o: ../../src/GYRO_HSM.c  .generated_files/flags/default/81c31c4d9c9362efaad3c7558c31bd37739cbb12 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_HSM.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_HSM.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_HSM.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_HSM.o ../../src/GYRO_HSM.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/GYRO_HSM_LocateBeacon.o: ../../src/GYRO_HSM_LocateBeacon.c  .generated_files/flags/default/95fbb572e852d31400c21c2c702a2f7f752de830 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_LocateBeacon.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_LocateBeacon.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_HSM_LocateBeacon.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_LocateBeacon.o ../../src/GYRO_HSM_LocateBeacon.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/GYRO_HSM_FollowFrontWall.o: ../../src/GYRO_HSM_FollowFrontWall.c  .generated_files/flags/default/d7b3f80489b39c2bf8f84c7363184db1a7ffc367 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_FollowFrontWall.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_FollowFrontWall.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_HSM_FollowFrontWall.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_FollowFrontWall.o ../../src/GYRO_HSM_FollowFrontWall.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/GYRO_HSM_AlignFrontWall.o: ../../src/GYRO_HSM_AlignFrontWall.c  .generated_files/flags/default/7464ff321ffa9a114fe8747008e8f8d7f11d5edd .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_AlignFrontWall.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_AlignFrontWall.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_HSM_AlignFrontWall.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_AlignFrontWall.o ../../src/GYRO_HSM_AlignFrontWall.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_FollowRightWall.o: ../../src/GYRO_SHSM_FollowRightWall.c  .generated_files/flags/default/da445a1d3d081540de03ff0c5d735189b883bbe5 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_FollowRightWall.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_FollowRightWall.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_FollowRightWall.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_FollowRightWall.o ../../src/GYRO_SHSM_FollowRightWall.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_Maneuver.o: ../../src/GYRO_SHSM_Maneuver.c  .generated_files/flags/default/f4f7ff74e7e6eaa9255d1e8ac1d24404803f2458 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_Maneuver.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_Maneuver.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_Maneuver.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_Maneuver.o ../../src/GYRO_SHSM_Maneuver.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_AlignISZ.o: ../../src/GYRO_SHSM_AlignISZ.c  .generated_files/flags/default/6fc70502ebc0f88e36cbad67f500ce180842c598 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_AlignISZ.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_AlignISZ.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_AlignISZ.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_AlignISZ.o ../../src/GYRO_SHSM_AlignISZ.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/AD.o: ../../ece118-library/src/AD.c  .generated_files/flags/default/ad6896321b104827767a3ac7a3fccb318320132b .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/AD.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/AD.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/AD.o.d" -o ${OBJECTDIR}/_ext/2091811436/AD.o ../../ece118-library/src/AD.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/BOARD.o: ../../ece118-library/src/BOARD.c  .generated_files/flags/default/3110bd2e85431ee4021294213bd220605f8fdddd .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/BOARD.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/BOARD.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/BOARD.o.d" -o ${OBJECTDIR}/_ext/2091811436/BOARD.o ../../ece118-library/src/BOARD.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o: ../../ece118-library/src/ES_CheckEvents.c  .generated_files/flags/default/9c9270f8c0988231b64a88bb7ca9bb91d0930802 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o ../../ece118-library/src/ES_CheckEvents.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_Framework.o: ../../ece118-library/src/ES_Framework.c  .generated_files/flags/default/1e33686b9ddc6ca0b909b9943d4ddc80c25167a7 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_Framework.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_Framework.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_Framework.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_Framework.o ../../ece118-library/src/ES_Framework.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o: ../../ece118-library/src/ES_KeyboardInput.c  .generated_files/flags/default/bae63d60f18f3115abcc45134078a0025f75fb77 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o ../../ece118-library/src/ES_KeyboardInput.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_PostList.o: ../../ece118-library/src/ES_PostList.c  .generated_files/flags/default/69407f1adf66d11d4e9591aa4dd906ad3bcac74d .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_PostList.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_PostList.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_PostList.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_PostList.o ../../ece118-library/src/ES_PostList.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_Queue.o: ../../ece118-library/src/ES_Queue.c  .generated_files/flags/default/334b5403685487f121ce677998ea5ad3084630 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_Queue.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_Queue.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_Queue.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_Queue.o ../../ece118-library/src/ES_Queue.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o: ../../ece118-library/src/ES_TattleTale.c  .generated_files/flags/default/1c261a0dcaf2dffa222dc08b2f6519297cb80552 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o ../../ece118-library/src/ES_TattleTale.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_Timers.o: ../../ece118-library/src/ES_Timers.c  .generated_files/flags/default/8fdf5e0da1d2b8dddfee7910db7056bdfbeeacf4 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_Timers.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_Timers.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_Timers.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_Timers.o ../../ece118-library/src/ES_Timers.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/IO_Ports.o: ../../ece118-library/src/IO_Ports.c  .generated_files/flags/default/a54283cafd05d75486f7282bd49b6757319db4a3 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/IO_Ports.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/IO_Ports.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/IO_Ports.o.d" -o ${OBJECTDIR}/_ext/2091811436/IO_Ports.o ../../ece118-library/src/IO_Ports.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/LED.o: ../../ece118-library/src/LED.c  .generated_files/flags/default/82cb0f5e5a2d7779d92e87629bf38a58c3ffdb69 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/LED.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/LED.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/LED.o.d" -o ${OBJECTDIR}/_ext/2091811436/LED.o ../../ece118-library/src/LED.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/pwm.o: ../../ece118-library/src/pwm.c  .generated_files/flags/default/6448d6d275bfdcae717675396985c2edbc498b50 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/pwm.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/pwm.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/pwm.o.d" -o ${OBJECTDIR}/_ext/2091811436/pwm.o ../../ece118-library/src/pwm.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/RC_Servo.o: ../../ece118-library/src/RC_Servo.c  .generated_files/flags/default/e425eea9a30a2bbe14114a68953520d85b0f8cf4 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/RC_Servo.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/RC_Servo.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/RC_Servo.o.d" -o ${OBJECTDIR}/_ext/2091811436/RC_Servo.o ../../ece118-library/src/RC_Servo.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/serial.o: ../../ece118-library/src/serial.c  .generated_files/flags/default/563096dfe49512ad129c4e7ebde16bade795aea6 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/serial.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/serial.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/serial.o.d" -o ${OBJECTDIR}/_ext/2091811436/serial.o ../../ece118-library/src/serial.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/timers.o: ../../ece118-library/src/timers.c  .generated_files/flags/default/4b982907bc364b9f4cd96d639f9bb2d6ceda73ef .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/timers.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/timers.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/timers.o.d" -o ${OBJECTDIR}/_ext/2091811436/timers.o ../../ece118-library/src/timers.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/GYRO_Drive.o: ../../src/GYRO_Drive.c  .generated_files/flags/default/f0ca44e665ebc8ca3f4dd771297c34dadadcdb6c .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_Drive.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_Drive.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_Drive.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_Drive.o ../../src/GYRO_Drive.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/GYRO_TapeService.o: ../../src/GYRO_TapeService.c  .generated_files/flags/default/7f61ddfb6fc28493b3d726fe28429c6a9a1547b8 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_TapeService.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_TapeService.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_TapeService.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_TapeService.o ../../src/GYRO_TapeService.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/GYRO_EventChecker.o: ../../src/GYRO_EventChecker.c  .generated_files/flags/default/9f67b65fc6bc039e77d28c58aa91427cfeccbfaf .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_EventChecker.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_EventChecker.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_EventChecker.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_EventChecker.o ../../src/GYRO_EventChecker.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/GYRO.o: ../../src/GYRO.c  .generated_files/flags/default/f6c6592f49df5c886ec27ec81a74d338eaeb430a .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO.o ../../src/GYRO.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/GYRO_EyesService.o: ../../src/GYRO_EyesService.c  .generated_files/flags/default/531da8a02e5958a09c4b1886db084e7a1c522e57 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_EyesService.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_EyesService.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_EyesService.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_EyesService.o ../../src/GYRO_EyesService.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1154595928/GYRO_Tests.o: ../../ece118-library/include/GYRO_Tests.c  .generated_files/flags/default/ca6bac731d1f444f3c222a0a14ec5da81043d37b .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1154595928" 
	@${RM} ${OBJECTDIR}/_ext/1154595928/GYRO_Tests.o.d 
	@${RM} ${OBJECTDIR}/_ext/1154595928/GYRO_Tests.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/1154595928/GYRO_Tests.o.d" -o ${OBJECTDIR}/_ext/1154595928/GYRO_Tests.o ../../ece118-library/include/GYRO_Tests.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/GYRO_ShootBall.o: ../../src/GYRO_ShootBall.c  .generated_files/flags/default/b59d98f822e4499743664d53f58636526cb80c8b .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_ShootBall.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_ShootBall.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_ShootBall.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_ShootBall.o ../../src/GYRO_ShootBall.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
endif

# ------------------------------------------------------------------------------------
# Rules for buildStep: compileCPP
ifeq ($(TYPE_IMAGE), DEBUG_RUN)
else
endif

# ------------------------------------------------------------------------------------
# Rules for buildStep: link
ifeq ($(TYPE_IMAGE), DEBUG_RUN)
${DISTDIR}/template.X.${IMAGE_TYPE}.${OUTPUT_SUFFIX}: ${OBJECTFILES}  nbproject/Makefile-${CND_CONF}.mk    ../../ece118-library/bootloader/bootloader320.ld
	@${MKDIR} ${DISTDIR} 
	${MP_CC} $(MP_EXTRA_LD_PRE) -g -mdebugger -D__MPLAB_DEBUGGER_SIMULATOR=1 -mprocessor=$(MP_PROCESSOR_OPTION)  -o ${DISTDIR}/template.X.${IMAGE_TYPE}.${OUTPUT_SUFFIX} ${OBJECTFILES_QUOTED_IF_SPACED}          -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)      -Wl,--defsym=__MPLAB_BUILD=1$(MP_EXTRA_LD_POST)$(MP_LINKER_FILE_OPTION),--defsym=__MPLAB_DEBUG=1,--defsym=__DEBUG=1,-D=__DEBUG_D,--defsym=__MPLAB_DEBUGGER_SIMULATOR=1,--defsym=_min_heap_size=0,--gc-sections,--no-code-in-dinit,--no-dinit-in-serial-mem,-Map="${DISTDIR}/${PROJECTNAME}.${IMAGE_TYPE}.map",--memorysummary,${DISTDIR}/memoryfile.xml -mdfp="${DFP_DIR}"
	
else
${DISTDIR}/template.X.${IMAGE_TYPE}.${OUTPUT_SUFFIX}: ${OBJECTFILES}  nbproject/Makefile-${CND_CONF}.mk   ../../ece118-library/bootloader/bootloader320.ld
	@${MKDIR} ${DISTDIR} 
	${MP_CC} $(MP_EXTRA_LD_PRE)  -mprocessor=$(MP_PROCESSOR_OPTION)  -o ${DISTDIR}/template.X.${IMAGE_TYPE}.${DEBUGGABLE_SUFFIX} ${OBJECTFILES_QUOTED_IF_SPACED}          -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -Wl,--defsym=__MPLAB_BUILD=1$(MP_EXTRA_LD_POST)$(MP_LINKER_FILE_OPTION),--defsym=_min_heap_size=0,--gc-sections,--no-code-in-dinit,--no-dinit-in-serial-mem,-Map="${DISTDIR}/${PROJECTNAME}.${IMAGE_TYPE}.map",--memorysummary,${DISTDIR}/memoryfile.xml -mdfp="${DFP_DIR}"
	${MP_CC_DIR}\\xc32-bin2hex ${DISTDIR}/template.X.${IMAGE_TYPE}.${DEBUGGABLE_SUFFIX} 
endif


# Subprojects
.build-subprojects:


# Subprojects
.clean-subprojects:

# Clean Targets
.clean-conf: ${CLEAN_SUBPROJECTS}
	${RM} -r ${OBJECTDIR}
	${RM} -r ${DISTDIR}

# Enable dependency checking
.dep.inc: .depcheck-impl

DEPFILES=$(wildcard ${POSSIBLE_DEPFILES})
ifneq (${DEPFILES},)
include ${DEPFILES}
endif
