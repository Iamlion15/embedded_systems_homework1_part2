#include <xc.inc>

; Reserve RAM locations for counters
COUNTER1 equ 0x20
COUNTER2 equ 0x21

; Code section
psect resetVec,class=CODE,delta=2
    goto MAIN

psect code,delta=2

MAIN:
    clrw
    
    ; Bank 0
    bcf STATUS, 5
    bcf STATUS, 6
    clrf PORTB
    
    ; Bank 1 - Configure PORTB
    bsf STATUS, 5
    movlw 0x00
    movwf TRISB      ; Set PORTB as output (all pins)
    
    ; Bank 0
    bcf STATUS, 5

START:
    ; Turn ON RB0, RB1,
    movlw 0x03
    movwf PORTB
    call DELAY
    
    ; Turn OFF RB0, RB1, RB2
    movlw 0x00
    movwf PORTB
    call DELAY
    
    goto START

DELAY:
    movlw 0xFF
    movwf COUNTER2
DLOOP2:
    movlw 0xFF
    movwf COUNTER1
DLOOP1:
    decfsz COUNTER1, f
    goto DLOOP1
    decfsz COUNTER2, f
    goto DLOOP2
    return

END