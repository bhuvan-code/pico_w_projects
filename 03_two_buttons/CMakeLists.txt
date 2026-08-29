cmake_minimum_required(VERSION 3.13)

include(pico_sdk_import.cmake)

project(two_buttons C CXX)

set(PICO_BOARD pico_w CACHE STRING "Board type")

pico_sdk_init()

add_executable(two_buttons main.cpp)

target_link_libraries(two_buttons
    pico_stdlib
    hardware_gpio
)

pico_add_extra_outputs(two_buttons)

pico_enable_stdio_usb(two_buttons 1)
pico_enable_stdio_uart(two_buttons 0)

