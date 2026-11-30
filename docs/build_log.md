## Step 3: Create the Vivado project
- Date and time: 2026-11-25, 10:23 PM
- Goal: Create an empty RTL project for the Arty A7-100T inside the repo's vivado/ folder.
- What I did: Created the repo folders and ran git init. Created project traffic_controller in Vivado as an RTL project with no sources added, and selected the part xc7a100tcsg324-1.
- Settings or values used: Vivado 2026.1; Windows 11 build 26200; project path vivado/traffic_controller
- Result (pass / fail): pass
- Git commit: feat: created empty vivado project
- Next step: Step 4, write tick_gen.sv and its testbench.

## Step 4: Write top level verilog, tick gen, and traffic controller
- Date and time: 2026-11-26, 10:01 PM
- Goal: Write verilog code for traffic controller
- What I did: Made traffic_controller.v file with a tick generator for a second, and a traffic_controller module that controls Arty lamps at a specified rate for a north-south light and east-west light.
- Settings or values used: Vivado 2026.1; Windows 11 build 26200; project path vivado/traffic_controller
- Result (pass / fail): pass
- Evidence: img/![step4evidence](./img/step4evidence.png) reports/![statediagram](img/statediagram.png) ![statetable](img/statetable.png)

- Git commit: feat: wrote top level and traffic controller code
- Next step: Step 5, constraints

## Step 5: Copy constraints from Arty A7 documentation repo
- Date and time: 2026-11-30, 1:16 AM
- Goal: Copy needed constraint lines from documentation repo
- What I did: Copied 4 button lines (only BTN0 used as reset), 2 rgb lights and led lights for heart beat.
- Settings or values used: Vivado 2026.1; Windows 11 build 26200; project path vivado/traffic_controller
- Result (pass / fail): pass
- Evidence: img/![step5evidence](./img/step5evidence.png)

- Git commit: chore: added evidence for step 5 and made write up for it
- Next step: Step 6, test bench

## Step 6: Run testbench and view sim results
- Date and time: 2026-11-30, 1:59 AM
- Goal: Run simulation before programming Arty and make sure it runs as intended
- What I did: Ran simulation after fixing hierarchy (forgot to make it the top level sim) and checked the behavioral simulation, in which all states looked correct.
- Settings or values used: Vivado 2026.1; Windows 11 build 26200; project path vivado/traffic_controller
- Result (pass / fail): pass
- Evidence: img/![step6evidence](./img/step6evidence.png)

- Git commit: feat: ran testbench and checked behavioral simulation results
- Next step: Step 7, synthesize, implement, build bitstream

## Step 7: Synthesize, Implement, Build Bitstream
- Date and time: 2026-11-30, 1:54 PM
- Goal: Synthesize, implement, and build the bitstream for design, review timing analysis.
- What I did: Synthesized, implemented, and built bitstream without programming device. Reviewed timing analysis as well as LUTs and FFs.
- Settings or values used: Vivado 2026.1; Windows 11 build 26200; project path vivado/traffic_controller
- Result (pass / fail): pass
  - Setup: WNS 5.950 ns, TNS 0.000 ns, 0 failing endpoints of 99.
  - Hold: WHS 0.176 ns, THS 0.000 ns, 0 failing endpoints of 99.
  - Pulse width: WPWS 4.500 ns, TPWS 0.000 ns, 0 failing endpoints of 46.
  - Utilization: 22 LUTs, 45 flip-flops.
  - Warnings: 14 warnings, 0 critical warnings. Expected: 14, unused buttons defined in constraints.
- Evidence: img/![step7evidence1](./img/step7evidence1.png) img/![step7evidence2](./img/strep7evidence2.png)

- Git commit: feat: synth, implement, bitstream, data analysis
- Next step: Step 8, program device



## Step 8: Program Device
- Date and time: 2026-11-30, 2:58 PM
- Goal: Check real world activity and validity of design on Arty A7
- What I did: Auto-connected to the Arty A7-100T and programmed it with bitstream (CB860100B47D902B83C2A71F21F07456FD6353683793E14376A7960C1260663D, SHA-256).
- Settings or values used: Vivado 2026.1; Windows 11 build 26200; project path vivado/traffic_controller, micro usb to usb A
- Result (pass / fail): pass, worked correctly with reset button and changing NS/EW lights.
- Evidence: img/![step8evidence](./img/step8evidence.png)

- Git commit: test: programmed Arty with bitstream