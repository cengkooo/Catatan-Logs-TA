---
title: "Evaluasi Kritis dan Rencana Penguatan Bab 1 (chapter-1.tex) Berbasis Dokumen Induk Pertahanan Ilmiah"
type: plan
date: 2026-11-21
time_wib: "12:15"
status: implemented
category: naskah
topic: "Penguatan Bab 1 Proposal"
conversation_id: f2883467-606f-46c9-a5ca-3b72ee4b2bf4
source_artifact: "f2883467-606f-46c9-a5ca-3b72ee4b2bf4/rencana_penguatan_bab1.md"
daily_log: "[[2026-11-21]]"
prompt_history: "[[Prompt-2026-11-21]]"
related_todolist:
  - "[[01-Phase-01-Bab-1-Pendahuluan]]"
related_folders:
  - "Catatan-Memori/Catatan-Memori-Logs/"
  - "Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/"
  - "proposal-penelitian-andryano-123140205/"
  - "proposal-penelitian-andryano-123140205/chapters/"
related_files:
  - "Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/Rencana-Penguatan-Latar-Belakang-Bukti-Asumsi-Hipotesis.md"
  - "proposal-penelitian-andryano-123140205/chapters/chapter-1.tex"
tags:
  - todolist
  - plan-artifact
  - naskah
  - status/implemented
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-11-21, 12:15 WIB
> - **Topik Sesi:** Penguatan Bab 1 Proposal
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `f2883467-606f-46c9-a5ca-3b72ee4b2bf4/rencana_penguatan_bab1.md`
> - **Log Harian:** Daily Log: [[2026-11-21]] | Prompt History: [[Prompt-2026-11-21]]
> - **Catatan 09-todolist Terkait:** [[01-Phase-01-Bab-1-Pendahuluan]]
> - **Folder Terkait:** `Catatan-Memori/Catatan-Memori-Logs/`, `Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/`, `proposal-penelitian-andryano-123140205/`, `proposal-penelitian-andryano-123140205/chapters/`
> - **Berkas Terkait:** `Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/Rencana-Penguatan-Latar-Belakang-Bukti-Asumsi-Hipotesis.md`, `proposal-penelitian-andryano-123140205/chapters/chapter-1.tex`
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Evaluasi Kritis dan Rencana Penguatan Bab 1 (chapter-1.tex) Berbasis Dokumen Induk Pertahanan Ilmiah

## [Goal Description]

Tujuan rencana ini adalah merekonstruksi dan memperkuat naskah Bab 1 (chapter-1.tex) agar memiliki fondasi ilmiah yang kokoh, kebal sanggahan dewan penguji seminar proposal, dan selaras dengan dokumen induk pertahanan di Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/Rencana-Penguatan-Latar-Belakang-Bukti-Asumsi-Hipotesis.md.

### 1. Prinsip dan Batasan Penulisan Khusus
Sesuai arahan pengguna dan regulasi akademik, seluruh perbaikan menerapkan kaidah:
* Mengadopsi Opsi A: Memasukkan istilah resmi The Boundary Jump Problem dan angka empiris pembuktian (penurunan smoothness baseline Gaur ke 0,6628 serta bukti 98,11 persen lagu DEAM dinamis) pada latar belakang, sedangkan penurunan matematis formal lengkap ditempatkan pada Bab 3.
* Kepatuhan Penuh Pedoman TA ITERA: Mengikuti format UNESCO (15,5 cm x 23 cm, margin 2-2-2-2,5 cm, font Times New Roman 11 pt, spasi 1,5, indentasi 1 cm), batas Turnitin similarity maksimal 25 persen, kutipan langsung maksimal 10 persen, etika kecerdasan buatan tingkat 2 dan 3, serta kesiapan code walkthrough berbobot 10 persen.
* Kaidah Bahasa Indonesia Akademis: Bahasa Indonesia baku yang lugas, objektif, presisi teknis, dan mengalir deduktif tanpa terjemahan mesin harfiah.
* Batasan Tipografi Keras: Tidak menggunakan fitur emdash (karakter tanda pisah panjang diganti dengan tanda koma, titik dua, tanda kurung, atau titik) dan tidak menggunakan huruf tebal (bold) pada teks narasi.

