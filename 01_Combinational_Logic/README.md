
# Combinational Logic Design using TL-Verilog

## Introduction

Combinational logic circuits are digital circuits in which the output depends only on the present input values. In this experiment, different combinational logic operations are studied and implemented using TL-Verilog in the Makerchip platform.

The experiments include logic gates, arithmetic operations, half adder, full adder, multiplexer, wide multiplexer and constant assignments.

---

# 1. Logic Gates

## Aim
To understand and implement basic logic gates using TL-Verilog.

## Theory

Logic gates are the basic building blocks of digital circuits. They perform logical operations on binary inputs (0 and 1).

The following gates are covered:

- NOT: Produces the complement of the input.
- AND: Produces 1 when both inputs are 1.
- NAND: Produces the complement of AND.
- OR: Produces 1 when at least one input is 1.
- NOR: Produces the complement of OR.
- XOR: Produces 1 when both inputs are different.
- XNOR: Produces 1 when both inputs are equal.

## TL-Verilog Code

```verilog
/inv
   $out = !$in;
/end

/and
   $out1 = $a && $b;
/end

/nand
   $out1 = !($a && $b);
/end

/or
   $out1 = $a || $b;
/end

/nor
   $out1 = !($a || $b);
/end

/xor
   $out1 = $a ^ $b;
/end

/xnor
   $out1 = !($a ^ $b);
/end
```

## Code Explanation

1. `/inv` defines the NOT gate operation.
2. `!$in` inverts the input signal.
3. `/and` performs the logical AND operation using `&&`.
4. `/nand` performs AND followed by inversion.
5. `/or` performs the logical OR operation using `||`.
6. `/nor` performs OR followed by inversion.
7. `/xor` uses `^` to perform exclusive OR.
8. `/xnor` inverts the XOR result.

`/end` marks the end of each TL-Verilog scope.

## Truth Table

| A | B | AND | NAND | OR | NOR | XOR | XNOR |
|---|---|---|---|---|---|---|---|
| 0 | 0 | 0 | 1 | 0 | 1 | 0 | 1 |
| 0 | 1 | 0 | 1 | 1 | 0 | 1 | 0 |
| 1 | 0 | 0 | 1 | 1 | 0 | 1 | 0 |
| 1 | 1 | 1 | 0 | 1 | 0 | 0 | 1 |

## Output

The logic gate expressions generate their respective logical outputs according to the input combinations.

---

# 2. Basic Arithmetic Operations

## Aim
To perform basic arithmetic operations using TL-Verilog.

### Example 1: Logical NOT

#### Code

```verilog
/example
   $decimal = 7;
   $out = !$decimal;
```

#### Explanation

- `$decimal = 7` assigns the value 7 to the signal.
- `!$decimal` performs logical negation.
- Since 7 is non-zero, the logical result is 0.

### Example 2: Addition of Two Numbers

#### Code

```verilog
/example2
   $in1 = 2;
   $in2 = 3;
   $out = $in1 + $in2;
```

#### Explanation

- `$in1` is assigned 2.
- `$in2` is assigned 3.
- The `+` operator adds both values.
- The output is 5.

### Example 3: 3-bit Addition

#### Code

```verilog
/example3
   $in1[2:0] = 5;
   $in2[2:0] = 5;
   $out[4:0] = $in1 + $in2;
```

#### Explanation

- `[2:0]` specifies a 3-bit signal.
- Both inputs are assigned the value 5.
- The addition produces 10.
- `[4:0]` provides a 5-bit output to hold the result.

### Example 4: Addition using Cycle Counter

#### Code

```verilog
/example4
   $in1[2:0] = *cyc_cnt[2:0];
   $in2[2:0] = 5;
   $out[4:0] = $in1 + $in2;
```

#### Explanation

- `*cyc_cnt` represents the Makerchip cycle counter.
- The lower three bits are assigned to `$in1`.
- `$in2` is assigned the constant value 5.
- Both values are added.
- The result changes as the cycle counter advances.

---

# 3. Half Adder

## Aim
To implement a half adder using TL-Verilog.

## Theory

A half adder is a combinational circuit that adds two single-bit binary inputs and generates two outputs: Sum and Carry.

## Code

```verilog
/halfadder
   $sum = $a ^ $b;
   $carry = $a & $b;
```

## Code Explanation

