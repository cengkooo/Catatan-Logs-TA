---
title: "11 Log Replikasi Murni Baseline Gaur (2023) pada DMDD & MSD Subset"
tags:
  - eksperimen
  - baseline
  - gaur2023
  - dmdd
  - deezer
  - msd
  - code-walkthrough
date: 2026-12-29
status: "VERIFIED_LOCAL"
---

# 11. Log Replikasi Murni Baseline Shaurya Gaur (2023) pada DMDD & MSD Subset

> **Tujuan:** Merekam replikasi standalone **algoritma Shaurya Gaur (2023)** (*"Mood-Dynamic Playlist: Interpolating a Path of Emotions Using a KNN Algorithm"*, Oregon State University) pada dataset aslinya **DMDD (Deezer 2018)** ditambah irisan **Million Song Dataset Subset (`224` lagu × `78` fitur)**, terpisah dari eksperimen perbandingan DEAM vs metode usulan.
> **Notebook khusus:** `Eksperimen/src/notebooks/gaur_dmdd_replication.ipynb` (`9` sel idempotent, mengambil `deezer.zip` dari Google Drive mount dengan fallback raw GitHub).
> **Log perubahan kode:** `Eksperimen/CHANGELOG.md` (`[0.3.0]` dan `[0.4.0]`).

---

## 1. Perbaikan Paritas Algoritma yang Diterapkan (29 Des 2026)

1. **Stage 1 (`stage1_knn.py`):** default `mode="unique_coords"` sesuai Gaur §7.1–7.2 (memilih `K` titik koordinat V-A unik, mengecualikan `visited_coords` dan seluruh titik koordinat tujuan, lalu mengembalikan semua `track_id` pada `K` titik tersebut).
2. **Stage 2 (`stage2_selector.py`):** default `stage2_mode="gaur_vector"` sesuai Gaur §7.2 Fig. 13 (`cand_audio - ref_audio` dibandingkan terhadap `(dest_audio - ref_audio) / remaining_steps`), menambahkan metrik `jaccard` (Weighted Jaccard Pers. 3 dengan pergeseran non-negatif untuk rentang `[-1, 1]`) dan `random` (baseline acak kandidat Stage 1 §9.1), serta memperbaiki default metrik ke **`euclidean`** (menghapus label keliru `Cosine -> Baseline Winner`).
3. **Preprocessing (`preprocessing.py`):** menambahkan `outlier_mode="kbins"` (`KBinsDiscretizer(20)` khusus fitur `> 5.5× IQR` dari median sesuai §6.2, disimpan per kolom agar bebas data leakage) dan flag `--pca-order after|before`, dengan V-A dibiarkan linear di `[-1, 1]` tanpa transformasi (selaras Fig. 8 & §9.4).
4. **Metrik (`metrics.py`):** menambahkan `calculate_audio_smoothness_pcc()` (rata-rata `|PCC|` seluruh pasangan unik fitur audio §8.2.1) dan mencatat typo notasi Pers. (7) tesis Gaur (`sqrt(N)` vs maksud teks `sqrt(D)`).
5. **Evaluasi (`run_quadrant_batch.py`, `run_trivial_baselines.py`):** menambahkan `12` rute dua arah (Tabel 18), preset `--preset gaur-full`, `random_stage1_neighbor`, dan uji Wilcoxon seluruh pasangan metrik.
6. **Dataset Loader (`dmdd_loader.py`, `msd_extractor.py`, `analyze_dmdd.py`):** membaca `deezer.zip` (`18.644` baris) serta mengekstrak `78` fitur MSD (8 global + 10 loudness segmen + 60 timbre 12 MFCC segmen) dari `millionsongsubset.zip` (sebenarnya arsip `.tar.gz`, `h5py 3.16.0`).

---

## 2. Verifikasi Distribusi DMDD vs Tabel 2 & Tabel 3 Tesis Gaur (2023)

