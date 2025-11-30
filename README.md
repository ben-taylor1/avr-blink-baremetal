# AVR Bare-Metal LED Blink (ATmega328P / Arduino Uno)

A small bare-metal C program for the ATmega328P used on the Arduino Uno.
It uses avr-gcc, avrdude, and a simple Makefile. No Arduino IDE or Arduino libraries.

The program sets PB5 (Arduino pin 13) as an output and toggles it every 500 ms.

---

## Build

Compile the firmware:

make

---

## Flash

Upload the firmware (adjust COM port in the Makefile if needed):

make flash

---

## How it works

- PB5 is configured as an output using DDRB.
- PORTB is toggled to blink the on-board LED.
- Timing uses _delay_ms().
- Everything runs inside a normal main() function.

---

## Files

main.c  
Makefile  
README.md

---

## Hardware

- Arduino Uno / Elegoo Uno  
- ATmega328P @ 16 MHz  
- LED on PB5 (D13)
