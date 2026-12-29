---
title: "Walkthrough — Standardisasi Arsitektur Slides & Jembatan Memori Terpadu"
type: brief-log
date: 2026-11-20
time_wib: "14:05"
status: implemented
category: slides
topic: "Arsitektur Slides & Jembatan Memori"
conversation_id: 4df68885-e4b5-4a0d-86e6-7781fad15b97
source_artifact: "4df68885-e4b5-4a0d-86e6-7781fad15b97/walkthrough.md"
daily_log: "[[2026-11-20]]"
prompt_history: "[[Prompt-2026-11-20]]"
paired_artifacts:
  - "[[PLAN-2026-11-20-01-perencanaan-arsitektur-slide-progress-dan-sempro]]"
  - "[[PLAN-2026-11-20-02-optimalisasi-arsitektur-slides-dan-jembatan-memori]]"
related_todolist:
  - "[[07-Task-Setup-Slide-Typst-Touying]]"
  - "[[14-Task-Generate-Slides-Typst-dari-Naskah]]"
related_folders:
  - "Catatan-Memori/Catatan-Memori-Logs/"
  - "Catatan-Memori/Catatan-Memori-Logs/10-Slides/"
  - "Catatan-Memori/Catatan-Memori-Logs/99-Templates/"
  - "EXPERIMENT/"
  - "EXPERIMENT/Code/"
  - "Eksperimen/"
  - "Eksperimen/1_TRAIN_BASELINE/"
  - "Eksperimen/4_BLUEPRINT_ARAH/"
  - "Eksperimen/Dataset-DEAM/"
  - "Slides/"
  - "Slides/01-Sempro/"
  - "Slides/02-Progress/"
related_files:
  - "Catatan-Memori/Catatan-Memori-Logs/10-Slides/00-Index-Slides-Engine.md"
  - "Catatan-Memori/Catatan-Memori-Logs/99-Templates/Template-Slide-Bimbingan-Mingguan.md"
  - "EXPERIMENT/Code"
  - "EXPERIMENT/Code/baseline_gaur/experiments/run_quadrant_experiments.py"
  - "Eksperimen/1_TRAIN_BASELINE"
  - "Eksperimen/1_TRAIN_BASELINE.md"
  - "Eksperimen/4_BLUEPRINT_ARAH"
  - "Eksperimen/Dataset-DEAM"
  - "Slides/01-Sempro/sempro_slides.pdf"
  - "Slides/01-Sempro/sempro_slides.typ"
  - "Slides/02-Progress/00-Template-Mingguan"
  - "Slides/02-Progress/00-Template-Mingguan/template_mingguan.pdf"
  - "Slides/02-Progress/00-Template-Mingguan/template_mingguan.typ"
  - "Slides/02-Progress/01-Minggu-01-Baseline-DEAM/progres_m01.pdf"
  - "Slides/02-Progress/01-Minggu-01-Baseline-DEAM/progres_m01.typ"
  - "Slides/02-Progress/02-Minggu-02-"
  - "Slides/assets/experiments/baseline_deam_traversal_plot.png"
tags:
  - todolist
  - brief-log
  - slides
  - status/implemented
---

> [!success] Metadata Brief / Walkthrough & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-11-20, 14:05 WIB
> - **Topik Sesi:** Arsitektur Slides & Jembatan Memori
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `4df68885-e4b5-4a0d-86e6-7781fad15b97/walkthrough.md`
> - **Log Harian:** Daily Log: [[2026-11-20]] | Prompt History: [[Prompt-2026-11-20]]
> - **Pasangan Plan:** [[PLAN-2026-11-20-01-perencanaan-arsitektur-slide-progress-dan-sempro]], [[PLAN-2026-11-20-02-optimalisasi-arsitektur-slides-dan-jembatan-memori]]
> - **Catatan 09-todolist Terkait:** [[07-Task-Setup-Slide-Typst-Touying]], [[14-Task-Generate-Slides-Typst-dari-Naskah]]
> - **Folder Terkait:** `Catatan-Memori/Catatan-Memori-Logs/`, `Catatan-Memori/Catatan-Memori-Logs/10-Slides/`, `Catatan-Memori/Catatan-Memori-Logs/99-Templates/`, `EXPERIMENT/`, `EXPERIMENT/Code/`, `Eksperimen/`, `Eksperimen/1_TRAIN_BASELINE/`, `Eksperimen/4_BLUEPRINT_ARAH/`, `Eksperimen/Dataset-DEAM/`, `Slides/`, `Slides/01-Sempro/`, `Slides/02-Progress/`
> - **Berkas Terkait:** `Catatan-Memori/Catatan-Memori-Logs/10-Slides/00-Index-Slides-Engine.md`, `Catatan-Memori/Catatan-Memori-Logs/99-Templates/Template-Slide-Bimbingan-Mingguan.md`, `EXPERIMENT/Code`, `EXPERIMENT/Code/baseline_gaur/experiments/run_quadrant_experiments.py`, `Eksperimen/1_TRAIN_BASELINE`, `Eksperimen/1_TRAIN_BASELINE.md`, `Eksperimen/4_BLUEPRINT_ARAH`, `Eksperimen/Dataset-DEAM` (+9 lainnya di frontmatter)
> - **Navigasi:** [[00-Index-BRIEF-LOG]] | [[00-Index-PLAN]] | [[00-Index-Todolist]]

