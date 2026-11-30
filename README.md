# FPGA Traffic Light Controller

I built and tested a two-way intersection traffic light controller on a Diligent Arty A7-100T FPGA. The controller uses red, blue, and green (blue replacing yellow) lights, with changeable durations for each color.

## How it works

Six-state Moore FSM which controls the intersection. Used a counter to generate one-second pulses from the 100 MHz on-board clock. Each light has default durations, and is represented by two RGB LEDs on the board. Included a heartbeat LED & reset button (BTN0) on the board as well.

## What I Used:

Vivado 2026.1; Windows 11 build 26200, Arty A7-100T, SystemVerilog

Made a step-by-step process to use to create this project, I did not bother committing step 1 or 2 since they were chores.

## State Table and Diagram

![statetable](docs/img/statetable.png)
![statediagram](docs/img/statediagram.png)

## Verification

- **Sim**: Ran behavioral SystemVerilog simulation testbench in Vivado and checked the states in the waveform. 
- **Programming**: Programmed Arty A7 and verified the light sequence visually as well as the reset button BTN0.
- **Implementing**: Met timings at 100 MHZ, 22 LUTs and 45 FFs. Worst slack was 5.950 ns and worst hold slack was 0.176 ns.

## Build

1. Make a Vivado RTL project with the device `xc7a100tcsg324-1`.
2. Add [`src/top.sv`](src/top.sv) and [`src/traffic_controller.sv`](src/traffic_controller.sv) as your design sources, ensure that top.sv is the top file.
3. Add [`constraints/arty.xdc`](constraints/arty.xdc) as the constraints file.
4. Simulate using [`sim/tb_traffic.sv`](sim/tb_traffic.sv) as a sim source, make it the top simulation and run it as a behavioral sim.
5. Synthesize, implement, build bitstream, then open the hardware manager and connect to the Arty using a micro usb to usb A and program it with the .bit file.

### Note
I left some unused constraints, so there are some expected warnings (14).
