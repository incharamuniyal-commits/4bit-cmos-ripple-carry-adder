# 4bit-cmos-ripple-carry-adder
4-Bit Ripple Carry Adder — Verilog RTL &amp; testbench complete (512 vectors); Cadence Virtuoso transistor-level design in progress
# 4-Bit CMOS Ripple Carry Adder (RTL & Transistor-Level Design)

## Overview
Bottom-up design, functional verification, and transistor-level characterization of a **4-Bit Ripple Carry Adder (RCA)** using **Verilog HDL** and **Cadence Virtuoso**.

## Current Status & Phase 1: Verilog RTL Verification
* **Status:** Phase 1 (Verilog RTL design, exhaustive testbench, and waveform capture) is complete; Phase 2 (Cadence Virtuoso transistor-level design and Spectre measurements) is in progress.
* **Hierarchy:** Four `full_adder` blocks cascaded via internal carry signals (`c1`, `c2`, `c3`) inside `rca_4bit`.
* **Exhaustive Testing:** Verified across all 512 input combinations (`a[3:0]`, `b[3:0]`, `cin`) using `tb_rca_4bit.v` in Icarus Verilog with zero mismatches.
* **Waveform:** Captured in EPWave across `0 ps` to `5,120,000 ps` (`5.12 us`) for `a`, `b`, `cin`, `cout`, and `sum`.

## Phase 2: Cadence Virtuoso Transistor-Level Analysis *(In Progress)*
| Parameter | Measured Value |
| :--- | :--- |
| Technology Node | CMOS 180nm (`gpdk180`) |
| Supply Voltage (VDD) | 1.8 V |
| Worst-Case Propagation Delay | Pending lab measurement |
| Average Power Dissipation | Pending lab measurement |
| Power-Delay Product | Pending lab measurement |
