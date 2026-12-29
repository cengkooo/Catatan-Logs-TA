---
title: "Rencana penataan ulang struktur folder `EXPERIMENT/` (gaya `mctosima/ta_if_mct`)"
type: plan
date: 2026-12-27
time_wib: "22:27"
status: implemented
category: eksperimen-env
topic: "Reschedule TA, Setup Env redmibook-cpu & Struktur Eksperimen"
conversation_id: 3e3191c8-3187-44ae-a91d-b575e4690996
source_artifact: "3e3191c8-3187-44ae-a91d-b575e4690996/implementation_plan_experiment_tree.md"
daily_log: "[[2026-12-27]]"
prompt_history: "[[Prompt-2026-12-27]]"
paired_artifacts:
  - "[[BRIEF-2026-12-27-01-setup-env-redmibook-cpu-dan-eksperimen]]"
related_todolist:
  - "[[04-Phase-04-Coding-Eksperimen-DEAM]]"
related_folders:
  - "EXPERIMENT/"
  - "EXPERIMENT/.env.example/"
  - "EXPERIMENT/.env/"
  - "EXPERIMENT/.gitignore/"
  - "EXPERIMENT/AGENTS.md/"
  - "EXPERIMENT/CHANGELOG.md/"
  - "EXPERIMENT/ENVIRONMENT.md/"
  - "EXPERIMENT/LOGBOOK.md/"
  - "EXPERIMENT/README.md/"
  - "EXPERIMENT/results/"
  - "Slides/"
  - "Slides/scripts/"
related_files:
  - "EXPERIMENT/.env"
  - "EXPERIMENT/.env.example"
  - "EXPERIMENT/.gitignore"
  - "EXPERIMENT/AGENTS.md"
  - "EXPERIMENT/CHANGELOG.md"
  - "EXPERIMENT/ENVIRONMENT.md"
  - "EXPERIMENT/LOGBOOK.md"
  - "EXPERIMENT/README.md"
  - "EXPERIMENT/results/EXPERIMENT_LOG.md"
  - "Slides/scripts/sync_experiment_assets.ps1"
  - "proposal-penelitian-andryano-123140205/chapters/chapter-3.tex"
  - "scripts/backup_sync_gdrive.ps1"
tags:
  - todolist
  - plan-artifact
  - eksperimen-env
  - status/implemented
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-12-27, 22:27 WIB
> - **Topik Sesi:** Reschedule TA, Setup Env redmibook-cpu & Struktur Eksperimen
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `3e3191c8-3187-44ae-a91d-b575e4690996/implementation_plan_experiment_tree.md`
> - **Log Harian:** Daily Log: [[2026-12-27]] | Prompt History: [[Prompt-2026-12-27]]
> - **Pasangan Brief-Log:** [[BRIEF-2026-12-27-01-setup-env-redmibook-cpu-dan-eksperimen]]
> - **Catatan 09-todolist Terkait:** [[04-Phase-04-Coding-Eksperimen-DEAM]]
> - **Folder Terkait:** `EXPERIMENT/`, `EXPERIMENT/.env.example/`, `EXPERIMENT/.env/`, `EXPERIMENT/.gitignore/`, `EXPERIMENT/AGENTS.md/`, `EXPERIMENT/CHANGELOG.md/`, `EXPERIMENT/ENVIRONMENT.md/`, `EXPERIMENT/LOGBOOK.md/`, `EXPERIMENT/README.md/`, `EXPERIMENT/results/`, `Slides/`, `Slides/scripts/`
> - **Berkas Terkait:** `EXPERIMENT/.env`, `EXPERIMENT/.env.example`, `EXPERIMENT/.gitignore`, `EXPERIMENT/AGENTS.md`, `EXPERIMENT/CHANGELOG.md`, `EXPERIMENT/ENVIRONMENT.md`, `EXPERIMENT/LOGBOOK.md`, `EXPERIMENT/README.md` (+4 lainnya di frontmatter)
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Rencana penataan ulang struktur folder `EXPERIMENT/` (gaya `mctosima/ta_if_mct`)

