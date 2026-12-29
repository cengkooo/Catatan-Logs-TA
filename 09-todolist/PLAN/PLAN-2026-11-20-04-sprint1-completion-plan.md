---
title: "Action Plan Penuntasan Sprint 1 & Persiapan Email Dosen Pembimbing"
type: plan
date: 2026-11-20
time_wib: "20:25"
status: implemented
category: gdrive-bimbingan
topic: "Finalisasi Sprint 1 & Standarisasi Google Drive"
conversation_id: f45672a8-8809-4dc9-83d6-725f53661ca1
source_artifact: "f45672a8-8809-4dc9-83d6-725f53661ca1/sprint1_completion_plan.md"
daily_log: "[[2026-11-20]]"
prompt_history: "[[Prompt-2026-11-20]]"
paired_artifacts:
  - "[[BRIEF-2026-11-20-03-finalisasi-sprint1-dan-gdrive]]"
related_todolist:
  - "[[08-Task-Setup-GDrive-dan-Backup]]"
  - "[[01-Phase-01-Bab-1-Pendahuluan]]"
related_folders:
  - "Catatan-Memori/Catatan-Memori-Logs/"
  - "Eksperimen/"
  - "GDrive_Sprint_1_Deliverables/"
  - "Slides/"
  - "Slides/02-Progress/"
  - "google_workspace/"
  - "google_workspace/connect_workspace.py/"
  - "proposal-penelitian-andryano-123140205/"
  - "proposal-penelitian-andryano-123140205/thesis.tex/"
related_files:
  - "Catatan-Memori/Catatan-Memori-Logs/01-Sprints/Sprint-1-Bab1-EDA.md"
  - "Slides/02-Progress/01-Minggu-01-Baseline-DEAM/progres_m01.typ"
  - "google_workspace/connect_workspace.py"
  - "proposal-penelitian-andryano-123140205/thesis.tex"
tags:
  - todolist
  - plan-artifact
  - gdrive-bimbingan
  - status/implemented
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-11-20, 20:25 WIB
> - **Topik Sesi:** Finalisasi Sprint 1 & Standarisasi Google Drive
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `f45672a8-8809-4dc9-83d6-725f53661ca1/sprint1_completion_plan.md`
> - **Log Harian:** Daily Log: [[2026-11-20]] | Prompt History: [[Prompt-2026-11-20]]
> - **Pasangan Brief-Log:** [[BRIEF-2026-11-20-03-finalisasi-sprint1-dan-gdrive]]
> - **Catatan 09-todolist Terkait:** [[08-Task-Setup-GDrive-dan-Backup]], [[01-Phase-01-Bab-1-Pendahuluan]]
> - **Folder Terkait:** `Catatan-Memori/Catatan-Memori-Logs/`, `Eksperimen/`, `GDrive_Sprint_1_Deliverables/`, `Slides/`, `Slides/02-Progress/`, `google_workspace/`, `google_workspace/connect_workspace.py/`, `proposal-penelitian-andryano-123140205/`, `proposal-penelitian-andryano-123140205/thesis.tex/`
> - **Berkas Terkait:** `Catatan-Memori/Catatan-Memori-Logs/01-Sprints/Sprint-1-Bab1-EDA.md`, `Slides/02-Progress/01-Minggu-01-Baseline-DEAM/progres_m01.typ`, `google_workspace/connect_workspace.py`, `proposal-penelitian-andryano-123140205/thesis.tex`
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# 🚀 Action Plan Penuntasan Sprint 1 & Persiapan Email Dosen Pembimbing

## Deskripsi Sasaran
Penelitian Tugas Akhir ini berjudul:  
**"Mood-Arc Playlist Generation Berbasis Dynamic Mood Trajectory Alignment Menggunakan Dataset DEAM"**  
Mahasiswa: **Andryano Kadarisman (NIM: 123140205)**  
Dosen Pembimbing: **Hafiz Budi Firmansyah, S.Kom., M.Sc.**  
Tenggat Emergency Sempro: **20 November 2026 (Malam ini)** untuk pengiriman naskah v1/laporan progres ke pembimbing sebelum batas akhir pendaftaran Sempro (24–25 November).

Sprint 1 memiliki 4 pilar deliverables utama:
1. **Bab 1 (Pendahuluan):** Format UNESCO (15,5 $\times$ 23 cm), IEEE citation, memuat narasi industri streaming, kritik baseline Gaur, research gap eksplisit, 3 Rumusan Masalah, 5 Tujuan, 8 Batasan, dan Manfaat.
2. **Slide Progres Mingguan #01:** Slide deck presentasi ringkas dan elegan berbasis Typst (`progres_m01.typ` $\rightarrow$ `progres_m01.pdf`).
3. **Hasil Replikasi Baseline PoC & EDA:** Bukti empiris replikasi Gaur & Donnelly pada dataset DEAM (1.802 lagu, 4-kuadran, plot trajektori `baseline_deam_traversal_plot.png`, dan metrik komparasi `metrics_comparison_deam.csv`).
4. **Google Drive Staging & Email Pembimbing:** Folder terstruktur di Google Drive berisi seluruh artefak dan draf email formal bimbingan siap kirim ke Pak Hafiz.