Sumber: `Eksperimen/results/tables/dmdd_distribution_stats.json` (dari `dataset/deezer.zip`).

| Statistik | Tesis Gaur (2023) | Hasil Replikasi Kita | Status |
| :--- | :---: | :---: | :---: |
| Total lagu | `18.644` | **`18.644`** | Cocok persis |
| Titik V-A unik | `2.720` | **`2.720`** | Cocok persis |
| All Songs Valence (mean / std / min / med / max) | `-0.067258 / 1.057872 / -2.148097 / 0.032224 / 1.546714` | **`-0.067258 / 1.057872 / -2.148097 / 0.032224 / 1.546714`** | Cocok 6 desimal |
| All Songs Arousal (mean / std / min / med / max) | `0.195720 / 0.960662 / -2.333604 / 0.040198 / 2.755091` | **`0.195720 / 0.960662 / -2.333604 / 0.040198 / 2.755091`** | Cocok 6 desimal |
| Frekuensi lagu/titik (mean / std / min / med / max) | `6.854412 / 59.394308 / 1 / 1 / 1.732` | **`6.854412 / 59.394308 / 1 / 1 / 1.732`** | Cocok 6 desimal |
| Kuadran Lagu (`Q1 / Q2 / Q3 / Q4`) | `6001 / 3638 / 5444 / 3561` | **`6001 / 3638 / 5444 / 3561`** | Cocok persis |
| Kuadran Titik Unik (`Q1 / Q2 / Q3 / Q4`) | `502 / 832 / 1047 / 339` | **`502 / 832 / 1047 / 339`** | Cocok persis |

---

## 3. Hasil Run Lokal (29 Des 2026, `redmibook-cpu`, W&B `offline` + Artifacts)

### A. DMDD Mood-Only (`12` rute × `K=[3,7,11,15,19]` × `N=[5,12,19]` × `5` trial = **`4.500` playlist**)
Berkas: `Eksperimen/results/tables/batch_quadrant_experiments_dmdd.csv`

| Metrik Stage 2 | Mood PCC Mean | Mood PCC Std | Mood PCC Median | Evenness V-A Var Mean |
| :--- | :---: | :---: | :---: | :---: |
| **`euclidean`** | `0.959330` | `0.129667` | `0.994810` | **`0.000121`** |
| **`manhattan`** | `0.955119` | `0.138006` | `0.995031` | `0.000126` |
| **`jaccard`** | `0.942946` | `0.166420` | `0.994699` | `0.000186` |
| **`cosine`** | `0.961285` | `0.128072` | `0.998317` | **`0.000832`** |
| **`random`** | `0.891755` | `0.204168` | `0.980047` | `0.000580` |
| *Pembanding tesis Gaur Tabel 15 baris `Deezer` (`17.751` lagu, `K=7`, `120k`)* | *`0.933566`* | *`0.159031`* | *`0.990886`* | *`0.000311`* |

**Temuan utama:** `Cosine` hanya unggul tipis pada mean PCC (`0.9613` vs `0.9593`), tetapi menghasilkan variansi langkah (**ketidakrataan**) hampir **7× lebih buruk** daripada `Euclidean` (`0.000832` vs `0.000121`). Ini selaras langsung dengan temuan Gaur §9.1 Fig. 17 bahwa p-Norms (`Euclidean` / `Manhattan`) adalah metrik terkuat.

### B. Trivial Baselines pada DMDD Mood-Only (`360` playlist)
Berkas: `Eksperimen/results/tables/trivial_baselines_comparison_dmdd.csv`

| Metode | Mood PCC Mean | Mood PCC Median | Evenness V-A Var Mean |
| :--- | :---: | :---: | :---: |
| `stage1_only` | `0.962787` | `0.995052` | `0.000111` |
| `random_stage1_neighbor` (baseline §9.1 Gaur) | `0.923153` | `0.988066` | `0.000424` |
| `valence_sorted` | `0.454981` | `0.440329` | `0.024029` |
| `random_walk` | `0.352018` | `0.287342` | `0.127138` |

