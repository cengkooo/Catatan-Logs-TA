---
title: "Blueprint Arsitektur Google Drive & Alur Kerja Sinkronisasi Terpadu (Obsidian ↔ Proposal ↔ Drive)"
type: plan
date: 2026-11-20
time_wib: "20:34"
status: implemented
category: gdrive-bimbingan
topic: "Finalisasi Sprint 1 & Standarisasi Google Drive"
conversation_id: f45672a8-8809-4dc9-83d6-725f53661ca1
source_artifact: "f45672a8-8809-4dc9-83d6-725f53661ca1/gdrive_obsidian_proposal_sync_architecture_plan.md"
daily_log: "[[2026-11-20]]"
prompt_history: "[[Prompt-2026-11-20]]"
paired_artifacts:
  - "[[BRIEF-2026-11-20-03-finalisasi-sprint1-dan-gdrive]]"
related_todolist:
  - "[[08-Task-Setup-GDrive-dan-Backup]]"
  - "[[01-Phase-01-Bab-1-Pendahuluan]]"
related_folders:
  - "Catatan-Memori/Catatan-Memori-Logs/"
  - "EXPERIMENT/"
  - "EXPERIMENT/Code/"
  - "Eksperimen/"
  - "GDrive_Sprint_1_Deliverables/"
  - "Slides/"
  - "Slides/01-Sempro/"
  - "google_workspace/"
  - "google_workspace/core/"
  - "proposal-penelitian-andryano-123140205/"
  - "scripts/"
  - "scripts/backup_sync_gdrive.ps1/"
related_files:
  - "Catatan-Memori/Catatan-Memori-Logs"
  - "EXPERIMENT/Code"
  - "Slides/01-Sempro"
  - "google_workspace/core/macro_runner.py"
  - "scripts/backup_sync_gdrive.ps1"
tags:
  - todolist
  - plan-artifact
  - gdrive-bimbingan
  - status/implemented
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-11-20, 20:34 WIB
> - **Topik Sesi:** Finalisasi Sprint 1 & Standarisasi Google Drive
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `f45672a8-8809-4dc9-83d6-725f53661ca1/gdrive_obsidian_proposal_sync_architecture_plan.md`
> - **Log Harian:** Daily Log: [[2026-11-20]] | Prompt History: [[Prompt-2026-11-20]]
> - **Pasangan Brief-Log:** [[BRIEF-2026-11-20-03-finalisasi-sprint1-dan-gdrive]]
> - **Catatan 09-todolist Terkait:** [[08-Task-Setup-GDrive-dan-Backup]], [[01-Phase-01-Bab-1-Pendahuluan]]
> - **Folder Terkait:** `Catatan-Memori/Catatan-Memori-Logs/`, `EXPERIMENT/`, `EXPERIMENT/Code/`, `Eksperimen/`, `GDrive_Sprint_1_Deliverables/`, `Slides/`, `Slides/01-Sempro/`, `google_workspace/`, `google_workspace/core/`, `proposal-penelitian-andryano-123140205/`, `scripts/`, `scripts/backup_sync_gdrive.ps1/`
> - **Berkas Terkait:** `Catatan-Memori/Catatan-Memori-Logs`, `EXPERIMENT/Code`, `Slides/01-Sempro`, `google_workspace/core/macro_runner.py`, `scripts/backup_sync_gdrive.ps1`
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# 🌐 Blueprint Arsitektur Google Drive & Alur Kerja Sinkronisasi Terpadu (Obsidian ↔ Proposal ↔ Drive)

## Deskripsi Sasaran
Merancang dan mengimplementasikan arsitektur folder dan berkas pada **Google Drive**, konvensi penamaan standar (*Standard Operating Procedure / SOP*), serta alur kerja (*workflow*) yang menghubungkan secara mulus tiga ekosistem utama Tugas Akhir:
1. **Naskah Akademik LaTeX (`proposal-penelitian-andryano-123140205` & Overleaf):** Sumber kebenaran tunggal (*Single Source of Truth / SSOT*) naskah formal format UNESCO.
2. **Obsidian Vault (`Catatan-Memori-Logs`):** Pusat komando harian (*Mission Control / Second Brain*), pencatatan literatur, daily logs, sprint tracking, dan notulensi bimbingan.
3. **Google Drive Cloud Storage (`Tugas Akhir - 123140205 Andryano Kadarisman`):** Hub publikasi berkas untuk dosen pembimbing/penguji, penyimpanan dataset biner besar (DEAM), dan repositori backup snapshot (*cloud archive*).

