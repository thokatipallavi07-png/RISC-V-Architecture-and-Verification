/*
 * RISC-V Architecture and Verification
 * Day 2 - Application Binary Interface (ABI)
 * Experiment ID : RV_D2SK2_L1
 * Program       : Assembly Function for Sum of Integers
 * Author        : Madhurima Jindamwar
 */

.section .text
.global load
.type load, @function

load:
    add     a4, a0, zero    # Initialize sum
    add     a2, a0, zero    # Initialize counter
    add     a3, a1, zero    # Store upper limit

loop:
    add     a4, a4, a2      # Sum = Sum + Counter
    addi    a2, a2, 1       # Increment counter
    blt     a2, a3, loop    # Repeat until counter reaches limit

    add     a0, a4, zero    # Store result in return register
    ret                     # Return to calling function

.size load, .-load
