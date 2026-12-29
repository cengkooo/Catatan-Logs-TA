---
title: "Rencana pengisian `Eksperimen/src/notebooks/README.md`"
type: plan
date: 2026-12-27
time_wib: "23:03"
status: implemented
category: eksperimen-env
topic: "Reschedule TA, Setup Env redmibook-cpu & Struktur Eksperimen"
conversation_id: 3e3191c8-3187-44ae-a91d-b575e4690996
source_artifact: "3e3191c8-3187-44ae-a91d-b575e4690996/implementation_plan_notebooks_readme.md"
daily_log: "[[2026-12-27]]"
prompt_history: "[[Prompt-2026-12-27]]"
paired_artifacts:
  - "[[BRIEF-2026-12-27-01-setup-env-redmibook-cpu-dan-eksperimen]]"
related_todolist:
  - "[[04-Phase-04-Coding-Eksperimen-DEAM]]"
related_folders:
  - "Eksperimen/"
  - "Eksperimen/src/"
  - "referensi/"
related_files:
  - "Eksperimen/src/notebooks/README.md"
tags:
  - todolist
  - plan-artifact
  - eksperimen-env
  - status/implemented
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-12-27, 23:03 WIB
> - **Topik Sesi:** Reschedule TA, Setup Env redmibook-cpu & Struktur Eksperimen
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `3e3191c8-3187-44ae-a91d-b575e4690996/implementation_plan_notebooks_readme.md`
> - **Log Harian:** Daily Log: [[2026-12-27]] | Prompt History: [[Prompt-2026-12-27]]
> - **Pasangan Brief-Log:** [[BRIEF-2026-12-27-01-setup-env-redmibook-cpu-dan-eksperimen]]
> - **Catatan 09-todolist Terkait:** [[04-Phase-04-Coding-Eksperimen-DEAM]]
> - **Folder Terkait:** `Eksperimen/`, `Eksperimen/src/`, `referensi/`
> - **Berkas Terkait:** `Eksperimen/src/notebooks/README.md`
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Rencana pengisian `Eksperimen/src/notebooks/README.md`

## Goal Description
Mengubah [Eksperimen/src/notebooks/README.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/src/notebooks/README.md) dari 3 baris placeholder menjadi **kontrak kerja standar untuk manusia dan agen AI** saat membuat atau menjalankan notebook (khususnya `colab_runner.ipynb` via VS Code + Google Colab GPU).

Dokumen ini dimulai dari **spesifikasi dan pengecekan hardware runtime**, lalu menjabarkan alur sel standar, data, secret, eksekusi, sampai penyimpanan hasil agar eksperimen tidak gagal di tengah jalan.

