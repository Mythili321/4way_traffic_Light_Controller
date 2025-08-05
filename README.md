# 4-Way Traffic Light Controller (Verilog)

This project implements a 4-way traffic light controller in **Verilog**, using a finite state machine (FSM) to manage traffic flow for four directions (A, B, C, D). Each direction has its own red, yellow, and green signals.

## FSM Design Overview

- **Type:** Moore FSM
- **Mode:** Non-overlapping phase control
- **States:**
  - `a_green`, `a_yellow`
  - `b_green`, `b_yellow`
  - `c_green`, `c_yellow`
  - `d_green`, `d_yellow`
- Each green state stays active for **10 clock cycles**
- Each yellow state stays active for **4 clock cycles**
- After all 8 states, the cycle repeats.

## ⏱ Timing Summary

| State       | Duration (cycles) | Duration (ns) @ 100 MHz |
|-------------|-------------------|--------------------------|
| Green       | 10                | 100 ns                   |
| Yellow      | 4                 | 40 ns                    |
| Full Cycle  | 56 cycles         | 560 ns                   |


##  Testbench Behavior

- Clock period: 10 ns
- Reset is applied at 10 ns and deasserted at 25 ns
- Simulation runs for 1000 ns (enough for ~1.8 FSM cycles)
- Outputs: 'a_g', 'a_y', 'a_r', b_g', 'b_y', 'b_r', 'c_g', 'c_y', 'c_r', 'd_g', 'd_y', 'd_r'.


