---
title: "Plan: Melengkapi `05_LITERATUR_DAN_REFERENSI` di Google Drive"
type: plan
date: 2026-11-26
time_wib: "18:06"
status: implemented
category: slides-gdrive-eksperimen
topic: "Diagram Alur, Slide M01 & Arsitektur Google Drive"
conversation_id: 8d5600f1-ffdc-4ef7-9524-f172279ffbb0
source_artifact: "8d5600f1-ffdc-4ef7-9524-f172279ffbb0/complete_05_literatur_drive_plan.md"
daily_log: "[[2026-11-26]]"
prompt_history: "[[Prompt-2026-11-26]]"
paired_artifacts:
  - "[[BRIEF-2026-11-26-01-penyelarasan-progres-m01-dan-chapter1]]"
related_todolist:
  - "[[08-Task-Setup-GDrive-dan-Backup]]"
  - "[[14-Task-Generate-Slides-Typst-dari-Naskah]]"
related_folders:
  - "google_workspace/"
  - "google_workspace/sync_drive_structure.py/"
  - "referensi/"
related_files:
  - "google_workspace/sync_drive_structure.py"
tags:
  - todolist
  - plan-artifact
  - slides-gdrive-eksperimen
  - status/implemented
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-11-26, 18:06 WIB
> - **Topik Sesi:** Diagram Alur, Slide M01 & Arsitektur Google Drive
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `8d5600f1-ffdc-4ef7-9524-f172279ffbb0/complete_05_literatur_drive_plan.md`
> - **Log Harian:** Daily Log: [[2026-11-26]] | Prompt History: [[Prompt-2026-11-26]]
> - **Pasangan Brief-Log:** [[BRIEF-2026-11-26-01-penyelarasan-progres-m01-dan-chapter1]]
> - **Catatan 09-todolist Terkait:** [[08-Task-Setup-GDrive-dan-Backup]], [[14-Task-Generate-Slides-Typst-dari-Naskah]]
> - **Folder Terkait:** `google_workspace/`, `google_workspace/sync_drive_structure.py/`, `referensi/`
> - **Berkas Terkait:** `google_workspace/sync_drive_structure.py`
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Plan: Melengkapi `05_LITERATUR_DAN_REFERENSI` di Google Drive

## Goal Description

Di Google Drive (`My Drive > Tugas Akhir > 05_LITERATUR_DAN_REFERENSI`), PDF artikel **`01` s.d. `21`** sudah tersedia. Empat (4) PDF terbaru dari `referensi/` belum terunggah:
1. `22_artikel_2024_REMAST Real-Time Emotion-Based Music Arrangement With Soft ...pdf`
2. `23_artikel_2024_Data-Driven Decoding of Russells Circumplex Model of Affect...pdf`
3. `24_artikel_2019_Ablation Studies in Artificial Neural Networks.pdf`
4. `25_artikel_2023_A Scalable Framework for Automatic Playlist Continuation on...pdf`

---

## Proposed Changes

### [`google_workspace/sync_drive_structure.py`](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/google_workspace/sync_drive_structure.py)
#### [MODIFY] `sync_drive_structure.py`
- Menambahkan langkah sinkronisasi **hanya file yang belum ada** (*skip-if-exists*) dari folder lokal `referensi/*.pdf` ke folder Drive `05_LITERATUR_DAN_REFERENSI`, sehingga ke-21 PDF yang sudah ada tidak diunggah ulang dan hanya PDF **`22`–`25`** yang diunggah.

---

## Verification Plan

### Automated Tests
```powershell
python "google_workspace\sync_drive_structure.py"
```
- Mengecek daftar file di `05_LITERATUR_DAN_REFERENSI` pada Google Drive setelah eksekusi dan memastikan jumlah PDF menjadi **25 file (`01`–`25`)**.


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
