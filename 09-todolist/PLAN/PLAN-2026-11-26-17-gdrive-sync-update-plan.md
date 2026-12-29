---
title: "Plan: Pembaruan Sinkronisasi Google Drive (Tanpa Zip Obsidian & Tanpa Re-Upload DEAM)"
type: plan
date: 2026-11-26
time_wib: "18:03"
status: implemented
category: slides-gdrive-eksperimen
topic: "Diagram Alur, Slide M01 & Arsitektur Google Drive"
conversation_id: 8d5600f1-ffdc-4ef7-9524-f172279ffbb0
source_artifact: "8d5600f1-ffdc-4ef7-9524-f172279ffbb0/gdrive_sync_update_plan.md"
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
  - "scripts/"
  - "scripts/backup_sync_gdrive.ps1/"
related_files:
  - "google_workspace/sync_drive_structure.py"
  - "scripts/backup_sync_gdrive.ps1"
tags:
  - todolist
  - plan-artifact
  - slides-gdrive-eksperimen
  - status/implemented
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-11-26, 18:03 WIB
> - **Topik Sesi:** Diagram Alur, Slide M01 & Arsitektur Google Drive
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `8d5600f1-ffdc-4ef7-9524-f172279ffbb0/gdrive_sync_update_plan.md`
> - **Log Harian:** Daily Log: [[2026-11-26]] | Prompt History: [[Prompt-2026-11-26]]
> - **Pasangan Brief-Log:** [[BRIEF-2026-11-26-01-penyelarasan-progres-m01-dan-chapter1]]
> - **Catatan 09-todolist Terkait:** [[08-Task-Setup-GDrive-dan-Backup]], [[14-Task-Generate-Slides-Typst-dari-Naskah]]
> - **Folder Terkait:** `google_workspace/`, `google_workspace/sync_drive_structure.py/`, `referensi/`, `scripts/`, `scripts/backup_sync_gdrive.ps1/`
> - **Berkas Terkait:** `google_workspace/sync_drive_structure.py`, `scripts/backup_sync_gdrive.ps1`
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Plan: Pembaruan Sinkronisasi Google Drive (Tanpa Zip Obsidian & Tanpa Re-Upload DEAM)

## Goal Description

Berdasarkan pemeriksaan langsung pada Google Drive `My Drive > Tugas Akhir` (`13i2Ww16FTgukID1djcfh5oTRfBqN7kb8`):
- `04_DATASET_DAN_FITUR` sudah berisi `DEAM`, namun belum memiliki manifest split (`split_summary.json`, `deam_train/val/test_manifest.csv`).
- `05_LITERATUR_DAN_REFERENSI` sudah berisi **21 PDF** (`01_artikel` s.d. `21_artikel`), sehingga hanya **4 PDF (`22`–`25`)** dari `referensi/` yang belum terunggah.
- `06_ADMINISTRASI_AKADEMIK` masih **kosong (`[]`)**.
- Zip cadangan Obsidian Vault tidak perlu dibuat/diunggah lagi karena sudah dikelola di GitHub.

---

## Proposed Changes

### 1. [`scripts/backup_sync_gdrive.ps1`](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/scripts/backup_sync_gdrive.ps1)
#### [MODIFY] `backup_sync_gdrive.ps1`
- Menambahkan parameter opsional `[switch]$IncludeObsidianZip` (default **non-aktif**, sehingga langkah `# 5. Snapshot Backup Obsidian Vault` dilewati).
- Menyalin `Proposal Pengajuan TA.pdf` ke `01_NASKAH_DAN_DRAF_BAB/01_Milestone_Final_PDF/`.
- Menyalin `deam_intra_song_stats.json` ke `03_EKSPERIMEN_DAN_METRIK/02_Tabel_Metrik_Benchmark/`.
- Menyalin `split_summary.json` & `deam_*_manifest.csv` ke `04_DATASET_DAN_FITUR/02_Split_Manifests/`.
- Menyalin seluruh `referensi/*.pdf` ke `05_LITERATUR_DAN_REFERENSI/` (agar `sync_drive_structure.py` melengkapi PDF yang belum ada di Drive).
- Menyalin seluruh berkas dari `dokumen-template-if/` ke `06_ADMINISTRASI_AKADEMIK/`.

---

### 2. [`google_workspace/sync_drive_structure.py`](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/google_workspace/sync_drive_structure.py)
#### [MODIFY] `sync_drive_structure.py`
- Menghapus langkah upload `07_BACKUP_DAN_SNAPSHOTS/Obsidian_Vault_Backups` secara default (hanya jalan jika argumen `--include-backup` diberikan).
- Menambahkan sinkronisasi **hanya file yang belum ada** (*skip-if-exists*) untuk `05_LITERATUR_DAN_REFERENSI` (sehingga 21 PDF lama tidak di-reupload, hanya melengkapi **PDF `22`–`25`**).
- Menambahkan sinkronisasi `04_DATASET_DAN_FITUR/02_Split_Manifests/` dan `06_ADMINISTRASI_AKADEMIK/`.

---

## Verification Plan

### Automated Tests
```powershell
powershell -File "scripts\backup_sync_gdrive.ps1"
python "google_workspace\sync_drive_structure.py"
```
- Memastikan output log menunjukkan:
  - Hanya 4 PDF baru (`22`–`25`) yang diunggah ke `05_LITERATUR_DAN_REFERENSI`.
  - `04_DATASET_DAN_FITUR/02_Split_Manifests` & `06_ADMINISTRASI_AKADEMIK` terisi lengkap.
  - Tidak ada zip Obsidian yang dibuat atau diunggah.


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
