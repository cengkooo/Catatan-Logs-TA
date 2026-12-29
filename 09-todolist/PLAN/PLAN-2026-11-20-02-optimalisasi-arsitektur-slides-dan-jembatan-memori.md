---
title: "Implementation Plan — Optimalisasi Arsitektur Slides & Jembatan Memori (Obsidian $\\leftrightarrow$ Code)"
type: plan
date: 2026-11-20
time_wib: "13:50"
status: implemented
category: slides
topic: "Arsitektur Slides & Jembatan Memori"
conversation_id: 4df68885-e4b5-4a0d-86e6-7781fad15b97
source_artifact: "4df68885-e4b5-4a0d-86e6-7781fad15b97/optimalisasi_arsitektur_slides_dan_jembatan_memori.md"
daily_log: "[[2026-11-20]]"
prompt_history: "[[Prompt-2026-11-20]]"
paired_artifacts:
  - "[[BRIEF-2026-11-20-01-arsitektur-slides-dan-jembatan-memori]]"
related_todolist:
  - "[[07-Task-Setup-Slide-Typst-Touying]]"
  - "[[14-Task-Generate-Slides-Typst-dari-Naskah]]"
related_folders:
  - "Catatan-Memori/Catatan-Memori-Logs/"
  - "EXPERIMENT/"
  - "EXPERIMENT/Code/"
  - "Eksperimen/"
  - "Eksperimen/1_TRAIN_BASELINE.md/"
  - "Slides/"
  - "Slides/00-Index-Slides-Engine.md/"
  - "Slides/01-Sempro/"
  - "Slides/02-Progress/"
  - "Slides/assets/"
  - "Slides/scripts/"
  - "Slides/templates/"
related_files:
  - "Catatan-Memori/Catatan-Memori-Logs/10-Slides/00-Index-Slides-Engine.md"
  - "Catatan-Memori/Catatan-Memori-Logs/10-Slides/02-Master-Blueprint-Slide-Sempro.md"
  - "EXPERIMENT/Code"
  - "EXPERIMENT/Code/baseline_gaur/src/stage1_knn.py"
  - "Eksperimen/1_TRAIN_BASELINE.md"
  - "Slides/00-Index-Slides-Engine.md"
  - "Slides/01-Sempro/sempro_slides.typ"
  - "Slides/02-Progress/01-Minggu-01-Baseline-DEAM/progres_m01.typ"
  - "Slides/assets/experiments/baseline_deam_traversal_plot.png"
  - "Slides/scripts/sync_experiment_assets.ps1"
  - "Slides/templates/itera_theme.typ"
tags:
  - todolist
  - plan-artifact
  - slides
  - status/implemented
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-11-20, 13:50 WIB
> - **Topik Sesi:** Arsitektur Slides & Jembatan Memori
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `4df68885-e4b5-4a0d-86e6-7781fad15b97/optimalisasi_arsitektur_slides_dan_jembatan_memori.md`
> - **Log Harian:** Daily Log: [[2026-11-20]] | Prompt History: [[Prompt-2026-11-20]]
> - **Pasangan Brief-Log:** [[BRIEF-2026-11-20-01-arsitektur-slides-dan-jembatan-memori]]
> - **Catatan 09-todolist Terkait:** [[07-Task-Setup-Slide-Typst-Touying]], [[14-Task-Generate-Slides-Typst-dari-Naskah]]
> - **Folder Terkait:** `Catatan-Memori/Catatan-Memori-Logs/`, `EXPERIMENT/`, `EXPERIMENT/Code/`, `Eksperimen/`, `Eksperimen/1_TRAIN_BASELINE.md/`, `Slides/`, `Slides/00-Index-Slides-Engine.md/`, `Slides/01-Sempro/`, `Slides/02-Progress/`, `Slides/assets/`, `Slides/scripts/`, `Slides/templates/`
> - **Berkas Terkait:** `Catatan-Memori/Catatan-Memori-Logs/10-Slides/00-Index-Slides-Engine.md`, `Catatan-Memori/Catatan-Memori-Logs/10-Slides/02-Master-Blueprint-Slide-Sempro.md`, `EXPERIMENT/Code`, `EXPERIMENT/Code/baseline_gaur/src/stage1_knn.py`, `Eksperimen/1_TRAIN_BASELINE.md`, `Slides/00-Index-Slides-Engine.md`, `Slides/01-Sempro/sempro_slides.typ`, `Slides/02-Progress/01-Minggu-01-Baseline-DEAM/progres_m01.typ` (+3 lainnya di frontmatter)
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Implementation Plan — Optimalisasi Arsitektur Slides & Jembatan Memori (Obsidian $\leftrightarrow$ Code)