---

# Walkthrough — Standardisasi Arsitektur Slides & Jembatan Memori Terpadu

Implementasi arsitektur repositori presentasi di [`Slides/`](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Slides) telah selesai dieksekusi secara menyeluruh. Struktur ini memadukan kebutuhan presentasi formal (Sempro/Sidang) dan laporan progres mingguan bimbingan dosen, sekaligus bertindak sebagai **jembatan memori dua arah (*bi-directional recall*)** antara catatan Obsidian (`Catatan-Memori/`) dan kode lab (`EXPERIMENT/Code/`).

---

## 🏛️ 1. Struktur Folder Baru yang Terstandarisasi

```text
Slides/
├── assets/
│   ├── branding/                      # Logo resmi ITERA, Segitiga, Diktisaintek, Ornamen
│   │   ├── logo_itera.png
│   │   ├── lambang_segitiga_itera.png
│   │   ├── logo_diktisaintek.png
│   │   └── ornamen_segitiga_itera.png
│   └── experiments/                   # 📊 Plot grafik & metrik dari EXPERIMENT/Code
│       ├── baseline_deam_traversal_plot.png
│       ├── baseline_traversal_plot.png
│       └── metrics_comparison_deam.csv
│
├── templates/                         # 🎨 Shared Theme Layer (DRY Principle)
│   └── itera_theme.typ                # Master theme Widescreen 16:9, palet ITERA, Georgia font
│
├── 00-Drafts/                         # 📦 Berkas uji coba lama (diarsipkan rapi)
│   ├── test_basic.typ & .pdf
│   ├── test_slides.typ & .pdf
│   └── testing_template_slides.typ & .pdf
│
├── 01-Sempro/                         # 🎓 SLIDE RESMI SEMINAR PROPOSAL
│   ├── sempro_slides.typ              # Naskah 8 slide inti mematuhi Bentuk 1 ITERA
│   ├── sempro_slides.pdf              # Luaran PDF vektor siap presentasi
│   └── run_watch.ps1                  # Watcher otomatis khusus Sempro
│
├── 02-Progress/                       # 📅 LAPORAN PROGRES BIMBINGAN MINGGUAN
│   ├── 00-Template-Mingguan/          # Master template 4 slide bimbingan
│   │   ├── template_mingguan.typ
│   │   └── template_mingguan.pdf
│   ├── 01-Minggu-01-Baseline-DEAM/    # Sesi bimbingan 1 nyata (Plot DEAM + Matriks)
│   │   ├── progres_m01.typ
│   │   └── progres_m01.pdf
│   └── run_watch.ps1                  # Watcher fleksibel mingguan (-Minggu 01)
│
├── scripts/
│   └── sync_experiment_assets.ps1     # Skrip penyalin artefak visual dari EXPERIMENT/Code
│
├── run_watch.ps1                      # Master launcher cepat
└── README.md                          # Panduan navigasi repositori slide
```

---

## 🔗 2. Jembatan Memori Tiga Titik (*Obsidian $\leftrightarrow$ Code $\leftrightarrow$ Slides*)

Setiap slide dilengkapi blok `#memory-recall` terstandar untuk menjamin kesiapan **Code Walkthrough (Bobot 10% Sidang TA ITERA)**:

