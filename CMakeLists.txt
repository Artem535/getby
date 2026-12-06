cmake_minimum_required(VERSION 3.24)

project(getby
    VERSION 0.1.0
    DESCRIPTION "Доживём — локальный помощник по бюджету"
    LANGUAGES CXX
)

set(CMAKE_CXX_STANDARD 23)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

if(CMAKE_CXX_COMPILER_ID MATCHES "GNU|Clang")
    add_compile_options(-Wall -Wextra -Wpedantic -Wshadow)
endif()

enable_testing()

option(GETBY_BUILD_UI "Build the Qt Quick UI" ON)

add_subdirectory(libs/domain)

if(GETBY_BUILD_UI)
    add_subdirectory(ui)
endif()
