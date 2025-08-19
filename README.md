# Synchronous FIFO (Verilog)

A parameterizable Synchronous FIFO buffer implemented in **Verilog**, designed for a single-clock domain data transfer with built-in control flags and robust RTL testing.

---

## Project Overview

This repository implements a synchronous FIFO that supports:

- Single-clock read/write operations (synchronous)
- Full and Empty flags
- Overflow and underflow detection
- Parametric control over data width and FIFO depth
- Testbench for functional verification via simulation

---

## Features

| Feature                             | Description |
|-------------------------------------|-------------|
| **Configurable Width & Depth**      | Adjust `DATA_WIDTH` and `DEPTH` using `\`define` or `parameter`. |
| **Flags**                           | `full`, `empty`; optionally add `almost_full`, `almost_empty`. |
| **Error Signals**                   | `overflow`, `underflow` detection. |
| **Verilog RTL**                     | Clean, modular, and well-commented RTL code. |
| **Testbench**                       | Functional verification testbench that checks reset, normal operation, and edge cases. |

---


