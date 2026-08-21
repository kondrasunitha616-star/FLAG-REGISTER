# Flag Register using Verilog HDL

## 📌 Project Overview

This project implements a **Flag Register** using Verilog HDL.

A flag register is a collection of status bits used by a processor or digital system to indicate the result of an arithmetic or logical operation.

This project implements four commonly used CPU status flags:

- Carry Flag (CF)
- Zero Flag (ZF)
- Sign Flag (SF)
- Overflow Flag (OF)

The design is implemented as a synchronous register with an asynchronous reset.

---

## 🎯 Objectives

The objectives of this project are:

- To design a flag register using Verilog HDL.
- To understand CPU status flags.
- To implement Carry, Zero, Sign, and Overflow flags.
- To update flags synchronously with a clock.
- To verify the design using a testbench.
- To generate simulation waveforms.
- To compare expected and simulated results.

---

## ⚙️ Features

- 8-bit result input
- Carry flag
- Zero flag
- Sign flag
- Overflow flag
- Clocked flag updates
- Asynchronous active-high reset
- Enable control
- Verilog RTL implementation
- Automated testbench
- VCD waveform generation
- GTKWave support

---

## 🧩 Block Diagram

```text
                  ┌─────────────────────┐
                  │                     │
      Result ────►│                     │───► Zero Flag
                  │                     │
    Carry In ────►│    FLAG REGISTER    │───► Sign Flag
                  │                     │
  Overflow In ───►│                     │───► Carry Flag
                  │                     │
      Enable ────►│                     │───► Overflow Flag
                  │                     │
        Clock ───►│                     │
                  │                     │
        Reset ───►│                     │
                  └─────────────────────┘