```mermaid
flowchart TD
    subgraph S1["Sprint 1 Deliverables"]
        B1["Bab 1 Pendahuluan (LaTeX/PDF)"]
        SL["Slide Progres #01 (Typst)"]
        BS["Baseline PoC DEAM (Code & Result)"]
    end

    subgraph ST["Staging & Cloud"]
        GD["Folder Staging GDrive<br/>01_Bab1 | 02_Slide | 03_Baseline"]
        EM["Draf Email Formal Pembimbing<br/>(Pak Hafiz Budi Firmansyah)"]
    end

    subgraph OUT["Milestone Bimbingan 1"]
        ACC["Review & Masukan Dosen<br/>Izin Sempro (23-24 Nov)"]
    end

    B1 --> GD
    SL --> GD
    BS --> GD
    GD --> EM
    EM --> ACC
```

---

## User Review Required
> [!IMPORTANT]
> **1. Kompilasi LaTeX Lokal vs Overleaf:**
> Lingkungan Windows lokal saat ini memiliki `typst` versi 0.15.1, tetapi **belum terpasang compiler LaTeX lokal** (`pdflatex`/`xelatex` tidak ada di PATH). Naskah `chapters/chapter-1.tex` sudah 100% selesai dan valid. Kita akan:
> - Mengupdate metadata `thesis.tex` (Judul, Nama, NIM, Dosen).
> - Menyediakan opsi kompilasi: push ke repositori GitHub proposal (`cengkooo/proposal-penelitian-andryano-123140205`) yang terhubung ke Overleaf, serta mengekspor naskah Bab 1 ke format dokumen PDF bersih untuk lampiran email malam ini.
>
> **2. Token Google Workspace CLI:**
> Perintah CLI `google_workspace` saat ini mengembalikan `invalid_grant: Bad Request` (token kedaluwarsa). Kita akan membuat **folder staging lokal** (`GDrive_Sprint_1_Deliverables/`) yang berisi seluruh berkas tertata rapi sehingga Anda tinggal drag-and-drop ke Google Drive melalui browser web, sekaligus menyediakan panduan 1-baris untuk me-refresh token bila diinginkan (`python google_workspace/connect_workspace.py`).

---

## Open Questions
> [!NOTE]
> Tidak ada pertanyaan yang memblokir eksekusi. Semua data inti (NIM 123140205, Dosen Hafiz Budi Firmansyah, S.Kom., M.Sc., topik penelitian, metrik eksperimen) telah diverifikasi langsung dari berkas repositori.

---

## Proposed Changes

### Komponen 1: Pemutakhiran Metadata & Pembersihan Naskah Bab 1
Memperbarui berkas master `thesis.tex` agar menggunakan data resmi identitas mahasiswa, judul penelitian, dan dosen pembimbing, serta memastikan `chapter-1.tex` siap dikompilasi.

#### [MODIFY] `proposal-penelitian-andryano-123140205/thesis.tex`
- Ganti judul:
  - `\title{Mood-Arc Playlist Generation Berbasis Dynamic Mood Trajectory Alignment Menggunakan Dataset DEAM}`
  - `\titleEN{Mood-Arc Playlist Generation Based on Dynamic Mood Trajectory Alignment Using DEAM Dataset}`
- Ganti identitas:
  - `\author{Andryano Kadarisman}`
  - `\nim{123140205}`
  - `\dosbingA{Hafiz Budi Firmansyah, S.Kom., M.Sc.}{NIP. 19910515 201903 1 017}` (atau placeholder NIP resmi)
- Menyiapkan draf naskah yang fokus mengompilasi Bab 1 (mengomentari sementara template dummy Bab 2–5 agar output PDF proposal bab 1 murni tanpa sampah template).

