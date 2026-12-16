Assignment 1: Assembly Basics, Data Representation, and NASM Syntax

Student: Dastan Bayekes  
Course / Group: Computer Science / IT-2604  
Date: 16.12.2026

A. Project Overview

In this assignment, I created the Assembly program called Numeric Data Inspector using NASM. The main goal was to learn how numbers are stored in memory and how CPU works with different types of data.

I worked with different data sizes, registers and basic arithmetic operations. I also used SASM to write and run my program.

B. Environment and Program Structure

I used Windows 10, SASM and NASM for this assignment. The program uses x86-64 architecture and Intel-style syntax.

My program has three main sections. The .data section stores values, the .bss section reserves the memory for results, and .text section contains the instructions.

I used registers like RAX, RBX and RDX to move and calculate values. Registers are located inside CPU, while memory is used to store variables and results.

C. Data Representation

There are four main data types used in NASM:

db means byte and takes 1 byte (8 bits).  
dw means word and takes 2 bytes (16 bits).  
dd means doubleword and takes 4 bytes (32 bits).  
dq means quadword and takes 8 bytes (64 bits).

The equ directive is used to define a constant without reserving memory.

There are three number systems:

Binary uses 0 and 1.  
Decimal uses numbers from 0 to 9.  
Hexadecimal uses numbers from 0 to 9 and letters A to F.

For example, 42 in decimal is 00101010 in binary and 0x2A in hexadecimal.

Signed numbers can be positive or negative, while unsigned numbers cannot be negative. Assembly uses two's complement to represent negative numbers. To get a negative number, we invert the bits and add 1.

Little-endian means that the least significant byte is stored first. For example, the value 0x1122334455667788 will be stored in memory as 88 77 66 55 44 33 22 11.

Answers to the analysis questions:

1. Binary, decimal and hexadecimal are different number systems with bases 2, 10 and 16.
2. 42 in binary is 00101010 and in hexadecimal it is 0x2A.
3. Byte has 8 bits, word has 16 bits, doubleword has 32 bits and quadword has 64 bits.
4. Signed numbers can be negative or positive, while unsigned numbers are only zero or positive.
5. Two's complement is a method for representing negative numbers by inverting bits and adding 1.
6. Little-endian stores the least significant byte at the lowest memory address.
7. Registers are inside CPU, while memory stores program data and variables.
8. MOVZX moves a smaller value into a bigger register and fills the extra bits with zeros.
9. MOV copies data, while MOVZX also extends value with zeros.
10. The instruction pointer contains the address of the next instruction. General-purpose registers are used to store data and perform calculations.

D. Implementation and Results

My source code is located in src/numeric_inspector.asm.
And screenshots of program executions are located in docs/screenshots/.

I used several instructions in my program:

MOV copies data between registers and memory.  
MOVZX moves smaller values into bigger registers with zero extension.  
ADD adds two numbers.  
SUB subtracts numbers.  
IMUL multiplies numbers.  
DIV divides numbers.

For division, I used RAX and RDX because these registers are used by the DIV instruction.

The expected results are:

125 + 8 = 133  
125 - 8 = 117  
125 * 8 = 1000  
125 / 8 = 15, remainder 5  
-37 + 8 = -29

The results are stored in the following variables:

addition_result  
subtraction_result  
multiplication_result  
division_quotient  
division_remainder  
signed_result

I checked these values in the SASM debugger and compared them with the expected results. The values were stored in memory correctly.

E. How to Run the Program

First, open SASM on Windows. Select NASM as the assembler and x64 as the architecture. Then open the numeric_inspector.asm file from the src folder.

After that, click Build and Run. Open the debugger to check the registers and memory values. Finally, compare the results with the expected values and save screenshots.

F. Reflection

During this assignment, I learned more about how the Assembly works and how CPU uses registers and memory. At first, it was a little difficult to understand how values move between registers and memory, but after working with different instructions, it became easier.

I also learned how to use arithmetic instructions and check the results using the SASM debugger. Assembly is different from C++ because we need control more things manually. This assignment helped me understand better how programs work at lower level.

I also understood better how different data types are stored in memory and why registers are important when performing arithmetic operations. This knowledge helped me understand how the CPU processes instructions.
