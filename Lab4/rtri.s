/*
Justin Synnott
I pledge my honor that I have abided by the Stevens Honor System
*/
.text
.global _start

_start:

    ADR X3, side_a      //Loads the address of side_a into X3
    ADR X4, side_b      //Loads the address of side_b into X4
    ADR X5, side_c      //Loads the address of side_c into X5

    LDR X3, [X3]        //Loads the value of side_a from its address in X3 back into X3
    LDR X4, [X4]        //Loads the value of side_b from its address in X4 back into X4
    LDR X5, [X5]        //Loads the value of side_c from its address in X5 back into X5

    MUL X3, X3, X3      //Loads the square of X3 back into X3
    MUL X4, X4, X4      //Loads the square of X4 back into X4
    MUL X5, X5, X5      //Loads the square of X5 back into X5
    ADD X6, X3, X4      //Loads the addition of X3 and X4 into X6
    SUB X6, X5, X6      //Loads the subtraction of X5 (square of hypontenuse) and X6 (addition of sqaured sides) into X6

    CBZ X6, tru         //If X6 (subtraction of hypontenuse^2 and added sides^2) equals 0 skip to label tru
    MOV X0, 1           //Moves 1 into address X0
    ADR X1, no          //Loads the address of string no into X1
    ADR X2, len_no      //Loads the address of quadword len_no into X2
    LDR X2, [X2]        //Loads the value of X2 (len_no) back into X2
    MOV X8, 64          //Moves 64 into address 64
    SVC 0               //invoke system call
    B end               //Jump to label end

tru:MOV X0, 1           //Moves 1 into address X0
    ADR X1, yes         //Loads the address of string yes into X1
    ADR X2, len_yes     //Loads the address of quadword len_yes into X2
    LDR X2, [X2]        //Loads the value of X2 (len_yes) back into X2
    MOV X8, 64          //Moves 64 into address 64
    SVC 0               //invoke system call
end:
    MOV     X0, 0       /* status < - 0 */
    MOV     X8, 93      /* exit() is system call #93 */
    SVC     0           /* invoke system call */

.data
side_a: .quad 3
side_b: .quad 4
side_c: .quad 5
yes: .string "It is a right triangle.\n"
len_yes: .quad 24
no: .string "It is not a right triangle.\n"
len_no: .quad 28