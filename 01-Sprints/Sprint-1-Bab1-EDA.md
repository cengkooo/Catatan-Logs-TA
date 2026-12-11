---
title: "Sprint S1 (Fase A): Finalisasi Bab I, Sinkronisasi Bab III-Kode, & Bimbingan #1"
status: "IN PROGRESS"
tags:
  - sprint
  - fase-a
  - sempro
  - bab1
  - bab3
window: "2026-12-12 → 2026-12-21"
deadline: 2026-12-21
updated: 2026-12-11
---

# ⚡ Sprint S1 (Fase A): Finalisasi Bab I, Sinkronisasi Bab III-Kode, & Bimbingan #1

> [!info] Konteks & Re-baseline (11 Desember 2026)
> Sprint lama November 2026 sudah ditimpa oleh jadwal Semester 8. Aset awal yang sudah selesai (EDA DEAM 1.802 lagu, Replikasi Baseline Gaur 540 run, draf awal Bab I–III, dan PoC `smoke_test.py`) dipertahankan sebagai fondasi. Fokus 10 hari ini adalah **mengunci Bab I**, **menyelaraskan Bab III dengan kode Python**, dan **mengeksekusi Bimbingan #1**.
> - **Rencana Induk:** [[Roadmap-Sempro]] · [[Master-Dashboard]]

- **Status:** `IN PROGRESS`
- **Window:** Sabtu, 12 Desember sampai Senin, 21 Desember 2026
- **Kapasitas Kerja:** 4–5 jam/hari (tanpa beban mata kuliah lain)
- **Target Luaran:** `chapter-1.tex` terkunci substansi, `chapter-3.tex` sinkron dengan `trajectory_extractor.py` & `trajectory_alignment.py`, `smoke_test.py` lulus, dan **Bimbingan #1** tercatat di TASYS.

---

## ✅ Fondasi yang Sudah Tercapai (Carry-Over Terverifikasi)

- [x] **F-01** EDA DEAM (1.802 klip, distribusi kuadran Q1=594, Q2=229, Q3=742, Q4=237, 98,11% trek bergeser internal)
- [x] **F-02** Replikasi Penuh Baseline Gaur & Donnelly (540 batch run di `EXPERIMENT/Code/baseline_gaur/`)
- [x] **F-03** Draf Awal Bab I (`chapters/chapter-1.tex`, 92 baris, 16 Pilar) & Landasan Toulmin (`Matriks-Sintesis.md`)
- [x] **F-04** Modul Awal PoC `EXPERIMENT/Code/proposed_trajectory/` + `smoke_test.py`

---

## 🎯 Checklist Eksekusi Detail Sprint S1

### Blok 1: Audit Bab I & Sinkronisasi Bab III terhadap Kode (12–14 Des 2026)
- [ ] **S1-01** Audit menyeluruh `proposal-penelitian-andryano-123140205/chapters/chapter-1.tex` *(Sab, 12 Des)*
  - Verifikasi kesesuaian angka statistik DEAM, 3 Rumusan Masalah, 3 Tujuan, dan 7 Batasan dengan standar UNESCO IF ITERA (tanpa em-dash, bebas typo, cek konsistensi sitasi `\cite{...}`).
- [ ] **S1-02** Sinkronisasi `chapters/chapter-3.tex` ke arsitektur kode aktual *(Sab–Min, 12–13 Des)*
  - Koreksi salah tulis `90 timestamp` menjadi `60 timestamp` untuk segmen 30 detik pada laju 2 Hz (baris 56).
  - Perbarui Persamaan `(3.3)` mengikuti waypoint adaptif Gaur (`calculate_target_waypoint`) dan Persamaan `(3.7)` mengikuti fungsi maksimasi `composite_rerank_score` ($w_{\mathrm{audio}} \mathrm{Sim}_{\mathrm{audio}} + w_{\mathrm{traj}} \mathrm{Sim}_{\mathrm{traj}} - w_{\mathrm{bjc}} \mathcal{BJC}$).
  - Perbarui deskripsi rentang segmen intro/outro (6 timestamp: 15,0–17,5 s dan 42,0–44,5 s) serta nama direktori kode aktual (`baseline_gaur/src/` dan `proposed_trajectory/src/`).