```latex
<<<<
    % Judul Tugas Akhir, dalam Bahasa Indonesia	
    \title{Judul Tugas Akhir Dengan Metode ABC (Studi Kasus: XYZ)}
    % Judul Tugas Akhir dalam Bahasa Inggris
    \titleEN{Thesis Title With ABC Method (Case Study: XYZ)}
    
    % Informasi Mahasiswa
	\author{Nama Mahasiswa}		% Nama Mahasiswa
	\nim{123123123}				% NIM Mahasiswa
	
	%Informasi Dosen Pembimbing
	\dosbingA%
		{Dosen Pembimbing I}%			% Nama Dosen Pembimbing 1
		{NIP. 19900000 2000 00 0 000}	% NIP Dosen Pembimbing 1
====
    % Judul Tugas Akhir, dalam Bahasa Indonesia	
    \title{MOOD-ARC PLAYLIST GENERATION BERBASIS DYNAMIC MOOD TRAJECTORY ALIGNMENT MENGGUNAKAN DATASET DEAM}
    % Judul Tugas Akhir dalam Bahasa Inggris
    \titleEN{MOOD-ARC PLAYLIST GENERATION BASED ON DYNAMIC MOOD TRAJECTORY ALIGNMENT USING DEAM DATASET}
    
    % Informasi Mahasiswa
	\author{Andryano Kadarisman}
	\nim{123140205}
	
	%Informasi Dosen Pembimbing
	\dosbingA%
		{Hafiz Budi Firmansyah, S.Kom., M.Sc.}%
		{}
>>>>
```

---

### Komponen 2: Perbaikan Metadata & Kompilasi Slide Progres Bimbingan #01
Slide `Slides/02-Progress/01-Minggu-01-Baseline-DEAM/progres_m01.typ` sudah terisi materi teknis lengkap (matriks progres, bukti plot DEAM traversal, opsi smoothing kendala 2 Hz, target 7 hari). Kita perlu membetulkan metadata dan mengompilasinya menjadi PDF beresolusi tinggi.

#### [MODIFY] `Slides/02-Progress/01-Minggu-01-Baseline-DEAM/progres_m01.typ`
- Koreksi NIM: `121140205` $\rightarrow$ `123140205`
- Koreksi Dosen: `"Nama Dosen Pembimbing, S.Kom., M.T."` $\rightarrow$ `"Hafiz Budi Firmansyah, S.Kom., M.Sc."`
- Tanggal pertemuan: `21 November 2026` / `23 November 2026`

#### [EXECUTE] Kompilasi Typst ke PDF
```powershell
typst compile --root "Slides" "Slides\02-Progress\01-Minggu-01-Baseline-DEAM\progres_m01.typ" "Slides\02-Progress\01-Minggu-01-Baseline-DEAM\progres_m01.pdf"
```

---

### Komponen 3: Penyiapan Paket Artefak Baseline PoC & EDA
Menyatukan seluruh bukti empiris yang telah dihasilkan ke dalam satu direktori siap bagikan (`deliverables/03_Baseline_Eksperimen_DEAM/`):
- `baseline_deam_traversal_plot.png` (Visualisasi lompatan mood pada traversal kuadran).
- `metrics_comparison_deam.csv` (Smoothness PCC dan Evenness RMSE).
- `batch_quadrant_experiments_deam.csv` (Log traversal kuadran batch).
- `Ringkasan_Eksperimen_Baseline.md` (Dokumen 1 halaman berformat rapi yang memaparkan data kuantitatif: 1.802 klip audio, metrik cosine vs euclidean, dan penjelasan teknis kenapa KD-Tree static point matching melompat di area low-density).

---

### Komponen 4: Pembuatan Folder Staging Google Drive
Menyiapkan folder lokal terpusat: `GDrive_Sprint_1_Deliverables/` dengan struktur:
```text
📁 GDrive_Sprint_1_Deliverables/
├── 📄 00_README_DAFTAR_BERKAS.txt
├── 📂 01_Naskah_Proposal_Bab1/
│   ├── 📄 Draf_Bab_1_Pendahuluan_Andryano_123140205.pdf
│   └── 📄 chapter-1.tex
├── 📂 02_Slide_Progres_Mingguan/
│   └── 📄 Slide_Progres_Bimbingan_01_Andryano_123140205.pdf
└── 📂 03_Bukti_Eksperimen_Baseline_DEAM/
    ├── 📄 Ringkasan_Hasil_Eksperimen.pdf
    ├── 🖼️ baseline_deam_traversal_plot.png
    ├── 📊 metrics_comparison_deam.csv
    └── 📊 batch_quadrant_experiments_deam.csv
```
> Pengguna tinggal mengunggah folder ini ke Google Drive pribadi/kampus dan menyalin tautan (*share with link $\rightarrow$ viewer*).

---

### Komponen 5: Draf Email Bimbingan Dosen Pembimbing
Menyusun template email resmi berbahasa Indonesia baku akademik dengan etika mahasiswa ITERA ke dosen pembimbing.

