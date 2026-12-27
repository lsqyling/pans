cmake_minimum_required(VERSION 3.25)

project(
    pans
    VERSION 0.1.0
    DESCRIPTION "Pans (磐石) - a C++20 high-concurrency network framework"
    LANGUAGES CXX
)

list(APPEND CMAKE_MODULE_PATH "${CMAKE_CURRENT_SOURCE_DIR}/cmake")
include(CompilerOptions)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

if (NOT CMAKE_BUILD_TYPE AND NOT CMAKE_CONFIGURATION_TYPES)
    set(CMAKE_BUILD_TYPE Release CACHE STRING "Build type" FORCE)
    message(STATUS "No build type specified; defaulting to ${CMAKE_BUILD_TYPE}")
endif ()

add_executable(pans src/main.cpp)
target_include_directories(pans PRIVATE "${CMAKE_CURRENT_SOURCE_DIR}/include")
target_compile_features(pans PRIVATE cxx_std_20)
pans_enable_warnings(pans)
