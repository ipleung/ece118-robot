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
SOURCEFILES_QUOTED_IF_SPACED=../../src/main.c ../../src/TapeService.c /Users/shyam/ece118-robot/src/Drive.c /Users/shyam/ece118-robot/ece118-library/src/AD.c /Users/shyam/ece118-robot/ece118-library/src/BOARD.c /Users/shyam/ece118-robot/ece118-library/src/ES_CheckEvents.c /Users/shyam/ece118-robot/ece118-library/src/ES_Framework.c /Users/shyam/ece118-robot/ece118-library/src/ES_KeyboardInput.c /Users/shyam/ece118-robot/ece118-library/src/ES_PostList.c /Users/shyam/ece118-robot/ece118-library/src/ES_Queue.c /Users/shyam/ece118-robot/ece118-library/src/ES_TattleTale.c /Users/shyam/ece118-robot/ece118-library/src/ES_Timers.c /Users/shyam/ece118-robot/ece118-library/src/IO_Ports.c /Users/shyam/ece118-robot/ece118-library/src/LED.c /Users/shyam/ece118-robot/ece118-library/src/pwm.c /Users/shyam/ece118-robot/ece118-library/src/RC_Servo.c /Users/shyam/ece118-robot/ece118-library/src/roach.c /Users/shyam/ece118-robot/ece118-library/src/serial.c /Users/shyam/ece118-robot/ece118-library/src/timers.c /Users/shyam/ece118-robot/ece118-library/templates/TemplateEventChecker.c

# Object Files Quoted if spaced
OBJECTFILES_QUOTED_IF_SPACED=${OBJECTDIR}/_ext/1445274692/main.o ${OBJECTDIR}/_ext/1445274692/TapeService.o ${OBJECTDIR}/_ext/1070949608/Drive.o ${OBJECTDIR}/_ext/935134272/AD.o ${OBJECTDIR}/_ext/935134272/BOARD.o ${OBJECTDIR}/_ext/935134272/ES_CheckEvents.o ${OBJECTDIR}/_ext/935134272/ES_Framework.o ${OBJECTDIR}/_ext/935134272/ES_KeyboardInput.o ${OBJECTDIR}/_ext/935134272/ES_PostList.o ${OBJECTDIR}/_ext/935134272/ES_Queue.o ${OBJECTDIR}/_ext/935134272/ES_TattleTale.o ${OBJECTDIR}/_ext/935134272/ES_Timers.o ${OBJECTDIR}/_ext/935134272/IO_Ports.o ${OBJECTDIR}/_ext/935134272/LED.o ${OBJECTDIR}/_ext/935134272/pwm.o ${OBJECTDIR}/_ext/935134272/RC_Servo.o ${OBJECTDIR}/_ext/935134272/roach.o ${OBJECTDIR}/_ext/935134272/serial.o ${OBJECTDIR}/_ext/935134272/timers.o ${OBJECTDIR}/_ext/1400187755/TemplateEventChecker.o
POSSIBLE_DEPFILES=${OBJECTDIR}/_ext/1445274692/main.o.d ${OBJECTDIR}/_ext/1445274692/TapeService.o.d ${OBJECTDIR}/_ext/1070949608/Drive.o.d ${OBJECTDIR}/_ext/935134272/AD.o.d ${OBJECTDIR}/_ext/935134272/BOARD.o.d ${OBJECTDIR}/_ext/935134272/ES_CheckEvents.o.d ${OBJECTDIR}/_ext/935134272/ES_Framework.o.d ${OBJECTDIR}/_ext/935134272/ES_KeyboardInput.o.d ${OBJECTDIR}/_ext/935134272/ES_PostList.o.d ${OBJECTDIR}/_ext/935134272/ES_Queue.o.d ${OBJECTDIR}/_ext/935134272/ES_TattleTale.o.d ${OBJECTDIR}/_ext/935134272/ES_Timers.o.d ${OBJECTDIR}/_ext/935134272/IO_Ports.o.d ${OBJECTDIR}/_ext/935134272/LED.o.d ${OBJECTDIR}/_ext/935134272/pwm.o.d ${OBJECTDIR}/_ext/935134272/RC_Servo.o.d ${OBJECTDIR}/_ext/935134272/roach.o.d ${OBJECTDIR}/_ext/935134272/serial.o.d ${OBJECTDIR}/_ext/935134272/timers.o.d ${OBJECTDIR}/_ext/1400187755/TemplateEventChecker.o.d

