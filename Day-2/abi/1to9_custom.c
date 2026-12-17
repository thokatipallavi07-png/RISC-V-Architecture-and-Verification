/*
 * RISC-V Architecture and Verification
 * Day 2 - Application Binary Interface (ABI)
 * Experiment ID : RV_D2SK2_L3
 * Program       : Sum of Integers Using Assembly Function
 * Author        : Madhurima Jindamwar
 */

#include <stdio.h>

// External assembly function declaration
extern int load(int x, int y);

int main()
{
    // Variable initialization
    int result = 0;
    int count = 9;

    // Calling the assembly function
    result = load(0, count + 1);

    // Display the calculated result
    printf("Sum of numbers from 1 to %d is %d\n", count, result);

    return 0;
}
