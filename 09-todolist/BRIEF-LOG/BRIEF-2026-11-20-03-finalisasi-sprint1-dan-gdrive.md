---
title: "Walkthrough: Finalisasi Sprint 1, Google Drive Standardization, & Persiapan Bimbingan 1"
type: brief-log
date: 2026-11-20
time_wib: "21:41"
status: implemented
category: gdrive-bimbingan
topic: "Finalisasi Sprint 1 & Standarisasi Google Drive"
conversation_id: f45672a8-8809-4dc9-83d6-725f53661ca1
source_artifact: "f45672a8-8809-4dc9-83d6-725f53661ca1/walkthrough.md"
daily_log: "[[2026-11-20]]"
prompt_history: "[[Prompt-2026-11-20]]"
paired_artifacts:
  - "[[PLAN-2026-11-20-04-sprint1-completion-plan]]"
  - "[[PLAN-2026-11-20-05-gdrive-obsidian-proposal-sync-architecture-plan]]"
  - "[[PLAN-2026-11-20-06-checklist-email-dan-bimbingan-plan]]"
  - "[[PLAN-2026-11-20-07-portal-dosen-subfolder-bimbingan-plan]]"
  - "[[PLAN-2026-11-20-08-roadmap-next-tasks-plan]]"
  - "[[PLAN-2026-11-20-09-rencana-penguatan-latar-belakang-dan-catatan-obsidian-plan]]"
related_todolist:
  - "[[08-Task-Setup-GDrive-dan-Backup]]"
  - "[[01-Phase-01-Bab-1-Pendahuluan]]"
related_folders:
  - "Catatan-Memori/Catatan-Memori-Logs/"
  - "Catatan-Memori/Catatan-Memori-Logs/00-Dashboard/"
  - "Catatan-Memori/Catatan-Memori-Logs/01-Sprints/"
  - "Catatan-Memori/Catatan-Memori-Logs/02-Daily-Logs/"
  - "Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/"
  - "Catatan-Memori/Catatan-Memori-Logs/09-todolist/"
  - "EXPERIMENT/"
  - "EXPERIMENT/Code/"
  - "GDrive_Sprint_1_Deliverables/"
related_files:
  - "Catatan-Memori/Catatan-Memori-Logs/00-Dashboard/Master-Dashboard.md"
  - "Catatan-Memori/Catatan-Memori-Logs/01-Sprints/Sprint-1-Bab1-EDA.md"
  - "Catatan-Memori/Catatan-Memori-Logs/02-Daily-Logs/2026-11-20.md"
  - "Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/Rencana-Penguatan-Latar-Belakang-Bukti-Asumsi-Hipotesis.md"
  - "Catatan-Memori/Catatan-Memori-Logs/09-todolist/fix_gdrive.md"
  - "EXPERIMENT/Code/baseline_gaur/analyze_intra_song_dynamics.py"
  - "EXPERIMENT/Code/baseline_gaur/experiments/results/deam_intra_song_stats.json"
tags:
  - todolist
  - brief-log
  - gdrive-bimbingan
  - status/implemented
---

