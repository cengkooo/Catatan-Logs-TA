---
title: "Implementation Plan — Perbaikan & Re-Run Baseline Gaur (2023) di Google Colab"
type: plan
date: 2026-12-28
time_wib: "18:57"
status: partial
category: riset-baseline
topic: "Perbaikan & Re-Run Baseline Gaur di Google Colab"
conversation_id: caae87c0-16ef-408d-8bc1-49129671d631
source_artifact: "caae87c0-16ef-408d-8bc1-49129671d631/implementation_plan.md"
daily_log: "[[2026-12-28]]"
prompt_history: "[[Prompt-2026-12-28]]"
paired_artifacts:
  - "[[BRIEF-2026-12-28-01-fase1-2-perbaikan-baseline-gaur]]"
related_todolist:
  - "[[06-Task-Baseline-KNN-Gaur]]"
  - "[[18-PLAN-LANJUTAN-2026-12-29-MANUAL-DAN-EKSEKUSI]]"
related_folders:
  - "Catatan-Memori/Catatan-Memori-Logs/"
  - "Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/"
  - "Eksperimen/"
  - "Eksperimen/code/"
  - "Eksperimen/src/"
related_files:
  - "Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/10-Rencana-Perbaikan-dan-Rerun-Baseline-Gaur.md"
  - "Eksperimen/.env"
  - "Eksperimen/code/analyze_intra_song.py"
  - "Eksperimen/code/run_baseline.py"
  - "Eksperimen/code/run_quadrant_batch.py"
  - "Eksperimen/code/run_trivial_baselines.py"
  - "Eksperimen/src/configs/params_deam.json"
  - "Eksperimen/src/data/raw/DEAM"
  - "Eksperimen/src/models/baseline_gaur/dataset.py"
  - "Eksperimen/src/models/baseline_gaur/playlist_generator.py"
  - "Eksperimen/src/models/baseline_gaur/preprocessing.py"
  - "Eksperimen/src/notebooks/colab_runner.ipynb"
  - "Eksperimen/src/tests/test_baseline.py"
tags:
  - todolist
  - plan-artifact
  - riset-baseline
  - status/partial
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-12-28, 18:57 WIB
> - **Topik Sesi:** Perbaikan & Re-Run Baseline Gaur di Google Colab
> - **Status:** Parsial (partial)
> - **Sumber Artefak:** `caae87c0-16ef-408d-8bc1-49129671d631/implementation_plan.md`
> - **Log Harian:** Daily Log: [[2026-12-28]] | Prompt History: [[Prompt-2026-12-28]]
> - **Pasangan Brief-Log:** [[BRIEF-2026-12-28-01-fase1-2-perbaikan-baseline-gaur]]
> - **Catatan 09-todolist Terkait:** [[06-Task-Baseline-KNN-Gaur]], [[18-PLAN-LANJUTAN-2026-12-29-MANUAL-DAN-EKSEKUSI]]
> - **Folder Terkait:** `Catatan-Memori/Catatan-Memori-Logs/`, `Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/`, `Eksperimen/`, `Eksperimen/code/`, `Eksperimen/src/`
> - **Berkas Terkait:** `Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/10-Rencana-Perbaikan-dan-Rerun-Baseline-Gaur.md`, `Eksperimen/.env`, `Eksperimen/code/analyze_intra_song.py`, `Eksperimen/code/run_baseline.py`, `Eksperimen/code/run_quadrant_batch.py`, `Eksperimen/code/run_trivial_baselines.py`, `Eksperimen/src/configs/params_deam.json`, `Eksperimen/src/data/raw/DEAM` (+5 lainnya di frontmatter)
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Implementation Plan — Perbaikan & Re-Run Baseline Gaur (2023) di Google Colab

## Goal Description

Menyelesaikan perbaikan bug kritis dan celah metodologis pada pipeline `baseline_gaur/` **di lokal tanpa menjalankan eksperimen terlebih dahulu**, lalu menyiapkan alur *re-run* bersih dan *reproducible* di **Google Colab (Google AI Pro)** secara bertahap (fase per fase).

