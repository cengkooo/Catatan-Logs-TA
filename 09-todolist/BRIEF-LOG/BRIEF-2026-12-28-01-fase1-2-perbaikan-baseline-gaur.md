---
title: "Walkthrough — Fase 1 & Fase 2 Perbaikan Baseline Gaur (2023)"
type: brief-log
date: 2026-12-28
time_wib: "19:05"
status: implemented
category: riset-baseline
topic: "Perbaikan & Re-Run Baseline Gaur di Google Colab"
conversation_id: caae87c0-16ef-408d-8bc1-49129671d631
source_artifact: "caae87c0-16ef-408d-8bc1-49129671d631/walkthrough.md"
daily_log: "[[2026-12-28]]"
prompt_history: "[[Prompt-2026-12-28]]"
paired_artifacts:
  - "[[PLAN-2026-12-28-03-perbaikan-dan-rerun-baseline-gaur-colab]]"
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
  - "Eksperimen/code/analyze_intra_song.py"
  - "Eksperimen/code/run_quadrant_batch.py"
  - "Eksperimen/code/run_trivial_baselines.py"
  - "Eksperimen/src/configs/params_deam.json"
  - "Eksperimen/src/models/baseline_gaur/dataset.py"
  - "Eksperimen/src/models/baseline_gaur/playlist_generator.py"
  - "Eksperimen/src/models/baseline_gaur/preprocessing.py"
  - "Eksperimen/src/notebooks/colab_runner.ipynb"
  - "Eksperimen/src/tests/test_baseline.py"
tags:
  - todolist
  - brief-log
  - riset-baseline
  - status/implemented
---

> [!success] Metadata Brief / Walkthrough & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-12-28, 19:05 WIB
> - **Topik Sesi:** Perbaikan & Re-Run Baseline Gaur di Google Colab
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `caae87c0-16ef-408d-8bc1-49129671d631/walkthrough.md`
> - **Log Harian:** Daily Log: [[2026-12-28]] | Prompt History: [[Prompt-2026-12-28]]
> - **Pasangan Plan:** [[PLAN-2026-12-28-03-perbaikan-dan-rerun-baseline-gaur-colab]]
> - **Catatan 09-todolist Terkait:** [[06-Task-Baseline-KNN-Gaur]], [[18-PLAN-LANJUTAN-2026-12-29-MANUAL-DAN-EKSEKUSI]]
> - **Folder Terkait:** `Catatan-Memori/Catatan-Memori-Logs/`, `Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/`, `Eksperimen/`, `Eksperimen/code/`, `Eksperimen/src/`
> - **Berkas Terkait:** `Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/10-Rencana-Perbaikan-dan-Rerun-Baseline-Gaur.md`, `Eksperimen/code/analyze_intra_song.py`, `Eksperimen/code/run_quadrant_batch.py`, `Eksperimen/code/run_trivial_baselines.py`, `Eksperimen/src/configs/params_deam.json`, `Eksperimen/src/models/baseline_gaur/dataset.py`, `Eksperimen/src/models/baseline_gaur/playlist_generator.py`, `Eksperimen/src/models/baseline_gaur/preprocessing.py` (+2 lainnya di frontmatter)
> - **Navigasi:** [[00-Index-BRIEF-LOG]] | [[00-Index-PLAN]] | [[00-Index-Todolist]]

---

# Walkthrough — Fase 1 & Fase 2 Perbaikan Baseline Gaur (2023)

## Perubahan yang Dilakukan