### Temuan faktual yang wajib tercermin di README
- Repo kode aktif: `https://github.com/cengkooo/Eksperimen-TA.git` (bersih, 67 file tracked, tanpa dataset).
- Kondisi Google Drive saat ini (`G:\My Drive\Tugas Akhir\04_DATASET_DAN_FITUR\DEAM\`): **hanya berisi folder ter-ekstrak** (`DEAM_Annotations/` dan `DEAM_audio/`), **belum ada `DEAM.zip`**! Jadi panduan notebook wajib mengingatkan pengguna untuk mengunggah `src/data/raw/DEAM.zip` (`1.322,3 MB`) satu kali ke Drive agar ekstraksi di Colab cepat (menghindari baca 1.802 MP3 langsung dari Drive mount).

---

## User Review Required

> [!IMPORTANT]
> Dokumen ini **murni panduan Markdown** (tidak membuat `colab_runner.ipynb`, tidak mengubah kode eksperimen, dan tidak mengunggah `DEAM.zip` otomatis). Setelah kamu setujui, saya hanya memperbarui `Eksperimen/src/notebooks/README.md`.

---

## Open Questions

> [!NOTE]
> Opsional, konfirmasi kalau ada preferensi khusus:
> 1. Selain `README.md`, mau sekalian saya buatkan kerangka `colab_runner.ipynb` kosong/tipis mengikuti template tersebut? *(Default: hanya isi `README.md` dulu.)*
> 2. Mau cantumkan juga **prompt ringkas siap-copy untuk AI** (biar tiap kali buka sesi AI baru, tinggal suruh AI baca `src/notebooks/README.md`)? *(Rekomendasi: ya, 1 blok pendek di bagian bawah README.)*

---

## Proposed Changes

### Dokumentasi Kontrak Runtime & Notebook

#### [MODIFY] [README.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/src/notebooks/README.md)
Menyusun **7 bagian ringkas dan operasional**:

1. **Prinsip Utama (*Thin Launcher*)**
   - Logika algoritma tetap di `src/models/` dan entry point di `code/`.
   - Notebook hanya mengatur runtime, sinkronisasi kode/data, secret, dan pemanggilan CLI lewat `!python ...`.
   - Tidak ada logika bisnis besar, tidak ada duplikasi `.git` di dalam folder Drive, dan wajib bersih output (`nbstripout`) sebelum commit.

2. **Kontrak Hardware & Runtime (Wajib Dicek di Awal)**
   - Tabel probe wajib tiap sesi baru:
     - **GPU:** nama model & VRAM (`nvidia-smi`), status `torch.cuda.is_available()`
     - **CPU & RAM:** jumlah core (`nproc`) & total/sisa RAM (`free -h`)
     - **Disk sementara (`/content`):** ruang bebas minimal **5 GB** (`df -h /content`) untuk ekstrak `DEAM.zip` + cache fitur
     - **Software:** versi Python, `torch`, dan CUDA bawaan Colab
   - Aturan keras GPU:
     - **Jangan menimpa PyTorch/CUDA bawaan Colab** dan jangan terapkan `uv.lock` lokal.
     - Jika GPU tidak aktif untuk batch besar, hentikan dan ganti runtime (T4/L4/A100).
     - Untuk tabel perbandingan final Bab IV, jadikan `pc-5060ti` sebagai mesin rujukan utama agar tidak muncul selisih numerik lintas generasi GPU.
   - **Template pencatatan runtime Colab** (untuk disalin ke `../../ENVIRONMENT.md` saat pertama kali mendapat GPU Colab):
     ```markdown
     | Komponen | Nilai terverifikasi (Colab) |
     | :--- | :--- |
     | Tanggal verifikasi | YYYY-MM-DD |
     | GPU & VRAM | (isi dari nvidia-smi) |
     | CPU / RAM / Disk bebas | (isi dari nproc, free -h, df -h) |
     | Python / PyTorch / CUDA | (isi dari sel 1) |
     | Status `drive.mount` di VS Code | OK / Fallback browser |
     ```

3. **Urutan Sel Standar (`colab_runner.ipynb`)**
   - **Sel 0 (Header run):** tanggal, `ENV_NAME=colab`, tujuan run, config yang dipakai (`src/configs/...`).
   - **Sel 1 (Hardware & Environment Probe):** `!nvidia-smi`, `!nproc`, `!free -h`, `!df -h /content`, cetak versi Python/`torch`/CUDA.
   - **Sel 2 (Sinkronisasi Kode via GitHub):** `git clone` / `git pull` dari `https://github.com/cengkooo/Eksperimen-TA.git` ke `/content/Eksperimen-TA`, lalu cetak `git rev-parse --short HEAD`.
   - **Sel 3 (Instalasi Paket Tambahan Ringan):** pasang `ffmpeg` (bila belum ada) dan paket non-PyTorch (`librosa`, `soundfile`, `wandb`, `pyyaml`, `pydantic-settings`, `python-dotenv`, `pyarrow`, `pingouin`, `seaborn`, `rich`) tanpa mengubah `torch`/`torchaudio`.
   - **Sel 4 (Persiapan Dataset DEAM ke `/content/local_data/`):**
     - Peringatan faktual bahwa `DEAM.zip` **belum ada** di Google Drive (`04_DATASET_DAN_FITUR\DEAM\` saat ini hanya berisi folder ter-ekstrak).
     - Alur cepat yang disarankan: unggah `DEAM.zip` (`1.322,3 MB`) satu kali ke Drive, lalu ekstrak ke `/content/local_data/DEAM` di awal sesi.
     - Fallback bila hanya folder Drive yang tersedia (dan catatan bahwa membaca 1.802 MP3 langsung dari Drive mount lambat).
     - Setel `DEAM_ROOT=/content/local_data/DEAM` dan verifikasi jumlah MP3 (`1.802`) + 4 file anotasi rata-rata.
   - **Sel 5 (Secret & Metadata W&B):** baca `WANDB_API_KEY` dari Colab Secrets (`userdata.get("WANDB_API_KEY")`) — dilarang hardcode di sel; catat metadata `env_name="colab"`, `gpu_name`, `torch_version`, `cuda_version`, `os_platform`, `git_commit_sha` ke proyek `andryanoshevchenkolimbong-itera/TA-123140205-KNN-GAUR-DEAM`.
   - **Sel 6 (Eksekusi via Subprocess Segar & Backup Hasil):** jalankan `!python code/<skrip>.py` (bukan `import` langsung di kernel agar kode hasil `git pull` selalu terbaca). Salin seluruh output CSV/plot/JSON penting dari `/content/` ke `G:\My Drive\Tugas Akhir\03_EKSPERIMEN_DAN_METRIK\` sebelum sesi ditutup (karena `/content/` bersifat sementara).

4. **Aturan Kebersihan Git & VS Code**
   - Jalankan `nbstripout` sebelum commit `.ipynb`.
   - Jika `drive.mount` bermasalah lewat extension VS Code, buka notebook satu kali di browser Colab untuk autentikasi awal, lalu kembali ke VS Code.
   - Gunakan `pathlib.Path` dan line ending LF agar aman dipakai bersama Windows (`redmibook-cpu`, `pc-5060ti`) dan Linux (Colab / CachyOS).

5. **Checklist Singkat Sebelum `Run All` di Colab**
   - [ ] Kode terbaru sudah di-`git push` ke `Eksperimen-TA`.
   - [ ] Runtime VS Code sudah mengarah ke **GPU Colab** (bukan CPU lokal).
   - [ ] `DEAM.zip` sudah tersedia di Drive (atau path alternatif sudah disetel).
   - [ ] `WANDB_API_KEY` sudah tersimpan di Colab Secrets.
   - [ ] Hasil run punya jalur simpan permanen (W&B + Drive).

6. **Daftar Isi Notebook di Folder Ini**
   - Tabel ringkas (`colab_runner.ipynb` -> *belum dibuat*).

7. **Rujukan Cepat untuk Agen AI** *(opsional, sesuai Pertanyaan 2)*
   - Satu blok instruksi pendek yang bisa disalin user agar AI selalu memeriksa hardware, memakai `!python`, menjaga PyTorch Colab, menghindari hardcode path/secret, dan tidak mengarang hasil saat dataset belum siap.

---

## Verification Plan

### Automated Tests
1. Pastikan `Eksperimen/src/notebooks/README.md` terisi rapi dan tidak mengandung em dash (`—`) maupun secret asli.
2. Cek seluruh tautan relatif (`../../ENVIRONMENT.md`, `../../PLAN-ENVIRONMENT.md`, `../configs/`, `../../code/`) benar-benar mengarah ke file/folder yang ada.

### Manual Verification
1. Buka `Eksperimen/src/notebooks/README.md` di Markdown Preview VS Code dan pastikan semua tabel serta blok kode terbaca jelas.


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
