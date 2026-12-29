---
title: "Rencana Implementasi ke `Slides/02-Progress/`"
type: plan
date: 2026-11-26
time_wib: "16:11"
status: implemented
category: slides-gdrive-eksperimen
topic: "Diagram Alur, Slide M01 & Arsitektur Google Drive"
conversation_id: 8d5600f1-ffdc-4ef7-9524-f172279ffbb0
source_artifact: "8d5600f1-ffdc-4ef7-9524-f172279ffbb0/implement_progress_slides_plan.md"
daily_log: "[[2026-11-26]]"
prompt_history: "[[Prompt-2026-11-26]]"
paired_artifacts:
  - "[[BRIEF-2026-11-26-01-penyelarasan-progres-m01-dan-chapter1]]"
related_todolist:
  - "[[08-Task-Setup-GDrive-dan-Backup]]"
  - "[[14-Task-Generate-Slides-Typst-dari-Naskah]]"
related_folders:
  - "Slides/"
  - "Slides/02-Progress/"
  - "Slides/metadata.toml/"
  - "Slides/templates/"
  - "proposal-penelitian-andryano-123140205/"
  - "proposal-penelitian-andryano-123140205/config/"
related_files:
  - "Slides/02-Progress/00-Template-Mingguan/template_mingguan.typ"
  - "Slides/02-Progress/02-Minggu-02-Fundamental-TA/progres_m02.typ"
  - "Slides/metadata.toml"
  - "Slides/templates/itera_theme.typ"
  - "proposal-penelitian-andryano-123140205/config/informations.tex"
tags:
  - todolist
  - plan-artifact
  - slides-gdrive-eksperimen
  - status/implemented
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-11-26, 16:11 WIB
> - **Topik Sesi:** Diagram Alur, Slide M01 & Arsitektur Google Drive
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `8d5600f1-ffdc-4ef7-9524-f172279ffbb0/implement_progress_slides_plan.md`
> - **Log Harian:** Daily Log: [[2026-11-26]] | Prompt History: [[Prompt-2026-11-26]]
> - **Pasangan Brief-Log:** [[BRIEF-2026-11-26-01-penyelarasan-progres-m01-dan-chapter1]]
> - **Catatan 09-todolist Terkait:** [[08-Task-Setup-GDrive-dan-Backup]], [[14-Task-Generate-Slides-Typst-dari-Naskah]]
> - **Folder Terkait:** `Slides/`, `Slides/02-Progress/`, `Slides/metadata.toml/`, `Slides/templates/`, `proposal-penelitian-andryano-123140205/`, `proposal-penelitian-andryano-123140205/config/`
> - **Berkas Terkait:** `Slides/02-Progress/00-Template-Mingguan/template_mingguan.typ`, `Slides/02-Progress/02-Minggu-02-Fundamental-TA/progres_m02.typ`, `Slides/metadata.toml`, `Slides/templates/itera_theme.typ`, `proposal-penelitian-andryano-123140205/config/informations.tex`
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Rencana Implementasi ke `Slides/02-Progress/`

## Goal Description

**Status: Aman & siap diimplementasikan.** Seluruh prasyarat sudah tersedia:
- `typst.exe` terdeteksi di `D:\Typst\typst-x86_64-pc-windows-msvc\typst.exe`.
- Aset eksperimen sudah ada di `Slides/assets/experiments/`.
- Template [`template_mingguan.typ`](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Slides/02-Progress/00-Template-Mingguan/template_mingguan.typ) & tema [`itera_theme.typ`](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Slides/templates/itera_theme.typ) siap pakai.

---

## Open Questions (Konfirmasi Singkat Sebelum Eksekusi)

> [!IMPORTANT]
> 1. **Metadata Mahasiswa & Pembimbing:** Di [`Slides/metadata.toml`](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Slides/metadata.toml) tertulis `Andryano Shevchenko Limbong` & `Ph.D.`, sedangkan di [`informations.tex`](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/config/informations.tex) tertulis `Andryano Kadarisman` & `M.Sc.`. Apakah `Slides/metadata.toml` cukup saya isi `research.title` + `research.stage = "Seminar Proposal"` saja dan pertahankan nama/gelar yang sudah ada di `metadata.toml`?
> 2. **Target File:** Apakah dibuat sebagai file baru `Slides/02-Progress/02-Minggu-02-Fundamental-TA/progres_m02.typ` (agar `progres_m01.typ` tetap utuh), atau langsung mengedit `progres_m01.typ`?

---

## Proposed Changes

### 1. `Slides/metadata.toml`
#### [MODIFY] [metadata.toml](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Slides/metadata.toml)
- Mengisi `research.title = "Mood-Arc Playlist Generation Berbasis Dynamic Mood Trajectory Menggunakan K-Nearest Neighbors dan Trajectory Alignment"` dan `research.stage = "Seminar Proposal"`.

### 2. `Slides/02-Progress/02-Minggu-02-Fundamental-TA/progres_m02.typ`
#### [NEW] `progres_m02.typ`
Menyusun dek **9 slide** terstruktur:
1. **Slide 1:** `#cover-slide` (Identitas & Judul)
2. **Slide 2 (`F0`):** Bedah Kata per Kata Judul TA (4 `#card-box`)
3. **Slide 3 (`F1`):** Urgency Industri (*skip rate* 37%), Kritik *Static-Point* Gaur, Fakta DEAM 98,11%, & *Research Gap*
4. **Slide 4 (`F2`):** Peta 1:1 (3 RM $\leftrightarrow$ 3 TP) + 7 Tameng *Scope*
5. **Slide 5 (`F3`):** DEAM 2 Hz + Pipeline 2-Tahap (*KNN* $K=20$ + *Dynamic Trajectory Alignment* & $\mathcal{BJC}$) + Replikasi vs Baru
6. **Slide 6 (`F4`):** Evaluasi, Uji Ablasi (ON vs OFF), *Blind A/B*, UU PDP 27/2022, & *Fallback Plan*
7. **Slide 7:** Matriks Status Progres (`DONE`, `IN_PROGRESS`, `BLOCKED`)
8. **Slide 8:** Bukti Empiris DEAM (`baseline_deam_traversal_plot.png` + ringkasan metrik)
9. **Slide 9:** Poin Konsultasi Dosen & Target Pekan Depan

---

## Verification Plan

### Automated Tests
```powershell
& "D:\Typst\typst-x86_64-pc-windows-msvc\typst.exe" compile --root "Slides" "Slides\02-Progress\02-Minggu-02-Fundamental-TA\progres_m02.typ" "Slides\02-Progress\02-Minggu-02-Fundamental-TA\progres_m02.pdf"
```

### Manual Verification
- Memastikan seluruh 9 halaman PDF terkompilasi tanpa *overflow* pada `#card-box` maupun Slide 1.


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