- `$a` and `$b` are the two binary inputs.
- XOR operation generates the Sum.
- AND operation generates the Carry.
- `$sum` stores the addition result.
- `$carry` stores the carry output.

## Truth Table

| A | B | Sum | Carry |
|---|---|---|---|
| 0 | 0 | 0 | 0 |
| 0 | 1 | 1 | 0 |
| 1 | 0 | 1 | 0 |
| 1 | 1 | 0 | 1 |

---

# 4. Full Adder

## Aim
To implement a full adder using TL-Verilog.

## Theory

A full adder adds three single-bit inputs: A, B and Carry-in (Cin). It generates Sum and Carry outputs.

## Code

```verilog
/fulladder
   $sum = $a ^ $b ^ $cin;
   $carry = ($a & $b) || ($b & $cin) || ($a & $cin);
```

## Code Explanation

- `$a` and `$b` are the input bits.
- `$cin` represents the carry from the previous stage.
- XOR operations calculate the Sum.
- The carry expression becomes 1 when at least two inputs are 1.
- `$sum` and `$carry` store the outputs.

## Truth Table

| A | B | Cin | Sum | Carry |
|---|---|---|---|---|
| 0 | 0 | 0 | 0 | 0 |
| 0 | 0 | 1 | 1 | 0 |
| 0 | 1 | 0 | 1 | 0 |
| 0 | 1 | 1 | 0 | 1 |
| 1 | 0 | 0 | 1 | 0 |
| 1 | 0 | 1 | 0 | 1 |
| 1 | 1 | 0 | 0 | 1 |
| 1 | 1 | 1 | 1 | 1 |

---

# 5. Multiplexer (MUX)

## Aim
To implement a 2:1 multiplexer using TL-Verilog.

## Theory

A multiplexer is a combinational circuit that selects one input from two available inputs based on a select signal.

## Code

```verilog
/mux
   $y = $sel ? $b : $a;
```

## Code Explanation

- `$a` and `$b` are the two data inputs.
- `$sel` is the selection signal.
- The conditional operator `? :` selects the output.
- When `$sel = 0`, output `$y` receives `$a`.
- When `$sel = 1`, output `$y` receives `$b`.

## Selection Table

| Select | Output |
|---|---|
| 0 | A |
| 1 | B |

---

# 6. Wide Multiplexer

## Aim
To implement an 8-bit wide multiplexer using TL-Verilog.

## Theory

A wide multiplexer selects between multiple data buses. In this example, each data input is 8 bits wide.

## Code

```verilog
/wide_mux
   $out[7:0] =
      $sel[0]
         ? $case0[7:0] :
      $sel[1]
         ? $case1[7:0] :
            $default[7:0];
```

## Code Explanation

- `$out[7:0]` represents an 8-bit output.
- `$sel[0]` is checked first.
- If `$sel[0]` is 1, `$case0` is selected.
- Otherwise, `$sel[1]` is checked.
- If `$sel[1]` is 1, `$case1` is selected.
- If neither condition is true, `$default` is selected.

This is a priority-based selection structure because `$sel[0]` is checked before `$sel[1]`.

---

# 7. Constant Assignments

## Aim
To understand constant assignment and bit-width representation in TL-Verilog.

## Code

```verilog
/constant
   $eight[15:0] = 16'd8;
   $five[7:0] = 7'b101;
   $nine[31:0] = 9;
   $one[7:0] = '1;
```

## Code Explanation

1. `$eight[15:0] = 16'd8`
   - Assigns decimal value 8 using a 16-bit literal.

2. `$five[7:0] = 7'b101`
   - Assigns the binary value 101 using a 7-bit literal to an 8-bit signal.
   - The value is zero-extended.

3. `$nine[31:0] = 9`
   - Assigns decimal value 9 to a 32-bit signal.

4. `$one[7:0] = '1`
   - Assigns all bits of the 8-bit signal to 1.

---

# Simulation and Waveforms

The TL-Verilog designs are compiled and simulated using the Makerchip IDE.

The waveform viewer helps observe the behaviour of signals during simulation.

Waveform screenshots will be added here after completing the respective simulations.

---

# Tools Used

- Makerchip IDE
- TL-Verilog
- Verilator

# Learning Outcomes

- Understood the operation of basic logic gates.
- Learned arithmetic operations using TL-Verilog.
- Implemented half adder and full adder logic.
- Understood multiplexer selection.
- Implemented an 8-bit wide multiplexer.
- Practised constant assignments and bit-width representation.
