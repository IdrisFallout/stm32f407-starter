/* Linker script for STM32F407VGT6 (1 MB Flash, 128 KB main RAM) */

/* The first function that runs after reset */
ENTRY(Reset_Handler)

/* Where Flash and RAM live in the chip's address space */
MEMORY
{
    FLASH (rx)  : ORIGIN = 0x08000000, LENGTH = 1024K
    RAM   (rwx) : ORIGIN = 0x20000000, LENGTH = 128K
}

/* Stack starts at the very top of RAM and grows downward */
_estack = ORIGIN(RAM) + LENGTH(RAM);

SECTIONS
{
    /* 1. Vector table must be first in Flash: the CPU reads it at boot */
    .isr_vector :
    {
        KEEP(*(.isr_vector))
    } > FLASH

    /* 2. Code and read-only data (constants) live in Flash */
    .text :
    {
        *(.text*)
        *(.rodata*)
        . = ALIGN(4);
    } > FLASH

    /* 3. Initialised globals: stored in Flash, but used from RAM.
          Reset_Handler copies them across at startup. */
    _sidata = LOADADDR(.data);   /* where the data sits in Flash */

    .data :
    {
        . = ALIGN(4);
        _sdata = .;              /* start in RAM */
        *(.data*)
        . = ALIGN(4);
        _edata = .;              /* end in RAM */
    } > RAM AT > FLASH

    /* 4. Uninitialised globals: only exist in RAM, zeroed at startup */
    .bss :
    {
        . = ALIGN(4);
        _sbss = .;
        *(.bss*)
        *(COMMON)
        . = ALIGN(4);
        _ebss = .;
    } > RAM
}
