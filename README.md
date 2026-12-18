# Single-Cycle RISC-V Processor in Verilog

A single-cycle processor that runs a subset of the RV32I instruction set, written in Verilog and tested on an Altera Cyclone II FPGA (EP2C35, DE2 board) with Quartus. Built in the Computer Architecture Lab at the Federal University of Campina Grande (UFCG).

Instructions are 32-bit RISC-V encodings. The datapath, registers and memories are 8 bits wide.

## Supported instructions

- R-type: `add`, `sub`, `and`, `or`, `xor`, `slt`, `sll`, `srl`
- Immediate: `addi`, `andi`, `ori`, `xori`, `slti`, `slli`, `srli`
- Memory: `lb`, `sb`
- Branches: `beq`, `bne`, `blt`, `bge`

Address `0xFF` is mapped to a parallel I/O port: `sb` to `0xFF` drives the red LEDs and `lb` from `0xFF` reads switches SW[17:10].

On the board the processor runs at 10 Hz from a clock divider, so each instruction can be followed: the 7-segment displays show the current instruction and the LCD shows registers x0-x7 and the PC.

## Datapath

```
PC_Register -> Instruction_memo -> Control_Unit
                     |                  |
               RegisterFile -> ULA (ALU) -> Data_Mem / Parallel_In / Parallel_Out
                     |
          Adder4 / Adder_Imm / Branch_Control -> next PC
```

## Repository layout

```
rtl/        final version of the processor (sprint 10), top level Mod_Teste.v
quartus/    Quartus project files (.qpf, .qsf with the DE2 pin assignment)
programs/   assembly programs run on the board (LED animation, even/odd test)
sprints/    the Verilog files of each of the 10 sprints, from the 7-segment decoder to the branch unit
```

The program is stored in `Instruction_memo.v` as hand-assembled machine code.

`LCD_Controller.v`, `LCD_TEST2.v` and the board I/O part of `Mod_Teste.v` were provided by the course.

## Known issues

- In `Control_Unit.v`, the `andi`, `ori`, `xori` and `slti` cases use the R-type opcode (`0110011`) instead of `0010011`.
- `srli` uses funct3 `001`, the same as `slli`, instead of `101`.

The programs in `programs/` only use `addi`, `slli`, `and`, `slt`, `lb`, `sb` and branches, which are decoded correctly.
