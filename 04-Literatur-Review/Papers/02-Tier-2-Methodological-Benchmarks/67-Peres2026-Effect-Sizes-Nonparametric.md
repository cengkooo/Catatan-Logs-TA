---
title: "Effect sizes for nonparametric tests"
author: "Fernanda Fiel Peres"
year: 2026
venue: "Biochemia Medica (Zagreb), 2026;36(1):010101"
citekey: "peres2026effect"
tier: "tier-2"
doc_type: "paper"
dataset: "Ilustrasi numerik glukosa puasa (tidak ada data empiris baru)"
metode: "Tinjauan rumus, ambang heuristik, contoh hitung, dan fungsi R ukuran efek 4 uji non-parametrik"
gap_utama: "Tidak ada perbandingan empiris eta-squared vs epsilon-squared ordinal; tiga salah ketik tabel editorial kecil"
highlight_status: "pass"
highlight_pdf: "referensi/highlighted/67_artikel_2026_Effect sizes for nonparametric tests_BONGKAR.pdf"
tags:
  - literatur
  - paper-review
  - statistik-nonparametrik
  - effect-size
  - wilcoxon
---

# Bedah Kritis: Effect sizes for nonparametric tests

- **Penulis:** Fernanda Fiel Peres (2026), peneliti independen, São Paulo, Brazil
- **Venue / Status:** *Biochemia Medica (Zagreb)*, 2026;36(1):010101 (peer-reviewed, open access CC BY 4.0, DOI `10.11613/BM.2026.010101`)
- **Citekey LaTeX:** `\cite{peres2026effect}`
- **PDF highlight:** [67_artikel_2026_Effect sizes for nonparametric tests_BONGKAR.pdf](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/referensi/highlighted/67_artikel_2026_Effect%20sizes%20for%20nonparametric%20tests_BONGKAR.pdf)
- **Ringkasan komentar:** [Ringkasan_67_Peres2026.pdf](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/referensi/highlighted/_ringkasan/Ringkasan_67_Peres2026.pdf)

## Step 0 sampai Step 8 (ringkas terverifikasi)
- **Masalah:** pelaporan *p-value* tunggal sangat peka terhadap ukuran sampel dan tidak menyampaikan besaran efek praktis. Contoh glukosa puasa (selisih `0,3 mmol/L`, `SD = 0,6 mmol/L`, Cohen's `d = 0,50`) berubah dari `p = 0,278` (`n = 10`/grup) menjadi `p = 0,014` (`n = 50`/grup).
- **Cakupan 4 Uji Non-Parametrik:**
  1. *Mann-Whitney U*: `r = z / sqrt(N)`, *Vargha & Delaney's A* (`VDA`), dan *rank-biserial* `rg` = *Cliff's delta* (ilustrasi `U = 35, n1 = n2 = 10` -> `z = -1,13; r = -0,25; VDA = 0,65; rg = 0,30`).
  2. *Wilcoxon Signed-Rank*: `r = z / sqrt(N)`, `PSdep` (dua opsi penanganan *ties*: keluarkan atau tambah `0,5 * t` di pembilang), dan *matched-pairs rank-biserial correlation* `rc` (ilustrasi `T = 21,0, N = 10` -> `z = -0,66; r = -0,209; rc = 0,236; PSdep = 60%`).
  3. *Kruskal-Wallis*: `eta^2_H` dan `epsilon^2_R` (ilustrasi `H = 8,4, N = 30, k = 3` -> `eta^2_H = 0,237; epsilon^2_R = 0,290`), serta `VDA` berpasangan.
  4. *Friedman*: *Kendall's W* (ilustrasi `chi^2_w = 6,5, N = 10, k = 3` -> `W = 0,325`).
- **Audit Forensik & Limitasi:** judul Tabel 3 (hal. 8) tertulis `mg/dL` padahal seluruh isi/teks memakai `mmol/L`; catatan kaki Tabel 3 salah ketik nilai terkecil `"2"` empat kali (seharusnya `0,1` tiga kali; `0,2` muncul empat kali); baris Friedman pada Tabel 2 (hal. 4) salah tempel teks `"with 0.5 indicating no difference"` (seharusnya `0` sesuai teks hal. 10). Tidak membahas interval kepercayaan ukuran efek maupun analisis simulasi.

## Step 9: Sintesis 3 kalimat
1. Artikel *Biochemia Medica* 2026 ini merangkum rumus, contoh hitung, ambang heuristik, dan fungsi R untuk ukuran efek empat uji non-parametrik (Mann-Whitney, Wilcoxon signed-rank, Kruskal-Wallis, dan Friedman).
2. Penulis menegaskan ketergantungan *p-value* pada ukuran sampel (`p = 0,278` di `n = 10` vs `p = 0,014` di `n = 50` untuk `d = 0,50` yang sama), mengingatkan bahwa label kecil/sedang/besar hanyalah heuristik, serta merekomendasikan G*Power dibanding aturan praktis `+15%` sampel.
3. Bagi Tugas Akhir, artikel ini menjadi acuan primer Bab 3.6.3 untuk melaporkan ukuran efek pendamping *Wilcoxon Signed-Rank Test* (`r`, `rc`, dan `PSdep` dengan penanganan *ties* transparan).

## Step 10: Research gap 3 lapis
1. **Klaim penulis:** belum ada perbandingan empiris langsung antara `eta^2_H` dan `epsilon^2_R`, dugaan tertukarnya rumus keduanya belum divalidasi formal, dan belum ada konsensus tunggal ambang interpretasi.
2. **Audit kritis:** terdapat tiga kesalahan editorial kecil pada Tabel 2 dan Tabel 3 serta ketiadaan pembahasan estimasi *confidence interval* bootstrap untuk ukuran efek non-parametrik.
3. **Lintas paper:** tepat dipasangkan dengan panduan korelasi Spearman (`elmawazini2026spearman`) dan simulasi CLT miring (`aziz2025sample`) sebagai paket pelaporan statistik non-parametrik Bab 3.6.3 TA.

## Radar red flags
- [x] Kesalahan cetak editorial pada Tabel 2 (Friedman `0,5`) dan Tabel 3 (`mg/dL` vs `mmol/L`, catatan kaki *ties*).
- [x] Tidak menyajikan simulasi atau metode *confidence interval* bagi ukuran efek.
