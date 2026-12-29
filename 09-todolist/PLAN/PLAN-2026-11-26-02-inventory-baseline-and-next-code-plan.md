---
title: "Inventarisasi Eksperimen Baseline & Kode (`EXPERIMENT/Code/baseline_gaur/`)"
type: plan
date: 2026-11-26
time_wib: "15:18"
status: implemented
category: slides-gdrive-eksperimen
topic: "Diagram Alur, Slide M01 & Arsitektur Google Drive"
conversation_id: 8d5600f1-ffdc-4ef7-9524-f172279ffbb0
source_artifact: "8d5600f1-ffdc-4ef7-9524-f172279ffbb0/inventory_baseline_and_next_code_plan.md"
daily_log: "[[2026-11-26]]"
prompt_history: "[[Prompt-2026-11-26]]"
paired_artifacts:
  - "[[BRIEF-2026-11-26-01-penyelarasan-progres-m01-dan-chapter1]]"
related_todolist:
  - "[[08-Task-Setup-GDrive-dan-Backup]]"
  - "[[14-Task-Generate-Slides-Typst-dari-Naskah]]"
related_folders:
  - "EXPERIMENT/"
  - "EXPERIMENT/Code/"
  - "Eksperimen/"
  - "Slides/"
  - "Slides/scripts/"
  - "scripts/"
  - "scripts/sync_vault_now.ps1/"
related_files:
  - "EXPERIMENT/Code/baseline_gaur/Experiment-Baseline-KNN-Gaur-Todolist.md"
  - "EXPERIMENT/Code/baseline_gaur/README.md"
  - "EXPERIMENT/Code/baseline_gaur/analyze_intra_song_dynamics.py"
  - "EXPERIMENT/Code/baseline_gaur/experiments/results/baseline_cosine_deam_playlist.csv"
  - "EXPERIMENT/Code/baseline_gaur/experiments/results/baseline_deam_traversal_plot.png"
  - "EXPERIMENT/Code/baseline_gaur/experiments/results/batch_quadrant_experiments_deam.csv"
  - "EXPERIMENT/Code/baseline_gaur/experiments/results/deam_intra_song_stats.json"
  - "EXPERIMENT/Code/baseline_gaur/experiments/results/metrics_comparison_deam.csv"
  - "EXPERIMENT/Code/baseline_gaur/experiments/run_experiment.py"
  - "EXPERIMENT/Code/baseline_gaur/experiments/run_quadrant_experiments.py"
  - "EXPERIMENT/Code/baseline_gaur/experiments/splits/split_summary.json"
  - "EXPERIMENT/Code/baseline_gaur/src/dataset.py"
  - "EXPERIMENT/Code/baseline_gaur/src/deam_extractor.py"
  - "EXPERIMENT/Code/baseline_gaur/src/deam_loader.py"
  - "EXPERIMENT/Code/baseline_gaur/src/metrics.py"
  - "EXPERIMENT/Code/baseline_gaur/src/playlist_generator.py"
  - "EXPERIMENT/Code/baseline_gaur/src/preprocessing.py"
  - "EXPERIMENT/Code/baseline_gaur/src/split_utils.py"
tags:
  - todolist
  - plan-artifact
  - slides-gdrive-eksperimen
  - status/implemented
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-11-26, 15:18 WIB
> - **Topik Sesi:** Diagram Alur, Slide M01 & Arsitektur Google Drive
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `8d5600f1-ffdc-4ef7-9524-f172279ffbb0/inventory_baseline_and_next_code_plan.md`
> - **Log Harian:** Daily Log: [[2026-11-26]] | Prompt History: [[Prompt-2026-11-26]]
> - **Pasangan Brief-Log:** [[BRIEF-2026-11-26-01-penyelarasan-progres-m01-dan-chapter1]]
> - **Catatan 09-todolist Terkait:** [[08-Task-Setup-GDrive-dan-Backup]], [[14-Task-Generate-Slides-Typst-dari-Naskah]]
> - **Folder Terkait:** `EXPERIMENT/`, `EXPERIMENT/Code/`, `Eksperimen/`, `Slides/`, `Slides/scripts/`, `scripts/`, `scripts/sync_vault_now.ps1/`
> - **Berkas Terkait:** `EXPERIMENT/Code/baseline_gaur/Experiment-Baseline-KNN-Gaur-Todolist.md`, `EXPERIMENT/Code/baseline_gaur/README.md`, `EXPERIMENT/Code/baseline_gaur/analyze_intra_song_dynamics.py`, `EXPERIMENT/Code/baseline_gaur/experiments/results/baseline_cosine_deam_playlist.csv`, `EXPERIMENT/Code/baseline_gaur/experiments/results/baseline_deam_traversal_plot.png`, `EXPERIMENT/Code/baseline_gaur/experiments/results/batch_quadrant_experiments_deam.csv`, `EXPERIMENT/Code/baseline_gaur/experiments/results/deam_intra_song_stats.json`, `EXPERIMENT/Code/baseline_gaur/experiments/results/metrics_comparison_deam.csv` (+10 lainnya di frontmatter)
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Inventarisasi Eksperimen Baseline & Kode (`EXPERIMENT/Code/baseline_gaur/`)

