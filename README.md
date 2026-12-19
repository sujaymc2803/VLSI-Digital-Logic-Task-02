# SWYNEX VLSI Design Internship — Task 02

## Project
Small synthesizable combinational logic module using Verilog HDL.

## Files
- `design.v` — synthesizable RTL design.
- `testbench.v` — self-checking testbench that checks all 16 binary input combinations and generates `dump.vcd`.
- `practice-data.csv` — supplied synthetic practice vectors.
- `data-dictionary.csv` — supplied field definitions.
- `validation-results.csv` — three representative validation cases. Complete the observed result and pass/fail fields after running the simulation.

## Logic function
The supplied practice data specifies output 1 only when reset=0, enable=1, input_a=1 and input_b=1.

`output_y = (~reset) & enable & input_a & input_b`

## Run in EDA Playground
1. Select Verilog/SystemVerilog and Icarus Verilog.
2. Paste `design.v` into the Design pane.
3. Paste `testbench.v` into the Testbench pane.
4. Enable Open EPWave after run.
5. Click Run.
6. Confirm the console output and inspect the generated VCD waveform in EPWave.

Command-line alternative using Icarus Verilog:
```bash
iverilog -g2012 -o sim.out design.v testbench.v
vvp sim.out
```

## Assumptions and limitations
- Reset is active HIGH and forces the output LOW.
- The design is combinational; no clock or storage element is required by the supplied truth table.
- Inputs are treated as binary values (0 or 1).
- Unknown/high-impedance input behavior is not specified by the supplied practice data.
- No simulator result is claimed in this repository until the testbench is actually run and evidence is captured.
