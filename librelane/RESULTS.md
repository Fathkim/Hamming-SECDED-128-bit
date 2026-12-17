# LibreLane Physical Implementation Results

## Run configuration
- Design: `hamming_top`
- Run ID: `RUN_2026-12-17_20-40-05`
- Environment: WSL Ubuntu
- PDK: `sky130A`
- Standard-cell library: `sky130_fd_sc_hd`
- Clock port: `clk`
- Clock period: 12.5 ns
- LibreLane version: not recorded in the supplied artifact package

## Generated layout
The terminal output lists `./final/gds/hamming_top.gds` with an approximate size of 3.8 MB. The GDSII binary itself is not included in the supplied archive.

## Post-PnR STA summary

| Metric | Overall result |
|---|---:|
| Hold worst slack | 0.1146 ns |
| Hold TNS | 0.0000 |
| Hold violation count | 0 |
| Setup worst slack | -2.0609 ns |
| Setup TNS | -192.071 ns |
| Setup violation count | 379 |
| Max capacitance violations | 1 |
| Max slew violations | 241 |

Negative setup slack and TNS indicate setup timing violations remain. The run also reports maximum capacitance and maximum slew violations.

## Physical verification
- Magic DRC: `COUNT: 0`
- Netgen LVS: `Cell pin lists are equivalent`
- Netgen LVS: `Device classes hamming_top and hamming_top are equivalent`
- Netgen final result: `Circuits match uniquely`

## SDC and interpretation limits
The supplied `warning.log` reports that `PNR_SDC_FILE` and `SIGNOFF_SDC_FILE` were not defined, so the flow used a generic fallback SDC for OpenROAD PnR steps. This is an important limitation when interpreting the timing values.

## Artifact package contents
The supplied package contains `config.json`, `resolved.json`, `metrics.json`, `metrics.csv`, and reports for summary, flow, warnings, Magic DRC, and Netgen LVS. It does not include the RTL source files or the final GDSII binary. Therefore, byte-for-byte identity between the run's RTL and the current repository source cannot be confirmed from this package alone.
