
# Combinational Logic Design using TL-Verilog

## Overview

This section contains my practical implementations and learning examples of combinational logic using TL-Verilog in the Makerchip IDE.

Combinational circuits are digital circuits in which the output depends on the present inputs.

## Experiments Covered

### 1. Logic Gates

Studied the following basic logic gates:

- NOT Gate
- AND Gate
- NAND Gate
- OR Gate
- NOR Gate
- XOR Gate
- XNOR Gate

### 2. Basic Examples

- Logical NOT operation
- Assignment of decimal values
- Basic arithmetic operations

### 3. Arithmetic Operations

- Addition of two numbers
- Addition using 3-bit inputs
- Addition using cycle counter values

### 4. Half Adder

Implemented the basic half adder logic.

Equations:

Sum = A XOR B

Carry = A AND B

### 5. Full Adder

Studied full adder implementation with three inputs: A, B and Carry-in.

Equations:

Sum = A XOR B XOR Cin

Carry = (A AND B) OR (B AND Cin) OR (A AND Cin)

### 6. Multiplexer (MUX)

Studied a 2:1 multiplexer using the conditional operator.

- Selects between two inputs.
- Output depends on the select signal.

### 7. Wide Multiplexer

Implemented an 8-bit wide multiplexer using TL-Verilog.

- Uses two select signals.
- Selects between two 8-bit input buses.
- Includes a default 8-bit input.
- Demonstrates priority-based selection.

### 8. Constants

Practised assigning constant values with different bit widths.

Examples include:

- Decimal constants
- Binary constants
- All-ones assignment

## Tools Used

- Makerchip IDE
- TL-Verilog
- Verilator

## Files Included

- `tlv_combinational.v` - TL-Verilog source code containing the combinational logic examples.

## Learning Outcomes

- Understood basic digital logic gates.
- Learned combinational logic expressions.
- Understood arithmetic operations.
- Studied half adder and full adder circuits.
- Learned multiplexer selection.
- Practised wide bus operations.
- Understood constant assignment and bit widths.

