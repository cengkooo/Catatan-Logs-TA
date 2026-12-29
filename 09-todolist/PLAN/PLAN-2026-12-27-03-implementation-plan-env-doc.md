---
title: "Rencana pembuatan `EXPERIMENT/ENVIRONMENT.md`"
type: plan
date: 2026-12-27
time_wib: "22:21"
status: implemented
category: eksperimen-env
topic: "Reschedule TA, Setup Env redmibook-cpu & Struktur Eksperimen"
conversation_id: 3e3191c8-3187-44ae-a91d-b575e4690996
source_artifact: "3e3191c8-3187-44ae-a91d-b575e4690996/implementation_plan_env_doc.md"
daily_log: "[[2026-12-27]]"
prompt_history: "[[Prompt-2026-12-27]]"
paired_artifacts:
  - "[[BRIEF-2026-12-27-01-setup-env-redmibook-cpu-dan-eksperimen]]"
related_todolist:
  - "[[04-Phase-04-Coding-Eksperimen-DEAM]]"
related_folders:
  - "EXPERIMENT/"
  - "EXPERIMENT/ENVIRONMENT.md/"
  - "EXPERIMENT/PLAN-ENVIRONMENT.md/"
  - "Eksperimen/"
  - "referensi/"
related_files:
  - "EXPERIMENT/ENVIRONMENT.md"
  - "EXPERIMENT/PLAN-ENVIRONMENT.md"
tags:
  - todolist
  - plan-artifact
  - eksperimen-env
  - status/implemented
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-12-27, 22:21 WIB
> - **Topik Sesi:** Reschedule TA, Setup Env redmibook-cpu & Struktur Eksperimen
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `3e3191c8-3187-44ae-a91d-b575e4690996/implementation_plan_env_doc.md`
> - **Log Harian:** Daily Log: [[2026-12-27]] | Prompt History: [[Prompt-2026-12-27]]
> - **Pasangan Brief-Log:** [[BRIEF-2026-12-27-01-setup-env-redmibook-cpu-dan-eksperimen]]
> - **Catatan 09-todolist Terkait:** [[04-Phase-04-Coding-Eksperimen-DEAM]]
> - **Folder Terkait:** `EXPERIMENT/`, `EXPERIMENT/ENVIRONMENT.md/`, `EXPERIMENT/PLAN-ENVIRONMENT.md/`, `Eksperimen/`, `referensi/`
> - **Berkas Terkait:** `EXPERIMENT/ENVIRONMENT.md`, `EXPERIMENT/PLAN-ENVIRONMENT.md`
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Rencana pembuatan `EXPERIMENT/ENVIRONMENT.md`

## Goal Description
Membuat dokumentasi referensi lengkap dan faktual di `EXPERIMENT/ENVIRONMENT.md` yang menjelaskan **environment dan tech stack** eksperimen Tugas Akhir (`baseline_gaur` vs `proposed_trajectory` pada dataset DEAM), sebagai pasangan operasional dari dokumen perencanaan [PLAN-ENVIRONMENT.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/EXPERIMENT/PLAN-ENVIRONMENT.md).

Perbedaan peran kedua dokumen:
- **`PLAN-ENVIRONMENT.md`:** acuan perencanaan, aturan lintas OS, dan roadmap implementasi/kandidat opsional.
- **`ENVIRONMENT.md`:** spesifikasi aktual yang terpasang saat ini (lengkap dengan versi terverifikasi), fungsi tiap alat/paket dalam pipeline eksperimen, arsitektur folder, panduan pakai harian, serta daftar status apa yang sudah siap vs belum disiapkan di mesin lain.

---

## User Review Required

> [!IMPORTANT]
> **Pencatatan status jujur (tanpa mengarang spesifikasi):**
> - Hanya **`redmibook-cpu`** yang diukur langsung di sesi ini (`RedmiBook 15`, `i3-1115G4`, `RAM 7,8 GB`, `Windows 10 Home 10.0.19045`).
> - Untuk **`asus-3070ti`**, **`pc-5060ti`**, dan **`colab`**, dokumen mencatat peran, backend PyTorch target (`cu128` / bawaan Colab), serta tanda *"belum diverifikasi di mesin ini"* sampai setup fisik masing-masing dijalankan.
> - **`torch`/`torchaudio`**, **PowerShell 7**, **`WANDB_API_KEY` asli**, dan **`deam_extracted_features.csv`** dicatat secara jujur sebagai belum terpasang/terisi pada `redmibook-cpu`.

