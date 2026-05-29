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
MKDIR=mkdir -p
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
SOURCEFILES_QUOTED_IF_SPACED=../../src/GYRO_HSM.c ../../src/GYRO_HSM_LocateBeacon.c ../../src/GYRO_HSM_FollowFrontWall.c ../../src/GYRO_HSM_AlignFrontWall.c ../../src/GYRO_SHSM_FollowRightWall.c ../../ece118-library/src/AD.c ../../ece118-library/src/BOARD.c ../../ece118-library/src/ES_CheckEvents.c ../../ece118-library/src/ES_Framework.c ../../ece118-library/src/ES_KeyboardInput.c ../../ece118-library/src/ES_PostList.c ../../ece118-library/src/ES_Queue.c ../../ece118-library/src/ES_TattleTale.c ../../ece118-library/src/ES_Timers.c ../../ece118-library/src/IO_Ports.c ../../ece118-library/src/LED.c ../../ece118-library/src/pwm.c ../../ece118-library/src/RC_Servo.c ../../ece118-library/src/serial.c ../../ece118-library/src/timers.c ../../src/GYRO_Drive.c ../../src/GYRO_TapeService.c ../../src/GYRO_EventChecker.c ../../src/GYRO.c ../../src/GYRO_EyesService.c ../../src/GYRO_HSM_ShootingTest.c