# Object Files
OBJECTFILES=${OBJECTDIR}/_ext/1445274692/main.o ${OBJECTDIR}/_ext/1445274692/TapeService.o ${OBJECTDIR}/_ext/1070949608/Drive.o ${OBJECTDIR}/_ext/935134272/AD.o ${OBJECTDIR}/_ext/935134272/BOARD.o ${OBJECTDIR}/_ext/935134272/ES_CheckEvents.o ${OBJECTDIR}/_ext/935134272/ES_Framework.o ${OBJECTDIR}/_ext/935134272/ES_KeyboardInput.o ${OBJECTDIR}/_ext/935134272/ES_PostList.o ${OBJECTDIR}/_ext/935134272/ES_Queue.o ${OBJECTDIR}/_ext/935134272/ES_TattleTale.o ${OBJECTDIR}/_ext/935134272/ES_Timers.o ${OBJECTDIR}/_ext/935134272/IO_Ports.o ${OBJECTDIR}/_ext/935134272/LED.o ${OBJECTDIR}/_ext/935134272/pwm.o ${OBJECTDIR}/_ext/935134272/RC_Servo.o ${OBJECTDIR}/_ext/935134272/roach.o ${OBJECTDIR}/_ext/935134272/serial.o ${OBJECTDIR}/_ext/935134272/timers.o ${OBJECTDIR}/_ext/1400187755/TemplateEventChecker.o

