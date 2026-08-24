#include <stdio.h>
#include "pico/stdlib.h"
#include "pico/cyw43_arch.h"

#define led 1

int main() {
    stdio_init_all();
    cyw43_arch_init(); 

    gpio_init(led);
    gpio_set_dir(led, GPIO_OUT);
    gpio_pull_up(led);

    while (true) {
        gpio_put(led,1);
        sleep_ms(500);
        gpio_put(led,0);
        sleep_ms(500);
    }
}
