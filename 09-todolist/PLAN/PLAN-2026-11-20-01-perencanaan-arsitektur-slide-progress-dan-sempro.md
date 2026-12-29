---
title: "Implementation Plan — Standardisasi Arsitektur Slides (Sempro & Progres Mingguan)"
type: plan
date: 2026-11-20
time_wib: "13:27"
status: implemented
category: slides
topic: "Arsitektur Slides & Jembatan Memori"
conversation_id: 4df68885-e4b5-4a0d-86e6-7781fad15b97
source_artifact: "4df68885-e4b5-4a0d-86e6-7781fad15b97/perencanaan_arsitektur_slide_progress_dan_sempro.md"
daily_log: "[[2026-11-20]]"
prompt_history: "[[Prompt-2026-11-20]]"
paired_artifacts:
  - "[[BRIEF-2026-11-20-01-arsitektur-slides-dan-jembatan-memori]]"
related_todolist:
  - "[[07-Task-Setup-Slide-Typst-Touying]]"
  - "[[14-Task-Generate-Slides-Typst-dari-Naskah]]"
related_folders:
  - "Catatan-Memori/Catatan-Memori-Logs/"
  - "Catatan-Memori/Catatan-Memori-Logs/10-Slides/"
  - "Catatan-Memori/Catatan-Memori-Logs/99-Templates/"
  - "Eksperimen/"
  - "Slides/"
  - "Slides/01-Sempro/"
  - "Slides/02-Progress/"
  - "Slides/templates/"
related_files:
  - "Catatan-Memori/Catatan-Memori-Logs/10-Slides/00-Index-Slides-Engine.md"
  - "Catatan-Memori/Catatan-Memori-Logs/99-Templates/Template-Slide-Bimbingan-Mingguan.md"
  - "Slides/01-Sempro/run_watch.ps1"
  - "Slides/01-Sempro/sempro_slides.typ"
  - "Slides/02-Progress/00-Template-Mingguan/template_mingguan.typ"
  - "Slides/02-Progress/01-Minggu-01/progres_m01.typ"
  - "Slides/02-Progress/run_watch.ps1"
  - "Slides/templates/itera_theme.typ"
tags:
  - todolist
  - plan-artifact
  - slides
  - status/implemented
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-11-20, 13:27 WIB
> - **Topik Sesi:** Arsitektur Slides & Jembatan Memori
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `4df68885-e4b5-4a0d-86e6-7781fad15b97/perencanaan_arsitektur_slide_progress_dan_sempro.md`
> - **Log Harian:** Daily Log: [[2026-11-20]] | Prompt History: [[Prompt-2026-11-20]]
> - **Pasangan Brief-Log:** [[BRIEF-2026-11-20-01-arsitektur-slides-dan-jembatan-memori]]
> - **Catatan 09-todolist Terkait:** [[07-Task-Setup-Slide-Typst-Touying]], [[14-Task-Generate-Slides-Typst-dari-Naskah]]
> - **Folder Terkait:** `Catatan-Memori/Catatan-Memori-Logs/`, `Catatan-Memori/Catatan-Memori-Logs/10-Slides/`, `Catatan-Memori/Catatan-Memori-Logs/99-Templates/`, `Eksperimen/`, `Slides/`, `Slides/01-Sempro/`, `Slides/02-Progress/`, `Slides/templates/`
> - **Berkas Terkait:** `Catatan-Memori/Catatan-Memori-Logs/10-Slides/00-Index-Slides-Engine.md`, `Catatan-Memori/Catatan-Memori-Logs/99-Templates/Template-Slide-Bimbingan-Mingguan.md`, `Slides/01-Sempro/run_watch.ps1`, `Slides/01-Sempro/sempro_slides.typ`, `Slides/02-Progress/00-Template-Mingguan/template_mingguan.typ`, `Slides/02-Progress/01-Minggu-01/progres_m01.typ`, `Slides/02-Progress/run_watch.ps1`, `Slides/templates/itera_theme.typ`
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Implementation Plan — Standardisasi Arsitektur Slides (Sempro & Progres Mingguan)

Membangun arsitektur repositori presentasi yang terpadu, bersih, dan modular di dalam folder `Slides/` dan sinkron dengan `Catatan-Memori/Catatan-Memori-Logs/`. Arsitektur ini menggunakan satu tema Typst bersama (*shared institutional theme*) berstandar **Teknik Informatika ITERA Bentuk 1 (Penelitian Konvensional)** dengan konvensi penamaan folder bernomor urut (**`01-bla bla bla`**) dan pencantuman **tanggal pembuatan** yang presisi pada setiap slide:
1. **Slide Milestone Formal (`01-Sempro/`):** Seminar Proposal (Sempro), Seminar Hasil (Semhas), dan Sidang Akhir (10–14 slide terstruktur ketat).
2. **Slide Progres Mingguan (`02-Progress/`):** Laporan berkala sesi bimbingan dengan Dosen Pembimbing (dibagi per folder `01-Minggu-01/`, `02-Minggu-02/`, dst.) memuat tanggal pembuatan, tanggal sesi, matriks capaian, dan bukti eksperimen.

