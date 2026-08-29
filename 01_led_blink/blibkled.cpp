#include <stdio.h>
#include "pico/stdlib.h"
//Note: I removed the cyw43_arch_init(); because you don't need it for external LEDs
#define led 15
#define button 14

int main() {
    stdio_init_all();

    gpio_init(led);
    gpio_set_dir(led, GPIO_OUT);
    // No pull-up on outputs!

    gpio_init(button);
    gpio_set_dir(button, GPIO_IN);
    gpio_pull_up(button); // Pull-up on inputs!

    while (true) {
        bool button_state = gpio_get(button);
        
        if(button_state == 0) { // 0 means PRESSED (because of pull-up)
            gpio_put(led, 1);    // Turn LED ON
        }
        else {
            gpio_put(led, 0);    // Turn LED OFF
        }
        
        sleep_ms(20); // Small delay for stability
    }
}
