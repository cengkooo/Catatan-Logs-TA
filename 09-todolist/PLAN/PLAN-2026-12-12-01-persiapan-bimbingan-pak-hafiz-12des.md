---
title: "Rencana Persiapan Bimbingan Pak Hafiz (12 Desember 2026, 15.00 WIB)"
type: plan
date: 2026-12-12
time_wib: "12:22"
status: implemented
category: gdrive-bimbingan
topic: "Persiapan Bimbingan Pak Hafiz 12 Des"
conversation_id: 57687c83-2588-46de-a177-afa5f228932e
source_artifact: "57687c83-2588-46de-a177-afa5f228932e/implementation_plan.md"
daily_log: "[[2026-12-12]]"
prompt_history: "[[Prompt-2026-12-12]]"
paired_artifacts:
  - "[[BRIEF-2026-12-12-02-persiapan-bimbingan-pak-hafiz-12des]]"
related_todolist:
  - "[[16-Task-Checklist-Dokumen-Bimbingan-Pak-Hafiz]]"
related_folders:
  - "Catatan-Memori/Catatan-Memori-Logs/"
  - "Catatan-Memori/Catatan-Memori-Logs/03-Bimbingan/"
  - "EXPERIMENT/"
  - "EXPERIMENT/Code/"
  - "GDrive_Sprint_1_Deliverables/"
  - "Slides/"
  - "Slides/02-Progress/"
  - "administrasi-ta/"
  - "administrasi-ta/out/"
  - "google_workspace/"
  - "google_workspace/google_sheets/"
  - "proposal-penelitian-andryano-123140205/"
related_files:
  - "Catatan-Memori/Catatan-Memori-Logs/03-Bimbingan/07-Lembar-Bawaan-Bimbingan-2026-12-12.md"
  - "EXPERIMENT/Code/proposed_trajectory/experiments/smoke_test.py"
  - "Slides/02-Progress/01-Minggu-01-Baseline-DEAM/progres_m01.pdf"
  - "administrasi-ta/out/kartu_kendali_bimbingan.pdf"
  - "google_workspace/google_sheets/sync_semester8_roadmap_sheet.py"
  - "proposal-penelitian-andryano-123140205/chapters/chapter-1.tex"
  - "proposal-penelitian-andryano-123140205/thesis.pdf"
tags:
  - todolist
  - plan-artifact
  - gdrive-bimbingan
  - status/implemented
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-12-12, 12:22 WIB
> - **Topik Sesi:** Persiapan Bimbingan Pak Hafiz 12 Des
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `57687c83-2588-46de-a177-afa5f228932e/implementation_plan.md`
> - **Log Harian:** Daily Log: [[2026-12-12]] | Prompt History: [[Prompt-2026-12-12]]
> - **Pasangan Brief-Log:** [[BRIEF-2026-12-12-02-persiapan-bimbingan-pak-hafiz-12des]]
> - **Catatan 09-todolist Terkait:** [[16-Task-Checklist-Dokumen-Bimbingan-Pak-Hafiz]]
> - **Folder Terkait:** `Catatan-Memori/Catatan-Memori-Logs/`, `Catatan-Memori/Catatan-Memori-Logs/03-Bimbingan/`, `EXPERIMENT/`, `EXPERIMENT/Code/`, `GDrive_Sprint_1_Deliverables/`, `Slides/`, `Slides/02-Progress/`, `administrasi-ta/`, `administrasi-ta/out/`, `google_workspace/`, `google_workspace/google_sheets/`, `proposal-penelitian-andryano-123140205/`
> - **Berkas Terkait:** `Catatan-Memori/Catatan-Memori-Logs/03-Bimbingan/07-Lembar-Bawaan-Bimbingan-2026-12-12.md`, `EXPERIMENT/Code/proposed_trajectory/experiments/smoke_test.py`, `Slides/02-Progress/01-Minggu-01-Baseline-DEAM/progres_m01.pdf`, `administrasi-ta/out/kartu_kendali_bimbingan.pdf`, `google_workspace/google_sheets/sync_semester8_roadmap_sheet.py`, `proposal-penelitian-andryano-123140205/chapters/chapter-1.tex`, `proposal-penelitian-andryano-123140205/thesis.pdf`
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Rencana Persiapan Bimbingan Pak Hafiz (12 Desember 2026, 15.00 WIB)

## Ringkasan Tujuan & Keputusan Terkunci

Menyiapkan paket dokumen digital siap bawa untuk pertemuan **tatap muka luring pukul 15.00 WIB** (menggunakan PDF LaTeX di perangkat, tanpa cetak kertas), menyelaraskan **Google Sheets jadwal Sempro sampai Semhas Semester 8**, memperbarui **Portal Dosen Pembimbing**, dan memverifikasi kesiapan demo PoC sebelum berangkat.

