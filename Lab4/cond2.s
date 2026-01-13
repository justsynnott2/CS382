/*
Justin Synnott
I pledge my honor that I have abided by the Stevens Honor System
*/
.text
.global _start
.extern scanf

_start:
    
    ADR   X0, fmt_str   // Load address of formated string
    ADR   X1, left      // Load &left
    ADR   X2, right     // Load &right
    ADR   X3, target    // Load &target
    BL    scanf         // scanf("%ld %ld %ld", &left, &right, &target);

    ADR   X1, left      // Load &left
    LDR   X1, [X1]      // Store left in X1
    ADR   X2, right     // Load &right
    LDR   X2, [X2]      // Store right in X2
    ADR   X3, target    // Load &target
    LDR   X3, [X3]      // Store target in X3

    /* Your code here */
    CMP X3, X1          // Compares X3 (target) and X1 (left bound)
    B.LT skp            // If X3 is less than X1 go to label skp
    CMP X3, X2          // Compares X3 (target) and X2 (right bound)
    B.GE skp            // If X3 is greater than or equal to X2 go to label skp
    
    MOV X0, 1           // Moves 1 into address X0
    ADR X1, yes         // Loads the address of string yes into X1
    ADR X2, len_yes     // Loads the address of quadword len_yes into X2
    LDR X2, [X2]        // Loads the value of X2 (len_yes) back into X2
    MOV X8, 64          // Moves 64 into address 64
    SVC 0               // invoke system call
    B exit              // Jump to exit

skp:MOV X0, 1           // Moves 1 into address X0
    ADR X1, no          // Loads the address of string no into X1
    ADR X2, len_no      // Loads the address of quadword len_no into X2
    LDR X2, [X2]        // Loads the value of X2 (len_no) back into X2
    MOV X8, 64          // Moves 64 into address 64
    SVC 0               // invoke system call

exit:
    MOV   X0, 0        // Pass 0 to exit()
    MOV   X8, 93       // Move syscall number 93 (exit) to X8
    SVC   0            // Invoke syscall

.data
    left:    .quad     5
    right:   .quad     7
    target:  .quad     6
    fmt_str: .string   "%ld%ld%ld"
    yes:     .string   "Target is in range\n"
    len_yes: .quad     19
    no:      .string   "Target is not in range\n"
    len_no:  .quad     23
