/**
 * Name: Justin Synnott
 * Pledge: I pledge my honor that I have abided by the Stevens Honor System
*/

.text
.global _start

_start:
    ADR X0, src_str     //Loads address of source string
    ADR X1, dst_str     //Loads address of destination string
    MOV X2, 0           //X2 will be a counter to grab each char

L:  LDRB W4, [X0, X2]   //Load a single char from source string
    CBZ W4, end         //Checks if char is null terminator, if jump to end

    STRB W4, [X1, X2]   //Stores character into destination string
    ADD X2, X2, 1       //Increments counter
    B L                 //Jumps to top of loop

end:MOV X0, 1
    MOV X8, 64
    SVC 0 

    MOV X0, 0
    MOV X8, 93
    SVC 0

/*
 * If you need additional data,
 * declare a .data segment and add the data here
 */