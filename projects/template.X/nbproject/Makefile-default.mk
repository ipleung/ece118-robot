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
SOURCEFILES_QUOTED_IF_SPACED=../../src/main.c ../../src/TapeService.c ../../ece118-library/src/AD.c ../../ece118-library/src/BOARD.c ../../ece118-library/src/ES_CheckEvents.c ../../ece118-library/src/ES_Framework.c ../../ece118-library/src/ES_KeyboardInput.c ../../ece118-library/src/ES_PostList.c ../../ece118-library/src/ES_Queue.c ../../ece118-library/src/ES_TattleTale.c ../../ece118-library/src/ES_Timers.c ../../ece118-library/src/IO_Ports.c ../../ece118-library/src/LED.c ../../ece118-library/src/pwm.c ../../ece118-library/src/RC_Servo.c ../../ece118-library/src/roach.c ../../ece118-library/src/serial.c ../../ece118-library/src/timers.c ../../ece118-library/include/TemplateEventChecker.c ../../src/Drive.c ../../src/AutoRobotHSM.c ../../src/FindFrontEdgeSubHSM.c ../../src/FirstStartSubHSM.c ../../src/FollowAvoidObjectSubHSM.c ../../src/FollowLineSubHSM.c ../../src/HbridgeService.c ../../src/Stepper.c ../../src/TemplateSubHSM.c

