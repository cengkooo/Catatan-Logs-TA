---
title: "Rencana Desain Ulang 5 Tautan Mencolok di `progres_m01.typ`"
type: plan
date: 2026-11-26
time_wib: "22:09"
status: implemented
category: slides-bimbingan
topic: "Sinkronisasi Bab 1-Slides & Email Bimbingan Pak Hafiz"
conversation_id: c53ac66a-36c8-49eb-ae5e-c4e73c1f11af
source_artifact: "c53ac66a-36c8-49eb-ae5e-c4e73c1f11af/plan_highlight_links_slides.md"
daily_log: "[[2026-11-26]]"
prompt_history: "[[Prompt-2026-11-26]]"
paired_artifacts:
  - "[[BRIEF-2026-11-26-02-sinkronisasi-bab1-dan-gdrive-slides]]"
related_todolist:
  - "[[14-Task-Generate-Slides-Typst-dari-Naskah]]"
  - "[[16-Task-Checklist-Dokumen-Bimbingan-Pak-Hafiz]]"
related_folders:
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
> - **Tanggal & Waktu:** 2026-11-26, 22:09 WIB
> - **Topik Sesi:** Sinkronisasi Bab 1-Slides & Email Bimbingan Pak Hafiz
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `c53ac66a-36c8-49eb-ae5e-c4e73c1f11af/plan_highlight_links_slides.md`
> - **Log Harian:** Daily Log: [[2026-11-26]] | Prompt History: [[Prompt-2026-11-26]]
> - **Pasangan Brief-Log:** [[BRIEF-2026-11-26-02-sinkronisasi-bab1-dan-gdrive-slides]]
> - **Catatan 09-todolist Terkait:** [[14-Task-Generate-Slides-Typst-dari-Naskah]], [[16-Task-Checklist-Dokumen-Bimbingan-Pak-Hafiz]]
> - **Folder Terkait:** `Slides/`, `Slides/02-Progress/`
> - **Berkas Terkait:** `Slides/02-Progress/01-Minggu-01-Baseline-DEAM/progres_m01.typ`
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Rencana Desain Ulang 5 Tautan Mencolok di `progres_m01.typ`

## Goal Description
Membuat 5 tautan pada kartu **Tautan Repositori & Drive (Klik)** di [progres_m01.typ](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Slides/02-Progress/01-Minggu-01-Baseline-DEAM/progres_m01.typ#L493-L517) tampil jauh lebih mencolok dan langsung dikenali sebagai tombol tautan yang dapat diklik, tanpa keluar dari batas tinggi `card-box` (`3.25in`).

---

## Proposed Changes

### Slide Bimbingan M01 (`Slides/02-Progress/01-Minggu-01-Baseline-DEAM/`)
#### [MODIFY] [progres_m01.typ](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Slides/02-Progress/01-Minggu-01-Baseline-DEAM/progres_m01.typ)

1. Menambahkan helper lokal `link-pill` untuk merender setiap tautan sebagai baris tombol berbingkai (`radius: 5pt`, latar putih bersih di atas kartu lembut, *badge* kategori berwarna kontras, judul deskriptif tebal, teks URL berwarna biru hiperlink `#1d4ed8`, dan panah `↗`) yang seluruh areanya bisa diklik:
   - **GDRIVE UTAMA** (`clr-primary`) $\to$ *Tugas Akhir (Main Folder)*
   - **REFERENSI** (`clr-dark`) $\to$ *Folder Pustaka & Paper Primer*
   - **GITHUB** (`rgb("1e293b")`) $\to$ *Kode Baseline KNN (cengkooo)*
   - **DATASET** (`clr-success`) $\to$ *DEAM 1.802 Klip & Split 70/15/15*
   - **HASIL UJI** (`clr-warning`) $\to$ *540 Batch Run & Plot Traversal*

```typst
    #let link-pill(badge, label, url, badge-color: clr-primary) = {
      link(url)[
        #box(
          width: 100%,
          fill: clr-white,
          stroke: 1pt + badge-color,
          radius: 5pt,
          inset: (x: 8pt, y: 5pt),
        )[
          #grid(
            columns: (auto, 1fr, auto),
            gutter: 8pt,
            align: (left + horizon, left + horizon, right + horizon),
            box(
              fill: badge-color,
              radius: 3pt,
              inset: (x: 6pt, y: 3pt),
            )[#text(size: 8pt, weight: "bold", fill: clr-white)[#badge]],
            text(size: 9.5pt, weight: "bold", fill: rgb("1d4ed8"))[#underline[#label]],
            text(size: 11pt, weight: "bold", fill: badge-color)[↗],
          )
        ]
      ]
    }
```

2. Mengganti daftar teks biasa di dalam `card-box(title: "Tautan Repositori & Drive (Klik)", ...)` dengan 5 pemanggilan `link-pill(...)` berjarak `#v(0.05in)` sehingga total tinggi konten ~`2.3in` (muat aman di `height: 3.25in`).

---

## Verification Plan
### Automated Tests
1. Kompilasi ulang `progres_m01.typ` ke `progres_m01.pdf` via Typst CLI:
   ```powershell
   & "D:\Typst\typst-x86_64-pc-windows-msvc\typst.exe" compile --root "Slides" "Slides\02-Progress\01-Minggu-01-Baseline-DEAM\progres_m01.typ" "Slides\02-Progress\01-Minggu-01-Baseline-DEAM\progres_m01.pdf"
   ```
2. Verifikasi visual halaman Slide Tautan di `progres_m01.pdf` agar kelima tombol muat rapi tanpa *overflow* dan seluruh tautan dapat diklik.


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
