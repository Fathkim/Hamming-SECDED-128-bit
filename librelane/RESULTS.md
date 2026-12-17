# LibreLane Physical Implementation Results

## Run information
- Design: `hamming_top`
- Run ID: `RUN_2026-12-17_20-40-05`
- Environment shown in terminal: WSL Ubuntu
- Execution: run performed by a colleague using a copy of the project supplied by the author
- GDSII output shown: `./final/gds/hamming_top.gds` (approximately 3.8 MB)

## Post-PnR STA summary

| Metric | Overall result |
|---|---:|
| Hold worst slack | 0.1146 ns |
| Hold TNS | 0.0000 |
| Hold violation count | 0 |
| Setup worst slack | -2.0609 ns |
| Setup violation count | 379 |
| Max capacitance violations | 1 |
| Max slew violations | 241 |

The negative setup slack indicates setup timing violations remain. The terminal output also reports electrical violations for maximum capacitance and maximum slew.

## Physical verification
- Magic DRC: `COUNT: 0`
- Netgen LVS: `Cell pin lists are equivalent`
- Netgen LVS: `Device classes hamming_top and hamming_top are equivalent`
- Netgen final result: `Circuits match uniquely`

## Interpretation and limitations
The run produced a GDSII file and the displayed Magic DRC and Netgen LVS checks completed successfully. However, the post-PnR timing/electrical summary is not clean because setup, maximum capacitance, and maximum slew violations remain.

The terminal screenshot does not provide the full run configuration, tool version, PDK version, or raw metrics files. Those details must be captured before claiming the run is fully reproducible. The result is documented as a colleague-executed run on the supplied project copy, not as a run performed on the author's own computer.

The GDSII and raw metrics files have not yet been added to this repository.
