
/*  Name: Justin Synnott
    Pledge: I pledge my honor that I have abided by the Stevens Honor System
 */

.global pringle

//pringle(string, arr1, len1, arr2, len2, arr3, len3)
pringle:
    SUB SP, SP, 64
    STR X30, [SP]
    STR X0, [SP, 8]
    STR X1, [SP, 16]
    STR X2, [SP, 24]
    STR X3, [SP, 32]
    STR X4, [SP, 40]
    STR X5, [SP, 48]
    STR X2, [SP, 56]
    //Womp womp


/*
    Declare .data here if you need.
*/
