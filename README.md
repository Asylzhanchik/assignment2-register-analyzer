
# Assignment 2 – Register and Memory Operations Analyzer

## A. Project Overview

The purpose of this assignment is to understand how processor registers, memory addressing, processor flags, and bitwise operations work in assembly language.

The program was developed using NASM x86-64 in SASM. It demonstrates register relationships, different addressing modes, arithmetic flag changes, and logical operations. The results were inspected using the SASM debugger.

## B. Register Organization

### General-Purpose Registers

General-purpose registers are used to store data, perform calculations, and access memory.

RAX is commonly used for arithmetic operations. RBX can store data and base addresses. RCX is often used as a counter or index, while RDX is used for data storage and arithmetic operations. RSI and RDI are commonly used as source and destination indexes.

The program loads values from memory into RAX, RBX, RCX, AL, and DX.

![Register Assignment](docs/screenshots/3_register_assignment.png)

### Register Relationships

A 64-bit register can be accessed through its smaller parts.

| 64-bit | 32-bit | 16-bit | High 8-bit | Low 8-bit |
|---|---|---|---|---|
| RAX | EAX | AX | AH | AL |
| RBX | EBX | BX | BH | BL |
| RCX | ECX | CX | CH | CL |
| RDX | EDX | DX | DH | DL |

The initial value of RAX is 0x123456789ABCDEF0.

![Initial RAX](docs/screenshots/4_initial_rax.png)

Changing AL modifies only the lowest 8 bits of RAX.

![AL Modification](docs/screenshots/5_al_modification.png)

Changing AX modifies the lowest 16 bits of RAX.

![AX Modification](docs/screenshots/6_ax_modification.png)

Changing EAX modifies the lowest 32 bits and clears the upper 32 bits of RAX.

![EAX Modification](docs/screenshots/7_eax_modification.png)

The same register relationships are demonstrated using RBX, RCX, and RDX.

### Special-Purpose Registers

RIP contains the address of the next instruction. Its value changes as instructions are executed.

RSP points to the top of the stack. RBP can be used as a reference point for accessing stack data.

RFLAGS contains processor flags that describe the processor state and the results of operations.

CS is the code segment register. DS is the data segment register. SS is the stack segment register. ES is the extra segment register. In 64-bit mode, traditional segmentation has a limited role.

Unlike general-purpose registers, special-purpose registers have specific roles in program execution.

![Special-Purpose Registers](docs/screenshots/8_special_registers.png)

## C. Addressing Modes

### Register and Immediate Addressing

Register addressing transfers data between registers. Immediate addressing loads a constant directly into a register.

The program uses MOV to copy RBX into RAX and load constant values into RCX and RDX.

![Register and Immediate Addressing](docs/screenshots/9_register_immediate.png)

### Direct and Indirect Addressing

Direct addressing accesses memory using a variable name.

Register indirect addressing accesses memory using an address stored in a register. LEA loads the address of the numbers array into RBX.

![Indirect Addressing](docs/screenshots/10_indirect_addressing.png)

### Based-Indexed and Displacement Addressing

Based-indexed addressing uses a base register and an index to access array elements.

The effective address is calculated using:

Effective Address = Base + Index * Scale + Displacement

The base is the starting address of the array. The index selects an element. The scale is 8 because each array element occupies 8 bytes. Displacement is an additional offset.

![Indexed and Displacement Addressing](docs/screenshots/11_indexed_displacement.png)

### Memory Addressing Results

| Variable | Expected | Actual |
|---|---:|---:|
| direct_result | 10 | 10 |
| indirect_result | 10 | 10 |
| indexed_result | 30 | 30 |
| second_element | 20 | 20 |
| third_element | 30 | 30 |
| fifth_element | 50 | 50 |

## D. Processor Flags

Processor flags provide information about the results of arithmetic and logical operations.

ZF is set when the result is zero.

CF indicates an unsigned carry or borrow.

SF indicates whether the highest bit of the result is set.

OF indicates that a signed result is outside the range of the operand size.

### Flag Results

| Operation | Result | ZF | CF | SF | OF |
|---|---|---:|---:|---:|---:|
| 25 - 25 | 0 | 1 | 0 | 0 | 0 |
| 3 - 5 | 0xFFFE | 0 | 1 | 1 | 0 |
| 127 + 1 | 0x80 | 0 | 0 | 1 | 1 |

### Zero Flag

Subtracting 25 from 25 produces zero and sets ZF.

![Zero Flag](docs/screenshots/12_zero_flag.png)

### Carry and Sign Flags

Subtracting 5 from 3 produces a negative signed result and requires an unsigned borrow. Therefore, CF and SF are set.

![Carry and Sign Flags](docs/screenshots/13_carry_sign_flags.png)

### Overflow Flag

The maximum signed 8-bit value is 127. Adding 1 produces 0x80, which represents -128 as a signed 8-bit number. This sets OF and SF.

Unsigned carry and signed overflow are different because they describe different number representations.

![Overflow Flag](docs/screenshots/14_overflow_flag.png)

## E. Bitwise Operations

Bitwise operations work with individual bits.

AND produces 1 when both corresponding bits are 1.

OR produces 1 when at least one corresponding bit is 1.

XOR produces 1 when the corresponding bits are different.

NOT changes every 0 to 1 and every 1 to 0. NOT does not modify processor flags.

### Bitwise Results

The first operand is 0x3C (00111100), and the second operand is 0x0F (00001111).

| Operation | Operand A | Operand B | Hex Result | Binary Result |
|---|---|---|---|---|
| AND | 0x3C | 0x0F | 0x0C | 00001100 |
| OR | 0x3C | 0x0F | 0x3F | 00111111 |
| XOR | 0x3C | 0x0F | 0x33 | 00110011 |
| NOT | 0x3C | - | 0xC3 | 11000011 |

The XOR result shows that bits 0, 1, 4, and 5 are different between the operands.

### Final Memory Verification

The calculated results were stored in the .bss section and inspected using GDB.

The command `x/6gd &direct_result` displayed the six memory addressing results.

The command `x/4ub &and_result` displayed the four bitwise results.

All ten memory results matched the expected values.

![Final Memory Results](docs/screenshots/15_memory_results.png)

## F. Instructions to Compile and Run

The program was developed in SASM using the NASM assembler and x64 mode.

![SASM Settings](docs/screenshots/2_settings_sasm.png)

1. Open SASM.
2. Select NASM and x64 in the build settings.
3. Open src/register_analyzer.asm.
4. Press F9 to build and run the program.
5. Press F5 to start debugging.
6. Use breakpoints and F10 to inspect instructions.
7. Inspect register and memory values.

![Successful Execution](docs/screenshots/1_successful_execution.png)

## G. Reflection

In this assignment, I learned how general-purpose and special-purpose registers work. At first, I had difficulties understanding register relationships, memory addressing, and the difference between MOV and LEA. I also learned how PUSH and POP work, how memory addresses are calculated, and how processor flags change after arithmetic operations. Bitwise operations were another new topic for me. I used ChatGPT and Claude to better understand the theory and analyze the code. The SASM debugger helped me observe changes in registers, flags, and memory step by step.