Output kompilasi **murni `.typ` dan `.pdf`** tanpa ekspor gambar perantara (PNG/JPEG).

---

## User Review Required

> [!IMPORTANT]
> **Konvensi Penamaan Folder & Tanggal (Disepakati):**
> - Folder disusun menggunakan prefiks angka urut dua digit (`01-Sempro/`, `02-Progress/01-Minggu-01/`, dst.) agar urutan tampil rapi dan selaras dengan pola `Catatan-Memori-Logs/`.
> - Setiap slide memuat **Tanggal Pembuatan** (*Creation Date*) dan **Tanggal Pertemuan/Bimbingan** (*Meeting Date*) di slide cover serta running footer.

---

## Proposed Changes

```mermaid
graph TD
    subgraph CoreEngine["Shared Theme Layer (Slides/templates/)"]
        TH["itera_theme.typ<br/>(Palet Navy-Blue ITERA, Logo Header, Footer IF25-40033, Date Engine)"]
    end

    subgraph FormalSlides["01-Sempro (Slides/01-Sempro/)"]
        SP["sempro_slides.typ<br/>(14 Slide Bentuk 1 + Tanggal)"] --> SP_PDF["sempro_slides.pdf"]
    end

    subgraph WeeklyProgress["02-Progress (Slides/02-Progress/)"]
        WT["00-Template-Mingguan/template_mingguan.typ"]
        W1["01-Minggu-01/progres_m01.typ<br/>(Tgl Pembuatan & Matriks)"] --> W1_PDF["progres_m01.pdf"]
        W2["02-Minggu-02/progres_m02.typ"] --> W2_PDF["progres_m02.pdf"]
    end

    TH --> SP
    TH --> WT
    WT -.->|Duplikasi per pekan| W1
    WT -.->|Duplikasi per pekan| W2
```

---

### Struktur Direktori Lengkap (`Slides/`)

```text
Slides/
├── assets/                                 # Aset visual & logo resmi ITERA
│   ├── logo_itera.png                      # [Sudah diekstrak]
│   ├── lambang_segitiga_itera.png          # [Sudah diekstrak]
│   ├── logo_diktisaintek.png               # [Sudah diekstrak]
│   └── ornamen_segitiga_itera.png          # [Sudah diekstrak]
│
├── templates/                              # Shared Styling Engine
│   └── itera_theme.typ                     # Master Touying theme + Tanggal Generator
│
├── 00-Drafts/                              # Arsip berkas uji coba lama
│   ├── test_basic.typ & .pdf
│   └── test_slides.typ & .pdf
│
├── 01-Sempro/                              # 🎓 MILESTONE SEMINAR PROPOSAL
│   ├── sempro_slides.typ                   # Kode 14 slide formal
│   ├── sempro_slides.pdf                   # Output PDF siap presentasi
│   └── run_watch.ps1                       # Watcher otomatis Sempro
│
├── 02-Progress/                            # 📅 LAPORAN PROGRES MINGGUAN
│   ├── 00-Template-Mingguan/               # Cetak biru mingguan
│   │   └── template_mingguan.typ
│   ├── 01-Minggu-01/                       # Progres Pekan 1
│   │   ├── progres_m01.typ
│   │   └── progres_m01.pdf
│   ├── 02-Minggu-02/                       # Progres Pekan 2 (siap pakai)
│   └── run_watch.ps1                       # Watcher fleksibel untuk progres mingguan
│
└── run_watch.ps1                           # Root launcher cepat
```

---

### Shared Templates & Assets (`Slides/`)

#### [NEW] `Slides/templates/itera_theme.typ`
Modul utama tema Typst (Touying framework):
- Rasio 16:9, palet warna institusional: Navy ITERA (`#1F2A4A`), Royal Blue (`#4660A3`), Slate (`#EDEFF6`).
- **Integrasi Tanggal & Metadata:**
  - Fungsi parameter: `created-date: "YYYY-MM-DD"`, `meeting-date: "YYYY-MM-DD"`.
  - Format tampilan otomatis: *"Dibuat: 20 November 2026 | Sesi Bimbingan: 22 November 2026"*.
  - Ditampilkan elegan pada Cover Slide dan running footer halaman.
