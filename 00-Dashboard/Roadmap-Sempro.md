---
title: Roadmap Terpadu Sempro & Semhas Semester 8 (Des 2026 - Jun 2027)
tags:
  - roadmap
  - sempro
  - semhas
  - planning
  - semester-8
status: ACTIVE
updated: 2026-12-11
---

# 📊 Roadmap Master Semester 8: Sempro (TA 1) dan Semhas (TA 2)

> [!info] Acuan Tunggal Jadwal Semester 8 (Re-baseline 11 Desember 2026)
> Seluruh jadwal darurat November 2026 telah digantikan oleh rencana 2 fase ini. Dengan status **nol mata kuliah lain** selain TA 1 dan TA 2 (serta izin pengambilan keduanya di Semester 8), alokasi fokus kerja ditetapkan **4 sampai 5 jam terstruktur per hari kerja**.

**Tenggat Keras (Hard Deadlines):**
1. **Pendaftaran Sempro (TA 1):** Paling lambat **Senin, 25 Januari 2027** (target submit aman: **Jumat, 22 Januari 2027**), sidang pada **Februari 2027**.
2. **Penyelesaian Riset & Pendaftaran Semhas (TA 2):** Riset selesai paling lambat **Mei 2027**, daftar Semhas pada **Selasa, 25 Mei 2027**, sidang pada **Juni 2027**.

---

## 🧭 Alur Sprint Terpadu (Desember 2026 sampai Juni 2027)

```mermaid
flowchart TD
    S1["Sprint S1: 12-21 Des 2026\nAudit Bab I, Sinkron Bab III-Kode, Bimbingan #1"] --> S2["Sprint S2: 22 Des 2026-4 Jan 2027\nPendalaman Bab II, Bimbingan #2, Slide Sempro v1"]
    S2 --> S3["Sprint S3: 5-18 Jan 2027\nBimbingan #3 & #4, Hadir Sempro 2/2, Turnitin <= 25%"]
    S3 --> S4["Sprint S4: 19-25 Jan 2027\nBimbingan #5 ACC (20 Jan), Submit Sempro (Max 25 Jan)"]
    S4 --> S5["Sprint S5: 26 Jan-28 Feb 2027\nDry-Run 10 Menit, Sidang Sempro (Feb), Revisi Proposal"]
    S5 --> T1["Sprint T1: 1-28 Mar 2027\nHoldout Split, 540 Batch Run, Uji Ablasi, Unit Test"]
    T1 --> T2["Sprint T2: 29 Mar-25 Apr 2027\nStimulus 30s, Blind A/B Test N>=30, Statistik Wilcoxon & Spearman"]
    T2 --> T3["Sprint T3: 26 Apr-18 Mei 2027\nBab IV & V, Abstrak, Lampiran AI, Bimbingan TA 2"]
    T3 --> T4["Sprint T4: 19-25 Mei 2027\nACC Semhas (19 Mei), Turnitin Final, Daftar Semhas (25 Mei)"]
    T4 --> T5["Sprint T5: 26 Mei-30 Jun 2027\nCode Walkthrough Prep, Sidang Semhas (Jun), Revisi & Open Data"]
```

---

## 🎯 Milestone Kritis Lintas Fase