## Goal Description
Mengevaluasi secara kritis susunan folder di `Slides/` dan merancang arsitektur optimal yang tidak hanya rapi, melainkan bertindak sebagai **jembatan memori dua arah (*bi-directional recall bridge*)** antara:
1. **Catatan-Memori (Obsidian Vault):** Ruang konseptual (landasan teori, tinjauan literatur di `04-Literatur-Review`, notulensi bimbingan di `03-Bimbingan`, dan naskah blueprint di `10-Slides`).
2. **EXPERIMENT/Code (Lab & Implementasi Teknis):** Ruang eksekusi kode (pipeline 2-tahap di `baseline_gaur/src/`, data anotasi DEAM, metrik `metrics.py`, dan plot grafik di `experiments/results/`).
3. **Slides (Panggung Presentasi):** Media pembuktian ilmiah untuk Sempro, Semhas, Sidang Akhir, dan Bimbingan Mingguan yang siap menghadapi sesi **Code Walkthrough (Bobot 10% Sidang ITERA)**.

Kondisi saat ini: **BELUM OPTIMAL** karena `Slides/` masih terisolasi (flat), tidak memiliki penanda penelusuran (*traceability tags*), dan aset grafik hasil eksperimen belum terintegrasi secara semantik.

---

## User Review Required

> [!IMPORTANT]
> **Integrasi Aset Grafik Eksperimen (`Slides/assets/experiments/`):**
> Grafik hasil running kode (seperti `baseline_deam_traversal_plot.png` dan tabel CSV metrik) dari `EXPERIMENT/Code/baseline_gaur/experiments/results/` akan dihubungkan ke `Slides/assets/experiments/`. Dengan demikian, slide dapat langsung menampilkan bukti eksperimen asli tanpa duplikasi manual yang berantakan.

> [!NOTE]
> **Protokol Traceability Tag di Setiap Slide Typst:**
> Setiap slide dalam naskah Typst akan dilengkapi blok komentar metadata:
> ```typst
> // 🔗 Obsidian: [[05-Eksperimen/1_TRAIN_BASELINE.md]]
> // 💻 Code:     EXPERIMENT/Code/baseline_gaur/src/stage1_knn.py
> // 📊 Artifact: Slides/assets/experiments/baseline_deam_traversal_plot.png
> // 🎯 Q&A Ammo: [[03-Bimbingan/Bank-Pertanyaan-Dosen.md#Q12]]
> ```
> Saat presentasi atau bimbingan, Anda atau AI agent dapat merecall latar belakang rumus, letak file Python, dan amunisi tangkisan pertanyaan dosen dalam 3 detik.

---

## Open Questions

1. **Sinkronisasi Hasil Plot:** Apakah Anda ingin plot grafik eksperimen dari `EXPERIMENT/Code/.../results/` disalin otomatis via skrip sync PowerShell (`sync_experiment_assets.ps1`) atau dibuatkan pintasan (*relative reference*) langsung dari kode Typst? *(Disarankan: Skrip sync agar folder Slides tetap mandiri/self-contained saat dipindah/di-zip).*
2. **Pembersihan Root `Slides/`:** Apakah berkas `test_basic.*`, `test_slides.*`, dan `testing_template_slides.*` dipindahkan sekarang ke `Slides/00-Drafts/`?

---

## Proposed Changes

```mermaid
graph TD
    subgraph BRAIN["🧠 Catatan-Memori (Obsidian)"]
        OB1["03-Bimbingan/Notulensi-Bimbingan.md"]
        OB2["05-Eksperimen/1_TRAIN_BASELINE.md"]
        OB3["10-Slides/00-Index-Slides-Engine.md<br/>(Matriks Silang Slide ↔ Catatan ↔ Kode)"]
    end

    subgraph LAB["🔬 EXPERIMENT/Code (Python/CUDA)"]
        C1["baseline_gaur/src/stage1_knn.py"]
        C2["baseline_gaur/src/metrics.py"]
        C3["baseline_gaur/experiments/results/<br/>(baseline_deam_traversal_plot.png)"]
    end

    subgraph SLIDES["📽️ Slides/ (Typst Presentation Engine)"]
        TH["templates/itera_theme.typ<br/>(Branding ITERA Bentuk 1)"]
        AS["assets/experiments/<br/>(Synced Visual Evidence)"]
        S1["01-Sempro/sempro_slides.typ<br/>(14 Slide + Traceability Tags)"]
        S2["02-Progress/01-Minggu-01/<br/>(Laporan Bimbingan Mingguan)"]
    end

    OB2 -.->|Dasar Teori & Argumen| S1
    C1 -.->|Code Walkthrough Ref| S1
    C3 -->|Sync Visual| AS
    AS --> S1
    AS --> S2
    OB3 -->|Index Navigasi| S1
```

---

### Restrukturisasi & Standardisasi Folder `Slides/`

