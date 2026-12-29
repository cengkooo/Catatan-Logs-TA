---
title: "Rencana Pemindahan `Alur-Uji-Coba-Baseline-Gaur` ke `05-Eksperimen/`"
type: plan
date: 2026-11-26
time_wib: "15:39"
status: implemented
category: slides-gdrive-eksperimen
topic: "Diagram Alur, Slide M01 & Arsitektur Google Drive"
conversation_id: 8d5600f1-ffdc-4ef7-9524-f172279ffbb0
source_artifact: "8d5600f1-ffdc-4ef7-9524-f172279ffbb0/move_baseline_flow_to_eksperimen_plan.md"
daily_log: "[[2026-11-26]]"
prompt_history: "[[Prompt-2026-11-26]]"
paired_artifacts:
  - "[[BRIEF-2026-11-26-01-penyelarasan-progres-m01-dan-chapter1]]"
related_todolist:
  - "[[08-Task-Setup-GDrive-dan-Backup]]"
  - "[[14-Task-Generate-Slides-Typst-dari-Naskah]]"
related_folders:
  - "Catatan-Memori/Catatan-Memori-Logs/"
  - "Eksperimen/"
  - "Eksperimen/Alur-Uji-Coba-Baseline-Gaur.canvas/"
  - "Eksperimen/Alur-Uji-Coba-Baseline-Gaur.md/"
related_files:
  - "Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/Alur-Metode-Usulan-Trajectory-Alignment.md"
  - "Eksperimen/Alur-Uji-Coba-Baseline-Gaur.canvas"
  - "Eksperimen/Alur-Uji-Coba-Baseline-Gaur.md"
tags:
  - todolist
  - plan-artifact
  - slides-gdrive-eksperimen
  - status/implemented
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-11-26, 15:39 WIB
> - **Topik Sesi:** Diagram Alur, Slide M01 & Arsitektur Google Drive
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `8d5600f1-ffdc-4ef7-9524-f172279ffbb0/move_baseline_flow_to_eksperimen_plan.md`
> - **Log Harian:** Daily Log: [[2026-11-26]] | Prompt History: [[Prompt-2026-11-26]]
> - **Pasangan Brief-Log:** [[BRIEF-2026-11-26-01-penyelarasan-progres-m01-dan-chapter1]]
> - **Catatan 09-todolist Terkait:** [[08-Task-Setup-GDrive-dan-Backup]], [[14-Task-Generate-Slides-Typst-dari-Naskah]]
> - **Folder Terkait:** `Catatan-Memori/Catatan-Memori-Logs/`, `Eksperimen/`, `Eksperimen/Alur-Uji-Coba-Baseline-Gaur.canvas/`, `Eksperimen/Alur-Uji-Coba-Baseline-Gaur.md/`
> - **Berkas Terkait:** `Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/Alur-Metode-Usulan-Trajectory-Alignment.md`, `Eksperimen/Alur-Uji-Coba-Baseline-Gaur.canvas`, `Eksperimen/Alur-Uji-Coba-Baseline-Gaur.md`
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Rencana Pemindahan `Alur-Uji-Coba-Baseline-Gaur` ke `05-Eksperimen/`

## Goal Description

**Rekomendasi: Ya, sebaiknya dipindahkan ke `05-Eksperimen/`.**

Alasan utamanya:
1. Seluruh dokumen implementasi & pengujian baseline (`03-Replikasi-Baseline-KNN-Gaur.md`, `04-Panduan-Pra-Training-DEAM-Baseline-Gaur.md`, `05-Panduan-Validasi-dan-Testing-Baseline-Gaur.md`, `06-Log-Training-Baseline-Gaur.md`) memang berada di `05-Eksperimen/`.
2. Diagram `Alur-Uji-Coba-Baseline-Gaur` lebih banyak memvisualisasikan **eksekusi kode & eksperimen lokal** (`run_experiment.py`, `run_quadrant_experiments.py`, `540` batch run, `98,11%` intra-song DEAM) ketimbang sekadar ringkasan paper.
3. Dengan dipindahkan, keempat diagram alur (`Alur-Uji-Coba-Baseline-Gaur`, `Alur-Metode-Usulan-Trajectory-Alignment`, `Alur-Evaluasi-Komparatif-dan-Ablasi`, `Alur-Blind-AB-Listening-Test`) berkumpul rapi di satu folder `05-Eksperimen/`.

---

## Proposed Changes

### `Catatan-Memori/Catatan-Memori-Logs/`
#### [MOVE] `04-Literatur-Review/Alur-Uji-Coba-Baseline-Gaur.md` $\to$ `05-Eksperimen/Alur-Uji-Coba-Baseline-Gaur.md`
#### [MOVE] `04-Literatur-Review/Alur-Uji-Coba-Baseline-Gaur.canvas` $\to$ `05-Eksperimen/Alur-Uji-Coba-Baseline-Gaur.canvas`

#### [MODIFY] [Alur-Metode-Usulan-Trajectory-Alignment.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/Alur-Metode-Usulan-Trajectory-Alignment.md)
- Memperbarui tautan `[[04-Literatur-Review/Alur-Uji-Coba-Baseline-Gaur.canvas]]` menjadi `[[Alur-Uji-Coba-Baseline-Gaur.canvas]]`.

---

## Verification Plan

### Automated Checks
- Verifikasi kedua file sudah ada di `05-Eksperimen/` dan tidak ada lagi di `04-Literatur-Review/`.
- Verifikasi tidak ada tautan rusak (`04-Literatur-Review/Alur-Uji-Coba-Baseline-Gaur`) di `Catatan-Memori-Logs/`.


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