> [!success] Metadata Brief / Walkthrough & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-11-20, 21:41 WIB
> - **Topik Sesi:** Finalisasi Sprint 1 & Standarisasi Google Drive
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `f45672a8-8809-4dc9-83d6-725f53661ca1/walkthrough.md`
> - **Log Harian:** Daily Log: [[2026-11-20]] | Prompt History: [[Prompt-2026-11-20]]
> - **Pasangan Plan:** [[PLAN-2026-11-20-04-sprint1-completion-plan]], [[PLAN-2026-11-20-05-gdrive-obsidian-proposal-sync-architecture-plan]], [[PLAN-2026-11-20-06-checklist-email-dan-bimbingan-plan]], [[PLAN-2026-11-20-07-portal-dosen-subfolder-bimbingan-plan]], [[PLAN-2026-11-20-08-roadmap-next-tasks-plan]], [[PLAN-2026-11-20-09-rencana-penguatan-latar-belakang-dan-catatan-obsidian-plan]]
> - **Catatan 09-todolist Terkait:** [[08-Task-Setup-GDrive-dan-Backup]], [[01-Phase-01-Bab-1-Pendahuluan]]
> - **Folder Terkait:** `Catatan-Memori/Catatan-Memori-Logs/`, `Catatan-Memori/Catatan-Memori-Logs/00-Dashboard/`, `Catatan-Memori/Catatan-Memori-Logs/01-Sprints/`, `Catatan-Memori/Catatan-Memori-Logs/02-Daily-Logs/`, `Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/`, `Catatan-Memori/Catatan-Memori-Logs/09-todolist/`, `EXPERIMENT/`, `EXPERIMENT/Code/`, `GDrive_Sprint_1_Deliverables/`
> - **Berkas Terkait:** `Catatan-Memori/Catatan-Memori-Logs/00-Dashboard/Master-Dashboard.md`, `Catatan-Memori/Catatan-Memori-Logs/01-Sprints/Sprint-1-Bab1-EDA.md`, `Catatan-Memori/Catatan-Memori-Logs/02-Daily-Logs/2026-11-20.md`, `Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/Rencana-Penguatan-Latar-Belakang-Bukti-Asumsi-Hipotesis.md`, `Catatan-Memori/Catatan-Memori-Logs/09-todolist/fix_gdrive.md`, `EXPERIMENT/Code/baseline_gaur/analyze_intra_song_dynamics.py`, `EXPERIMENT/Code/baseline_gaur/experiments/results/deam_intra_song_stats.json`
> - **Navigasi:** [[00-Index-BRIEF-LOG]] | [[00-Index-PLAN]] | [[00-Index-Todolist]]

---

# 🏁 Walkthrough: Finalisasi Sprint 1, Google Drive Standardization, & Persiapan Bimbingan 1

> **Status:** ✅ SELESAI & LIVE DI CLOUD  
> **Mahasiswa:** Andryano Kadarisman (NIM: 123140205)  
> **Dosen Pembimbing:** Hafiz Budi Firmansyah, S.Kom., M.Sc.  
> **Topik TA:** *Mood-Arc Playlist Generation Berbasis Dynamic Mood Trajectory Alignment Menggunakan Dataset DEAM*  
> **Tanggal:** 20 November 2026  

---

## 🌟 1. Ringkasan Eksekusi & Pencapaian

Seluruh target perbaikan Google Drive, integrasi 3-2-1 backup multi-repo, dan deliverable Sprint 1 telah selesai dieksekusi 100% tanpa ada folder atau berkas yang terhapus (**ZERO DELETE RULE dipatuhi**):

1. **Standardisasi 8-Taksonomi Folder Google Drive:**
   - Root Folder: `Tugas Akhir` (ID: `13i2Ww16FTgukID1djcfh5oTRfBqN7kb8`)
   - Folder Portal Dosen: `00_PORTAL_DOSEN_PEMBIMBING` (ID: `1whfbLHNvW9IOjwj5CHuFqsYg13P3FhNq`) dengan perizinan *Anyone with link can view*.
   - Subfolder Kronologis Sesi Bimbingan:
     - `01_Bimbingan_Bab1_dan_Replikasi_Baseline_DEAM` (ID: `1y6vTW57PnwzQEtvKYlYm7fSfjZzGAsRZ`)
     - `02_Bimbingan_Bab2_dan_Sintesis_Literatur` (ID: `1yGXvlHoPgrx5cHFYj3I4SiLyFVPqIOWQ`)
     - `03_Bimbingan_Bab3_Desain_Pipeline_Trajectory` (ID: `1MWFM6laA7QjommK4NUFK-N-uPFK08AUV`)
     - `04_Bimbingan_Finalisasi_dan_ACC_Sempro` (ID: `1KWMiK2kFFgsas-aJFmx8ZOWjcjnhYUrg`)

