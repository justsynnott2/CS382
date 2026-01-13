/*
Justin Synnott
I pledge my honor that I have abided by the Stevens Honor System
*/
.text
.global _start

_start:
    MOV     X0, 1       /* Moves 1 into address X0 */
    ADR     X1, msg     /* Loads the address of string msg into X1 */
    ADR     X2, len     /* Loads the address of quadword len into X2 */
    LDR     X2, [X2]    /* Loads the value of X2 (len) back into X2  */
    MOV     X8, 64      /* Moves 64 into address 64 */
    SVC     0           /* invoke system call */

    MOV     X0, 0       /* status < - 0 */
    MOV     X8, 93      /* exit() is system call #93 */
    SVC     0           /* invoke system call */

.data
msg: .string "Hello World!\n"
len: .quad 12