Dokumen perencanaan komprehensif untuk vault Obsidian juga telah ditulis di:
[10-Rencana-Perbaikan-dan-Rerun-Baseline-Gaur.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/10-Rencana-Perbaikan-dan-Rerun-Baseline-Gaur.md)

## Keputusan yang Sudah Dikunci

1. **Perbaikan kode dulu, tanpa *run* eksperimen lokal.**
2. **Hapus kode mati `KBinsDiscretizer`** di `preprocessing.py` → dokumentasikan jujur sebagai *IQR Outlier Clipping (`5.5× IQR`)* dan simpan bounds saat `fit_transform()` agar `transform()` bebas *leakage*.
3. **Ekstraksi 1.802 MP3 & *re-run* baseline dilakukan di Google Colab** menggunakan kuota **Google AI Pro (~200 Compute Units/bulan)**.

## Rekomendasi Hardware Google Colab (Google AI Pro)

> [!TIP]
> Pipeline **Baseline Gaur** (`librosa`, `ffmpeg`, `sklearn` PCA/KD-Tree) bersifat **99% CPU-bound**.
> - **Fase 3 (Ekstraksi 1.802 MP3 DEAM):** Pakai **CPU High-RAM** (paling hemat CCU) atau **T4 GPU** (jika ingin runtime High-RAM stabil dan murah). Gunakan multi-core CPU (`ProcessPoolExecutor` / `joblib`) di Colab.
> - **Fase 4 (Re-run Baseline & Uji Statistik):** **CPU Standar** (selesai dalam hitungan detik).
> - **JANGAN pakai TPU** (`librosa`/`sklearn` tidak menggunakannya) dan **jangan bakar A100/H100** untuk baseline.
> - **Simpan CCU untuk Model Usulan nanti:** Naik ke **L4 GPU** (sweet spot harga/performa) atau **T4 GPU** saat mulai mengekstrak embedding audio pra-latih (MERT / CLAP / wav2vec2) atau melatih model neural trajectory.

---

## Strategi Penempatan Dataset (Lokal VS Code + Google Drive / Colab)

