MCU = atmega328p
F_CPU = 16000000UL
PORT = COM3

AVRDUDE = avrdude
AVRDUDE_CONF = C:\Users\xb139\AppData\Local\Arduino15\packages\arduino\tools\avrdude\6.3.0-arduino17\etc\avrdude.conf

CC = avr-gcc
OBJCOPY = avr-objcopy

CFLAGS = -mmcu=$(MCU) -DF_CPU=$(F_CPU) -Os

TARGET = main

all: $(TARGET).hex

$(TARGET).elf: $(TARGET).c
	$(CC) $(CFLAGS) $(TARGET).c -o $(TARGET).elf

$(TARGET).hex: $(TARGET).elf
	$(OBJCOPY) -O ihex -R .eeprom $(TARGET).elf $(TARGET).hex

flash: $(TARGET).hex
	$(AVRDUDE) -C "$(AVRDUDE_CONF)" -c arduino -p $(MCU) -P $(PORT) -b 115200 -U flash:w:$(TARGET).hex:i

clean:
	del *.elf *.hex 2> NUL || true
