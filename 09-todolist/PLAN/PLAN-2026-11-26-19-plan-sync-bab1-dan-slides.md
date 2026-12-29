---
title: "Rencana Audit & Sinkronisasi: Bab I (`chapter-1.tex`) vs Slide Bimbingan (`progres_m01.typ`)"
type: plan
date: 2026-11-26
time_wib: "21:54"
status: implemented
category: slides-bimbingan
topic: "Sinkronisasi Bab 1-Slides & Email Bimbingan Pak Hafiz"
conversation_id: c53ac66a-36c8-49eb-ae5e-c4e73c1f11af
source_artifact: "c53ac66a-36c8-49eb-ae5e-c4e73c1f11af/plan_sync_bab1_dan_slides.md"
daily_log: "[[2026-11-26]]"
prompt_history: "[[Prompt-2026-11-26]]"
paired_artifacts:
  - "[[BRIEF-2026-11-26-02-sinkronisasi-bab1-dan-gdrive-slides]]"
related_todolist:
  - "[[14-Task-Generate-Slides-Typst-dari-Naskah]]"
  - "[[16-Task-Checklist-Dokumen-Bimbingan-Pak-Hafiz]]"
related_folders:
  - "Slides/"
  - "Slides/02-Progress/"
  - "Slides/metadata.toml/"
  - "proposal-penelitian-andryano-123140205/"
  - "proposal-penelitian-andryano-123140205/chapters/"
  - "proposal-penelitian-andryano-123140205/config/"
  - "referensi/"
related_files:
  - "Slides/02-Progress/01-Minggu-01-Baseline-DEAM/progres_m01.typ"
  - "Slides/metadata.toml"
  - "proposal-penelitian-andryano-123140205/chapters/chapter-1.tex"
  - "proposal-penelitian-andryano-123140205/config/informations.tex"
tags:
  - todolist
  - plan-artifact
  - slides-bimbingan
  - status/implemented
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-11-26, 21:54 WIB
> - **Topik Sesi:** Sinkronisasi Bab 1-Slides & Email Bimbingan Pak Hafiz
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `c53ac66a-36c8-49eb-ae5e-c4e73c1f11af/plan_sync_bab1_dan_slides.md`
> - **Log Harian:** Daily Log: [[2026-11-26]] | Prompt History: [[Prompt-2026-11-26]]
> - **Pasangan Brief-Log:** [[BRIEF-2026-11-26-02-sinkronisasi-bab1-dan-gdrive-slides]]
> - **Catatan 09-todolist Terkait:** [[14-Task-Generate-Slides-Typst-dari-Naskah]], [[16-Task-Checklist-Dokumen-Bimbingan-Pak-Hafiz]]
> - **Folder Terkait:** `Slides/`, `Slides/02-Progress/`, `Slides/metadata.toml/`, `proposal-penelitian-andryano-123140205/`, `proposal-penelitian-andryano-123140205/chapters/`, `proposal-penelitian-andryano-123140205/config/`, `referensi/`
> - **Berkas Terkait:** `Slides/02-Progress/01-Minggu-01-Baseline-DEAM/progres_m01.typ`, `Slides/metadata.toml`, `proposal-penelitian-andryano-123140205/chapters/chapter-1.tex`, `proposal-penelitian-andryano-123140205/config/informations.tex`
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Rencana Audit & Sinkronisasi: Bab I (`chapter-1.tex`) vs Slide Bimbingan (`progres_m01.typ`)

## Ringkasan Tujuan
Membandingkan secara menyeluruh isi `proposal-penelitian-andryano-123140205/chapters/chapter-1.tex` dengan dek presentasi pada `Slides/02-Progress/01-Minggu-01-Baseline-DEAM/progres_m01.typ` (beserta `Slides/metadata.toml` dan `config/informations.tex`) untuk mengidentifikasi:
1. Poin yang disebut di **PPT (`progres_m01.typ`)** tetapi **belum ada di Bab I (`chapter-1.tex`)**.
2. Poin yang tercantum di **Bab I (`chapter-1.tex`)** tetapi **tidak disebut di PPT (`progres_m01.typ`)**.
3. Klasifikasi tingkat kepentingan setiap temuan (**Wajib**, **Disarankan**, **Opsional**, atau **Tidak Perlu**) beserta rencana perubahannya jika disetujui.

