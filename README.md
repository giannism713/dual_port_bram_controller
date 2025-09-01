# Dual Port BRAM Controller

This project implements a parameterizable dual-port Block RAM (BRAM) controller in SystemVerilog, designed to support multiple CPUs (default 8) accessing shared memory resources efficiently. The design features arbitration logic to manage concurrent read and write requests from multiple CPUs, ensuring fair and conflict-free access to the BRAM.

## Architecture Overview

- **top_module.sv**: The top-level module that instantiates the slave interface, dual-port arbiter, and BRAM. It connects up to 8 CPUs (parameterizable) to the shared BRAM via a set of LMB (Local Memory Bus) signals.
- **slave.sv**: Handles the interface between the CPUs and the arbitration/BRAM logic. It generates read/write requests, manages address/data multiplexing, and routes responses back to the correct CPU.
- **dp_arbiter.sv**: Implements a dual-port round-robin arbiter that grants up to two simultaneous accesses (read or write) to the BRAM, maximizing throughput while maintaining fairness among CPUs.
- **arbiter.sv**: A single-port round-robin arbiter (not used in the current top-level, but available for reference or single-port designs).
- **bram.sv**: (Not shown) Presumed to implement the actual dual-port BRAM memory.

## Features
- Supports up to 8 CPUs (parameterizable via `NUM_CPUS`)
- Dual-port BRAM access for high throughput
- Fair round-robin arbitration for both read and write requests
- Modular and extensible SystemVerilog code

## File List
- `top.sv`         – Top-level module
- `slave.sv`       – CPU interface and request logic
- `dp_arbiter.sv`  – Dual-port arbiter
- `arbiter.sv`     – Single-port arbiter (reference)
- `bram.sv`        – Dual-port BRAM (not shown)

## Usage
1. **Integration**: Instantiate `top_module` in your design, parameterizing as needed for CPU count, address width, and data width.
2. **Simulation**: Use your preferred SystemVerilog simulator to verify functionality. Provide stimulus to the LMB interface signals for each CPU.
3. **Synthesis**: The design is suitable for FPGA synthesis (e.g., Xilinx Vivado). TCL scripts in `xgui/` can assist with IP packaging.