# Source Files
SOURCEFILES=../../src/main.c ../../src/TapeService.c /Users/shyam/ece118-robot/src/Drive.c /Users/shyam/ece118-robot/ece118-library/src/AD.c /Users/shyam/ece118-robot/ece118-library/src/BOARD.c /Users/shyam/ece118-robot/ece118-library/src/ES_CheckEvents.c /Users/shyam/ece118-robot/ece118-library/src/ES_Framework.c /Users/shyam/ece118-robot/ece118-library/src/ES_KeyboardInput.c /Users/shyam/ece118-robot/ece118-library/src/ES_PostList.c /Users/shyam/ece118-robot/ece118-library/src/ES_Queue.c /Users/shyam/ece118-robot/ece118-library/src/ES_TattleTale.c /Users/shyam/ece118-robot/ece118-library/src/ES_Timers.c /Users/shyam/ece118-robot/ece118-library/src/IO_Ports.c /Users/shyam/ece118-robot/ece118-library/src/LED.c /Users/shyam/ece118-robot/ece118-library/src/pwm.c /Users/shyam/ece118-robot/ece118-library/src/RC_Servo.c /Users/shyam/ece118-robot/ece118-library/src/roach.c /Users/shyam/ece118-robot/ece118-library/src/serial.c /Users/shyam/ece118-robot/ece118-library/src/timers.c /Users/shyam/ece118-robot/ece118-library/templates/TemplateEventChecker.c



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
${OBJECTDIR}/_ext/1445274692/main.o: ../../src/main.c  .generated_files/flags/default/dcdac4f99d2f6d992757bc20e7a88c71c2d44205 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/main.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/main.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -I"../../src" -I"../../ece118-library/templates" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/main.o.d" -o ${OBJECTDIR}/_ext/1445274692/main.o ../../src/main.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/TapeService.o: ../../src/TapeService.c  .generated_files/flags/default/79e40bb1db6448887df428d4a844f676b0d1dd40 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/TapeService.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/TapeService.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -I"../../src" -I"../../ece118-library/templates" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/TapeService.o.d" -o ${OBJECTDIR}/_ext/1445274692/TapeService.o ../../src/TapeService.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1070949608/Drive.o: /Users/shyam/ece118-robot/src/Drive.c  .generated_files/flags/default/62aa230e66626d0ed00506ca929ccf53551633b7 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1070949608" 
	@${RM} ${OBJECTDIR}/_ext/1070949608/Drive.o.d 
	@${RM} ${OBJECTDIR}/_ext/1070949608/Drive.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -I"../../src" -I"../../ece118-library/templates" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/1070949608/Drive.o.d" -o ${OBJECTDIR}/_ext/1070949608/Drive.o /Users/shyam/ece118-robot/src/Drive.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/935134272/AD.o: /Users/shyam/ece118-robot/ece118-library/src/AD.c  .generated_files/flags/default/4b0beffa6ef064a036ed8e53efa2245e961c7dd7 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/935134272" 
	@${RM} ${OBJECTDIR}/_ext/935134272/AD.o.d 
	@${RM} ${OBJECTDIR}/_ext/935134272/AD.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -I"../../src" -I"../../ece118-library/templates" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/935134272/AD.o.d" -o ${OBJECTDIR}/_ext/935134272/AD.o /Users/shyam/ece118-robot/ece118-library/src/AD.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/935134272/BOARD.o: /Users/shyam/ece118-robot/ece118-library/src/BOARD.c  .generated_files/flags/default/14ad964634c1978a9539cc58e0d1ce94dc7f272e .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/935134272" 
	@${RM} ${OBJECTDIR}/_ext/935134272/BOARD.o.d 
	@${RM} ${OBJECTDIR}/_ext/935134272/BOARD.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -I"../../src" -I"../../ece118-library/templates" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/935134272/BOARD.o.d" -o ${OBJECTDIR}/_ext/935134272/BOARD.o /Users/shyam/ece118-robot/ece118-library/src/BOARD.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/935134272/ES_CheckEvents.o: /Users/shyam/ece118-robot/ece118-library/src/ES_CheckEvents.c  .generated_files/flags/default/db4484320b4891ba20da0eaa5f4a9602c1824d9a .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/935134272" 
	@${RM} ${OBJECTDIR}/_ext/935134272/ES_CheckEvents.o.d 
	@${RM} ${OBJECTDIR}/_ext/935134272/ES_CheckEvents.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -I"../../src" -I"../../ece118-library/templates" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/935134272/ES_CheckEvents.o.d" -o ${OBJECTDIR}/_ext/935134272/ES_CheckEvents.o /Users/shyam/ece118-robot/ece118-library/src/ES_CheckEvents.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/935134272/ES_Framework.o: /Users/shyam/ece118-robot/ece118-library/src/ES_Framework.c  .generated_files/flags/default/5a08eeac6ed52602d186ec2649e3026acac1ee8 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/935134272" 
	@${RM} ${OBJECTDIR}/_ext/935134272/ES_Framework.o.d 
	@${RM} ${OBJECTDIR}/_ext/935134272/ES_Framework.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -I"../../src" -I"../../ece118-library/templates" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/935134272/ES_Framework.o.d" -o ${OBJECTDIR}/_ext/935134272/ES_Framework.o /Users/shyam/ece118-robot/ece118-library/src/ES_Framework.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/935134272/ES_KeyboardInput.o: /Users/shyam/ece118-robot/ece118-library/src/ES_KeyboardInput.c  .generated_files/flags/default/fd8d45e7695ed96b6179ca5065c039371f828fc4 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/935134272" 
	@${RM} ${OBJECTDIR}/_ext/935134272/ES_KeyboardInput.o.d 
	@${RM} ${OBJECTDIR}/_ext/935134272/ES_KeyboardInput.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -I"../../src" -I"../../ece118-library/templates" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/935134272/ES_KeyboardInput.o.d" -o ${OBJECTDIR}/_ext/935134272/ES_KeyboardInput.o /Users/shyam/ece118-robot/ece118-library/src/ES_KeyboardInput.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/935134272/ES_PostList.o: /Users/shyam/ece118-robot/ece118-library/src/ES_PostList.c  .generated_files/flags/default/cc44f16871478d6280dbb629beff89d3aef34c7c .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/935134272" 
	@${RM} ${OBJECTDIR}/_ext/935134272/ES_PostList.o.d 
	@${RM} ${OBJECTDIR}/_ext/935134272/ES_PostList.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -I"../../src" -I"../../ece118-library/templates" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/935134272/ES_PostList.o.d" -o ${OBJECTDIR}/_ext/935134272/ES_PostList.o /Users/shyam/ece118-robot/ece118-library/src/ES_PostList.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/935134272/ES_Queue.o: /Users/shyam/ece118-robot/ece118-library/src/ES_Queue.c  .generated_files/flags/default/957092e05b76740ed4a959bdcc0c1b733fc67a87 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/935134272" 
	@${RM} ${OBJECTDIR}/_ext/935134272/ES_Queue.o.d 
	@${RM} ${OBJECTDIR}/_ext/935134272/ES_Queue.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -I"../../src" -I"../../ece118-library/templates" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/935134272/ES_Queue.o.d" -o ${OBJECTDIR}/_ext/935134272/ES_Queue.o /Users/shyam/ece118-robot/ece118-library/src/ES_Queue.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/935134272/ES_TattleTale.o: /Users/shyam/ece118-robot/ece118-library/src/ES_TattleTale.c  .generated_files/flags/default/5e6e27f04ced2dc0faf18cc69210cb68bc63b35 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/935134272" 
	@${RM} ${OBJECTDIR}/_ext/935134272/ES_TattleTale.o.d 
	@${RM} ${OBJECTDIR}/_ext/935134272/ES_TattleTale.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -I"../../src" -I"../../ece118-library/templates" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/935134272/ES_TattleTale.o.d" -o ${OBJECTDIR}/_ext/935134272/ES_TattleTale.o /Users/shyam/ece118-robot/ece118-library/src/ES_TattleTale.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/935134272/ES_Timers.o: /Users/shyam/ece118-robot/ece118-library/src/ES_Timers.c  .generated_files/flags/default/f10db2cadcabdda90295567ec6f986e4dedfedab .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/935134272" 
	@${RM} ${OBJECTDIR}/_ext/935134272/ES_Timers.o.d 
	@${RM} ${OBJECTDIR}/_ext/935134272/ES_Timers.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -I"../../src" -I"../../ece118-library/templates" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/935134272/ES_Timers.o.d" -o ${OBJECTDIR}/_ext/935134272/ES_Timers.o /Users/shyam/ece118-robot/ece118-library/src/ES_Timers.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/935134272/IO_Ports.o: /Users/shyam/ece118-robot/ece118-library/src/IO_Ports.c  .generated_files/flags/default/a9c724ad0182cdd46efdeb698d926390af477294 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/935134272" 
	@${RM} ${OBJECTDIR}/_ext/935134272/IO_Ports.o.d 
	@${RM} ${OBJECTDIR}/_ext/935134272/IO_Ports.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -I"../../src" -I"../../ece118-library/templates" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/935134272/IO_Ports.o.d" -o ${OBJECTDIR}/_ext/935134272/IO_Ports.o /Users/shyam/ece118-robot/ece118-library/src/IO_Ports.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/935134272/LED.o: /Users/shyam/ece118-robot/ece118-library/src/LED.c  .generated_files/flags/default/67f1909e18be64a19ea68754a27920df24968072 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/935134272" 
	@${RM} ${OBJECTDIR}/_ext/935134272/LED.o.d 
	@${RM} ${OBJECTDIR}/_ext/935134272/LED.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -I"../../src" -I"../../ece118-library/templates" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/935134272/LED.o.d" -o ${OBJECTDIR}/_ext/935134272/LED.o /Users/shyam/ece118-robot/ece118-library/src/LED.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/935134272/pwm.o: /Users/shyam/ece118-robot/ece118-library/src/pwm.c  .generated_files/flags/default/bd80424e60edbee267f6f150d594af6a69cbb131 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/935134272" 
	@${RM} ${OBJECTDIR}/_ext/935134272/pwm.o.d 
	@${RM} ${OBJECTDIR}/_ext/935134272/pwm.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -I"../../src" -I"../../ece118-library/templates" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/935134272/pwm.o.d" -o ${OBJECTDIR}/_ext/935134272/pwm.o /Users/shyam/ece118-robot/ece118-library/src/pwm.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/935134272/RC_Servo.o: /Users/shyam/ece118-robot/ece118-library/src/RC_Servo.c  .generated_files/flags/default/2ee0155d9f38f5aea2c4c2bfa7b2cd6b62abd5d1 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/935134272" 
	@${RM} ${OBJECTDIR}/_ext/935134272/RC_Servo.o.d 
	@${RM} ${OBJECTDIR}/_ext/935134272/RC_Servo.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -I"../../src" -I"../../ece118-library/templates" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/935134272/RC_Servo.o.d" -o ${OBJECTDIR}/_ext/935134272/RC_Servo.o /Users/shyam/ece118-robot/ece118-library/src/RC_Servo.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/935134272/roach.o: /Users/shyam/ece118-robot/ece118-library/src/roach.c  .generated_files/flags/default/5fded9f5afb17caa5a65af24706acb876113a603 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/935134272" 
	@${RM} ${OBJECTDIR}/_ext/935134272/roach.o.d 
	@${RM} ${OBJECTDIR}/_ext/935134272/roach.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -I"../../src" -I"../../ece118-library/templates" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/935134272/roach.o.d" -o ${OBJECTDIR}/_ext/935134272/roach.o /Users/shyam/ece118-robot/ece118-library/src/roach.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/935134272/serial.o: /Users/shyam/ece118-robot/ece118-library/src/serial.c  .generated_files/flags/default/ee2f8e6dfcb35059548acfa4ab073787319d7232 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/935134272" 
	@${RM} ${OBJECTDIR}/_ext/935134272/serial.o.d 
	@${RM} ${OBJECTDIR}/_ext/935134272/serial.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -I"../../src" -I"../../ece118-library/templates" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/935134272/serial.o.d" -o ${OBJECTDIR}/_ext/935134272/serial.o /Users/shyam/ece118-robot/ece118-library/src/serial.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/935134272/timers.o: /Users/shyam/ece118-robot/ece118-library/src/timers.c  .generated_files/flags/default/9be6f163d5106382a9f0cc67331d09fed76729ab .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/935134272" 
	@${RM} ${OBJECTDIR}/_ext/935134272/timers.o.d 
	@${RM} ${OBJECTDIR}/_ext/935134272/timers.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -I"../../src" -I"../../ece118-library/templates" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/935134272/timers.o.d" -o ${OBJECTDIR}/_ext/935134272/timers.o /Users/shyam/ece118-robot/ece118-library/src/timers.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1400187755/TemplateEventChecker.o: /Users/shyam/ece118-robot/ece118-library/templates/TemplateEventChecker.c  .generated_files/flags/default/8a523b30a4d9c2fb0b6e99a423533640bb1beeff .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1400187755" 
	@${RM} ${OBJECTDIR}/_ext/1400187755/TemplateEventChecker.o.d 
	@${RM} ${OBJECTDIR}/_ext/1400187755/TemplateEventChecker.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -I"../../src" -I"../../ece118-library/templates" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/1400187755/TemplateEventChecker.o.d" -o ${OBJECTDIR}/_ext/1400187755/TemplateEventChecker.o /Users/shyam/ece118-robot/ece118-library/templates/TemplateEventChecker.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
