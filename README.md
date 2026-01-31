# AssemblyOnly Project

A simple x64 assembly language project that demonstrates basic arithmetic operations and C runtime library integration using MASM (Microsoft Macro Assembler).

## Overview

This project contains a minimal x64 assembly program that:
- Adds two numbers (10 + 20)
- Prints the result using the C `printf` function
- Demonstrates proper x64 calling conventions

## Build Environment

### Requirements
- **Visual Studio 2022** (or Visual Studio 2019)
- **MASM (Microsoft Macro Assembler)** - included with Visual Studio C++ tools
- **Windows SDK** - for UCRT (Universal C Runtime) libraries
- **Platform**: x64 (64-bit)

### Project Configuration
- **Configuration**: Debug/Release
- **Platform**: x64
- **Assembler**: ml64.exe (64-bit MASM)
- **Entry Point**: `main`

## Technical Details

### x64 Calling Convention

This project follows the **Microsoft x64 calling convention**:

1. **Parameter Passing**:
   - First 4 integer/pointer parameters: `RCX`, `RDX`, `R8`, `R9`
   - Additional parameters: pushed on stack (right-to-left)
   - Floating-point parameters: `XMM0`-`XMM3`

2. **Shadow Space**:
   - Caller must allocate 32 bytes (20h) of "shadow space" on the stack
   - Provides space for callee to spill register parameters if needed
   - Required even if the function has fewer than 4 parameters

3. **Stack Alignment**:
   - Stack pointer (`RSP`) must be 16-byte aligned before any `call` instruction
   - When `main` is entered, `RSP` is misaligned by 8 bytes (due to return address)
   - We allocate 56 bytes (38h) to achieve proper alignment: 8 + 56 = 64 (divisible by 16)

4. **Volatile Registers** (caller-saved):
   - `RAX`, `RCX`, `RDX`, `R8`-`R11`
   - `XMM0`-`XMM5`

5. **Non-volatile Registers** (callee-saved):
   - `RBX`, `RBP`, `RDI`, `RSI`, `RSP`, `R12`-`R15`
   - `XMM6`-`XMM15`

### Code Walkthrough
