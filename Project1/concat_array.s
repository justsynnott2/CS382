/*  Name: Justin Synnott
    Pledge: I pledge my honor that I have abided by the Stevens Honor System
 */

.global concat_array

concat_array:
   SUB SP, SP, 40
   STR X30, [SP]

   STR X1, [SP, 8]   //Array Length
   MOV X2, 0         //Initial value of all counting variables
   STR X2, [SP, 16]  //Counter for incrementing through elements of array
   STR X2, [SP, 24]  //Current index in string
   STR X0, [SP, 32]  //Pointer to array

CAL:CBZ X1, CAend

   //Loads the current element of the array into X0
   LDR X1, [SP, 16]
   LDR X0, [SP, 32]
   LDR X0, [X0, X1]

   BL itoascii    //Converts current character to ascii

   ADR X1, concat_array_outstr      //Stores address of concat_array_outstr to X1
   BL putstring                     //Calls putstring to copy converted integer to concat_array_outstr

   MOV X3, 32           //Ascii for SPACE
   LDR X2, [SP, 24]     //Current array index
   STRB W3, [X1, X2]    //Adds space to string
   ADD X2, X2, 1        //Increments string index
   STR X2, [SP, 24]     //Stores back string index

   LDR X1, [SP, 16]     //Updates array counter to grab next element
   ADD X1, X1, 8
   STR X1, [SP, 16]

   LDR X1, [SP, 8]   //Decrements array length for loop condition
   SUB X1, X1, 1
   STR X1, [SP, 8]

   BL resetbuffer   //Calls resetbuffer which resets the values in the string used by itoascii
   B CAL

CAend:LDR X30, [SP]
   ADD SP, SP, 40
   ADR X0, concat_array_outstr
   RET
   



//int putstring(string pointer, string pointer): Stores a character into address one bit at a time, returns length of string added
putstring:
   MOV X2, 0            //Iterator to traverse string
   LDR X3, [SP, 24]     //Next element in outstr
PSL:LDRB W4, [X0, X2]   //Loads single character
   CBZ X4, PSend        //if character is null terminator jump to end
   STRB W4, [X1, X3]    //Stores character in concat_array_outstr
   ADD X2, X2, 1        //Increments counters
   ADD X3, X3, 1        
   B PSL
PSend: MOV X0, X2
   STR X3, [SP, 24]
   RET

.data
    /* Put the converted string into concat_array_outstrer,
       and return the address of concat_array_outstr */
    concat_array_outstr:  .fill 1024, 1, 0

