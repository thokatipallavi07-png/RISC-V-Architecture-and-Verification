/*
 * RISC-V Architecture and Verification
 * Day 1 - Experiment 02
 * Experiment ID : RV_D1SK3_L3
 * Program       : 64-bit Signed and Unsigned Integer Limits
 * Author        : Madhurima Jindamwar
 */
#include <stdio.h>
#include <stdint.h>
#include <inttypes.h>
int main()
{
    // Declaration of 64-bit unsigned integers
    uint64_t unsigned_min = 0;
    uint64_t unsigned_max = UINT64_MAX;
    // Declaration of 64-bit signed integers
    int64_t signed_min = INT64_MIN;
    int64_t signed_max = INT64_MAX;
    // Display unsigned integer limits
    printf("64-bit Unsigned Integer Limits\n");
    printf("----------------------------------\n");
    printf("Minimum Value = %" PRIu64 "\n", unsigned_min);
    printf("Maximum Value = %" PRIu64 "\n", unsigned_max);
    // Display signed integer limits
    printf("\n64-bit Signed Integer Limits\n");
    printf("----------------------------------\n");
    printf("Minimum Value = %" PRId64 "\n", signed_min);
    printf("Maximum Value = %" PRId64 "\n", signed_max);
    return 0;
}
