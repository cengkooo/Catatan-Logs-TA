---
title: "Rencana Implementasi \"Zero-Risk\": Penataan Repositori Tugas Akhir (Anti-Conflict)"
type: plan
date: 2026-11-18
time_wib: "14:06"
status: implemented
category: infrastruktur
topic: "Reorganisasi Repositori TA (Zero-Risk)"
conversation_id: d8152142-d3e8-44b3-8972-6cfbf6a10c82
source_artifact: "d8152142-d3e8-44b3-8972-6cfbf6a10c82/reorganisasi_struktur_folder_ta.md"
daily_log: "[[2026-11-18]]"
prompt_history: "[[Prompt-2026-11-18]]"
paired_artifacts:
  - "[[BRIEF-2026-11-18-01-reorganisasi-struktur-folder-ta]]"
related_folders:
  - "Catatan-Memori/Catatan-Memori-Logs/"
  - "EXPERIMENT/"
  - "EXPERIMENT/.gitignore/"
  - "EXPERIMENT/Code/"
  - "EXPERIMENT/Dataset/"
  - "Eksperimen/"
  - "google_workspace/"
  - "proposal-penelitian-andryano-123140205/"
  - "referensi/"
related_files:
  - "Catatan-Memori/Catatan-Memori-Logs"
  - "EXPERIMENT/.gitignore"
  - "EXPERIMENT/Code/baseline_gaur"
  - "EXPERIMENT/Dataset/DEAM"
tags:
  - todolist
  - plan-artifact
  - infrastruktur
  - status/implemented
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-11-18, 14:06 WIB
> - **Topik Sesi:** Reorganisasi Repositori TA (Zero-Risk)
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `d8152142-d3e8-44b3-8972-6cfbf6a10c82/reorganisasi_struktur_folder_ta.md`
> - **Log Harian:** Daily Log: [[2026-11-18]] | Prompt History: [[Prompt-2026-11-18]]
> - **Pasangan Brief-Log:** [[BRIEF-2026-11-18-01-reorganisasi-struktur-folder-ta]]
> - **Folder Terkait:** `Catatan-Memori/Catatan-Memori-Logs/`, `EXPERIMENT/`, `EXPERIMENT/.gitignore/`, `EXPERIMENT/Code/`, `EXPERIMENT/Dataset/`, `Eksperimen/`, `google_workspace/`, `proposal-penelitian-andryano-123140205/`, `referensi/`
> - **Berkas Terkait:** `Catatan-Memori/Catatan-Memori-Logs`, `EXPERIMENT/.gitignore`, `EXPERIMENT/Code/baseline_gaur`, `EXPERIMENT/Dataset/DEAM`
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# 🛡️ Rencana Implementasi "Zero-Risk": Penataan Repositori Tugas Akhir (Anti-Conflict)

Dokumen ini mendefinisikan rencana aksi teknis penataan ruang kerja (*workspace*) **Tugas Akhir Teknik Informatika ITERA** dengan jaminan **100% keamanan terhadap repositori GitHub eksisting, nol risiko konflik Git, nol risiko data hilang, dan nol disrupsi terhadap konfigurasi lokal**.

---

## 🎯 Goal Description

Berdasarkan audit teknis, workspace `D:\Kuliah\Semester 7\Tugas Akhir\Proposal Tugas Akhir` merupakan **lingkungan Multi-Repo**:
1. **Repo 1:** [`proposal-penelitian-andryano-123140205/`](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205)
   * Terkoneksi ke `https://github.com/cengkooo/proposal-penelitian-andryano-123140205.git` (Branch: `Proposal-Tugas-Akhir`).
   * Berisi seluruh naskah proposal LaTeX standar UNESCO ITERA Bab 8.
2. **Repo 2:** [`EXPERIMENT/Code/baseline_gaur/`](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/EXPERIMENT/Code/baseline_gaur)
   * Terkoneksi ke `https://github.com/cengkooo/Baseline-KNN-Gaur.git` (Branch: `main`).
   * Berisi kode replikasi model acuan Gaur (2023) yang terakselerasi CUDA RTX 3070 Ti.
3. **Modul Lokal:**
   * [`Catatan-Memori/Catatan-Memori-Logs/`](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs) (Obsidian Vault).
   * [`EXPERIMENT/Dataset/DEAM/`](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/EXPERIMENT/Dataset/DEAM) (1.802 audio MP3 & anotasi CSV).
   * [`referensi/`](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/referensi) (21 paper primer).
   * [`google_workspace/`](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/google_workspace) (Otomasi kalender).