### 2. Diagnosis Kritis Kerapuhan Naskah Saat Ini
Naskah chapter-1.tex saat ini memiliki tiga celah utama:
* Celah 1: Ketiadaan bukti angka keras pada latar belakang. Naskah saat ini hanya menyatakan dataset DEAM menyediakan anotasi dinamis, tanpa menyajikan persentase berapa banyak lagu yang benar-benar mengalami pergeseran emosi.
* Celah 2: Kritik baseline Gaur dan Donnelly (2024) masih terlalu abstrak. Naskah belum menamai fenomena The Boundary Jump Problem dan belum menyertakan data empiris bahwa metrik smoothness baseline anjlok ke 0,6628 pada rute non-diagonal.
* Celah 3: Rumusan masalah ketiga masih bernada mencari tahu magnitudo data, yang dapat dipandang penguji bahwa peneliti belum memeriksa dataset sebelum menyusun proposal.

---

## User Review Required

Pilihan pengguna telah ditetapkan:
* Pengguna memilih Opsi A: Narasi konsep The Boundary Jump Problem dan angka empiris dimasukkan ke latar belakang, formulasi persamaan matematis lengkap ditaruh di Bab 3.
* Pengguna menyetujui reformulasi Rumusan Masalah 3 menjadi evaluasi kondisi batas signifikansi dan reduksi asimtotik (kondisi batas epsilon-threshold).
* Pengguna menetapkan larangan penggunaan huruf tebal dan larangan penggunaan tanda emdash.

---

## Open Questions

Semua keputusan strategi utama telah disetujui. Langkah selanjutnya adalah eksekusi penulisan naskah ke chapter-1.tex setelah todolist mikro disahkan.

---

## Proposed Changes

### Komponen: Naskah LaTeX Proposal (proposal-penelitian-andryano-123140205/chapters/chapter-1.tex)

#### [MODIFY] chapters/chapter-1.tex

1. Paragraf 3 Latar Belakang:
   * Menyematkan istilah resmi The Boundary Jump Problem.
   * Menjelaskan bahwa nilai smoothness Gaur yang tinggi (0,9950) hanya terjadi pada rute diagonal buatan, sedangkan pada transisi kuadran minoritas (Q1 ke Q2 dan Q1 ke Q4), performa baseline anjlok ke rentang 0,6628 hingga 0,7189 karena pengabaian titik batas sambungan antarlagu.
   * Menghilangkan tanda emdash dan menggantinya dengan tanda koma atau tanda kurung. Tidak menggunakan format teks tebal.

2. Paragraf 4 Latar Belakang:
   * Menyuntikkan angka komputasional profil DEAM: 98,11 persen dari 1.802 lagu mengalami pergeseran afektif nyata sepanjang pemutaran, dengan rata-rata perpindahan Euclidean start ke end sebesar delta = 0,1937 dan rentang dinamis intra-lagu mencapai hingga 0,5950.
   * Menjelaskan bahwa mereduksi lagu menjadi satu titik statis membuang 15 hingga 35 persen variansi afektif internal lagu.

3. Paragraf 5 Latar Belakang:
   * Menyisipkan rujukan pendukung persepsi temporal emosi musik dari Eerola dan Anderson (2026) serta dampak diskontinuitas sekuensial dari Schweiger et al. (2025).
   * Menegaskan kalimat kesenjangan riset (research gap) secara eksplisit tanpa huruf tebal dan tanpa emdash.

4. Sub-bab 1.2 Rumusan Masalah:
   * Mempertajam pertanyaan penelitian 2 untuk menguji signifikansi reduksi The Boundary Jump Problem dan peningkatan smoothness lintas kuadran.
   * Memperbarui pertanyaan penelitian 3 agar menguji pada karakteristik dinamika intra-lagu seperti apa trajectory-aware memberikan peningkatan paling signifikan, serta batas ambang (epsilon-threshold) di mana metode tereduksi secara mulus menjadi static matching.

5. Sub-bab 1.4 Batasan Masalah:
   * Menambahkan butir mekanisme reduksi mulus (graceful degradation) sebagai kondisi rebuttal Toulmin: jika katalog musik hanya memuat lagu monoton, sistem tereduksi menjadi static-point matching tanpa menimbulkan degradasi performa.

---

## Verification Plan

### Automated Tests:
1. Kompilasi LaTeX UNESCO:
   Menjalankan pdflatex dan bibtex pada thesis.tex untuk memastikan exit code 0 tanpa undefined reference:
   * pdflatex -interaction=nonstopmode thesis.tex
   * bibtex thesis
   * pdflatex -interaction=nonstopmode thesis.tex
2. Verifikasi Ketiadaan Karakter Terlarang:
   Menjalankan script PowerShell untuk memeriksa bahwa naskah chapter-1.tex bebas dari tanda emdash dan tag bold naratif.

### Manual Verification:
* Memastikan tata letak UNESCO (15,5 x 23 cm) rapi tanpa overfull hbox yang melampaui batas margin.
* Memastikan gaya bahasa Indonesia akademis baku, formal, dan mengalir runtut.


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
