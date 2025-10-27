#define __SFR_OFFSET 0
#include <avr/io.h>
.global main
.section .text
main:
    sbi DDRB, DDB5          ; PB5 output
loop:
    sbi PORTB, PORTB5       ; LED on
    rcall delay_half
    cbi PORTB, PORTB5       ; LED off
    rcall delay_half
    rjmp loop
delay_half:
    ldi r18, 32
L1: ldi r19, 255
L2: ldi r20, 255
L3: dec r20
    brne L3
    dec r19
    brne L2
    dec r18
    brne L1
    ret
