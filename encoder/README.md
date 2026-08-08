# 4-to-2 Encoder using Verilog

## 📌 Project Overview

This project implements a **4-to-2 Binary Encoder** using Verilog HDL.

An encoder is a combinational digital circuit that converts an active input signal into its corresponding binary code.

The design has four input lines and two binary output lines. The project also includes a `valid` output that indicates whether any input is active.

## 🎯 Objectives

* Understand the working principle of an encoder.
* Design a 4-to-2 encoder using Verilog HDL.
* Write a Verilog testbench.
* Verify the design through simulation.
* Observe the input and output waveforms.
* Practice organizing an RTL project for GitHub.

## 🧩 Block Diagram

```text
             +----------------------+
    D0 ----->|                      |
    D1 ----->|                      |
    D2 ----->|     4-to-2 Encoder   |-----> Y[1:0]
    D3 ----->|                      |
             |                      |-----> Valid
             +----------------------+
```

## 📋 Inputs and Outputs

| Signal | Direction | Width | Description               |
| ------ | --------- | ----- | ------------------------- |
| D      | Input     | 4-bit | Encoder input             |
| Y      | Output    | 2-bit | Encoded binary output     |
| valid  | Output    | 1-bit | Indicates an active input |

## 🔢 Truth Table

| D3 | D2 | D1 | D0 | Y1 | Y0 | Valid |
| -- | -- | -- | -- | -- | -- | ----- |
| 0  | 0  | 0  | 1  | 0  | 0  | 1     |
| 0  | 0  | 1  | 0  | 0  | 1  | 1     |
| 0  | 1  | 0  | 0  | 1  | 0  | 1     |
| 1  | 0  | 0  | 0  | 1  | 1  | 1     |
| 0  | 0  | 0  | 0  | 0  | 0  | 0     |

> **Note:** This design assumes that only one input is HIGH at a time.

## 🧮 Boolean Equations

The encoder outputs are generated using the following Boolean expressions:

```text
Y1 = D2 OR D3

Y0 = D1 OR D3

Valid = D0 OR D1 OR D2 OR D3
```

## 📁 Project Structure

```text
4-to-2-encoder-verilog/
│
├── README.md
│
├── src/
│   └── encoder_4to2.v
│
├── testbench/
│   └── encoder_4to2_tb.v
│
├── simulation/
│   ├── waveform.vcd
│   └── waveform.png
│
└── docs/
    └── truth_table.md
```

## 🛠️ Tools Used

* Verilog HDL
* Icarus Verilog
* GTKWave
* Git
* GitHub

## ▶️ Simulation using Icarus Verilog

### Step 1: Compile the design

From the project directory, run:

```bash
iverilog -o encoder_sim src/encoder_4to2.v testbench/encoder_4to2_tb.v
```

### Step 2: Run the simulation

```bash
vvp encoder_sim
```

The terminal will display the test results and generate:

```text
waveform.vcd
```

### Step 3: Open the waveform

Use GTKWave:

```bash
gtkwave waveform.vcd
```

Add the following signals to the waveform viewer:

```text
D
Y
valid
```

## 🧪 Test Cases

The testbench checks the following cases:

| Test | Input D | Expected Y | Valid |
| ---- | ------- | ---------- | ----- |
| 1    | 0001    | 00         | 1     |
| 2    | 0010    | 01         | 1     |
| 3    | 0100    | 10         | 1     |
| 4    | 1000    | 11         | 1     |
| 5    | 0000    | 00         | 0     |

## 📊 Simulation Result

The simulation confirms that each active input is converted to its corresponding 2-bit binary value.

Example:

```text
D = 0001 → Y = 00
D = 0010 → Y = 01
D = 0100 → Y = 10
D = 1000 → Y = 11
```

The `valid` signal is HIGH whenever at least one input is active.

## ✅ Conclusion

A 4-to-2 encoder was successfully designed using Verilog HDL. A testbench was created to verify all valid input combinations, and simulation was performed to confirm the expected outputs.

This project demonstrates the basic concepts of:

* Combinational logic
* Binary encoding
* Verilog RTL design
* Testbench development
* Digital simulation
* GitHub project organization

## 🚀 Future Improvements

The project can be extended by implementing:

* 8-to-3 Encoder
* 16-to-4 Encoder
* Priority Encoder
* Encoder using `case` statements
* Encoder with error detection for multiple active inputs

## 👨‍💻 Author

**Your Name**

Verilog HDL Digital Design Project
