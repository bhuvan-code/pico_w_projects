cmake_minimum_required(VERSION 3.13)

include(pico_sdk_import.cmake)

project(blibkled C CXX)

set(PICO_BOARD pico_w CACHE STRING "Board type")

pico_sdk_init()

add_executable(button_led main.cpp)


target_link_libraries(button_led
    pico_stdlib
    hardware_gpio
    hardware_adc
    hardware_pwm
    hardware_i2c
    hardware_spi
    hardware_uart
    hardware_timer
    hardware_irq
    hardware_dma
    hardware_resets
    hardware_clocks
    hardware_pll
    hardware_watchdog
    pico_cyw43_arch_none
    pico_stdio_usb
    pico_multicore
)

pico_add_extra_outputs(blibkled)
