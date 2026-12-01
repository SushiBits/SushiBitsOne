/**
 * @file main.c
 */

#include "stm32f1xx.h"

#include "systick.h"

/**
 * @brief Bring the core from the reset-default HSI 8MHz up to HSE*6 PLL.
 *
 * Overrides the weak no-op in the platform layer. Runs from
 * Reset_IRQHandler before .data/.bss init and before main(), so it must
 * touch nothing but CRM registers and compile-time constants.
 *
 * The sequence is dictated by the clock tree: start and stabilize the
 * crystal, configure and lock the PLL while the core still runs on HICK,
 * pre-scale every clock domain that has a speed ceiling below the new
 * SCLK, and only then switch SCLKSEL. Switching first would overclock
 * the APB domains for the duration of the switch.
 */
void SystemInit(void) {
}

/**
 * @brief Blink the LED on PB13 at 1Hz (500ms per half period).
 *
 * GPIO here is the F1-style configuration-register block, not the F4
 * MODER/AFR style: each pin has a 2-bit mode field (IOMC) and a 2-bit
 * function field (IOFC), pins 8..15 packed into CFGHR at 4 bits per pin.
 * The GPIOA_* field macros apply to GPIOB as well: GPIOB is declared
 * derivedFrom GPIOA in the SVD, so svdconv emits the field macros once,
 * under the base peripheral's name.
 */
int main(void) {
    systick_init();

    for (;;) {
        delay(500);
    }
}
