ENTRY(Reset_Handler)

MEMORY
{
    FLASH (rx)  : ORIGIN = 0x00000000, LENGTH = 256K
    SRAM  (rwx) : ORIGIN = 0x20000000, LENGTH = 64K
}

/* Top of 64KB SRAM = Initial MSP value (0x20010000) */
_estack = ORIGIN(SRAM) + LENGTH(SRAM);

SECTIONS
{
    /* Vector table MUST be the very first thing at 0x00000000 */
    .vectors :
    {
        KEEP(*(.vectors))
    } > FLASH

    /* Program code */
    .text :
    {
        *(.text*)
        *(.rodata*)
    } > FLASH

    /* Initialized variables */
    .data :
    {
        *(.data*)
    } > SRAM AT > FLASH

    /* Uninitialized variables */
    .bss :
    {
        *(.bss*)
        *(COMMON)
    } > SRAM
}
