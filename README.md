# Vending Machine FSM

## Overview

This project implements a vending machine controller using Verilog. The design uses a finite state machine to track the amount of money inserted and dispense a product once the total reaches 25 cents.

The accepted coins are:

- Nickel = 5 cents
- Dime = 10 cents
- Quarter = 25 cents

The design was verified using a Verilog testbench and EPWave waveform simulation.

## State Encoding

| State | Amount | Binary |
|---|---:|---|
| S0 | 0 cents | 000 |
| S5 | 5 cents | 001 |
| S10 | 10 cents | 010 |
| S15 | 15 cents | 011 |
| S20 | 20 cents | 100 |

## Behavior

| Input Sequence | Result |
|---|---|
| Quarter | Dispense |
| Nickel + Dime + Dime | Dispense |
| Dime + Dime + Nickel | Dispense |
| Nickel x5 | Dispense |
| Quarter + Dime | Dispense + Change |
| Dime + Quarter | Dispense + Change |

## Simulation Result

![Waveform](images/waveform.png)

## Files

- `src/vending_machine.v` - Vending machine FSM design
- `tb/vending_machine_tb.v` - Testbench for simulation
- `images/waveform.png` - EPWave simulation waveform

## What I Learned

- FSM design using Verilog
- State encoding based on stored value
- Handling multiple inputs
- Generating output pulses for dispense and change
- Verilog testbench development
- Waveform-based verification