Keputusan dari konfirmasi Anda:
1. **Format bawaan:** Luring tanpa cetak fisik; membawa PDF hasil kompilasi LaTeX (`thesis.pdf`, `kartu_kendali_bimbingan.pdf`, dan ringkasan konsultasi).
2. **Google Sheets (`Master Dashboard Sempro`, ID `1Iu5A5hGb0ZI4K9G48n8dv2W-SpkjMajS5go47I5D1cI`):** Menambah tab baru **`Roadmap Sem8 (Des 2026-Jun 2027)`** sekaligus memperbarui tab **`Jadwal Mingguan (Google Calendar)`** agar mencerminkan jadwal fokus penuh TA (tanpa mata kuliah wajib/asdos).

---

## Penjelasan Poin 4 (Audit Cepat Bab I & Verifikasi Demo PoC `smoke_test.py`)

Bagian ini disiapkan sebagai pengecekan akhir sebelum Anda duduk di depan Pak Hafiz agar tidak ada kejutan teknis saat beliau bertanya soal draf maupun progres kode:

1. **Audit Cepat Bab I ([chapter-1.tex](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/chapters/chapter-1.tex)):**
   * Memastikan narasi Bab I di dalam [thesis.pdf](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/thesis.pdf) bebas sitasi rusak `[?]`, typo, maupun angka yang bertentangan dengan hasil DEAM (1.802 klip, 98,11% trek bergeser internal, $\Delta = 0,1937$, dan rentang dinamis $0,5950$), serta memastikan 3 Rumusan Masalah, 3 Tujuan, dan 7 Batasan siap langsung dibaca Pak Hafiz.
2. **Verifikasi Demo PoC ([smoke_test.py](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/EXPERIMENT/Code/proposed_trajectory/experiments/smoke_test.py)):**
   * Skrip `smoke_test.py` adalah uji cepat (*Proof of Concept*) yang memuat anotasi statis dan dinamis 2 Hz DEAM, mengambil contoh rute Q3 (Sedih) ke Q1 (Senang) sepanjang $M = 12$ lagu, lalu membandingkan langsung **3 model sekaligus**:
     1. **Baseline Gaur (`K=7`)** (*static-point matching*)
     2. **Proposed Ablation OFF (`K=20`, `trajectory_filter=False`)**
     3. **Proposed Trajectory ON (`K=20`, `trajectory_filter=True`)**
   * Outputnya mencetak tabel perbandingan metrik `Smoothness (PCC)`, `Evenness VA Var`, `CBJC`, `Mean BJC`, dan `Max BJC`.
   * *Kenapa penting diverifikasi sekarang?* Sebelumnya pada 11 Des 2026 ada perubahan di `trajectory_extractor.py` (penambahan *moving average filter* 3-timestamp dan penyesuaian `INTRO_COLS` jadi 6 kolom). Kita perlu memastikan `smoke_test.py` tetap jalan normal tanpa error bila Pak Hafiz meminta melihat bukti awal koding Anda di laptop.

---

## Proposed Changes

### 1. Pembaruan Google Sheets (`Master Dashboard Sempro`)

#### [NEW] `google_workspace/google_sheets/sync_semester8_roadmap_sheet.py`
* Menggunakan `gws` CLI (atau `sheets_manager.py` sesuai token aktif) untuk memperbarui spreadsheet `1Iu5A5hGb0ZI4K9G48n8dv2W-SpkjMajS5go47I5D1cI`:
  1. **Tab Baru `🗓️ Roadmap Sem8 (Des-Jun)`:**
     * Header target keras Semester 8 (Daftar Sempro max 25 Jan 2027, Sidang Sempro Feb 2027, Riset selesai Mei 2027, Daftar Semhas 25 Mei 2027, Sidang Semhas Jun 2027).
     * Tabel Sprint 1 sampai Sprint 6 (rentang tanggal, fokus utama, target luaran, status).
     * Jadwal Checkpoint Bimbingan Des 2026 sampai Jun 2027 (termasuk usulan slot Des–Jan: 16 Des, 23 Des, 6 Jan, 13 Jan, 20 Jan).
  2. **Perbarui Tab `🗓️ Jadwal Mingguan (Google Calendar)`:**
     * Menghapus seluruh blok lama mata kuliah wajib dan asdos/asprak.
     * Memasukkan pola blok kerja harian Semester 8 (Blok Pagi 08.30–11.00, Blok Siang 13.30–15.30, Email H-1 Selasa 13.00–13.30, Bimbingan Pak Hafiz Rabu 14.00–15.30, dan Blok Tindak Lanjut).
  3. **Perbarui Catatan Protokol di `🎯 Master Dashboard & Roadmap`:** Menyelaraskan catatan jam kerja fokus Semester 8.
