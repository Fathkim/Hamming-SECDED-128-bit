# Laporan Tugas Individu: Hamming SECDED 128-bit

**Nama:** Muhammad Fathan Hakim  
**NIM:** ........................................  
**Kelas:** TK4806

## 1. Ringkasan Proyek

Tugas ini membahas perancangan rangkaian Hamming SECDED (Single Error Correction, Double Error Detection) dengan lebar data masukan 128 bit. Sistem dibuat menggunakan Verilog HDL dan terdiri dari encoder, decoder, serta modul integrasi `hamming_top`. Verifikasi fungsional dilakukan menggunakan ModelSim, sedangkan sintesis dan analisis timing dilakukan menggunakan Intel Quartus Prime Lite.

Delapan bit paritas Hamming ditambahkan pada 128 bit data, kemudian ditambahkan satu overall parity bit. Panjang codeword yang digunakan adalah 137 bit.

## 2. Verifikasi Fungsional RTL (ModelSim)

Pengujian decoder mencakup empat skenario:
1. Data normal.
2. Single-bit error pada bit data.
3. Error pada overall parity.
4. Deteksi double-bit error.

**Hasil:** 4 dari 4 skenario decoder memperoleh status PASS.

Pengujian gabungan encoder-decoder mencakup reset, data normal, koreksi single-bit error, dan deteksi double-bit error. Transcript ModelSim menunjukkan seluruh kelompok pengujian yang dijalankan berhasil (3 dari 3).

**Batas pengujian:** hasil tersebut berlaku untuk vektor uji pada testbench yang dijalankan, bukan pengujian menyeluruh terhadap setiap kemungkinan posisi error. Double-bit error dideteksi tetapi tidak dikoreksi, sesuai karakteristik SECDED.

## 3. Sintesis dan Static Timing Analysis FPGA (Intel Quartus Prime Lite)

Sintesis dilakukan dengan top-level entity `hamming_top` pada target MAX 10 `10M08DAF484C8G`.

| Parameter | Hasil | Keterangan |
|---|---:|---|
| Top-level entity | `hamming_top` | Entitas utama desain |
| Family / Device | MAX 10 / 10M08DAF484C8G | Target kompilasi Quartus |
| Total Logic Elements | 622 | Penggunaan sumber daya logika |
| Total Registers | 267 | Jumlah register / flip-flop |
| Compilation Errors | 0 | Tidak terdapat error kompilasi |
| Compilation Warnings | 861 | Peringatan yang dilaporkan Quartus |

### Static Timing Analysis

Pada Setup Summary untuk clock `clk`, diperoleh:

| Parameter | Hasil |
|---|---:|
| Setup Slack | -3191 ps (-3.191 ns) |
| Total Negative Slack (TNS) | -379.033 ns |

Slack dan TNS yang bernilai negatif menunjukkan bahwa desain belum memenuhi persyaratan timing berdasarkan constraint yang digunakan. Tidak ada nilai Fmax valid yang dicantumkan, sehingga laporan ini tidak mengklaim frekuensi maksimum operasi.

## 4. Kesimpulan

Rangkaian Hamming SECDED 128-bit telah dirancang dan diuji melalui ModelSim. Testbench decoder memperoleh 4/4 PASS dan pengujian gabungan encoder-decoder memperoleh 3/3 kelompok pengujian berhasil. Sintesis Quartus berhasil dengan 622 Logic Elements dan 267 registers pada target MAX 10 10M08DAF484C8G.

Meskipun kompilasi berhasil, hasil STA menunjukkan Setup Slack -3.191 ns dan TNS -379.033 ns, sehingga timing desain belum memenuhi constraint yang digunakan.

## 5. Batas Cakupan Repository

Dokumen ini mencatat tahap yang sudah dilakukan. Implementasi RTL-to-GDSII, DRC, dan LVS belum dilakukan. File source Verilog dan testbench asli yang digunakan pada pengujian perlu disalin dari project lokal sebelum repository dianggap lengkap.