Tujuan rencana **Zero-Risk** ini adalah: **melakukan penataan dan pembersihan tanpa mengubah satupun jalur (path) repositori Git, menjaga seluruh riwayat commit, serta melindungi file raksasa dari insiden push ke GitHub**.

---

## ⚠️ User Review Required

> [!IMPORTANT] Prinsip Perlindungan Mutlak (Zero-Risk Guardrails)
> 1. **Nama & Jalur Folder Git TIDAK AKAN DIUBAH:**
>    * Folder `proposal-penelitian-andryano-123140205/` **TETAP UTUH**.
>    * Folder `EXPERIMENT/Code/baseline_gaur/` **TETAP UTUH**.
>    * Folder `Catatan-Memori/Catatan-Memori-Logs/` **TETAP UTUH** (agar pengaturan vault dan tautan `[[...]]` internal Obsidian tidak perlu disetel ulang).
> 2. **Tidak Ada 'Git Rebase', 'Force Push', atau 'Reset':**
>    Seluruh operasi hanya menyentuh file sampah non-git di tingkat root.
> 3. **Proteksi File Raksasa:**
>    Arsip `DEAM.zip` (1,38 GB) dan 1.802 file `.mp3` di `EXPERIMENT/Dataset/` diproteksi ketat lewat `.gitignore` agar tidak menyebabkan *timeout* atau *reject push* di GitHub.

---

## ❓ Open Questions

*Saat ini tidak ada pertanyaan tertunda. Pendekatan Zero-Risk mengunci seluruh path Git yang sudah terbukti bekerja dengan baik.*

---

## 🗺️ Arsitektur "Zero-Risk" (Visual Multi-Repo Map)

Berikut peta arsitektur yang dipertahankan:

```mermaid
graph TD
    subgraph Multi_Repo_Workspace["📁 Proposal Tugas Akhir (Root Workspace)"]
        subgraph Git_Repo_1["🟢 GitHub Repo: proposal-penelitian-andryano-123140205"]
            Naskah["📄 chapters/ (chapter-1.tex s/d 5)<br/>thesis.tex & references.bib"]
        end

        subgraph Git_Repo_2["🟢 GitHub Repo: Baseline-KNN-Gaur"]
            Code["💻 src/ (loader, extractor, knn, splits)<br/>experiments/ (results & configs)"]
        end

        subgraph Local_Storage["📦 Penyimpanan Lokal (Non-Git Tracked)"]
            Obsidian["📓 Catatan-Memori/ (Obsidian Vault)"]
            Dataset["🎵 EXPERIMENT/Dataset/DEAM/ (1.802 MP3s)"]
            Referensi["📚 referensi/ (21 PDF Paper)"]
            Tools["⚙️ google_workspace/ (Otomasi Calendar)"]
        end

        subgraph Housekeeping["🧹 File Konfigurasi Root"]
            GitIgnore[".gitignore (Master)"]
            Agents["AGENTS.md & GEMINI.md"]
            Readme["README.md (Panduan Navigasi)"]
            Arsip["arsip/ (Dokumen Historis)"]
        end
    end
```

---

## 🛠️ Proposed Changes

Penataan dilakukan secara bertahap dalam 4 komponen:

### 1. Komponen Root Housekeeping (Pembersihan File Sampah)
Menghilangkan file sisa yang tidak terpakai agar root bersih dan profesional.

#### [DELETE] `download.html`
* **Lokasi:** `D:\Kuliah\Semester 7\Tugas Akhir\Proposal Tugas Akhir\download.html`
* **Alasan:** Berkas kosong berukuran 0 byte sisa unduhan browser.

#### [DELETE] `Version Proposal TA/`
* **Lokasi:** `D:\Kuliah\Semester 7\Tugas Akhir\Proposal Tugas Akhir\Version Proposal TA`
* **Alasan:** Folder lama yang hanya berisi berkas kosong `Log TA.md` (0 byte).

#### [NEW] `arsip/Proposal Pengajuan TA.pdf`
* **Aksi:** Memindahkan `Proposal Pengajuan TA.pdf` (berkas pengajuan judul awal) dari root ke folder baru `arsip/` agar tidak mengotori root.

---

### 2. Komponen Proteksi Git (`.gitignore` Master)
Memastikan seluruh sub-proyek memiliki perlindungan terstandarisasi.