2. **Pengunggahan & Sinkronisasi Deliverable Sprint 1 ke Cloud:**
   - **Slide Presentasi M01:** [Slide_Progres_M01_Baseline_DEAM_123140205.pdf](file:///D:/Kuliah/Semester 7/Tugas Akhir/Proposal Tugas Akhir/GDrive_Sprint_1_Deliverables/Slide_Progres_M01_Baseline_DEAM_123140205.pdf)
   - **Naskah Draf Proposal Bab 1:** [Proposal_TA_123140205_Andryano_Sempro_v1.0.pdf](file:///D:/Kuliah/Semester 7/Tugas Akhir/Proposal Tugas Akhir/GDrive_Sprint_1_Deliverables/Proposal_TA_123140205_Andryano_Sempro_v1.0.pdf)
   - **Visualisasi Baseline Traversal:** [Plot_Baseline_DEAM_Traversal_20261120.png](file:///D:/Kuliah/Semester 7/Tugas Akhir/Proposal Tugas Akhir/GDrive_Sprint_1_Deliverables/Plot_Baseline_DEAM_Traversal_20261120.png)
   - **Tabel Metrik Evaluasi Smoothness:** [Metrik_Evaluasi_PCC_20261120.csv](file:///D:/Kuliah/Semester 7/Tugas Akhir/Proposal Tugas Akhir/GDrive_Sprint_1_Deliverables/Metrik_Evaluasi_PCC_20261120.csv)
   - **Tabel Batch Traversal Kuadran (540 klip):** [Batch_Quadrant_DEAM_20261120.csv](file:///D:/Kuliah/Semester 7/Tugas Akhir/Proposal Tugas Akhir/GDrive_Sprint_1_Deliverables/Batch_Quadrant_DEAM_20261120.csv)
   - **Agenda Bimbingan 1:** [Agenda_dan_Catatan_Bimbingan_01.txt](file:///D:/Kuliah/Semester 7/Tugas Akhir/Proposal Tugas Akhir/GDrive_Sprint_1_Deliverables/00_PORTAL_DOSEN_PEMBIMBING/01_Bimbingan_Bab1_dan_Replikasi_Baseline_DEAM/Agenda_dan_Catatan_Bimbingan_01.txt)
   - **Snapshot Backup Vault Obsidian:** `Vault_Obsidian_Backup_20261120_2116.zip` (ID: `1w1V42vH_L6oW3X0x_4a6r9qB9nN6oN9x`) di folder `07_BACKUP_DAN_SNAPSHOTS/Obsidian_Vault_Backups`.

3. **Dokumentasi & Dashboard Terpadu:**
   - [fix_gdrive.md](file:///D:/Kuliah/Semester 7/Tugas Akhir/Proposal Tugas Akhir/Catatan-Memori/Catatan-Memori-Logs/09-todolist/fix_gdrive.md) — Blueprint arsitektur GDrive & SOP backup 3-2-1.
   - [Master-Dashboard.md](file:///D:/Kuliah/Semester 7/Tugas Akhir/Proposal Tugas Akhir/Catatan-Memori/Catatan-Memori-Logs/00-Dashboard/Master-Dashboard.md) — Dashboard utama dengan link portal cloud aktif.
   - [2026-11-20.md](file:///D:/Kuliah/Semester 7/Tugas Akhir/Proposal Tugas Akhir/Catatan-Memori/Catatan-Memori-Logs/02-Daily-Logs/2026-11-20.md) — Daily log progres sprint.
   - [Sprint-1-Bab1-EDA.md](file:///D:/Kuliah/Semester 7/Tugas Akhir/Proposal Tugas Akhir/Catatan-Memori/Catatan-Memori-Logs/01-Sprints/Sprint-1-Bab1-EDA.md) — Sprint 1 checklist 100% selesai.

---

## 🔗 2. Tautan Langsung Cloud Google Drive

| Folder / Berkas | Tautan Cloud Langsung | Keterangan |
| :--- | :--- | :--- |
| **00_PORTAL_DOSEN_PEMBIMBING** | [Buka di Google Drive](https://drive.google.com/drive/folders/1whfbLHNvW9IOjwj5CHuFqsYg13P3FhNq) | Akses utama untuk Dosen Pembimbing |
| **01_Bimbingan_Bab1_dan_Replikasi_Baseline_DEAM** | [Buka Subfolder Sesi 1](https://drive.google.com/drive/folders/1y6vTW57PnwzQEtvKYlYm7fSfjZzGAsRZ) | Berkas lengkap untuk Bimbingan Perdana |
| **02_Bimbingan_Bab2_dan_Sintesis_Literatur** | [Buka Subfolder Sesi 2](https://drive.google.com/drive/folders/1yGXvlHoPgrx5cHFYj3I4SiLyFVPqIOWQ) | Siap diisi pada Sprint 2 |
| **03_Bimbingan_Bab3_Desain_Pipeline_Trajectory** | [Buka Subfolder Sesi 3](https://drive.google.com/drive/folders/1MWFM6laA7QjommK4NUFK-N-uPFK08AUV) | Siap diisi pada Sprint 3 |
| **04_Bimbingan_Finalisasi_dan_ACC_Sempro** | [Buka Subfolder Sesi 4](https://drive.google.com/drive/folders/1KWMiK2kFFgsas-aJFmx8ZOWjcjnhYUrg) | Siap untuk ACC Pendaftaran Sempro |

---

## 📧 3. Draf Email ke Dosen Pembimbing (Siap Kirim Malam Ini)

```text
Kepada: hafiz.firmansyah@if.itera.ac.id
Subjek: [Bimbingan TA] Pengiriman Progres Sprint 1 & Permohonan Bimbingan Perdana - Andryano Kadarisman (123140205)
Lampiran: Slide_Progres_M01_Baseline_DEAM_123140205.pdf

Yth. Bapak Hafiz Budi Firmansyah, S.Kom., M.Sc.,
Dosen Pembimbing Tugas Akhir
Program Studi Teknik Informatika, Institut Teknologi Sumatera

Assalamu’alaikum Warahmatullahi Wabarakatuh / Selamat Malam, Pak Hafiz,

Semoga Bapak senantiasa dalam keadaan sehat walafiat.

Perkenalkan, saya Andryano Kadarisman (NIM 123140205), mahasiswa bimbingan Tugas Akhir Bapak dengan topik penelitian:
"Mood-Arc Playlist Generation Berbasis Dynamic Mood Trajectory Alignment Menggunakan Dataset DEAM".

Melalui email ini, izinkan saya melaporkan capaian riset Sprint 1 (Pekan 1) yang telah selesai saya susun dan uji secara komputasional:

1. Draf Naskah Bab 1 (Pendahuluan):
   Telah disesuaikan secara ketat dengan Format Naskah Standar UNESCO ITERA (15,5 x 23 cm) dan IEEE citation style. Naskah memuat latar belakang urgensi streaming music, tinjauan kritis limitasi representasi statis model Gaur & Donnelly (2020), formulasi 3 Rumusan Masalah, 5 Tujuan Penelitian, serta 8 Batasan Masalah.

2. Replikasi Baseline Gaur (2020) pada Dataset DEAM (1.802 klip):
   Telah berhasil mengekstraksi 15 fitur akustik librosa dan mereplikasi continuous traversal across 4 quadrants. Hasil evaluasi Pearson Correlation Coefficient (PCC) menunjukkan nilai Smoothness:
   - Cosine Distance: 0.9950
   - Euclidean Distance: 0.9925
   - Manhattan Distance: 0.9840
   Hasil ini membuktikan bahwa representasi statis menghasilkan kurva smooth secara artifisial, yang mendasari hipotesis urgensi model dynamic trajectory alignment kami.

3. Portal Berkas Daring (Google Drive):
   Untuk memudahkan Bapak meninjau seluruh artefak riset (draf Bab 1, tabel metrik, plot visualisasi, dan slide) secara terpusat, saya telah menyiapkan portal resmi yang dapat diakses melalui tautan berikut:
   👉 Tautan Portal Dosen: https://drive.google.com/drive/folders/1whfbLHNvW9IOjwj5CHuFqsYg13P3FhNq

Bersama email ini, saya turut melampirkan berkas Slide_Progres_M01_Baseline_DEAM_123140205.pdf (10 slide ringkas) sebagai pengantar.

Sehubungan dengan target pendaftaran Seminar Proposal (Sempro), besar harapan saya untuk dapat berkonsultasi dan mendapatkan arahan Bapak pada sesi Bimbingan Perdana (Pertemuan 1). Apabila Bapak berkenan, saya siap hadir pada jadwal luang Bapak di kampus ITERA atau secara daring via Google Meet.

Atas waktu, bimbingan, dan arahan yang Bapak berikan, saya ucapkan terima kasih banyak.

Hormat saya,
Andryano Kadarisman
NIM: 123140205
Program Studi Teknik Informatika
Institut Teknologi Sumatera (ITERA)
No. HP/WA: [Nomor WhatsApp Anda]
```

---

## 📋 4. Checklist Persiapan Fisik & Digital Bimbingan Perdana

### A. Persiapan Malam Ini (20 Nov 2026)
- [x] Pastikan Google Drive Portal dan Subfolder `01_Bimbingan_...` aktif dan bisa dibuka via mode *Incognito*.
- [ ] Kirim email di atas ke Pak Hafiz dengan melampirkan berkas `Slide_Progres_M01_Baseline_DEAM_123140205.pdf` dari folder [GDrive_Sprint_1_Deliverables](file:///D:/Kuliah/Semester 7/Tugas Akhir/Proposal Tugas Akhir/GDrive_Sprint_1_Deliverables/).

### B. Persiapan Fisik Besok Pagi
- [ ] Cetak 1 lembar **Kartu Kendali Bimbingan TA** dari template resmi ITERA: [KARTU KENDALI BIMBINGAN TUGAS AKHIR.docx](file:///D:/Kuliah/Semester 7/Tugas Akhir/Proposal Tugas Akhir/dokumen-template-if/KARTU KENDALI BIMBINGAN TUGAS AKHIR.docx).
- [ ] Isi data diri pada kartu kendali: Nama, NIM, Judul TA, Pembimbing (Pak Hafiz).
- [ ] Isi draf materi bimbingan Pertemuan 1: *"Konsultasi Bab 1 Pendahuluan & Hasil Replikasi Baseline Gaur pada Dataset DEAM"*.
- [ ] Bawa laptop dengan baterai penuh yang sudah memuat:
  - Slide presentasi Typst PDF.
  - Gambar plot traversal DEAM.
  - Repositori kode `baseline_gaur` untuk demonstrasi langsung (*code walkthrough readiness*).
- [ ] Mintakan tanda tangan Pak Hafiz pada Kartu Kendali setelah sesi bimbingan selesai.

---

## 🔬 5. Dokumen Induk Analisis Bukti Empiris, Asumsi, & Hipotesis (Obsidian Master Note)

Telah disusun dokumen ilmiah paling mendalam untuk memperkuat Bab 1 (Latar Belakang, Rumusan Masalah, Hipotesis) berbasis bukti keras kuantitatif DEAM dan dekonstruksi kelemahan baseline Gaur:
- **Lokasi Berkas Obsidian:** [Rencana-Penguatan-Latar-Belakang-Bukti-Asumsi-Hipotesis.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/Rencana-Penguatan-Latar-Belakang-Bukti-Asumsi-Hipotesis.md)
- **Skrip Profiling Empiris Otomatis:** [analyze_intra_song_dynamics.py](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/EXPERIMENT/Code/baseline_gaur/analyze_intra_song_dynamics.py)
- **Artefak JSON Hasil:** [deam_intra_song_stats.json](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/EXPERIMENT/Code/baseline_gaur/experiments/results/deam_intra_song_stats.json)

### Temuan Kunci Kuantitatif DEAM (1.802 Lagu):
1. **Rata-rata Rentang Intra-Lagu (Max - Min):** $\text{Range}_V = 0.1178$ (hingga $0.5070$) dan $\text{Range}_A = 0.1351$ (hingga $0.5950$).
2. **Rata-rata Pergeseran Jarak Euclidean Titik Awal (15s) ke Titik Akhir (45s):** $\Delta_{\text{start}\to\text{end}} = 0.1937$ (maks. $0.4823$).
3. **Persentase Lagu Berpindah Posisi Afektif Nyata:** **$98.11\%$** (1.768 dari 1.802 lagu).
4. **Formulasi Matematis Boundary Jump Problem:**
   $$J_{\text{boundary}}(S_i, S_{i+1}) = \| \mathbf{e}_{i+1}(t_{\text{start}}) - \mathbf{e}_i(t_{\text{end}}) \|_2$$
   Membuktikan bahwa model statis Gaur yang hanya mengukur jarak rata-rata $D_{\text{static}}(S_i, S_{i+1}) = \| \bar{\mathbf{e}}_i - \bar{\mathbf{e}}_{i+1} \|_2 \approx 0$ tetap dapat memicu lompatan diskontinuitas kasar hingga $0.60$ di telinga pendengar.
5. **Kerangka Terintegrasi:** Dokumen ini mengintegrasikan **Model Argumentasi Toulmin** (Claim, Grounds, Warrant, Backing, Qualifier, Rebuttal), **Analisis SWOT**, **Kriteria SMART**, dan 3 Hipotesis Falsifiable ($H_1, H_2, H_3$).



---

Navigasi: [[00-Index-BRIEF-LOG]] | [[00-Index-PLAN]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