Tujuan utama sistem ini: **Sinkron** (terhubung otomatis/semi-otomatis), **Aman** (terlindungi dari *loss* atau *corruption* via prinsip 3-2-1), **Enak Dipakai** (navigasi intuitif, 1-klik buka berkas dari Obsidian), dan **Gampang Dibackup** (1 perintah terminal tanpa ribet).

```mermaid
flowchart TD
    subgraph LocalWork ["💻 Mesin Lokal & Git Repositories"]
        OBS["📓 Obsidian Vault<br/>(Catatan-Memori-Logs)"]
        TEX["📄 Naskah Proposal LaTeX<br/>(chapters/chapter-1..5.tex)"]
        SLD["📊 Slide Typst<br/>(Slides/01-Sempro, 02-Progress)"]
        EXP["🧪 Eksperimen Python/uv<br/>(EXPERIMENT/Code, results/)"]
    end

    subgraph GitHub ["🐙 GitHub Cloud Repositories"]
        GH1["repo: proposal-penelitian-andryano-123140205"]
        GH2["repo: Baseline-KNN-Gaur"]
        GH3["repo: Slides-Typst"]
    end

    subgraph AutoEngine ["⚙️ Sync & Backup Engine (1-Command)"]
        CLI["google_workspace.cli / PowerShell Macro<br/>`backup-to-gdrive.ps1`"]
    end

    subgraph GDriveCloud ["☁️ Google Drive: 'Tugas Akhir - 123140205'"]
        GD_PUB["📂 00_PORTAL_DOSEN_PEMBIMBING/<br/>(Naskah PDF Final, Slide, Executive Plot)"]
        GD_DOC["📂 01_NASKAH_DAN_DRAF_BAB/<br/>(Snapshot PDF & Zip Source)"]
        GD_SLD["📂 02_SLIDES_PRESENTASI/<br/>(Sempro & Mingguan)"]
        GD_EXP["📂 03_EKSPERIMEN_DAN_METRIK/<br/>(CSV, Plot Traversal, Model Weights)"]
        GD_DAT["📂 04_DATASET_DEAM/<br/>(Audio MP3 & Anotasi 2 Hz)"]
        GD_REF["📂 05_LITERATUR_REFERENSI/<br/>(21 PDF Papers & Matriks Sintesis)"]
        GD_BAK["📂 06_BACKUP_SNAPSHOTS/<br/>(Zip Vault Obsidian, Checkpoint)"]
    end

    subgraph Dosen ["👨‍🏫 Dosen Pembimbing (Pak Hafiz)"]
        EMAIL["📧 Email Bimbingan"]
        VIEW["👁️ Akses Tautan GDrive (View Only)"]
    end

    TEX -->|"git push"| GH1
    EXP -->|"git push"| GH2
    SLD -->|"git push"| GH3

    OBS -->|"Backup Snapshot"| CLI
    TEX -->|"Export PDF"| CLI
    SLD -->|"Compile Typst"| CLI
    EXP -->|"Export Plot/CSV"| CLI

    CLI -->|"Upload Otomatis"| GDriveCloud
    GD_PUB --> VIEW
    EMAIL --> VIEW
    OBS -.->|"Wikilinks / Direct URI"| GDriveCloud
```

---

## User Review Required
> [!IMPORTANT]
> **1. Pemetaan Struktur Google Drive yang Ada vs yang Baru:**
> Saat ini, di Google Drive root `Tugas Akhir` (`13i2Ww16FTgukID1djcfh5oTRfBqN7kb8`) terdapat folder `DATASET`, `REFERENSI`, `ADMINISTRASI SEMPRO`, dan file lepas (`SEMPRO`, `NOTULENSI BIMBINGAN`, `PERTANYAAN DOSEN`).
> **Strategi Kita:** Kita **tidak menghapus** file lama, melainkan merapikannya dengan penomoran folder standar (`00_`, `01_`, `02_`, dst.) agar urutan visual di Google Drive sama persis dengan urutan modul di Obsidian dan workspace lokal.
>
> **2. Pemisahan Beban Git vs Google Drive:**
> - **Git (GitHub):** Khusus kode sumber teks ringan (`.tex`, `.py`, `.typ`, `.bib`, `.md`, `< 50 MB`).
> - **Google Drive:** Khusus artefak luaran (`.pdf`), visualisasi gambar resolusi tinggi (`.png`), berkas data besar (`DEAM_audio/*.mp3`, `.zip`), serta arsip cadangan berkala (*snapshots*). Hal ini menjaga git clone tetap super kencang (< 5 detik) dan bebas dari batas ukuran GitHub (100 MB).

