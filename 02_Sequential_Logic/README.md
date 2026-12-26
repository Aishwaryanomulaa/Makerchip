
# Sequential Logic and Pipelining using TL-Verilog

## Introduction

This experiment focuses on understanding sequential circuits and pipelining using TL-Verilog in the Makerchip IDE.

Sequential circuits are digital circuits in which the output depends on both present inputs and previous states. They use clock signals and registers to store information.

The concepts covered in this experiment include reset, counters, D Flip-Flop, up/down counter, Fibonacci sequence and pipelining.

---

# 1. Reset Signal

## Aim
To understand how the reset signal is connected to a TL-Verilog pipeline signal.

## TL-Verilog Code

```verilog
$reset = *reset;
```

## Code Explanation

- `$reset` is a TL-Verilog signal.
- `*reset` represents the reset input provided by the Makerchip environment.
- The assignment connects the external reset signal to the TL-Verilog pipeline.
- Reset is used to initialize sequential circuits to a known state.

---

# 2. Counter

## Aim
To implement a counter that increments its value during successive clock cycles.

## TL-Verilog Code

```verilog
/counter
   $counter[4:0] = $reset ? 0 : (>>1$count + 1);
```

## Code Explanation

- `$counter[4:0]` represents a 5-bit counter.
- `$reset ? 0 :` checks the reset condition.
- If reset is active, the counter is assigned zero.
- `>>1$count` refers to the counter value from the previous cycle.
- `+ 1` increments the previous value by one.

The counter therefore increments by one on each cycle when reset is inactive.

---

# 3. D Flip-Flop (DFF)

## Aim
To understand the operation of a D Flip-Flop using TL-Verilog.

## TL-Verilog Code

```verilog
/dflip flop
   $reset = *reset;
   $q = $reset ? 1'b0 : >>1$d;
```

## Code Explanation

- `$d` represents the input data.
- `$q` represents the output.
- `>>1$d` accesses the input value from the previous cycle.
- When reset is active, `$q` becomes 0.
- Otherwise, the previous-cycle input is transferred to the output.

A D Flip-Flop stores one bit of data.

---

# 4. Counter with Limited Counting Range

## Aim
To implement a counter that counts from 0 to 6 and then returns to zero.

## TL-Verilog Code

```verilog
/counter1
   $counter[2:0] = (>>1$counter == 6) ? 0 : (>>1$counter + 1);
```

## Code Explanation

- `$counter[2:0]` represents a 3-bit counter.
- `>>1$counter` accesses the previous counter value.
- The condition checks whether the previous value is equal to 6.
- If the value is 6, the counter returns to 0.
- Otherwise, it increments by one.

---

# 5. Counter with Reset

## Aim
To implement a counter with both reset and a limited counting range.

## TL-Verilog Code

```verilog
/counter2
   $reset = *reset;
   $counter[2:0] = $reset ? 0 : (>>1$counter == 6) ? 0 : (>>1$counter + 1);
```

## Code Explanation

- The counter is 3 bits wide.
- `$reset` checks the reset input.
- If reset is active, the counter becomes zero.
- If the previous counter value reaches 6, it returns to zero.
- Otherwise, the counter increments by one.

The reset condition is checked before the counting condition.

---

# 6. Up/Down Counter

## Aim
To understand how a counter can increment or decrement based on a control signal.

## TL-Verilog Code

```verilog
/updown_counter
   $up_down = *cyc_cnt[4];
   $count[3:0] = *reset ? 0 :
                  $up_down ? (>>1$count + 1):
                             (>>1$count - 1);
```

## Code Explanation

- `$up_down` is a control signal taken from bit 4 of the cycle counter.
- `$count[3:0]` represents a 4-bit counter.
- When reset is active, the count becomes zero.
- When `$up_down` is 1, the counter increments.
- When `$up_down` is 0, the counter decrements.
- The previous counter value is accessed using `>>1`.

This demonstrates conditional increment and decrement operations.

---

# 7. Up/Down Counter – Method 2

## Aim
To implement increment and decrement operations using a selection signal.

## TL-Verilog Code

```verilog
/updwn_counter(method_2)
   $b = 1;
   $sum[2:0] = ($sel == 1) ? (>>1$sum + >>1$b) : ($sel == 0) ? (>>1$sum - >>1$b) : 0;
```

## Code Explanation

- `$b` is assigned the value 1.
- `$sum[2:0]` stores the counter result.
- `$sel` acts as the control signal.
- When `$sel` equals 1, the previous sum is incremented by 1.
- When `$sel` equals 0, the previous sum is decremented by 1.
- For other selection values, the output is assigned zero.

---

# 8. Pipelining

## Aim
To implement a two-stage pipeline using TL-Verilog and perform addition across pipeline stages.

## TL-Verilog Code

```verilog
/piplining
|pipe
   @1
      $a[7:0] = 1;
      $b[7:0] = 2;
   @2
      $sum[8:0] = $a + $b;
```

## Code Explanation

### Pipeline Scope

`/piplining` defines the pipeline-related scope.

`|pipe` specifies the pipeline.

### Stage 1 – @1

```verilog
@1
   $a[7:0] = 1;
   $b[7:0] = 2;
```

- `@1` represents the first pipeline stage.
- `$a` is an 8-bit signal assigned the value 1.
- `$b` is an 8-bit signal assigned the value 2.
- Both values are introduced in the first stage.

### Stage 2 – @2

```verilog
@2
   $sum[8:0] = $a + $b;
```

- `@2` represents the second pipeline stage.
- The two input values are added.
- `$sum[8:0]` is a 9-bit output signal.
- The extra bit allows the result to hold the full addition result.

### Expected Output

A = 1

B = 2

Sum = 1 + 2 = 3

The addition result is generated in the second pipeline stage.

---

# 9. Fibonacci Sequence

## Aim
To understand the implementation of a Fibonacci sequence using previous pipeline values.

## TL-Verilog Code

```verilog
/fib
   $num[31:0] = $reset ? 32'd1 : (>>1$num + >>2$num);
```

## Code Explanation

- `$num[31:0]` is a 32-bit signal.
- `$reset` initializes the value to 1.
- `>>1$num` accesses the value from the previous cycle.
- `>>2$num` accesses the value from two cycles earlier.
- Both previous values are added to generate the next value.

The Fibonacci recurrence relation is:

F(n) = F(n-1) + F(n-2)

---

# 10. Simulation Control

## TL-Verilog Code

```verilog
*passed = *cyc_cnt > 10;
*failed = 1'b0;
```

## Code Explanation

- `*cyc_cnt` represents the Makerchip simulation cycle counter.
- `*passed` becomes 1 when the cycle count exceeds 10.
- `*failed` is assigned zero.

These statements control the simulation pass and fail indicators.

---

# Tools Used

- Makerchip IDE
- TL-Verilog

# Learning Outcomes

- Understood the use of reset signals.
- Learned the working of D Flip-Flops.
- Studied counters and limited-range counters.
- Understood up/down counter operations.
- Learned how previous-cycle values are accessed.
- Understood two-stage pipelining.
- Practised addition across pipeline stages.
- Studied Fibonacci sequence generation.

# Conclusion

This experiment provided an understanding of sequential circuit concepts and pipeline-based computation using TL-Verilog. It demonstrated how registers, previous-cycle values, reset signals and pipeline stages are used to design digital systems.