- Komponen visual siap pakai:
  - `status-badge(status)`: Penanda status tugas (🟢 Selesai / 🟡 In Progress / 🔴 Terkendala).
  - `kpi-card(title, value, subtext)`: Kotak metrik eksperimen (e.g., durasi, sampling 2 Hz, error margin).
  - `agenda-box(...)` & `discussion-card(...)`: Format konsultasi masalah & rekomendasi alternatif ke dosen.

---

### Milestone Presentasi Formal (`Slides/01-Sempro/`)

#### [NEW] `Slides/01-Sempro/sempro_slides.typ`
Implementasi slide presentasi Seminar Proposal 14 slide mematuhi panduan [Templat_Presentasi_TA_Bentuk1_Penelitian_Konvensional.pptx](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/dokumen-template-if/Templat_Presentasi_TA_Bentuk1_Penelitian_Konvensional.pptx):
- Menampilkan tanggal penyusunan proposal pada slide cover.
- 14 Slide terstruktur: Cover, Latar Belakang Kesenjangan, Penelitian Terdahulu SOTA 3 Paper, Rumusan Masalah 1-to-1 Tujuan, Metodologi (Data, Metode, Evaluasi + Diagram Alur), Elaborasi Tahap 1 & 2, Jadwal 3 Semester Aktif, Penutup Q&A.

#### [NEW] `Slides/01-Sempro/run_watch.ps1`
Skrip live-compile khusus untuk slide Sempro.

---

### Laporan Progres Mingguan (`Slides/02-Progress/`)

#### [NEW] `Slides/02-Progress/00-Template-Mingguan/template_mingguan.typ`
Cetak biru master 4–5 slide bimbingan mingguan:
- **Slide 1: Cover & Snapshot Pekan Ini**
  - Identitas, Minggu Ke-X, **Tanggal Pembuatan**, **Tanggal Pertemuan Bimbingan**, dan Ringkasan 3 poin capaian utama.
- **Slide 2: Matriks Progres (Target vs Realisasi)**
  - Tiga kolom terstruktur: 🟢 *Done*, 🟡 *In Progress*, 🔴 *Blocked*.
- **Slide 3: Bukti Teknis / Eksperimen (*Deep-Dive*)**
  - Visualisasi grafik data, rumus interpolasi, atau potongan kode algoritma.
- **Slide 4: Kendala & Usulan Solusi (Diskusi Bimbingan)**
  - Masalah teknis + usulan solusi opsi A vs opsi B.
- **Slide 5: Rencana Kerja Pekan Depan (*Next Week Action Items*)**
  - Rencana 7 hari ke depan + perkiraan tanggal bimbingan berikutnya.

#### [NEW] `Slides/02-Progress/01-Minggu-01/progres_m01.typ`
Instansiasi laporan progres minggu pertama (contoh: *Eksplorasi Dataset DEAM & Replikasi Baseline*) lengkap dengan tanggal pembuatan.

#### [NEW] `Slides/02-Progress/run_watch.ps1`
Skrip pemantau bimbingan mingguan yang menerima parameter folder minggu yang sedang dikerjakan.

---

### Sinkronisasi Memori Obsidian (`Catatan-Memori/`)

#### [NEW] `Catatan-Memori/Catatan-Memori-Logs/99-Templates/Template-Slide-Bimbingan-Mingguan.md`
Templat catatan di Obsidian untuk merancang naskah bimbingan mingguan sebelum dikompilasi ke Typst.

#### [MODIFY] `Catatan-Memori/Catatan-Memori-Logs/10-Slides/00-Index-Slides-Engine.md`
Memutakhirkan peta modul slide agar mencerminkan penomoran folder `01-Sempro` dan `02-Progress`.

---

## Verification Plan

### Automated Verification
```powershell
# 1. Kompilasi Master Theme & Sempro
& "D:\Typst\typst-x86_64-pc-windows-msvc\typst.exe" compile "Slides\01-Sempro\sempro_slides.typ" "Slides\01-Sempro\sempro_slides.pdf"

# 2. Kompilasi Template Mingguan
& "D:\Typst\typst-x86_64-pc-windows-msvc\typst.exe" compile "Slides\02-Progress\00-Template-Mingguan\template_mingguan.typ" "Slides\02-Progress\00-Template-Mingguan\template_mingguan.pdf"

# 3. Kompilasi Progres Minggu-01
& "D:\Typst\typst-x86_64-pc-windows-msvc\typst.exe" compile "Slides\02-Progress\01-Minggu-01\progres_m01.typ" "Slides\02-Progress\01-Minggu-01\progres_m01.pdf"
```

### Manual Verification
1. Verifikasi bahwa tanggal pembuatan dan tanggal pertemuan bimbingan tercetak jelas pada cover dan footer slide.
2. Periksa keseragaman estetika warna biru ITERA dan ketajaman logo resmi.
3. Pastikan tidak ada halaman overflow pada output PDF.

---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
