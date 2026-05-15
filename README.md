# Low-Power RTL Design and Power Analysis of a Vector Processing Unit

> Verilog · Icarus Verilog · GTKWave · Python · Clock Gating · Switching Activity Analysis

---

## Project Overview

This project demonstrates a complete RTL design and low-power optimisation workflow — from writing and simulating Verilog hardware modules through to automated Python-based switching activity analysis.

The project was built to explore the same engineering disciplines used in GPU and SoC power optimisation roles: RTL design, simulation-driven verification, low-power techniques such as clock gating, and scripted data analysis of switching activity.

---

## Project Title

**Low-Power RTL Design and Power Analysis of a Vector Processing Unit**

---

## What Was Built

| Module | File | Purpose |
|---|---|---|
| Sequential ALU | `rtl/alu.v` | Clocked 8-bit ALU — ADD, SUB, AND, OR |
| Combinational ALU | `rtl/comb_alu.v` | Immediate-response ALU — no clock dependency |
| Register | `rtl/register.v` | 8-bit D flip-flop register with synchronous reset |
| Clock-Gated ALU | `rtl/clock_gated_alu.v` | Low-power ALU with clock gating to reduce switching activity |
| Testbenches | `testbench/` | Functional verification for all four modules |
| Power Analysis | `scripts/power_counter.py` | Python switching activity comparison and power reduction estimate |

---

## Tools Used

- **Verilog HDL** — RTL design language
- **Icarus Verilog** — open-source Verilog compiler and simulator
- **GTKWave** — waveform viewer for simulation debugging
- **Python 3** — scripting and power analysis automation
- **Visual Studio Code** — development environment

---

## Key Concepts Demonstrated

### 1. Sequential Logic
The sequential ALU updates its output **only on the rising clock edge** using `always @(posedge clk)`. This is fundamental to all clocked digital hardware — CPUs, GPUs, FPGAs, and ASICs.

```verilog
always @(posedge clk)
begin
    case(op)
        2'b00: result <= a + b;   // ADD
        2'b01: result <= a - b;   // SUB
        2'b10: result <= a & b;   // AND
        2'b11: result <= a | b;   // OR
    endcase
end
```

### 2. Combinational Logic
The combinational ALU uses `always @(*)` — output updates **immediately** when any input changes. No clock required.

```verilog
always @(*)
begin
    case(op)
        2'b00: result = a + b;
        2'b01: result = a - b;
        2'b10: result = a & b;
        2'b11: result = a | b;
    endcase
end
```

### 3. Register Design
An 8-bit register built from D flip-flops. Stores state across clock cycles with synchronous reset.

```verilog
always @(posedge clk)
begin
    if (reset)
        q <= 8'b00000000;
    else
        q <= d;
end
```

### 4. Clock Gating — Low-Power Technique
When the ALU is idle, the clock is disabled by gating it with an `enable` signal. This stops unnecessary register switching and reduces dynamic power consumption.

```verilog
wire gated_clk;
assign gated_clk = clk & enable;

always @(posedge gated_clk)
begin
    case(op)
        2'b00: result <= a + b;
        2'b01: result <= a - b;
        2'b10: result <= a & b;
        2'b11: result <= a | b;
    endcase
end
```

**Why this matters:** Dynamic power is proportional to switching activity (P = αCV²f). Stopping the clock when logic is idle directly reduces α — the switching activity factor — lowering power without any performance penalty during active operation.

---

## Simulation Results

All modules were simulated using Icarus Verilog. VCD waveform files were generated and analysed in GTKWave.

### Sequential ALU — Verified Results

| Operation | Inputs | Expected | Verified |
|---|---|---|---|
| ADD | a=10, b=5 | 15 (0x0F) | ✅ |
| SUB | a=10, b=5 | 5 (0x05) | ✅ |
| AND | a=10, b=5 | 0 (0x00) | ✅ |
| OR | a=10, b=5 | 15 (0x0F) | ✅ |

**Key observation:** Result updates only on the rising clock edge — confirming correct sequential behaviour.

### Register — Verified Results

| Phase | reset | d | q (output) |
|---|---|---|---|
| Startup | 1 | 0 | 0 |
| Active | 0 | 25 | 25 |
| Active | 0 | 100 | 100 |
| Active | 0 | 200 | 200 |

### Clock-Gated ALU — Verified Behaviour

| enable | Observed behaviour |
|---|---|
| 1 | Clock propagates — result updates normally |
| 0 | Clock blocked — result freezes — switching stops |

---

## Power Analysis

### Switching Activity Comparison

```
Switching Activity Analysis
----------------------------
baseline:     120 transitions
clock_gated:  72 transitions

Power reduction estimate: 40.00%
```

### How to Run

```bash
python scripts/power_counter.py
```

### Interpretation
Clock gating reduced estimated switching activity by **40%** during idle periods. In real silicon, this translates directly to reduced dynamic power — the same principle used in production GPU and SoC designs to improve energy efficiency across varying workloads.

---

## Project Structure

```
rtl-low-power-vector-unit/
│
├── rtl/
│   ├── alu.v                    Sequential 8-bit ALU
│   ├── comb_alu.v               Combinational 8-bit ALU
│   ├── register.v               8-bit register with reset
│   └── clock_gated_alu.v        Low-power clock-gated ALU
│
├── testbench/
│   ├── alu_tb.v                 Sequential ALU testbench
│   ├── comb_alu_tb.v            Combinational ALU testbench
│   ├── register_tb.v            Register testbench
│   └── clock_gated_alu_tb.v     Clock-gated ALU testbench
│
├── scripts/
│   └── power_counter.py         Switching activity analysis
│
├── waveforms/
│   └── [GTKWave screenshots]    Simulation waveform captures
│
└── README.md
```

---

## How to Simulate

### Prerequisites

Install Icarus Verilog: https://bleyer.org/icarus/
Install GTKWave: https://gtkwave.sourceforge.net/
Install Python 3: https://www.python.org/

### Sequential ALU

```bash
iverilog -o alu_sim rtl/alu.v testbench/alu_tb.v
vvp alu_sim
gtkwave alu.vcd
```

### Combinational ALU

```bash
iverilog -o comb_sim rtl/comb_alu.v testbench/comb_alu_tb.v
vvp comb_sim
gtkwave comb_alu.vcd
```

### Register

```bash
iverilog -o reg_sim rtl/register.v testbench/register_tb.v
vvp reg_sim
gtkwave register.vcd
```

### Clock-Gated ALU

```bash
iverilog -o cg_sim rtl/clock_gated_alu.v testbench/clock_gated_alu_tb.v
vvp cg_sim
gtkwave clock_gated_alu.vcd
```

### Power Analysis

```bash
python scripts/power_counter.py
```

---

## Skills Demonstrated

| Area | Evidence |
|---|---|
| RTL design | Four Verilog modules covering sequential, combinational, and low-power design |
| Low-power techniques | Clock gating implementation reducing switching activity by 40% |
| Simulation and verification | Custom testbenches for all modules, VCD waveform generation |
| Waveform debugging | GTKWave signal analysis confirming correct hardware behaviour |
| Python scripting | Automated switching activity comparison and power reduction calculation |
| Engineering documentation | This README |

---

## Background

This project was completed as part of the BTech Electronics and Communication Engineering programme at JSS Science and Technology University (JSSSTU), Mysuru, India, exploring RTL design, low-power techniques, and simulation-driven verification using Verilog, Icarus Verilog, GTKWave, and Python

---

## Author

**Prajwal Nagaraj**
MSc Advanced Electrical and Electronics Engineering — Queen Mary University of London (2024)
nprajwal333@gmail.com | 