---

## User Review Required

> [!IMPORTANT]
> **Ketidaksinkronan Identitas Resmi (`metadata.toml` vs `config/informations.tex`)**
> Ditemukan perbedaan nama mahasiswa dan gelar pembimbing antara metadata slide dan metadata LaTeX:
> - **Nama Mahasiswa:** `Andryano Shevchenko Limbong` (`Slides/metadata.toml`) vs `Andryano Kadarisman` (`config/informations.tex`).
> - **Gelar Pembimbing:** `Hafiz Budi Firmansyah, S.Kom., M.Sc., Ph.D.` (`Slides/metadata.toml`) vs `Hafiz Budi Firmansyah, S.Kom., M.Sc.` (`config/informations.tex`).
> Mohon konfirmasi versi mana yang resmi dipakai di TASYS/ITERA agar keduanya disamakan.

---

## 1. Ada di PPT (`progres_m01.typ`), Belum Ada di Bab I (`chapter-1.tex`)

| No | Poin di PPT (`progres_m01.typ`) | Lokasi di PPT | Status di Naskah LaTeX | Tingkat Kepentingan untuk Bab I | Rekomendasi |
| :-: | :--- | :--- | :--- | :--- | :--- |
| 1 | **Identitas & Gelar Pembimbing** berbeda dengan `informations.tex` | Slide 1 (`metadata.toml`) | `informations.tex` | **WAJIB** (Sinkronisasi Administratif) | Samakan nama & gelar resmi di `metadata.toml` dan `informations.tex`. |
| 2 | **Angka absolut `1.768/1.802` klip DEAM** bergeser kuadran | Slide F1 (baris 185) | `chapter-1.tex:15` hanya menulis `98,11%` | **Disarankan** | Tambahkan `(1.768 dari 1.802 klip)` setelah `98,11%` di `chapter-1.tex:15` agar lebih presisi. |
| 3 | **Rentang usia responden `19–25 tahun`** pada Batasan 4 | Slide F2 (baris 243) | Sudah ada di `chapter-3.tex:210`, belum ada di `chapter-1.tex:51` | **Disarankan** | Tambahkan `berusia 19 hingga 25 tahun` pada Batasan 4 (`chapter-1.tex:51`) agar konsisten dengan Bab III dan Slide F2. |
| 4 | **Platform `YouTube Music`** (*Mood Filters & Up Next*) | Slide F0.5 (baris 123) | `chapter-1.tex:7` menyebut Spotify, Apple Music, & Deezer | **Tidak Perlu** | Cukup pertahankan 3 platform di Bab I karena ketiganya punya rujukan paper primer, sedangkan YouTube Music di slide bersifat konteks lisan/produk. |
| 5 | **Uji Ablasi (`Meyes 2019; Bendada 2023`)** & **Naive Random** | Slide F4 (baris 323–325) | Sudah lengkap di `chapter-3.tex:186` (Subbab 3.5.5) | **Opsional** | Secara struktur akademik, protokol uji ablasi memang tempatnya di Bab III. Bisa disinggung 1 frasa di Tujuan 2 (`chapter-1.tex:39`) atau dibiarkan di Bab III agar Bab I tetap ringkas. |
| 6 | **Fallback Plan** (jika filter tidak signifikan di semua rute) | Slide F4 (baris 354) | Belum ada di `chapter-1.tex` | **Tidak Perlu** | *Fallback plan* adalah strategi mitigasi risiko untuk diskusi bimbingan/sidang, bukan bagian wajib Bab I. |
| 7 | **Detail teknis metode & replikasi** ($K=20$, *intro* 15–18s, *outro* 42–45s, split 70/15/15 = 1.261/270/271, tabel Cosine/Euclidean/Manhattan `0,9781`–`0,9876`, unit test 8/8, 6 pasang stimulus *Blind A/B*) | Slide F0, F2, F3, F4, Slide 7–10 | Sudah ada di `chapter-3.tex` | **Tidak Perlu** | Detail teknis & parameter adalah domain Bab III, sedangkan Bab I fokus pada masalah, gap, rumusan, tujuan, dan batasan. |
| 8 | **Matriks Progres, Tautan GitHub/GDrive, & Daftar Pertanyaan Bimbingan** | Slide 7, 10, 11 | Khusus slide mingguan | **Tidak Perlu** | Konten operasional bimbingan, bukan isi proposal. |

