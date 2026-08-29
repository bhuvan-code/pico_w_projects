#include <stdio.h>
#include "pico/stdlib.h"

#define led 15
#define button 14
bool last_button_state = 1; // Assume button is not pressed at start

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
        int current_button_state;
        current_button_state = button_state;
        if (current_button_state ==1 && last_button_state==0) {
            printf("Button pressed!\n");
        }else if (current_button_state ==0 && last_button_state==1) {
            printf("Button released!\n");
        }

        if(button_state == 0) { // 0 means PRESSED (because of pull-up)
            gpio_put(led, 1);    // Turn LED ON
        
        }
        else {
            gpio_put(led, 0);    // Turn LED OFF
        }
        
        sleep_ms(20); // Small delay for stability
        last_button_state = current_button_state; // Update last button state
    }
}
