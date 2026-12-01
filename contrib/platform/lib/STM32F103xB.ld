/**
 * @file STM32F103xB.ld
 *
 * Linker script snippet for STM32F103xB.
 */

MEMORY {
    IROM (rx)  : ORIGIN = 0x08000000, LENGTH = 128K
    IRAM (rwx) : ORIGIN = 0x20000000, LENGTH = 20K
}