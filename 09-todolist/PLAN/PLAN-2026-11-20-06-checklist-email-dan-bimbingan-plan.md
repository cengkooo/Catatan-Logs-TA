---
title: "Checklist Lengkap Persiapan Email & Sesi Bimbingan Tugas Akhir"
type: plan
date: 2026-11-20
time_wib: "21:11"
status: implemented
category: gdrive-bimbingan
topic: "Finalisasi Sprint 1 & Standarisasi Google Drive"
conversation_id: f45672a8-8809-4dc9-83d6-725f53661ca1
source_artifact: "f45672a8-8809-4dc9-83d6-725f53661ca1/checklist_email_dan_bimbingan_plan.md"
daily_log: "[[2026-11-20]]"
prompt_history: "[[Prompt-2026-11-20]]"
paired_artifacts:
  - "[[BRIEF-2026-11-20-03-finalisasi-sprint1-dan-gdrive]]"
related_todolist:
  - "[[08-Task-Setup-GDrive-dan-Backup]]"
  - "[[01-Phase-01-Bab-1-Pendahuluan]]"
related_folders:
  - "Catatan-Memori/Catatan-Memori-Logs/"
  - "Catatan-Memori/Catatan-Memori-Logs/03-Bimbingan/"
  - "EXPERIMENT/"
  - "GDrive_Sprint_1_Deliverables/"
  - "referensi/"
related_files:
  - "Catatan-Memori/Catatan-Memori-Logs/03-Bimbingan/Notulensi-Bimbingan.md"
tags:
  - todolist
  - plan-artifact
  - gdrive-bimbingan
  - status/implemented
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-11-20, 21:11 WIB
> - **Topik Sesi:** Finalisasi Sprint 1 & Standarisasi Google Drive
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `f45672a8-8809-4dc9-83d6-725f53661ca1/checklist_email_dan_bimbingan_plan.md`
> - **Log Harian:** Daily Log: [[2026-11-20]] | Prompt History: [[Prompt-2026-11-20]]
> - **Pasangan Brief-Log:** [[BRIEF-2026-11-20-03-finalisasi-sprint1-dan-gdrive]]
> - **Catatan 09-todolist Terkait:** [[08-Task-Setup-GDrive-dan-Backup]], [[01-Phase-01-Bab-1-Pendahuluan]]
> - **Folder Terkait:** `Catatan-Memori/Catatan-Memori-Logs/`, `Catatan-Memori/Catatan-Memori-Logs/03-Bimbingan/`, `EXPERIMENT/`, `GDrive_Sprint_1_Deliverables/`, `referensi/`
> - **Berkas Terkait:** `Catatan-Memori/Catatan-Memori-Logs/03-Bimbingan/Notulensi-Bimbingan.md`
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# 📋 Checklist Lengkap Persiapan Email & Sesi Bimbingan Tugas Akhir

## Deskripsi Sasaran
Menyusun daftar inventarisasi berkas fisik, berkas digital, lingkungan komputasi demo *live*, berkas administrasi akademik program studi, serta strategi materi diskusi yang wajib disiapkan oleh **Andryano Kadarisman (NIM: 123140205)** untuk:
1. **Pengiriman Email Laporan Progres Sprint 1** malam ini ke Dosen Pembimbing (**Hafiz Budi Firmansyah, S.Kom., M.Sc.**).
2. **Pelaksanaan Sesi Bimbingan #01** (tatap muka di kampus atau tatap maya melalui Google Meet) untuk mendapatkan *feedback*, arahan Bab II–III, dan persetujuan pendaftaran Seminar Proposal sebelum batas akhir 24–25 November 2026.

