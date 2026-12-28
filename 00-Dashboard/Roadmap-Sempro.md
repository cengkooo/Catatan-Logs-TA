---
title: Roadmap Terpadu Sempro & Semhas Semester 8 (Des 2026 - Jun 2027)
tags:
  - roadmap
  - sempro
  - semhas
  - planning
  - semester-8
status: ACTIVE
updated: 2026-12-27
---

# 📊 Roadmap Master Semester 8: Sempro (TA 1) dan Semhas (TA 2)

> [!info] Acuan Tunggal Jadwal Semester 8 (Re-baseline 11 Desember 2026)
> Seluruh jadwal darurat November 2026 telah digantikan oleh rencana 2 fase ini. Dengan status **nol mata kuliah lain** selain TA 1 dan TA 2 (serta izin pengambilan keduanya di Semester 8), alokasi fokus kerja ditetapkan **4 sampai 5 jam terstruktur per hari kerja**.

**Tenggat Keras (Hard Deadlines):**
1. **Pendaftaran Sempro (TA 1):** Paling lambat **Senin, 25 Januari 2027** (target submit aman: **Jumat, 22 Januari 2027**), sidang pada **Februari 2027**.
2. **Penyelesaian Riset & Pendaftaran Semhas (TA 2):** Riset selesai paling lambat **Mei 2027**, daftar Semhas pada **Selasa, 25 Mei 2027**, sidang pada **Juni 2027**.

---

## 🧭 Alur Sprint Terpadu (Sprint 1 ke Sprint 6: Sidang Seminar Hasil)

![[alur-sprint-1-ke-6-semhas.png]]

```mermaid
flowchart TD
    S1["Sprint 1: 12-21 Des 2026\nAudit Bab I, Sinkron Bab III-Kode, Bimbingan #1"] --> S2["Sprint 2: 22 Des 2026-4 Jan 2027\nPendalaman Bab II, Bimbingan #2, Slide Sempro v1"]
    S2 --> S3["Sprint 3: 5-18 Jan 2027\nBimbingan #3 & #4, Hadir Sempro 2/2, Turnitin <= 25%"]
    S3 --> S4["Sprint 4: 19 Jan-28 Feb 2027\nACC (20 Jan), Daftar Sempro (Max 25 Jan), Sidang (Feb), Revisi"]
    S4 --> S5["Sprint 5: 1 Mar-25 Mei 2027\n540 Run, Uji Ablasi, Blind A/B (N>=30), Bab IV-V, Daftar Semhas (25 Mei)"]
    S5 --> S6["Sprint 6: 26 Mei-Jul 2027\nSlide & Demo 15m, Code Walkthrough (10%), Sidang Semhas (Jun), Revisi & Open Data"]
```

---

## 🎯 Milestone Kritis Lintas Fase

