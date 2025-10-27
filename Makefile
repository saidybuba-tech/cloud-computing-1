MCU=atmega8
F_CPU=8000000UL
TARGET=build/main
SRC=src/main.S
CC=avr-gcc
CFLAGS=-mmcu=$(MCU) -DF_CPU=$(F_CPU) -Os -Wall -Wextra

all: $(TARGET).elf $(TARGET).hex
build: ; @mkdir -p build
$(TARGET).elf: build $(SRC) ; $(CC) $(CFLAGS) -o $@ $(SRC)
$(TARGET).hex: $(TARGET).elf ; avr-objcopy -O ihex -R .eeprom $< $@
clean: ; rm -rf build vcdout.vcd

RUN_AVR := $(HOME)/simavr_src/simavr/run_avr

run_regs: $(TARGET).elf
	@if [ ! -x "$(RUN_AVR)" ]; then echo "run_avr not found at $(RUN_AVR)"; exit 1; fi
	timeout 8s "$(RUN_AVR)" -m $(MCU) -f 8000000 -o vcdout.vcd \
	  -at PORTB=sram8@0x38/0xff -at PINB=sram8@0x36/0xff -at DDRB=sram8@0x37/0xff \
	  $(TARGET).elf || true

.PHONY: all clean run_regs