---

## Open Questions
> [!NOTE]
> - Apakah Anda ingin folder `00_PORTAL_DOSEN_PEMBIMBING` dibuat sebagai subfolder khusus dengan izin akses terpisah (*Anyone with link can view*), sedangkan folder backup `06_BACKUP_SNAPSHOTS` tetap berstatus *Restricted* (hanya akun Google Anda)?  
> *(Rekomendasi kami: Ya, ini adalah praktik terbaik agar dosen langsung melihat dokumen bersih tanpa terdistraksi folder backup mentah).*

---

## Proposed Changes

### Komponen 1: Arsitektur & Taksonomi Folder Google Drive

Root Folder: **`Tugas Akhir - 123140205 Andryano Kadarisman`** (Folder ID: `13i2Ww16FTgukID1djcfh5oTRfBqN7kb8`)

```text
📁 Tugas Akhir - 123140205 Andryano Kadarisman/
│
├── 📂 00_PORTAL_DOSEN_PEMBIMBING/              ⭐ [FOLDER YANG DI-SHARE KE DOSEN]
│   ├── 📄 README_PANDUAN_PEMBIMBING.pdf        # Peta ringkas isi dokumen & nomor kontak
│   ├── 📄 Draf_Proposal_Terbaru.pdf            # Selalu berisi PDF naskah proposal terkini
│   ├── 📄 Slide_Progres_Terbaru.pdf            # Selalu berisi slide bimbingan pekan aktif
│   └── 📂 Lampiran_Hasil_Eksperimen/           # Plot traversal utama & tabel metrik kunci
│
├── 📂 01_NASKAH_DAN_DRAF_BAB/                  📝 [DOKUMEN TEKS & PROPOSAL]
│   ├── 📂 01_Milestone_Final_PDF/              # Arsip proposal per tonggak penting (Sempro, Revisi, dsb)
│   ├── 📂 02_Draf_Bab_Per_Sprint/              # Draf individual: Bab_1_Pendahuluan, Bab_2, Bab_3
│   └── 📂 03_LaTeX_Source_Snapshots/           # Zip cadangan source code LaTeX per rilis
│
├── 📂 02_SLIDES_PRESENTASI/                    📊 [PRESENTASI TOUYING / TYPST]
│   ├── 📂 01_Slide_Sempro/                     # Slide resmi Seminar Proposal (10 menit)
│   └── 📂 02_Slide_Progres_Mingguan/           # Progres M01, M02, M03, dst.
│
├── 📂 03_EKSPERIMEN_DAN_METRIK/                🧪 [HASIL RISET & ARTEFAK KODE]
│   ├── 📂 01_Visualisasi_Plot/                 # Plot 2D Russell, perbandingan rute traversal
│   ├── 📂 02_Tabel_Metrik_Benchmark/           # CSV Smoothness (PCC), Evenness (RMSE), jarak V-A
│   └── 📂 03_Snapshot_Codebase/                # Zip kode baseline Gaur & proposed trajectory
│
├── 📂 04_DATASET_DAN_FITUR/                    📦 [DATA PRIMER & EKSTRAKSI]
│   ├── 📂 01_DEAM_Corpus/                      # Audio 1.802 klip & Anotasi dinamis 2 Hz
│   ├── 📂 02_Fitur_Akustik_Ekstraksi/          # Ekstraksi MFCC, Chroma, Spectral Contrast (Librosa)
│   └── 📊 PENJELASAN DATASET                   # Google Sheet inventaris dataset
│
├── 📂 05_LITERATUR_DAN_REFERENSI/              📚 [KAJIAN PUSTAKA]
│   ├── 📂 01_Koleksi_PDF_Paper/                # 21 Paper primer terindeks rapi
│   ├── 📂 02_Salinan_Teks_Markdown/            # Jurnal as Markdown
│   └── 📊 STUDI LITERATUR                      # Google Sheet matriks sintesis & kamus notasi
│
├── 📂 06_ADMINISTRASI_AKADEMIK/                📑 [BERKAS SYARAT SEMPRO & SIDANG]
│   ├── 📂 01_Syarat_Sempro/                    # Transkrip (min 100 SKS), form bimbingan (min 4x), bukti hadir sempro (min 2x)
│   ├── 📂 02_Notulensi_dan_Kartu_Kendali/      # Lembar bimbingan dosen & catatan revisi
│   └── 📊 SEMPRO                               # Master Dashboard Sempro Google Sheets
│
└── 📂 07_BACKUP_DAN_SNAPSHOTS/                 💾 [ARSIP CADANGAN OTOMATIS]
    ├── 📂 Obsidian_Vault_Backups/              # Zip mingguan `Catatan-Memori-Logs`
    └── 📂 Full_Workspace_Snapshots/            # Snapshot zip lingkungan kerja non-audio
```

