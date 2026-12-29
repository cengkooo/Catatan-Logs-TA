---
title: Bank Pertanyaan Dosen & Simulasi Sidang Sempro
tags:
  - bimbingan
  - sempro
  - ujian
aliases:
  - Bank-Pertanyaan-Dosen
  - Bank Pertanyaan Dosen Penguji
---
# ❓ Bank Pertanyaan Dosen & Simulasi Sempro

Kumpulan potensi pertanyaan dari dosen penguji beserta strategi argumentasi ilmiahnya.

---

### Q1: Kenapa tidak langsung pakai Deep Learning (e.g. RNN / Transformer / RL) saja untuk generate playlist?
* **Jawaban Kunci:** 
  Tujuan utama penelitian ini adalah menguji secara terkontrol **apakah penambahan sinyal trajectory dinamis pada lagu membawa pengaruh nyata terhadap smoothness playlist**. Menggunakan pipeline 2-tahap (KNN + filtering geometris berbasis trajectory alignment) memberikan interpretabilitas penuh yang memungkinkan kita membandingkan secara *fair* (*apple-to-apple*) dengan replikasi *state-of-the-art* Gaur & Donnelly (2023/2024), tanpa terdistorsi oleh bias *black-box* model generatif kompleks.

---

### Q2: Apa bukti bahwa lagu-lagu di dataset DEAM benar-benar memiliki dinamika mood internal yang signifikan?
* **Jawaban Kunci:** 
  Pada tahap EDA Sprint 1 ([[01-Dataset-DEAM-dan-Eksplorasi|Dataset-DEAM]]), kita menghitung magnitudo variansi dan arah vektor pergeseran titik awal ($t_0$) ke titik akhir ($t_{\text{end}}$) di ruang Valence-Arousal. Sebagian besar lagu menunjukkan perpindahan kuadran emosi atau pergeseran arousal yang signifikan (> threshold $\epsilon$), membuktikan bahwa informasi dinamis ini membawa sinyal riil, bukan sekadar noise.

---

### Q3: Bagaimana metrik "Smoothness" dan "Evenness" dihitung secara kuantitatif?
* **Jawaban Kunci:**
  Mengacu pada formulasi evaluasi Gaur & Donnelly:
  - **Smoothness:** Mengukur deviasi sudut dan jarak Euclidean pada titik batas transisi antara akhir lagu $i$ ($t_{\text{end}}$) dengan awal lagu $i+1$ ($t_0$).
  - **Evenness:** Mengukur konsistensi laju perubahan mood sepanjang kurva target (*target mood-arc*).
  Rincian formula ada di [[Bab-3-Metodologi]].

---

### Q4: Apakah daftar pustaka sudah memenuhi ketentuan kebaruan Pedoman TA IF ITERA (70% 3 tahun terakhir vs 50% 5 tahun terakhir)?
* **Jawaban Kunci (Agenda Konfirmasi Bimbingan #2, Rabu 6 Jan 2027):**
  Terdapat dua ketentuan berbeda di dalam Pedoman TA IF ITERA: **Subbab 8.7** menyebut minimal **70% dari 3 tahun terakhir dari tahun pengajuan TA**, sedangkan **Rubrik Tabel 5.9 (Bentuk 1)** menyebut minimal **50% dari 5 tahun terakhir** (dan Subbab 7.1.1 *menyarankan* 5 tahun terakhir).
  - Kondisi aktual `thesis.bbl` pasca `Padat-2B` + Opsi 2 (30 Des 2026): **64 referensi aktif** (`0` *orphan*, `0` *missing* BibTeX, **79,7% ber-DOI = 51/64**).
  - **Jendela 2022 sampai 2026 (5 thn, Tabel 5.9):** **`33 / 64 (51,6%)`** -> **LULUS** (buffer +2 sumber di atas 50%).
  - **Jendela 2024 sampai 2026 (3 thn dari 2026, Subbab 8.7):** **`22 / 64 (34,4%)`**. Karena terdapat **42 rujukan `< 2024`** yang diperlukan untuk fondasi teori, statistik (Wilcoxon, Cronbach, Spearman, Likert, PCA, Yeo-Johnson, Tukey, Cover & Hart, Kwak & Kim), dataset (DEAM, FMA, MSD, 1000 Songs), standar ITU-R, UU 27/2022, buku teks, dan 6 paper *library* Python, mengejar 70% secara harfiah menuntut **98 total sumber 2024 sampai 2026** (+76 sumber baru, total **140** referensi).
  - **Khusus subset SOTA MER/Playlist (`31` paper):** `2024-2026 = 19/31 (61,3%)` dan `2022-2026 = 27/31 (87,1%)`.
  - **Jika tahun pengajuan dihitung dari 2027:** `2023-2026 = 26/64 (40,6%)` dan `2025-2026 = 16/64 (25,0%)`.
  - *Pertanyaan ke Pak Hafiz:* apakah aturan **70% (3 tahun)** hanya dihitung atas literatur *state-of-the-art* (di luar fondasi/statistik/dataset/buku/regulasi/library), atau cukup mengacu **Tabel 5.9 (>= 50% dari 5 tahun terakhir)** dengan tahun acuan pengajuan **2026**?
