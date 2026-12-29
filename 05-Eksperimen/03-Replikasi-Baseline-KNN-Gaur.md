---
title: Catatan Replikasi Baseline Model Gaur & Donnelly
tags:
  - eksperimen
  - baseline
  - knn
  - deam
  - gaur2023
  - audio-features
date: 2026-11-17
aliases:
  - Replikasi-Baseline-KNN
  - Baseline KNN Gaur
---
# 🧪 Replikasi Baseline Model Gaur & Donnelly (2023 / 2024)

Dokumen ini mendokumentasikan implementasi dan evaluasi model acuan (*baseline*) berbasis *Two-Stage KNN Playlist Generator* menurut **Shaurya Gaur & Patrick J. Donnelly (Honors Thesis Oregon State University, 2023 / Springer EvoMUSART 2024)**.

> **Pembaruan 29 Des 2026:** Kode `Eksperimen/src/models/baseline_gaur/` sudah diselaraskan ketat ke Gaur §6.2, §7.1–7.2, dan §8.2 (`unique_coords`, `gaur_vector`, `KBinsDiscretizer(20)`, `Euclidean`/`Manhattan`/`Cosine`/`Jaccard`/`Random`, serta `audio PCC`). Lihat log angka riil lengkap di [[11-Log-Replikasi-Murni-Gaur-DMDD]].

---

## 🏗️ Alur Kerja Baseline (2-Stage Pipeline)

```mermaid
flowchart TD
    S0["Lagu Awal S_0"] & SN["Lagu Target S_N"] --> Loop["Iterasi Pemilihan Lagu L = 1 .. N-2"]
    Loop --> WP["Hitung Waypoint Target Linier S_T<br/>S_T = S_L + (S_N - S_L)/(N - L)"]
    WP --> Stage1["Tahap 1: KNN Retrieval (KD-Tree)<br/>Ambil K = 7 Kandidat Terdekat di Ruang (V, A)"]
    Stage1 --> Filter["Filter Duplikasi & Lagu Tujuan S_N"]
    Filter --> Stage2["Tahap 2: Audio Distance Re-Ranking<br/>(PyTorch CUDA Cosine Distance pada 12-D PCA)"]
    Stage2 --> Select["Pilih Lagu dengan Jarak Akustik Terkecil"]
    Select --> Loop
    Loop --> Out["Playlist Lengkap N Lagu Terbentuk"]
```

---

## 📌 Rincian Tahapan & Formula Matematis

1. **Tahap 1 (Retrieval):**
   * Menggunakan model pohon spasial KD-Tree (`scipy`/`scikit-learn`) pada koordinat rata-rata $(\bar{V}, \bar{A})$ lagu DEAM.
   * Mengambil $K = 7$ kandidat terdekat di sekitar target waypoint emosi linier:
     $$S_T = S_L + \frac{S_N - S_L}{N - L}$$
2. **Tahap 2 (Audio Step-Vector Re-ranking & Selection):**
   * Sesuai Gaur §7.2 (Fig. 13), membandingkan vektor langkah kandidat $a(S_c) - a(S_L)$ terhadap vektor target langkah menuju tujuan $\frac{a(S_N) - a(S_L)}{N - L}$ pada ruang fitur audio (`PCA 12D` / asli).
   * Kesimpulan tesis Gaur §9.1: metrik **p-Norms (`Euclidean` / `Manhattan`)** paling kuat secara keseluruhan (`Cosine` menurunkan evenness); kode kini mendukung `euclidean` (default), `manhattan`, `cosine`, `jaccard` (Pers. 3 dengan shift non-negatif), dan `random` (baseline kandidat Stage 1).
3. **Metrik Kuantitatif:**
   * **Mood Smoothness:** $|\text{PCC}(V, A)|$; **Audio Smoothness:** rata-rata $|\text{PCC}|$ seluruh pasangan fitur audio (§8.2.1).
   * **Evenness:** variansi ukuran langkah $\text{RMSE}_k = \frac{\|S_{k+1} - S_k\|_2}{\sqrt{D}}$ (persamaan cetak PDF Gaur menulis $\sqrt{N}$, sedangkan teksnya menyebut jumlah fitur $D$).
4. **Partisi Dataset & Anti-Data Leakage:**
   * Stratified Split 70% Train (1.261), 15% Val (270), 15% Test (271) via `src/split_utils.py`.
   * Manifest tersimpan di `EXPERIMENT/Code/baseline_gaur/experiments/splits/`.
   * Preprocessor Yeo-Johnson & PCA di-fit hanya pada Train, lalu di-transform ke Val/Test.

---

## 🔗 Navigasi & File Terkait
- **Panduan Pra-Training & Pemrosesan DEAM:** [[04-Panduan-Pra-Training-DEAM-Baseline-Gaur|Panduan-Pra-Training-DEAM-Baseline-Gaur]]
- **Profil Detail Dataset DEAM:** [[01-Dataset-DEAM-dan-Eksplorasi|Dataset-DEAM]]
- **Checklist Todolist Eksekusi:** [[06-Task-Baseline-KNN-Gaur|Experiment-Baseline-KNN-Gaur-Todolist]]
- **Tutorial Eksekusi CUDA:** `EXPERIMENT/Code/baseline_gaur/TUTORIAL_RUN_CUDA.md`
- **Kode Sumber Baseline:** `EXPERIMENT/Code/baseline_gaur/`
