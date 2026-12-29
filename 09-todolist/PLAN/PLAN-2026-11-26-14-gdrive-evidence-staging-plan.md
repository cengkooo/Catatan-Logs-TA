---
title: "Plan: Staging Bukti #3 & #4 ke Google Drive (`GDrive_Sprint_1_Deliverables/`)"
type: plan
date: 2026-11-26
time_wib: "17:21"
status: implemented
category: slides-gdrive-eksperimen
topic: "Diagram Alur, Slide M01 & Arsitektur Google Drive"
conversation_id: 8d5600f1-ffdc-4ef7-9524-f172279ffbb0
source_artifact: "8d5600f1-ffdc-4ef7-9524-f172279ffbb0/gdrive_evidence_staging_plan.md"
daily_log: "[[2026-11-26]]"
prompt_history: "[[Prompt-2026-11-26]]"
paired_artifacts:
  - "[[BRIEF-2026-11-26-01-penyelarasan-progres-m01-dan-chapter1]]"
related_todolist:
  - "[[08-Task-Setup-GDrive-dan-Backup]]"
  - "[[14-Task-Generate-Slides-Typst-dari-Naskah]]"
related_folders:
  - "EXPERIMENT/"
  - "GDrive_Sprint_1_Deliverables/"
  - "Slides/"
  - "Slides/02-Progress/"
  - "referensi/"
  - "scripts/"
  - "scripts/backup_sync_gdrive.ps1/"
related_files:
  - "Slides/02-Progress/01-Minggu-01-Baseline-DEAM/progres_m01.pdf"
  - "scripts/backup_sync_gdrive.ps1"
tags:
  - todolist
  - plan-artifact
  - slides-gdrive-eksperimen
  - status/implemented
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-11-26, 17:21 WIB
> - **Topik Sesi:** Diagram Alur, Slide M01 & Arsitektur Google Drive
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `8d5600f1-ffdc-4ef7-9524-f172279ffbb0/gdrive_evidence_staging_plan.md`
> - **Log Harian:** Daily Log: [[2026-11-26]] | Prompt History: [[Prompt-2026-11-26]]
> - **Pasangan Brief-Log:** [[BRIEF-2026-11-26-01-penyelarasan-progres-m01-dan-chapter1]]
> - **Catatan 09-todolist Terkait:** [[08-Task-Setup-GDrive-dan-Backup]], [[14-Task-Generate-Slides-Typst-dari-Naskah]]
> - **Folder Terkait:** `EXPERIMENT/`, `GDrive_Sprint_1_Deliverables/`, `Slides/`, `Slides/02-Progress/`, `referensi/`, `scripts/`, `scripts/backup_sync_gdrive.ps1/`
> - **Berkas Terkait:** `Slides/02-Progress/01-Minggu-01-Baseline-DEAM/progres_m01.pdf`, `scripts/backup_sync_gdrive.ps1`
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Plan: Staging Bukti #3 & #4 ke Google Drive (`GDrive_Sprint_1_Deliverables/`)

## Goal Description

Menyiapkan paket bukti eksperimen **#3** (tabel angka riil & statistik intra-lagu DEAM) dan **#4** (*stratified split* DEAM & bukti verifikasi unit test) bersama `progres_m01.pdf` terbaru ke dalam struktur staging `GDrive_Sprint_1_Deliverables/` menggunakan [`scripts/backup_sync_gdrive.ps1`](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/scripts/backup_sync_gdrive.ps1), sebelum diunggah ke folder Google Drive resmi:
- **Target Google Drive:** `https://drive.google.com/drive/folders/1YIyq1PhKwOklye8QLa1nu56IjKw8oLUn`
- **Target GitHub Kode:** `https://github.com/cengkooo/Baseline-KNN-Gaur`

---

## Pemetaan File ke Taksonomi Folder Google Drive

| Bukti | Sumber Lokal (`EXPERIMENT/Code/baseline_gaur/` & `Slides/`) | Folder Target di `GDrive_Sprint_1_Deliverables/` |
| :--- | :--- | :--- |
| **Slide Bimbingan Terbaru** | `Slides/02-Progress/01-Minggu-01-Baseline-DEAM/progres_m01.pdf` | `00_PORTAL_DOSEN_PEMBIMBING/01_Bimbingan_Bab1_dan_Replikasi_Baseline_DEAM/` & `02_SLIDES_PRESENTASI/02_Slide_Progres_Mingguan/` |
| **Bukti #3 (Plot & Tabel Metrik)** | `experiments/results/baseline_deam_traversal_plot.png`, `metrics_comparison_deam.csv`, `batch_quadrant_experiments_deam.csv`, `deam_intra_song_stats.json` | `03_EKSPERIMEN_DAN_METRIK/01_Visualisasi_Plot/` & `02_Tabel_Metrik_Benchmark/` |
| **Bukti #4 (Split DEAM & Test)** | `experiments/splits/split_summary.json`, `deam_train_manifest.csv`, `deam_val_manifest.csv`, `deam_test_manifest.csv`, + log `test_baseline.py` (`8/8 OK`) | `04_DATASET_DAN_FITUR/01_DEAM_Corpus/` & `03_EKSPERIMEN_DAN_METRIK/03_Snapshot_Codebase/` |

---

## Proposed Execution Steps (Untuk Dijalankan Nanti)

1. **Verifikasi Skrip Staging (`DryRun`):**
   ```powershell
   powershell -File "scripts\backup_sync_gdrive.ps1" -DryRun
   ```
   Pastikan seluruh file bukti #3, #4, dan `progres_m01.pdf` masuk dalam daftar salin tanpa error.
2. **Jalankan Staging Lokal:**
   ```powershell
   powershell -File "scripts\backup_sync_gdrive.ps1"
   ```
3. **Upload ke Google Drive:**
   Sinkronkan isi `GDrive_Sprint_1_Deliverables/` ke `https://drive.google.com/drive/folders/1YIyq1PhKwOklye8QLa1nu56IjKw8oLUn` (via Google Drive Desktop / upload web).
4. **Tautkan di Slide (`progres_m01.typ`):**
   Tambahkan tautan `#link("https://github.com/cengkooo/Baseline-KNN-Gaur")` dan `#link("https://drive.google.com/drive/folders/1YIyq1PhKwOklye8QLa1nu56IjKw8oLUn")` pada slide bukti / referensi bimbingan.

---

## Verification Plan
- `Test-Path` pada folder target di `GDrive_Sprint_1_Deliverables/` mengonfirmasi seluruh file bukti #3 dan #4 tersalin dengan ukuran non-zero.
- Link Google Drive dapat diakses oleh dosen pembimbing (*Anyone with the link / Viewer*).


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