- [ ] **S1-03** Sinkronisasi kode `EXPERIMENT/Code/proposed_trajectory/src/trajectory_extractor.py` *(Sen, 14 Des)*
  - Terapkan *moving average filter* 1D jendela 3-timestamp sesuai Persamaan `(3.2)` pada 60 timestamp stabil.
  - Seragamkan `INTRO_COLS` menjadi 6 kolom (`15000ms` sampai `17500ms`) agar simetris dengan `OUTRO_COLS`.
  - Jalankan `python EXPERIMENT/Code/proposed_trajectory/experiments/smoke_test.py` dan pastikan hasil komparasi Baseline vs Ablation OFF vs Trajectory ON berjalan tanpa error.

### Blok 2: Persiapan & Eksekusi Bimbingan #1 (15–16 Des 2026)
- [ ] **S1-04** Pengiriman Draf H-1 & Permohonan Asistensi *(Sel, 15 Des — H-1 Bimbingan)*
  - Kompilasi `thesis.pdf` sementara; unggah draf Bab I + Bab III + Kartu Kendali ke folder Drive Dosen Pembimbing.
  - Kirim email H-1 ke `hafiz.budi@if.itera.ac.id` mengikuti format [[05-Mekanisme-dan-Persiapan-Email-Asistensi]] (konfirmasi jam negosiasi Desember).
- [ ] **S1-05** **Bimbingan #1** bersama Pak Hafiz *(Rab, 16 Des, 14.00–15.30 WIB atau slot negosiasi)*
  - Agenda: Validasi judul final, urgensi masalah, 3 Rumusan Masalah Bab I, dan kesepakatan formulasi Tahap 2 Bab III.
  - Luaran: Catat seluruh arahan di [[01-Notulensi-Bimbingan]] dan ajukan centang pertemuan #1 di TASYS / [[03-Tracker-Prasyarat-Sempro]].

### Blok 3: Tindak Lanjut Revisi Bimbingan #1 (17–21 Des 2026)
- [ ] **S1-06** Eksekusi revisi hasil Bimbingan #1 pada `chapter-1.tex` dan `chapter-3.tex` *(Kam–Jum, 17–18 Des)*
- [ ] **S1-07** Lakukan **commit Git berkala** pada repositori naskah & kode, serta buat **kerangka pendalaman Bab II** (`chapter-2.tex`) sebagai persiapan langsung masuk Sprint S2 *(Sen, 21 Des)*.

---

## 🗓️ Alokasi Harian Ringkas

| Tanggal | Fokus Utama (4–5 Jam/Hari) | Deliverable Harian |
| :--- | :--- | :--- |
| **Sab 12 Des** | Audit `chapter-1.tex` + perbaiki `chapter-3.tex` | `chapter-1.tex` & `chapter-3.tex` bersih |
| **Min 13 Des** | Verifikasi `chapter-3.tex` + cek sitasi & compile PDF | `thesis.pdf` kompilasi 0 error |
| **Sen 14 Des** | Update `trajectory_extractor.py` + uji `smoke_test.py` | Log output smoke test terverifikasi |
| **Sel 15 Des** | Upload GDrive + kirim email asistensi H-1 ke Pak Hafiz | Email terkirim + link Drive aktif |
| **Rab 16 Des** | **Bimbingan #1** + catat notulensi + input TASYS | Notulensi Bimbingan #1 tersimpan |
| **Kam–Jum 17–18 Des** | Terapkan revisi Bimbingan #1 di Bab I & Bab III | Perubahan ter-commit di Git |
| **Sen 21 Des** | Audit prasyarat Bab II & pemetaan 21+ paper di `references.bib` | Daftar gap & sintesis Bab II siap ditulis |

---

## 🏁 Definition of Done (DoD) Sprint S1
1. `chapter-1.tex` dan `chapter-3.tex` konsisten 100% dengan `trajectory_extractor.py` dan `trajectory_alignment.py`.
2. `smoke_test.py` dan kompilasi `thesis.pdf` berjalan tanpa error.
3. Minimal 1 log Bimbingan #1 tercatat resmi di [[01-Notulensi-Bimbingan]] dan diajukan di TASYS.
