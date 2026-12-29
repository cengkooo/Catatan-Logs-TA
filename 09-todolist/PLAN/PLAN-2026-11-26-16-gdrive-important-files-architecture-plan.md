---
title: "Plan: Arsitektur Google Drive Khusus File Penting TA (Non-Duplikasi GitHub)"
type: plan
date: 2026-11-26
time_wib: "18:02"
status: implemented
category: slides-gdrive-eksperimen
topic: "Diagram Alur, Slide M01 & Arsitektur Google Drive"
conversation_id: 8d5600f1-ffdc-4ef7-9524-f172279ffbb0
source_artifact: "8d5600f1-ffdc-4ef7-9524-f172279ffbb0/gdrive_important_files_architecture_plan.md"
daily_log: "[[2026-11-26]]"
prompt_history: "[[Prompt-2026-11-26]]"
paired_artifacts:
  - "[[BRIEF-2026-11-26-01-penyelarasan-progres-m01-dan-chapter1]]"
related_todolist:
  - "[[08-Task-Setup-GDrive-dan-Backup]]"
  - "[[14-Task-Generate-Slides-Typst-dari-Naskah]]"
related_folders:
  - "GDrive_Sprint_1_Deliverables/"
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
> - **Tanggal & Waktu:** 2026-11-26, 18:02 WIB
> - **Topik Sesi:** Diagram Alur, Slide M01 & Arsitektur Google Drive
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `8d5600f1-ffdc-4ef7-9524-f172279ffbb0/gdrive_important_files_architecture_plan.md`
> - **Log Harian:** Daily Log: [[2026-11-26]] | Prompt History: [[Prompt-2026-11-26]]
> - **Pasangan Brief-Log:** [[BRIEF-2026-11-26-01-penyelarasan-progres-m01-dan-chapter1]]
> - **Catatan 09-todolist Terkait:** [[08-Task-Setup-GDrive-dan-Backup]], [[14-Task-Generate-Slides-Typst-dari-Naskah]]
> - **Folder Terkait:** `GDrive_Sprint_1_Deliverables/`, `google_workspace/`, `google_workspace/sync_drive_structure.py/`, `referensi/`, `scripts/`, `scripts/backup_sync_gdrive.ps1/`
> - **Berkas Terkait:** `google_workspace/sync_drive_structure.py`, `scripts/backup_sync_gdrive.ps1`
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Plan: Arsitektur Google Drive Khusus File Penting TA (Non-Duplikasi GitHub)

## Goal Description

Memisahkan peran **GitHub** dan **Google Drive** secara bersih:
- **GitHub:** Menyimpan teks & kode terversi (catatan `.md` Obsidian, LaTeX `.tex`, Typst `.typ`, kode Python `.py`, `.bib`).
- **Google Drive (`My Drive > Tugas Akhir` — `13i2Ww16FTgukID1djcfh5oTRfBqN7kb8`):** Menyimpan **file biner, dataset besar, PDF siap-baca dosen, 25 paper PDF, hasil eksperimen, dan berkas administrasi resmi IF ITERA** — tanpa menduplikasi catatan `.md` Obsidian atau zip backup vault.

---

## Susunan Direktori Google Drive yang Disarankan

