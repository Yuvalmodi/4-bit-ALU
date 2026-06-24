# 4-Bit Arithmetic Logic Unit (ALU) with FPGA Verification

A robust, synthesizable 4-bit Arithmetic Logic Unit (ALU) designed in Verilog HDL. This project includes core design files, an automated testbench simulation setup, and configuration steps for implementation on an Intel/Altera FPGA platform using **Intel Quartus II**.

## Features
- **4-Bit Data Path:** Process operations on 4-bit signed/unsigned operands (`A` and `B`).
- **8 Distinct Operations:** Controlled via a 3-bit selection line (`OpCode`).
- **Status Flags:** Real-time hardware status outputs for Zero (`Z`), Carry-Out (`C`), and Overflow (`V`).
- **FPGA Ready:** Fully synthesizable RTL architecture matching structural/behavioral hardware constraints.

---

## Instruction Set Architecture (ISA)

| OpCode (3-bit) | Operation | Description | Flag Impact |
|:---|:---|:---|:---|
| `3'b000` | `ADD` | Addition ($Y = A + B$) | Carry, Zero, Overflow |
| `3'b001` | `SUB` | Subtraction ($Y = A - B$) | Carry, Zero, Overflow |
| `3'b010` | `AND` | Bitwise Logical AND ($Y = A \& B$) | Zero |
| `3'b011` | `OR`  | Bitwise Logical OR ($Y = A \| B$) | Zero |
| `3'b100` | `XOR` | Bitwise Logical XOR ($Y = A \oplus B$) | Zero |
| `3'b101` | `NOT` | Bitwise Inversion of A ($Y = \sim A$) | Zero |
| `3'b110` | `SLL` | Logical Shift Left ($Y = A \ll 1$) | Zero |
| `3'b111` | `SRL` | Logical Shift Right ($Y = A \gg 1$) | Zero |

---

## File Structure
```text
├── alu.v           # Top-Level Synthesizable RTL Verilog Module
├── alu_tb.v        # Testbench Module with diverse edge-case stimuli
└── README.md       # Project Documentation
