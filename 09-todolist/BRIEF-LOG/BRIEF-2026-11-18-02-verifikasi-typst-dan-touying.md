---
title: "Walkthrough: Verifikasi Pengujian Typst & Touying di Folder `Slides/`"
type: brief-log
date: 2026-11-18
time_wib: "18:05"
status: implemented
category: slides
topic: "Setup Slide Typst & Touying"
conversation_id: f235c038-a0ad-4dee-a3d2-2bc78a3bd513
source_artifact: "f235c038-a0ad-4dee-a3d2-2bc78a3bd513/walkthrough.md"
daily_log: "[[2026-11-18]]"
prompt_history: "[[Prompt-2026-11-18]]"
paired_artifacts:
  - "[[PLAN-2026-11-18-02-plan-automasi-presentasi-sempro]]"
  - "[[PLAN-2026-11-18-03-plan-install-typst-touying]]"
  - "[[PLAN-2026-11-18-04-plan-anti-slop-typst-skill]]"
related_todolist:
  - "[[07-Task-Setup-Slide-Typst-Touying]]"
related_folders:
  - "Slides/"
  - "Slides/run_watch.ps1/"
  - "Slides/test_basic.typ/"
  - "Slides/test_slides.typ/"
related_files:
  - "Slides/run_watch.ps1"
  - "Slides/test_basic.typ"
  - "Slides/test_slides.typ"
tags:
  - todolist
  - brief-log
  - slides
  - status/implemented
---

> [!success] Metadata Brief / Walkthrough & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-11-18, 18:05 WIB
> - **Topik Sesi:** Setup Slide Typst & Touying
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `f235c038-a0ad-4dee-a3d2-2bc78a3bd513/walkthrough.md`
> - **Log Harian:** Daily Log: [[2026-11-18]] | Prompt History: [[Prompt-2026-11-18]]
> - **Pasangan Plan:** [[PLAN-2026-11-18-02-plan-automasi-presentasi-sempro]], [[PLAN-2026-11-18-03-plan-install-typst-touying]], [[PLAN-2026-11-18-04-plan-anti-slop-typst-skill]]
> - **Catatan 09-todolist Terkait:** [[07-Task-Setup-Slide-Typst-Touying]]
> - **Folder Terkait:** `Slides/`, `Slides/run_watch.ps1/`, `Slides/test_basic.typ/`, `Slides/test_slides.typ/`
> - **Berkas Terkait:** `Slides/run_watch.ps1`, `Slides/test_basic.typ`, `Slides/test_slides.typ`
> - **Navigasi:** [[00-Index-BRIEF-LOG]] | [[00-Index-PLAN]] | [[00-Index-Todolist]]

---

# Walkthrough: Verifikasi Pengujian Typst & Touying di Folder `Slides/`

Berkas pengujian dan verifikasi kompilasi slide presentasi telah selesai disiapkan dan diuji langsung pada lingkungan lokal.

---

## 🚀 Ringkasan Eksekusi & Status

1. **Typst Compiler:** Terverifikasi versi `0.15.1` aktif pada `D:\Typst\typst-x86_64-pc-windows-msvc\typst.exe`.
2. **Framework Touying:** Paket `@preview/touying:0.5.5` berhasil diunduh secara otomatis dari Typst Universe dan ter-cache di sistem.
3. **Kompilasi Sukses:** Dua berkas pengujian (`test_basic.typ` dan `test_slides.typ`) berhasil dikompilasi menjadi dokumen PDF vektor resolusi tinggi.

---

## 📂 Berkas yang Tersedia di `Slides/`

| Berkas | Deskripsi | Status Kompilasi |
| :--- | :--- | :--- |
| [test_slides.typ](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Slides/test_slides.typ) | Slide presentasi Touying (16:9, Metropolis Theme warna ITERA, formula matematika trajektori, layout 2 kolom). | ✅ Sukses (`test_slides.pdf` 37.6 KB) |
| [test_basic.typ](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Slides/test_basic.typ) | Dokumen pengujian fitur dasar Typst (heading, tabel, matematika format A4). | ✅ Sukses (`test_basic.pdf` 29.0 KB) |
| [run_watch.ps1](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Slides/run_watch.ps1) | Skrip PowerShell satu-klik untuk menjalankan *live auto-reload* (*watch mode*). | Siap Pakai |

---

## 💻 Cara Menggunakan Live Preview

Untuk melihat perubahan slide secara instan saat mengetik:

1. **Via Skrip PowerShell:**
   Jalankan di terminal:
   ```powershell
   cd Slides
   .\run_watch.ps1
   ```
2. **Via VS Code (dengan ekstensi Tinymist Typst):**
   Cukup buka [test_slides.typ](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Slides/test_slides.typ) di VS Code, lalu tekan kombinasi shortcut `Ctrl + K, V` atau klik ikon **Preview** di pojok kanan atas.


---

Navigasi: [[00-Index-BRIEF-LOG]] | [[00-Index-PLAN]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
