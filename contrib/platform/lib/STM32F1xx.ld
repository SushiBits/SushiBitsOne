/**
 * @file STM32F1xx.ld
 *
 * Linker script snippet for STM32F1xx.
 */

ENTRY(Reset_IRQHandler);
EXTERN(vector);

SECTIONS
{
	. = ORIGIN(IROM);
	
	/* The interrupt vector is copied into SRAM at reset and VTOR points at the
	 * copy, so handlers can be redirected at run time. The load image sits at
	 * the bottom of flash.
	 */
	.vector :
	{
		PROVIDE(__vector_start__ = .);
        PROVIDE(__vector_load__ = LOADADDR(.vector));
		KEEP(*(.vector))
		ASSERT(. != __vector_start__, "The interrupt vector is missing.");
		. = ALIGN(4);
        PROVIDE(__vector_end__ = .);
	} > IRAM AT > IROM
    
	/* Now comes the bulk of the application code in Flash. */
	.text :
	{
		*(.text*)
	} > IROM
	
	.rodata :
	{
		*(.rodata*)
	} > IROM

	.init :
	{
		KEEP(*(.init))
	} > IROM
	
	.fini :
	{
		KEEP(*(.fini))
	} > IROM
	
    /*
     * Stack unwinding and exception handling sections.
     *
     * ARM compilers emit object files with .ARM.extab and .ARM.exidx sections
     * when using C++ exceptions. Also, at least GCC emits those sections when
     * dividing large numbers (64-bit) in C. So we have to handle them.
     *
     * (ARM uses .ARM.extab and .ARM.exidx instead of the .eh_frame section
     * used on x86.)
     */
    .ARM.extab : /* exception unwinding information */
    {
        *(.ARM.extab*)
    } > IROM
    
    .ARM.exidx : /* index entries for section unwinding */
    {
        *(.ARM.exidx*)
    } > IROM

    /*
     * Newlib and Eglibc (at least) need these for C++ support.
     *
     * (Copied from Sourcery CodeBench Lite: arm-none-eabi-gcc -V)
     */
    .preinit_array (READONLY) :
    {
        PROVIDE_HIDDEN(__preinit_array_start = .);
        KEEP(*(.preinit_array*))
        PROVIDE_HIDDEN(__preinit_array_end = .);
    } > IROM
    
    .init_array (READONLY) :
    {
        PROVIDE_HIDDEN(__init_array_start = .);
        KEEP(*(SORT(.init_array.*)))
        KEEP(*(.init_array*))
        PROVIDE_HIDDEN(__init_array_end = .);
    } > IROM
    
    .fini_array (READONLY) :
    {
        PROVIDE_HIDDEN(__fini_array_start = .);
        KEEP(*(SORT(.fini_array.*)))
        KEEP(*(.fini_array*))
        PROVIDE_HIDDEN(__fini_array_end = .);
    } > IROM
    
    . = ALIGN(4);
    
    /* Now we are into the data sections. Those sections are located in various
     * volatile memory locations but have a copy of their contents stored in
     * Flash. Instead of the usual sidata symbol, the GNU LD LOADADDR() is used to.
     */
    
    .data :
    {
        PROVIDE(__data_start__ = .);
        PROVIDE(__data_load__ = LOADADDR(.data));
		*(vtable)
		*(.data*)
		. = ALIGN(4);
        PROVIDE(__data_end__ = .);
    } > IRAM AT > IROM
    
    /* The bss section does not contain data, and is instead zeroed. */
    .bss :
    {
		PROVIDE(__bss_start__ = .);
		*(.bss*)
		. = ALIGN(4);
		PROVIDE(__bss_end__ = .);
    } > IRAM
	
    /* Stack */
    PROVIDE(__stack = ORIGIN(IRAM) + LENGTH(IRAM));
}