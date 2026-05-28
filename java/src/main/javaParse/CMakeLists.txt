cmake_minimum_required(VERSION 3.28)

project(java_parser)

set(CMAKE_C_STANDARD 11)
set(CMAKE_C_STANDARD_REQUIRED ON)

# Collect java parser source files
file(GLOB JAVA_PARSER_SOURCES "./*.c")

message(STATUS "Building java_parser for OHOS")

include_directories(
    "."
)

# Build libjava_parser.so
add_library(java_parser SHARED ${JAVA_PARSER_SOURCES})

# Strip symbols in Release build
if(CMAKE_BUILD_TYPE)
    if(${CMAKE_BUILD_TYPE} STREQUAL "Release")
        add_custom_command(TARGET ${PROJECT_NAME}
                    POST_BUILD
                    COMMAND ${CMAKE_STRIP} -s "$<TARGET_FILE:${PROJECT_NAME}>"
                  )
    endif()
endif()