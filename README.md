# Switch Debouncer in SystemVerilog

[Open the interactive lab](https://thinh-2149.github.io/systemverilog-switch-debouncer/)

The input raw_sample is a synchronous sample. Synchronize a physical button separately. Keep threshold stable within a run or reset before switching thresholds. Reset is synchronous active high. filtered updates after 2–8 consecutive differing samples.

## Reproduce

Run from this project directory. Fixtures contain 147 input and expected-output cases.

```sh
iverilog -g2012 -s test -o simulation rtl.sv test.sv
vvp simulation
yosys -p 'read_verilog -sv rtl.sv; synth -top circuit; check -assert; stat'
```

The testbench produces trace.vcd and trace.tsv. Run the simulator first, then run `node build.cjs` and open `dist/index.html` to view the lab with its recorded RTL samples. Opening `lab.html` directly enables the browser model for local use.