```mermaid
flowchart TD
    subgraph EMAIL ["1. Kit Pengiriman Email (Malam Ini)"]
        E1["Draf Email Formal Akademik"]
        E2["Lampiran Langsung: Slide_Progres_Terbaru.pdf"]
        E3["Link Cloud: Google Drive Portal Dosen"]
    end

    subgraph BIMBINGAN ["2. Kit Sesi Bimbingan #01 (Tatap Muka / Online)"]
        subgraph ADM ["Administrasi Fisik (Cetak)"]
            A1["Kartu Kendali Bimbingan TA (Min 4x Paraf)"]
            A2["Printout Naskah Bab 1 UNESCO & Plot Traversal"]
        end
        subgraph DIG ["Digital di Laptop (Siap 5 Detik)"]
            D1["Slide Presentasi Typst M01"]
            D2["Naskah Proposal LaTeX/PDF"]
            D3["Visualisasi Plot Traversal 300 dpi & CSV Metrik"]
        end
        subgraph CODE ["Demo Live (Kesiapan Walkthrough)"]
            C1["Terminal uv + PyTorch CUDA RTX 3070 Ti"]
            C2["Script run_experiment.py & run_quadrant_experiments.py"]
        end
        subgraph NOTUL ["Pencatatan & Notulensi"]
            N1["Obsidian: 03-Bimbingan/Notulensi-Bimbingan.md"]
        end
    end

    EMAIL --> BIMBINGAN
```

---

## User Review Required
> [!IMPORTANT]
> **1. Kartu Kendali Bimbingan Fisik vs Digital:**
> Menurut pedoman resmi Program Studi Teknik Informatika ITERA, salah satu syarat mutlak pendaftaran Sempro adalah **Kartu Kendali Bimbingan yang telah diparaf/ditandatangani pembimbing minimal 4 kali**.
> Template kartu kendali sudah tersedia di repositori ini: `dokumen-template-if/KARTU KENDALI BIMBINGAN TUGAS AKHIR.docx`.
> - **Jika bimbingan luring (tatap muka di kampus):** Wajib mencetak 1 lembar Kartu Kendali fisik ini dan membawanya bersama pulpen saat bertemu Pak Hafiz untuk langsung diparaf pada baris Pertemuan ke-1.
> - **Jika bimbingan daring:** Siapkan berkas digital untuk disahkan via tanda tangan digital atau pencatatan di TASYS ITERA.
>
> **2. Kesiapan Laptop untuk Demo Kode (Code Walkthrough):**
> Dosen pembimbing ITERA mengalokasikan bobot penilaian khusus pada pemahaman kode. Jangan hanya membawa naskah kata-kata; pastikan environment Python di laptop dalam keadaan *warm* (venv aktif, dataset ter-mount) sehingga jika dosen bertanya *"Coba tunjukkan cara kerja algoritmanya di kode"*, program dapat dijalankan dalam < 10 detik.

---

## Open Questions
> [!NOTE]
> - Apakah rencana bimbingan pertama ini diusulkan untuk diadakan secara **luring (di ruangan dosen/kampus)** atau **daring (Google Meet/Zoom)**?  
> *(Draf email yang disiapkan bersifat fleksibel dan menawarkan kedua opsi tersebut tergantung keluangan waktu Pak Hafiz).*

---

## Daftar Inventarisasi Berkas & Kesiapan Bimbingan

### BAGIAN 1: Kit Pengiriman Email Progres (Malam Ini)

Berikut adalah daftar berkas yang dikirimkan dalam email:

| No | Komponen Berkas | Lokasi Berkas Lokal | Cara Penyampaian | Keterangan / Fungsi |
| :---: | :--- | :--- | :---: | :--- |
| **1** | **Slide Progres Mingguan #01** | `GDrive_Sprint_1_Deliverables/00_PORTAL_DOSEN_PEMBIMBING/Slide_Progres_Terbaru.pdf` | **Lampirkan Langsung (Attachment)** | Berukuran ringan (~150 KB), dosen dapat langsung membuka lewat HP/tablet tanpa login |
| **2** | **Tautan Google Drive Portal Dosen** | `https://drive.google.com/drive/folders/1whfbLHNvW9IOjwj5CHuFqsYg13P3FhNq` | **Tuliskan di Badan Email** | Akses bebas (*Anyone with link can view*) ke seluruh naskah proposal, plot, dan berkas panduan |
| **3** | **Draf Proposal Bab I (PDF)** | `GDrive_Sprint_1_Deliverables/00_PORTAL_DOSEN_PEMBIMBING/Draf_Proposal_Terbaru.pdf` | Tersedia di Tautan Drive | Berisi naskah berstandar UNESCO Bab 1 (Latar Belakang s/d Sistematika) |
| **4** | **Bukti Visual Traversal DEAM** | `GDrive_Sprint_1_Deliverables/00_PORTAL_DOSEN_PEMBIMBING/Plot_Traversal_DEAM_Terbaru.png` | Tersedia di Tautan Drive | Bukti empiris fenomena lompatan emosi kuadran pada baseline acuan |
| **5** | **Surat Pengantar Dosen (README)**| `GDrive_Sprint_1_Deliverables/00_PORTAL_DOSEN_PEMBIMBING/README_PANDUAN_PEMBIMBING.txt` | Tersedia di Tautan Drive | Ringkasan navigasi berkas dan kontak mahasiswa |