# Object Files Quoted if spaced
OBJECTFILES_QUOTED_IF_SPACED=${OBJECTDIR}/_ext/1445274692/GYRO_HSM.o ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_LocateBeacon.o ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_FollowFrontWall.o ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_AlignFrontWall.o ${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_FollowRightWall.o ${OBJECTDIR}/_ext/2091811436/AD.o ${OBJECTDIR}/_ext/2091811436/BOARD.o ${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o ${OBJECTDIR}/_ext/2091811436/ES_Framework.o ${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o ${OBJECTDIR}/_ext/2091811436/ES_PostList.o ${OBJECTDIR}/_ext/2091811436/ES_Queue.o ${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o ${OBJECTDIR}/_ext/2091811436/ES_Timers.o ${OBJECTDIR}/_ext/2091811436/IO_Ports.o ${OBJECTDIR}/_ext/2091811436/LED.o ${OBJECTDIR}/_ext/2091811436/pwm.o ${OBJECTDIR}/_ext/2091811436/RC_Servo.o ${OBJECTDIR}/_ext/2091811436/serial.o ${OBJECTDIR}/_ext/2091811436/timers.o ${OBJECTDIR}/_ext/1445274692/GYRO_Drive.o ${OBJECTDIR}/_ext/1445274692/GYRO_TapeService.o ${OBJECTDIR}/_ext/1445274692/GYRO_EventChecker.o ${OBJECTDIR}/_ext/1445274692/GYRO.o ${OBJECTDIR}/_ext/1445274692/GYRO_EyesService.o ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_ShootingTest.o
POSSIBLE_DEPFILES=${OBJECTDIR}/_ext/1445274692/GYRO_HSM.o.d ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_LocateBeacon.o.d ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_FollowFrontWall.o.d ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_AlignFrontWall.o.d ${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_FollowRightWall.o.d ${OBJECTDIR}/_ext/2091811436/AD.o.d ${OBJECTDIR}/_ext/2091811436/BOARD.o.d ${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o.d ${OBJECTDIR}/_ext/2091811436/ES_Framework.o.d ${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o.d ${OBJECTDIR}/_ext/2091811436/ES_PostList.o.d ${OBJECTDIR}/_ext/2091811436/ES_Queue.o.d ${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o.d ${OBJECTDIR}/_ext/2091811436/ES_Timers.o.d ${OBJECTDIR}/_ext/2091811436/IO_Ports.o.d ${OBJECTDIR}/_ext/2091811436/LED.o.d ${OBJECTDIR}/_ext/2091811436/pwm.o.d ${OBJECTDIR}/_ext/2091811436/RC_Servo.o.d ${OBJECTDIR}/_ext/2091811436/serial.o.d ${OBJECTDIR}/_ext/2091811436/timers.o.d ${OBJECTDIR}/_ext/1445274692/GYRO_Drive.o.d ${OBJECTDIR}/_ext/1445274692/GYRO_TapeService.o.d ${OBJECTDIR}/_ext/1445274692/GYRO_EventChecker.o.d ${OBJECTDIR}/_ext/1445274692/GYRO.o.d ${OBJECTDIR}/_ext/1445274692/GYRO_EyesService.o.d ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_ShootingTest.o.d

# Object Files
OBJECTFILES=${OBJECTDIR}/_ext/1445274692/GYRO_HSM.o ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_LocateBeacon.o ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_FollowFrontWall.o ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_AlignFrontWall.o ${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_FollowRightWall.o ${OBJECTDIR}/_ext/2091811436/AD.o ${OBJECTDIR}/_ext/2091811436/BOARD.o ${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o ${OBJECTDIR}/_ext/2091811436/ES_Framework.o ${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o ${OBJECTDIR}/_ext/2091811436/ES_PostList.o ${OBJECTDIR}/_ext/2091811436/ES_Queue.o ${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o ${OBJECTDIR}/_ext/2091811436/ES_Timers.o ${OBJECTDIR}/_ext/2091811436/IO_Ports.o ${OBJECTDIR}/_ext/2091811436/LED.o ${OBJECTDIR}/_ext/2091811436/pwm.o ${OBJECTDIR}/_ext/2091811436/RC_Servo.o ${OBJECTDIR}/_ext/2091811436/serial.o ${OBJECTDIR}/_ext/2091811436/timers.o ${OBJECTDIR}/_ext/1445274692/GYRO_Drive.o ${OBJECTDIR}/_ext/1445274692/GYRO_TapeService.o ${OBJECTDIR}/_ext/1445274692/GYRO_EventChecker.o ${OBJECTDIR}/_ext/1445274692/GYRO.o ${OBJECTDIR}/_ext/1445274692/GYRO_EyesService.o ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_ShootingTest.o

# Source Files
SOURCEFILES=../../src/GYRO_HSM.c ../../src/GYRO_HSM_LocateBeacon.c ../../src/GYRO_HSM_FollowFrontWall.c ../../src/GYRO_HSM_AlignFrontWall.c ../../src/GYRO_SHSM_FollowRightWall.c ../../ece118-library/src/AD.c ../../ece118-library/src/BOARD.c ../../ece118-library/src/ES_CheckEvents.c ../../ece118-library/src/ES_Framework.c ../../ece118-library/src/ES_KeyboardInput.c ../../ece118-library/src/ES_PostList.c ../../ece118-library/src/ES_Queue.c ../../ece118-library/src/ES_TattleTale.c ../../ece118-library/src/ES_Timers.c ../../ece118-library/src/IO_Ports.c ../../ece118-library/src/LED.c ../../ece118-library/src/pwm.c ../../ece118-library/src/RC_Servo.c ../../ece118-library/src/serial.c ../../ece118-library/src/timers.c ../../src/GYRO_Drive.c ../../src/GYRO_TapeService.c ../../src/GYRO_EventChecker.c ../../src/GYRO.c ../../src/GYRO_EyesService.c ../../src/GYRO_HSM_ShootingTest.c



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
MP_LINKER_FILE_OPTION=,--script="../../ece118-library/bootloader/bootloader320.ld"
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
${OBJECTDIR}/_ext/1445274692/GYRO_HSM.o: ../../src/GYRO_HSM.c  .generated_files/flags/default/43e2a610437f588fb83773ad9f120ee72b7f2801 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_HSM.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_HSM.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_HSM.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_HSM.o ../../src/GYRO_HSM.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/GYRO_HSM_LocateBeacon.o: ../../src/GYRO_HSM_LocateBeacon.c  .generated_files/flags/default/5ba0aa7bce9b075010064ec0f0c094c3a1797688 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_LocateBeacon.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_LocateBeacon.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_HSM_LocateBeacon.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_LocateBeacon.o ../../src/GYRO_HSM_LocateBeacon.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/GYRO_HSM_FollowFrontWall.o: ../../src/GYRO_HSM_FollowFrontWall.c  .generated_files/flags/default/2829f5d653d2d1409e8badc950c40efbc6ba8621 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_FollowFrontWall.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_FollowFrontWall.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_HSM_FollowFrontWall.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_FollowFrontWall.o ../../src/GYRO_HSM_FollowFrontWall.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/GYRO_HSM_AlignFrontWall.o: ../../src/GYRO_HSM_AlignFrontWall.c  .generated_files/flags/default/6195ba8eb2fd14d42e09f850118eb6aca1d72d74 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_AlignFrontWall.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_AlignFrontWall.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_HSM_AlignFrontWall.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_AlignFrontWall.o ../../src/GYRO_HSM_AlignFrontWall.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_FollowRightWall.o: ../../src/GYRO_SHSM_FollowRightWall.c  .generated_files/flags/default/297824fc42d1539cab9fc9ed0aa8d2f54f079cb0 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_FollowRightWall.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_FollowRightWall.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_FollowRightWall.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_FollowRightWall.o ../../src/GYRO_SHSM_FollowRightWall.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/AD.o: ../../ece118-library/src/AD.c  .generated_files/flags/default/37dbf75eee28817c5757fb3a38d63520bf57f3c9 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/AD.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/AD.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/AD.o.d" -o ${OBJECTDIR}/_ext/2091811436/AD.o ../../ece118-library/src/AD.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/BOARD.o: ../../ece118-library/src/BOARD.c  .generated_files/flags/default/aaf9953762ec434010501a25877e8400690f0acb .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/BOARD.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/BOARD.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/BOARD.o.d" -o ${OBJECTDIR}/_ext/2091811436/BOARD.o ../../ece118-library/src/BOARD.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o: ../../ece118-library/src/ES_CheckEvents.c  .generated_files/flags/default/bc243746231a525649c66623eda0049957f720d1 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o ../../ece118-library/src/ES_CheckEvents.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_Framework.o: ../../ece118-library/src/ES_Framework.c  .generated_files/flags/default/f092ede4534937d3f9fcaade8252c091f0b7de88 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_Framework.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_Framework.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_Framework.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_Framework.o ../../ece118-library/src/ES_Framework.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o: ../../ece118-library/src/ES_KeyboardInput.c  .generated_files/flags/default/a63b8e912b6b089e1af1fd81e77f15e1e5c1fcb .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o ../../ece118-library/src/ES_KeyboardInput.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_PostList.o: ../../ece118-library/src/ES_PostList.c  .generated_files/flags/default/9c536b6c521515d73252a739a0f6448b9bfaa2b .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_PostList.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_PostList.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_PostList.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_PostList.o ../../ece118-library/src/ES_PostList.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_Queue.o: ../../ece118-library/src/ES_Queue.c  .generated_files/flags/default/bcccfd1de963f34ee872dbdf6c11258e8eb77e4 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_Queue.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_Queue.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_Queue.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_Queue.o ../../ece118-library/src/ES_Queue.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o: ../../ece118-library/src/ES_TattleTale.c  .generated_files/flags/default/203647c5ca08e736a8671331338e9d02cc53cd26 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o ../../ece118-library/src/ES_TattleTale.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_Timers.o: ../../ece118-library/src/ES_Timers.c  .generated_files/flags/default/9062586a77dce8b2624d1e131b300eba71a40eb3 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_Timers.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_Timers.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_Timers.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_Timers.o ../../ece118-library/src/ES_Timers.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/IO_Ports.o: ../../ece118-library/src/IO_Ports.c  .generated_files/flags/default/f33c1cea6719723349832421cb58d3ddf9e736c9 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/IO_Ports.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/IO_Ports.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/IO_Ports.o.d" -o ${OBJECTDIR}/_ext/2091811436/IO_Ports.o ../../ece118-library/src/IO_Ports.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/LED.o: ../../ece118-library/src/LED.c  .generated_files/flags/default/79cbc208a741d378397982fad44ccc5b9f328b0d .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/LED.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/LED.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/LED.o.d" -o ${OBJECTDIR}/_ext/2091811436/LED.o ../../ece118-library/src/LED.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/pwm.o: ../../ece118-library/src/pwm.c  .generated_files/flags/default/d1a2e5f8bdedae9bf1d27d09513d9c72b9de7615 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/pwm.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/pwm.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/pwm.o.d" -o ${OBJECTDIR}/_ext/2091811436/pwm.o ../../ece118-library/src/pwm.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/RC_Servo.o: ../../ece118-library/src/RC_Servo.c  .generated_files/flags/default/f6260b5bf74ebcea8678485dd6fa1d8c83bb6dbb .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/RC_Servo.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/RC_Servo.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/RC_Servo.o.d" -o ${OBJECTDIR}/_ext/2091811436/RC_Servo.o ../../ece118-library/src/RC_Servo.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/serial.o: ../../ece118-library/src/serial.c  .generated_files/flags/default/3a02b4a55f3b3d5a33cc6c009cdee1258ea62834 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/serial.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/serial.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/serial.o.d" -o ${OBJECTDIR}/_ext/2091811436/serial.o ../../ece118-library/src/serial.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/timers.o: ../../ece118-library/src/timers.c  .generated_files/flags/default/1a720d63abab83c4ae9ce3281e4c1dca150336 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/timers.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/timers.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/timers.o.d" -o ${OBJECTDIR}/_ext/2091811436/timers.o ../../ece118-library/src/timers.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/GYRO_Drive.o: ../../src/GYRO_Drive.c  .generated_files/flags/default/66612b1222f60dd432637195e0a4280ac8e4c3ba .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_Drive.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_Drive.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_Drive.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_Drive.o ../../src/GYRO_Drive.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/GYRO_TapeService.o: ../../src/GYRO_TapeService.c  .generated_files/flags/default/c5599322d54e9ae4505ec1b0cfbfe5998b512d16 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_TapeService.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_TapeService.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_TapeService.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_TapeService.o ../../src/GYRO_TapeService.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/GYRO_EventChecker.o: ../../src/GYRO_EventChecker.c  .generated_files/flags/default/c96a9ab5a3618fdc0f310ce02cbae79ba9b2f379 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_EventChecker.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_EventChecker.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_EventChecker.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_EventChecker.o ../../src/GYRO_EventChecker.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/GYRO.o: ../../src/GYRO.c  .generated_files/flags/default/121be4c5c78b78685d10a752e61b5ce1b4629b43 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO.o ../../src/GYRO.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/GYRO_EyesService.o: ../../src/GYRO_EyesService.c  .generated_files/flags/default/6c7506d78128d4c63f811e430279842741ed18e7 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_EyesService.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_EyesService.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_EyesService.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_EyesService.o ../../src/GYRO_EyesService.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/GYRO_HSM_ShootingTest.o: ../../src/GYRO_HSM_ShootingTest.c  .generated_files/flags/default/b2695b1c9b1d5f4e7f1118be0c827658a19e79e6 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_ShootingTest.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_ShootingTest.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_HSM_ShootingTest.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_ShootingTest.o ../../src/GYRO_HSM_ShootingTest.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
else
${OBJECTDIR}/_ext/1445274692/GYRO_HSM.o: ../../src/GYRO_HSM.c  .generated_files/flags/default/4a875a30b9a5ba6f2dfd8954fd92e0a1533f8e60 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_HSM.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_HSM.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_HSM.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_HSM.o ../../src/GYRO_HSM.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/GYRO_HSM_LocateBeacon.o: ../../src/GYRO_HSM_LocateBeacon.c  .generated_files/flags/default/8fa67315494b41426ff216b5efa62a289dd1a065 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_LocateBeacon.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_LocateBeacon.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_HSM_LocateBeacon.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_LocateBeacon.o ../../src/GYRO_HSM_LocateBeacon.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/GYRO_HSM_FollowFrontWall.o: ../../src/GYRO_HSM_FollowFrontWall.c  .generated_files/flags/default/adc0632447b89c883d6252a26b49c1c791a86fba .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_FollowFrontWall.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_FollowFrontWall.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_HSM_FollowFrontWall.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_FollowFrontWall.o ../../src/GYRO_HSM_FollowFrontWall.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/GYRO_HSM_AlignFrontWall.o: ../../src/GYRO_HSM_AlignFrontWall.c  .generated_files/flags/default/6c30aea3d28f405e82bcb468173f9353b04d1170 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_AlignFrontWall.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_AlignFrontWall.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_HSM_AlignFrontWall.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_AlignFrontWall.o ../../src/GYRO_HSM_AlignFrontWall.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_FollowRightWall.o: ../../src/GYRO_SHSM_FollowRightWall.c  .generated_files/flags/default/73603317d2d2a56deed7b654b8e6f0a3024baea4 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_FollowRightWall.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_FollowRightWall.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_FollowRightWall.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_FollowRightWall.o ../../src/GYRO_SHSM_FollowRightWall.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/AD.o: ../../ece118-library/src/AD.c  .generated_files/flags/default/d8e350d238169f003142b11445d943b9316f4fba .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/AD.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/AD.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/AD.o.d" -o ${OBJECTDIR}/_ext/2091811436/AD.o ../../ece118-library/src/AD.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/BOARD.o: ../../ece118-library/src/BOARD.c  .generated_files/flags/default/cdbd4e0564dafc6db3c639e345ebd9f109213407 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/BOARD.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/BOARD.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/BOARD.o.d" -o ${OBJECTDIR}/_ext/2091811436/BOARD.o ../../ece118-library/src/BOARD.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o: ../../ece118-library/src/ES_CheckEvents.c  .generated_files/flags/default/85240de49db81cad1a2f4076b2f5cd1a9766940a .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o ../../ece118-library/src/ES_CheckEvents.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_Framework.o: ../../ece118-library/src/ES_Framework.c  .generated_files/flags/default/f9a0019e51497a8d44310083ae9ce2cf6ae7fae9 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_Framework.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_Framework.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_Framework.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_Framework.o ../../ece118-library/src/ES_Framework.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o: ../../ece118-library/src/ES_KeyboardInput.c  .generated_files/flags/default/1c04da64d3e4211446727b4128dcc8e1c43149ce .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o ../../ece118-library/src/ES_KeyboardInput.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_PostList.o: ../../ece118-library/src/ES_PostList.c  .generated_files/flags/default/8e9bacae6d8b49eded1c5d4d3b17bc6167e97a46 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_PostList.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_PostList.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_PostList.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_PostList.o ../../ece118-library/src/ES_PostList.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_Queue.o: ../../ece118-library/src/ES_Queue.c  .generated_files/flags/default/ceafc55bae5d8b1787b3f5e0851d9539ff2f32d7 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_Queue.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_Queue.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_Queue.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_Queue.o ../../ece118-library/src/ES_Queue.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o: ../../ece118-library/src/ES_TattleTale.c  .generated_files/flags/default/a4d60dc26559987c19f37d337ab7bbbc81af9a24 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o ../../ece118-library/src/ES_TattleTale.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_Timers.o: ../../ece118-library/src/ES_Timers.c  .generated_files/flags/default/70f81efa9a96be949545d82920750b09828af420 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_Timers.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_Timers.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_Timers.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_Timers.o ../../ece118-library/src/ES_Timers.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/IO_Ports.o: ../../ece118-library/src/IO_Ports.c  .generated_files/flags/default/550103f31e5191049fe676f99852924867c7e215 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/IO_Ports.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/IO_Ports.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/IO_Ports.o.d" -o ${OBJECTDIR}/_ext/2091811436/IO_Ports.o ../../ece118-library/src/IO_Ports.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/LED.o: ../../ece118-library/src/LED.c  .generated_files/flags/default/e7b277acc1982bf7ca2090c7d4f12aaeae5a32d1 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/LED.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/LED.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/LED.o.d" -o ${OBJECTDIR}/_ext/2091811436/LED.o ../../ece118-library/src/LED.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/pwm.o: ../../ece118-library/src/pwm.c  .generated_files/flags/default/671bae7c53a60d05cba9f6c3fabeed3c4617e836 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/pwm.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/pwm.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/pwm.o.d" -o ${OBJECTDIR}/_ext/2091811436/pwm.o ../../ece118-library/src/pwm.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/RC_Servo.o: ../../ece118-library/src/RC_Servo.c  .generated_files/flags/default/be1ddaf08bcc304b19f86d2481c5604d2ebf2270 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/RC_Servo.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/RC_Servo.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/RC_Servo.o.d" -o ${OBJECTDIR}/_ext/2091811436/RC_Servo.o ../../ece118-library/src/RC_Servo.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/serial.o: ../../ece118-library/src/serial.c  .generated_files/flags/default/374da7b279e3cb16c1b60be7460f564380fda96 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/serial.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/serial.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/serial.o.d" -o ${OBJECTDIR}/_ext/2091811436/serial.o ../../ece118-library/src/serial.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/timers.o: ../../ece118-library/src/timers.c  .generated_files/flags/default/52e4551d915f15bcb0d0b75cd4f3edc33875daac .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/timers.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/timers.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/timers.o.d" -o ${OBJECTDIR}/_ext/2091811436/timers.o ../../ece118-library/src/timers.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/GYRO_Drive.o: ../../src/GYRO_Drive.c  .generated_files/flags/default/d150556efd20483761f43e6f27a63db0c6102796 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_Drive.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_Drive.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_Drive.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_Drive.o ../../src/GYRO_Drive.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/GYRO_TapeService.o: ../../src/GYRO_TapeService.c  .generated_files/flags/default/4ff242704df40f78606785e4ea50bcac24cf1911 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_TapeService.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_TapeService.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_TapeService.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_TapeService.o ../../src/GYRO_TapeService.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/GYRO_EventChecker.o: ../../src/GYRO_EventChecker.c  .generated_files/flags/default/25411172287233f41191be2113e4dd35b464065e .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_EventChecker.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_EventChecker.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_EventChecker.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_EventChecker.o ../../src/GYRO_EventChecker.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/GYRO.o: ../../src/GYRO.c  .generated_files/flags/default/b19d2d8bddcbb1b573a163222eb109fcbcad2c08 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO.o ../../src/GYRO.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/GYRO_EyesService.o: ../../src/GYRO_EyesService.c  .generated_files/flags/default/e058f6c6db5a7e610dbfea9f578a502ce9cbde5b .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_EyesService.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_EyesService.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_EyesService.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_EyesService.o ../../src/GYRO_EyesService.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/GYRO_HSM_ShootingTest.o: ../../src/GYRO_HSM_ShootingTest.c  .generated_files/flags/default/6bc269edde59ee16cabde193c921c4deab4ce7be .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_ShootingTest.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_ShootingTest.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_HSM_ShootingTest.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_ShootingTest.o ../../src/GYRO_HSM_ShootingTest.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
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
	${MP_CC_DIR}/xc32-bin2hex ${DISTDIR}/template.X.${IMAGE_TYPE}.${DEBUGGABLE_SUFFIX} 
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
