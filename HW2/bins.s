/**
 * Name: Justin Synnott
 * Pledge: I pledge my honor that I have abided by the Stevens Honor System
*/


.text
.global _start

_start:

    ADR X0, arr
    ADR X1, length
    LDR X1, [X1]
    ADR X2, target
    LDR X2, [X2]

    MOV X12, 2          //Needed constant for division
    MOV X18, 8          //Needed constant for multiplication

    MOV X3, 0           //Represents Left Bound
    SUB X5, X1, 1       //Represents Right Bound

L:  CMP X3, X5          //Compare left and right bound
    B.GT N              //If left bound > right bound jump to N

    SUB X4, X5, X3      //Middle = (Right - Left) / 2
    UDIV X4, X4, X12    //Middle of arr
    ADD X4, X4, X3      //Accounts for searching upper half of array

    MUL X4, X4, X18     //Multiplies by 8 to find array offset
    LDR X6, [X0, X4]    //Loads the middle element of array
    UDIV X4, X4, X18    //Resets middle to original value

    CMP X6, X2          //Compares middle to target
    B.EQ Y              //If equal jump to Y

    CMP X2, X6
    B.GT GT             //If target is greater than target jump to GT

    MOV X5, X4          //If here, then target is less than: change right bound to middle - 1
    SUB X5, X5, 1       //Middle - 1
    B L                 //Jump to top of loop

GT: MOV X3, X4          //Change left bound to middle + 1
    ADD X3, X3, 1       //Middle + 1
    B L                 //Jump to top of loop

Y:  ADR X1, msg1
    MOV X2, 24
    B end

N:  ADR X1, msg2
    MOV X2, 28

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