```text
Slides/
├── assets/
│   ├── branding/                      # Logo resmi ITERA, lambang segitiga, logo diktisaintek, ornamen
│   │   ├── logo_itera.png
│   │   ├── lambang_segitiga_itera.png
│   │   ├── logo_diktisaintek.png
│   │   └── ornamen_segitiga_itera.png
│   └── experiments/                   # 📊 Plot grafik & metrik dari EXPERIMENT/Code
│       ├── baseline_deam_traversal_plot.png
│       └── metrics_comparison_deam.csv
│
├── templates/                         # 🎨 Shared Styling Layer
│   └── itera_theme.typ                # Master theme 16:9, palet resmi ITERA, Georgia font, auto-header/footer
│
├── 00-Drafts/                         # 📦 Berkas uji coba lama (diarsipkan)
│   ├── test_basic.typ & .pdf
│   ├── test_slides.typ & .pdf
│   └── testing_template_slides.typ & .pdf
│
├── 01-Sempro/                         # 🎓 SLIDE RESMI SEMINAR PROPOSAL (14 Slide)
│   ├── sempro_slides.typ              # Naskah Typst dengan tag traceability ke Obsidian & Code
│   ├── sempro_slides.pdf              # Output PDF siap presentasi 10 menit
│   └── run_watch.ps1                  # Watcher mode khusus Sempro
│
├── 02-Progress/                       # 📅 LAPORAN PROGRES BIMBINGAN MINGGUAN
│   ├── 00-Template-Mingguan/          # Master template 4-5 slide bimbingan
│   │   └── template_mingguan.typ
│   ├── 01-Minggu-01-Baseline-DEAM/    # Sesi bimbingan 1 (Replikasi Gaur & DEAM)
│   │   ├── progres_m01.typ
│   │   └── progres_m01.pdf
│   └── run_watch.ps1                  # Watcher fleksibel mingguan
│
├── scripts/                           # ⚙️ Skrip Pembantu
│   └── sync_experiment_assets.ps1     # Menyalin otomatis plot terbaru dari EXPERIMENT/Code ke Slides/assets/experiments/
│
└── README.md                          # Peta Navigasi Cepat (Slide ↔ Catatan ↔ Kode)
```

---

### File Changes

#### [NEW] `Slides/scripts/sync_experiment_assets.ps1`
Skrip otomatisasi untuk menarik artefak visual dari `EXPERIMENT/Code/baseline_gaur/experiments/results/` ke `Slides/assets/experiments/`.

#### [NEW] `Slides/templates/itera_theme.typ`
Modul shared theme berstandar ITERA Bentuk 1:
- Aspek rasio 16:9 (`13.333in x 7.500in`).
- Font resmi: `Georgia`.
- Header institusional (3 logo resmi).
- Running footer dengan penanda kode mata kuliah `Tugas Akhir (IF25-40033)` dan tahap presentasi.
- Komponen siap pakai: kartu perbandingan, kartu metriks, dan kotak konsultasi dosen.

#### [NEW] `Slides/01-Sempro/sempro_slides.typ`
Implementasi naskah Sempro 14 slide lengkap dengan **Traceability Tags** yang merujuk langsung ke berkas di `Catatan-Memori/05-Eksperimen/` dan `EXPERIMENT/Code/baseline_gaur/src/`.

#### [NEW] `Slides/02-Progress/01-Minggu-01-Baseline-DEAM/progres_m01.typ`
Laporan progres bimbingan minggu ke-1 yang menampilkan visual nyata dari `baseline_deam_traversal_plot.png` dan merujuk catatan `1_TRAIN_BASELINE.md`.

#### [MODIFY] `Catatan-Memori/Catatan-Memori-Logs/10-Slides/00-Index-Slides-Engine.md`
Memutakhirkan dasbor sentral di Obsidian menjadi **Cross-Reference Matrix**:
Menghubungkan setiap nomor slide secara transparan ke catatan Obsidian dan baris kode sumber di `EXPERIMENT/Code`.

#### [MODIFY] `Catatan-Memori/Catatan-Memori-Logs/10-Slides/02-Master-Blueprint-Slide-Sempro.md`
Menyelaraskan blueprint dengan pembagian struktur Bentuk 1 ITERA dan menambahkan kolom *Source Code & Experiment Artifact Link*.

---

## Verification Plan

### Automated Verification
```powershell
# 1. Jalankan sinkronisasi aset eksperimen
powershell -File "Slides\scripts\sync_experiment_assets.ps1"

# 2. Kompilasi Slide Sempro
& "D:\Typst\typst-x86_64-pc-windows-msvc\typst.exe" compile "Slides\01-Sempro\sempro_slides.typ" "Slides\01-Sempro\sempro_slides.pdf"

# 3. Kompilasi Slide Progres Minggu 1
& "D:\Typst\typst-x86_64-pc-windows-msvc\typst.exe" compile "Slides\02-Progress\01-Minggu-01-Baseline-DEAM\progres_m01.typ" "Slides\02-Progress\01-Minggu-01-Baseline-DEAM\progres_m01.pdf"
```
*Kriteria Lolos:* Status kompilasi 0, PDF terbuat dengan aspek rasio 16:9, aset plot terpasang rapi di dalam slide, dan tidak ada halaman meluap (*no overflow*).

### Manual Verification
1. **Verifikasi Memory Recall:** Periksa apakah tautan di komentar Typst dan tabel di Obsidian `10-Slides/00-Index-Slides-Engine.md` langsung membawa kita ke naskah catatan dan modul Python yang tepat.
2. **Kesiapan Code Walkthrough:** Pastikan slide metodologi dan hasil secara spesifik menyebutkan file `stage1_knn.py`, `stage2_selector.py`, atau `metrics.py` sehingga saat diuji dosen, file kode dapat dibuka dalam hitungan detik.


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