| # | Tanggal | Milestone | Bukti / Verifikasi |
| :-: | :--- | :--- | :--- |
| 1 | **14 Des 2026** | Sinkronisasi Bab III vs Kode & `smoke_test.py` lulus | `chapter-3.tex`, `trajectory_extractor.py` |
| 2 | **Rab 16 Des 2026** *(slot negosiasi)* | **Bimbingan #1:** Validasi Bab I + konsep metode Bab III | Log di [[01-Notulensi-Bimbingan]] + TASYS |
| 3 | **Rab 23 Des 2026** *(opsional/negosiasi)* | **Bimbingan #2:** Review Bab I revisi + draf awal Bab II | Log email / pertemuan di TASYS |
| 4 | **4 Jan 2027** | Naskah utuh Bab I–III v1 (`thesis.pdf`) + Slide Sempro v1 + `metadata.tex` | PDF terkompilasi 0 error & 0 sitasi `[?]` |
| 5 | **Rab 6 Jan 2027** | **Bimbingan #3:** Review menyeluruh Bab II & Bab III + bukti PoC | Catatan revisi & persetujuan TASYS |
| 6 | **11 Jan 2027** | Uji Turnitin awal & parafrase ($\le 25\%$, target aman $\le 18\%$) | Laporan Turnitin + `ai-statement.tex` |
| 7 | **Rab 13 Jan 2027** | **Bimbingan #4:** Verifikasi final naskah & slide (syarat 4x bimbingan terpenuhi) | Kartu Kendali / TASYS 4/4 |
| 8 | **≤ 18 Jan 2027** | **Hadir Sempro ke-2** mahasiswa lain | Presensi TASYS / TTD 2/2 |
| 9 | **Rab 20 Jan 2027** | **Bimbingan #5 (Buffer & ACC/TTD):** Pengesahan form pendaftaran Sempro | Form Persetujuan Sempro bertandatangan |
| 10 | **Jum 22 Jan** *(Max **Sen 25 Jan**)* | **SUBMIT Pendaftaran Sempro** | Bukti daftar di TASYS / Prodi IF |
| 11 | **Februari 2027** | **Sidang Seminar Proposal (Sempro)** + Revisi Pasca-Sempro | Lulus minimal Grade B ($\ge 65$) & proposal sah |
| 12 | **28 Mar 2027** | Eksperimen 540 run, Uji Ablasi, Wilcoxon, & Unit Test selesai | CSV hasil, plot 300 dpi, `pytest` lulus |
| 13 | **25 Apr 2027** | **Blind A/B Listening Test ($N \ge 30$)** & analisis statistik selesai | Data anonim, Cronbach's Alpha, Spearman |
| 14 | **18 Mei 2027** | Naskah utuh Bab I–V + Lampiran selesai direview Pembimbing | Draf lengkap siap cek Turnitin final |
| 15 | **Rab 19 Mei 2027** | **Bimbingan ACC Semhas** + Turnitin Final ($\le 25\%$) | ACC Pembimbing + surat cek Turnitin |
| 16 | **Sel 25 Mei 2027** | **SUBMIT Pendaftaran Semhas** | Status terdaftar Sidang Akhir |
| 17 | **Juni 2027** | **Sidang Akhir (Semhas)** + Code Walkthrough (10%) | Lulus sidang |
| 18 | **≤ 30 Hari Pasca-Sidang** | Revisi Final (14 hari kerja minor / 30 hari sedang) + **Open Data** | Cetak bolak-balik UNESCO + rilis GitHub/Zenodo |

---

## 🗓️ Kalender Bimbingan Rabu (14.00–15.30 WIB, Kirim Draf H-1 Selasa)

> [!important] Pengingat SOP Bimbingan ([[05-Mekanisme-dan-Persiapan-Email-Asistensi]])
> Setiap **Selasa (H-1)**, unggah draf terbaru dan Kartu Kendali ke Google Drive/OneDrive, lalu kirim tautannya ke `hafiz.budi@if.itera.ac.id`.

| Sesi | Hari & Tanggal | Status Negosiasi | Agenda Utama |
| :---: | :--- | :--- | :--- |
| **#1** | **Rabu, 16 Des 2026** | Sedang dinegosiasikan | Validasi Bab I + keselarasan rumus & metrik Bab III |
| **#2** | **Rabu, 23 Des 2026** | Sedang dinegosiasikan (rawan libur akhir tahun) | Review revisi Bab I + draf Bab II (Tinjauan Pustaka) |
| *Buffer* | *Rabu, 30 Des 2026* | *Asumsi libur Nataru (kerja mandiri)* | *Pemolesan Bab II, Bab III, & Slide Sempro v1* |
| **#3** | **Rabu, 6 Jan 2027** | Jadwal aktif Januari | Review naskah utuh Bab I–III v1 + bukti PoC `smoke_test.py` |
| **#4** | **Rabu, 13 Jan 2027** | Jadwal aktif Januari | Verifikasi revisi Bab I–III + cek Turnitin + draf Slide Sempro |
| **#5** | **Rabu, 20 Jan 2027** | Jadwal aktif Januari (Buffer ACC) | **Final ACC & tanda tangan berkas pendaftaran Sempro** |
| **TA 2** | **Rab 28 Apr, 5 Mei, 12 Mei, 19 Mei 2027** | Jadwal rutin TA 2 | Asistensi Bab IV–V, analisis *Blind A/B*, hingga **ACC Semhas (19 Mei)** |

---

## 🔗 Navigasi Sprint Detail

- **Fase A (Sempro):** [[Sprint-1-Bab1-EDA]] · [[Sprint-2-Bab2-Baseline]] · [[Sprint-3-Bab3-Metodologi]] · [[Sprint-4-Final-Sidang]]
- **Fase B (Riset & Semhas):** [[Sprint-5-Riset-Semhas]]
- **Prasyarat & Log:** [[03-Tracker-Prasyarat-Sempro]] · [[01-Notulensi-Bimbingan]] · [[Master-Dashboard]]
