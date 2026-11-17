# Makefile for STM32F407VG bare-metal project

TARGET  = blink
BUILD   = build

# Add new .c files here
SRCS    = main.c startup.c board.c
OBJS    = $(SRCS:%.c=$(BUILD)/%.o)

CC      = arm-none-eabi-gcc
OBJCOPY = arm-none-eabi-objcopy
SIZE    = arm-none-eabi-size

# Cortex-M4, Thumb instructions, software floating point (keeps things simple)
CFLAGS  = -mcpu=cortex-m4 -mthumb -mfloat-abi=soft
# -O0 = no optimisation (easier debugging), -g = debug info
CFLAGS += -O0 -g -Wall -ffreestanding

# Use our linker script, and do not link the standard startup/libc
LDFLAGS = -T linker.ld -nostdlib -Wl,-Map=$(BUILD)/$(TARGET).map

all: $(BUILD)/$(TARGET).elf $(BUILD)/$(TARGET).bin

# Link all object files into the final program
$(BUILD)/$(TARGET).elf: $(OBJS) linker.ld
	$(CC) $(CFLAGS) $(OBJS) $(LDFLAGS) -o $@
	$(SIZE) $@

# Compile each .c file into a .o file (-MMD tracks header dependencies)
$(BUILD)/%.o: %.c | $(BUILD)
	$(CC) $(CFLAGS) -MMD -MP -c $< -o $@

$(BUILD)/$(TARGET).bin: $(BUILD)/$(TARGET).elf
	$(OBJCOPY) -O binary $< $@

$(BUILD):
	mkdir -p $(BUILD)

# Program the board over the on-board ST-LINK
flash: $(BUILD)/$(TARGET).elf
	openocd -f interface/stlink.cfg -f target/stm32f4x.cfg \
		-c "program $< verify reset exit"

clean:
	rm -rf $(BUILD)

-include $(OBJS:.o=.d)

.PHONY: all flash clean
