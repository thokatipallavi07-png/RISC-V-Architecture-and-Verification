<div align="center">

# RISC-V Architecture and Verification

### From Software Applications to Hardware Implementation

![RISC-V](https://img.shields.io/badge/Architecture-RISC--V-blue?style=for-the-badge)
![C](https://img.shields.io/badge/Language-C-00599C?style=for-the-badge)
![Assembly](https://img.shields.io/badge/Language-Assembly-orange?style=for-the-badge)
![Verilog](https://img.shields.io/badge/HDL-Verilog-green?style=for-the-badge)
![Linux](https://img.shields.io/badge/Platform-Linux-yellow?style=for-the-badge)

**Exploring RISC-V Instruction Set Architecture, GNU Compiler Toolchain, Assembly Programming and Functional Verification**

</div>

---

## 📖 Table of Contents

- [Overview](#overview)
- [Objectives](#objectives)
- [Introduction to RISC-V](#introduction-to-risc-v)
- [Software to Hardware Flow](#software-to-hardware-flow)
- [Course Curriculum](#course-curriculum)
- [Tools and Technologies](#tools-and-technologies)
- [Repository Structure](#repository-structure)
- [Learning Outcomes](#learning-outcomes)
- [References](#references)
- [Author](#author)

---

<a id="overview"></a>

## 📌 Overview

This repository documents my learning journey through the fundamentals of RISC-V architecture, software toolchains, assembly language programming and hardware verification.

The primary focus of this repository is to understand how high-level programming languages interact with processor hardware through the Instruction Set Architecture (ISA), compiler toolchain and Application Binary Interface (ABI).

The learning process combines theoretical concepts with practical laboratory experiments using open-source development and simulation tools.

Each day is documented separately with detailed theoretical explanations, source codes, Linux commands, experimental procedures, screenshots and observations.

---

<a id="objectives"></a>

## 🎯 Objectives

- Understand the fundamentals of RISC-V architecture.
- Explore the relationship between software and hardware.
- Understand the RISC-V Instruction Set Architecture (ISA).
- Gain hands-on experience with the GNU compiler toolchain.
- Compile and disassemble C programs into RISC-V instructions.
- Perform instruction-level simulation and debugging using Spike.
- Understand signed and unsigned integer representation.
- Explore the Application Binary Interface (ABI).
- Understand register conventions and memory allocation.
- Implement assembly language functions and interface them with C programs.
- Perform basic functional verification of a RISC-V CPU using Icarus Verilog.

---

<a id="introduction-to-risc-v"></a>

## 🚀 Introduction to RISC-V

RISC-V (Reduced Instruction Set Computer Five) is an open-standard Instruction Set Architecture (ISA) based on Reduced Instruction Set Computer (RISC) principles.

It was originally developed at the University of California, Berkeley, with the objective of providing a simple, modular and extensible instruction set architecture for research, education and commercial applications.

RISC-V provides a standard interface between software and hardware, allowing developers to design processors and software using a common instruction set.

### Key Features of RISC-V

- Open-standard instruction set architecture
- Modular and extensible design
- Simple and efficient instruction formats
- Load-store architecture
- Support for different register widths
- Support for custom instruction extensions
- Strong open-source development ecosystem

### RISC-V Base Integer Architectures

| Architecture | Register Width | Description |
|:---:|:---:|---|
| RV32I | 32-bit | Base integer instruction set for 32-bit processors |
| RV64I | 64-bit | Base integer instruction set for 64-bit processors |
| RV32E | 32-bit | Reduced-register base integer architecture for embedded applications |

### Common RISC-V Extensions

| Extension | Description |
|:---:|---|
| I | Base Integer Instruction Set |
| M | Integer Multiplication and Division |
| A | Atomic Instructions |
| F | Single-Precision Floating-Point Instructions |
| D | Double-Precision Floating-Point Instructions |
| C | Compressed Instructions |
| V | Vector Instructions |

---

<a id="software-to-hardware-flow"></a>

## ⚙️ Software to Hardware Flow

A high-level application written in a programming language such as C must be translated into machine-level instructions before it can be executed by a processor.

The following flow illustrates the transformation of a C program into executable instructions and its verification using simulation tools.

```mermaid
flowchart TD
    A[Application Program] --> B[C Source Code]
    B --> C[RISC-V GCC Compiler]
    C --> D[Assembly Code]
    D --> E[Assembler]
    E --> F[Object Code]
    F --> G[Linker]
    G --> H[ELF Executable]
    H --> I[Spike ISA Simulation]
    H --> J[Bare-Metal Memory Image]
    J --> K[RISC-V CPU RTL]
    K --> L[Icarus Verilog Simulation]
    L --> M[Waveform Analysis]
```

### Stages of Program Execution

| Stage | Description |
|---|---|
| Application | High-level program written to perform a specific task |
| Compiler | Converts high-level source code into assembly instructions |
| Assembler | Converts assembly instructions into machine-level object code |
| Linker | Combines object files and required libraries into an executable |
| Disassembler | Converts machine instructions into readable assembly instructions |
| ISA Simulator | Simulates the execution of processor instructions |
| RTL Simulation | Verifies the functional behavior of processor hardware |
| Waveform Analysis | Examines signal transitions and hardware behavior |

> The ISA simulation and RTL simulation flows may require separately compiled executables depending on the target processor and execution environment.

---

<a id="course-curriculum"></a>

## 📚 Course Curriculum

The repository is organized into two days, covering fundamental concepts and practical implementations of RISC-V architecture.

| Day | Topic | Documentation | Screenshots |
|:---:|---|:---:|:---:|
| **Day 1** | Introduction to RISC-V Basic Keywords | [Explore Day 1](./Day-1/README.md) | [View Screenshots](./Day-1/screenshots/) |
| **Day 2** | Introduction to ABI and Basic Verification Flow | [Explore Day 2](./Day-2/README.md) | [View Screenshots](./Day-2/screenshots/) |

---

## 🟢 Day 1 – Introduction to RISC-V Basic Keywords

Day 1 focuses on understanding the fundamentals of RISC-V architecture, software compilation, instruction execution and integer number representation.

### 1.1 Introduction to RISC-V ISA and GNU Compiler Toolchain

- Introduction to RISC-V
- From Applications to Hardware
- Contents of the Course
- Instruction Set Architecture (ISA)
- GNU Compiler Toolchain

### 1.2 Lab Work for RISC-V Software Toolchain

| Lab ID | Experiment |
|---|---|
| RV_D1SK2_L1 | C Program to Compute Sum from 1 to N |
| RV_D1SK2_L2 | RISC-V GCC Compilation and Disassembly |
| RV_D1SK2_L3 | Spike Simulation and Debugging |

### 1.3 Integer Number Representation

| Lab ID | Topic |
|---|---|
| RV_D1SK3_L1 | 64-bit Number System for Unsigned Numbers |
| RV_D1SK3_L2 | 64-bit Number System for Signed Numbers |
| RV_D1SK3_L3 | Lab for Signed and Unsigned Numbers |

### Key Learning Outcomes

- Understanding the RISC-V software development environment.
- Compiling C programs using native GCC and RISC-V GCC.
- Analyzing assembly instructions using objdump.
- Understanding compiler optimization techniques.
- Performing instruction-level debugging using Spike.
- Understanding the range and representation of 64-bit integers.

### 📂 Day 1 Resources

| Resource | Link |
|---|---|
| Detailed Documentation | [Day-1 README](./Day-1/README.md) |
| Source Codes | [Programs](./Day-1/programs/) |
| Experimental Screenshots | [Screenshots](./Day-1/screenshots/) |

---

## 🔵 Day 2 – Introduction to ABI and Basic Verification Flow

Day 2 focuses on understanding communication between software and hardware through the Application Binary Interface, assembly function calls and basic processor verification.

### 2.1 Application Binary Interface (ABI)

| Lab ID | Topic |
|---|---|
| RV_D2SK1_L1 | Introduction to Application Binary Interface |
| RV_D2SK1_L2 | Memory Allocation for Doublewords |
| RV_D2SK1_L3 | Load, Add and Store Instructions with Example |
| RV_D2SK1_L4 | Understanding 32 Registers and Their Respective ABI Names |

### 2.2 Lab Work Using ABI Function Calls

| Lab ID | Experiment |
|---|---|
| RV_D2SK2_L1 | Study of a New Algorithm for Sum from 1 to N Using ASM |
| RV_D2SK2_L2 | Review of ASM Function Call |
| RV_D2SK2_L3 | Simulation of a New C Program with Function Call |

### 2.3 Basic Verification Flow Using Icarus Verilog

| Lab ID | Experiment |
|---|---|
| RV_D2SK3_L1 | Lab to Run a C Program on a RISC-V CPU |

### Key Learning Outcomes

- Understanding the role of the Application Binary Interface.
- Understanding RISC-V register naming conventions.
- Exploring memory addressing and data allocation.
- Analyzing load, arithmetic and store instructions.
- Integrating assembly language functions with C programs.
- Understanding the basic RISC-V CPU verification flow.
- Performing RTL simulation using Icarus Verilog.

### 📂 Day 2 Resources

| Resource | Link |
|---|---|
| Detailed Documentation | [Day-2 README](./Day-2/README.md) |
| Source Codes | [Programs](./Day-2/programs/) |
| RTL Verification | [RTL Files](./Day-2/rtl/) |
| Experimental Screenshots | [Screenshots](./Day-2/screenshots/) |

---

<a id="tools-and-technologies"></a>

## 🛠️ Tools and Technologies

The following tools and technologies are used throughout the learning and implementation process.

| Tool | Purpose |
|---|---|
| Linux (Ubuntu) | Development and simulation environment |
| Oracle VirtualBox | Virtual machine environment |
| GCC | Native C program compilation |
| RISC-V GNU GCC | Cross-compilation of C and assembly programs |
| RISC-V Objdump | Disassembly and instruction analysis |
| Spike | RISC-V ISA simulation and debugging |
| Proxy Kernel (pk) | Execution environment for compatible RISC-V programs |
| Vim | Source code editing |
| Icarus Verilog | Verilog compilation and RTL simulation |
| VVP | Execution of compiled Verilog simulations |
| GTKWave | Viewing and analyzing simulation waveforms |
| Git and GitHub | Version control and documentation |

### Programming Languages

- C Programming
- RISC-V Assembly Language
- Verilog HDL

---

<a id="repository-structure"></a>

## 📁 Repository Structure

```text
RISC-V-Architecture-and-Verification/
│
├── README.md
│
├── Day-1/
│   ├── README.md
│   ├── programs/
│   └── screenshots/
│
└── Day-2/
    ├── README.md
    ├── programs/
    ├── rtl/
    └── screenshots/
```

### Folder Description

| Folder | Description |
|---|---|
| `Day-1/` | RISC-V fundamentals and software toolchain |
| `Day-1/programs/` | C programs for Day 1 experiments |
| `Day-1/screenshots/` | Compilation, disassembly and simulation screenshots |
| `Day-2/` | ABI concepts and basic verification flow |
| `Day-2/programs/` | C and assembly language programs |
| `Day-2/rtl/` | RTL design and verification files |
| `Day-2/screenshots/` | Assembly execution and verification screenshots |

---

<a id="learning-outcomes"></a>

## 📈 Learning Outcomes

Upon completion of these experiments, the following technical skills are expected to be developed.

| Domain | Skills Acquired |
|---|---|
| Computer Architecture | RISC-V ISA fundamentals |
| Software Development | C programming and cross-compilation |
| Assembly Programming | Instruction-level programming |
| Compiler Toolchain | Compilation, optimization and disassembly |
| Processor Simulation | Spike simulation and debugging |
| Digital Electronics | Signed and unsigned number representation |
| Memory Organization | Memory allocation and addressing |
| ABI | Register conventions and function calling mechanisms |
| Hardware Verification | RTL simulation and functional verification |
| Documentation | Technical documentation and version control |

---

<a id="references"></a>

## 📚 References

- [RISC-V International](https://riscv.org/)
- [RISC-V ISA Manual](https://github.com/riscv/riscv-isa-manual)
- [RISC-V GNU Compiler Toolchain](https://github.com/riscv-collab/riscv-gnu-toolchain)
- [RISC-V Spike ISA Simulator](https://github.com/riscv-software-src/riscv-isa-sim)
- [RISC-V Proxy Kernel](https://github.com/riscv-software-src/riscv-pk)
- [RISC-V ABI Specification](https://github.com/riscv-non-isa/riscv-elf-psabi-doc)
- [Icarus Verilog](https://github.com/steveicarus/iverilog)
- [GTKWave](https://github.com/gtkwave/gtkwave)
- [VLSI System Design (VSD)](https://www.vlsisystemdesign.com/)

---

<a id="author"></a>

## 👩‍💻 Author

**Madhurima Jindamwar**

B.Tech – Electronics and Communication Engineering  
Anurag University

---

<div align="center">

**Exploring the connection between software, processor architecture and digital hardware.**

⭐ Happy Learning!

</div>