```text
My Drive > Tugas Akhir (13i2Ww16FTgukID1djcfh5oTRfBqN7kb8)
│
├── 00_PORTAL_DOSEN_PEMBIMBING/        [Link Share ke Dosen: Anyone with link can view]
│   ├── 01_Bimbingan_Bab1_dan_Replikasi_Baseline_DEAM/
│   │   ├── Slide_Progres_M01_Baseline_DEAM_123140205.pdf
│   │   ├── Draf_Proposal_Bab1_Terbaru.pdf
│   │   └── Plot_Traversal_DEAM_Terbaru.png
│   ├── 02_Bimbingan_Bab2_dan_Sintesis_Literatur/
│   ├── 03_Bimbingan_Bab3_Desain_Pipeline_Trajectory/
│   └── 04_Bimbingan_Finalisasi_dan_ACC_Sempro/
│
├── 01_NASKAH_DAN_DRAF_BAB/
│   ├── Proposal_Pengajuan_TA.pdf      [Dari root: Proposal Pengajuan TA.pdf]
│   ├── thesis_sempro_latest.pdf       [58 halaman kompilasi terbaru]
│   └── Laporan_Turnitin_PDF/          [Hasil cek similarity <= 25%]
│
├── 02_SLIDES_PRESENTASI/
│   ├── 01_Slide_Sempro/               [sempro_slides.pdf]
│   └── 02_Slide_Progres_Mingguan/     [progres_m01.pdf]
│
├── 03_EKSPERIMEN_DAN_METRIK/
│   ├── 01_Visualisasi_Plot/           [baseline_deam_traversal_plot.png]
│   ├── 02_Tabel_Metrik_Benchmark/     [metrics_comparison_deam.csv, batch_quadrant_experiments_deam.csv, deam_intra_song_stats.json]
│   └── 03_Stimulus_Blind_AB/          [Klip audio 30s untuk user study pasca-Sempro]
│
├── 04_DATASET_DAN_FITUR/
│   ├── 01_DEAM_Corpus/                [DEAM.zip (1,32 GB) — terlalu besar untuk GitHub]
│   └── 02_Split_Manifests/            [split_summary.json, deam_train/val/test_manifest.csv]
│
├── 05_LITERATUR_DAN_REFERENSI/
│   └── 25_Paper_Primer_PDF/           [25 file PDF dari referensi/ (01 s.d. 25)]
│
├── 06_ADMINISTRASI_AKADEMIK/          [Dari dokumen-template-if/]
│   ├── KARTU KENDALI BIMBINGAN TUGAS AKHIR.docx
│   ├── FORM PERSETUJUAN SIDANG PROPOSAL DAN AKHIR.docx
│   ├── DAFTAR HADIR SEMINAR PROPOSAL.docx
│   ├── Surat Keterangan Cek Turnitin TA Mahasiwa.docx
│   ├── draft-deklarasi-ai.docx & lampiran-1-pernyataan-orisinalitas.docx
│   └── Bukti_Hadir_2_Sempro_Lain/     [Syarat daftar Sempro IF ITERA]
│
└── (Opsional) LOG.DRIVE, NOTULENSI BIMBINGAN, PERTANYAAN DOSEN, SEMPRO Sheet (tetap di root)
```

---

## Open Questions

> [!IMPORTANT]
> 1. **Upload `DEAM.zip` (`1,32 GB`) ke `04_DATASET_DAN_FITUR/01_DEAM_Corpus/`:** Karena ukurannya 1,32 GB, apakah Anda ingin mengunggahnya juga via skrip (butuh waktu beberapa menit) atau cukup manifest split + link download resmi DEAM?
> 2. **25 Paper PDF (`referensi/*.pdf`):** Apakah setuju seluruh 25 PDF diunggah ke `05_LITERATUR_DAN_REFERENSI/25_Paper_Primer_PDF/`?
> 3. **Zip Backup Obsidian (`07_BACKUP_DAN_SNAPSHOTS`):** Karena catatan Obsidian sudah ada di GitHub, apakah `backup_sync_gdrive.ps1` perlu dimatikan bagian zip Obsidian-nya agar tidak memakan kuota/waktu upload?

---

## Proposed Changes (Jika Disetujui)

### 1. [`scripts/backup_sync_gdrive.ps1`](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/scripts/backup_sync_gdrive.ps1)
- Menambahkan penyalinan otomatis ke staging `GDrive_Sprint_1_Deliverables/`:
  - `01_NASKAH_DAN_DRAF_BAB/` $\leftarrow$ `Proposal Pengajuan TA.pdf` & `thesis.pdf`
  - `03_EKSPERIMEN_DAN_METRIK/02_Tabel_Metrik_Benchmark/` $\leftarrow$ `deam_intra_song_stats.json`
  - `04_DATASET_DAN_FITUR/02_Split_Manifests/` $\leftarrow$ `split_summary.json` & `deam_*_manifest.csv`
  - `05_LITERATUR_DAN_REFERENSI/25_Paper_Primer_PDF/` $\leftarrow$ `referensi/*.pdf`
  - `06_ADMINISTRASI_AKADEMIK/` $\leftarrow$ `dokumen-template-if/*`
- Menjadikan zip Obsidian Vault opsional (flag `-IncludeObsidianZip`), default non-aktif karena sudah ada di GitHub.

### 2. [`google_workspace/sync_drive_structure.py`](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/google_workspace/sync_drive_structure.py)
- Memperluas sinkronisasi Drive agar juga mengunggah isi folder `04_DATASET_DAN_FITUR`, `05_LITERATUR_DAN_REFERENSI`, dan `06_ADMINISTRASI_AKADEMIK` (dengan aturan *Zero Delete*).

---

## Verification Plan
- `powershell -File "scripts\backup_sync_gdrive.ps1" -DryRun` memverifikasi daftar file biner, PDF, split, dan administrasi yang akan di-stage.
- `python "google_workspace\sync_drive_structure.py"` mengunggah seluruh folder penting ke `13i2Ww16FTgukID1djcfh5oTRfBqN7kb8` tanpa error.


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