| # | Tanggal | Milestone | Bukti / Verifikasi |
| :-: | :--- | :--- | :--- |
| 1 | **11–14 Des 2026** | Sinkronisasi Bab III vs Kode & `trajectory_extractor.py` | `chapter-3.tex`, `trajectory_extractor.py` (selesai) |
| 2 | **Rab 16 Des 2026** | **Bimbingan #1 (Selesai 1/4):** Dukungan penuh, DEAM aman, Sempro Feb, daring/luring OK | Log di [[01-Notulensi-Bimbingan]] + TASYS |
| 3 | **28 Des 2026–3 Jan 2027** | **Sprint Padat 7 Hari:** Setup `redmibook-cpu`, perbaikan kode, rombak Bab I–III, audit sitasi 36% → ≥70%, `metadata.tex`, `thesis.pdf` & Slide v1 | Seluruh draf siap kirim Selasa 5 Jan |
| 4 | **4 Jan 2027** | Finalisasi visual Slide Sempro v1 & cek paket Google Drive H-1 | PDF terkompilasi 0 error & 0 sitasi `[?]` |
| 5 | **Rab 6 Jan 2027** | **Bimbingan #2 (2/4):** Review rombakan Bab I–III, rasio sitasi, & bukti PoC | Catatan revisi & persetujuan TASYS |
| 6 | **11 Jan 2027** | Uji Turnitin awal & parafrase ($\le 25\%$, target aman $\le 18\%$) | Laporan Turnitin + `ai-statement.tex` |
| 7 | **Rab 13 Jan 2027** | **Bimbingan #3 (3/4):** Verifikasi final naskah, Turnitin, & Slide Sempro | Kartu Kendali / TASYS 3/4 |
| 8 | **≤ 18 Jan 2027** | **Hadir Sempro ke-2** mahasiswa lain | Presensi TASYS / TTD 2/2 |
| 9 | **Rab 20 Jan 2027** | **Bimbingan #4 (4/4 & ACC/TTD):** Pengesahan form pendaftaran Sempro | Form Persetujuan Sempro bertandatangan |
| 10 | **Jum 22 Jan** *(Max **Sen 25 Jan**)* | **SUBMIT Pendaftaran Sempro** | Bukti daftar di TASYS / Prodi IF |
| 11 | **Februari 2027** | **Sidang Seminar Proposal (Sempro)** + Revisi Pasca-Sempro | Lulus minimal Grade B ($\ge 65$) & proposal sah |
| 12 | **28 Mar 2027** | Eksperimen 540 run, Uji Ablasi, Wilcoxon, & Unit Test selesai | CSV hasil, plot 300 dpi, `pytest` lulus |
| 13 | **25 Apr 2027** | **Blind A/B Listening Test ($N \ge 30$)** & analisis statistik selesai | Data anonim, Cronbach's Alpha, Spearman |
| 14 | **18 Mei 2027** | Naskah utuh Bab I–V + Lampiran selesai direview Pembimbing | Draf lengkap siap cek Turnitin final |
| 15 | **Rab 12 Mei 2027** | **Bimbingan ACC Semhas** + review Bab IV–V *(sebelum libur Idul Adha/Waisak 17–20 Mei)* | ACC Pembimbing + kesiapan daftar |
| 16 | **13–18 Mei 2027** | Uji Turnitin Final ($\le 25\%$) & `ai-statement.tex` | Surat cek Turnitin |
| 17 | **Jum 21 – Sen 24 Mei** | Kelengkapan form `02-sidang-akhir/` & transkrip $\ge 140$ SKS | Bundel berkas siap upload |
| 18 | **Sel 25 Mei 2027** | **SUBMIT Pendaftaran Semhas** | Status terdaftar Sidang Akhir |
| 19 | **Juni 2027** | **Sidang Akhir (Semhas)** + Code Walkthrough (10%) | Lulus sidang |
| 20 | **≤ 30 Hari Pasca-Sidang** | Revisi Final (14 hari kerja minor / 30 hari sedang) + **Open Data** | Cetak bolak-balik UNESCO + rilis GitHub/Zenodo |

---

## 🗓️ Kalender Bimbingan Rabu (14.00–15.30 WIB, Kirim Draf H-1 Selasa)

> [!important] Pengingat SOP Bimbingan ([[05-Mekanisme-dan-Persiapan-Email-Asistensi]])
> Setiap **Selasa (H-1)**, unggah draf terbaru dan Kartu Kendali ke Google Drive/OneDrive, lalu kirim tautannya ke `hafiz.budi@if.itera.ac.id`.

| Sesi | Hari & Tanggal | Status Negosiasi | Agenda Utama |
| :---: | :--- | :--- | :--- |
| **#1** | **Rabu, 16 Des 2026** | **Selesai (1/4)** | Dukungan penuh, DEAM aman dipakai, Sempro Feb, daring/luring dibuka |
| *Libur* | *Rabu, 30 Des 2026* | *Libur akhir tahun (kerja mandiri)* | *Rombak Bab II, lanjut Sprint Padat 7 Hari (jadwal ringan 31 Des & 1 Jan)* |
| **#2** | **Rabu, 6 Jan 2027** | Jadwal aktif (daring/luring) | Review rombakan Bab I–III v1, rasio sitasi ≥70%, & bukti PoC `smoke_test.py` |
| **#3** | **Rabu, 13 Jan 2027** | Jadwal aktif (daring/luring) | Verifikasi revisi Bab I–III, cek Turnitin ≤25%, & draf Slide Sempro |
| **#4** | **Rabu, 20 Jan 2027** | Jadwal aktif (4/4 & ACC) | **Pengesahan TASYS 4/4 & tanda tangan berkas pendaftaran Sempro** |
| **TA 2** | **Rab 3 Mar, 24 Mar, 31 Mar, 14 Apr, 28 Apr, 5 Mei, 12 Mei, 9 Jun, 30 Jun 2027** | Jadwal aktif (hindari libur Lebaran 8–15 Mar & Waisak 17–20 Mei) | Asistensi 540 run, Blind A/B, Bab IV–V, **ACC Semhas (12 Mei)**, & Pasca-Sidang |

---

## 🔗 Navigasi Sprint Detail

- **Fase A (Sempro):** [[Sprint-1-Bab1-EDA]] · [[Sprint-2-Bab2-Baseline]] · [[Sprint-3-Bab3-Metodologi]] · [[Sprint-4-Final-Sidang]]
- **Fase B (Riset & Semhas):** [[Sprint-5-Riset-Semhas]] · [[Sprint-6-Sidang-Semhas]]
- **Prasyarat & Log:** [[Kalender-Blok-Semester-8]] · [[03-Tracker-Prasyarat-Sempro]] · [[01-Notulensi-Bimbingan]] · [[Master-Dashboard]]