---

## Open Questions

> [!NOTE]
> Jika ada yang ingin disesuaikan sebelum file ditulis:
> 1. Apakah `ENVIRONMENT.md` juga perlu menyertakan **daftar lengkap 99 paket** (freeze/lampiran ringkas) atau cukup **tabel 27 paket inti & penunjang** yang relevan untuk eksperimen dan Bab III/Code Walkthrough? *(Rekomendasi: tabel terkelompok 27 paket agar mudah dibaca manusia dan dosen penguji.)*
> 2. Apakah kamu ingin sekalian mencantumkan **subbagian singkat siap-rujuk untuk Bab III (Spesifikasi Perangkat Keras & Lunak)** dalam format ringkas?

---

## Proposed Changes

### Dokumentasi Environment & Tech Stack

#### [NEW] `EXPERIMENT/ENVIRONMENT.md`
Menyusun dokumen Markdown terstruktur dalam **9 bagian**:

1. **Identitas Proyek & Status Ringkas**
   - Judul/ruang lingkup (`baseline_gaur` vs `proposed_trajectory` pada DEAM 1.802 klip, anotasi dinamis 2 Hz).
   - Tanggal pembaruan (`2026-12-27`), rujukan silang ke [PLAN-ENVIRONMENT.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/EXPERIMENT/PLAN-ENVIRONMENT.md), dan ringkasan kesiapan tiap profil.
2. **Arsitektur Profil Komputasi (4 Environment)**
   - Tabel perbandingan **`redmibook-cpu`** (verified: `LAPTOP-7PGINF7R`, TIMI RedmiBook 15, Intel Core i3-1115G4 2C/4T, RAM 7,8 GB, Windows 10 Home 10.0.19045), **`asus-3070ti`** (target `cu128`, perlu konfirmasi OS), **`pc-5060ti`** (mesin utama tabel final Bab 4, target `cu128+`), dan **`colab`** (cadangan GPU cloud via VS Code).
   - Diagram `mermaid` (`flowchart LR`) alur kerja lintas mesin (Edit di `redmibook-cpu` -> GitHub -> Eksekusi di `pc-5060ti`/`asus-3070ti`/`colab` -> W&B -> Google Drive).
