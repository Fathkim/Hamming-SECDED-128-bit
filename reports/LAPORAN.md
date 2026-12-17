# Laporan Tugas Individu: Perancangan Hamming SECDED 128-bit

**Nama:** Muhammad Fathan Hakim  
**NIM:** 101032400110  
**Kelas:** TK4806  
**GitHub:** https://github.com/Fathkim/Hamming-SECDED-128-bit

## 1. Ringkasan Proyek

Tugas ini membahas perancangan rangkaian Hamming SECDED (Single Error Correction, Double Error Detection) dengan lebar data masukan 128 bit. Sistem dibangun menggunakan Verilog HDL yang terdiri dari encoder, decoder, dan modul integrasi `hamming_top`. Verifikasi dilakukan menggunakan ModelSim, sintesis dan analisis timing FPGA menggunakan Intel Quartus Prime Lite, serta implementasi fisik RTL-to-GDSII dijalankan dengan LibreLane oleh rekan pada lingkungan WSL Ubuntu menggunakan salinan project yang diberikan.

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

Implementasi fisik dijalankan menggunakan LibreLane pada lingkungan WSL Ubuntu oleh rekan yang menerima salinan project. Bukti terminal menunjukkan run ID `RUN_2026-12-17_20-40-05` dan menghasilkan `./final/gds/hamming_top.gds` berukuran sekitar 3.8 MB.

| Aspek / Metrik | Hasil | Keterangan |
|---|---:|---|
| Hold Worst Slack (Overall) | 0.1146 ns | Positif |
| Hold TNS / Hold Violation Count | 0 / 0 | Tidak ada pelanggaran hold |
| Setup Worst Slack (Overall) | -2.0609 ns | Terdapat pelanggaran setup |
| Setup Violation Count (Overall) | 379 | Pelanggaran setup pada hasil keseluruhan |
| Max Capacitance Violations | 1 | Satu pelanggaran |
| Max Slew Violations | 241 | Pelanggaran slew |
| Magic DRC COUNT | 0 | Tidak ada pelanggaran DRC yang dilaporkan |
| Netgen LVS | Circuits match uniquely | Netlist dan layout dinyatakan ekuivalen |

GDSII berhasil dihasilkan dan hasil DRC/LVS yang ditampilkan berhasil. Namun, STA post-PnR belum bersih karena masih terdapat setup, max capacitance, dan max slew violations. Rincian versi LibreLane, PDK, serta konfigurasi lengkap run belum tercantum pada screenshot. Oleh karena itu, hasil dicatat sesuai output yang tersedia dan tidak diklaim sebagai run pada komputer penulis.

## 6. Kesimpulan

Rangkaian Hamming SECDED 128-bit telah dirancang dan diverifikasi melalui ModelSim. Sintesis Quartus berhasil pada target MAX 10 dengan 622 Logic Elements dan 267 registers, tetapi timing FPGA belum memenuhi constraint yang digunakan. Pada run LibreLane yang didokumentasikan, GDSII berhasil dibuat, Magic DRC menunjukkan COUNT 0, dan Netgen LVS menyatakan rangkaian ekuivalen. Meskipun demikian, STA post-PnR masih memperlihatkan setup serta electrical violations. Dengan demikian, physical implementation berhasil dijalankan, tetapi hasil timing dan electrical checks masih membutuhkan optimasi lanjutan.