## Goal Description

Dokumen ini merangkum seluruh kode, skrip eksperimen, dataset *split*, pengujian unit, dan artefak hasil yang telah dikerjakan pada repositori eksperimen ([EXPERIMENT/Code/baseline_gaur/](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/EXPERIMENT/Code/baseline_gaur/README.md)), serta memetakan komponen kode **metode usulan** yang belum diimplementasikan.

---

## 1. Inventarisasi Kode & Modul yang Sudah Ada

### A. Modul Inti (`EXPERIMENT/Code/baseline_gaur/src/`)
| File | Fungsi Utama |
| :--- | :--- |
| [`utils_cuda.py`](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/EXPERIMENT/Code/baseline_gaur/src/utils_cuda.py) | Helper deteksi GPU CUDA (RTX 3070 Ti) & tracking VRAM PyTorch |
| [`deam_loader.py`](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/EXPERIMENT/Code/baseline_gaur/src/deam_loader.py) | Loader anotasi statis & dinamis (2 Hz) dataset DEAM |
| [`deam_extractor.py`](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/EXPERIMENT/Code/baseline_gaur/src/deam_extractor.py) | Ekstraktor fitur audio & anotasi DEAM |
| [`preprocessing.py`](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/EXPERIMENT/Code/baseline_gaur/src/preprocessing.py) | Pipeline preprocessing: IQR Discretizer, Yeo-Johnson, 12D PCA, MinMax $[-1, 1]$ |
| [`dataset.py`](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/EXPERIMENT/Code/baseline_gaur/src/dataset.py) | `SongDatasetClass` (KD-Tree pada ruang V-A) + fallback generator |
| [`stage1_knn.py`](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/EXPERIMENT/Code/baseline_gaur/src/stage1_knn.py) | Tahap 1: Linear Waypoint Interpolation (Eq. 5 Gaur) & KD-Tree KNN ($K=7$) |
| [`stage2_selector.py`](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/EXPERIMENT/Code/baseline_gaur/src/stage2_selector.py) | Tahap 2: Audio Distance Re-Ranking via PyTorch CUDA (Cosine, Euclidean, Manhattan) |
| [`playlist_generator.py`](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/EXPERIMENT/Code/baseline_gaur/src/playlist_generator.py) | `TwoStagePlaylistGenerator` (replikasi Algorithm 1 Gaur) |
| [`split_utils.py`](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/EXPERIMENT/Code/baseline_gaur/src/split_utils.py) | Stratified 4-Quadrant Train/Val/Test Split (70%/15%/15%, anti *data leakage*) |
| [`metrics.py`](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/EXPERIMENT/Code/baseline_gaur/src/metrics.py) | Metrik evaluasi baseline: Smoothness (PCC) & Evenness ($\text{Var}(\text{RMSE})$) |

### B. Skrip Eksperimen, Analisis, & Pengujian
| File | Cakupan |
| :--- | :--- |
| [`run_experiment.py`](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/EXPERIMENT/Code/baseline_gaur/experiments/run_experiment.py) | Eksperimen *end-to-end* single-run pada dataset DEAM (komparasi Cosine, Euclidean, Manhattan) |
| [`run_quadrant_experiments.py`](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/EXPERIMENT/Code/baseline_gaur/experiments/run_quadrant_experiments.py) | Benchmark batch **540 playlist** lintas 6 rute kuadran (`Diagonal_Q3_to_Q1`, dll.) dengan variasi $K$, panjang playlist, dan metrik jarak |
| [`analyze_intra_song_dynamics.py`](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/EXPERIMENT/Code/baseline_gaur/analyze_intra_song_dynamics.py) | Analisis dinamika intra-lagu 1.802 klip DEAM (jendela stabil 15s–45s / 60 *timestamp* @ 2 Hz) |
| [`test_baseline.py`](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/EXPERIMENT/Code/baseline_gaur/tests/test_baseline.py) | Suite unit test baseline (tercatat di [`Experiment-Baseline-KNN-Gaur-Todolist.md`](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/EXPERIMENT/Code/baseline_gaur/Experiment-Baseline-KNN-Gaur-Todolist.md): 8/8 lulus) |
| [`wandb-set-up.py`](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/EXPERIMENT/Code/baseline_gaur/wandb-set-up.py) | Setup logging Weights & Biases (`wandb/`) |