---

### BAGIAN 2: Kit Berkas Cetak & Administrasi Fisik (Khusus Bimbingan Luring)

Jika bimbingan diadakan secara tatap muka di kampus ITERA, siapkan berkas fisik berikut dalam satu map:

- [ ] **1. Kartu Kendali Bimbingan Tugas Akhir (Cetak 1 Lembar):**
  * File sumber: `dokumen-template-if/KARTU KENDALI BIMBINGAN TUGAS AKHIR.docx`.
  * Isi identitas diri: Nama: **Andryano Kadarisman**, NIM: **123140205**, Judul TA, Dosen Pembimbing: **Hafiz Budi Firmansyah, S.Kom., M.Sc.**
  * Tuliskan materi Bimbingan #1: *"Konsultasi Draf Bab 1 Pendahuluan, Validasi Gap Riset, dan Laporan Replikasi Baseline Gaur (DEAM)"*.
  * Minta paraf / tanda tangan dosen di kolom pertemuan 1.
- [ ] **2. Printout Draf Bab 1 Format UNESCO (Cetak 1 Salinan):**
  * Cetak halaman Bab 1 (sekitar 3–4 halaman) agar dosen mudah mencoret-coret revisi kalimat atau struktur paragraf dengan pena.
- [ ] **3. Printout Gambar Traversal DEAM (Cetak Berwarna 1 Lembar):**
  * Menampilkan grafik `baseline_deam_traversal_plot.png` secara jelas untuk mempermudah penjelasan diskontinuitas transisi antarlagu.

---

### BAGIAN 3: Kit Digital di Laptop Mahasiswa (Buka Tab Sebelum Sesi Dimulai)

Pastikan jendela-jendela berikut sudah terbuka rapi di layar laptop Anda sebelum sesi bimbingan dimulai:

1. **Tab PDF Naskah & Slide (Buka di PDF Reader / Browser):**
   * Tab 1: `Slide_Progres_M01_Baseline_DEAM_123140205.pdf` (Slide 1–4).
   * Tab 2: `Proposal_TA_123140205_Andryano_Sempro_v1.0.pdf` (Fokus di Bab 1).
   * Tab 3: Google Drive Folder `00_PORTAL_DOSEN_PEMBIMBING`.
2. **Jendela Obsidian (Pencatatan Notulensi Real-Time):**
   * Buka catatan: `Catatan-Memori/Catatan-Memori-Logs/03-Bimbingan/Notulensi-Bimbingan.md`.
   * Ketik langsung setiap poin revisi, nama dosen penguji potensial yang disarankan, atau referensi tambahan yang disebut pembimbing.
