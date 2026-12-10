# 4-bit ALU in Verilog HDL ⚙️

A 4-bit Arithmetic Logic Unit with 16 operations and 4 status flags, designed and simulated in Verilog HDL using EDA Playground (Icarus Verilog), with a self-checking testbench.

## Features
- 16 arithmetic, logic, shift, rotate and compare operations
- Status flags: Carry/Borrow (C), Zero (Z), Negative (N), Overflow (V)
- Combinational design written with a single case statement
- Self-checking testbench: 24 directed tests, all passing

## Operations
| Opcode | Operation | Result |
|---|---|---|
| 0000 | ADD | A + B |
| 0001 | SUB | A - B |
| 0010 | AND | A & B |
| 0011 | OR | A or B |
| 0100 | XOR | A ^ B |
| 0101 | NOT | ~A |
| 0110 | NAND | ~(A & B) |
| 0111 | NOR | ~(A or B) |
| 1000 | XNOR | ~(A ^ B) |
| 1001 | INC | A + 1 |
| 1010 | DEC | A - 1 |
| 1011 | SHL | Shift A left by 1 |
| 1100 | SHR | Shift A right by 1 |
| 1101 | ROL | Rotate A left by 1 |
| 1110 | ROR | Rotate A right by 1 |
| 1111 | CMP | result[1] = A>B, result[0] = A<B, Z = 1 if equal |

## Flags
- **C (Carry/Borrow):** carry out for ADD/INC, borrow for SUB/DEC, bit shifted out for SHL/SHR
- **Z (Zero):** result is 0000
- **N (Negative):** MSB of the result (signed negative)
- **V (Overflow):** signed overflow for ADD, SUB, INC and DEC

## Files
- `alu.v`: ALU design module `alu_4bit`
- `tb_alu.v`: self-checking testbench `tb_alu_4bit`

## How to run
1. Open EDA Playground (edaplayground.com) and log in.
2. Set Testbench + Design to SystemVerilog/Verilog and the simulator to Icarus Verilog 12.0.
3. Paste `tb_alu.v` in the testbench pane and `alu.v` in the design pane.
4. Tick "Open EPWave after run" and click Run.

Live simulation: https://edaplayground.com/x/tZet

## Results
All 24 tests pass (every operation plus flag edge cases such as carry on 15+1, overflow on 7+1 and borrow on 3-5).

![Setup](images/eda-playground-setup.png)
![Console](images/console-output.png)
![Waveform](images/waveform.png)

## Author
Golda Stephe G S · ECE, St. Joseph's Institute of Technology, Chennai