# The following variables contains the files used by the different stages of the build process.
set(template_default_default_XC32_FILE_TYPE_assemble)
set_source_files_properties(${template_default_default_XC32_FILE_TYPE_assemble} PROPERTIES LANGUAGE ASM)

# For assembly files, add "." to the include path for each file so that .include with a relative path works
foreach(source_file ${template_default_default_XC32_FILE_TYPE_assemble})
        set_source_files_properties(${source_file} PROPERTIES INCLUDE_DIRECTORIES "$<PATH:NORMAL_PATH,$<PATH:REMOVE_FILENAME,${source_file}>>")
endforeach()

set(template_default_default_XC32_FILE_TYPE_assembleWithPreprocess)
set_source_files_properties(${template_default_default_XC32_FILE_TYPE_assembleWithPreprocess} PROPERTIES LANGUAGE ASM)

# For assembly files, add "." to the include path for each file so that .include with a relative path works
foreach(source_file ${template_default_default_XC32_FILE_TYPE_assembleWithPreprocess})
        set_source_files_properties(${source_file} PROPERTIES INCLUDE_DIRECTORIES "$<PATH:NORMAL_PATH,$<PATH:REMOVE_FILENAME,${source_file}>>")
endforeach()

set(template_default_default_XC32_FILE_TYPE_compile
    "${CMAKE_CURRENT_SOURCE_DIR}/../../../../../ece118-library/src/AD.c"
    "${CMAKE_CURRENT_SOURCE_DIR}/../../../../../ece118-library/src/BOARD.c"
    "${CMAKE_CURRENT_SOURCE_DIR}/../../../../../ece118-library/src/ES_CheckEvents.c"
    "${CMAKE_CURRENT_SOURCE_DIR}/../../../../../ece118-library/src/ES_Framework.c"
    "${CMAKE_CURRENT_SOURCE_DIR}/../../../../../ece118-library/src/ES_KeyboardInput.c"
    "${CMAKE_CURRENT_SOURCE_DIR}/../../../../../ece118-library/src/ES_PostList.c"
    "${CMAKE_CURRENT_SOURCE_DIR}/../../../../../ece118-library/src/ES_Queue.c"
    "${CMAKE_CURRENT_SOURCE_DIR}/../../../../../ece118-library/src/ES_TattleTale.c"
    "${CMAKE_CURRENT_SOURCE_DIR}/../../../../../ece118-library/src/ES_Timers.c"
    "${CMAKE_CURRENT_SOURCE_DIR}/../../../../../ece118-library/src/IO_Ports.c"
    "${CMAKE_CURRENT_SOURCE_DIR}/../../../../../ece118-library/src/LED.c"
    "${CMAKE_CURRENT_SOURCE_DIR}/../../../../../ece118-library/src/RC_Servo.c"
    "${CMAKE_CURRENT_SOURCE_DIR}/../../../../../ece118-library/src/pwm.c"
    "${CMAKE_CURRENT_SOURCE_DIR}/../../../../../ece118-library/src/serial.c"
    "${CMAKE_CURRENT_SOURCE_DIR}/../../../../../ece118-library/src/timers.c"
    "${CMAKE_CURRENT_SOURCE_DIR}/../../../../../src/GYRO.c"
    "${CMAKE_CURRENT_SOURCE_DIR}/../../../../../src/GYRO_Drive.c"
    "${CMAKE_CURRENT_SOURCE_DIR}/../../../../../src/GYRO_EventChecker.c"
    "${CMAKE_CURRENT_SOURCE_DIR}/../../../../../src/GYRO_EyesService.c"
    "${CMAKE_CURRENT_SOURCE_DIR}/../../../../../src/GYRO_HSM.c"
    "${CMAKE_CURRENT_SOURCE_DIR}/../../../../../src/GYRO_HSM_AlignFrontWall.c"
    "${CMAKE_CURRENT_SOURCE_DIR}/../../../../../src/GYRO_HSM_FollowFrontWall.c"
    "${CMAKE_CURRENT_SOURCE_DIR}/../../../../../src/GYRO_HSM_FollowTopWall.c"
    "${CMAKE_CURRENT_SOURCE_DIR}/../../../../../src/GYRO_HSM_LocateBeacon.c"
    "${CMAKE_CURRENT_SOURCE_DIR}/../../../../../src/GYRO_TapeService.c")
set_source_files_properties(${template_default_default_XC32_FILE_TYPE_compile} PROPERTIES LANGUAGE C)
set(template_default_default_XC32_FILE_TYPE_compile_cpp)
set_source_files_properties(${template_default_default_XC32_FILE_TYPE_compile_cpp} PROPERTIES LANGUAGE CXX)
set(template_default_default_XC32_FILE_TYPE_link)
set(template_default_image_name "default.elf")
set(template_default_image_base_name "default")

# The output directory of the final image.
set(template_default_output_dir "${CMAKE_CURRENT_SOURCE_DIR}/../../../out/template")

# The full path to the final image.
set(template_default_full_path_to_image ${template_default_output_dir}/${template_default_image_name})
