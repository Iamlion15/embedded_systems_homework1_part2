# Lab 1 Part Two - LED Blinking with Assembly Language

## Project Description
This project is for the Embedded Systems Development course. The goal is to write an assembly language program for the PIC16F877A microcontroller that blinks 2 LEDs.

## What This Project Does
The program blinks two LEDs connected to **RB0 and RB1** pins of PORTB. The LEDs turn on and off continuously with a delay in between.

## Components Used
- **Microcontroller**: PIC16F877A
- **LEDs**: 2 LEDs connected to RB0 and RB1
- **Resistors**: 220Ω - 1kΩ current-limiting resistors for each LED
- **Crystal Oscillator**: 20MHz with 22pF capacitors
- **Power Supply**: 5V DC

## Software Tools
- **MPLAB X IDE**: Version 5.5
- **Compiler**: XC8 v2.35 (pic-as assembler)
- **Simulation**: Proteus 8

## How It Works
1. The program initializes PORTB and sets RB0 and RB1 as outputs
2. It turns on both LEDs (sends 0x03 to PORTB)
3. Waits for a delay
4. Turns off both LEDs (sends 0x00 to PORTB)
5. Waits for another delay
6. Repeats the process in an infinite loop

## Circuit Connections
- Connect LEDs to RB0 and RB1 pins
- Each LED should have a resistor in series (220Ω recommended)
- Connect the other end to ground (GND)
- Don't forget the crystal oscillator and power connections

## Files Included
- `led_on_assembly.asm` - Main assembly source code
- `embedded_system_proteus` - Proteus simulation
- `LED_assembly.X.production.hex` - Compiled HEX file for simulation

## How to Run
1. Open the project in MPLAB X IDE
2. Build the project (it should compile without errors)
3. Open the Proteus simulation file
4. Load the generated HEX file into the PIC16F877A component
5. Run the simulation and watch the LEDs blink

## Notes
- This code uses the pic-as assembler syntax (XC8 v2.35)
- The delay is created using nested loops with two counters
- Binary value 0x03 = 00000011 turns on RB0 and RB1

## Course
04-633 A: Embedded Systems Development  
Date: February 06, 2025