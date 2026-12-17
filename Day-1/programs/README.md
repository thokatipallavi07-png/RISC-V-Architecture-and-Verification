# Experiment 01 – Sum of Integers from 1 to N

![C](https://img.shields.io/badge/Language-C-blue)
![GCC](https://img.shields.io/badge/Compiler-GCC-green)
![Linux](https://img.shields.io/badge/Platform-Linux-orange)
![RISC-V](https://img.shields.io/badge/Architecture-RISC--V-red)

[Home](../../README.md) | [Day 1](../README.md) | [Screenshots](../screenshots/)

---

## 1. Experiment Details

| Parameter | Description |
| --- | --- |
| Experiment ID | RV_D1SK2_L1 |
| Experiment Name | Sum of Integers from 1 to N |
| Programming Language | C |
| Compiler | GCC |
| Operating System | Ubuntu Linux |
| Source File | sum1ton.c |

## 2. Aim

To write a C program to calculate the sum of integers from 1 to N using a for loop and verify its execution using the GCC compiler.

---

## 3. Theory

The sum of the first N natural numbers is obtained by adding all integers from 1 to N.

This experiment introduces fundamental programming concepts such as variable initialization, looping statements, arithmetic operations and program execution.

### Mathematical Expression

$$
S = \frac{N(N+1)}{2}
$$

For **N = 9**

$$
S = \frac{9(9+1)}{2}
$$

$$
S = 45
$$

---

## 4. Algorithm

1. Start the program.
2. Declare integer variables i, sum and n.
3. Initialize sum to 0 and n to 9.
4. Initialize the loop counter i to 1.
5. Check whether i is less than or equal to n.
6. Add the current value of i to sum.
7. Increment the loop counter.
8. Repeat until the loop condition becomes false.
9. Display the calculated sum.
10. Stop the program.

---

## 5. Flowchart

```mermaid
flowchart TD
    A([Start]) --> B[Initialize sum = 0 and n = 9]
    B --> C[Initialize i = 1]
    C --> D{Is i less than or equal to n?}
    D -->|Yes| E[sum = sum + i]
    E --> F[i = i + 1]
    F --> D
    D -->|No| G[Display Sum]
    G --> H([Stop])
```

---

## 6. Source Code

### sum1ton.c

```c
#include <stdio.h>

int main()
{
    int i;
    int sum = 0;
    int n = 9;

    for (i = 1; i <= n; i++)
    {
        sum = sum + i;
    }

    printf("The sum of numbers from 1 to %d is %d\n", n, sum);

    return 0;
}
```

---

## 7. Code Explanation

| Statement | Functionality |
| --- | --- |
| `#include <stdio.h>` | Includes the standard input and output library |
| `int main()` | Entry point of the program |
| `int i` | Declares the loop counter |
| `int sum = 0` | Initializes the accumulator |
| `int n = 9` | Defines the upper limit |
| `i = 1` | Initializes the loop counter |
| `i <= n` | Checks the loop condition |
| `i++` | Increments the counter |
| `sum = sum + i` | Accumulates the sum |
| `printf()` | Displays the output |
| `return 0` | Indicates successful termination |

---

## 8. Compilation and Execution

### Step 1 – Create the C Program

```bash
vim sum1ton.c
```

### Step 2 – Compile Using GCC

```bash
gcc sum1ton.c -o sum1ton
```

### Step 3 – Execute the Program

```bash
./sum1ton
```

### Step 4 – Expected Output

```text
The sum of numbers from 1 to 9 is 45
```

---

## 9. Iteration Analysis

| Iteration | Value of i | Previous Sum | Operation | Updated Sum |
| :---: | :---: | :---: | :---: | :---: |
| 1 | 1 | 0 | 0 + 1 | 1 |
| 2 | 2 | 1 | 1 + 2 | 3 |
| 3 | 3 | 3 | 3 + 3 | 6 |
| 4 | 4 | 6 | 6 + 4 | 10 |
| 5 | 5 | 10 | 10 + 5 | 15 |
| 6 | 6 | 15 | 15 + 6 | 21 |
| 7 | 7 | 21 | 21 + 7 | 28 |
| 8 | 8 | 28 | 28 + 8 | 36 |
| 9 | 9 | 36 | 36 + 9 | **45** |

---

## 10. Experimental Screenshots

### C Program Implementation

<!-- Add your source code screenshot here -->

### GCC Compilation and Execution

<!-- Add your terminal output screenshot here -->

---

## 11. Complexity Analysis

| Parameter | Complexity |
| --- | :---: |
| Time Complexity | O(N) |
| Space Complexity | O(1) |
| Number of Iterations | N |
| Number of Additions | N |

---

## 12. Result Verification

| Parameter | Value |
| --- | :---: |
| Input Value | 9 |
| Theoretical Output | 45 |
| Expected Program Output | 45 |
| Total Iterations | 9 |

The calculated sum of the first nine natural numbers is **45**, which agrees with the mathematical expression.

---

## 13. Learning Outcomes

- Understanding the basic structure of a C program.
- Implementing iterative statements using a for loop.
- Understanding arithmetic operations and accumulation.
- Compiling and executing C programs using GCC.
- Analyzing program execution and computational complexity.
- Establishing a foundation for RISC-V cross-compilation.

---

## 14. Conclusion

This experiment demonstrates the implementation of a C program to calculate the sum of the first N natural numbers using an iterative approach. It provides a foundation for understanding program compilation, execution and further instruction-level analysis using the RISC-V GNU compiler toolchain.

---

[Back to Day 1](../README.md) | [Main Repository](../../README.md)
