#include <stdio.h>
#include "pico/stdlib.h"

#define led 15
#define button 14   // Button 1 turns LED ON
#define button2 13  // Button 2 turns LED OFF

int main() {
    stdio_init_all();

    gpio_init(led);
    gpio_set_dir(led, GPIO_OUT);

    gpio_init(button);
    gpio_set_dir(button, GPIO_IN);
    gpio_pull_up(button);

    gpio_init(button2);
    gpio_set_dir(button2, GPIO_IN);
    gpio_pull_up(button2);

    bool last_btn1 = 1; // 1 = not pressed
    bool last_btn2 = 1;

    while (true) {
        bool current_btn1 = gpio_get(button);
        bool current_btn2 = gpio_get(button2);
       
        // Edge detection for Button 1 (turns ON)
        if (current_btn1 == 0 && last_btn1 == 1) {
            gpio_put(led, 1);
            printf("Button 1 pressed - LED ON\n");
        }
        
        // Edge detection for Button 2 (turns OFF)
        if (current_btn2 == 0 && last_btn2 == 1) {
            gpio_put(led, 0);
            printf("Button 2 pressed - LED OFF\n");
        }

        sleep_ms(20); // debounce
        
        last_btn1 = current_btn1; // save state for next loop
        last_btn2 = current_btn2;
    }
}
