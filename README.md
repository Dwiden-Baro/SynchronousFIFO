# Synchronous FIFO (64x8 Circular Buffer)

A synthesizable **64-deep, 8-bit wide synchronous FIFO** (`FIFO`) implemented in Verilog HDL using a circular buffer architecture. Read and write operations execute on the rising edge of the clock, featuring an active-high asynchronous reset (`rst`), an internal occupancy counter (`fifo_counter`), and status flags (`buf_full`, `buf_empty`) to prevent overflow and underflow.

## Features
* **Architecture:** Circular buffer using 6-bit read (`rd_ptr`) and write (`wr_ptr`) pointers
* **Memory Depth:** 64 entries (`buf_mem[63:0]`)
* **Data Width:** 8 bits per entry
* **Reset:** Active-high asynchronous reset (`posedge rst`)
* **Status Logic:** Combinational `buf_empty` and `buf_full` flags driven by a 7-bit `fifo_counter`
* **Edge-Case Handling:** Supports simultaneous read and write operations without altering `fifo_counter`

## Directory Structure
```text
├── rtl/
│   └── synchronous_fifio.v          # Synthesizable FIFO RTL module (FIFO)
├── tb/
│   └── tasty.v                      # Verilog testbench (tb_fifo)
├── sim/
│   └── waveform.png                 # GTKWave simulation capture
└── README.md
```

## Port Interface

| Signal | Direction | Width | Description |
| :--- | :---: | :---: | :--- |
| `clk` | Input | 1 | System clock (positive-edge triggered) |
| `rst` | Input | 1 | Active-high asynchronous reset |
| `wr_en` | Input | 1 | Write enable; writes `buf_in` when high and `!buf_full` |
| `rd_en` | Input | 1 | Read enable; outputs `buf_out` when high and `!buf_empty` |
| `buf_in` | Input | 8 | 8-bit input data bus |
| `buf_out` | Output | 8 | 8-bit registered output data bus |
| `buf_full` | Output | 1 | High when `fifo_counter == 64` |
| `buf_empty` | Output | 1 | High when `fifo_counter == 0` |
| `fifo_counter` | Output | 7 | Tracks the current number of entries stored (0 to 64) |

## Simulation & Verification

This design was verified using **Icarus Verilog** and **GTKWave**.

### Prerequisites
* [Icarus Verilog (`iverilog`)](http://icarus.com)
* [GTKWave](http://sourceforge.net)

### Running the Simulation
1. **Compile the RTL and testbench:**
   ```bash
   iverilog -o sim/fifo_sim.vvp rtl/synchronous_fifio.v tb/tasty.v
   ```
2. **Execute the simulation (generates `fifo.vcd`):**
   ```bash
   vvp sim/fifo_sim.vvp
   ```
3. **Open the waveform in GTKWave:**
   ```bash
   gtkwave fifo.vcd
   ```

### Verified Scenarios
* Active-high reset initialization (`buf_empty = 1`, `buf_full = 0`, pointers and `fifo_counter` cleared)
* Burst writes of 64 consecutive values (`0` to `63`) until `buf_full` asserts
* Burst reads of all 64 stored values with data integrity verification until `buf_empty` asserts
