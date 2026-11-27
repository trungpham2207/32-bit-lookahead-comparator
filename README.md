# 32-bit Hierarchical Lookahead Comparator (VHDL)

A high-speed, 32-bit magnitude comparator designed in VHDL. Unlike traditional ripple-carry comparators (like the 74LS85) that suffer from linear delay, this design uses a **Hierarchical Lookahead Tree** to achieve logarithmic delay times, making it highly scalable for modern digital systems.

## 🧠 The Engineering Mindset
Designing a wide comparator using only standard gate-level logic is slow. If we cascade the final `A>B` or `A=B` results from one 4-bit block to the next, the signal must ripple through all 32 bits. 

To solve this, this architecture isolates the 4-bit blocks. They do not wait for each other. Instead, they output **Generate (G)** and **Propagate (P)** signals. A dedicated Central Lookahead Unit (CLU) processes these summary signals in parallel.

## 🏗️ Architecture & Tree Structure
The design is entirely bottom-up and heavily modular:
1. **1-bit Slice (Internal):** Uses basic logic (`g = A and not B`, `e = g nor l`) to avoid bulky XNOR gates.
2. **4-bit Comparator:** Instantiates four slices to generate local `P` and `G` signals.
3. **4-bit CLU:** Takes the `P` and `G` from four blocks and generates group-level `GP` and `GG`.
4. **32-bit Top Level:** A 3-level tree structure:
   - Level 1: Eight 4-bit comparators.
   - Level 2: Two 16-bit CLUs (combining blocks).
   - Level 3: One final 32-bit CLU.

*Optimization Trick:* The top-level CLU reuses the exact same 4-input module as the lower levels. The unused inputs are tied to **VCC (1)** for `P` and **GND (0)** for `G`, mathematically collapsing the 4-input logic into a perfect 2-input Lookahead equation.

## 📂 Project Structure
- `four_bit_comparator.vhd` - The basic 4-bit slice block.
- `four_bit_CLU.vhd` - The 4-input Lookahead Unit.
- `thirtytwo_bit_comparator.vhd` - The top-level structural instantiation (using `for generate` loops).
- `tb_thirtytwo_bit_comparator.vhd` - Self-checking testbench covering MSB priority, LSB propagation, and equality.

## 🚀 How to Simulate
This project was compiled and tested using the **NVC** VHDL simulator. 

```bash
# Analyze all files
nvc -a four_bit_comparator.vhd four_bit_CLU.vhd thirtytwo_bit_comparator.vhd tb_thirtytwo_bit_comparator.vhd

# Elaborate the testbench
nvc -e tb_thirtytwo_bit_comparator

# Run and generate waveform
nvc -r tb_thirtytwo_bit_comparator --wave=wave.vcd

# View in GTKWave
gtkwave wave.vcd
