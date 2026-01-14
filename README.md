# 4-bit ALU with Flags

A professional Verilog implementation of a **4-bit Arithmetic Logic Unit (ALU)** with status flags. This project is designed for simulation in Vivado and GTKWave and demonstrates core digital design and RTL verification skills, including arithmetic, logic, and shift operations.

---

## Project Overview

The 4-bit ALU supports the following features:

- Arithmetic operations: Addition, Subtraction, Multiplication
- Logical operations: AND, OR, XOR
- Shift operations: Logical Shift Left (LSL), Logical Shift Right (LSR)
- Status outputs: Carry flag (`CarryOut`) and Zero flag (`Zero`)
- Fully verified using a structured testbench and waveform analysis

This project follows industry-standard RTL project structuring and is simulation-ready. It can be extended for FPGA implementation using pin constraints.

This project is structured to reflect real-world RTL development workflows used in FPGA and ASIC design teams.

---

## Key Learning Outcomes

- RTL design of combinational logic using Verilog
- Implementation of arithmetic, logic, and shift operations
- Generation and verification of status flags (Carry, Zero)
- Writing clean and structured testbenches
- Simulation and waveform analysis using Vivado and GTKWave
- Professional GitHub project organization for VLSI roles

---

## Folder Structure

4bit-alu-with-flags/
├─ src/
│  ├─ rtl/
│  │  └─ alu.v
│  └─ tb/
│     └─ tb_alu.v
├─ docs/
│  └─ Simulation/
│     └─ waveform.png
├─ scripts/
├─ constraints/
├─ .gitignore
└─ README.md

---

## ALU Operations Table

ALU_Sel | Operation
------- | ----------------------
000     | Addition
001     | Subtraction
010     | Multiplication
011     | AND
100     | OR
101     | XOR
110     | Logical Shift Left
111     | Logical Shift Right

Status Flags:
- CarryOut: Indicates carry from arithmetic operations or shifted-out bit
- Zero: Asserted when the ALU output is 0000

---

## How to Run Simulation

Using Vivado GUI:
1. Open Vivado
2. Go to Tools → Run Tcl Script
3. Select scripts/create_project.tcl
4. Vivado will create the project, add source files, and run behavioral simulation

Using Terminal (Batch Mode):
./scripts/run_sim.sh

---

## Simulation Results

Waveform screenshots validating ALU functionality are available in:

docs/Simulation/

These results verify correct operation of arithmetic, logic, shift operations, and flag generation.

---

## Tools & Environment

- Verilog RTL and Testbench
- Xilinx Vivado 2023.x
- GTKWave for waveform visualization
- Optional FPGA implementation using XDC constraints

---

## Notes

- This project is currently simulation-only
- Multiplication results are truncated to 4 bits
- The design is modular and reusable
- Scripts enable easy project recreation and verification

---

## Author

Sarajwanth M  
Electronics and Communication Engineering  
Aspiring VLSI Engineer | Digital Design and RTL Verification  

GitHub: https://github.com/Sarajwanth-1623

---

## License

This project is released under the MIT License for educational and professional use.