---

### Komponen 2: Konvensi Penamaan Berkas (Naming Convention SOP)

Agar tidak ada lagi file bernama `draft_final_v2_beneran.pdf`, seluruh berkas yang disinkronkan ke Google Drive wajib mengikuti format deterministik:

| Jenis Berkas | Pola Nama Berkas | Contoh Riil |
| :--- | :--- | :--- |
| **Naskah Lengkap Proposal** | `Proposal_TA_[NIM]_[Nama]_[Milestone]_[YYYYMMDD].pdf` | `Proposal_TA_123140205_Andryano_Sempro_v1.0_20261120.pdf` |
| **Draf Bab Individual** | `Draf_Bab[X]_[Topik]_[NIM]_[YYYYMMDD].pdf` | `Draf_Bab1_Pendahuluan_123140205_20261120.pdf` |
| **Slide Progres Mingguan** | `Slide_Progres_M[XX]_[Fokus]_[NIM].pdf` | `Slide_Progres_M01_Baseline_DEAM_123140205.pdf` |
| **Slide Sempro Final** | `Slide_Sempro_TA_[NIM]_[Nama]_[Versi].pdf` | `Slide_Sempro_TA_123140205_Andryano_v1.0.pdf` |
| **Plot Hasil Eksperimen** | `Plot_[Modul]_[Deskripsi]_[YYYYMMDD].png` | `Plot_Baseline_DEAM_Quadrant_Traversal_20261119.png` |
| **Tabel Metrik Kuantitatif**| `Metrics_[Modul]_[Deskripsi]_[YYYYMMDD].csv` | `Metrics_Baseline_DEAM_Smoothness_Evenness_20261119.csv` |
| **Backup Obsidian Vault** | `Vault_Obsidian_Backup_[YYYYMMDD_HHmm].zip` | `Vault_Obsidian_Backup_20261120_2100.zip` |

---

### Komponen 3: Integrasi Alur Kerja (Workflow Connection)

#### A. Obsidian sebagai Pusat Komando Navigasi (1-Click Access)
Di dalam Obsidian (`Catatan-Memori-Logs/00-Dashboard/Master-Dashboard.md`), kita tambahkan seksi **"Cloud Drive Hub"** yang langsung menautkan folder dan file Google Drive melalui URL web resmi:

```markdown
### ☁️ Google Drive Direct Hub
- 🌐 [Buka Folder Master Tugas Akhir di Google Drive](https://drive.google.com/drive/folders/13i2Ww16FTgukID1djcfh5oTRfBqN7kb8)
- 👨‍🏫 [Buka Portal Berkas untuk Dosen Pembimbing](https://drive.google.com/drive/folders/TARGET_PORTAL_ID)
- 📝 [Folder Naskah Proposal PDF](https://drive.google.com/drive/folders/TARGET_NASKAH_ID)
- 📊 [Master Dashboard Sempro (Google Sheets)](https://docs.google.com/spreadsheets/d/1Iu5A5hGb0ZI4K9G48n8dv2W-SpkjMajS5go47I5D1cI)
```

#### B. Obsidian Shell Command / Hotkey Integration
Menambahkan perintah pintasan di Obsidian (melalui plugin *Shell Commands*):
- Hotkey `Ctrl + Shift + B` (Backup): Menjalankan skrip sinkronisasi backup harian secara senyap.
- Hotkey `Ctrl + Shift + D` (Sync Dashboard): Menjalankan `python -m google_workspace.cli macro sprint-status` dan menyisipkannya ke Daily Note.

#### C. LaTeX Proposal $\leftrightarrow$ Google Drive Connection
- Saat naskah LaTeX `thesis.tex` atau `chapters/chapter-1.tex` diperbarui, git commit & push dilakukan ke GitHub `origin/Proposal-Tugas-Akhir`.
- Bila di-build menjadi `thesis.pdf` (atau via Overleaf), skrip sinkronisasi otomatis menyalin PDF tersebut ke `00_PORTAL_DOSEN_PEMBIMBING/Draf_Proposal_Terbaru.pdf` dan mengarsipkan snapshot di `01_NASKAH_DAN_DRAF_BAB/01_Milestone_Final_PDF/`.

