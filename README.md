# RISC-16

## Outline

* A Minimal 16-bit RISC CPU in Spade HDL
* Hardvard architecture
* Fixed size 16-bit instruction word
* 1 IPC issue bandwidth
* 16 registers
* No separate (arithmetic) compare instructions
    - Comparisons are just arithmetic operations
* No separate program counter or status flag registers
    - PC is mapped to architectural register namespace
    - Conditional branches are done via a conditional move instruction

## Instruction Set

## Arithmetic instructions

| opcode    | dst       | src_a     | src_b     |
|-----------|-----------|-----------|-----------|
|   4       |   4       |   4       |   4       |

* Addition
* Subtraction
* Bit shift
* Arithmetic shift

## Immediate loads

| opcode    | dst       | imm                   |
|-----------|-----------|-----------------------|
|   4       |   4       |           8           |

* Load unsigned
* Load signed

## Bit ops and conditional moves

| opcode    | dst       | src_a  | src_b | sub_op |
|-----------|-----------|--------|-------|--------|
|   4       |   4       |   3    |     3 |   2    |

* Bit ops
    - And
    - Or
    - Xor
    - Not
* Conditional Moves
    - Zero
    - Not Zero
    - Greater than zero
    - Less than zero

## Memory loads and stores

| opcode    | dst       | src       |  padding  |
|-----------|-----------|-----------|-----------|
|   4       |   4       |   4       |   4       |

* Load
* Store
