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
SOURCEFILES_QUOTED_IF_SPACED=../../ece118-library/src/ES_CheckEvents.c ../../ece118-library/src/ES_Framework.c ../../ece118-library/src/ES_KeyboardInput.c ../../ece118-library/src/ES_PostList.c ../../ece118-library/src/ES_Queue.c ../../ece118-library/src/ES_TattleTale.c ../../ece118-library/src/ES_Timers.c ../../ece118-library/src/BOARD.c ../../ece118-library/src/IO_Ports.c ../../ece118-library/src/LED.c ../../ece118-library/src/timers.c ../../ece118-library/src/pwm.c ../../ece118-library/src/RC_Servo.c ../../ece118-library/src/serial.c ../../ece118-library/src/AD.c ../../src/Drive.c ../../src/TapeService.c ../../src/MainEventChecker.c ../../control_logic/src/FindEnd.c ../../control_logic/src/FindStart.c ../../control_logic/src/GotoSideWall.c ../../control_logic/src/AvoidObstacle.c ../../control_logic/src/FollowSideWall.c

# Object Files Quoted if spaced
OBJECTFILES_QUOTED_IF_SPACED=${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o ${OBJECTDIR}/_ext/2091811436/ES_Framework.o ${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o ${OBJECTDIR}/_ext/2091811436/ES_PostList.o ${OBJECTDIR}/_ext/2091811436/ES_Queue.o ${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o ${OBJECTDIR}/_ext/2091811436/ES_Timers.o ${OBJECTDIR}/_ext/2091811436/BOARD.o ${OBJECTDIR}/_ext/2091811436/IO_Ports.o ${OBJECTDIR}/_ext/2091811436/LED.o ${OBJECTDIR}/_ext/2091811436/timers.o ${OBJECTDIR}/_ext/2091811436/pwm.o ${OBJECTDIR}/_ext/2091811436/RC_Servo.o ${OBJECTDIR}/_ext/2091811436/serial.o ${OBJECTDIR}/_ext/2091811436/AD.o ${OBJECTDIR}/_ext/1445274692/Drive.o ${OBJECTDIR}/_ext/1445274692/TapeService.o ${OBJECTDIR}/_ext/1445274692/MainEventChecker.o ${OBJECTDIR}/_ext/221116849/FindEnd.o ${OBJECTDIR}/_ext/221116849/FindStart.o ${OBJECTDIR}/_ext/221116849/GotoSideWall.o ${OBJECTDIR}/_ext/221116849/AvoidObstacle.o ${OBJECTDIR}/_ext/221116849/FollowSideWall.o
POSSIBLE_DEPFILES=${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o.d ${OBJECTDIR}/_ext/2091811436/ES_Framework.o.d ${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o.d ${OBJECTDIR}/_ext/2091811436/ES_PostList.o.d ${OBJECTDIR}/_ext/2091811436/ES_Queue.o.d ${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o.d ${OBJECTDIR}/_ext/2091811436/ES_Timers.o.d ${OBJECTDIR}/_ext/2091811436/BOARD.o.d ${OBJECTDIR}/_ext/2091811436/IO_Ports.o.d ${OBJECTDIR}/_ext/2091811436/LED.o.d ${OBJECTDIR}/_ext/2091811436/timers.o.d ${OBJECTDIR}/_ext/2091811436/pwm.o.d ${OBJECTDIR}/_ext/2091811436/RC_Servo.o.d ${OBJECTDIR}/_ext/2091811436/serial.o.d ${OBJECTDIR}/_ext/2091811436/AD.o.d ${OBJECTDIR}/_ext/1445274692/Drive.o.d ${OBJECTDIR}/_ext/1445274692/TapeService.o.d ${OBJECTDIR}/_ext/1445274692/MainEventChecker.o.d ${OBJECTDIR}/_ext/221116849/FindEnd.o.d ${OBJECTDIR}/_ext/221116849/FindStart.o.d ${OBJECTDIR}/_ext/221116849/GotoSideWall.o.d ${OBJECTDIR}/_ext/221116849/AvoidObstacle.o.d ${OBJECTDIR}/_ext/221116849/FollowSideWall.o.d

# Object Files
OBJECTFILES=${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o ${OBJECTDIR}/_ext/2091811436/ES_Framework.o ${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o ${OBJECTDIR}/_ext/2091811436/ES_PostList.o ${OBJECTDIR}/_ext/2091811436/ES_Queue.o ${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o ${OBJECTDIR}/_ext/2091811436/ES_Timers.o ${OBJECTDIR}/_ext/2091811436/BOARD.o ${OBJECTDIR}/_ext/2091811436/IO_Ports.o ${OBJECTDIR}/_ext/2091811436/LED.o ${OBJECTDIR}/_ext/2091811436/timers.o ${OBJECTDIR}/_ext/2091811436/pwm.o ${OBJECTDIR}/_ext/2091811436/RC_Servo.o ${OBJECTDIR}/_ext/2091811436/serial.o ${OBJECTDIR}/_ext/2091811436/AD.o ${OBJECTDIR}/_ext/1445274692/Drive.o ${OBJECTDIR}/_ext/1445274692/TapeService.o ${OBJECTDIR}/_ext/1445274692/MainEventChecker.o ${OBJECTDIR}/_ext/221116849/FindEnd.o ${OBJECTDIR}/_ext/221116849/FindStart.o ${OBJECTDIR}/_ext/221116849/GotoSideWall.o ${OBJECTDIR}/_ext/221116849/AvoidObstacle.o ${OBJECTDIR}/_ext/221116849/FollowSideWall.o

# Source Files
SOURCEFILES=../../ece118-library/src/ES_CheckEvents.c ../../ece118-library/src/ES_Framework.c ../../ece118-library/src/ES_KeyboardInput.c ../../ece118-library/src/ES_PostList.c ../../ece118-library/src/ES_Queue.c ../../ece118-library/src/ES_TattleTale.c ../../ece118-library/src/ES_Timers.c ../../ece118-library/src/BOARD.c ../../ece118-library/src/IO_Ports.c ../../ece118-library/src/LED.c ../../ece118-library/src/timers.c ../../ece118-library/src/pwm.c ../../ece118-library/src/RC_Servo.c ../../ece118-library/src/serial.c ../../ece118-library/src/AD.c ../../src/Drive.c ../../src/TapeService.c ../../src/MainEventChecker.c ../../control_logic/src/FindEnd.c ../../control_logic/src/FindStart.c ../../control_logic/src/GotoSideWall.c ../../control_logic/src/AvoidObstacle.c ../../control_logic/src/FollowSideWall.c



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
${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o: ../../ece118-library/src/ES_CheckEvents.c  .generated_files/flags/default/db6564bfb15ec94fbf96dfd6773c0a233b1bcbc2 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o ../../ece118-library/src/ES_CheckEvents.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_Framework.o: ../../ece118-library/src/ES_Framework.c  .generated_files/flags/default/947068d30b8ad97e5520d8c5e587d574c32b52 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_Framework.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_Framework.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_Framework.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_Framework.o ../../ece118-library/src/ES_Framework.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o: ../../ece118-library/src/ES_KeyboardInput.c  .generated_files/flags/default/d7ba3b38a3c221d4ab3f41fdd73c3b6c7e41ae43 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o ../../ece118-library/src/ES_KeyboardInput.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_PostList.o: ../../ece118-library/src/ES_PostList.c  .generated_files/flags/default/25ceb989233624e27ceba13c722b1d9ed5999370 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_PostList.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_PostList.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_PostList.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_PostList.o ../../ece118-library/src/ES_PostList.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_Queue.o: ../../ece118-library/src/ES_Queue.c  .generated_files/flags/default/322801342cfcce8da48a016a0884516240c373fe .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_Queue.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_Queue.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_Queue.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_Queue.o ../../ece118-library/src/ES_Queue.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o: ../../ece118-library/src/ES_TattleTale.c  .generated_files/flags/default/ed730a2d3eb9728542a24948e71895ac26a3c30e .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o ../../ece118-library/src/ES_TattleTale.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_Timers.o: ../../ece118-library/src/ES_Timers.c  .generated_files/flags/default/3ded246665c7d863e45c54e7198690fdf60ba332 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_Timers.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_Timers.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_Timers.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_Timers.o ../../ece118-library/src/ES_Timers.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/BOARD.o: ../../ece118-library/src/BOARD.c  .generated_files/flags/default/64fe5c31e903de3cc73c542ce17a6599abe04761 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/BOARD.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/BOARD.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/BOARD.o.d" -o ${OBJECTDIR}/_ext/2091811436/BOARD.o ../../ece118-library/src/BOARD.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/IO_Ports.o: ../../ece118-library/src/IO_Ports.c  .generated_files/flags/default/b1dc5a9543385416927305b88c99fd3581207749 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/IO_Ports.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/IO_Ports.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/IO_Ports.o.d" -o ${OBJECTDIR}/_ext/2091811436/IO_Ports.o ../../ece118-library/src/IO_Ports.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/LED.o: ../../ece118-library/src/LED.c  .generated_files/flags/default/4f198465456e6740a8ffa1e7c018dd01ca4bd60 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/LED.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/LED.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/LED.o.d" -o ${OBJECTDIR}/_ext/2091811436/LED.o ../../ece118-library/src/LED.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/timers.o: ../../ece118-library/src/timers.c  .generated_files/flags/default/78da7c11e9bb5e4444051093e0a401d1eb214379 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/timers.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/timers.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/timers.o.d" -o ${OBJECTDIR}/_ext/2091811436/timers.o ../../ece118-library/src/timers.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/pwm.o: ../../ece118-library/src/pwm.c  .generated_files/flags/default/d09143b3319666ade3cef7cb7410b4556c9d81d5 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/pwm.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/pwm.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/pwm.o.d" -o ${OBJECTDIR}/_ext/2091811436/pwm.o ../../ece118-library/src/pwm.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/RC_Servo.o: ../../ece118-library/src/RC_Servo.c  .generated_files/flags/default/3de3c65f1e5c1f5ec334bd35264feb60cbfd5b74 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/RC_Servo.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/RC_Servo.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/RC_Servo.o.d" -o ${OBJECTDIR}/_ext/2091811436/RC_Servo.o ../../ece118-library/src/RC_Servo.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/serial.o: ../../ece118-library/src/serial.c  .generated_files/flags/default/ce1b0b1adbc66968045391fc35ead0250b6f5aca .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/serial.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/serial.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/serial.o.d" -o ${OBJECTDIR}/_ext/2091811436/serial.o ../../ece118-library/src/serial.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/AD.o: ../../ece118-library/src/AD.c  .generated_files/flags/default/dd85d29ec7a58758ecd55e81de5ae2c0a3df22e5 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/AD.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/AD.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/AD.o.d" -o ${OBJECTDIR}/_ext/2091811436/AD.o ../../ece118-library/src/AD.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/Drive.o: ../../src/Drive.c  .generated_files/flags/default/daa6925c21cc4516bca71d42078342952ad484dc .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/Drive.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/Drive.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/Drive.o.d" -o ${OBJECTDIR}/_ext/1445274692/Drive.o ../../src/Drive.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/TapeService.o: ../../src/TapeService.c  .generated_files/flags/default/e92bd1e0dbbbb47e7950bb4a856884df29fa74a3 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/TapeService.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/TapeService.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/TapeService.o.d" -o ${OBJECTDIR}/_ext/1445274692/TapeService.o ../../src/TapeService.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/MainEventChecker.o: ../../src/MainEventChecker.c  .generated_files/flags/default/1dbcdca438e6863fe3941886089794f771ce072b .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/MainEventChecker.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/MainEventChecker.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/MainEventChecker.o.d" -o ${OBJECTDIR}/_ext/1445274692/MainEventChecker.o ../../src/MainEventChecker.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/221116849/FindEnd.o: ../../control_logic/src/FindEnd.c  .generated_files/flags/default/86fe82e0abe6eb2a4b71fdfe5c2cf929daf6c8ba .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/221116849" 
	@${RM} ${OBJECTDIR}/_ext/221116849/FindEnd.o.d 
	@${RM} ${OBJECTDIR}/_ext/221116849/FindEnd.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/221116849/FindEnd.o.d" -o ${OBJECTDIR}/_ext/221116849/FindEnd.o ../../control_logic/src/FindEnd.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/221116849/FindStart.o: ../../control_logic/src/FindStart.c  .generated_files/flags/default/c074db0c6e7ad2d3704e747fa36da9007e5cb40b .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/221116849" 
	@${RM} ${OBJECTDIR}/_ext/221116849/FindStart.o.d 
	@${RM} ${OBJECTDIR}/_ext/221116849/FindStart.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/221116849/FindStart.o.d" -o ${OBJECTDIR}/_ext/221116849/FindStart.o ../../control_logic/src/FindStart.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/221116849/GotoSideWall.o: ../../control_logic/src/GotoSideWall.c  .generated_files/flags/default/7d2034668082077c68ff5587af2f250ce6cc1976 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/221116849" 
	@${RM} ${OBJECTDIR}/_ext/221116849/GotoSideWall.o.d 
	@${RM} ${OBJECTDIR}/_ext/221116849/GotoSideWall.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/221116849/GotoSideWall.o.d" -o ${OBJECTDIR}/_ext/221116849/GotoSideWall.o ../../control_logic/src/GotoSideWall.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/221116849/AvoidObstacle.o: ../../control_logic/src/AvoidObstacle.c  .generated_files/flags/default/bad6729b1f82918fe6d8a3d2f73188e28631e108 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/221116849" 
	@${RM} ${OBJECTDIR}/_ext/221116849/AvoidObstacle.o.d 
	@${RM} ${OBJECTDIR}/_ext/221116849/AvoidObstacle.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/221116849/AvoidObstacle.o.d" -o ${OBJECTDIR}/_ext/221116849/AvoidObstacle.o ../../control_logic/src/AvoidObstacle.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/221116849/FollowSideWall.o: ../../control_logic/src/FollowSideWall.c  .generated_files/flags/default/734972373af4eb4e3abdb761e9fd4c344001138d .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/221116849" 
	@${RM} ${OBJECTDIR}/_ext/221116849/FollowSideWall.o.d 
	@${RM} ${OBJECTDIR}/_ext/221116849/FollowSideWall.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/221116849/FollowSideWall.o.d" -o ${OBJECTDIR}/_ext/221116849/FollowSideWall.o ../../control_logic/src/FollowSideWall.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
else
${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o: ../../ece118-library/src/ES_CheckEvents.c  .generated_files/flags/default/64051217803bf878935da8ccec0d0a436b2cf290 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o ../../ece118-library/src/ES_CheckEvents.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_Framework.o: ../../ece118-library/src/ES_Framework.c  .generated_files/flags/default/64b52331c29e5a89d54d0f080a0d9877d92e21d5 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_Framework.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_Framework.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_Framework.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_Framework.o ../../ece118-library/src/ES_Framework.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o: ../../ece118-library/src/ES_KeyboardInput.c  .generated_files/flags/default/651986d6409b8c685ee3749c7ad6f28d9a9fd268 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o ../../ece118-library/src/ES_KeyboardInput.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_PostList.o: ../../ece118-library/src/ES_PostList.c  .generated_files/flags/default/346c6fea5a4fb09af93243c83ce9a61deb9933e2 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_PostList.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_PostList.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_PostList.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_PostList.o ../../ece118-library/src/ES_PostList.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_Queue.o: ../../ece118-library/src/ES_Queue.c  .generated_files/flags/default/254321ba54f62ac55575e9c73e5747a89d522605 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_Queue.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_Queue.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_Queue.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_Queue.o ../../ece118-library/src/ES_Queue.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o: ../../ece118-library/src/ES_TattleTale.c  .generated_files/flags/default/ba08e32ee7a37384f4593183b8fea32956b9286c .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o ../../ece118-library/src/ES_TattleTale.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_Timers.o: ../../ece118-library/src/ES_Timers.c  .generated_files/flags/default/b4cb54e58b1fbd2f5eab7db6d479ca265ea3ded1 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_Timers.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_Timers.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_Timers.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_Timers.o ../../ece118-library/src/ES_Timers.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/BOARD.o: ../../ece118-library/src/BOARD.c  .generated_files/flags/default/8a48a6d33a5fa1b12865b58a366a33d856dd20d0 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/BOARD.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/BOARD.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/BOARD.o.d" -o ${OBJECTDIR}/_ext/2091811436/BOARD.o ../../ece118-library/src/BOARD.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/IO_Ports.o: ../../ece118-library/src/IO_Ports.c  .generated_files/flags/default/92fb7cd2ab1ffd5758f281d682d9cdc686d2cef .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/IO_Ports.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/IO_Ports.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/IO_Ports.o.d" -o ${OBJECTDIR}/_ext/2091811436/IO_Ports.o ../../ece118-library/src/IO_Ports.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/LED.o: ../../ece118-library/src/LED.c  .generated_files/flags/default/2394d77fda2f68076ef2586f7f521997ab1d6cc5 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/LED.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/LED.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/LED.o.d" -o ${OBJECTDIR}/_ext/2091811436/LED.o ../../ece118-library/src/LED.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/timers.o: ../../ece118-library/src/timers.c  .generated_files/flags/default/33239245f45d10a48f2c503b15bbeb996ddc610f .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/timers.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/timers.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/timers.o.d" -o ${OBJECTDIR}/_ext/2091811436/timers.o ../../ece118-library/src/timers.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/pwm.o: ../../ece118-library/src/pwm.c  .generated_files/flags/default/d9e385bc8766b535ba3a099b9e3e6317d20aa61 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/pwm.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/pwm.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/pwm.o.d" -o ${OBJECTDIR}/_ext/2091811436/pwm.o ../../ece118-library/src/pwm.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/RC_Servo.o: ../../ece118-library/src/RC_Servo.c  .generated_files/flags/default/342b3e9b22d717c9ac4bf1145c1838e963b61f28 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/RC_Servo.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/RC_Servo.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/RC_Servo.o.d" -o ${OBJECTDIR}/_ext/2091811436/RC_Servo.o ../../ece118-library/src/RC_Servo.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/serial.o: ../../ece118-library/src/serial.c  .generated_files/flags/default/1e9f4bbe0f3aa7a4878a037bcd9442c79a9fb8d7 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/serial.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/serial.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/serial.o.d" -o ${OBJECTDIR}/_ext/2091811436/serial.o ../../ece118-library/src/serial.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/AD.o: ../../ece118-library/src/AD.c  .generated_files/flags/default/7672634a97b8c32725f3695393647bdf72ea2f35 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/AD.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/AD.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/AD.o.d" -o ${OBJECTDIR}/_ext/2091811436/AD.o ../../ece118-library/src/AD.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/Drive.o: ../../src/Drive.c  .generated_files/flags/default/34a6b8362f1dd2718203cb3d9ec7c07c266c5f36 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/Drive.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/Drive.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/Drive.o.d" -o ${OBJECTDIR}/_ext/1445274692/Drive.o ../../src/Drive.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/TapeService.o: ../../src/TapeService.c  .generated_files/flags/default/75d0adf0cdce089661ffc25eeda9453a58ede035 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/TapeService.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/TapeService.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/TapeService.o.d" -o ${OBJECTDIR}/_ext/1445274692/TapeService.o ../../src/TapeService.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/MainEventChecker.o: ../../src/MainEventChecker.c  .generated_files/flags/default/85b8350320eb356d12d23319943afc1ca9afc692 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/MainEventChecker.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/MainEventChecker.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/MainEventChecker.o.d" -o ${OBJECTDIR}/_ext/1445274692/MainEventChecker.o ../../src/MainEventChecker.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/221116849/FindEnd.o: ../../control_logic/src/FindEnd.c  .generated_files/flags/default/bb42939a5fe8277e2139bb6a3565c47fe4519a69 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/221116849" 
	@${RM} ${OBJECTDIR}/_ext/221116849/FindEnd.o.d 
	@${RM} ${OBJECTDIR}/_ext/221116849/FindEnd.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/221116849/FindEnd.o.d" -o ${OBJECTDIR}/_ext/221116849/FindEnd.o ../../control_logic/src/FindEnd.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/221116849/FindStart.o: ../../control_logic/src/FindStart.c  .generated_files/flags/default/e1cf54e887990907569a63af504e80b0de5eacec .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/221116849" 
	@${RM} ${OBJECTDIR}/_ext/221116849/FindStart.o.d 
	@${RM} ${OBJECTDIR}/_ext/221116849/FindStart.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/221116849/FindStart.o.d" -o ${OBJECTDIR}/_ext/221116849/FindStart.o ../../control_logic/src/FindStart.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/221116849/GotoSideWall.o: ../../control_logic/src/GotoSideWall.c  .generated_files/flags/default/e88a46fce0c9b74db25eeed94fd09afe6ddcace4 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/221116849" 
	@${RM} ${OBJECTDIR}/_ext/221116849/GotoSideWall.o.d 
	@${RM} ${OBJECTDIR}/_ext/221116849/GotoSideWall.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/221116849/GotoSideWall.o.d" -o ${OBJECTDIR}/_ext/221116849/GotoSideWall.o ../../control_logic/src/GotoSideWall.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/221116849/AvoidObstacle.o: ../../control_logic/src/AvoidObstacle.c  .generated_files/flags/default/8defebc810d8ed66a735dab7b8864703946af0f5 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/221116849" 
	@${RM} ${OBJECTDIR}/_ext/221116849/AvoidObstacle.o.d 
	@${RM} ${OBJECTDIR}/_ext/221116849/AvoidObstacle.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/221116849/AvoidObstacle.o.d" -o ${OBJECTDIR}/_ext/221116849/AvoidObstacle.o ../../control_logic/src/AvoidObstacle.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/221116849/FollowSideWall.o: ../../control_logic/src/FollowSideWall.c  .generated_files/flags/default/1f0c9bd7a120f400e580c213bab04173f8972bf4 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/221116849" 
	@${RM} ${OBJECTDIR}/_ext/221116849/FollowSideWall.o.d 
	@${RM} ${OBJECTDIR}/_ext/221116849/FollowSideWall.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/221116849/FollowSideWall.o.d" -o ${OBJECTDIR}/_ext/221116849/FollowSideWall.o ../../control_logic/src/FollowSideWall.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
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
