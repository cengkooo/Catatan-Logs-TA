---
title: "Rencana Penambahan Bukti Empiris, Link GitHub, & Dataset ke `progres_m01.typ`"
type: plan
date: 2026-11-26
time_wib: "17:18"
status: implemented
category: slides-gdrive-eksperimen
topic: "Diagram Alur, Slide M01 & Arsitektur Google Drive"
conversation_id: 8d5600f1-ffdc-4ef7-9524-f172279ffbb0
source_artifact: "8d5600f1-ffdc-4ef7-9524-f172279ffbb0/add_evidence_and_links_plan.md"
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
  - "Slides/"
  - "Slides/02-Progress/"
related_files:
  - "EXPERIMENT/Code/baseline_gaur/README.md"
  - "Slides/02-Progress/01-Minggu-01-Baseline-DEAM/progres_m01.typ"
tags:
  - todolist
  - plan-artifact
  - slides-gdrive-eksperimen
  - status/implemented
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-11-26, 17:18 WIB
> - **Topik Sesi:** Diagram Alur, Slide M01 & Arsitektur Google Drive
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `8d5600f1-ffdc-4ef7-9524-f172279ffbb0/add_evidence_and_links_plan.md`
> - **Log Harian:** Daily Log: [[2026-11-26]] | Prompt History: [[Prompt-2026-11-26]]
> - **Pasangan Brief-Log:** [[BRIEF-2026-11-26-01-penyelarasan-progres-m01-dan-chapter1]]
> - **Catatan 09-todolist Terkait:** [[08-Task-Setup-GDrive-dan-Backup]], [[14-Task-Generate-Slides-Typst-dari-Naskah]]
> - **Folder Terkait:** `EXPERIMENT/`, `EXPERIMENT/Code/`, `Slides/`, `Slides/02-Progress/`
> - **Berkas Terkait:** `EXPERIMENT/Code/baseline_gaur/README.md`, `Slides/02-Progress/01-Minggu-01-Baseline-DEAM/progres_m01.typ`
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Rencana Penambahan Bukti Empiris, Link GitHub, & Dataset ke `progres_m01.typ`

## Goal Description

Saat ini [progres_m01.typ](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Slides/02-Progress/01-Minggu-01-Baseline-DEAM/progres_m01.typ) baru menampilkan gambar `baseline_deam_traversal_plot.png` di Slide 9 tanpa menyertakan tautan repositori GitHub, tautan Google Drive, tabel angka riil dari `metrics_comparison_deam.csv`, maupun status *unit test* (`8/8`). Menambahkan bukti konkret ini akan memperkuat kredibilitas teknis di hadapan dosen pembimbing.

---

## Bukti Nyata yang Tersedia di Workspace (Terverifikasi)

1. **Link GitHub Kode Baseline:** `https://github.com/cengkooo/Baseline-KNN-Gaur` (dari `git remote -v` di `EXPERIMENT/Code/baseline_gaur/`).
2. **Link Google Drive Artefak/Dataset:** `https://drive.google.com/drive/folders/1YIyq1PhKwOklye8QLa1nu56IjKw8oLUn` (dari `EXPERIMENT/Code/baseline_gaur/README.md`).
3. **Dataset & Split Anti-Leakage (`split_summary.json`):** DEAM (MediaEval 2017) — **1.802 klip** (Train `1.261`, Val `270`, Test `271`).
4. **Tabel Angka Riil (`metrics_comparison_deam.csv`):**
   - Cosine: `PCC = 0.9781`, `Mean V-A Step = 0.0436`, `Mean Audio Step = 0.3506`
   - Euclidean: `PCC = 0.9876`, `Mean V-A Step = 0.0441`, `Mean Audio Step = 0.3106`
   - Manhattan: `PCC = 0.9762`, `Mean V-A Step = 0.0435`, `Mean Audio Step = 0.2895`
5. **Validasi Kode:** `8/8` unit test (`tests/test_baseline.py`) lulus (`1.32s`) + `540` *batch run* (`batch_quadrant_experiments_deam.csv`).

---

## Proposed Changes

### [MODIFY] [progres_m01.typ](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Slides/02-Progress/01-Minggu-01-Baseline-DEAM/progres_m01.typ)
Menambahkan **1 Slide Baru (setelah Slide 9 `Bukti Teknis`)**: **Slide 10 — Bukti Reproducibility, Tabel Metrik, & Tautan Open Data** dengan 2 kartu:
- **Kartu Kiri:** Tabel ringkas `metrics_comparison_deam.csv` + ringkasan `8/8` unit test & `540` *batch run* + `98,11%` intra-song DEAM.
- **Kartu Kanan:** Tautan dapat-diklik (`#link(...)`) ke **GitHub `cengkooo/Baseline-KNN-Gaur`**, **Google Drive Artefak**, serta ringkasan **Dataset DEAM** (`1.802` klip, split `1.261 / 270 / 271`).

---

## Verification Plan
- Kompilasi `progres_m01.typ` dengan `typst.exe` (`TYPST_EXIT=0`, `0` warning, `12` halaman tanpa *overflow*).


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
