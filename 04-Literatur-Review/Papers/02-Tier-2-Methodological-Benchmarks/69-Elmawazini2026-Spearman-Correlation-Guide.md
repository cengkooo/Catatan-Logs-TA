---
title: "Conducting a Spearman Correlation in R: A Step-by-Step Guide"
author: "Noura Elmawazini, Clara Marty, Rui Hu, Maxime Gilbert"
year: 2026
venue: "The Quantitative Methods for Psychology, Vol. 22, No. 3, pp. 119-127"
citekey: "elmawazini2026spearman"
tier: "tier-2"
doc_type: "paper"
dataset: "Mock synthetic dataset (n = 80, set.seed(123))"
metode: "Tutorial korelasi peringkat Spearman 6 langkah dengan bootstrap 95% CI di R"
gap_utama: "Hanya data simulasi satu skenario tanpa kasus ties ekstrem; ditemukan anomali editorial dan ketidakkonsistenan CI"
highlight_status: "pass"
highlight_pdf: "referensi/highlighted/69_artikel_2026_Conducting a Spearman Correlation in R A Step-by-Step Guide_BONGKAR.pdf"
tags:
  - literatur
  - paper-review
  - statistik-nonparametrik
  - spearman
---

# Bedah Kritis: Conducting a Spearman Correlation in R: A Step-by-Step Guide

- **Penulis:** Elmawazini, Marty, Hu, & Gilbert (2026), University of Ottawa
- **Venue / Status:** *The Quantitative Methods for Psychology* (TQMP), Vol. 22, No. 3, hal. 119–127 (peer-reviewed, open access CC BY, DOI `10.20982/tqmp.22.3.p119`)
- **Citekey LaTeX:** `\cite{elmawazini2026spearman}`
- **PDF highlight:** [69_artikel_2026_Conducting a Spearman Correlation in R A Step-by-Step Guide_BONGKAR.pdf](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/referensi/highlighted/69_artikel_2026_Conducting%20a%20Spearman%20Correlation%20in%20R%20A%20Step-by-Step%20Guide_BONGKAR.pdf)
- **Ringkasan komentar:** [Ringkasan_69_Elmawazini2026.pdf](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/referensi/highlighted/_ringkasan/Ringkasan_69_Elmawazini2026.pdf)

## Step 0 sampai Step 8 (ringkas terverifikasi)
- **Tujuan & Masalah:** memberikan panduan langkah demi langkah uji korelasi peringkat Spearman untuk desain bivariat berpasangan saat asumsi normalitas Pearson dilanggar atau salah satu variabel berskala ordinal (Likert).
- **Alur Metodologi (6 langkah):** (1) impor data di RStudio, (2) pemeriksaan tipe variabel, (3) uji asumsi visual (histogram, Q-Q plot), *skewness*/*kurtosis* (95% CI), dan Shapiro-Wilk, (4) pemeriksaan monotonisitas memakai *scatterplot* dan kurva LOWESS, (5) pemeriksaan *ties* lewat tabel frekuensi dan nilai unik, serta (6) korelasi Spearman (`cor.test`) ditambah bootstrap persentil 95% CI (`R = 2.000`, `set.seed(123)`).
- **Hasil Kuantitatif (data simulasi `n = 80`):** variabel stres (Likert 1–5; sebaran `6, 14, 24, 20, 16`) menyimpang dari normal (`W = 0,91; p < 0,001`), sedangkan durasi tidur (80 nilai unik) tidak (`W = 0,99; p = 0,60`). Korelasi tercatat `rho = -0,73` (`p < 0,001`), dengan keluaran konsol `boot.ci` (Gambar 5, hal. 7) menampilkan `95% CI [-0,8356, -0,5982]`.
- **Audit Forensik & Limitasi:** *placeholder* editorial `"PutKeywordsHere"` lolos di hal. 1; batas bawah 95% CI ditulis `[-0,84, -0,60]` di bagian *Methods* (pembulatan 2 desimal dari `-0,8356`), tetapi menjadi `[-0,83, -0,60]` di bagian *Results* (hal. 6); kode lampiran hal. 9 terpotong (`y<-d`). Dataset murni simulasi satu skenario tanpa kasus *ties* ekstrem atau uji permutasi eksak.

## Step 9: Sintesis 3 kalimat
1. Tutorial TQMP 2026 ini menyajikan alur enam langkah uji korelasi peringkat Spearman di R mulai dari cek tipe data, normalitas, monotonisitas, *ties*, hingga interval kepercayaan bootstrap 95% pada data simulasi `n = 80` (`rho = -0,73; p < 0,001`).
2. Kontribusinya bersifat prosedural dengan memadukan uji Shapiro-Wilk, kurva LOWESS, dan boxplot prediktor ordinal tanpa kebaruan teoretis baru.
3. Bagi Tugas Akhir, artikel ini mendukung penyusunan protokol analisis hubungan monotonik di Bab 3.6.3 antara rating Likert pendengar dan metrik *smoothness*/*evenness* (direplikasi dalam Python `scipy.stats`).

## Step 10: Research gap 3 lapis
1. **Klaim penulis:** panduan dirancang bagi pemula pada desain bivariat berpasangan dan belum membahas koreksi *ties* lanjutan atau uji permutasi eksak.
2. **Audit kritis:** satu dataset simulasi `n = 80`, ketidakkonsistenan penulisan batas bawah CI (`-0,84` vs `-0,83` dari `-0,8356`), *placeholder* `"PutKeywordsHere"` di hal. 1, dan kode lampiran hal. 9 terpotong.
3. **Lintas paper:** perlu dipasangkan dengan panduan ukuran efek non-parametrik (`peres2026effect`) dan perancangan skala Likert (`ferrando2025likert`) agar pelaporan korelasi TA sahih secara penuh.

## Radar red flags
- [x] Satu dataset simulasi kecil (`n = 80`) tanpa uji data empiris nyata.
- [x] Ketidakkonsistenan pelaporan angka (CI `-0,84` vs `-0,83`) dan cacat editorial (`PutKeywordsHere`, kode lampiran terpotong).