### Fase 1 — Patch Bug Kode di Lokal
1. [analyze_intra_song.py](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/code/analyze_intra_song.py): rentang kolom waktu dikunci ke `range(15000, 45000, 500)` (**60 frame valid: `15.0s–44.5s`**) agar mengecualikan `sample_45000ms` yang bernilai `NaN` pada 1.744/1.802 lagu, ditambah validasi eksplisit `NaN` sebelum `get_quadrant()`.
2. [playlist_generator.py](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/src/models/baseline_gaur/playlist_generator.py): memperbaiki *off-by-one* pada Persamaan 5 dengan mengirim `current_step=current_step - 1` sehingga `remaining_steps = playlist_length - current_step`.
3. [preprocessing.py](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/src/models/baseline_gaur/preprocessing.py): menghapus kode mati `KBinsDiscretizer`, mendokumentasikan jujur sebagai *IQR Outlier Clipping (`5.5× IQR`)*, serta menyimpan `self.iqr_bounds_` saat `fit_transform()` untuk dipakai ulang di `transform()` (bebas leakage).
4. [dataset.py](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/src/models/baseline_gaur/dataset.py): mengganti `np.random.seed(seed)` global menjadi `np.random.default_rng(seed)` lokal di `get_random_song()` dan `get_song_in_quadrant()`, serta memperjelas batas `±0.1` pada docstring.
5. [run_quadrant_batch.py](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/code/run_quadrant_batch.py) & [params_deam.json](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/src/configs/params_deam.json): menambahkan `'manhattan'` ke batch evaluation (`540 → 810` evaluasi), ringkasan `mean / std`, dan uji **Wilcoxon signed-rank** berpasangan antar metrik (`batch_wilcoxon_metrics_deam.csv`).

### Fase 2 — Unit Test, Baseline Trivial & Thin Launcher Colab
6. [test_baseline.py](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/src/tests/test_baseline.py): menambahkan `test_11_playlist_waypoint_no_off_by_one` dan `test_12_preprocessor_transform_uses_fitted_iqr_bounds`.
7. [run_trivial_baselines.py](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/code/run_trivial_baselines.py) *(NEW)*: 3 pembanding trivial berpasangan (`random_walk`, `stage1_only`, `valence_sorted`), *fail-closed* tanpa `--allow-synthetic`.
8. [colab_runner.ipynb](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/src/notebooks/colab_runner.ipynb) *(NEW)*: *thin launcher* 11 sel sesuai kontrak `src/notebooks/README.md` (hardware probe → `git pull` → install `ffmpeg`/paket ringan tanpa menimpa PyTorch → salin/unduh `deam.zip` ID `1iRwIFBwCChfRGdBA2fjfxoRGqJXC6l03` ke `/content/local_data/DEAM` → W&B secret → `pytest` → `analyze_intra_song.py` → ekstraksi 1.802 MP3 + SHA-256 + backup Drive → *re-run* baseline & trivial baselines → preview inline & backup hasil).
9. [10-Rencana-Perbaikan-dan-Rerun-Baseline-Gaur.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/10-Rencana-Perbaikan-dan-Rerun-Baseline-Gaur.md): checklist Fase 1 & Fase 2 ditandai selesai.

## Verifikasi yang Dilakukan
Sesuai permintaan (*tanpa menjalankan eksperimen lokal*):
- `python -m py_compile` pada seluruh 7 file `.py` yang diubah/dibuat → **`py_compile OK`**.
- Validasi JSON pada `params_deam.json` dan `colab_runner.ipynb` → **`JSON OK | notebook cells: 11`**.
- Tidak ada skrip eksperimen atau `deam_extractor.py` yang dijalankan di lokal.

## Langkah Selanjutnya (Fase 3 & 4 — di Google Colab)
1. Commit & `git push` seluruh perubahan di folder `Eksperimen/` ke repo `Eksperimen-TA`.
2. Buka `src/notebooks/colab_runner.ipynb` di VS Code dengan kernel **Google Colab (CPU High-RAM atau T4 GPU)**.
3. Jalankan sel 1–10 secara berurutan; pastikan `deam_extracted_features.csv` dan `results/` ter-backup ke Google Drive.


---

Navigasi: [[00-Index-BRIEF-LOG]] | [[00-Index-PLAN]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