#### D. Slide Typst $\leftrightarrow$ Google Drive Connection
- Saat `typst compile --root "Slides" ...` selesai, PDF yang dihasilkan otomatis disinkronkan ke folder `02_SLIDES_PRESENTASI/02_Slide_Progres_Mingguan/` dan salinan terbaru diperbarui di `00_PORTAL_DOSEN_PEMBIMBING/Slide_Progres_Terbaru.pdf`.

---

### Komponen 4: Otomasi Skrip Sinkronisasi & Backup (1-Command Engine)

Kita buatkan skrip otomatisasi tingkat tinggi yang aman dan ringan:
`scripts/backup_sync_gdrive.ps1` dan ekstensi makro pada `google_workspace/core/macro_runner.py`.

#### [NEW] `scripts/backup_sync_gdrive.ps1`
Fitur skrip ini:
1. **Validasi Berkas:** Memastikan slide terbaru sudah di-compile dari Typst.
2. **Arsip Obsidian Vault:** Melakukan zip terhadap `Catatan-Memori/Catatan-Memori-Logs` (mengecualikan `.obsidian/workspace.json` dan folder cache yang sering berubah).
3. **Packaging Deliverables:** Menyusun naskah Bab 1, Slide Progres M01, visualisasi plot traversal, dan CSV metrik ke dalam folder staging `GDrive_Sprint_1_Deliverables/`.
4. **Opsi Sinkronisasi Drive:**
   - Mode Cloud: Menggunakan `google_workspace.cli` untuk upload otomatis (jika token aktif).
   - Mode Staging Fallback: Membuka folder lokal hasil staging dan folder Google Drive di browser jika token belum di-refresh.

---

### Komponen 5: Tata Kelola Keamanan & Keandalan (Reliability Guardrails)

1. **Prinsip 3-2-1 Backup:**
   * **3 Salinan Data:** (1) NVMe Lokal PC, (2) GitHub Remote Repos, (3) Google Cloud Drive.
   * **2 Format/Media Berbeda:** Git Version Control (kode/teks) + Zip Snapshots/PDF (biner).
   * **1 Lokasi Terpisah (Offsite):** Google Drive Cloud.
2. **Pencegahan Kebocoran Token:**
   * Berkas `token.json`, `credentials.json`, dan `client_secret_*.json` wajib terdaftar di `.gitignore` dan **DILARANG KERAS** diunggah ke Google Drive publik.
3. **Pemisahan Audio Raksasa:**
   * Audio MP3 DEAM (1.802 file $\approx$ 1,2 GB) disimpan di local `EXPERIMENT/Dataset/DEAM/` dan di Google Drive folder `04_DATASET_DAN_FITUR/01_DEAM_Corpus/`. Berkas ini **tidak boleh** masuk ke dalam zip backup rutin agar proses backup selesai dalam < 10 detik.

---

## Verification Plan

### Automated Tests
1. **Verifikasi Integritas Struktur Folder Lokal:**
   ```powershell
   powershell -File "scripts/backup_sync_gdrive.ps1" -DryRun
   ```
   *Expected:* Menampilkan daftar berkas yang akan di-zip dan di-stage tanpa galat.
2. **Verifikasi Output Zip Vault:**
   ```powershell
   Test-Path "GDrive_Sprint_1_Deliverables\06_Backup_Obsidian\*.zip"
   ```
   *Expected:* File zip berukuran wajar (sekitar 2–5 MB), berisi seluruh catatan markdown dengan aman.

### Manual Verification
1. **Verifikasi Tampilan Google Drive:** Buka tautan Google Drive dan pastikan folder tertata secara berurutan `00_` s/d `07_`.
2. **Uji Akses Dosen Pembimbing:** Buka link folder `00_PORTAL_DOSEN_PEMBIMBING` di mode Incognito browser; pastikan file `Draf_Proposal_Terbaru.pdf` dan `Slide_Progres_Terbaru.pdf` dapat langsung dibuka dan dibaca tanpa perlu login akun Google.
3. **Uji Navigasi Obsidian:** Klik tautan Google Drive dari `Master-Dashboard.md` di Obsidian; pastikan browser langsung mengarah ke folder yang tepat.


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