### C. Artefak Dataset Split & Hasil Eksperimen yang Sudah Dihasilkan
1. **Stratified Split Manifests (`experiments/splits/`):**
   - `deam_train_manifest.csv` (**1.261** lagu), `deam_val_manifest.csv` (**270** lagu), `deam_test_manifest.csv` (**271** lagu) — total **1.802** lagu DEAM ([`split_summary.json`](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/EXPERIMENT/Code/baseline_gaur/experiments/splits/split_summary.json)).
2. **Hasil Benchmark Baseline DEAM (`experiments/results/`):**
   - [`metrics_comparison_deam.csv`](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/EXPERIMENT/Code/baseline_gaur/experiments/results/metrics_comparison_deam.csv): Komparasi Cosine (`PCC=0.9781`), Euclidean (`PCC=0.9876`), Manhattan (`PCC=0.9762`).
   - [`batch_quadrant_experiments_deam.csv`](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/EXPERIMENT/Code/baseline_gaur/experiments/results/batch_quadrant_experiments_deam.csv): **540** baris hasil evaluasi playlist lintas kuadran.
   - [`baseline_cosine_deam_playlist.csv`](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/EXPERIMENT/Code/baseline_gaur/experiments/results/baseline_cosine_deam_playlist.csv) & [`baseline_deam_traversal_plot.png`](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/EXPERIMENT/Code/baseline_gaur/experiments/results/baseline_deam_traversal_plot.png).
3. **Hasil Bukti Empiris Intra-Song DEAM:**
   - [`deam_intra_song_stats.json`](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/EXPERIMENT/Code/baseline_gaur/experiments/results/deam_intra_song_stats.json): **1.768 / 1.802 lagu (98,11%)** melintasi kuadran secara internal dengan rata-rata perpindahan Euclidean `0.1937` (maks `0.4823`).

### D. Skrip Otomatisasi Pendukung (Di Luar `EXPERIMENT/`)
- [`scripts/sync_vault_now.ps1`](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/scripts/sync_vault_now.ps1), `watch_vault_git_sync.ps1`, `backup_sync_gdrive.ps1`: Sinkronisasi Obsidian vault & backup Google Drive.
- [`Slides/scripts/sync_experiment_assets.ps1`](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Slides/scripts/sync_experiment_assets.ps1): Menyalin plot & statistik eksperimen dari `EXPERIMENT/` ke `Slides/assets/experiments/`.

---

## 2. Gap Kode (Belum Diimplementasikan — Tahap Setelah Sempro / TA 2)

Komponen berikut **belum ada** di `EXPERIMENT/Code/` karena saat ini fokus baru menyelesaikan replikasi **Baseline Gaur** dan **EDA Intra-Song DEAM**:
1. **Ekstraktor Trajectory Segmen Ujung (`intro`/`outro` 2 Hz)** dan perataan dinamis (*Dynamic Trajectory Alignment*).
2. **Metrik Usulan:** *Boundary Smoothness* ($\mathcal{S}$) dan *Cumulative Boundary Jump Cost* ($\mathcal{CBJC}$).
3. **Baseline Kontrol Kedua:** *Naive Random Retrieval*.
4. **Skrip Uji Ablasi (*Trajectory Filter ON vs OFF*)** dan uji statistik **Wilcoxon Signed-Rank** ($\alpha = 0,05$).
5. **Pipeline Audio Stitching (30s klip sambungan)** untuk persiapan *Blind A/B Listening Test* ($N \ge 30$).

---

## Open Questions

> [!IMPORTANT]
> Sebelum melakukan eksekusi apa pun terkait kode/eksperimen:
> 1. Apakah Anda ingin saya **memverifikasi ulang** unit test (`tests/test_baseline.py`) atau menjalankan ulang salah satu skrip di `baseline_gaur` hari ini?
> 2. Atau cukup jadikan daftar ini sebagai bahan **Slide 2 & Slide 3** presentasi progres/Sempro (mengingat saat ini masih fase Sempro / Bab I–III)?

---

## Proposed Changes (Opsional Jika Disetujui)

### Verifikasi Baseline (`EXPERIMENT/Code/baseline_gaur/`)
- Menjalankan `pytest` / `unittest` pada `tests/test_baseline.py` untuk memastikan environment Windows saat ini juga dapat mengeksekusi suite tanpa error.

---

## Verification Plan

### Automated Tests
```powershell
python -m unittest discover -s "EXPERIMENT\Code\baseline_gaur\tests" -v
```


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