3. **Tab Spreadsheet Pendukung (Cadangan Jika Dosen Menanyakan Literatur):**
   * [Master Dashboard Sempro (Google Sheets)](https://docs.google.com/spreadsheets/d/1Iu5A5hGb0ZI4K9G48n8dv2W-SpkjMajS5go47I5D1cI).
   * [Spreadsheet Studi Literatur (20 Paper)](https://docs.google.com/spreadsheets/d/1rLIr500lLbXeltTCZLF58RETTJvEALd6SFic8OUHtUY).

---

### BAGIAN 4: Kesiapan Lingkungan Komputasi & Live Demo Kode

Jika dosen meminta melihat kode sumber atau menjalankan algoritma (*Code Walkthrough*):

1. **Terminal Standby di Direktori Baseline:**
   ```powershell
   cd "D:\Kuliah\Semester 7\Tugas Akhir\Proposal Tugas Akhir\EXPERIMENT\Code\baseline_gaur"
   ```
2. **Verifikasi Lingkungan CUDA & Test Unit:**
   * Pastikan test unit siap dijalankan:
     ```powershell
     python tests/test_baseline.py
     ```
     *(Ekspektasi: Ran 8 tests in ~1.0s, status OK).*
3. **Perintah Eksekusi Single Run Playlist (Siap Ditunjukkan):**
   ```powershell
   python experiments/run_experiment.py --playlist_length 12 --k_neighbors 7
   ```
   *(Menunjukkan pembentukan playlist 12 lagu dari Kuadran 3 ke Kuadran 1 dengan metrik Smoothness PCC 0.995).*

---

### BAGIAN 5: Agenda Diskusi & Pertanyaan Kunci untuk Dosen Pembimbing

Untuk memastikan bimbingan berlangsung terarah dan tidak pasif, ajukan 4 poin agenda terstruktur berikut:

1. **Validasi Gap Riset & Rumusan Masalah Bab 1:**
   * *"Pak Hafiz, pada Bab 1 saya merumuskan bahwa keterbatasan Gaur & Donnelly bukan pada algoritmanya, melainkan pada struktur dataset DMDD yang hanya menyediakan 1 nilai rata-rata per lagu. Apakah penegasan gap dan 3 rumusan masalah yang saya susun sudah cukup tajam untuk dewan penguji sempro nanti?"*
2. **Mitigasi Anotasi Frekuensi 2 Hz Dataset DEAM:**
   * *"Anotasi DEAM berdurasi 45 detik dengan sampling 2 Hz (90 titik waktu per lagu). Menurut pandangan Bapak, apakah kita sebaiknya menggunakan moving average window (misal 1 detik) untuk meredam fluktuasi anotator crowdsourced, atau langsung regresi linear trajektori awal ke akhir?"*
3. **Ekspektasi Kedalaman Pembahasan Bab 2 (Tinjauan Pustaka):**
   * *"Saya telah membedah 21 paper primer ke dalam matriks sintesis komparatif. Apakah Bapak menghendaki Bab 2 lebih fokus pada perbandingan metode rekomendasi sekuensial atau pemodelan afektif audio (MER)?"*
4. **Timeline & Izin Pendaftaran Sempro:**
   * *"Mengingat batas pengumpulan berkas Sempro adalah 24–25 November, apakah draf Bab 1 ini sudah memenuhi standar kelayakan bimbingan pertama Bapak, dan kapan kira-kira saya dapat menjadwalkan bimbingan kedua untuk validasi Bab 2–3 serta permohonan tanda tangan lembar persetujuan sempro?"*

---

## Verification Plan

### Automated Tests
1. **Verifikasi Kesiapan File Lampiran Email:**
   ```powershell
   Test-Path "GDrive_Sprint_1_Deliverables\00_PORTAL_DOSEN_PEMBIMBING\Slide_Progres_Terbaru.pdf"
   Test-Path "GDrive_Sprint_1_Deliverables\00_PORTAL_DOSEN_PEMBIMBING\Draf_Proposal_Terbaru.pdf"
   Test-Path "GDrive_Sprint_1_Deliverables\00_PORTAL_DOSEN_PEMBIMBING\Plot_Traversal_DEAM_Terbaru.png"
   ```
   *Expected:* Ketiga perintah menghasilkan `True`.
2. **Verifikasi Ketersediaan Template Administrasi:**
   ```powershell
   Test-Path "dokumen-template-if\KARTU KENDALI BIMBINGAN TUGAS AKHIR.docx"
   ```
   *Expected:* Menghasilkan `True`.

### Manual Verification
1. **Simulasi Pembukaan Link Portal Dosen:** Buka `https://drive.google.com/drive/folders/1whfbLHNvW9IOjwj5CHuFqsYg13P3FhNq` di jendela Private/Incognito; pastikan seluruh dokumen dapat diunduh tanpa kendala izin login.
2. **Uji Kelancaran Slide:** Buka `Slide_Progres_Terbaru.pdf` dalam mode Fullscreen (tekan `Ctrl + L`); pastikan transisi slide 1 sampai 4 jelas dan terbaca tajam.


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