3. **Alat Pengembangan & Runtime Sistem (Terverifikasi di `redmibook-cpu`)**
   - Tabel versi aktual & lokasi: `git 2.48.1.windows.1`, `uv 0.12.12`, `Python 3.11.15` (venv `C:\dev\venvs\ta-experiment`), `ffmpeg 9.1-essentials_build` (portabel tanpa admin), VS Code + 5 extension (`Python`, `Pylance`, `Jupyter`, `Google Colab`, `Ruff`), Warp (`%LOCALAPPDATA%\Programs\Warp\warp.exe`), Google Drive for Desktop (`G:\My Drive\Tugas Akhir\`), serta PowerShell 5.1 (PowerShell 7 dicatat opsional/belum terpasang).
4. **Tech Stack Python (27 Paket Utama dari 99 Paket Terpasang)**
   - Dikelompokkan berdasarkan lapisan:
     - **Numerik, ML & Preprocessing:** `numpy 2.4.6`, `pandas 3.1.2`, `scipy 1.17.1`, `scikit-learn 1.9.1`, `statsmodels 0.15.0`, `joblib 1.6.0`, `pyarrow 27.0.0`, `tqdm 4.70.2`.
     - **Audio & Ekstraksi Fitur:** `librosa 0.11.0`, `soundfile 0.14.0`, `audioread 3.1.0`, `soxr 1.2.0`, `numba 0.68.1`, `llvmlite 0.50.0` (ditunjang `ffmpeg 9.1`).
     - **Evaluasi Statistik & Visualisasi UNESCO:** `pingouin 0.7.0`, `matplotlib 3.11.2`, `seaborn 0.13.2`.
     - **Experiment Tracking & Logging:** `wandb 0.32.0` (`entity="andryanoshevchenkolimbong-itera"`, `project="TA-123140205-KNN-GAUR-DEAM"`), `rich 15.0.0`.
     - **Konfigurasi & Secret:** `pyyaml 6.0.5`, `pydantic 2.14.4`, `pydantic-settings 2.16.4`, `python-dotenv 1.2.5`.
     - **Kualitas Kode & Testing:** `ruff 0.17.8`, `pytest 9.2.0`, `nbstripout 0.9.2`, `pre-commit 4.7.0`.
     - **Compute GPU (belum dipasang di `redmibook-cpu`):** `torch` & `torchaudio` (`cpu` opsional untuk laptop ini, `cu128` untuk Asus/PC, bawaan Colab di cloud).
   - Kolom wajib: **Paket**, **Versi Terpasang**, **Status**, **Fungsi Spesifik di Eksperimen TA**.
5. **Struktur Direktori & Pemisahan Data / Kode / Secret**
   - Pohon aktual `EXPERIMENT/` (`Code/baseline_gaur`, `Code/proposed_trajectory`, `Dataset/DEAM`, `.env`, `.env.example`, `.gitattributes`, `.gitignore`, `PLAN-ENVIRONMENT.md`, `ENVIRONMENT.md`).
   - Pemisahan penyimpanan: SSD lokal (`C:\dev\venvs\ta-experiment`), GitHub (kode), dan Google Drive (`G:\My Drive\Tugas Akhir\04_DATASET_DAN_FITUR\DEAM` & `03_EKSPERIMEN_DAN_METRIK`).
   - Catatan status Git saat ini (repo aktif ada di `Code/baseline_gaur/`, belum di root `EXPERIMENT/` atau `Code/proposed_trajectory/`).
6. **File Konfigurasi Environment**
   - Ringkasan isi & peran `.env.example`, `.env`, `.gitattributes` (`eol=lf`), `.gitignore`, serta variabel user `UV_PROJECT_ENVIRONMENT` dan `PATH`.
7. **Cara Pakai Harian (Cheat Sheet `redmibook-cpu`)**
   - Aktivasi venv, cek versi & health check, lint `ruff`, jalan `pytest`, serta panduan memilih interpreter di VS Code.
8. **Catatan Reproduksibilitas & Integritas (Rujukan Sidang / Code Walkthrough)**
   - Alasan penggunaan Python 3.11 (stabilitas `librosa`/`numba`), seed tetap (`random_state=42`), konsistensi 1 mesin rujukan (`pc-5060ti`) untuk tabel final Bab 4, dan larangan commit `.env`/`wandb/`/`DEAM.zip`/MP3.
   - Catatan ringkas kesiapan Bab III (spesifikasi hardware/software yang boleh dikutip apa adanya).
9. **Daftar Belum Dikonfigurasi / Tindak Lanjut Lintas Mesin**
   - Checklist faktual: `torch`/`torchaudio` (bila dibutuhkan), pengisian `WANDB_API_KEY` asli, setup fisik `asus-3070ti` & `pc-5060ti`, `colab_runner.ipynb`, `deam_extracted_features.csv`, serta pengaman kode di `deam_loader.py`, `deam_extractor.py`, dan `utils_cuda.py` (merujuk `PLAN-ENVIRONMENT.md`).

> **Catatan gaya bahasa:** Mematuhi `bahasa-inti` (ragam konsultatif-dokumentasi bersih, tanpa em dash, tanpa AI slop) dan tidak menyalin mentah `PLAN-ENVIRONMENT.md`.

---

## Verification Plan

### Automated Tests
1. Pastikan file `EXPERIMENT/ENVIRONMENT.md` terbuat dan tidak kosong (`Get-Item`).
2. Verifikasi seluruh angka versi di `EXPERIMENT/ENVIRONMENT.md` cocok dengan keluaran aktual `uv pip list --python C:\dev\venvs\ta-experiment\Scripts\python.exe` serta `uv --version`, `ffmpeg -version`, `git --version`.
3. Cek tidak ada em dash (`—`) dan tidak ada secret asli (`WANDB_API_KEY` sungguhan) yang tertulis di file.
4. Pastikan file [PLAN-ENVIRONMENT.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/EXPERIMENT/PLAN-ENVIRONMENT.md) tetap utuh dan tidak termodifikasi.

### Manual Verification
1. Buka `EXPERIMENT/ENVIRONMENT.md` di VS Code / Markdown Preview (atau Obsidian) dan pastikan diagram `mermaid` dan seluruh tabel tampil rapi.


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
