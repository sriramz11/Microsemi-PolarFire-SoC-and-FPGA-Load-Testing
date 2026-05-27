# Microsemi PolarFire SoC & FPGA Load-Testing

**Author:** Sriramkumar Jayaraman
---

## Overview

This project explores the Microsemi PolarFire SoC ecosystem and compares FPGA logic capacity across three different devices. It covers static timing analysis using SmartTime, bare-metal embedded firmware development on a RISC-V processor using SoftConsole, and a hands-on load-test that pushes each FPGA to its physical limits using chained 16-bit counters. A bonus experiment uses the Xilinx Pynq-Z1 board for asynchronous button input handling and Morse code decoding in Python.

---

## What's in This Repo

### SmartTime Timing Analysis (PolarFire SoC)

Three example circuits were synthesized and placed in Libero SoC, then analyzed using the SmartTime static timing analyzer. SDC constraints were applied and fMAX was calculated using worst slack values.

| Design | Target Freq | Worst Slack | Calculated fMAX |
|---|---|---|---|
| 32-bit Shift Register | 150 MHz | 6.177 ns | 313.2 MHz |
| Dual Clock Edge Shifter | 100 MHz | 4.275 ns | 149.6 MHz |
| 16-bit Counter (with I/O delays) | 175 MHz | 2.010 ns | 141.0 MHz |

A key finding: adding realistic I/O delay constraints dropped the counter's effective fMAX from over 300 MHz down to 141 MHz, showing that I/O interface timing often limits the system more than internal logic does.

---

### PolarFire SoC — MSS Timer Demo (SoftConsole)

The PolarFire SoC's hardened RISC-V Microprocessor Subsystem (MSS) was configured using the MSS Configurator tool. A SmartDesign block diagram was assembled in Libero connecting the MSS to clock generators, reset logic, and a timer IP block. The hardware was compiled and programmed onto the board via FlashPro.

The firmware (`mpfs-timer-example`) was then imported into SoftConsole and run on the RISC-V core. The program presents an interactive menu over MMUART1 to configure the timer in different modes (periodic 32-bit, one-shot, 64-bit periodic, and background load API). Timer interrupt ticks were observed on MMUART4. LEDs D5–D8 turned on after hardware programming, confirming correct operation.

FPGA fabric utilization for the MSS demo was minimal — only 0.19% of 4LUTs — since the processor itself runs on dedicated hardened silicon, not FPGA fabric. This is a key advantage over soft-core processors like Nios II.

---

### FPGA Load-Test — Chained Counter Benchmark

The main experiment involved pushing three FPGA boards to their capacity limits. A simple parameterized 16-bit counter (`counter_simple.v`) was instantiated as many times as possible in a chain configuration (`counter_chain.v`), where the terminal count (TC) of each counter enables the next. The final TC and the first counter's Q output were routed to board LEDs to prevent synthesis optimization from removing logic.

The process was iterative: compile one counter to get its resource cost, estimate the maximum N, then reduce N until place-and-route succeeds. "Area" optimization mode was used throughout.

| Board | FPGA | Tool | Max Counters | Logic Utilization | fMAX |
|---|---|---|---|---|---|
| DE10-Lite | Altera MAX 10 (10M50DAF484C7G) | Quartus | 1915 | 48,791 / 49,760 (97%) | 3.21 MHz |
| PolarFire SoC | MPFS095T-FCSG325 | Libero | 2500 | 57,103 / 93,516 (61%) | 51.2 MHz |
| DE1-SoC | Altera Cyclone V (5CSEMA5F31C6N) | Quartus | 2580 | 32,070 / 32,070 (100%) | 4.56 MHz |

The PolarFire stopped at 61% 4LUT utilization — not because it ran out of logic cells, but because routing resources and carry chains became the bottleneck first. This was the central lesson of the load-test: raw logic element count is not the true ceiling. The DE1-SoC hit 100% ALM utilization and fit the most counters overall despite having a smaller raw logic count than the PolarFire, due to architectural differences in how ALMs pack logic.

Each counter costs 22 LEs on the MAX 10, 12.2 ALMs on the Cyclone V, and 25 4LUTs on the PolarFire.

Hardware verification on the DE10-Lite confirmed correct counter behavior: LEDs dimly lit due to the fast 50 MHz clock, and pressing KEY[0] (active-low reset) cleared the outputs as expected.

---

## Tools & Hardware

**Tools:** Libero SoC, SmartTime, SoftConsole, Quartus Prime (Lite), ModelSim  
**Languages:** Verilog, C (bare-metal RISC-V), Python, Tcl  
**Boards:** PolarFire SoC Icicle Kit, DE10-Lite, DE1-SoC, Xilinx Pynq-Z1  
**Programmer:** FlashPro (PolarFire), USB-Blaster (Intel boards)

---

## Key Takeaways

The load-test made clear that routing congestion and specific resource limits (like carry chains) — not total logic element count — are what actually prevent a design from fitting. Timing closure analysis reinforced that I/O constraints frequently dominate over internal path delays. And the PolarFire MSS demo showed the practical benefit of hardened processor cores: they leave the FPGA fabric entirely free for application logic.

---
