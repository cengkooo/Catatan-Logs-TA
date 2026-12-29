---
title: "Rencana Penambahan Tautan Google Drive ke Slide Presentasi (`progres_m01.typ`)"
type: plan
date: 2026-11-26
time_wib: "22:01"
status: implemented
category: slides-bimbingan
topic: "Sinkronisasi Bab 1-Slides & Email Bimbingan Pak Hafiz"
conversation_id: c53ac66a-36c8-49eb-ae5e-c4e73c1f11af
source_artifact: "c53ac66a-36c8-49eb-ae5e-c4e73c1f11af/plan_gdrive_links_slides.md"
daily_log: "[[2026-11-26]]"
prompt_history: "[[Prompt-2026-11-26]]"
paired_artifacts:
  - "[[BRIEF-2026-11-26-02-sinkronisasi-bab1-dan-gdrive-slides]]"
related_todolist:
  - "[[14-Task-Generate-Slides-Typst-dari-Naskah]]"
  - "[[16-Task-Checklist-Dokumen-Bimbingan-Pak-Hafiz]]"
related_folders:
  - "Eksperimen/"
  - "Slides/"
  - "Slides/02-Progress/"
related_files:
  - "Slides/02-Progress/01-Minggu-01-Baseline-DEAM/progres_m01.typ"
tags:
  - todolist
  - plan-artifact
  - slides-bimbingan
  - status/implemented
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-11-26, 22:01 WIB
> - **Topik Sesi:** Sinkronisasi Bab 1-Slides & Email Bimbingan Pak Hafiz
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `c53ac66a-36c8-49eb-ae5e-c4e73c1f11af/plan_gdrive_links_slides.md`
> - **Log Harian:** Daily Log: [[2026-11-26]] | Prompt History: [[Prompt-2026-11-26]]
> - **Pasangan Brief-Log:** [[BRIEF-2026-11-26-02-sinkronisasi-bab1-dan-gdrive-slides]]
> - **Catatan 09-todolist Terkait:** [[14-Task-Generate-Slides-Typst-dari-Naskah]], [[16-Task-Checklist-Dokumen-Bimbingan-Pak-Hafiz]]
> - **Folder Terkait:** `Eksperimen/`, `Slides/`, `Slides/02-Progress/`
> - **Berkas Terkait:** `Slides/02-Progress/01-Minggu-01-Baseline-DEAM/progres_m01.typ`
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Rencana Penambahan Tautan Google Drive ke Slide Presentasi (`progres_m01.typ`)

## Ringkasan Tujuan
Menambahkan dua tautan Google Drive ke kartu **Tautan Repositori & Drive (Klik)** pada [progres_m01.typ](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Slides/02-Progress/01-Minggu-01-Baseline-DEAM/progres_m01.typ#L493-L511):
1. **Google Drive Main Folder (Tugas Akhir):** `https://drive.google.com/drive/folders/13i2Ww16FTgukID1djcfh5oTRfBqN7kb8`
2. **Google Drive Folder Referensi:** `https://drive.google.com/drive/folders/1KsatNJ9fv2baDMtoy7TWn9c9hPGoDUY5?usp=drive_link`

---

## Proposed Changes

### Slide Bimbingan M01 (`Slides/02-Progress/01-Minggu-01-Baseline-DEAM/`)
#### [MODIFY] [progres_m01.typ](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Slides/02-Progress/01-Minggu-01-Baseline-DEAM/progres_m01.typ)

Menyesuaikan ukuran teks (`9.5pt`) dan spasi vertikal (`#v(0.04in)`) di dalam `card-box` ber-`height: 3.25in` agar ke-5 tautan (Main Folder Tugas Akhir, Referensi, Dataset DEAM, Hasil Eksperimen, dan GitHub Baseline) muat tanpa *overflow*:

```typst
    #card-box(
      title: "Tautan Repositori & Drive (Klik)",
      fill: rgb("f0fdf4"),
      stroke: 0.5pt + clr-success,
      height: 3.25in,
      inset: 0.14in,
      body: [
        #set text(size: 9.5pt)
        • *Google Drive (Tugas Akhir — Main Folder):* \
          #link("https://drive.google.com/drive/folders/13i2Ww16FTgukID1djcfh5oTRfBqN7kb8")[#underline[drive.google.com/.../13i2Ww16FTgukID1djcfh5oTRfBqN7kb8]]
        #v(0.04in)
        • *Google Drive Folder Referensi:* \
          #link("https://drive.google.com/drive/folders/1KsatNJ9fv2baDMtoy7TWn9c9hPGoDUY5?usp=drive_link")[#underline[drive.google.com/.../1KsatNJ9fv2baDMtoy7TWn9c9hPGoDUY5]]
        #v(0.04in)
        • *GitHub Kode Baseline:* \
          #link("https://github.com/cengkooo/Baseline-KNN-Gaur.git")[#underline[github.com/cengkooo/Baseline-KNN-Gaur.git]]
        #v(0.04in)
        • *Google Drive Dataset (DEAM & Split):* \
          #link("https://drive.google.com/drive/folders/1jiOMvVaDjdlCLDvy_2qIz6pk8mOO-xfP?usp=sharing")[#underline[drive.google.com/.../1jiOMvVaDjdlCLDvy\_2qIz6pk8mOO-xfP]]
        #v(0.04in)
        • *Google Drive Hasil Eksperimen:* \
          #link("https://drive.google.com/drive/folders/16d5HdYFWMFEEIKaS-MogHmxkDGvC1frA?usp=sharing")[#underline[drive.google.com/.../16d5HdYFWMFEEIKaS-MogHmxkDGvC1frA]]
      ]
    )
```

---

## Verification Plan
### Automated Tests
1. Kompilasi ulang `progres_m01.typ` menjadi `progres_m01.pdf` menggunakan Typst CLI:
   ```powershell
   & "D:\Typst\typst-x86_64-pc-windows-msvc\typst.exe" compile --root "Slides" "Slides\02-Progress\01-Minggu-01-Baseline-DEAM\progres_m01.typ" "Slides\02-Progress\01-Minggu-01-Baseline-DEAM\progres_m01.pdf"
   ```
2. Verifikasi seluruh 5 tautan dapat diklik dan tidak ada *overflow* pada halaman Slide Tautan Artefak.


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