else
${OBJECTDIR}/_ext/1445274692/main.o: ../../src/main.c  .generated_files/flags/default/392b6dfa97d98b149e1226be828ba0115ebdb462 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/main.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/main.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -I"../../src" -I"../../ece118-library/templates" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/main.o.d" -o ${OBJECTDIR}/_ext/1445274692/main.o ../../src/main.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/TapeService.o: ../../src/TapeService.c  .generated_files/flags/default/bb9a680629776dc8937d6c80bb017fdcdbf13f65 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/TapeService.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/TapeService.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -I"../../src" -I"../../ece118-library/templates" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/TapeService.o.d" -o ${OBJECTDIR}/_ext/1445274692/TapeService.o ../../src/TapeService.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1070949608/Drive.o: /Users/shyam/ece118-robot/src/Drive.c  .generated_files/flags/default/a3b16efb222efc8c9d528a387db538ce4858e9a .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1070949608" 
	@${RM} ${OBJECTDIR}/_ext/1070949608/Drive.o.d 
	@${RM} ${OBJECTDIR}/_ext/1070949608/Drive.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -I"../../src" -I"../../ece118-library/templates" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/1070949608/Drive.o.d" -o ${OBJECTDIR}/_ext/1070949608/Drive.o /Users/shyam/ece118-robot/src/Drive.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/935134272/AD.o: /Users/shyam/ece118-robot/ece118-library/src/AD.c  .generated_files/flags/default/e860daa5f9be08cccdcd9108ee1b114c1585dea4 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/935134272" 
	@${RM} ${OBJECTDIR}/_ext/935134272/AD.o.d 
	@${RM} ${OBJECTDIR}/_ext/935134272/AD.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -I"../../src" -I"../../ece118-library/templates" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/935134272/AD.o.d" -o ${OBJECTDIR}/_ext/935134272/AD.o /Users/shyam/ece118-robot/ece118-library/src/AD.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/935134272/BOARD.o: /Users/shyam/ece118-robot/ece118-library/src/BOARD.c  .generated_files/flags/default/215e62927db3d4d062290e2130dbeff3849b492b .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/935134272" 
	@${RM} ${OBJECTDIR}/_ext/935134272/BOARD.o.d 
	@${RM} ${OBJECTDIR}/_ext/935134272/BOARD.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -I"../../src" -I"../../ece118-library/templates" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/935134272/BOARD.o.d" -o ${OBJECTDIR}/_ext/935134272/BOARD.o /Users/shyam/ece118-robot/ece118-library/src/BOARD.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/935134272/ES_CheckEvents.o: /Users/shyam/ece118-robot/ece118-library/src/ES_CheckEvents.c  .generated_files/flags/default/57b6027856baf95b1355694d1e940ee04a047a .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/935134272" 
	@${RM} ${OBJECTDIR}/_ext/935134272/ES_CheckEvents.o.d 
	@${RM} ${OBJECTDIR}/_ext/935134272/ES_CheckEvents.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -I"../../src" -I"../../ece118-library/templates" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/935134272/ES_CheckEvents.o.d" -o ${OBJECTDIR}/_ext/935134272/ES_CheckEvents.o /Users/shyam/ece118-robot/ece118-library/src/ES_CheckEvents.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/935134272/ES_Framework.o: /Users/shyam/ece118-robot/ece118-library/src/ES_Framework.c  .generated_files/flags/default/5f54eda98458be73e8b184c9af3bd639a2acb50a .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/935134272" 
	@${RM} ${OBJECTDIR}/_ext/935134272/ES_Framework.o.d 
	@${RM} ${OBJECTDIR}/_ext/935134272/ES_Framework.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -I"../../src" -I"../../ece118-library/templates" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/935134272/ES_Framework.o.d" -o ${OBJECTDIR}/_ext/935134272/ES_Framework.o /Users/shyam/ece118-robot/ece118-library/src/ES_Framework.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/935134272/ES_KeyboardInput.o: /Users/shyam/ece118-robot/ece118-library/src/ES_KeyboardInput.c  .generated_files/flags/default/338d3084f959db161f8960eada9a6b2e9ede2721 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/935134272" 
	@${RM} ${OBJECTDIR}/_ext/935134272/ES_KeyboardInput.o.d 
	@${RM} ${OBJECTDIR}/_ext/935134272/ES_KeyboardInput.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -I"../../src" -I"../../ece118-library/templates" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/935134272/ES_KeyboardInput.o.d" -o ${OBJECTDIR}/_ext/935134272/ES_KeyboardInput.o /Users/shyam/ece118-robot/ece118-library/src/ES_KeyboardInput.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/935134272/ES_PostList.o: /Users/shyam/ece118-robot/ece118-library/src/ES_PostList.c  .generated_files/flags/default/3595d4f6c68bffca6172d576e3c9a1bc08a4f362 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/935134272" 
	@${RM} ${OBJECTDIR}/_ext/935134272/ES_PostList.o.d 
	@${RM} ${OBJECTDIR}/_ext/935134272/ES_PostList.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -I"../../src" -I"../../ece118-library/templates" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/935134272/ES_PostList.o.d" -o ${OBJECTDIR}/_ext/935134272/ES_PostList.o /Users/shyam/ece118-robot/ece118-library/src/ES_PostList.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/935134272/ES_Queue.o: /Users/shyam/ece118-robot/ece118-library/src/ES_Queue.c  .generated_files/flags/default/9d3250a709ae4a6f13a255ac9cc1af5e7da5e027 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/935134272" 
	@${RM} ${OBJECTDIR}/_ext/935134272/ES_Queue.o.d 
	@${RM} ${OBJECTDIR}/_ext/935134272/ES_Queue.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -I"../../src" -I"../../ece118-library/templates" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/935134272/ES_Queue.o.d" -o ${OBJECTDIR}/_ext/935134272/ES_Queue.o /Users/shyam/ece118-robot/ece118-library/src/ES_Queue.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/935134272/ES_TattleTale.o: /Users/shyam/ece118-robot/ece118-library/src/ES_TattleTale.c  .generated_files/flags/default/7ab7e458194be6116594c70616b2a3a602cdc5fa .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/935134272" 
	@${RM} ${OBJECTDIR}/_ext/935134272/ES_TattleTale.o.d 
	@${RM} ${OBJECTDIR}/_ext/935134272/ES_TattleTale.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -I"../../src" -I"../../ece118-library/templates" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/935134272/ES_TattleTale.o.d" -o ${OBJECTDIR}/_ext/935134272/ES_TattleTale.o /Users/shyam/ece118-robot/ece118-library/src/ES_TattleTale.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/935134272/ES_Timers.o: /Users/shyam/ece118-robot/ece118-library/src/ES_Timers.c  .generated_files/flags/default/c8e26132a67c0fd47d62b4ce99579066ce9926bc .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/935134272" 
	@${RM} ${OBJECTDIR}/_ext/935134272/ES_Timers.o.d 
	@${RM} ${OBJECTDIR}/_ext/935134272/ES_Timers.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -I"../../src" -I"../../ece118-library/templates" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/935134272/ES_Timers.o.d" -o ${OBJECTDIR}/_ext/935134272/ES_Timers.o /Users/shyam/ece118-robot/ece118-library/src/ES_Timers.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/935134272/IO_Ports.o: /Users/shyam/ece118-robot/ece118-library/src/IO_Ports.c  .generated_files/flags/default/d1192b18490b0a4ff3aa3aedb3e6b165e19106c7 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/935134272" 
	@${RM} ${OBJECTDIR}/_ext/935134272/IO_Ports.o.d 
	@${RM} ${OBJECTDIR}/_ext/935134272/IO_Ports.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -I"../../src" -I"../../ece118-library/templates" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/935134272/IO_Ports.o.d" -o ${OBJECTDIR}/_ext/935134272/IO_Ports.o /Users/shyam/ece118-robot/ece118-library/src/IO_Ports.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/935134272/LED.o: /Users/shyam/ece118-robot/ece118-library/src/LED.c  .generated_files/flags/default/b9922fc9cc3b68bd47d82b7aa41b31586ff0ec42 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/935134272" 
	@${RM} ${OBJECTDIR}/_ext/935134272/LED.o.d 
	@${RM} ${OBJECTDIR}/_ext/935134272/LED.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -I"../../src" -I"../../ece118-library/templates" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/935134272/LED.o.d" -o ${OBJECTDIR}/_ext/935134272/LED.o /Users/shyam/ece118-robot/ece118-library/src/LED.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/935134272/pwm.o: /Users/shyam/ece118-robot/ece118-library/src/pwm.c  .generated_files/flags/default/e4c3b76842960da5779ab74dded0bb3fcb284e88 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/935134272" 
	@${RM} ${OBJECTDIR}/_ext/935134272/pwm.o.d 
	@${RM} ${OBJECTDIR}/_ext/935134272/pwm.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -I"../../src" -I"../../ece118-library/templates" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/935134272/pwm.o.d" -o ${OBJECTDIR}/_ext/935134272/pwm.o /Users/shyam/ece118-robot/ece118-library/src/pwm.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/935134272/RC_Servo.o: /Users/shyam/ece118-robot/ece118-library/src/RC_Servo.c  .generated_files/flags/default/7622986b7a2de018e3445d1e84b0ac3b6727c4cf .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/935134272" 
	@${RM} ${OBJECTDIR}/_ext/935134272/RC_Servo.o.d 
	@${RM} ${OBJECTDIR}/_ext/935134272/RC_Servo.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -I"../../src" -I"../../ece118-library/templates" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/935134272/RC_Servo.o.d" -o ${OBJECTDIR}/_ext/935134272/RC_Servo.o /Users/shyam/ece118-robot/ece118-library/src/RC_Servo.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/935134272/roach.o: /Users/shyam/ece118-robot/ece118-library/src/roach.c  .generated_files/flags/default/2349dd3c948c8e6e6a98b4d947e3e2400063edd4 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/935134272" 
	@${RM} ${OBJECTDIR}/_ext/935134272/roach.o.d 
	@${RM} ${OBJECTDIR}/_ext/935134272/roach.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -I"../../src" -I"../../ece118-library/templates" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/935134272/roach.o.d" -o ${OBJECTDIR}/_ext/935134272/roach.o /Users/shyam/ece118-robot/ece118-library/src/roach.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/935134272/serial.o: /Users/shyam/ece118-robot/ece118-library/src/serial.c  .generated_files/flags/default/5eb6583a114f0066209218d77b5a9c4fe9ceb3ba .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/935134272" 
	@${RM} ${OBJECTDIR}/_ext/935134272/serial.o.d 
	@${RM} ${OBJECTDIR}/_ext/935134272/serial.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -I"../../src" -I"../../ece118-library/templates" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/935134272/serial.o.d" -o ${OBJECTDIR}/_ext/935134272/serial.o /Users/shyam/ece118-robot/ece118-library/src/serial.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/935134272/timers.o: /Users/shyam/ece118-robot/ece118-library/src/timers.c  .generated_files/flags/default/53f8e05d4094920bdfddd5795c68055235b83e74 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/935134272" 
	@${RM} ${OBJECTDIR}/_ext/935134272/timers.o.d 
	@${RM} ${OBJECTDIR}/_ext/935134272/timers.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -I"../../src" -I"../../ece118-library/templates" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/935134272/timers.o.d" -o ${OBJECTDIR}/_ext/935134272/timers.o /Users/shyam/ece118-robot/ece118-library/src/timers.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1400187755/TemplateEventChecker.o: /Users/shyam/ece118-robot/ece118-library/templates/TemplateEventChecker.c  .generated_files/flags/default/7dcf009b4fe0ad8ff3d5a52898e575d7048f4517 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1400187755" 
	@${RM} ${OBJECTDIR}/_ext/1400187755/TemplateEventChecker.o.d 
	@${RM} ${OBJECTDIR}/_ext/1400187755/TemplateEventChecker.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -I"../../src" -I"../../ece118-library/templates" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/1400187755/TemplateEventChecker.o.d" -o ${OBJECTDIR}/_ext/1400187755/TemplateEventChecker.o /Users/shyam/ece118-robot/ece118-library/templates/TemplateEventChecker.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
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
