# 8-Bit Two-Function Calculator

**SystemVerilog · Digital Logic Design · Intel DE10-Lite FPGA**

An FPGA-based eight-bit calculator developed around four interconnected hardware units: an **Input Unit (IU)**, **Arithmetic Unit (AU)**, **Output Unit (OU)**, and **Control Unit (CU)**. The design supports addition and subtraction of signed decimal operands using a 4×4 keypad and displays values on the DE10-Lite seven-segment displays.

## Project Overview

The calculator integrates combinational arithmetic with sequential, finite-state-machine (FSM) control. A user enters the first operand, selects addition or subtraction, enters the second operand, and starts the calculation. The result is displayed in decimal sign-magnitude format.

This project was developed for **CSE 2441 — Digital Logic Design I (Spring 2026)** using the Intel DE10-Lite FPGA and extension boards.

## Key Features

- Eight-bit addition and subtraction with signed inputs
- Decimal sign-magnitude entry through a 4×4 keypad
- FSM-based coordination of operand capture and calculation
- Four-digit seven-segment display output (`HEX3`–`HEX0`)
- Overflow indication on `LEDR9`
- Zero-result indication on `LEDR8`
- Separate clear-all and clear-entry controls

## Hardware and Tools

| Component | Purpose |
| --- | --- |
| Intel DE10-Lite FPGA | Digital-logic implementation |
| CSE 4×4 KeyPad | Operand and operation entry |
| `HEX3`–`HEX0` | Decimal sign-magnitude display |
| `LEDR9` | Overflow indicator |
| `LEDR8` | Zero-result indicator |
| SystemVerilog | Hardware description language |

## System Architecture

The design combines four functional units:

1. **Input Unit (IU):** Reads and interprets keypad input, including digits and the negative-sign key.
2. **Arithmetic Unit (AU):** Performs the selected eight-bit addition or subtraction.
3. **Output Unit (OU):** Presents entered operands and calculated results on seven-segment displays.
4. **Control Unit (CU):** Uses an FSM to sequence input capture, operation selection, execution, and reset behavior.

## Controls

| Input | Function |
| --- | --- |
| Digits `0`–`9` | Enter decimal magnitude |
| `*` | Negative sign |
| `A` | Addition (`+`) |
| `B` | Subtraction (`−`) |
| `#` | Start calculation (`=`) |
| `KEY0` | Clear all |
| `KEY1` | Clear entry |

A negative operand is entered with `*` followed by a three-digit magnitude (for example, `*034`); nonnegative operands may omit leading zeroes.

## Testing and Verification

**All 10 required calculator test cases passed during the project demonstration.** The completed design was implemented and tested on the Intel DE10-Lite FPGA with the external 4×4 keypad and seven-segment displays. The table below records the required operations and successful test status.

| Operation | Expected mathematical result | Status |
| --- | ---: | :---: |
| `34 + 75` | `109` | **PASS** |
| `34 − 75` | `−41` | **PASS** |
| `−34 + 75` | `41` | **PASS** |
| `−34 − 75` | `−109` | **PASS** |
| `127 + 9` | `136` | **PASS** |
| `127 − 9` | `118` | **PASS** |
| `9 + 9` | `18` | **PASS** |
| `9 − 9` | `0` | **PASS** |
| `86 − 125` | `−39` | **PASS** |
| `86 + 125` | `211` | **PASS** |

**Overflow note:** `136` and `211` are the mathematical results for the corresponding inputs, not necessarily the displayed signed 8-bit values. The calculator includes `LEDR9` for overflow indication; its exact display behavior is determined by the implemented arithmetic and output logic.

### Verification Summary

- **Required test cases:** 10 of 10 passed
- **Target hardware:** Intel DE10-Lite FPGA and 4×4 keypad
- **Core functions tested:** Signed input entry, addition/subtraction, operation execution, and result display
- **Status:** Completed and demonstrated successfully

## Implementation Notes

- The Control Unit sequences the input and arithmetic datapaths using FSM states.
- Input and output handling use decimal sign-magnitude conventions.
- Overflow and zero-result indicators provide status feedback separate from the numeric display.

## Source Code and Project Evidence

The project was completed and demonstrated successfully. This repository can include the SystemVerilog source files and supporting diagrams, simulations, and hardware screenshots, subject to course-sharing rules. Add links to the actual files after uploading them; review screenshots and reports to avoid exposing private student information.

## Scope

This portfolio summary describes the completed calculator and its 10 passing required test cases, based on the project demonstration. Optional bonus features are not claimed here.

## Author

**Sagar Paudel**  
Computer Engineering · Digital Logic & FPGA Design
