![Verilog](https://img.shields.io/badge/Language-Verilog-blue)

![RTL Design](https://img.shields.io/badge/Design-RTL-success)

![Quartus](https://img.shields.io/badge/Synthesis-Quartus-orange)

![ModelSim](https://img.shields.io/badge/Simulation-ModelSim-green)

![License](https://img.shields.io/badge/License-MIT-yellow)



# AHB-TO-APB BRIDGE

## Overview

This project presents the RTL design and implementation of an **AHB-to-APB Bridge** developed during the **Maven Silicon VLSI Design Internship (Batch: B2B DI 06)**.

The bridge enables communication between a high-performance Advanced High-performance Bus (AHB) and a low-power Advanced Peripheral Bus (APB), allowing efficient interfacing of peripherals such as UART, GPIO, Timers, and SPI controllers inside an AMBA-based System-on-Chip (SoC).

The complete design was implemented in Verilog HDL, functionally verified using ModelSim, synthesized using Intel Quartus Prime Lite Edition, and documented using Typst.

---

## Internship Details

| Item | Details |
|------|---------|
| Organization | Maven Silicon |
| Batch | B2B DI 06 |
| Domain | VLSI Design Internship |
| Project | AHB-to-APB Bridge |
| Language | Verilog HDL |
| Simulator | ModelSim |
| Synthesis Tool | Intel Quartus Prime Lite |


---

# Project Objectives

- Design an AHB Slave Interface
- Implement an APB Controller
- Translate AHB transactions into APB transactions
- Support single read and write operations
- Support burst write transactions
- Perform RTL synthesis
- Verify functionality through simulation

---

# Features

- AMBA compliant architecture
- RTL implementation in Verilog HDL
- FSM-based APB Controller
- AHB Slave Interface
- Single Read support
- Single Write support
- Burst Write support
- Functional simulation
- RTL synthesis
- Resource utilization analysis

---

# Project Architecture

<p align="center">
<img src="diagrams/architecture_diagram.png" width="900">
</p>

The bridge consists of three major modules:

- AHB Slave Interface
- APB Controller
- Bridge Top

The AHB Slave Interface captures incoming transactions from the AHB Master, while the APB Controller generates the required APB control signals. The Bridge Top integrates both modules into a complete communication bridge.

---

# Repository Structure

```text
AHB-TO-APB-BRIDGE
│
├── rtl/
├── testbench/
├── diagrams/
├── simulation/
├── synthesis/
├── report/
└── README.md
```

---

# RTL Modules

| Module | Description |
|---------|-------------|
| ahb_slave.v | Captures AHB transactions and generates internal control signals |
| apb_controller.v | Implements the APB Finite State Machine |
| top_bridge.v | Integrates all bridge modules |

---

# Simulation Results

The project was verified using ModelSim.

The following transactions were simulated:

- AHB Interface Verification
- APB Controller Verification
- Single Write Transaction
- Single Read Transaction
- Burst Write Transaction

## AHB Interface

![](simulation/ahb_interface_waveform.png)

---

## APB Controller

![](simulation/apb_controller_waveform.png)

---

## Single Write

![](simulation/single_write_waveform.png)

---

## Single Read

![](simulation/single_read_waveform.png)

---

## Burst Write

![](simulation/burst_write_waveform.png)

---

# RTL Synthesis

The design was synthesized using Intel Quartus Prime Lite Edition.

## RTL Viewer

![](synthesis/rtl_view.png)

---

## Flow Summary

![](synthesis/flow_summary.png)

---

## Resource Utilization

![](synthesis/resource_utilization.png)

---

# Tools Used

- Verilog HDL
- ModelSim
- Intel Quartus Prime Lite Edition


---

# Applications

- System-on-Chip (SoC)
- Embedded Systems
- ARM AMBA Based Designs
- Microcontroller Systems
- Peripheral Interfacing

---

# Future Improvements

- Support APB4 Protocol
- Support Multiple APB Slaves
- Support Error Handling
- Support Wait-State Generation
- Support Advanced Burst Types
- Add UVM Verification Environment

---

# Report

The complete internship report is available in:

```
report/Internship_Report.pdf
```

---

# Author

**Soumyadeep Dutta**

VLSI Design Student

VIT Chennai

---

# Acknowledgement

This project was completed as part of the **Maven Silicon VLSI Design Internship (Batch: B2B DI 06)**.
