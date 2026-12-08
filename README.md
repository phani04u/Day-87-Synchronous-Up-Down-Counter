# DAY 87 – SYNCHRONOUS UP/DOWN COUNTER (+VE EDGE)

## INTRODUCTION

A Synchronous Up/Down Counter is a sequential digital circuit that can count in both increasing and decreasing binary sequences based on a direction control signal. All Flip-Flops receive the same clock signal and update their outputs simultaneously at the active clock edge.

In this project, a 3-bit Synchronous Up/Down Counter is designed using positive-edge triggered Flip-Flops. The counter performs up-counting from 000 to 111 and down-counting from 111 to 000 based on the direction control input.

## DESIGN

The counter is designed using three Flip-Flops with a common clock signal and direction control logic.

## COUNTING SEQUENCE

**Up Counting:**

```text
000 → 001 → 010 → 011 → 100 → 101 → 110 → 111
```

**Down Counting:**

```text
111 → 110 → 101 → 100 → 011 → 010 → 001 → 000
```

## DESIGN:

## TESTBENCH:

## WAVEFORM:

## SCHEMATIC:

## OBSERVATION

The 3-bit Synchronous Up/Down Counter performs both up-counting and down-counting operations based on the direction control signal. All Flip-Flops receive a common clock signal, and their outputs update simultaneously on the positive edge of the clock.

## CONCLUSION

Successfully designed and simulated a 3-bit positive-edge triggered Synchronous Up/Down Counter using Verilog HDL. Understood the working principle of synchronous counters and how a direction control signal selects between up-counting and down-counting operations.

## TOOLS USED

- Verilog HDL
- Xilinx Vivado
- Digital Electronics
- RTL Design
