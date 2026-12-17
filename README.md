# Hamming SECDED 128-bit

## Deskripsi
Project ini membahas perancangan sistem Hamming SECDED (Single Error Correction, Double Error Detection) dengan data masukan 128-bit menggunakan Verilog HDL.

## Arsitektur
- Data masukan: 128 bit
- Bit paritas Hamming: 8 bit
- Overall parity: 1 bit
- Panjang codeword: 137 bit
- Modul: encoder, decoder, dan integrasi `hamming_top`

## Verifikasi ModelSim
- Testbench decoder: 4 dari 4 skenario PASS.
- Testbench gabungan encoder-decoder: 3 dari 3 kelompok pengujian berhasil.
- Skenario: data normal, single-bit error, overall parity error, dan deteksi double-bit error.

## Sintesis dan STA Quartus Prime Lite
- Top-level: `hamming_top`
- Device: MAX 10 `10M08DAF484C8G`
- Logic Elements: 622
- Registers: 267
- Compilation errors: 0
- Compilation warnings: 861
- Setup Slack: -3.191 ns
- TNS: -379.033 ns

Hasil STA Quartus menunjukkan desain belum memenuhi timing constraint yang digunakan. Fmax tidak diklaim karena belum diperoleh nilai Fmax yang valid.

## Implementasi Fisik LibreLane
Run yang didokumentasikan: `RUN_2026-12-17_20-40-05`, dijalankan menggunakan LibreLane pada lingkungan WSL Ubuntu.
- GDSII: `final/gds/hamming_top.gds` (sekitar 3.8 MB)
- Hold worst slack (overall): 0.1146 ns; hold TNS 0; hold violations 0
- Setup worst slack (overall): -2.0609 ns; setup violations 379
- Max capacitance violations: 1
- Max slew violations: 241
- Magic DRC COUNT: 0
- Netgen LVS: circuits match uniquely

GDSII berhasil dibuat dan pemeriksaan DRC/LVS yang ditampilkan berhasil. Namun, STA post-PnR masih menunjukkan setup serta electrical violations. Paket konfigurasi mengonfirmasi PDK `sky130A`, library `sky130_fd_sc_hd`, clock port `clk`, dan periode clock 12,5 ns. PNR_SDC_FILE dan SIGNOFF_SDC_FILE tidak ditentukan sehingga flow menggunakan generic fallback SDC. Versi LibreLane tidak tercatat.

## Dokumentasi
- [Laporan project (Markdown)](reports/LAPORAN.md)
- [Hasil detail LibreLane](librelane/RESULTS.md)
- [Hasil sintesis dan simulasi](reports/IMPLEMENTATION_RESULTS.md)

## Struktur Repository
- `rtl/`: source RTL Verilog.
- `tb/`: testbench simulasi.
- `simulation/`: bukti hasil simulasi ModelSim.
- `quartus/screenshots/`: bukti hasil sintesis Quartus (belum dilengkapi).
- `librelane/`: catatan hasil RTL-to-GDSII.
- `reports/`: laporan project dan hasil implementasi.

## Tools
- Verilog HDL
- ModelSim
- Intel Quartus Prime Lite
- LibreLane (run pada lingkungan WSL Ubuntu rekan)

## Batasan
Angka dan status pada repository terbatas pada vektor uji serta run yang didokumentasikan. Konfigurasi LibreLane tersedia pada paket artefak yang diperiksa, tetapi source RTL dan berkas GDSII final belum tersedia di repository. Identitas source yang dipakai pada run belum dapat diverifikasi byte-per-byte. Perbandingan hasil Quartus dan LibreLane harus mempertimbangkan perbedaan flow serta target implementasinya.