```typst
#memory-recall(
  obsidian: "05-Eksperimen/1_TRAIN_BASELINE.md",
  code: "EXPERIMENT/Code/baseline_gaur/experiments/run_quadrant_experiments.py",
  artifact: "Slides/assets/experiments/baseline_deam_traversal_plot.png",
)
```

Di Obsidian, telah dibuat dasbor pemetaan silang pada [`00-Index-Slides-Engine.md`](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/10-Slides/00-Index-Slides-Engine.md):

| No. Slide | Topik Bahasan | Rujukan Obsidian | Berkas Kode Sumber | Bukti Data / Visual |
| :---: | :--- | :--- | :--- | :--- |
| **Slide 2** | Latar Belakang & Kesenjangan | `[[05-Eksperimen/1_TRAIN_BASELINE]]` | `PENJELASAN_KODE_DAN_GAP.md` | Anotasi Dinamis 2 Hz |
| **Slide 3** | SOTA (Gaur & Donnelly) | `[[04-Literatur-Review/Paper-Gaur]]` | `baseline_gaur/README.md` | Gaur & Donnelly (2024) |
| **Slide 4** | Rumusan Masalah & Tujuan 1:1 | `[[05-Eksperimen/4_BLUEPRINT_ARAH]]` | `run_experiment.py` | Indikator Keberhasilan |
| **Slide 5** | Metodologi Alur 2-Tahap | `[[05-Eksperimen/Dataset-DEAM]]` | `src/deam_loader.py` | `src/split_utils.py` |
| **Slide 6** | Bukti Eksperimen DEAM | `[[05-Eksperimen/1_TRAIN_BASELINE]]` | `run_quadrant_experiments.py`| `baseline_deam_traversal_plot.png`|
| **Slide 7** | Jadwal 3 Semester Aktif | `[[03-Bimbingan/Notulensi-Bimbingan]]`| Pedoman TA ITERA 5.8.1 | Form Kendali Bimbingan |

---

## 🧪 3. Hasil Pengujian & Verifikasi Kompilasi

Seluruh naskah Typst berhasil dikompilasi secara otomatis dengan return code `0` dan diverifikasi menggunakan Python `pypdf`:

| Berkas Naskah | Luaran PDF | Jumlah Halaman | Rasio Layar | Status Overflow |
| :--- | :--- | :---: | :---: | :---: |
| [`sempro_slides.typ`](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Slides/01-Sempro/sempro_slides.typ) | [`sempro_slides.pdf`](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Slides/01-Sempro/sempro_slides.pdf) | **8 Halaman** | 16:9 (`960×540 pt`) | ✅ **Nol Overflow** |
| [`template_mingguan.typ`](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Slides/02-Progress/00-Template-Mingguan/template_mingguan.typ) | [`template_mingguan.pdf`](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Slides/02-Progress/00-Template-Mingguan/template_mingguan.pdf) | **4 Halaman** | 16:9 (`960×540 pt`) | ✅ **Nol Overflow** |
| [`progres_m01.typ`](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Slides/02-Progress/01-Minggu-01-Baseline-DEAM/progres_m01.typ) | [`progres_m01.pdf`](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Slides/02-Progress/01-Minggu-01-Baseline-DEAM/progres_m01.pdf) | **4 Halaman** | 16:9 (`960×540 pt`) | ✅ **Nol Overflow** |

---

## ⚡ 4. Panduan Penggunaan Harian

1. **Menyinkronkan Grafik Hasil Kode:**
   ```powershell
   powershell -File "Slides\scripts\sync_experiment_assets.ps1"
   ```
2. **Menjalankan Live-Watch Slide Sempro:**
   ```powershell
   cd "Slides"
   .\run_watch.ps1 -Target sempro
   ```
3. **Menjalankan Live-Watch Laporan Mingguan:**
   ```powershell
   cd "Slides"
   .\run_watch.ps1 -Target 01
   ```
4. **Membuat Laporan Bimbingan Minggu Berikutnya:**
   - Duplikasi folder `Slides/02-Progress/00-Template-Mingguan` menjadi `Slides/02-Progress/02-Minggu-02-[NamaTopik]`.
   - Gunakan templat catatan di Obsidian: [`Template-Slide-Bimbingan-Mingguan.md`](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/99-Templates/Template-Slide-Bimbingan-Mingguan.md).


---

Navigasi: [[00-Index-BRIEF-LOG]] | [[00-Index-PLAN]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
