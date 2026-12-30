# Verilog Project 01: 1-Bit Inverter

## Overview
Implementation and simulation of a 1-bit NOT gate using Verilog HDL.

An inverter is a fundamental combinational logic circuit that produces the complement of its input.

## Boolean Expression

Y = ~A

## Truth Table

| Input A | Output Y |
|---|---|
| 0 | 1 |
| 1 | 0 |

## RTL Design

- Hardware Description Language: Verilog
- Design Type: Combinational Logic
- Inputs: 1-bit
- Outputs: 1-bit
- Implementation: Continuous Assignment

## Verification

A self-checking testbench was developed to verify both possible binary input combinations.

| Test Case | Input | Expected Output | Result |
|---|---:|---:|---|
| 1 | 0 | 1 | PASS |
| 2 | 1 | 0 | PASS |

## Tools Used

- Icarus Verilog
- GTKWave
- Ubuntu / WSL2

## Project Structure

```text
01-inverter/
├── rtl/
│   └── inverter.v
├── testbench/
│   └── inverter_tb.v
├── simulation/
│   ├── inverter.vvp
│   └── inverter.vcd
└── README.md
```

## How to Run

Compile:

```bash
iverilog -o simulation/inverter.vvp rtl/inverter.v testbench/inverter_tb.v
```

Simulate:

```bash
vvp simulation/inverter.vvp
```

View waveform:

```bash
gtkwave simulation/inverter.vcd
```

## Conclusion

Successfully implemented and simulated a 1-bit inverter using Verilog HDL. Both input combinations were verified through a self-checking testbench.
