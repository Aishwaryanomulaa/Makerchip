# Assignment 2: Student-ID-Based Pipelined Arithmetic Using TL-Verilog

## PART 1: ASSIGNMENT QUESTION

### Objective

Design a personalized pipelined arithmetic circuit using TL-Verilog (Makerchip). The arithmetic operation, pipeline depth, and valid-control condition will be determined by your Student ID.

### 1. Select the Arithmetic Operation

Use the last digit of your Student ID.

| Last digit | Assigned operation |
|---|---|
| 0, 1 | Y = (A+B) × C |
| 2, 3 | Y = (A−B) × C |
| 4, 5 | Y = (A+B) × C + D |
| 6, 7 | Y = (A × B) + C |
| 8, 9 | Y = (A+B+C) × D |

### 2. Determine the Pipeline Depth

Use the second-last digit of your Student ID.

| Second-last digit | Required pipeline depth |
|---|---|
| 0, 1, 2 | Two stages |
| 3, 4, 5 | Three stages |
| 6, 7, 8, 9 | Four stages |

Distribute the arithmetic operations across the specified number of pipeline stages.

### 3. Determine the Valid-Control Condition

Use the first digit of your Student ID.

| First digit | Valid-control condition |
|---|---|
| 0, 1, 2 | Accept input data every cycle |
| 3, 4, 5 | Accept input data on alternate cycles (1, 0, 1, 0, ...) |
| 6, 7, 8, 9 | Accept input data only when enable = 1 |

The valid signal must propagate through all pipeline stages and indicate when the output is meaningful.

### 4. Derive Arithmetic Operands from Your Student ID

For a five-digit Student ID represented as d₁d₂d₃d₄d₅, calculate:

- A = First two digits (10d₁ + d₂)
- B = Middle digit (d₃)
- C = Last two digits (10d₄ + d₅)
- D = Sum of all five digits

### 5. Example

Student ID: 23147

| Parameter | Value |
|---|---:|
| A | 23 |
| B | 1 |
| C | 47 |
| D | 17 |
| Selected operation | (A+B) × C |
| Pipeline depth | 3 stages |
| Valid condition | Alternate cycles |

Expected arithmetic result:

Y = (23+1) × 47 = 1128

### 6. Submission Requirements

1. Show your Student ID and derive all arithmetic operands.
2. Identify your assigned arithmetic operation.
3. Determine the required pipeline depth.
4. Implement the specified valid-control condition.
5. Develop and simulate the TL-Verilog design in Makerchip.
6. Calculate the expected arithmetic result manually.
7. Submit the complete TL-Verilog source code and waveform screenshot.
8. Explain the waveform theoretically and correlate it with the actual TL-Verilog simulation output.
9. Explain the cycle-by-cycle propagation of data and valid signals.
10. Justify the selected pipeline partitioning.

### Important Instructions

- Use your own Student ID to generate all parameters.
- Do not change the assigned operation, pipeline depth, or valid-control condition.
- Use appropriate signal widths to avoid arithmetic overflow.
- The output must be considered valid only when valid_out = 1.
- Ensure that data and valid signals remain correctly aligned throughout the pipeline.
- Be prepared to explain your design and do not copy.

---

# PART 2: SOLUTION

## 1. Student ID

**Student ID: 24451**

The Student ID already contains five numeric digits, so all five digits were used directly without removing any alphabets.

## 2. Operand Calculation

Student ID digits: 2, 4, 4, 5, 1

| Operand | Calculation | Value |
|---|---|---:|
| A | First two digits = 24 | 24 |
| B | Middle digit = 4 | 4 |
| C | Last two digits = 51 | 51 |
| D | 2+4+4+5+1 | 16 |

## 3. Selected Arithmetic Operation

The last digit is 1.

Therefore, the assigned operation is:

Y = (A+B) × C

Substituting the values:

Y = (24+4) × 51

Y = 28 × 51

**Expected Output: Y = 1428**

## 4. Pipeline Depth

The second-last digit is 5.

Therefore, the required pipeline depth is **three stages**.

### Stage 1 (@0): Addition

- Assign input values A, B and C.
- Calculate A+B.
- 24+4 = 28.

### Stage 2 (@1): Multiplication

- Multiply the addition result by C.
- 28×51 = 1428.

### Stage 3 (@2): Final Output

- Transfer the multiplication result to Y.
- Propagate the valid signal to valid_out.

## 5. Valid-Control Condition

The first digit is 2.

According to the assignment, input data must be accepted every cycle.

The valid signals are:

- valid_0 = 1
- valid_1 = valid_0
- valid_out = valid_1

The output is meaningful when valid_out = 1.

## 6. TL-Verilog Source Code

```systemverilog
\m5_TLV_version 1d: tl-x.org
\m5

\SV
   m5_makerchip_module

\TLV

   |calc
      @0
         // Stage 1: Input and addition
         $a[7:0] = 8'd24;
         $b[7:0] = 8'd4;
         $c[7:0] = 8'd51;

         $valid_0 = 1'b1;
         $sum[7:0] = $a + $b;

      @1
         // Stage 2: Multiplication
         $valid_1 = $valid_0;
         $product[15:0] = $sum * $c;

      @2
         // Stage 3: Final output
         $valid_out = $valid_1;
         $y[15:0] = $product;

   *passed = *cyc_cnt > 20;
   *failed = 1'b0;

\SV
   endmodule
```

## 7. Waveform Analysis

The design was simulated using the Makerchip IDE.

The waveform displays the clock, reset, input operands, intermediate results, valid signals and final output.

The waveform values are displayed in hexadecimal notation.

| Signal | Hexadecimal | Decimal |
|---|---:|---:|
| A | 18 | 24 |
| B | 04 | 4 |
| C | 33 | 51 |
| Sum | 1C | 28 |
| Product | 594 | 1428 |
| Y | 594 | 1428 |

### Waveform Observations

1. The input operands are assigned in Stage 1.
2. The addition operation produces 28.
3. The multiplication operation produces 1428.
4. The final output Y is 1428.
5. The valid signals propagate through the pipeline stages.
6. The output is considered meaningful when valid_out is HIGH.

## 8. Cycle-by-Cycle Pipeline Explanation

| Pipeline stage | Operation | Result |
|---|---|---:|
| Stage 1 (@0) | A+B | 28 |
| Stage 2 (@1) | Sum×C | 1428 |
| Stage 3 (@2) | Final output | 1428 |

The pipeline uses three stages to divide the arithmetic operation into smaller steps. Data and valid signals are propagated through the stages.

## 9. Justification of Pipeline Partitioning

The assigned arithmetic operation contains addition followed by multiplication.

The addition is performed in the first stage, and multiplication is performed in the second stage. The third stage registers the final output.

This partitioning follows the required three-stage pipeline depth specified by the Student ID.

## 10. Conclusion

A student-ID-based pipelined arithmetic circuit was designed using TL-Verilog and simulated in Makerchip.

The circuit performs the assigned operation (A+B)×C using the operands derived from Student ID 24451.

The simulation waveform shows the intermediate addition result, multiplication result, final output and valid signal propagation.

**Final Expected Output: Y = 1428**
