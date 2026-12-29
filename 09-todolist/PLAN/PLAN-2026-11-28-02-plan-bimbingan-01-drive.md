---
title: "Rencana Penataan dan Penambahan Berkas Folder Google Drive Bimbingan #01"
type: plan
date: 2026-11-28
time_wib: "18:13"
status: implemented
category: gdrive-bimbingan
topic: "GDrive Bimbingan #01 & Diagram 4 Jalur Model"
conversation_id: de322166-5284-4e41-b4b8-3449b53cf1e0
source_artifact: "de322166-5284-4e41-b4b8-3449b53cf1e0/plan_bimbingan_01_drive.md"
daily_log: "[[2026-11-28]]"
prompt_history: "[[Prompt-2026-11-28]]"
related_todolist:
  - "[[08-Task-Setup-GDrive-dan-Backup]]"
  - "[[03-Phase-03-Bab-3-Metodologi-Desain]]"
related_folders:
  - "GDrive_Sprint_1_Deliverables/"
  - "google_workspace/"
  - "google_workspace/connect_workspace.py/"
  - "google_workspace/core/"
  - "google_workspace/token.json/"
related_files:
  - "google_workspace/connect_workspace.py"
  - "google_workspace/core/drive_client.py"
  - "google_workspace/token.json"
tags:
  - todolist
  - plan-artifact
  - gdrive-bimbingan
  - status/implemented
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-11-28, 18:13 WIB
> - **Topik Sesi:** GDrive Bimbingan #01 & Diagram 4 Jalur Model
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `de322166-5284-4e41-b4b8-3449b53cf1e0/plan_bimbingan_01_drive.md`
> - **Log Harian:** Daily Log: [[2026-11-28]] | Prompt History: [[Prompt-2026-11-28]]
> - **Catatan 09-todolist Terkait:** [[08-Task-Setup-GDrive-dan-Backup]], [[03-Phase-03-Bab-3-Metodologi-Desain]]
> - **Folder Terkait:** `GDrive_Sprint_1_Deliverables/`, `google_workspace/`, `google_workspace/connect_workspace.py/`, `google_workspace/core/`, `google_workspace/token.json/`
> - **Berkas Terkait:** `google_workspace/connect_workspace.py`, `google_workspace/core/drive_client.py`, `google_workspace/token.json`
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Rencana Penataan dan Penambahan Berkas Folder Google Drive Bimbingan #01

