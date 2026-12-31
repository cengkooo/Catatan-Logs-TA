---
title: Master Dashboard Tugas Akhir
tags:
  - dashboard
  - overview
  - tugas-akhir
updated: 2026-12-31
---

# 🎯 Master Dashboard Tugas Akhir

> **Topik TA (LOCKED):** *Mood-Arc Playlist Generation Berbasis Dynamic Mood Trajectory Menggunakan K-Nearest Neighbors dan Trajectory Alignment*  
> **Mahasiswa:** Andryano Shevchenko Limbong (NIM: 123140205)  
> **Dosen Pembimbing:** Hafiz Budi Firmansyah, S.Kom., M.Sc., Ph.D.  
> **Spreadsheet Rujukan:** [Master Dashboard Sempro (Google Sheets)](https://docs.google.com/spreadsheets/d/1Iu5A5hGb0ZI4K9G48n8dv2W-SpkjMajS5go47I5D1cI)

> [!info] 📌 STATUS AKTIF (RESCHEDULE 27 DESEMBER 2026 — SPRINT PADAT 28 DES s.d. 3 JAN)
> - **Konteks Semester 8:** Tidak ada mata kuliah lain selain **TA 1 (Sempro)** dan **TA 2 (Semhas)**; izin pengambilan keduanya dalam satu semester sudah dikonfirmasi.
> - **Bimbingan #1 Selesai (Rab, 16 Des 2026):** Pak Hafiz mendukung penuh, menyetujui dataset DEAM aman dipakai, mendukung target Sempro Februari 2027, dan membuka bimbingan **daring maupun luring**.
> - **Target Fase A (Sempro / TA 1):** Daftar paling lambat **Senin, 25 Januari 2027** (target submit aman: **Jumat, 22 Jan**) · Sidang **Februari 2027**.
> - **Target Fase B (Riset & Semhas / TA 2):** Penelitian & eksperimen selesai paling lambat **Mei 2027** · Daftar Semhas **Selasa, 25 Mei 2027** · Sidang **Juni 2027**.
> - **Status Prasyarat Sempro:** Hadir Sempro mahasiswa lain **1/2** (sisa 1x) · Bimbingan TASYS **1/4** (sisa 3x: **Rab 6 Jan**, **13 Jan**, **20 Jan 2027**; slot 30 Des diliburkan).
> - **Environment Aktif:** Laptop `redmibook-cpu` (`LAPTOP-7PGINF7R`, i3-1115G4 CPU). `uv`, `ffmpeg`, `ruff`, `pytest`, `.env`, dan venv lokal dijadwalkan setup Senin 28 Des 2026.
> - **Peta Induk Aktif:** [[Roadmap-Sempro]] (rencana darurat lama [[EMERGENCY-SEMPRO]] sudah diarsipkan).

---

## ⚡ Navigasi Cepat Sprints (Semester 8)

| Sprint | Fase | Fokus Utama | Target Luaran | Window | Status |
| :--- | :---: | :--- | :--- | :--- | :--- |
| **[[Sprint-1-Bab1-EDA]]** | A (S1) | Bimbingan #1, Sinkron Bab III-Kode | Bimbingan #1 selesai (16 Des) + `trajectory_extractor.py` & Bab III sinkron | 12–27 Des 2026 | `DONE` |
| **[[Sprint-2-Bab2-Baseline]]** | A (S2) | Padat 7 Hari: Setup `redmibook-cpu`, Rombak Bab I–III, Sitasi ≥70%, Slide v1 | Env CPU siap + kode prasyarat beres + Bab I–III v1 + `metadata.tex` + Slide v1 | 28 Des 2026–4 Jan 2027 | `IN PROGRESS` |
| **[[Sprint-3-Bab3-Metodologi]]** | A (S3) | Bimbingan #2 & #3, Hadir Sempro 2/2, Uji Turnitin | Revisi Bab I–III tuntas + Turnitin ≤25% + 2x Hadir Sempro + TASYS 3/4 | 5–18 Jan 2027 | `TODO` |
| **[[Sprint-4-Final-Sidang]]** | A (S4–S5) | Bimbingan #4 (4/4 + ACC), Daftar Sempro, & Sidang Sempro | ACC (20 Jan) + Submit Sempro (max 25 Jan) + Sidang (Feb) | 19 Jan–28 Feb 2027 | `TODO` |
| **[[Sprint-5-Riset-Semhas]]** | B (T1–T4) | Riset Penuh, Blind A/B, Bab IV–V, & Daftar Semhas | 540 run + Ablasi + Blind A/B ($N\ge 30$) + Bab IV–V + Daftar 25 Mei | 1 Mar–25 Mei 2027 | `TODO` |
| **[[Sprint-6-Sidang-Semhas]]** | B (Sidang) | Sidang Semhas, Code Walkthrough, Revisi, & Open Data | Slide/Demo 15m + Code Walkthrough (10%) + Semhas Jun + Open Data | 26 Mei–Jul 2027 | `TODO` |

---

## 📌 To-Do List yang Belum Selesai (Otomatis via Dataview)

```dataview
TASK
WHERE !completed AND file.path != this.file.path
GROUP BY file.link
```

---

## 📚 Literatur Terbaru yang Selesai Direview

```dataview
TABLE author AS "Penulis", year AS "Tahun", dataset AS "Dataset", metode AS "Metode"
FROM #paper-review
SORT year DESC
LIMIT 5
```

---

## 🔗 Pusat Kendali & Folder Penting
- 📊 **Roadmap Master Semester 8:** [[Roadmap-Sempro]] | 🗓️ **Kalender Blok Tugas & Bimbingan:** [[Kalender-Blok-Semester-8]]
- 📦 **Arsip Jadwal Lama:** [[EMERGENCY-SEMPRO]] *(arsip November 2026, tidak berlaku)*
- 📋 **Sistem Eksekusi Modular:** [[00-Index-Todolist|09-Todolist (Panduan 5 Fase)]] | [[00-Index-PLAN|Arsip PLAN (98)]] | [[00-Index-BRIEF-LOG|Arsip BRIEF-LOG (33)]]
- 🌐 **Arsitektur Cloud Drive:** [[08-Task-Setup-GDrive-dan-Backup|SOP & Struktur Google Drive]]
- 💬 **Bimbingan Dosen:** [[01-Notulensi-Bimbingan|Notulensi-Bimbingan]] | [[02-Bank-Pertanyaan-Dosen|Bank-Pertanyaan-Dosen]] | [[03-Tracker-Prasyarat-Sempro|Tracker Prasyarat Sempro & TASYS]] | [[05-Mekanisme-dan-Persiapan-Email-Asistensi|Mekanisme & Email Asistensi]]
- 📖 **Literatur:** [[Matriks-Sintesis]] | [[Spreadsheet-Studi-Literatur]] | [[Spreadsheet-Penjelasan-Dataset]] | [[Kamus-Notasi-Glosarium]]
- 💡 **Catatan Belajar & Tech Stack:** [[00-Index-Catatan|11-Catatan-Belajar (Konsep, Tools, & Sintesis)]]
- 🔬 **Eksperimen:** [[01-Dataset-DEAM-dan-Eksplorasi|Dataset-DEAM]] | [[02-Formulasi-Ekstraksi-Trajectory|Ekstraksi-Trajectory]] | [[03-Replikasi-Baseline-KNN-Gaur|Replikasi-Baseline-KNN]] | [[06-Log-Training-Baseline-Gaur|Analisis Baseline Gaur]] | [[08-Blueprint-Arah-Penelitian-TA|Blueprint Arah TA]] | [[09-Peta-Kode-Code-Walkthrough|Peta Kode Walkthrough (Lampiran 4)]]
- ✍️ **Draf Naskah:** [[Bab-1-Pendahuluan]] | [[Bab-2-Tinjauan-Pustaka]] | [[Bab-3-Metodologi]] | [[Turnitin-Similarity-Ledger|Turnitin Similarity & Parafrase]]
- 💬 **Riwayat Prompt AI:** [[README|08-Prompt-History]] | [[Prompt-2026-12-31]] | [[Prompt-2026-12-30]] | [[Prompt-2026-12-29]] | [[Prompt-2026-12-28]] | [[Prompt-2026-12-27]]
- 📜 **Pedoman Resmi IF ITERA:** [[09-pedoman-ta-itera-lengkap|Buku Pedoman Lengkap]] | [[07-format-isi-naskah-ta|format-isi-ta]] | [[04b-cheatsheet-format-unesco|format-penulisan-unesco]] | [[08-checklist-dokumen-wajib|dokumen-wajib]]
- 📖 **Pusat Panduan & Tutorial:** [[00-Index-Tutorial|12-Tutorial-Catatan (Indeks Master Tutorial Vault)]] | [[08-SOP-Peraturan-Workflow-Bedah-Paper-dan-Highlight|SOP Bedah Paper & Highlight 5 Warna]]
- 🛠️ **Panduan Sistem & Tooling:** [[tutorial-catatan|Panduan Vault & Hotkeys]] | [[obsidian-connect-google|Integrasi Google Workspace]]

---

## ☁️ Google Drive Direct Hub
- 👨‍🏫 [Portal Khusus Dosen Pembimbing (View Only - Siap Kirim)](https://drive.google.com/drive/folders/1whfbLHNvW9IOjwj5CHuFqsYg13P3FhNq)
- 🌐 [Buka Folder Master Tugas Akhir di Google Drive](https://drive.google.com/drive/folders/13i2Ww16FTgukID1djcfh5oTRfBqN7kb8)
- 📊 [Master Dashboard Sempro (Google Sheets)](https://docs.google.com/spreadsheets/d/1Iu5A5hGb0ZI4K9G48n8dv2W-SpkjMajS5go47I5D1cI)
- 📚 [Spreadsheet Studi Literatur (20 Paper)](https://docs.google.com/spreadsheets/d/1rLIr500lLbXeltTCZLF58RETTJvEALd6SFic8OUHtUY)
- 📦 [Spreadsheet Penjelasan Dataset DEAM](https://docs.google.com/spreadsheets/d/1ydH6Cnd-DG08dG2ix7CgPogitx_rmPxgzt0NudJbRHk)
