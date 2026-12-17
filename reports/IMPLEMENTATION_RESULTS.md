# Implementation Results

## ModelSim Functional Verification

### Decoder testbench
Four scenarios were run and reported PASS:
1. Normal data.
2. Single-bit error in a data position.
3. Overall parity bit error.
4. Double-bit error detection.

The double-bit case checks that the decoder asserts the double-error flag. SECDED detects but does not correct a two-bit error.

### Encoder-decoder integration testbench
The combined testbench reported:
- Reset: PASS
- Normal data: PASS
- Single-bit error correction: PASS
- Double-bit error detection: PASS

The transcript summarized 3 of 3 main test groups as successful. This represents the supplied test vectors only, not exhaustive testing of every error position.

## Intel Quartus Prime Lite

| Metric | Result |
|---|---:|
| Top-level entity | hamming_top |
| Device | MAX 10 10M08DAF484C8G |
| Logic Elements | 622 |
| Registers | 267 |
| Compilation errors | 0 |
| Compilation warnings | 861 |

## Static Timing Analysis

| Metric | Result |
|---|---:|
| Clock | clk |
| Setup Slack | -3191 ps (-3.191 ns) |
| Total Negative Slack (TNS) | -379.033 ns |

The negative setup slack and negative TNS indicate that timing requirements were not met for the constraints used in this Quartus run. No valid Fmax result was captured, so this repository does not claim a maximum operating frequency.

## Scope and Limitations

- Quartus synthesis used the MAX 10 device listed above.
- The original RTL and testbench files should be placed in rtl/ and tb/ from the exact local files used for simulation.
- RTL-to-GDSII, DRC, and LVS are not included because those stages have not yet been completed.