* Juga menyimpan ringkasan CSV/Markdown lokal di `Catatan-Memori/Catatan-Memori-Logs/00-Dashboard/` sebagai cadangan offline.

---

### 2. Lembar Ringkas Konsultasi (16 Fundamental + Agenda + Jadwal + Dataset)

#### [NEW] `Catatan-Memori/Catatan-Memori-Logs/03-Bimbingan/07-Lembar-Bawaan-Bimbingan-2026-12-12.md` & versi PDF
* Menyusun ringkasan ringkas siap buka di laptop/tablet saat tatap muka, berisi:
  * Kondisi akademik & pengajuan 4–5 jadwal bimbingan Des–Jan.
  * Ringkasan 16 Pilar Fundamental TA (versi padat tanpa checklist internal).
  * Profil ringkas Dataset DEAM (justifikasi seleksi dari 47 dataset MER + angka EDA 98,11%).
  * Opsi User Listening Study Skenario 2 (klip 30 detik, $N \ge 30$).
* Mengompilasi menjadi PDF bersih (misal via LaTeX/Typst di folder `03-Bimbingan/` atau `administrasi-ta/out/`) agar sejalan dengan alur bawaan PDF Anda.

---

### 3. Sinkronisasi Folder Portal Dosen Pembimbing (`GDrive_Sprint_1_Deliverables`)

#### [MODIFY] `GDrive_Sprint_1_Deliverables/00_PORTAL_DOSEN_PEMBIMBING/`
* Memperbarui `Draf_Proposal_Terbaru.pdf` dari [thesis.pdf](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/thesis.pdf) (11 Des 2026).
* Memperbarui `Slide_Progres_Terbaru.pdf` dari [progres_m01.pdf](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Slides/02-Progress/01-Minggu-01-Baseline-DEAM/progres_m01.pdf) (1 Des 2026).
* Menambahkan `Kartu_Kendali_Bimbingan.pdf` dari [kartu_kendali_bimbingan.pdf](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/administrasi-ta/out/kartu_kendali_bimbingan.pdf).
* Memperbarui `README_PANDUAN_PEMBIMBING.txt` ke tanggal `12 Desember 2026` dan roadmap Semester 8.

---

### 4. Audit Cepat Bab I & Verifikasi `smoke_test.py`

#### [CHECK] `proposal-penelitian-andryano-123140205/chapters/chapter-1.tex` & `EXPERIMENT/Code/proposed_trajectory/experiments/smoke_test.py`
* Mengecek ulang `chapter-1.tex` dan log kompilasi `thesis.log` untuk memastikan 0 error dan 0 sitasi `[?]`.
* Menjalankan `python EXPERIMENT/Code/proposed_trajectory/experiments/smoke_test.py` untuk memastikan kode PoC berjalan normal pasca-perubahan `trajectory_extractor.py`.

---

## Open Questions

> [!NOTE]
> Jika penjelasan poin 4 sudah jelas, cukup konfirmasi **"Lanjut eksekusi"** agar saya langsung menjalankan seluruh 4 langkah persiapan di atas sebelum Anda berangkat pukul 14.45 WIB. Jika ada yang ingin Anda lewati atau ubah (misal status kehadiran Sempro 1/2), beri tahu saja.

---

## Verification Plan

### Automated Verification
1. Menjalankan `python google_workspace/google_sheets/sync_semester8_roadmap_sheet.py --dry-run` lalu eksekusi nyata dan memverifikasi pembacaan balik kedua tab di `Master Dashboard Sempro`.
2. Menjalankan `python EXPERIMENT/Code/proposed_trajectory/experiments/smoke_test.py` dan memastikan status keluar `0` serta tabel perbandingan metrik tercetak utuh.
3. Mengecek `thesis.log` (0 undefined citation) dan daftar berkas terbaru di `GDrive_Sprint_1_Deliverables/00_PORTAL_DOSEN_PEMBIMBING/`.

### Manual Verification
1. Membuka tab baru `Roadmap Sem8 (Des-Jun)` dan tab `Jadwal Mingguan (Google Calendar)` di Google Sheets untuk memastikan tampilan rapi.
2. Memastikan semua PDF (`thesis.pdf`, `kartu_kendali_bimbingan.pdf`, `progres_m01.pdf`, dan PDF lembar ringkas konsultasi) siap dibuka di laptop/tablet sebelum berangkat.


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
