# 💾 Asynchronous FIFO: RTL-to-GDSII Implementation
**Technology Node:** SkyWater 130nm PDK | **Design Flow:** OpenLane ASIC Flow | **Verification:** Cocotb (Python)

## 📌 Project Overview
Modern SoCs (System-on-Chip) often use multiple clock domains, leading to **Clock Domain Crossing (CDC)** challenges. This project implements an **Asynchronous FIFO** (First-In-First-Out) buffer that acts as a robust bridge between two independent clock domains.

This repository demonstrates the complete **RTL-to-GDSII** journey, starting from hardware description in Verilog to a production-ready GDSII layout.

---

## 🛠️ Technical Architecture & Functioning
The design follows the robust Clifford E. Cummings architecture to ensure zero data loss during high-speed transfers.

### **Core Components:**
1.  **Dual-Port RAM:** Facilitates simultaneous write and read operations across asynchronous domains.
2.  **Gray Code Counters:** Used for pointers to ensure only a **single-bit transition** at any given time. This eliminates multi-bit transition errors that occur during synchronization.
3.  **2-Stage Flip-Flop Synchronizers:** Implemented to mitigate **Metastability** by providing a stable signal across clock domain boundaries.
4.  **Flag Logic:** Precise logic for generating **Full** and **Empty** status bits to prevent buffer overflow or underflow.

---

## 💻 Technology Stack
| Stage | Tool / Technology |
| :--- | :--- |
| **HDL** | Verilog |
| **Verification** | **Cocotb** (Modern Python-based Framework) |
| **Simulator** | Icarus Verilog |
| **Waveform Analysis** | GTKWave |
| **ASIC Flow Manager** | **OpenLane** |
| **Physical Design Engine** | **OpenROAD** (Synthesis, P&R, CTS) |
| **DRC / LVS** | Magic |
| **Layout Viewer** | KLayout |
| **PDK** | SkyWater 130nm Open-Source PDK |

---

## 📊 Results & Hardware Metrics

### 1. Functional Verification (GTKWave)
Using a self-checking Python testbench, the design was validated for burst-mode operations. The waveform confirms stable flag transitions and data integrity across clocks.

![GTKWave Simulation Results](gtk_waves.png)

### 2. Physical Design (Silicon Layout)
The design was pushed through the OpenLane flow, resulting in a ready-to-fab GDSII layout.
* **Total Area:** ~7523.46 μm²
* **Total Cell Count:** 592 Standard Cells
* **Utilization:** 45%

![GDSII Final Layout](chip_design.png)

---

## 📂 Repository Structure
```bash
├── src/            # Verilog source code modules
├── sim/            # Cocotb testbenches and Makefiles
├── gtk_waves.png   # Screenshot of gtk_waves
├── chip_design.png # Screenshot of Asynchronous FIFO_chip
├── config.json     # OpenLane configuration
└── README.md       # Project documentation
