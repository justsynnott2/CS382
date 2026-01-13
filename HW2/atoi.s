/**
 * Name: Justin Synnott
 * Pledge: I pledge my honor that I have abided by the Stevens Honor System
 */

.text
.global _start

//int charcounter(string): returns the number of characters in a strinf
charcounter:
CL: LDRB W4, [X1, X0]
    CBZ W4, CE
    ADD X0, X0, 1
    B CL
CE: RET

//int poweroften(int): returns 10 to the power of the number of current characters
poweroften:
    MOV X10, 10         //Constant 10
    MOV X11, X5         //Copy of char counter
PL: CBZ X11, PE         //If number of char = 0, jump to PE
    MUL X0, X0, X10     //Multiply X0 by 10
    SUB X11, X11, 1     //Decrease char counter by 1
    B PL
PE: RET

_start:

/* Add your code here */
    ADR X1, numstr          //Loads address of numstr into X0
    ADR X2, number          //Loads address of number into X1
    LDR X3, [X2]            //Loads value of number into X2

    MOV X0, 0               //Sets X0 to 0 for CharCounter function call
    BL charcounter
    MOV X5, X0              //Moves the return value of charcounter (number of characters into X5)
    SUB X5, X5, 1           //Subtracts one to account for index 0

    MOV X6, 0               //Counter for incrementing through string
L:  LDRB W4, [X1, X6]       //Loads a character from numstr
    CBZ W4, exit            //If char is null terminator, jump to exit
    ADD X6, X6, 1           //Increments counter
    SUB W4, W4, 48          //Subtracts char by 48 to account for ascii

    MOV X0, 1               //Move 1 into X0 for PowerOfTen function call
    BL poweroften
    SUB X5, X5, 1           //Decrements number of chars
    
    MUL X0, X0, X4
    ADD X3, X3, X0
    STR X3, [X2]
    B L

/* Do not change any part of the following code */
exit:
    MOV  X0, 1
    ADR  X1, number
    MOV  X2, 8
    MOV  X8, 64
    SVC  0
    MOV  X0, 0
    MOV  X8, 93
    SVC  0
    /* End of the code. */


/*
 * If you need additional data,
 * declare a .data segment and add the data here
 */






