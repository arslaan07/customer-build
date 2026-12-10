cmake_minimum_required(VERSION 3.16)
project(lexhello CXX)

add_executable(lexhello main.cpp)

# Where LexActivator.h is, and which library file to link (set by build.sh)
target_include_directories(lexhello PRIVATE "${LEX_INCLUDE_DIR}")
target_link_libraries(lexhello PRIVATE "${LEX_LIB}")

# Run time: look for the LexActivator library next to the program
if(APPLE)
    set_target_properties(lexhello PROPERTIES BUILD_RPATH "@executable_path")
elseif(UNIX)
    set_target_properties(lexhello PROPERTIES BUILD_RPATH "\$ORIGIN")
endif()