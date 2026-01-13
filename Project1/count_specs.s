
/*  Name: Justin Synnott
    Pledge: I pledge my honor that I have abided by the Stevens Honor System
 */

.global count_specs

count_specs:
    MOV X1, 0       //Spec Counter
    MOV X2, 0       //String Iterator
    MOV X3, 37      //ascii for "%"
    MOV X4, 97      //ascii for "a"

CSL:LDRB W5, [X0, X2]   //Loads character of string to be checked
    CBZ X5, CSend       //If character is null terminator jump to CSend
    ADD X2, X2, 1       //Increases string iterator

    CMP X5, X3          //Compares current character to "%"
    B.NE CSL            //If character is not "%" move on to next character

ack:LDRB W5, [X0, X2]   //If reached, character was "%", now load the next character
    ADD X2, X2, 1       //Increases string iterator
    CMP X5, X4          //Compares current character to "a"
    B.EQ spec            //If character is "a" move to increment counter

    CMP X5, X3          //Compares current character to "%"
    B.EQ ack            //If is, move up to check for "a"
    B CSL               //If not move to next character

spec:ADD X1, X1, 1       //If reached, found "%a", increment counter
    B CSL               //Back to top of loop

CSend:MOV X0, X1        //Moves counter to be returned
    RET


/*
    Declare .data here if you need.
*/