### C. Irisan `DMDD ∩ Million Song Subset` (`224` lagu × `78` fitur, `kbins`, `pca_order=after`, **`1.800` playlist**)
- Ekstraksi CSV: `Eksperimen/src/data/processed/dmdd_msd_subset_78features.csv` (shape `(224, 79)`, SHA-256 `280a8414e6e0b82ca381649144f9f8a250cef6c4d1909ead97ad0d3e5f887db6`).
- Hasil: `Eksperimen/results/tables/batch_quadrant_experiments_dmdd_msd224.csv`.

| Metrik Stage 2 | Mood PCC Mean | Audio PCC Mean | Evenness V-A Var Mean | Evenness Audio Var Mean |
| :--- | :---: | :---: | :---: | :---: |
| **`euclidean`** | `0.664590` | **`0.353303`** | `0.006515` | **`0.006825`** |
| **`manhattan`** | `0.663765` | `0.350254` | `0.006707` | `0.007327` |
| **`cosine`** | `0.663601` | `0.346215` | `0.006554` | **`0.012844`** |
| **`random`** | `0.672509` | `0.334166` | `0.006382` | `0.011154` |
| **`jaccard`** | `0.661043` | **`0.328128`** | `0.006945` | `0.010499` |

**Temuan penting:**
1. Seluruh uji **Wilcoxon signed-rank** pada **Mood Smoothness PCC** antar 5 metrik Stage 2 bernilai **`p > 0.22`** (`N_Pairs = 360`, tidak ada yang signifikan secara statistik) — cocok langsung dengan klaim Gaur §9.1 Tabel 13!
2. Pada ruang audio, `Euclidean` dan `Manhattan` unggul pada smoothness sekaligus evenness; `Cosine` memiliki evenness audio terburuk (`0.012844`); dan `Jaccard` terburuk pada audio PCC (`0.328128`) — mereplikasi tren Tabel 14 & Fig. 17 tesis Gaur walaupun ukuran korpus irisan hanya `224` lagu.

---

## 4. Batas Faktual Replikasi (Wajib Dicatat Transparan)

1. Endpoint Spotify Web API `/v1/audio-features` dan `/v1/audio-analysis` dibatasi (`403 Forbidden`) sejak 27 Nov 2024, sehingga `15` fitur Spotify dan `52` fitur segmen tidak dapat diambil ulang dari API resmi.
2. Arsip MSD penuh (`~280 GB`, `17.751` lagu) di luar kapasitas laptop/Colab; pengujian di sini memakai irisan `millionsongsubset.zip` (`10.000` lagu → `224` lagu beririsan DMDD).
3. `893` lagu DMDD yang dibuang Gaur (karena gagal cocok Spotify API) tidak tercantum terpisah, sehingga DMDD mood-only berjalan pada `18.644` lagu (bukan `17.751`).
4. Detail ambigu di PDF tesis Gaur (`pca_order`, shift non-negatif `Weighted Jaccard`, `transform_va=False`, typo Pers. 7 `sqrt(N)` vs `sqrt(D)`) ditangani secara eksplisit dengan flag dan terdokumentasi.

---

## 5. Verifikasi Kualitas & Langkah Selanjutnya

- `pytest src/tests/test_baseline.py`: **19/19 lulus**
- `ruff check` pada seluruh file yang disentuh: **All checks passed (`exit 0`)**
- `gaur_dmdd_replication.ipynb`: valid JSON & AST (`9` sel)
- **Berikutnya:** commit & push `Eksperimen/` ke `origin/main` → jalankan `gaur_dmdd_replication.ipynb` di Google Colab Web (opsional `--mode online` W&B dengan Secret `WANDB_API_KEY`) → buat notebook perbandingan terpisah untuk DEAM vs metode usulan trajectory `2 Hz`.
