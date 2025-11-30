\# AVR Bare-Metal LED Blink (ATmega328P / Arduino Uno)



A small bare-metal C program for the ATmega328P (Arduino Uno).  

It uses `avr-gcc`, `avrdude`, and a simple Makefile. No Arduino IDE or Arduino libraries.



The project toggles the on-board LED on pin PB5 (digital pin 13) using direct register access.



---



\## Build



Compile the code:



```bash

make





\##Flash



Upload firmware (adjust COM port in Makefile if needed):



make flash