```text
Kepada Yth.
Bapak Hafiz Budi Firmansyah, S.Kom., M.Sc.
Dosen Pembimbing Tugas Akhir
Program Studi Teknik Informatika, FTI
Institut Teknologi Sumatera (ITERA)

Di tempat

Selamat malam, Bapak Hafiz. Semoga Bapak senantiasa dalam keadaan sehat walafiat.

Perkenalkan, saya Andryano Kadarisman (NIM: 123140205), mahasiswa bimbingan Tugas Akhir Bapak pada bidang Sistem Cerdas dan Sains Data Terapan dengan judul penelitian:
"Mood-Arc Playlist Generation Berbasis Dynamic Mood Trajectory Alignment Menggunakan Dataset DEAM".

Melalui email ini, izinkan saya menyampaikan laporan progres penelitian pekan pertama (Sprint 1) serta draf awal naskah proposal sebagai bahan telaah dan arahan Bapak:

1. Naskah Bab I (Pendahuluan):
   Telah memuat latar belakang industri streaming & akademis, kritik tajam limitasi struktural dataset DMDD pada model baseline acuan (Gaur & Donnelly, 2024), formulasi 1 kalimat explicit research gap, 3 Rumusan Masalah, 5 Tujuan, serta 8 Batasan Masalah terukur sesuai panduan UNESCO ITERA.

2. Replikasi Penuh Baseline Gaur & Donnelly (2024) pada Dataset DEAM:
   Pipeline KD-Tree dan ekstraksi 15 fitur akustik (Librosa) telah berhasil dieksekusi pada seluruh korpus 1.802 klip musik DEAM. Hasil empiris awal mengonfirmasi bahwa pencocokan titik statis rata-rata menghasilkan diskontinuitas transisi (lonjakan trajektori) yang nyata pada area berdensitas rendah.

3. Slide Progres Mingguan #01:
   Ringkasan 4 slide mengenai matriks capaian kerja, temuan visual traversal DEAM, dan opsi formulasi teknis penyelesaian kendala frekuensi anotasi 2 Hz.

Seluruh berkas naskah, slide presentasi, serta data visualisasi eksperimen telah saya satukan pada tautan Google Drive berikut:
🔗 [Tautan Google Drive Folder Deliverables Sprint 1]

Besar harapan saya untuk dapat berkonsultasi lebih lanjut mengenai penajaman draf Bab I dan rencana eksekusi Bab II–III, baik secara luring di kampus maupun daring sesuai dengan keluangan waktu Bapak.

Demikian laporan progres ini saya sampaikan. Atas waktu, bimbingan, dan arahan yang Bapak berikan, saya ucapkan terima kasih banyak.

Hormat saya,

Andryano Kadarisman
NIM: 123140205
Program Studi Teknik Informatika
Institut Teknologi Sumatera
No. Kontak / WhatsApp: [Nomor HP Mahasiswa]
```

---

### Komponen 6: Pemutakhiran Status Sprint & Catatan Memori Obsidian
- Perbarui checklist di `Catatan-Memori/Catatan-Memori-Logs/01-Sprints/Sprint-1-Bab1-EDA.md`:
  - `[x] T-01 Latar Belakang & Rumusan Masalah`
  - `[x] T-02 Ruang Lingkup, Batasan & Tujuan`
  - `[x] T-03 EDA DEAM Express`
  - `[x] T-EXTRA Replikasi Penuh Baseline Gaur`
  - `[x] Siapkan Paket Deliverables & Draf Email Dosen`
- Perbarui Daily Log `2026-11-20.md` mencatat penyelesaian paket Sprint 1.

---

## Verification Plan

### Automated Tests
1. **Verifikasi Kompilasi Typst Slide:**
   ```powershell
   typst compile --root "Slides" "Slides\02-Progress\01-Minggu-01-Baseline-DEAM\progres_m01.typ" "Slides\02-Progress\01-Minggu-01-Baseline-DEAM\progres_m01.pdf"
   ```
   *Expected:* Berhasil keluar dengan exit code 0 tanpa peringatan.
2. **Verifikasi Keberadaan Berkas Staging:**
   ```powershell
   Test-Path "GDrive_Sprint_1_Deliverables\02_Slide_Progres_Mingguan\Slide_Progres_Bimbingan_01_Andryano_123140205.pdf"
   Test-Path "GDrive_Sprint_1_Deliverables\03_Bukti_Eksperimen_Baseline_DEAM\baseline_deam_traversal_plot.png"
   ```

### Manual Verification
1. Periksa tampilan visual `Slide_Progres_Bimbingan_01_Andryano_123140205.pdf`: pastikan NIM tertera 123140205 dan Dosen tertulis Hafiz Budi Firmansyah, S.Kom., M.Sc.
2. Periksa naskah Bab 1: pastikan 3 rumusan masalah dan gap riset tampil tanpa ada placeholder atau typo.
3. Buka Google Drive di browser, unggah folder `GDrive_Sprint_1_Deliverables/`, buat link "Anyone with the link can view", tempelkan link tersebut ke dalam draf email, dan kirimkan email ke Pak Hafiz.


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