# Object Files Quoted if spaced
OBJECTFILES_QUOTED_IF_SPACED=${OBJECTDIR}/_ext/1445274692/main.o ${OBJECTDIR}/_ext/1445274692/TapeService.o ${OBJECTDIR}/_ext/2091811436/AD.o ${OBJECTDIR}/_ext/2091811436/BOARD.o ${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o ${OBJECTDIR}/_ext/2091811436/ES_Framework.o ${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o ${OBJECTDIR}/_ext/2091811436/ES_PostList.o ${OBJECTDIR}/_ext/2091811436/ES_Queue.o ${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o ${OBJECTDIR}/_ext/2091811436/ES_Timers.o ${OBJECTDIR}/_ext/2091811436/IO_Ports.o ${OBJECTDIR}/_ext/2091811436/LED.o ${OBJECTDIR}/_ext/2091811436/pwm.o ${OBJECTDIR}/_ext/2091811436/RC_Servo.o ${OBJECTDIR}/_ext/2091811436/roach.o ${OBJECTDIR}/_ext/2091811436/serial.o ${OBJECTDIR}/_ext/2091811436/timers.o ${OBJECTDIR}/_ext/1154595928/TemplateEventChecker.o ${OBJECTDIR}/_ext/1445274692/Drive.o ${OBJECTDIR}/_ext/1445274692/AutoRobotHSM.o ${OBJECTDIR}/_ext/1445274692/FindFrontEdgeSubHSM.o ${OBJECTDIR}/_ext/1445274692/FirstStartSubHSM.o ${OBJECTDIR}/_ext/1445274692/FollowAvoidObjectSubHSM.o ${OBJECTDIR}/_ext/1445274692/FollowLineSubHSM.o ${OBJECTDIR}/_ext/1445274692/HbridgeService.o ${OBJECTDIR}/_ext/1445274692/Stepper.o ${OBJECTDIR}/_ext/1445274692/TemplateSubHSM.o
POSSIBLE_DEPFILES=${OBJECTDIR}/_ext/1445274692/main.o.d ${OBJECTDIR}/_ext/1445274692/TapeService.o.d ${OBJECTDIR}/_ext/2091811436/AD.o.d ${OBJECTDIR}/_ext/2091811436/BOARD.o.d ${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o.d ${OBJECTDIR}/_ext/2091811436/ES_Framework.o.d ${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o.d ${OBJECTDIR}/_ext/2091811436/ES_PostList.o.d ${OBJECTDIR}/_ext/2091811436/ES_Queue.o.d ${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o.d ${OBJECTDIR}/_ext/2091811436/ES_Timers.o.d ${OBJECTDIR}/_ext/2091811436/IO_Ports.o.d ${OBJECTDIR}/_ext/2091811436/LED.o.d ${OBJECTDIR}/_ext/2091811436/pwm.o.d ${OBJECTDIR}/_ext/2091811436/RC_Servo.o.d ${OBJECTDIR}/_ext/2091811436/roach.o.d ${OBJECTDIR}/_ext/2091811436/serial.o.d ${OBJECTDIR}/_ext/2091811436/timers.o.d ${OBJECTDIR}/_ext/1154595928/TemplateEventChecker.o.d ${OBJECTDIR}/_ext/1445274692/Drive.o.d ${OBJECTDIR}/_ext/1445274692/AutoRobotHSM.o.d ${OBJECTDIR}/_ext/1445274692/FindFrontEdgeSubHSM.o.d ${OBJECTDIR}/_ext/1445274692/FirstStartSubHSM.o.d ${OBJECTDIR}/_ext/1445274692/FollowAvoidObjectSubHSM.o.d ${OBJECTDIR}/_ext/1445274692/FollowLineSubHSM.o.d ${OBJECTDIR}/_ext/1445274692/HbridgeService.o.d ${OBJECTDIR}/_ext/1445274692/Stepper.o.d ${OBJECTDIR}/_ext/1445274692/TemplateSubHSM.o.d

# Object Files
OBJECTFILES=${OBJECTDIR}/_ext/1445274692/main.o ${OBJECTDIR}/_ext/1445274692/TapeService.o ${OBJECTDIR}/_ext/2091811436/AD.o ${OBJECTDIR}/_ext/2091811436/BOARD.o ${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o ${OBJECTDIR}/_ext/2091811436/ES_Framework.o ${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o ${OBJECTDIR}/_ext/2091811436/ES_PostList.o ${OBJECTDIR}/_ext/2091811436/ES_Queue.o ${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o ${OBJECTDIR}/_ext/2091811436/ES_Timers.o ${OBJECTDIR}/_ext/2091811436/IO_Ports.o ${OBJECTDIR}/_ext/2091811436/LED.o ${OBJECTDIR}/_ext/2091811436/pwm.o ${OBJECTDIR}/_ext/2091811436/RC_Servo.o ${OBJECTDIR}/_ext/2091811436/roach.o ${OBJECTDIR}/_ext/2091811436/serial.o ${OBJECTDIR}/_ext/2091811436/timers.o ${OBJECTDIR}/_ext/1154595928/TemplateEventChecker.o ${OBJECTDIR}/_ext/1445274692/Drive.o ${OBJECTDIR}/_ext/1445274692/AutoRobotHSM.o ${OBJECTDIR}/_ext/1445274692/FindFrontEdgeSubHSM.o ${OBJECTDIR}/_ext/1445274692/FirstStartSubHSM.o ${OBJECTDIR}/_ext/1445274692/FollowAvoidObjectSubHSM.o ${OBJECTDIR}/_ext/1445274692/FollowLineSubHSM.o ${OBJECTDIR}/_ext/1445274692/HbridgeService.o ${OBJECTDIR}/_ext/1445274692/Stepper.o ${OBJECTDIR}/_ext/1445274692/TemplateSubHSM.o

# Source Files
SOURCEFILES=../../src/main.c ../../src/TapeService.c ../../ece118-library/src/AD.c ../../ece118-library/src/BOARD.c ../../ece118-library/src/ES_CheckEvents.c ../../ece118-library/src/ES_Framework.c ../../ece118-library/src/ES_KeyboardInput.c ../../ece118-library/src/ES_PostList.c ../../ece118-library/src/ES_Queue.c ../../ece118-library/src/ES_TattleTale.c ../../ece118-library/src/ES_Timers.c ../../ece118-library/src/IO_Ports.c ../../ece118-library/src/LED.c ../../ece118-library/src/pwm.c ../../ece118-library/src/RC_Servo.c ../../ece118-library/src/roach.c ../../ece118-library/src/serial.c ../../ece118-library/src/timers.c ../../ece118-library/include/TemplateEventChecker.c ../../src/Drive.c ../../src/AutoRobotHSM.c ../../src/FindFrontEdgeSubHSM.c ../../src/FirstStartSubHSM.c ../../src/FollowAvoidObjectSubHSM.c ../../src/FollowLineSubHSM.c ../../src/HbridgeService.c ../../src/Stepper.c ../../src/TemplateSubHSM.c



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
${OBJECTDIR}/_ext/1445274692/main.o: ../../src/main.c  .generated_files/flags/default/42bc9c5ed1c9894513ff140916944b6fdb6cf205 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/main.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/main.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/main.o.d" -o ${OBJECTDIR}/_ext/1445274692/main.o ../../src/main.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/TapeService.o: ../../src/TapeService.c  .generated_files/flags/default/e67ee3a60dd8ee1f7f5b33d5a89bc3706f96adc7 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/TapeService.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/TapeService.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/TapeService.o.d" -o ${OBJECTDIR}/_ext/1445274692/TapeService.o ../../src/TapeService.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/AD.o: ../../ece118-library/src/AD.c  .generated_files/flags/default/d723421b9b184b83cc37a6fd4a4db3beaec62bdd .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/AD.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/AD.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/AD.o.d" -o ${OBJECTDIR}/_ext/2091811436/AD.o ../../ece118-library/src/AD.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/BOARD.o: ../../ece118-library/src/BOARD.c  .generated_files/flags/default/7e5800adbd78e6ada0a3582eea17bb4cf33d0882 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/BOARD.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/BOARD.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/BOARD.o.d" -o ${OBJECTDIR}/_ext/2091811436/BOARD.o ../../ece118-library/src/BOARD.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o: ../../ece118-library/src/ES_CheckEvents.c  .generated_files/flags/default/d2a7c7d9d421ea5dd6e1caf08859d2bd6b65cfaf .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o ../../ece118-library/src/ES_CheckEvents.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_Framework.o: ../../ece118-library/src/ES_Framework.c  .generated_files/flags/default/17d75e967bea0d175ff5f659d7ebbdf7ad6e5b96 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_Framework.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_Framework.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_Framework.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_Framework.o ../../ece118-library/src/ES_Framework.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o: ../../ece118-library/src/ES_KeyboardInput.c  .generated_files/flags/default/58f97b9c242ea827ea3538157836279be2180c9b .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o ../../ece118-library/src/ES_KeyboardInput.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_PostList.o: ../../ece118-library/src/ES_PostList.c  .generated_files/flags/default/fc29009a5070e189d6d8d96ca9cdd5635787a8a9 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_PostList.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_PostList.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_PostList.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_PostList.o ../../ece118-library/src/ES_PostList.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_Queue.o: ../../ece118-library/src/ES_Queue.c  .generated_files/flags/default/64bb1bb858a0bb10c00e7196e5eed027355bb326 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_Queue.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_Queue.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_Queue.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_Queue.o ../../ece118-library/src/ES_Queue.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o: ../../ece118-library/src/ES_TattleTale.c  .generated_files/flags/default/a5e97bec4889fd929c598a3a1eac8c66b8e26fa3 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o ../../ece118-library/src/ES_TattleTale.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_Timers.o: ../../ece118-library/src/ES_Timers.c  .generated_files/flags/default/a6d2551de1500988aef0f6a52633b5993730f385 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_Timers.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_Timers.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_Timers.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_Timers.o ../../ece118-library/src/ES_Timers.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/IO_Ports.o: ../../ece118-library/src/IO_Ports.c  .generated_files/flags/default/cbde30adf870a814651861b75a8b1e31e3e14d6 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/IO_Ports.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/IO_Ports.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/IO_Ports.o.d" -o ${OBJECTDIR}/_ext/2091811436/IO_Ports.o ../../ece118-library/src/IO_Ports.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/LED.o: ../../ece118-library/src/LED.c  .generated_files/flags/default/9eba023b195d49b7d833805c9fc09652c4b05329 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/LED.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/LED.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/LED.o.d" -o ${OBJECTDIR}/_ext/2091811436/LED.o ../../ece118-library/src/LED.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/pwm.o: ../../ece118-library/src/pwm.c  .generated_files/flags/default/d63e9c2365217423b7fcf52ca5f92fa4abe42a88 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/pwm.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/pwm.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/pwm.o.d" -o ${OBJECTDIR}/_ext/2091811436/pwm.o ../../ece118-library/src/pwm.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/RC_Servo.o: ../../ece118-library/src/RC_Servo.c  .generated_files/flags/default/44664f086904011628ac287055acf5a06ea61b6f .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/RC_Servo.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/RC_Servo.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/RC_Servo.o.d" -o ${OBJECTDIR}/_ext/2091811436/RC_Servo.o ../../ece118-library/src/RC_Servo.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/roach.o: ../../ece118-library/src/roach.c  .generated_files/flags/default/76045af54e438ec02adabe590d3d8e6e37d5d7cc .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/roach.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/roach.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/roach.o.d" -o ${OBJECTDIR}/_ext/2091811436/roach.o ../../ece118-library/src/roach.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/serial.o: ../../ece118-library/src/serial.c  .generated_files/flags/default/cca742e1af5c629f8435b3c4258855df82082e8f .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/serial.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/serial.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/serial.o.d" -o ${OBJECTDIR}/_ext/2091811436/serial.o ../../ece118-library/src/serial.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/timers.o: ../../ece118-library/src/timers.c  .generated_files/flags/default/2bb4bcb48dea5971b3b5bc241e342b24a171291a .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/timers.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/timers.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/timers.o.d" -o ${OBJECTDIR}/_ext/2091811436/timers.o ../../ece118-library/src/timers.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1154595928/TemplateEventChecker.o: ../../ece118-library/include/TemplateEventChecker.c  .generated_files/flags/default/cbb625430d7e407198a57e234c99ea8fd59131d1 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1154595928" 
	@${RM} ${OBJECTDIR}/_ext/1154595928/TemplateEventChecker.o.d 
	@${RM} ${OBJECTDIR}/_ext/1154595928/TemplateEventChecker.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/1154595928/TemplateEventChecker.o.d" -o ${OBJECTDIR}/_ext/1154595928/TemplateEventChecker.o ../../ece118-library/include/TemplateEventChecker.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/Drive.o: ../../src/Drive.c  .generated_files/flags/default/bd6bc0efa07a6cad1e381bed723c93201ee16ff7 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/Drive.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/Drive.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/Drive.o.d" -o ${OBJECTDIR}/_ext/1445274692/Drive.o ../../src/Drive.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/AutoRobotHSM.o: ../../src/AutoRobotHSM.c  .generated_files/flags/default/53ad57b251c52ddc10aeae1b951ee24bc4c84f14 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/AutoRobotHSM.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/AutoRobotHSM.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/AutoRobotHSM.o.d" -o ${OBJECTDIR}/_ext/1445274692/AutoRobotHSM.o ../../src/AutoRobotHSM.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/FindFrontEdgeSubHSM.o: ../../src/FindFrontEdgeSubHSM.c  .generated_files/flags/default/74c5c9c8167bd268cb7008a199df329f94648615 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/FindFrontEdgeSubHSM.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/FindFrontEdgeSubHSM.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/FindFrontEdgeSubHSM.o.d" -o ${OBJECTDIR}/_ext/1445274692/FindFrontEdgeSubHSM.o ../../src/FindFrontEdgeSubHSM.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/FirstStartSubHSM.o: ../../src/FirstStartSubHSM.c  .generated_files/flags/default/77eec6d495545a8df99ba0bd9adfe30fabae94cb .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/FirstStartSubHSM.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/FirstStartSubHSM.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/FirstStartSubHSM.o.d" -o ${OBJECTDIR}/_ext/1445274692/FirstStartSubHSM.o ../../src/FirstStartSubHSM.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/FollowAvoidObjectSubHSM.o: ../../src/FollowAvoidObjectSubHSM.c  .generated_files/flags/default/e4b71f351e88e24d93d8c9498e45ee6b7fb4399d .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/FollowAvoidObjectSubHSM.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/FollowAvoidObjectSubHSM.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/FollowAvoidObjectSubHSM.o.d" -o ${OBJECTDIR}/_ext/1445274692/FollowAvoidObjectSubHSM.o ../../src/FollowAvoidObjectSubHSM.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/FollowLineSubHSM.o: ../../src/FollowLineSubHSM.c  .generated_files/flags/default/250ad19da90ce4e7202e6132912f1105e12f4391 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/FollowLineSubHSM.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/FollowLineSubHSM.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/FollowLineSubHSM.o.d" -o ${OBJECTDIR}/_ext/1445274692/FollowLineSubHSM.o ../../src/FollowLineSubHSM.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/HbridgeService.o: ../../src/HbridgeService.c  .generated_files/flags/default/2bf9b37982ecdd22317ba1badbc8035b3bc3d445 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/HbridgeService.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/HbridgeService.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/HbridgeService.o.d" -o ${OBJECTDIR}/_ext/1445274692/HbridgeService.o ../../src/HbridgeService.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/Stepper.o: ../../src/Stepper.c  .generated_files/flags/default/c11c4d819eb0974d610355e20e85e7f53a7a18de .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/Stepper.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/Stepper.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/Stepper.o.d" -o ${OBJECTDIR}/_ext/1445274692/Stepper.o ../../src/Stepper.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/TemplateSubHSM.o: ../../src/TemplateSubHSM.c  .generated_files/flags/default/de3fc04067ddecb8bcbd3482786dbcc4e51a95a3 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/TemplateSubHSM.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/TemplateSubHSM.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/TemplateSubHSM.o.d" -o ${OBJECTDIR}/_ext/1445274692/TemplateSubHSM.o ../../src/TemplateSubHSM.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
else
${OBJECTDIR}/_ext/1445274692/main.o: ../../src/main.c  .generated_files/flags/default/58680859fe928aaf51319670740f488cb1e3c11a .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/main.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/main.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/main.o.d" -o ${OBJECTDIR}/_ext/1445274692/main.o ../../src/main.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/TapeService.o: ../../src/TapeService.c  .generated_files/flags/default/6caa56be4c652e148bfd634943d97817ab53dead .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/TapeService.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/TapeService.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/TapeService.o.d" -o ${OBJECTDIR}/_ext/1445274692/TapeService.o ../../src/TapeService.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/AD.o: ../../ece118-library/src/AD.c  .generated_files/flags/default/30e869ea16aa0c41c0f163333aae48bf6f0a2fe8 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/AD.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/AD.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/AD.o.d" -o ${OBJECTDIR}/_ext/2091811436/AD.o ../../ece118-library/src/AD.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/BOARD.o: ../../ece118-library/src/BOARD.c  .generated_files/flags/default/fa68c85d4f3a69eebb2d11044183eba0255bca2b .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/BOARD.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/BOARD.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/BOARD.o.d" -o ${OBJECTDIR}/_ext/2091811436/BOARD.o ../../ece118-library/src/BOARD.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o: ../../ece118-library/src/ES_CheckEvents.c  .generated_files/flags/default/61c4200fe9c9752e63354925af58b4523d6eba89 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o ../../ece118-library/src/ES_CheckEvents.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_Framework.o: ../../ece118-library/src/ES_Framework.c  .generated_files/flags/default/e5895c35d386a89899198e84c1ae163f996abb10 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_Framework.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_Framework.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_Framework.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_Framework.o ../../ece118-library/src/ES_Framework.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o: ../../ece118-library/src/ES_KeyboardInput.c  .generated_files/flags/default/81799695fb4a3749046d4928f4f1dd31fd0cae2c .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o ../../ece118-library/src/ES_KeyboardInput.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_PostList.o: ../../ece118-library/src/ES_PostList.c  .generated_files/flags/default/5431a85a8b7212860609747dfffa25e8f71e54e4 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_PostList.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_PostList.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_PostList.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_PostList.o ../../ece118-library/src/ES_PostList.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_Queue.o: ../../ece118-library/src/ES_Queue.c  .generated_files/flags/default/529216499c55f1ff8612478f7f8b122aaa53bce2 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_Queue.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_Queue.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_Queue.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_Queue.o ../../ece118-library/src/ES_Queue.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o: ../../ece118-library/src/ES_TattleTale.c  .generated_files/flags/default/9a9c4bff6e3916dada0a9d975649cbe7cdb811ec .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o ../../ece118-library/src/ES_TattleTale.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_Timers.o: ../../ece118-library/src/ES_Timers.c  .generated_files/flags/default/cb6f524a1cd313e71cae376538b4647cb58b0fed .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_Timers.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_Timers.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_Timers.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_Timers.o ../../ece118-library/src/ES_Timers.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/IO_Ports.o: ../../ece118-library/src/IO_Ports.c  .generated_files/flags/default/5ba815e68e3b4a8bff06d7f4fb3aa28fbf823e37 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/IO_Ports.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/IO_Ports.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/IO_Ports.o.d" -o ${OBJECTDIR}/_ext/2091811436/IO_Ports.o ../../ece118-library/src/IO_Ports.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/LED.o: ../../ece118-library/src/LED.c  .generated_files/flags/default/d611f4d9acf894ca3f47fa6c88f33924b7819b4f .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/LED.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/LED.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/LED.o.d" -o ${OBJECTDIR}/_ext/2091811436/LED.o ../../ece118-library/src/LED.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/pwm.o: ../../ece118-library/src/pwm.c  .generated_files/flags/default/2327d8b7b522d7ed4ad378d3b447d0e07172948f .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/pwm.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/pwm.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/pwm.o.d" -o ${OBJECTDIR}/_ext/2091811436/pwm.o ../../ece118-library/src/pwm.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/RC_Servo.o: ../../ece118-library/src/RC_Servo.c  .generated_files/flags/default/513cc48054c5e9503b050e5307e142842ca7c9eb .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/RC_Servo.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/RC_Servo.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/RC_Servo.o.d" -o ${OBJECTDIR}/_ext/2091811436/RC_Servo.o ../../ece118-library/src/RC_Servo.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/roach.o: ../../ece118-library/src/roach.c  .generated_files/flags/default/9337cf215fbad95380de55458d72e06e10c75ec7 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/roach.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/roach.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/roach.o.d" -o ${OBJECTDIR}/_ext/2091811436/roach.o ../../ece118-library/src/roach.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/serial.o: ../../ece118-library/src/serial.c  .generated_files/flags/default/64249d2623a1d95644da32d973e2fd03be4004a2 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/serial.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/serial.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/serial.o.d" -o ${OBJECTDIR}/_ext/2091811436/serial.o ../../ece118-library/src/serial.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/timers.o: ../../ece118-library/src/timers.c  .generated_files/flags/default/3d2a0b4481d04637b274d4cb64b6a1a94b6a5c2e .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/timers.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/timers.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/timers.o.d" -o ${OBJECTDIR}/_ext/2091811436/timers.o ../../ece118-library/src/timers.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1154595928/TemplateEventChecker.o: ../../ece118-library/include/TemplateEventChecker.c  .generated_files/flags/default/e07f469106943920fa749c801955ae0a14f0bffd .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1154595928" 
	@${RM} ${OBJECTDIR}/_ext/1154595928/TemplateEventChecker.o.d 
	@${RM} ${OBJECTDIR}/_ext/1154595928/TemplateEventChecker.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/1154595928/TemplateEventChecker.o.d" -o ${OBJECTDIR}/_ext/1154595928/TemplateEventChecker.o ../../ece118-library/include/TemplateEventChecker.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/Drive.o: ../../src/Drive.c  .generated_files/flags/default/f080291538a93de889c63d70601fe75908437e5e .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/Drive.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/Drive.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/Drive.o.d" -o ${OBJECTDIR}/_ext/1445274692/Drive.o ../../src/Drive.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/AutoRobotHSM.o: ../../src/AutoRobotHSM.c  .generated_files/flags/default/250378ee1a16d524756e96fb0d96068e829df5f8 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/AutoRobotHSM.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/AutoRobotHSM.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/AutoRobotHSM.o.d" -o ${OBJECTDIR}/_ext/1445274692/AutoRobotHSM.o ../../src/AutoRobotHSM.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/FindFrontEdgeSubHSM.o: ../../src/FindFrontEdgeSubHSM.c  .generated_files/flags/default/aa0d98266e778b2414878cb3ab0bbeebf2ea975d .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/FindFrontEdgeSubHSM.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/FindFrontEdgeSubHSM.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/FindFrontEdgeSubHSM.o.d" -o ${OBJECTDIR}/_ext/1445274692/FindFrontEdgeSubHSM.o ../../src/FindFrontEdgeSubHSM.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/FirstStartSubHSM.o: ../../src/FirstStartSubHSM.c  .generated_files/flags/default/c9321b3e7e2a1b0ed61e57fbdd69307688d45287 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/FirstStartSubHSM.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/FirstStartSubHSM.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/FirstStartSubHSM.o.d" -o ${OBJECTDIR}/_ext/1445274692/FirstStartSubHSM.o ../../src/FirstStartSubHSM.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/FollowAvoidObjectSubHSM.o: ../../src/FollowAvoidObjectSubHSM.c  .generated_files/flags/default/4193ae9090e577675d5928d448134e5f28c3b95d .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/FollowAvoidObjectSubHSM.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/FollowAvoidObjectSubHSM.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/FollowAvoidObjectSubHSM.o.d" -o ${OBJECTDIR}/_ext/1445274692/FollowAvoidObjectSubHSM.o ../../src/FollowAvoidObjectSubHSM.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/FollowLineSubHSM.o: ../../src/FollowLineSubHSM.c  .generated_files/flags/default/81ec03598a6345d5c58d2ca3c270af3a809bdc5f .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/FollowLineSubHSM.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/FollowLineSubHSM.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/FollowLineSubHSM.o.d" -o ${OBJECTDIR}/_ext/1445274692/FollowLineSubHSM.o ../../src/FollowLineSubHSM.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/HbridgeService.o: ../../src/HbridgeService.c  .generated_files/flags/default/9187483630fd12ea234652febd955d632fd886cc .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/HbridgeService.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/HbridgeService.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/HbridgeService.o.d" -o ${OBJECTDIR}/_ext/1445274692/HbridgeService.o ../../src/HbridgeService.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/Stepper.o: ../../src/Stepper.c  .generated_files/flags/default/16c34c2c1bd5ad90734082e7e0839ce1141c1465 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/Stepper.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/Stepper.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/Stepper.o.d" -o ${OBJECTDIR}/_ext/1445274692/Stepper.o ../../src/Stepper.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/TemplateSubHSM.o: ../../src/TemplateSubHSM.c  .generated_files/flags/default/463c344577dfe906479e0ad0bb26bb0b3e160f04 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/TemplateSubHSM.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/TemplateSubHSM.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/TemplateSubHSM.o.d" -o ${OBJECTDIR}/_ext/1445274692/TemplateSubHSM.o ../../src/TemplateSubHSM.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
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