## Goal Description
Menata ulang isi folder [EXPERIMENT/](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/EXPERIMENT) agar rapi, mudah dibaca penguji saat *Code Walkthrough* (10% bobot sidang), dan siap di-publish sebagai repositori Open Data pasca-sidang, mengikuti konvensi [mctosima/ta_if_mct](https://github.com/mctosima/ta_if_mct.git) **tanpa folder `thesis/` dan `references/`** (karena naskah dan daftar pustaka sudah terpisah di `proposal-penelitian-andryano-123140205/` dan `referensi/`).

### Yang diadopsi dari `mctosima/ta_if_mct`
| Folder / File di `ta_if_mct` | Status di `EXPERIMENT/` | Peran |
| :--- | :--- | :--- |
| `README.md`, `CHANGELOG.md`, `LOGBOOK.md`, `.gitignore` | **Adopsi** | Pintu masuk repo, riwayat versi, catatan eksperimen harian (`log-code.md` lama diganti/dipindah) |
| `AGENTS.md` | **Adopsi ringan** *(atau tautkan ke root `AGENTS.md`)* | Aturan singkat khusus kode eksperimen (bukan duplikat aturan LaTeX) |
| `code/` | **Adopsi** | Entry point eksekusi (`run_baseline.py`, `run_quadrant.py`, `smoke_test.py`, `analyze_intra_song.py`) |
| `src/` (`configs/`, `data/{raw,processed,splits}/`, `models/`, `notebooks/`, `scripts/`, `tests/`) | **Adopsi** | Seluruh modul kode, konfigurasi, data, notebook Colab, dan unit test terpusat |
| `results/` (`EXPERIMENT_LOG.md`, `figures/`, `tables/`, `playlists/`) | **Adopsi** | Hasil terpisah rapi (grafik vs tabel metrik vs log eksperimen termasuk *negative results*) |
| `docs/` | **Adopsi** | Menampung semua catatan `.md` yang saat ini menumpuk di `Code/baseline_gaur/` dan root |
| `reviews/` | **Opsional** *(lihat Pertanyaan 2)* | Saat ini catatan bimbingan sudah terpusat di Obsidian `Catatan-Memori-Logs/03-Bimbingan/` |
| `thesis/` & `references/` | **Dilewati** | Sesuai permintaan (sudah dipisah di luar `EXPERIMENT/`) |

---

## User Review Required

> [!WARNING]
> **Ditemukan nested Git repo aktif di `EXPERIMENT/Code/baseline_gaur/`:**
> - Remote: `https://github.com/cengkooo/Baseline-KNN-Gaur.git`
> - Commit terakhir: `47b3e7a first run baseline` (riwayat penting: `3515e16` mencatat fitur akustik asli Mode B dan regenerasi hasil DEAM)
> - Ada 3 perubahan belum ter-commit: `M todolist.md`, `?? analyze_intra_song_dynamics.py`, `?? fix_gdrive.md`.
>
> Memindahkan isi `baseline_gaur/` tanpa strategi Git akan memutus riwayat atau memicu konflik nested `.git` bila nanti `EXPERIMENT/` di-`git init`.

> [!IMPORTANT]
> **3 file di luar `EXPERIMENT/` mereferensikan path lama secara langsung** dan wajib ikut diselaraskan bila struktur dipindah:
> 1. [backup_sync_gdrive.ps1](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/scripts/backup_sync_gdrive.ps1#L98-L100)
> 2. [sync_experiment_assets.ps1](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Slides/scripts/sync_experiment_assets.ps1#L7)
> 3. [chapter-3.tex](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/chapters/chapter-3.tex#L132)

> [!CAUTION]
> **Dataset besar (`DEAM.zip` ~1,38 GB dan `MEMD_audio/` 1.802 MP3)** tetap berada di lokal dan di-ignore Git. Pemindahan folder hanya dilakukan **di dalam drive D:** (rename instan tanpa menyalin ulang 1,38 GB).

---

## Open Questions

> [!IMPORTANT]
> Sebelum struktur dieksekusi, konfirmasi 3 keputusan ini:
> 1. **Nasib `baseline_gaur/.git` (`Baseline-KNN-Gaur.git`):**
>    - **Opsi A (Direkomendasikan):** arsipkan/backup `.git` lama di luar atau di `arsip/`, lalu tata `EXPERIMENT/` menjadi satu repo bersih yang utuh (siap `git init` satu pintu untuk seluruh `EXPERIMENT/`).
>    - **Opsi B:** biarkan `baseline_gaur/.git` utuh di tempat (tidak merusak remote lama, tapi `docs/` dan `results/` tetap terbatas atau struktur jadi kurang seragam).
> 2. **Folder `reviews/`:** dilewati saja (cukup tautkan ke Obsidian `03-Bimbingan/` di `README.md`), atau tetap dibuat folder kosong dengan `TEMPLATE.md`?
> 3. **File catatan lama di `baseline_gaur/`** (`todolist.md`, `traine1.md`, `fix_gdrive.md`, `Experiment-Baseline-KNN-Gaur-Todolist.md`): pindahkan ke `docs/archive/` (tetap tersimpan rapi, tidak hilang) atau gabung di `docs/`?

---

## Proposed Changes

### Gambaran struktur target `EXPERIMENT/`

```text
EXPERIMENT/
├── .env                              # Config lokal (di-ignore Git)
├── .env.example                      # Template lintas mesin
├── .gitattributes                    # Line ending LF
├── .gitignore                        # Ignore Dataset, *.mp3, .env, .venv/, wandb/
├── README.md                         # Ringkasan proyek, cara run, navigasi folder
├── AGENTS.md                         # Aturan singkat khusus agen pada kode eksperimen
├── CHANGELOG.md                      # Riwayat perubahan kode & struktur eksperimen
├── LOGBOOK.md                        # Catatan harian eksperimen (menggantikan log-code.md)
├── ENVIRONMENT.md                    # Spesifikasi environment & tech stack aktual
├── PLAN-ENVIRONMENT.md               # Blueprint perencanaan lintas 3 mesin + Colab
│
├── code/                             # Entry point eksekusi (tipis, memanggil src/)
│   ├── README.md
│   ├── run_baseline.py               # dari baseline_gaur/experiments/run_experiment.py
│   ├── run_quadrant_batch.py         # dari baseline_gaur/experiments/run_quadrant_experiments.py
│   ├── smoke_test.py                 # dari proposed_trajectory/experiments/smoke_test.py
│   ├── analyze_intra_song.py         # dari baseline_gaur/analyze_intra_song_dynamics.py
│   └── wandb_test.py                 # dari baseline_gaur/wandb-set-up.py
│
├── src/                              # Modul kode inti, konfigurasi, data, dan test
│   ├── __init__.py
│   ├── configs/
│   │   ├── README.md
│   │   └── params_deam.json          # dari baseline_gaur/experiments/configs/
│   ├── data/
│   │   ├── raw/
│   │   │   ├── README.md             # Keterangan lokasi DEAM (ignore MP3/ZIP di Git)
│   │   │   ├── DEAM.zip              # dari Dataset/DEAM.zip
│   │   │   └── DEAM/                 # dari Dataset/DEAM/
│   │   ├── processed/
│   │   │   └── README.md             # Target output deam_extracted_features.csv / .parquet
│   │   └── splits/                   # dari baseline_gaur/experiments/splits/
│   │       ├── deam_train_manifest.csv
│   │       ├── deam_val_manifest.csv
│   │       ├── deam_test_manifest.csv
│   │       └── split_summary.json
│   ├── models/
│   │   ├── baseline_gaur/            # dari Code/baseline_gaur/src/*
│   │   │   ├── __init__.py
│   │   │   ├── dataset.py
│   │   │   ├── deam_extractor.py
│   │   │   ├── deam_loader.py
│   │   │   ├── metrics.py
│   │   │   ├── playlist_generator.py
│   │   │   ├── preprocessing.py
│   │   │   ├── split_utils.py
│   │   │   ├── stage1_knn.py
│   │   │   ├── stage2_selector.py
│   │   │   └── utils_cuda.py
│   │   └── proposed_trajectory/      # dari Code/proposed_trajectory/src/*
│   │       ├── __init__.py
│   │       ├── proposed_generator.py
│   │       ├── trajectory_alignment.py
│   │       ├── trajectory_extractor.py
│   │       └── trajectory_metrics.py
│   ├── notebooks/
│   │   └── README.md                 # Tempat colab_runner.ipynb nanti
│   ├── scripts/
│   │   └── README.md                 # Utilitas kecil (mis. ekstraksi fitur batch / plot)
│   ├── tests/
│   │   └── test_baseline.py          # dari baseline_gaur/tests/test_baseline.py
│   ├── pyproject.toml                # dari baseline_gaur/pyproject.toml
│   └── requirements.txt              # dari baseline_gaur/requirements.txt
│
├── results/                          # Keluaran eksperimen terpisah per jenis
│   ├── EXPERIMENT_LOG.md             # Tabel run positif & negative results (gaya ta_if_mct)
│   ├── figures/
│   │   ├── README.md
│   │   ├── baseline_deam_traversal_plot.png
│   │   └── baseline_traversal_plot.png
│   ├── tables/
│   │   ├── README.md
│   │   ├── batch_quadrant_experiments_deam.csv
│   │   ├── deam_intra_song_stats.json
│   │   ├── metrics_comparison.csv
│   │   └── metrics_comparison_deam.csv
│   └── playlists/
│       ├── README.md
│       ├── baseline_cosine_deam_playlist.csv
│       └── baseline_cosine_playlist.csv
│
└── docs/                             # Dokumentasi & arsip catatan kerja
    ├── README.md
    ├── listdataset.md                # dari root EXPERIMENT/
    ├── PANDUAN_VALIDASI_DAN_TESTING.md
    ├── PENJELASAN_KODE_DAN_GAP.md
    ├── TUTORIAL_RUN_CUDA.md
    ├── baseline_gaur_README.md       # dari baseline_gaur/README.md
    └── archive/                      # (tergantung jawaban Pertanyaan 3)
        ├── Experiment-Baseline-KNN-Gaur-Todolist.md
        ├── fix_gdrive.md
        ├── todolist.md
        └── traine1.md
```

---

### Rincian komponen perubahan

#### 1. Pemindahan file di dalam `EXPERIMENT/`
- Memindahkan seluruh file sesuai pohon di atas dengan operasi rename (`Move-Item`), tanpa menyalin ulang MP3/ZIP.
- Menghapus folder kosong sisa (`Code/`, `Dataset/`, `baseline_gaur/wandb/` disimpan sementara ke `arsip/` atau di-ignore di `results/wandb_archive/` bila ingin mempertahankan log run lama `run-20261119_172848-lfbhhn5f`).
- Menghapus `log-code.md` kosong setelah digantikan `LOGBOOK.md`.

#### 2. File dokumentasi baru di root & subfolder (ringkas, gaya `ta_if_mct`)
- #### [NEW] `EXPERIMENT/README.md`
  Overview topik TA, peta direktori, cara aktivasi venv (`C:\dev\venvs\ta-experiment`), tautan ke `ENVIRONMENT.md`, `results/EXPERIMENT_LOG.md`, dan Obsidian `03-Bimbingan/`.
- #### [NEW] `EXPERIMENT/CHANGELOG.md`
  Mencatat riwayat awal dari commit `baseline_gaur` hingga reorganisasi struktur v0.2.0.
- #### [NEW] `EXPERIMENT/LOGBOOK.md`
  Template logbook eksperimen bertanggal (menggantikan `log-code.md` kosong).
- #### [NEW] `EXPERIMENT/AGENTS.md`
  Panduan ringkas khusus agen yang bekerja di `EXPERIMENT/` (merujuk guardrails root `AGENTS.md`, aturan anti-data-sintetis, lokasi venv, dan larangan commit secret/MP3).
- #### [NEW] `EXPERIMENT/results/EXPERIMENT_LOG.md`
  Tabel hasil eksperimen (termasuk hasil baseline DEAM saat ini yang sudah ada di `results/tables/`) + bagian *Negative Results* ala `ta_if_mct`.
- #### [NEW] `README.md` singkat di `code/`, `src/{configs,data/raw,data/processed,notebooks,scripts}/`, `results/{figures,tables,playlists}/`, `docs/`.

#### 3. Pembaruan path internal & konfigurasi
- #### [MODIFY] `EXPERIMENT/.gitignore`
  Sesuaikan aturan dataset menjadi:
  ```gitignore
  src/data/raw/DEAM.zip
  src/data/raw/**/*.mp3
  src/data/raw/**/MEMD_audio/
  src/data/processed/*.csv
  src/data/processed/*.parquet
  .env
  .venv/
  wandb/
  __pycache__/
  *.py[cod]
  ```
- #### [MODIFY] `EXPERIMENT/.env` dan `EXPERIMENT/.env.example`
  Perbarui `DEAM_ROOT` menjadi `D:\Kuliah\Semester 7\Tugas Akhir\Proposal Tugas Akhir\EXPERIMENT\src\data\raw\DEAM`.
- #### [MODIFY] `EXPERIMENT/ENVIRONMENT.md`
  Perbarui bagian pohon direktori dan path `DEAM_ROOT` agar tetap akurat 100% pasca-reorganisasi.
- #### [MODIFY] Import & path default pada file Python (minimal, hanya penyesuaian lokasi baru):
  - `src/models/baseline_gaur/deam_loader.py` (`get_default_deam_path()` mengarah ke `src/data/raw/DEAM` dan `data/processed/deam_extracted_features.csv`)
  - `code/run_baseline.py`, `code/run_quadrant_batch.py`, `code/smoke_test.py`, `code/analyze_intra_song.py`, dan `src/tests/test_baseline.py` (update path root, output ke `results/{figures,tables,playlists}/`, dan import `src.models.*`)
  - *Catatan:* logika algoritma dan perilaku `allow_synthetic` tidak diubah di tugas ini agar perubahan tetap fokus pada penataan struktur.

#### 4. Pembaruan 3 referensi eksternal di luar `EXPERIMENT/`
- #### [MODIFY] [backup_sync_gdrive.ps1](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/scripts/backup_sync_gdrive.ps1#L98-L100)
  ```powershell
  $plotSrc  = Join-Path $root "EXPERIMENT\results\figures\baseline_deam_traversal_plot.png"
  $csvSrc   = Join-Path $root "EXPERIMENT\results\tables\metrics_comparison_deam.csv"
  $batchSrc = Join-Path $root "EXPERIMENT\results\tables\batch_quadrant_experiments_deam.csv"
  ```
- #### [MODIFY] [sync_experiment_assets.ps1](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Slides/scripts/sync_experiment_assets.ps1#L7)
  Ubah `$srcDir` agar mengambil gabungan file dari `EXPERIMENT\results\figures`, `tables`, dan `playlists` (atau loop 3 subfolder tersebut).
- #### [MODIFY] [chapter-3.tex](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/chapters/chapter-3.tex#L132)
  Selaraskan penyebutan direktori menjadi `EXPERIMENT/code/`, `EXPERIMENT/src/models/baseline_gaur/`, `EXPERIMENT/src/models/proposed_trajectory/`, `EXPERIMENT/src/tests/`, dan `EXPERIMENT/results/`.

---

## Verification Plan

### Automated Tests
1. Verifikasi pohon akhir `EXPERIMENT/` (tidak ada folder kosong sisa `Code/` atau `Dataset/`, semua file lama terpetakan lengkap, jumlah file MP3 di `src/data/raw/DEAM/DEAM_audio/MEMD_audio/` tetap `1.802`).
2. Uji sintaks dan lint import Python (tanpa menjalankan eksperimen penuh):
   - `C:\dev\venvs\ta-experiment\Scripts\python.exe -m py_compile` pada semua file `.py` di `code/` dan `src/`
   - `C:\dev\venvs\ta-experiment\Scripts\ruff.exe check --select E9,F63,F7,F82 EXPERIMENT\code EXPERIMENT\src` (memastikan tidak ada syntax error atau undefined name)
3. Uji resolusi path `get_default_deam_path()` agar benar-benar menunjuk ke `EXPERIMENT\src\data\raw\DEAM`.
4. Cek dry-run/Test-Path semua sumber file pada `scripts/backup_sync_gdrive.ps1` dan `Slides/scripts/sync_experiment_assets.ps1`.
5. Pastikan tidak ada secret (`WANDB_API_KEY` asli) dan tidak ada em dash (`—`) pada seluruh dokumen baru.

### Manual Verification
1. Buka `EXPERIMENT/` di VS Code Explorer dan pastikan tampilan pohon rapi sejajar dengan pola `mctosima/ta_if_mct` (tanpa `thesis/` dan `references/`).
2. Buka `EXPERIMENT/README.md` dan `EXPERIMENT/results/EXPERIMENT_LOG.md` di Markdown Preview untuk memeriksa tautan dan tabel.


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
