include("${CMAKE_CURRENT_LIST_DIR}/rule.cmake")
include("${CMAKE_CURRENT_LIST_DIR}/file.cmake")

set(template_default_library_list )

# Handle files with suffix s, for group default-XC32
if(template_default_default_XC32_FILE_TYPE_assemble)
add_library(template_default_default_XC32_assemble OBJECT ${template_default_default_XC32_FILE_TYPE_assemble})
    template_default_default_XC32_assemble_rule(template_default_default_XC32_assemble)
    list(APPEND template_default_library_list "$<TARGET_OBJECTS:template_default_default_XC32_assemble>")

endif()

# Handle files with suffix S, for group default-XC32
if(template_default_default_XC32_FILE_TYPE_assembleWithPreprocess)
add_library(template_default_default_XC32_assembleWithPreprocess OBJECT ${template_default_default_XC32_FILE_TYPE_assembleWithPreprocess})
    template_default_default_XC32_assembleWithPreprocess_rule(template_default_default_XC32_assembleWithPreprocess)
    list(APPEND template_default_library_list "$<TARGET_OBJECTS:template_default_default_XC32_assembleWithPreprocess>")

endif()

# Handle files with suffix [cC], for group default-XC32
if(template_default_default_XC32_FILE_TYPE_compile)
add_library(template_default_default_XC32_compile OBJECT ${template_default_default_XC32_FILE_TYPE_compile})
    template_default_default_XC32_compile_rule(template_default_default_XC32_compile)
    list(APPEND template_default_library_list "$<TARGET_OBJECTS:template_default_default_XC32_compile>")

endif()

# Handle files with suffix cpp, for group default-XC32
if(template_default_default_XC32_FILE_TYPE_compile_cpp)
add_library(template_default_default_XC32_compile_cpp OBJECT ${template_default_default_XC32_FILE_TYPE_compile_cpp})
    template_default_default_XC32_compile_cpp_rule(template_default_default_XC32_compile_cpp)
    list(APPEND template_default_library_list "$<TARGET_OBJECTS:template_default_default_XC32_compile_cpp>")

endif()

# Handle files with suffix [cC], for group default-XC32
if(template_default_default_XC32_FILE_TYPE_dependentObject)
add_library(template_default_default_XC32_dependentObject OBJECT ${template_default_default_XC32_FILE_TYPE_dependentObject})
    template_default_default_XC32_dependentObject_rule(template_default_default_XC32_dependentObject)
    list(APPEND template_default_library_list "$<TARGET_OBJECTS:template_default_default_XC32_dependentObject>")

endif()


# Main target for this project
add_executable(template_default_image_1qYDCaqB ${template_default_library_list})

set_target_properties(template_default_image_1qYDCaqB PROPERTIES
    OUTPUT_NAME "default"
    SUFFIX ".elf"
    RUNTIME_OUTPUT_DIRECTORY "${template_default_output_dir}")
target_link_libraries(template_default_image_1qYDCaqB PRIVATE ${template_default_default_XC32_FILE_TYPE_link})

# Add the link options from the rule file.
template_default_link_rule( template_default_image_1qYDCaqB)

# Add bin2hex target for converting built file to a .hex file.
string(REGEX REPLACE [.]elf$ .hex template_default_image_name_hex ${template_default_image_name})
add_custom_target(template_default_Bin2Hex ALL
    COMMAND ${MP_BIN2HEX} \"${template_default_output_dir}/${template_default_image_name}\"
    BYPRODUCTS ${template_default_output_dir}/${template_default_image_name_hex}
    COMMENT "Convert built file to .hex")
add_dependencies(template_default_Bin2Hex template_default_image_1qYDCaqB)



