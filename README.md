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
- Skenario meliputi data normal, single-bit error, overall parity error, dan deteksi double-bit error.

## Sintesis dan STA Quartus
- Top-level: `hamming_top`
- Device target pada project: MAX 10 `10M08DAF484C8G`
- Logic Elements: 622
- Registers: 267
- Compilation errors: 0
- Compilation warnings: 861
- Setup Slack: -3.191 ns
- TNS: -379.033 ns

Hasil STA menunjukkan desain belum memenuhi timing constraint yang digunakan. Nilai Fmax tidak diklaim karena belum diperoleh pengukuran Fmax yang valid.

## Bukti yang tersedia
- [Screenshot kode top-level hamming_top](rtl/hamming_top_reference.jpg)
- [Laporan hasil implementasi](reports/IMPLEMENTATION_RESULTS.md)
- [Laporan project (Markdown)](reports/LAPORAN.md)

## Struktur Repository
- `rtl/`: source RTL Verilog (source asli perlu disalin ke sini).
- `tb/`: testbench simulasi (file asli perlu disalin ke sini).
- `reports/`: laporan dan hasil implementasi.
- `simulation/`: bukti hasil simulasi yang akan dilengkapi.
- `quartus/screenshots/`: bukti hasil Quartus yang akan dilengkapi.

## Tools
- Verilog HDL
- ModelSim
- Intel Quartus Prime Lite

## Status dan Batasan
Dokumentasi hasil simulasi dan sintesis yang tersedia telah dicatat. Source RTL dan testbench asli belum diunggah karena perlu diambil dari file project lokal yang benar-benar digunakan saat pengujian. Tahap RTL-to-GDSII, DRC, dan LVS belum dilakukan.
