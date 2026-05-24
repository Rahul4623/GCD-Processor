# GCD-Processor

## What This Project Does
This project implements a GCD (Greatest Common Divisor) Processor on the Basys3 FPGA board using the iterative subtraction algorithm. You set two 4-bit numbers using the DIP switches, assert the go signal, and the board computes the GCD and displays the result on the onboard LEDs.
Example: Set x = 12 (SW3-SW0) and y = 15 (SW7-SW4), flip go switch, and the LEDs light up showing 3 (0011) which is GCD(12,15).
## Hardware Used
Digilent Basys3 FPGA board-Runs the GCD processor design
USB cable-Connect Basys3 to laptop for programming
Laptop with Vivado-Synthesize, implement and flash the bitstream

## How It Works
The GCD is computed using the subtraction-based Euclidean algorithm:

If x > y, replace x with x - y
If y > x, replace y with y - x
Repeat until x == y, that value is the GCD

The hardware is split into a datapath and a controller (FSM).
DIP Switches
  SW3-SW0  --> x_i (4-bit input)
  SW7-SW4  --> y_i (4-bit input)
  SW8      --> go_i (start signal)
  SW9      --> rst (reset)

Basys3 Board
  |
  FSM (controller) -- drives xsel, ysel, xld, yld, enable
  |
  MUX --> Register --> Comparator
                   --> Subtractor
  |
LEDs (out[3:0]) -- GCD result displayed in binary

## Module Breakdown
top.v connects all modules together. The datapath has two paths for x and y, each with a mux, register, and shared comparator and subtractor.

fsm.v is the controller with 7 states: init, s0, s1, s2, s3, s4, s5. It waits for go, loads the inputs, checks the comparator output, subtracts accordingly, and asserts enable when x == y (GCD found).

comparator.v compares x and y and outputs a 2-bit result: 10 if x > y, 01 if x < y, 11 if x == y.

subtractor.v takes the comparator command and outputs x-y or y-x depending on which is larger.

mux2x1.v selects between the original input and the subtractor output to feed into the register each clock cycle.

register.v is a simple clocked register with load and reset. Stores the current values of x and y during computation.

GCD_TB.v is the testbench. It tests three cases: GCD(15,12)=3, GCD(7,5)=1, GCD(4,8)=4.


## Step 1 - Simulate with Testbench

Open Vivado, create a new project and add all design files and GCD_TB.v.
Set GCD_TB as the top module for simulation.
Run Behavioral Simulation.
Verify the waveform shows correct GCD results for all three test cases.

## Step 2 - Flash to Basys3

Set top.v as the top module.
Add basys3.xdc as the constraint file.
Run Synthesis -> Implementation -> Generate Bitstream.
Connect Basys3 via USB, open Hardware Manager -> Program Device.

## Step 3 - Run on Hardware

Flip SW9 (rst) ON then OFF to reset.
Set SW3-SW0 to the 4-bit binary value of x.
Set SW7-SW4 to the 4-bit binary value of y.
Flip SW8 (go_i) ON to start computation.
After a few clock cycles the GCD appears on LED3-LED0 in binary.

## Reset
Flip SW9 ON to reset all registers and FSM back to idle state. Flip OFF before starting a new computation.

## Testbench simulation
<img width="2559" height="1599" alt="image" src="https://github.com/user-attachments/assets/3358103e-c527-408b-8a78-8c5f611b0fb2" />



