/*
 * RISC-V Architecture and Verification
 * Day 1 - Experiment 01
 * Experiment ID : RV_D1SK2_L1
 * Program       : Sum of Integers from 1 to N
 * Author        : Madhurima Jindamwar
 */

#include <stdio.h>
int main()
{
    // Variable declaration and initialization
    int i;
    int sum = 0;
    int n = 9;
    // Calculate the sum of integers from 1 to N
    for (i = 1; i <= n; i++)
    {
        sum = sum + i;
    }
    // Display the result
    printf("The sum of numbers from 1 to %d is %d\n", n, sum);
    return 0;
}
