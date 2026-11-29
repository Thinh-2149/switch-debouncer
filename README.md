# Switch Debouncer in SystemVerilog

[Open the interactive lab](https://thinh-2149.github.io/systemverilog-switch-debouncer/)

The input raw_sample is a synchronous sample. Synchronize a physical button separately. Keep threshold stable within a run or reset before switching thresholds. Reset is synchronous active high. filtered updates after 2–8 consecutive differing samples.

## Block diagram

```mermaid
flowchart LR
  A["Raw sample"] --> B["Compare with filtered bit"]
  B --> C["Consecutive sample counter"]
  C --> D["Threshold check"]
  D --> E["Filtered register"]
```

## Signals

| Signal | Direction | Bits | Behavior |
| --- | --- | --- | --- |
| `clk` | In | 1 | Samples the input on each rising edge. |
| `reset` | In | 1 | Synchronous active-high reset. Clears the filtered bit and pending count. |
| `raw_sample` | In | 1 | Synchronized switch sample. |
| `threshold` | In | 4 | Number of consecutive differing samples needed. Hardware clamps this to 2 through 8. |
| `filtered` | Out | 1 | Debounced switch level. |
| `pending` | Out | 4 | Count of consecutive samples that differ from the current filtered level. |

## Try the lab

1. Run **Clean press** with the default threshold of 3. The output reaches `1` after three consecutive high samples.
2. Run **Bouncing release** after a press. The output reaches `0` after the final stable low samples.
3. Choose **Reset capture**, then **Bouncing press**. Inspect the two traces to see the input change before the filtered output does.

The controls run a browser model. Open **Inspect recorded RTL samples** to see selected rows captured by Icarus Verilog.

## Reproduce

Run from this project directory with Icarus Verilog, Yosys, and Node.js installed. The self-checking testbench uses 147 input and expected-output cases.

```sh
iverilog -g2012 -s test -o simulation rtl.sv test.sv
vvp simulation
yosys -p 'read_verilog -sv rtl.sv; synth -top circuit; check -assert; stat'
node build.cjs
```

Open `dist/index.html` to see the lab with recorded samples. For the standalone model, open `lab.html` directly. The `verification` artifact includes `trace.vcd`, `trace.tsv`, `vectors.hex`, and `synthesis.txt`. [View the verification run](https://github.com/Thinh-2149/systemverilog-switch-debouncer/actions/runs/46259007254).