---

## 2. Ada di Bab I (`chapter-1.tex`), Tidak Di-mention di PPT (`progres_m01.typ`)

| No | Poin di Bab I (`chapter-1.tex`) | Lokasi di Bab I | Tingkat Kepentingan untuk PPT | Rekomendasi |
| :-: | :--- | :--- | :--- | :--- |
| 1 | **Rintisan awal `MOODetector` (Cardoso 2011)** & **dataset `DMDD` (Delbouys 2018)** | `chapter-1.tex:11, 13` | **Tidak Perlu** (Slide M01) / **Opsional** (Sempro) | Slide M01 sudah padat; cukup kuasai secara lisan jika penguji menanyakan dataset pembanding Gaur (`DMDD`). |
| 2 | **Angka kuantitatif `Belaref (2024)`** ($r > 0{,}82$, 75% deviasi sudut $\Delta\theta < 30^\circ$) & **rentang dinamis intra-lagu `0,5950`** | `chapter-1.tex:11, 15` | **Opsional** | Di slide sudah ada di Slide 11 (Pertanyaan Bridging) tanpa angka detail. Tidak wajib ditambah agar slide tidak penuh sesak, cukup jadikan amunisi Q&A. |
| 3 | **Kriteria responden `minimal 1 jam/hari` & `pendengaran normal`**, serta **indikator Tujuan 3** (Skala Likert 5 poin, `Cronbach's Alpha >= 0,70`, preferensi $p < 0{,}05$) | `chapter-1.tex:40, 51` | **Tidak Perlu** (di Slide F2) | Sebagian sudah masuk di Slide F4 (`Likert 5 poin`, `Cronbach's Alpha >= 0,70`). Kriteria `1 jam/hari` & `pendengaran normal` cukup dijelaskan lisan agar Slide F2 tidak *overflow*. |
| 4 | **Sistematika Penulisan (Subbab 1.6)** | `chapter-1.tex:67–90` | **Tidak Perlu** | Konvensi dokumen laporan, tidak relevan dimasukkan ke slide presentasi. |

---

## Proposed Changes (Jika Disetujui)

### 1. Sinkronisasi Identitas Resmi
#### [MODIFY] `Slides/metadata.toml` atau `proposal-penelitian-andryano-123140205/config/informations.tex`
Menyamakan `student.name` dan `supervision.advisor` sesuai konfirmasi Anda.

### 2. Penguatan Presisi Bab I
#### [MODIFY] [chapter-1.tex](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/chapters/chapter-1.tex)
- **Baris 15:** Menambahkan jumlah absolut `(1.768 dari 1.802 klip)` pada klaim `98,11% lagu`.
- **Baris 51 (Batasan 4):** Menambahkan `berusia 19 hingga 25 tahun` agar selaras dengan `chapter-3.tex` baris 210 dan Slide F2.

---

## Verification Plan
### Automated Tests
1. Kompilasi ulang naskah LaTeX untuk memastikan 0 error dan layout UNESCO tetap rapi:
   ```powershell
   cd "proposal-penelitian-andryano-123140205"
   latexmk -xelatex -interaction=nonstopmode thesis.tex
   ```
2. Jika `Slides/metadata.toml` diubah, kompilasi ulang `progres_m01.typ`:
   ```powershell
   & "D:\Typst\typst-x86_64-pc-windows-msvc\typst.exe" compile --root "Slides" "Slides\02-Progress\01-Minggu-01-Baseline-DEAM\progres_m01.typ" "Slides\02-Progress\01-Minggu-01-Baseline-DEAM\progres_m01.pdf"
   ```


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
