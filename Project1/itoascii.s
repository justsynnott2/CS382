/*  
    Name: Justin Synnott
    Pledge: I pledge my honor that I have abided by the Stevens Honor System
 */

.global itoascii
.global resetbuffer

itoascii:
   SUB SP, SP, 8
   STR X30, [SP]
   MOV X10, X0    //Puts a copy of num into X10
   BL digitcounter   //Counts digits of num
   MOV X1, X0       //Moves the result of digitcount to X1
   MOV X12, 0       //Counter for times through loop
   ADR X13, buffer   //Address of buffer


AL:CBZ X1, endA
   MOV X0, X10
   MOV X11, X1       //Puts a copy of the digit counter into X11
   BL grabfront
   MOV X1, X11             //Restores value of counter back into X1
   MOV X14, X0             //Copys value of digit into X14
   ADD X0, X0, '0'         //Converts singular digit to ascii
   STRB W0, [X13, X12]     //Stores ascii value into buffer
   
   MOV X0, X14              //Moves digit to X0 for function call
   BL pow10                 //Calls pow10(X0, X1)
   MOV X1, X11             //Restores value of counter back into X1
   SUB X10, X10, X0       //Decrements num by 1 digit by subtracting the value of the digit * 10^digitcount

   SUB X1, X1, 1           //Decrements digit counter
   ADD X12, X12, 1         //Increment loop counter

   B AL

endA:MOV X0, X13
   LDR X30, [SP]
   ADD SP, SP, 8

   RET


//int digitcounter(int num): Counts the digits of inputted number
digitcounter:
   MOV X1, 0   //Counter
   MOV X2, 10  //Constant for division
DCL:CBZ X0, endDC  //if num = 0
   UDIV X0, X0, X2  //Divides num by 10 (removes a digit)
   ADD X1, X1, 1 //Increments counter
   B DCL //Loops

zcase:ADD X1, X1, 1

endDC:CBZ X1, zcase
   MOV X0, X1 //Moves counter to be returned
   RET

//int grabdig(int num, int digits): Grabs front digit from number
grabfront:
   SUB X1, X1, 1  //Subtract digitcount by 1 so one digit is left at end of loop
   MOV X2, 10  //Constant for division
GFL:CBZ X1, endGF
   UDIV X0, X0, X2   //Divide num by 10 to remove a digit
   SUB X1, X1, 1     //Decrement digitcounter
   B GFL
endGF:RET

//int pow10(int num, int expo): multiplies num by 10^expo
pow10:
   SUB X1, X1, 1     //Subtract 1 to accomadate for 0th place (place counter)
   MOV X2, 10        //Constant for multiplication
PL:CBZ X1, endP      //if power of int = 0
   MUL X0, X0, X2    //Multiplies num by 10
   SUB X1, X1, 1     //Decrements place counter
   B PL
endP:RET

//void resetbuffer(string): sets a string to null
resetbuffer:
   MOV X15, 0              //ascii value for null
RBL:CBZ X12, RSend         //X12 = number of times itoascii loop iterated, when = 0 jump to RSend
   STRB W15, [X13, X12]    //Stores null into element of buffer
   SUB X12, X12, 1         //Decrements loop counter
   B RBL
RSend:STRB W15, [X13]      //Stores null into element 0 of buffer
   RET   




.data
    /* Put the converted string into buffer,
       and return the address of buffer */
    buffer: .fill 128, 1, 0


