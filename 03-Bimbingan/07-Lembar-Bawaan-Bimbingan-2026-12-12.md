---
title: "Lembar Bawaan & Ringkasan Konsultasi Bimbingan (12 Des 2026)"
tags:
  - bimbingan
  - sempro
  - fundamental-ta
  - semester-8
created: 2026-12-12
---
# 📋 Lembar Ringkas Bawaan Bimbingan Pak Hafiz (12 Desember 2026, 15.00 WIB)

Dokumen ringkas siap buka di laptop/tablet saat tatap muka luring bersama **Hafiz Budi Firmansyah, S.Kom., M.Sc., Ph.D.**

---

## 1. Berkas PDF yang Dibuka di Perangkat Saat Pertemuan
1. **Naskah Proposal Lengkap (PDF LaTeX):** `proposal-penelitian-andryano-123140205/thesis.pdf` (kompilasi terbaru 12 Des 2026, fokus review: **Bab I Pendahuluan**).
2. **Kartu Kendali Bimbingan (PDF LaTeX):** `administrasi-ta/out/kartu_kendali_bimbingan.pdf` (semester `Genap 2026/2027`).
3. **Lembar Ringkas Konsultasi (PDF):** `Catatan-Memori/Catatan-Memori-Logs/03-Bimbingan/Lembar_Ringkas_Bimbingan_2026-12-12.pdf`.
4. **Slide Progres Awal & Plot DEAM:** `Slides/02-Progress/01-Minggu-01-Baseline-DEAM/progres_m01.pdf` dan `EXPERIMENT/Code/baseline_gaur/experiments/baseline_deam_traversal_plot.png`.
5. **Google Sheets Jadwal Semester 8:** [Master Dashboard Sempro](https://docs.google.com/spreadsheets/d/1Iu5A5hGb0ZI4K9G48n8dv2W-SpkjMajS5go47I5D1cI) (tab `🗓️ Roadmap Sem8 (Des-Jun)` dan `🗓️ Jadwal Mingguan (Google Calendar)`).
6. **Spreadsheet Penjelasan Dataset (47 Dataset MER):** [Penjelasan Dataset DEAM](https://docs.google.com/spreadsheets/d/1ydH6Cnd-DG08dG2ix7CgPogitx_rmPxgzt0NudJbRHk).
7. **Demo PoC Terminal (Opsional bila ditanya progres kode):** `python EXPERIMENT/Code/proposed_trajectory/experiments/smoke_test.py`.

---

## 2. Posisi Akademik & Progres Riil (Per 12 Des 2026)
- **Status Kuliah & Asdos:** Mulai pertengahan Desember 2026 sudah tidak ada mata kuliah wajib dan tidak ada tugas asdos/asprak. Alokasi fokus TA: 4 sampai 5 jam terstruktur setiap hari kerja.
- **Syarat Akademik:** SKS $\ge 100$, IPK $\ge 2,00$, tanpa nilai E, proporsi D $< 10\%$, izin TA 1 + TA 2 Semester 8 sudah dikonfirmasi.
- **Prasyarat Sempro:** Hadir Sempro mahasiswa lain **1/2** (tinggal 1 kali lagi), bimbingan TASYS **0/4** (mulai dinegosiasikan hari ini).
- **Bukti Eksperimen Awal:**
  - EDA DEAM (`1.802` klip 45s, anotasi 2 Hz): **98,11%** lagu (1.768 klip) mengalami pergeseran emosi internal ($\Delta$ rata-rata `0,1937`, rentang dinamis hingga `0,5950`).
  - Replikasi penuh baseline Gaur & Donnelly (`540` batch run) di `EXPERIMENT/Code/baseline_gaur/`.
  - PoC `smoke_test.py` (`Q3 -> Q1`, $M=12$, terverifikasi 12 Des 2026): Baseline Gaur `CBJC=2,7155` vs Proposed Trajectory ON `CBJC=2,6740` (Mean BJC turun dari `0,2469` ke `0,2431`, Smoothness naik dari `0,9781` ke `0,9818`).

---

## 3. Usulan Jadwal Bimbingan Des 2026 sampai Jan 2027 & Target Sempro–Semhas

| Sesi | Tanggal Usulan | Fokus Pembahasan | Target Luaran |
| :---: | :--- | :--- | :--- |
| **#1** | **Rab, 16 Des 2026** | Validasi Bab I + kesepakatan formulasi Tahap 2 Bab III | Bab I terkunci + TASYS 1/4 |
| **#2** | **Rab, 23 Des 2026** *(cek libur)* | Review revisi Bab I + garis besar Bab II (Tinjauan Pustaka) | Catatan Bab II + TASYS 2/4 |
| **#3** | **Rab, 6 Jan 2027** | Review naskah utuh Bab I–III v1 + verifikasi PoC | Koreksi Bab II–III + TASYS 3/4 |
| **#4** | **Rab, 13 Jan 2027** | Verifikasi final Bab I–III, Turnitin $\le 25\%$, & Slide Sempro | Syarat **TASYS 4/4 terpenuhi** |
| **#5** | **Rab, 20 Jan 2027** *(Buffer)* | Final ACC & tanda tangan berkas pendaftaran Sempro | Submit Sempro max **25 Jan 2027** |

**Target Semester 8:** Sidang Sempro **Februari 2027** -> Riset 540 run, Uji Ablasi, Blind A/B ($N \ge 30$), & Bab IV–V selesai **Mei 2027** -> Daftar Semhas **25 Mei 2027** -> Sidang Akhir **Juni 2027**.

---

## 4. Ringkasan 16 Pilar Fundamental TA (Versi Ringkas Tatap Muka)

| No | Pilar | Ketetapan Terkunci |
| :-: | :--- | :--- |
| 1 | **Area Riset** | *Music Information Retrieval* (MIR) & *Sequential Music Recommendation* (*Mood-Arc Playlist Generation*). |
| 2 | **Judul TA** | *Mood-Arc Playlist Generation Berbasis Dynamic Mood Trajectory Menggunakan K-Nearest Neighbors dan Trajectory Alignment*. |
| 3 | **Urgensi** | *Static-point matching* mengabaikan pergerakan mood internal lagu, sedangkan lompatan emosi kasar ($\Delta > 0,25$) menaikkan *skip rate* hingga 37%. |
| 4 | **Research Gap** | Belum ada studi yang menguji apakah *trajectory* dinamis mood internal menghasilkan transisi *mood-arc* yang lebih koheren dibanding *static-point matching* sekaligus memvalidasinya ke persepsi pendengar. |
| 5 | **Rumusan Masalah** | (1) Arsitektur pipeline 2-tahap + *trajectory alignment* & $\mathcal{BJC}$; (2) Kinerja $\mathcal{S}$, $\mathcal{E}$, $\mathcal{CBJC}$ vs baseline; (3) Penerimaan perseptual (*Blind A/B*) & korelasinya dengan metrik objektif. |
| 6 | **Tujuan & Manfaat** | 3 Tujuan terhubung 1:1 (penurunan $\mathcal{S} \ge 15\%$, Wilcoxon $p < 0,05$, Blind A/B $N \ge 30$); manfaat teoretis (MIR/psikoakustik) dan praktis (cetak biru sistem streaming). |
| 7 | **Batasan** | 2D Russell $[-1,0, +1,0]$; DEAM 1.802 klip (buang 15s awal -> 30s stabil / 60 timestamp 2 Hz); KNN deterministik; non-*real-time*; $M \in \{5, 10, 15\}$; klip uji dengar 30s. |
| 8 | **Landasan Teori** | Russell (1980) + Belaref (2024), MER dinamis & lag persepsi 1,5–3s (Eerola 2026), inersia transisi REMAST (Wang 2024), *Sequential Playlist Generation*. |
| 9 | **Dataset (DEAM)** | Dipilih dari telaah 47 dataset MER: 1.802 klip MP3 dengan anotasi 2 Hz + *Song-Level Holdout Split* 80/20 (1.442 indeks / 360 uji) anti *data leakage*. |
| 10 | **Metode Inti** | Prapemrosesan (normalisasi + *moving average* 3-timestamp) -> Tahap 1 KNN Candidate Retrieval -> Tahap 2 *Dynamic Trajectory Alignment* + penalti $\mathcal{BJC}$. |
| 11 | **Baseline** | (1) Replikasi Gaur & Donnelly (2023/2024) (*static-point matching*) dan (2) Naive Random Retrieval. |
| 12 | **Evaluasi & Ablasi** | Metrik $\mathcal{S}$, $\mathcal{E}$, $\mathcal{CBJC}$ pada rute diagonal & lintas kuadran; **Uji Ablasi (Trajectory Filter ON vs OFF)**; Wilcoxon ($\alpha=0,05$); Blind A/B ($N \ge 30$, Cronbach's $\alpha \ge 0,70$, Spearman). |
| 13 | **Hipotesis & Kontribusi** | Model *trajectory* menurunkan $\mathcal{S}$ secara signifikan tanpa merusak $\mathcal{E}$ dan lebih disukai pendengar karena menyelaraskan vektor *outro-intro*. |
| 14 | **Tools & Lingkungan** | Python, PyTorch, Librosa, NumPy/SciPy/scikit-learn, *fixed random seed*, dan struktur kode modular siap *Code Walkthrough* (10% bobot sidang). |
| 15 | **Risiko & Fallback** | Bila *trajectory filter* tidak unggul merata di semua rute, fokus pada analisis diagnostik per kuadran dan pembuktian artefak PCC statis pada rute lintas kuadran. |
| 16 | **Etika & Validitas** | Lisensi akademik DEAM, *informed consent* + UU PDP No. 27 Tahun 2022 untuk responden, serta dokumentasi *Threats to Validity* internal & eksternal. |
