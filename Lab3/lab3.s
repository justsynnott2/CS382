/*
Justin Synnott
I pledge my honor that I have abided by the Stevens Honor System
*/
.text
.global _start

_start:
    ADR X1, vec1        //Loads the address of vec1 into X1
    ADR X2, vec2        //Loads the address of vec2 into X2
    ADR X3, dot         //Loads the address of dot into X3

    LDR X4, [X1]        //Loads the first element of vec1 into X4
    LDR X5, [X2]        //Loads the first element of vec2 into X5
    LDR X6, [X3]        //Loads the value of dot into X3
    MUL X7, X4, X5      //Multiply first element of vec1 (X4) and vec2 (X5) and puts it into X7
    ADD X6, X6, X7      //Adds the product of the first elements (X7) to the value of dot (X6)

    LDR X4, [X1, 8]     //Loads the second element of vec1 into X4
    LDR X5, [X2, 8]     //Loads the second element of vec2 into X5
    MUL X7, X4, X5      //Multiply second element of vec1 (X4) and vec2 (X5) and puts it into X7
    ADD X6, X6, X7      //Adds the product of the second elements (X7) to the value of dot (X6)

    LDR X4, [X1, 16]    //Loads the third element of vec1 into X4
    LDR X5, [X2, 16]    //Loads the third element of vec2 into X5
    MUL X7, X4, X5      //Multiply third element of vec1 (X4) and vec2 (X5) and puts it into X7
    ADD X6, X6, X7      //Adds the product of the second elements (X7) to the value of dot (X6)
    STR X6, [X3]        //Stores the updated value of dot (X6) back into dot (X3)

    MOV     X0, 0       /* status < - 0 */
    MOV     X8, 93      /* exit() is system call #93 */
    SVC     0           /* invoke system call */

.data
vec1: .quad 10, 20, 30
vec2: .quad 1, 2, 3
dot: .quad 0