# CSE 3341 - Lab Assignment 3

## KeyPad Interfacing to Multiplexed Seven-Segment Displays

**Fall 2026**  
**100 Points**

## Assignment

Your assignment is to interface a CSE KeyPad to a CSE HexBoard. In Part A, you will use the KeyPad to capture keystrokes and display the corresponding digits on the HexBoard. See Figure 1. In Part B, you will realize a 64-bit circular shifter that shifts in 4-bit blocks. See Figure 2. In Part C, you will use the circular shifter in a circuit that displays a crawling message on the HexBoard display. See Figure 3. In Part D, you will incorporate the KeyPad to enable messages to be loaded for display. Please see below for more details about each part.

## Requirements

1. SystemVerilog must be used for coding the solutions.
2. Structured design must be used and documented by hierarchy and structure diagrams (no submission required).
3. Code must be commented.
4. Create a unique Quartus project for each part in the respective Quartus Project directory. No code files in the directory. 
5. Submit SystemVerilog files for all parts in the System Verilog directory. Do not create subdirectories within System Verilog.
6. Create and submit testbenches in the Simulation directory.
7. Submit screenshots (RTL diagrams, Pin assignments, waveforms) in the appropriate subdirectory within the Screenshots directory. Name them appropriately for each part.
8. Submit links to demo videos in the Demonstration Video directory for Part A, C, &D. Name them appropriately for each part. Eg: PartA_Demo_link. (A PDF with clickable links). 

---

## Lab Kit Configuration

Please configure your lab kit components as shown in Figure 0. All parts of this lab will use the same configuration.

<p align="center">
  <img src="assets/figure0_lab_kit.png" alt="Figure 0 - Lab Kit Configuration for Lab 3 Exercises" width="520">
</p>

<p align="center"><strong>Figure 0 - Lab Kit Configuration for Lab 3 Exercises</strong></p>

---

## Part A - Interface the KeyPad to the HexBoard

1. Design and realize the circuit in Figure 1. Use the HexBoard Decoder/controller from Lab 2 and the KeyPad Scanner and Encoder from CSE 2441 Digital Logic Design I.
2. Using the KeyPad in BCD mode, capture, display, and record the character sequence produced when pressing the keys in the following order. Start in upper left, end in lower left.

<p align="center">
  <img src="assets/keypad_press_order.png" alt="KeyPad key press order" width="320">
</p>

3. Repeat the above using the KeyPad in HEX mode.
4. Identify the differences in the two sequences, if any, and explain why.
5. Implement this on the DE-10 board and submit a video demonstration for this part in BCD mode.

<p align="center">
  <img src="assets/figure1_keypad_hexboard.png" alt="Figure 1 - KeyPad connected to the HexBoard" width="600">
</p>

<p align="center"><strong>Figure 1 - KeyPad connected to the HexBoard</strong></p>

---

## Part B - Realize a 64-bit Circular Left Shifter (CLS) or Left Rotator

Circular shifters have many applications in the design of digital systems. In this lab, a circular left shifter will be used in the design and realization of a circuit for displaying crawling messages on the HexBoard. The CLS will be used in Part C to realize a circuit for displaying crawling messages on the HexBoard.

1. Realize a 64-bit CLS using the design instructions written below. Configure the CLS to shift data in blocks of 4 bits. Figure 2 shows the I/O diagram and functionality of the CLS.

### Circular Left Shifter — Design Instructions

Design a parameterized SystemVerilog module named `CircularLeftShifter` that stores several fixed-width data blocks and circularly shifts the blocks to the left.

1. Define two parameters:
   - `Blocks`: number of data blocks in the register. Default = `4`.
   - `Width`: number of bits in each block. Default = `4`.
   - The total size of the register is therefore `Blocks × Width` bits.
2. Create the following inputs and output:
   - `clock`: clock input.
   - `clear`: active-low asynchronous reset.
   - `load`: active-low parallel-load control.
   - `Din`: `Blocks × Width`-bit parallel data input.
   - `Dout`: `Blocks × Width`-bit registered output.
3. Implement the circuit using an `always_ff` block.
   - All normal register operations must occur on the **falling edge (`negedge`) of `clock`**.
   - `clear` must operate asynchronously and be activated by the **falling edge of `clear`**.
4. Reset behavior:
   - When `clear = 0`, immediately set every bit of `Dout` to `0`.
   - This reset should occur regardless of the clock.
5. Parallel-load behavior:
   - When `clear = 1` and `load = 0`, load the entire value of `Din` into `Dout`.
   - The load occurs on the falling edge of the clock.
6. Circular-shift behavior:
   - When `clear = 1` and `load = 1`, circularly shift `Dout` **left by one complete block** on every falling edge of the clock.
   - The most significant block must wrap around and become the least significant block.
   - All remaining blocks move one block position toward the most significant side.

For example, with:

```text
Blocks = 4
Width  = 4

Dout = AAAA_BBBB_CCCC_DDDD
```

after one circular left shift:

```text
Dout = BBBB_CCCC_DDDD_AAAA
```

Therefore, you should think of the register as:

```text
Before:
[ Block 3 ][ Block 2 ][ Block 1 ][ Block 0 ]

After:
[ Block 2 ][ Block 1 ][ Block 0 ][ Block 3 ]
```

Use **nonblocking assignments (`<=`)** for all assignments to `Dout`.

2. **Write a testbench for the CLS and simulate using Questa to verify that it works.**
3. What parameters would be used to configure the CLS to handle 128 bits in 8-bit blocks? **Do not simulate!**
4. Generate an instantiation template for the CLS.

<p align="center">
  <img src="assets/figure2_cls_io.png" alt="Figure 2 - Circular Left Shifter I/O Diagram" width="700">
</p>

<p align="center"><strong>Figure 2 - Circular Left Shifter I/O Diagram</strong></p>

---

## Part C - Displaying Crawling Messages on the HexBoard

Figure 3 shows the organization diagram of a circuit for displaying crawling messages.

1. Complete the design of `crawler` using your CLS from Part B of this lab and other modules from Lab 2.
2. The input to crawler will be a hardcoded parameter value (0x123456789ABCDEF0) in the top module. 
3. Test `crawler` on the DE10-Lite. Use Key 0 for Reset, Key 1 for Start/Stop, and Key 2 for Load.
4. Generate an instantiation template of `crawler` for use in Part D.
5. Upload a video demonstration link for this part.

<p align="center">
  <img src="assets/figure3_crawling_message.png" alt="Figure 3 - Crawling Message Display Organization" width="700">
</p>

<p align="center"><strong>Figure 3 - Crawling Message Display Organization</strong></p>

---

## Part D - Loading Messages Using the KeyPad

In Part C, the message to be displayed was included in the top module as a parameter. This makes changing the message inconvenient, and it is also not very elegant. In Part D, we will incorporate the KeyPad into the circuit to provide a mechanism for entering the message to be displayed. Name the new design `KeypadCrawler`.

1. Design `KeypadCrawler` by incorporating the KeyPad instantiation template into `crawler`. Make other changes to `crawler` as needed to realize `KeypadCrawler`.
2. Install `KeypadCrawler` on the DE10-Lite. Use Key 0 for Reset, Key 1 for Start/Stop, and Key 2 for Load.
3. Demonstrate that you can enter and display the following messages:

```text
0x0123456789ABCDEF
0xFEDCBA9876543210
0x13579BDFECA86420
```
4. Submit a video demonstration for this part.







