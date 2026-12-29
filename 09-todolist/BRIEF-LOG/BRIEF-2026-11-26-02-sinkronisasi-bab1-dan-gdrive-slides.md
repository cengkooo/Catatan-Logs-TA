---
title: "Walkthrough — Sinkronisasi Bab I & Metadata Naskah"
type: brief-log
date: 2026-11-26
time_wib: "22:02"
status: implemented
category: slides-bimbingan
topic: "Sinkronisasi Bab 1-Slides & Email Bimbingan Pak Hafiz"
conversation_id: c53ac66a-36c8-49eb-ae5e-c4e73c1f11af
source_artifact: "c53ac66a-36c8-49eb-ae5e-c4e73c1f11af/walkthrough.md"
daily_log: "[[2026-11-26]]"
prompt_history: "[[Prompt-2026-11-26]]"
paired_artifacts:
  - "[[PLAN-2026-11-26-19-plan-sync-bab1-dan-slides]]"
  - "[[PLAN-2026-11-26-20-plan-gdrive-links-slides]]"
  - "[[PLAN-2026-11-26-21-plan-email-bimbingan-pak-hafiz]]"
  - "[[PLAN-2026-11-26-22-plan-highlight-links-slides]]"
related_todolist:
  - "[[14-Task-Generate-Slides-Typst-dari-Naskah]]"
  - "[[16-Task-Checklist-Dokumen-Bimbingan-Pak-Hafiz]]"
related_folders:
  - "Slides/"
  - "Slides/02-Progress/"
  - "Slides/metadata.toml/"
  - "proposal-penelitian-andryano-123140205/"
  - "proposal-penelitian-andryano-123140205/chapters/"
  - "proposal-penelitian-andryano-123140205/config/"
related_files:
  - "Slides/02-Progress/01-Minggu-01-Baseline-DEAM/progres_m01.typ"
  - "Slides/metadata.toml"
  - "proposal-penelitian-andryano-123140205/chapters/chapter-1.tex"
  - "proposal-penelitian-andryano-123140205/config/informations.tex"
tags:
  - todolist
  - brief-log
  - slides-bimbingan
  - status/implemented
---

> [!success] Metadata Brief / Walkthrough & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-11-26, 22:02 WIB
> - **Topik Sesi:** Sinkronisasi Bab 1-Slides & Email Bimbingan Pak Hafiz
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `c53ac66a-36c8-49eb-ae5e-c4e73c1f11af/walkthrough.md`
> - **Log Harian:** Daily Log: [[2026-11-26]] | Prompt History: [[Prompt-2026-11-26]]
> - **Pasangan Plan:** [[PLAN-2026-11-26-19-plan-sync-bab1-dan-slides]], [[PLAN-2026-11-26-20-plan-gdrive-links-slides]], [[PLAN-2026-11-26-21-plan-email-bimbingan-pak-hafiz]], [[PLAN-2026-11-26-22-plan-highlight-links-slides]]
> - **Catatan 09-todolist Terkait:** [[14-Task-Generate-Slides-Typst-dari-Naskah]], [[16-Task-Checklist-Dokumen-Bimbingan-Pak-Hafiz]]
> - **Folder Terkait:** `Slides/`, `Slides/02-Progress/`, `Slides/metadata.toml/`, `proposal-penelitian-andryano-123140205/`, `proposal-penelitian-andryano-123140205/chapters/`, `proposal-penelitian-andryano-123140205/config/`
> - **Berkas Terkait:** `Slides/02-Progress/01-Minggu-01-Baseline-DEAM/progres_m01.typ`, `Slides/metadata.toml`, `proposal-penelitian-andryano-123140205/chapters/chapter-1.tex`, `proposal-penelitian-andryano-123140205/config/informations.tex`
> - **Navigasi:** [[00-Index-BRIEF-LOG]] | [[00-Index-PLAN]] | [[00-Index-Todolist]]

---

# Walkthrough — Sinkronisasi Bab I & Metadata Naskah

## Perubahan yang Dilakukan

1. **Sinkronisasi Identitas Resmi pada [informations.tex](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/config/informations.tex):**
   - Mengubah `\theauthor` menjadi `Andryano Shevchenko Limbong` agar selaras dengan [metadata.toml](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Slides/metadata.toml).
   - Mengubah `\namadosbinga` menjadi `Hafiz Budi Firmansyah, S.Kom., M.Sc., Ph.D.`.

2. **Penyelarasan Bab I pada [chapter-1.tex](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/chapters/chapter-1.tex):**
   - **Baris 15 (Latar Belakang):** Menambahkan angka absolut `(1.768 dari 1.802 klip)` pada klaim `98,11%` lagu DEAM yang mengalami pergeseran emosi internal.
   - **Baris 39 (Tujuan 2):** Menyinggung peran uji ablasi secara kontekstual (`serta mengisolasi kontribusi penyelarasan trajektori melalui uji ablasi`) tanpa membebani Bab I dengan detail teknis Bab III.
   - **Baris 51 (Batasan 4):** Menambahkan rentang usia `berusia 19 hingga 25 tahun` agar konsisten dengan `chapter-3.tex` dan Slide F2.

## Verifikasi
- Kompilasi `latexmk -xelatex -interaction=nonstopmode thesis.tex` pada `proposal-penelitian-andryano-123140205/` selesai dengan `LATEXMK_EXIT=0`.
- `thesis.pdf` terbarui bersih (58 halaman, 736.306 bytes).

---

## Pembaruan Lanjutan: Tautan Google Drive di Slide M01

1. **Penambahan Tautan pada [progres_m01.typ](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Slides/02-Progress/01-Minggu-01-Baseline-DEAM/progres_m01.typ#L493-L517):**
   - Menambahkan tautan **Google Drive (Tugas Akhir — Main Folder)** (`https://drive.google.com/drive/folders/13i2Ww16FTgukID1djcfh5oTRfBqN7kb8`).
   - Menambahkan tautan **Google Drive Folder Referensi** (`https://drive.google.com/drive/folders/1KsatNJ9fv2baDMtoy7TWn9c9hPGoDUY5?usp=drive_link`).
   - Menyesuaikan ukuran teks menjadi `9.5pt` dan jarak vertikal `#v(0.04in)` agar seluruh 5 tautan muat di kartu `3.25in`.
2. **Verifikasi Kompilasi Typst:**
   - Kompilasi `typst.exe compile --root "Slides" "Slides\02-Progress\01-Minggu-01-Baseline-DEAM\progres_m01.typ" "Slides\02-Progress\01-Minggu-01-Baseline-DEAM\progres_m01.pdf"` selesai dengan `TYPST_EXIT=0`.



---

Navigasi: [[00-Index-BRIEF-LOG]] | [[00-Index-PLAN]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
