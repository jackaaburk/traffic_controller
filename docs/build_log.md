## Step 3: Create the Vivado project
- Date and time: 2026-11-25, 10:23 PM
- Goal: Create an empty RTL project for the Arty A7-100T inside the repo's vivado/ folder.
- What I did: Created the repo folders and ran git init. Created project traffic_controller in Vivado as an RTL project with no sources added, and selected the part xc7a100tcsg324-1.
- Settings or values used: Vivado 2026.1; Windows 11 build 26200; project path vivado/traffic_controller; "Create project subdirectory" checked.
- Result (pass / fail): Pass. The project opened with no errors.
- Evidence: docs/img/03-project-summary.png
- Problems and fixes: The project location first pointed at the repo root, which would have created a stray traffic_controller/traffic_controller folder. Changed it to the vivado folder. (Delete this line if you didn't hit it.)
- Git commit: Step 3: feat: created empty vivado project
- Next step: Step 4, write tick_gen.sv and its testbench.