## Goal Description
Folder Google Drive `01_Bimbingan_Bab1_dan_Replikasi_Baseline_DEAM` ([tautan folder](https://drive.google.com/drive/folders/1y6vTW57PnwzQEtvKYlYm7fSfjZzGAsRZ)) saat ini baru memuat 4 berkas:
1. `123140205_progres_latar_belakang.pdf` (PDF)
2. `123140205_slides_latar_belakang.pdf` (PDF)
3. `PENJELASAN DATASET` (Google Sheets)
4. `STUDI LITERATUR` (Google Sheets)

Tujuan rencana ini adalah menata ulang folder tersebut agar siap dibaca dosen pembimbing dengan mengganti posisi utama dua spreadsheet mentah menjadi dokumen naratif (Google Docs), melengkapi bukti replikasi baseline DEAM yang sudah ada di repositori lokal tetapi belum terunggah, serta menambahkan dokumen pengantar sesi bimbingan.

---

## User Review Required

> [!IMPORTANT]
> **Keputusan Penanganan Dua Spreadsheet Lama (`PENJELASAN DATASET` & `STUDI LITERATUR`):**
> Agar dosen pembimbing langsung melihat dokumen naratif tanpa kehilangan akses ke data mentah:
> - **Opsi A (Disarankan):** Pindahkan kedua Google Sheets ke subfolder `99_Lampiran_Data_Mentah/` di dalam folder bimbingan #01, lalu tautkan dari dalam Google Docs baru.
> - **Opsi B:** Biarkan kedua Google Sheets di folder yang sama, tetapi beri awalan nama `06_Lampiran_...` agar posisinya turun ke bagian bawah daftar berkas.

> [!WARNING]
> **Status Token Google Workspace CLI Lokal (`google_workspace/token.json`):**
> Saat pengecekan API Drive, token OAuth lokal mengembalikan galat `invalid_grant: Token has been expired or revoked`. Jika Anda ingin otomasi pembuatan Google Docs dan pengunggahan berkas dijalankan lewat skrip di `google_workspace/`, Anda perlu menjalankan `python google_workspace/connect_workspace.py` terlebih dahulu untuk login ulang via browser.

---

## Open Questions

1. **Format dokumen penjelasan & bukti eksperimen:** Apakah Anda ingin dokumen baru dibuat sebagai **Google Docs native** (bisa langsung dikomentari dosen per paragraf di Drive) atau **PDF/DOCX** hasil kompilasi lokal yang diunggah?
2. **Penempatan 2 Google Sheets lama:** Anda lebih memilih **Opsi A** (dipindah ke subfolder `99_Lampiran_Data_Mentah/`) atau **Opsi B** (tetap di root folder dengan prefix `06_Lampiran_`)?
3. **Skup bukti eksperimen DEAM:** Selain plot traversal (`Plot_Baseline_DEAM_Traversal_20261126.png`) dan ringkasan metrik (`Metrics_Comparison_DEAM_20261126.csv`), apakah hasil `Batch_Quadrant_DEAM_20261126.csv` juga perlu dirangkum ke dalam dokumen hasil baseline?

---

## Proposed Changes

### 1. Struktur & Urutan Berkas Baru di Folder Drive Bimbingan #01

Penamaan memakai prefix angka (`00_` sampai `05_`) agar urutan berkas di Google Drive mengikuti alur baca dosen pembimbing dari atas ke bawah:

```text
01_Bimbingan_Bab1_dan_Replikasi_Baseline_DEAM/
├── 00_Agenda_dan_Panduan_Bimbingan_01          [NEW - Google Docs]
├── 01_123140205_progres_latar_belakang.pdf     [EXISTING - Rename]
├── 02_123140205_slides_latar_belakang.pdf      [EXISTING - Rename]
├── 03_Penjelasan_Pemilihan_Dataset             [NEW - Google Docs, ganti fokus Sheet]
├── 04_Sintesis_Studi_Literatur_20_Paper        [NEW - Google Docs, ganti fokus Sheet]
├── 05_Bukti_Replikasi_Baseline_DEAM            [NEW - Google Docs / Ringkasan + Plot PNG]
├── Plot_Baseline_DEAM_Traversal_20261126.png   [NEW - Upload dari lokal]
└── 99_Lampiran_Data_Mentah/                    [NEW - Subfolder opsional]
    ├── PENJELASAN DATASET                      [EXISTING - Move]
    ├── STUDI LITERATUR                         [EXISTING - Move]
    ├── Metrics_Comparison_DEAM_20261126.csv    [NEW - Upload dari lokal]
    └── Batch_Quadrant_DEAM_20261126.csv        [NEW - Upload dari lokal]
```

---

### 2. Komponen Dokumen Naratif Baru (Pengganti Tampilan Spreadsheet)

#### [NEW] `03_Penjelasan_Pemilihan_Dataset` (Google Docs)
Mengubah isi 3 blok pada Google Sheets `PENJELASAN DATASET` menjadi dokumen naratif 2 sampai 3 halaman yang terstruktur:
- **Bagian 1: Keputusan Pemilihan Dataset (Ringkasan Eksekutif)**
  - Penetapan **DEAM** (2.058 lagu, 45 detik dan utuh, sampling 2 Hz) sebagai dataset primer, **PMEmo** (794 lagu utuh, sampling 2 Hz) sebagai dataset validasi eksternal lintas domain, dan **MERP** (54 lagu, sampling 10 Hz) untuk eksplorasi mikro sensitivitas *slope*.
  - Alasan kuantitatif mengapa MERP tidak dipakai sebagai dataset utama (54 lagu terlalu jarang untuk pencarian KNN 10 langkah melintasi empat kuadran emosi) dan alasan DEAM lebih unggul daripada PMEmo sebagai basis utama.
  - Kelayakan penggabungan DEAM + PMEmo menjadi 2.852 lagu karena kesamaan model Russell 2D dan frekuensi sampling 2 Hz (dengan catatan harmonisasi skala).
- **Bagian 2: Perbandingan Ringkas 3 Dataset**
  - Tabel ringkas (tanpa kolom melebar) yang memuat tahun, jumlah lagu, format audio, resolusi sampling, dan peran eksperimen.
- **Bagian 3: Peta Kompatibilitas terhadap Pipeline Gaur & Donnelly (2024)**
  - Penjelasan per tahap: Tahap 1 (Interpolasi Mood Arc & KNN), Tahap 2 (Ekstraksi Fitur Librosa & Cosine Similarity), dan Tahap Usulan (Ekstraksi Vektor Trajectory $V(t), A(t)$ dengan regresi linier untuk $\beta_V, \beta_A$, serta penyaringan *Alignment Score*).
- **Tautan Lampiran:** Tautan langsung ke Google Sheets `PENJELASAN DATASET` untuk inspeksi detail.

#### [NEW] `04_Sintesis_Studi_Literatur_20_Paper` (Google Docs)
Mengubah matriks 20 artikel (`P-01` sampai `P-20`) dari Google Sheets `STUDI LITERATUR` menjadi sintesis tematik yang mudah dikoreksi dosen:
- **Bagian 1: Peta Klaster Riset (20 Artikel)**
  Mengelompokkan `P-01` sampai `P-20` ke dalam 5 klaster utama:
  1. *Baseline Playlist Sequencing & Mood-Arc* (`P-01` Gaur & Donnelly 2024, `P-16` Cardoso 2011).
  2. *Teori Emosi & Dataset Dinamis* (`P-03` Russell 1980, `P-02` Aljanaki/DEAM 2017, `P-17` FMA 2017, `P-18` Yang 2007).
  3. *Audio Representation & Self-Supervised MER* (`P-07` MERT 2024, `P-12` Thomé 2022, `P-19` HuBERT MER 2025, `P-06` Eerola 2026).
  4. *Multimodal, Cross-Dataset & Dynamic Forecasting* (`P-04` Delbouys 2018, `P-08` Leakage-Audited Forecasting 2025, `P-09` Unified MER 2025, `P-10` Liu 2024, `P-11` Pyrovolakis 2022).
  5. *Sistem Rekomendasi Sekuensial, RL & Koherensi Playlist* (`P-05` Deezer Flow Moods 2022, `P-13` Daikoku 2022, `P-14` Tomasi RL 2023, `P-15` Playlist Coherence 2025, `P-20` Mood Steering 2024).
- **Bagian 2: Sintesis Kritis & Penajaman Research Gap**
  - Menjelaskan akar masalah pada baseline `P-01` (ketergantungan pada satu nilai rata-rata statis per lagu pada DMDD, bukan kelemahan algoritma KNN-nya semata).
  - Menegaskan *research gap*: belum ada studi yang menguji apakah pemanfaatan trajectory dinamis mood dalam lagu menghasilkan transisi playlist mood-arc yang lebih koheren dibandingkan pendekatan *static-point matching*.
- **Bagian 3: Tabel Perbandingan 6 Referensi Kunci**
  - Tabel ringkas berisi `P-01`, `P-02`, `P-05`, `P-06`, `P-08`, dan `P-15` (metode, dataset, metrik, dan posisi terhadap riset Anda), disertai tautan ke Google Sheets `STUDI LITERATUR` untuk matriks lengkap 20 paper.

---

### 3. Komponen Bukti Replikasi Baseline & Pengantar Bimbingan

#### [NEW] `00_Agenda_dan_Panduan_Bimbingan_01` (Google Docs)
Diadaptasi dari berkas lokal `GDrive_Sprint_1_Deliverables/00_PORTAL_DOSEN_PEMBIMBING/01_Bimbingan_Bab1_dan_Replikasi_Baseline_DEAM/Agenda_dan_Catatan_Bimbingan_01.txt`, dilengkapi daftar isi berkas di folder dan 3 poin diskusi utama untuk dosen (validasi 3 rumusan masalah Bab 1, opsi mitigasi sinyal 2 Hz, dan ekspektasi kedalaman Bab 2).

#### [NEW] `Plot_Baseline_DEAM_Traversal_20261126.png` & `05_Bukti_Replikasi_Baseline_DEAM` (Google Docs)
Mengunggah plot traversal terbaru dari `GDrive_Sprint_1_Deliverables/03_EKSPERIMEN_DAN_METRIK/01_Visualisasi_Plot/Plot_Baseline_DEAM_Traversal_20261126.png` dan merangkum tabel metrik dari `GDrive_Sprint_1_Deliverables/03_EKSPERIMEN_DAN_METRIK/02_Tabel_Metrik_Benchmark/Metrics_Comparison_DEAM_20261126.csv` (perbandingan metrik jarak Cosine, Euclidean, dan Manhattan pada Smoothness PCC, Evenness V-A Var, Evenness Audio Var, Mean V-A Step, dan Mean Audio Step) beserta interpretasi singkat 1 paragraf.

---

## Verification Plan

### Automated Verification
1. Jika re-autentikasi Google Workspace dilakukan (`python google_workspace/connect_workspace.py`), jalankan pemeriksaan struktur folder `1y6vTW57PnwzQEtvKYlYm7fSfjZzGAsRZ` via `google_workspace/core/drive_client.py` (`get_folder_tree`) untuk memastikan seluruh berkas baru terunggah, izin akses *Anyone with link can view* aktif, dan tidak ada berkas yang terhapus tidak sengaja.
2. Verifikasi seluruh tautan ke dua Google Sheets di dalam Google Docs dapat diakses.

### Manual Verification
1. Buka tautan folder Drive `01_Bimbingan_Bab1_dan_Replikasi_Baseline_DEAM` dalam mode incognito/tamu untuk memastikan tampilan urutan berkas (`00_` sampai `05_`) rapi dari sudut pandang dosen pembimbing.
2. Periksa keterbacaan tabel dan gambar plot di Google Docs pada desktop maupun ponsel.


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
