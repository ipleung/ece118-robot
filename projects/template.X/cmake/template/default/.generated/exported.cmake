set(DEPENDENT_MP_BIN2HEXtemplate_default_1qYDCaqB "/Applications/microchip/xc32/v5.10/bin/xc32-bin2hex")
set(DEPENDENT_DEPENDENT_TARGET_ELFtemplate_default_1qYDCaqB ${CMAKE_CURRENT_LIST_DIR}/../../../../out/template/default.elf)
set(DEPENDENT_TARGET_DIRtemplate_default_1qYDCaqB ${CMAKE_CURRENT_LIST_DIR}/../../../../out/template)
set(DEPENDENT_BYPRODUCTStemplate_default_1qYDCaqB ${DEPENDENT_TARGET_DIRtemplate_default_1qYDCaqB}/${sourceFileNametemplate_default_1qYDCaqB}.c)
add_custom_command(
    OUTPUT ${DEPENDENT_TARGET_DIRtemplate_default_1qYDCaqB}/${sourceFileNametemplate_default_1qYDCaqB}.c
    COMMAND ${DEPENDENT_MP_BIN2HEXtemplate_default_1qYDCaqB} --image ${DEPENDENT_DEPENDENT_TARGET_ELFtemplate_default_1qYDCaqB} --image-generated-c ${sourceFileNametemplate_default_1qYDCaqB}.c --image-generated-h ${sourceFileNametemplate_default_1qYDCaqB}.h --image-copy-mode ${modetemplate_default_1qYDCaqB} --image-offset ${addresstemplate_default_1qYDCaqB} 
    WORKING_DIRECTORY ${DEPENDENT_TARGET_DIRtemplate_default_1qYDCaqB}
    DEPENDS ${DEPENDENT_DEPENDENT_TARGET_ELFtemplate_default_1qYDCaqB})
add_custom_target(
    dependent_produced_source_artifacttemplate_default_1qYDCaqB 
    DEPENDS ${DEPENDENT_TARGET_DIRtemplate_default_1qYDCaqB}/${sourceFileNametemplate_default_1qYDCaqB}.c
    )
