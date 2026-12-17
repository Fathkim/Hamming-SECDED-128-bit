# Laporan Tugas Individu: Perancangan Hamming SECDED 128-bit

**Nama:** Muhammad Fathan Hakim  
**NIM:** 101032400110  
**Kelas:** TK4806  
**GitHub:** https://github.com/Fathkim/Hamming-SECDED-128-bit

## 1. Ringkasan Proyek

Tugas ini membahas perancangan rangkaian Hamming SECDED (Single Error Correction, Double Error Detection) dengan lebar data masukan 128 bit. Sistem dibangun menggunakan Verilog HDL yang terdiri dari encoder, decoder, dan modul integrasi `hamming_top`. Verifikasi dilakukan menggunakan ModelSim, sintesis dan analisis timing FPGA menggunakan Intel Quartus Prime Lite, serta implementasi fisik RTL-to-GDSII menggunakan LibreLane pada lingkungan WSL Ubuntu.

Delapan bit paritas Hamming dan satu overall parity ditambahkan sehingga panjang codeword adalah 137 bit.

## 2. Verifikasi Fungsional RTL (ModelSim)

Testbench decoder mencakup data normal, single-bit error pada data, error overall parity, dan deteksi double-bit error. Keempat skenario memperoleh PASS. Testbench gabungan encoder-decoder melaporkan tiga kelompok pengujian berhasil: reset, data normal, single-bit error berhasil dikoreksi, serta double-bit error berhasil dideteksi.

Hasil berlaku untuk vektor uji yang dijalankan dan bukan pengujian menyeluruh atas seluruh kemungkinan pola error.

## 3. Integrasi Modul RTL

Modul `hamming_top` menghubungkan encoder dan decoder. Encoder menerima `data_in[127:0]` dan menghasilkan `codeword[136:0]`, yang kemudian diteruskan ke decoder. Kedua modul menggunakan sinyal `clk` dan `rst_n` yang sama. Keluaran sistem meliputi `data_out[127:0]`, `single_error`, dan `double_error`.

## 4. Sintesis dan Static Timing Analysis FPGA (Intel Quartus Prime Lite)

| Parameter | Hasil |
|---|---:|
| Top-Level Entity | `hamming_top` |
| Family / Device | MAX 10 / 10M08DAF484C8G |
| Total Logic Elements | 622 / 8,064 (8%) |
| Total Registers | 267 |
| Compilation Errors | 0 |
| Compilation Warnings | 861 |
| Clock | `clk` |
| Setup Slack | -3191 ps (-3.191 ns) |
| TNS | -379.033 ns |

Proses full compilation berhasil. Namun, nilai setup slack dan TNS negatif menunjukkan bahwa desain belum memenuhi persyaratan timing berdasarkan constraint Quartus yang digunakan. Nilai Fmax tidak dicantumkan karena belum diperoleh nilai Fmax valid.

## 5. Implementasi Fisik RTL-to-GDSII (LibreLane)

Implementasi fisik modul `hamming_top` dijalankan menggunakan LibreLane pada lingkungan WSL Ubuntu. Run yang didokumentasikan memiliki ID `RUN_2026-12-17_20-40-05` dan output terminal menunjukkan file `./final/gds/hamming_top.gds` berukuran sekitar 3.8 MB.

| Aspek / Metrik | Hasil | Keterangan |
|---|---:|---|
| PDK | `sky130A` | Dikonfirmasi dari config dan resolved configuration |
| Standard-cell library | `sky130_fd_sc_hd` | Library yang digunakan |
| Clock port / period | `clk` / 12.5 ns | Parameter konfigurasi |
| Hold Worst Slack (Overall) | 0.1146 ns | Positif |
| Hold TNS / Hold violations | 0 / 0 | Tidak ada pelanggaran hold |
| Setup Worst Slack (Overall) | -2.0609 ns | Masih ada pelanggaran setup |
| Setup TNS (Overall) | -192.071 ns | Akumulasi slack negatif |
| Setup violations | 379 | Pelanggaran setup pada hasil keseluruhan |
| Max capacitance violations | 1 | Satu pelanggaran |
| Max slew violations | 241 | Pelanggaran slew |
| Magic DRC COUNT | 0 | Tidak ada pelanggaran DRC yang dilaporkan |
| Netgen LVS | Circuits match uniquely | Netlist dan layout dinyatakan ekuivalen |

Hasil menunjukkan GDSII berhasil dibuat serta pemeriksaan Magic DRC dan Netgen LVS yang ditampilkan berhasil. Namun, STA post-PnR belum bersih karena masih terdapat setup, max capacitance, dan max slew violations.

**Catatan konfigurasi:** `config.json` menetapkan PDK `sky130A`, library `sky130_fd_sc_hd`, clock port `clk`, dan `CLOCK_PERIOD = 12.5`. `PNR_SDC_FILE` dan `SIGNOFF_SDC_FILE` tidak ditentukan sehingga flow memakai generic fallback SDC. Versi LibreLane tidak tercatat di dalam paket artefak.

Paket artefak berisi `config.json`, `resolved.json`, `metrics.json`, `metrics.csv`, serta laporan summary, flow, warning, Magic DRC, dan Netgen LVS. Paket tidak menyertakan source RTL maupun binary GDSII final. Karena itu, identitas source yang digunakan pada run belum dapat diverifikasi byte-per-byte terhadap file di repository.

## 6. Kesimpulan

Rangkaian Hamming SECDED 128-bit telah dirancang dan diverifikasi melalui ModelSim. Sintesis Quartus berhasil pada target MAX 10 dengan 622 Logic Elements dan 267 registers, tetapi timing FPGA belum memenuhi constraint yang digunakan.

Pada run LibreLane `RUN_2026-12-17_20-40-05`, GDSII berhasil dihasilkan, Magic DRC menunjukkan COUNT 0, dan Netgen LVS menyatakan rangkaian ekuivalen. Meskipun demikian, STA post-PnR masih memperlihatkan setup serta electrical violations. Dengan demikian, physical implementation berhasil dijalankan, tetapi hasil timing dan electrical checks masih membutuhkan optimasi lanjutan.