- **Lokal (`redmibook-cpu` + VS Code):**
  - Posisi saat ini (`Eksperimen/src/data/raw/DEAM` via `DEAM_ROOT` di `Eksperimen/.env`) **sudah benar** dan sudah di-ignore Git.
  - Opsional lebih rapi: pindahkan ke luar folder proposal (misal `D:\dev\datasets\DEAM\`), lalu cukup update `DEAM_ROOT` di `.env` tanpa menyentuh kode Python.
  - Tambahkan `files.watcherExclude` dan `search.exclude` untuk `**/src/data/raw/**` di `.vscode/settings.json` agar VS Code tidak lambat memindai 1.802 MP3.
  - **Jangan** membaca ribuan MP3 langsung dari Google Drive Desktop (`G:\My Drive\...`) karena I/O per-file lambat.
- **Google Drive → Colab:**
  - Folder Drive: `https://drive.google.com/drive/folders/1sqUg40GjObdrc692BM6o477m7AQWO0Vt`
  - Berkas **`deam.zip`**: `https://drive.google.com/file/d/1iRwIFBwCChfRGdBA2fjfxoRGqJXC6l03/view?usp=sharing` (File ID: `1iRwIFBwCChfRGdBA2fjfxoRGqJXC6l03`).
  - Di `colab_runner.ipynb`, salin dari Drive mount atau unduh via `gdown --id 1iRwIFBwCChfRGdBA2fjfxoRGqJXC6l03 -O /content/deam.zip`, ekstrak ke SSD lokal runtime (`/content/local_data/DEAM/`), lalu set `DEAM_ROOT=/content/local_data/DEAM`.
  - Setelah ekstraksi fitur selesai, **langsung salin balik** `deam_extracted_features.csv` + checksum SHA-256 ke Google Drive.

## Proposed Changes (Hanya Fase 1 & Fase 2 — Tanpa Run)

### Komponen 1: Perbaikan Bug Data & Algoritma (Fase 1)

#### [MODIFY] [analyze_intra_song.py](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/code/analyze_intra_song.py)
- Ubah `range(15000, 45500, 500)` → `range(15000, 45000, 500)` (60 kolom valid: `15000ms–44500ms`, `0 NaN`).
- Tambah asersi eksplisit tidak ada `NaN` sebelum `get_quadrant()` dan perhitungan displacement.

#### [MODIFY] [playlist_generator.py](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/src/models/baseline_gaur/playlist_generator.py)
- Perbaiki *off-by-one* pada `calculate_target_waypoint()`:
  ```python
  target_va = calculate_target_waypoint(
      s_last_va=s_last_va,
      s_dest_va=s_dest_va,
      current_step=current_step - 1,
      total_steps=playlist_length - 1,
  )
  ```

#### [MODIFY] [preprocessing.py](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/src/models/baseline_gaur/preprocessing.py)
- Hapus kode mati `KBinsDiscretizer`; rapikan docstring ke *IQR Outlier Clipping (5.5× IQR)*.
- Simpan `self.iqr_bounds_[col] = (lower_bound, upper_bound)` saat `fit_transform()` dan gunakan kembali saat `transform()`.

#### [MODIFY] [dataset.py](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/src/models/baseline_gaur/dataset.py)
- Ganti `np.random.seed(seed)` global menjadi `rng = np.random.default_rng(seed)` lokal di `get_random_song()` dan `get_song_in_quadrant()`.

#### [MODIFY] [run_quadrant_batch.py](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/code/run_quadrant_batch.py) & [params_deam.json](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/src/configs/params_deam.json)
- Tambah `'manhattan'` ke batch evaluation (`540 → 810` evaluasi).
- Tambah output ringkasan `mean ± std` dan uji **Wilcoxon signed-rank** berpasangan antar metrik.

---

### Komponen 2: Unit Test, Baseline Trivial & Notebook Colab (Fase 2)

#### [MODIFY] [test_baseline.py](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/src/tests/test_baseline.py)
- Tambah test untuk memastikan `remaining_steps` pada `TwoStagePlaylistGenerator` tidak pernah `1` sebelum langkah terakhir `N-1`.
- Tambah test bahwa `GaurPreprocessor.transform()` memakai `iqr_bounds_` hasil `fit_transform()`.

#### [NEW] `Eksperimen/code/run_trivial_baselines.py`
- Implementasi 3 pembanding trivial (*paired* dengan pasangan `S_0, S_N` yang sama): `random_walk`, `stage1_only` (tanpa re-ranking akustik), dan `valence_sorted`.

#### [NEW] `Eksperimen/src/notebooks/colab_runner.ipynb`
- Notebook end-to-end berurutan untuk dijalankan di Google Colab (mount Drive, verifikasi `ffmpeg`/`pytest`, ekstraksi 1.802 MP3 + backup CSV & SHA-256 ke Drive, run `analyze_intra_song.py`, `run_baseline.py`, `run_quadrant_batch.py`, `run_trivial_baselines.py`).

---

## Verification Plan (Tanpa Eksekusi di Lokal)

- **Pada saat Fase 1–2 disetujui:** hanya melakukan perubahan kode/notebook (tidak menjalankan ekstraksi MP3 maupun script eksperimen lokal). Pemeriksaan statis opsional (`python -m py_compile` atau `ruff check`) dapat dilakukan jika diminta.
- **Pada saat Fase 3–4 (dijalankan pengguna di Google Colab):**
  ```bash
  pytest Eksperimen/src/tests/test_baseline.py -v
  python Eksperimen/code/analyze_intra_song.py
  python -m src.models.baseline_gaur.deam_extractor --deam-root "$DEAM_ROOT"
  python Eksperimen/code/run_baseline.py --k_neighbors 7 --playlist_length 12
  python Eksperimen/code/run_quadrant_batch.py --n-trials 5
  python Eksperimen/code/run_trivial_baselines.py
  ```
- **Manual Verification pasca-Colab:** pastikan `quadrant_crossing_percentage` di `deam_intra_song_stats.json` = `18.76%` (`338/1.802`), jarak langkah `N-2 → N-1` di `baseline_cosine_deam_playlist.csv` proporsional, dan `deam_extracted_features.csv` ter-backup di Google Drive.


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
