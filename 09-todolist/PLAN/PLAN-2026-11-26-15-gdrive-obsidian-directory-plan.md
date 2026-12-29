---
title: "Plan: Susunan Direktori Google Drive Mengikuti Struktur Obsidian (`Catatan-Memori-Logs`)"
type: plan
date: 2026-11-26
time_wib: "17:29"
status: implemented
category: slides-gdrive-eksperimen
topic: "Diagram Alur, Slide M01 & Arsitektur Google Drive"
conversation_id: 8d5600f1-ffdc-4ef7-9524-f172279ffbb0
source_artifact: "8d5600f1-ffdc-4ef7-9524-f172279ffbb0/gdrive_obsidian_directory_plan.md"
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
  - "Slides/"
  - "google_workspace/"
tags:
  - todolist
  - plan-artifact
  - slides-gdrive-eksperimen
  - status/implemented
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-11-26, 17:29 WIB
> - **Topik Sesi:** Diagram Alur, Slide M01 & Arsitektur Google Drive
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `8d5600f1-ffdc-4ef7-9524-f172279ffbb0/gdrive_obsidian_directory_plan.md`
> - **Log Harian:** Daily Log: [[2026-11-26]] | Prompt History: [[Prompt-2026-11-26]]
> - **Pasangan Brief-Log:** [[BRIEF-2026-11-26-01-penyelarasan-progres-m01-dan-chapter1]]
> - **Catatan 09-todolist Terkait:** [[08-Task-Setup-GDrive-dan-Backup]], [[14-Task-Generate-Slides-Typst-dari-Naskah]]
> - **Folder Terkait:** `Catatan-Memori/Catatan-Memori-Logs/`, `Eksperimen/`, `Slides/`, `google_workspace/`
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Plan: Susunan Direktori Google Drive Mengikuti Struktur Obsidian (`Catatan-Memori-Logs`)

## Goal Description

Saat ini `My Drive > Tugas Akhir` (`13i2Ww16FTgukID1djcfh5oTRfBqN7kb8`) hanya berisi 8 folder deliverables (`00_PORTAL_DOSEN_PEMBIMBING` s.d. `07_BACKUP_DAN_SNAPSHOTS`) dan cadangan Obsidian dalam bentuk `.zip`. Rencana ini menyusun sinkronisasi **struktur folder langsung** (bukan `.zip`) agar isi Google Drive mencerminkan struktur folder **Obsidian Vault** (`Catatan-Memori/Catatan-Memori-Logs/`) secara utuh.

---

## Struktur Direktori Target (14 Folder Utama, 177 File)

Sumber lokal: `Catatan-Memori/Catatan-Memori-Logs/` (mengecualikan `.obsidian/` dan `.git/`):

```text
08_OBSIDIAN_VAULT_LIVE/   (atau langsung di root Tugas Akhir — lihat Open Questions)
├── 00-Dashboard/         (5 file)
├── 01-Sprints/           (4 file)
├── 02-Daily-Logs/        (10 file)
├── 03-Bimbingan/         (5 file)
├── 04-Literatur-Review/  (54 file, termasuk Papers/ Tier 1–3 & jurnal as md/)
├── 05-Eksperimen/        (18 file, termasuk 4 Alur-*.canvas & Alur-*.md)
├── 06-Naskah-Draft/      (9 file, skenario 01 & 02)
├── 07-panduan-ta/        (11 file)
├── 08-Prompt-History/    (9 file)
├── 09-todolist/          (16 file, termasuk Phase 00 & Task 14)
├── 10-Slides/            (8 file, termasuk Progress/)
├── 11-Catatan-Belajar/   (4 file)
├── 12-tutorial-catatan/  (8 file)
└── 99-Templates/         (6 file)
```

---

## Open Questions (Pilih Penempatan di Google Drive)

> [!IMPORTANT]
> Pilih salah satu tata letak di dalam `My Drive > Tugas Akhir` (`13i2Ww16FTgukID1djcfh5oTRfBqN7kb8`):
> - **Opsi A (Disarankan — Rapi & Terpisah):** Membuat 1 folder baru **`08_OBSIDIAN_VAULT_LIVE`** di root `Tugas Akhir`, lalu meletakkan ke-14 folder Obsidian (`00-Dashboard` .. `99-Templates`) di dalamnya agar tidak bercampur dengan `00_PORTAL_DOSEN_PEMBIMBING` .. `07_BACKUP_DAN_SNAPSHOTS`.
> - **Opsi B (Langsung di Root `Tugas Akhir`):** Meletakkan ke-14 folder (`00-Dashboard` .. `99-Templates`) langsung di root `Tugas Akhir` sejajar dengan `00_PORTAL_DOSEN_PEMBIMBING` .. `07_BACKUP_DAN_SNAPSHOTS` (aturan *Zero Delete*: folder lama tetap dipertahankan).

---

## Proposed Changes

### `google_workspace/`
#### [NEW] `sync_obsidian_to_drive.py`
- Menggunakan helper `get_drive_service()`, `find_or_create_subfolder()`, dan `upload_or_update_file()` dari `sync_drive_structure.py`.
- Melakukan *recursive walk* pada `Catatan-Memori/Catatan-Memori-Logs/` (mengabaikan `.obsidian`, `.git`, `.trash`), membuat folder yang sesuai di Google Drive, serta mengunggah/memperbarui seluruh file `.md` dan `.canvas`.
- Mendukung flag `--dry-run` untuk audit daftar folder & file sebelum upload penuh.

---

## Verification Plan

### Automated Tests
1. Jalankan `--dry-run` terlebih dahulu:
   ```powershell
   python "google_workspace\sync_obsidian_to_drive.py" --dry-run
   ```
2. Setelah disetujui, jalankan upload penuh dan verifikasi jumlah folder/file yang terbuat di Drive `13i2Ww16FTgukID1djcfh5oTRfBqN7kb8`.


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
