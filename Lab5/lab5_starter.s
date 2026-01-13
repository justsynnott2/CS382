/*
Justin Synnott
I pledge my honor that I have abided by the Stevens Honor System
*/
.text
.global _start
.extern printf


/* char _uppercase(char lower) */
_uppercase:
    /* Your code here 
        You must follow calling convention,
        and make this a procedure.
    */
    SUB W0, W0, 32  //Subtracting 32 from a lowercase letter's ascii results in the upper case form
    RET


/* int _toupper(char* string) */
_toupper:
    /* Your code here 
    
        You must call _uppercase() for every character in string.
        Both loop and recursion are good.

        You must follow calling convention,
        and make this a procedure.

    */
    SUB SP, SP, 16
    STR X30, [SP]   //Store the address to return to
    MOV X1, X0      //Hold address for now
    MOV X2, 0       //Counter

L:  LDRB W0, [X1, X2]   //Load a singular character from the string address
    CBZ W0, end         //Check if charcter is null terminator, if is jump to end
       
    BL _uppercase       //Call _uppercase with loaded character
    STRB W0, [X1, X2]    //On return store the updated charcter back into the string address
    ADD X2, X2, 1       //Increment counter by 1
    B L                 //Jump back to top of Loop

end:LDR X30, [SP]       //Put return address from start back into X30
    MOV X0, X2          //Return type is int so move counter to return address
    LDR X30, [SP]       //Load the return address stored
    ADD SP, SP, 16
    RET

_start:

    /* You code here:

        1. Call _toupper() to convert str;
        2. Call printf() to print outstr to show the result.
    
    */
    ADR X0, str     //Load address of str into X0

    BL _toupper     //Call _toupper with the addrss of str in X0

    MOV X1, X0          //Move the int returned in _toupper to X1 from X0
    ADR X0, outstr      //Load the address of outstr into X0
    ADR X2, str         //Load the address of str into X2

    BL printf           //Call printf with parameters (outstr, counter, and str)

    MOV  X0, 0
    MOV  X8, 93
    SVC  0


.data
str:    .string   "helloworld"
outstr: .string   "Converted %ld characters: %s\n"