#### [NEW] `.gitignore` (Root Workspace)
Mencegah file biner LaTeX, cache Python, dan dataset ter-commit ke luar jalurnya:
```gitignore
# Root Master .gitignore
# 1. LaTeX Temporary Files
*.aux
*.bbl
*.blg
*.fdb_latexmk
*.fls
*.lof
*.log
*.lol
*.lot
*.out
*.synctex.gz
*.run.xml
*.equ

# 2. Python & Virtual Environments
__pycache__/
*.py[cod]
.venv/
venv/
*.pt
*.pth

# 3. Large Datasets & Archives
*.zip
*.tar.gz
EXPERIMENT/Dataset/
**/DEAM_audio/
**/MEMD_audio/

# 4. OS & Editor Junk
.DS_Store
Thumbs.db
*.swp
*.swo
```

#### [MODIFY] `EXPERIMENT/.gitignore`
Memastikan perlindungan dataset DEAM di dalam folder eksperimen:
```gitignore
# Ignore large dataset files in EXPERIMENT
Dataset/*.zip
Dataset/**/*.mp3
Dataset/**/MEMD_audio/
```

---

### 3. Komponen Navigasi Repositori (`README.md` Root)
Menyediakan peta panduan resmi bagi penguji atau dosen pembimbing saat membuka root repositori.

#### [NEW] `README.md` (Root Workspace)
Dokumen pengantar yang menjelaskan struktur multi-repo:
* **Naskah Proposal:** Rujukan ke `proposal-penelitian-andryano-123140205/`.
* **Kode Eksperimen & Baseline:** Rujukan ke `EXPERIMENT/Code/baseline_gaur/`.
* **Dataset Primer:** Rujukan ke `EXPERIMENT/Dataset/DEAM/`.
* **Second Brain:** Rujukan ke `Catatan-Memori/Catatan-Memori-Logs/`.

---

### 4. Komponen Verifikasi Integritas Git Eksisting
Memastikan status git di kedua repo tetap bersih (*clean working tree*).

#### [MODIFY] Sinkronisasi Git Status `proposal-penelitian-andryano-123140205`
* Verifikasi file-file `.tex` dan `.bib` yang termodifikasi.
* Pastikan branch `Proposal-Tugas-Akhir` tetap sinkron dengan remote `origin`.

#### [MODIFY] Sinkronisasi Git Status `EXPERIMENT/Code/baseline_gaur`
* Verifikasi penambahan modul `split_utils.py` dan method `transform()` di `preprocessing.py`.
* Pastikan branch `main` tetap sinkron dengan remote `origin`.

---

## 🧪 Verification Plan

### Automated Tests (Verifikasi Eksekusi Otomatis)

1. **Test 1: Status Git Repo 1 (Naskah LaTeX)**
   ```powershell
   cd "D:\Kuliah\Semester 7\Tugas Akhir\Proposal Tugas Akhir\proposal-penelitian-andryano-123140205"
   git status
   git remote -v
   # Memastikan remote tetap: https://github.com/cengkooo/proposal-penelitian-andryano-123140205.git
   ```

2. **Test 2: Status Git Repo 2 (Baseline Gaur)**
   ```powershell
   cd "D:\Kuliah\Semester 7\Tugas Akhir\Proposal Tugas Akhir\EXPERIMENT\Code\baseline_gaur"
   git status
   git remote -v
   # Memastikan remote tetap: https://github.com/cengkooo/Baseline-KNN-Gaur.git
   ```

3. **Test 3: Uji Eksekusi Kode Baseline Python dengan Path DEAM**
   ```powershell
   cd "D:\Kuliah\Semester 7\Tugas Akhir\Proposal Tugas Akhir\EXPERIMENT\Code\baseline_gaur"
   python experiments/run_experiment.py --playlist_length 12 --k_neighbors 7
   # Harus menghasilkan Exit Code 0 dan memuat 1.802 lagu DEAM tanpa error
   ```

4. **Test 4: Uji Integritas Partisi Manifest Data**
   ```powershell
   python -c "import os; assert os.path.exists('experiments/splits/deam_train_manifest.csv'); print('Manifests intact!')"
   ```

### Manual Verification
1. Periksa folder root: pastikan `download.html` dan `Version Proposal TA/` sudah hilang, dan `Proposal Pengajuan TA.pdf` telah rapi di dalam `arsip/`.
2. Buka aplikasi **Obsidian**: pastikan seluruh catatan harian, matriks literatur, dan kanban di `Catatan-Memori` tetap terbuka normal tanpa peringatan berkas hilang.

---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
