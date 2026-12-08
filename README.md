# STM32F407 Discovery - Bare-metal Starter

Empty C template for the STM32F407VGT6 Discovery board. No vendor libraries.

## Files
- `main.c`    - `setup()` runs once, `loop()` repeats forever
- `board.c/h` - board-specific hardware init
- `startup.c` - vector table and reset handler (boilerplate)
- `linker.ld` - memory map (1 MB Flash, 128 KB RAM)
- `Makefile`  - build and flash

## Requirements
`arm-none-eabi-gcc`, `make`, `openocd`

## Usage
    make          # build
    make flash    # program the board over ST-LINK
    make clean    # remove build output

## New project from this template
Click "Use this template" on GitHub, or:

    gh repo create my-project --template <your-username>/stm32f407-starter --clone --private

To add a source file, create it and add it to `SRCS` in the Makefile.
