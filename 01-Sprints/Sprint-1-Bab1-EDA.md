---
title: "Sprint S1 (Fase A): Finalisasi Bab I, Sinkronisasi Bab III-Kode, & Bimbingan #1"
status: "DONE"
tags:
  - sprint
  - fase-a
  - sempro
  - bab1
  - bab3
window: "2026-12-12 → 2026-12-27"
deadline: 2026-12-27
updated: 2026-12-27
---

# ⚡ Sprint S1 (Fase A): Finalisasi Bab I, Sinkronisasi Bab III-Kode, & Bimbingan #1

> [!info] Konteks & Re-baseline (11 Desember 2026)
> Sprint lama November 2026 sudah ditimpa oleh jadwal Semester 8. Aset awal yang sudah selesai (EDA DEAM 1.802 lagu, Replikasi Baseline Gaur 540 run, draf awal Bab I–III, dan PoC `smoke_test.py`) dipertahankan sebagai fondasi. Fokus 10 hari ini adalah **mengunci Bab I**, **menyelaraskan Bab III dengan kode Python**, dan **mengeksekusi Bimbingan #1**.
> - **Rencana Induk:** [[Roadmap-Sempro]] · [[Master-Dashboard]]

- **Status:** `DONE` *(carry-over yang tersisa dipindahkan ke Sprint Padat 7 Hari di [[Sprint-2-Bab2-Baseline]])*
- **Window:** Sabtu, 12 Desember sampai Senin, 21 Desember 2026
- **Kapasitas Kerja:** 4–5 jam/hari (tanpa beban mata kuliah lain)
- **Target Luaran:** `chapter-1.tex` terkunci substansi, `chapter-3.tex` sinkron dengan `trajectory_extractor.py` & `trajectory_alignment.py`, `smoke_test.py` lulus, dan **Bimbingan #1** tercatat di TASYS.

---

## ✅ Fondasi yang Sudah Tercapai (Carry-Over Terverifikasi)

- [x] **F-01** EDA DEAM (1.802 klip, distribusi kuadran Q1=594, Q2=229, Q3=742, Q4=237, 98,11% trek bergeser internal)
- [x] **F-02** Replikasi Penuh Baseline Gaur & Donnelly (540 batch run di `EXPERIMENT/Code/baseline_gaur/`)
- [x] **F-03** Draf Awal Bab I (`chapters/chapter-1.tex`, 92 baris, 16 Pilar) & Landasan Toulmin (`Matriks-Sintesis.md`)
- [x] **F-04** Modul Awal PoC `EXPERIMENT/Code/proposed_trajectory/` + `smoke_test.py`
- [x] **S1-02 (sinkronisasi teknis)** `chapter-3.tex` sudah bersih dari salah tulis `90 timestamp` (diperbarui 11 Des 2026)
- [x] **S1-03 (ekstraktor)** `trajectory_extractor.py` sudah memakai 60 timestamp stabil (`15000ms`–`44500ms`), `INTRO_COLS`/`OUTRO_COLS` simetris 6 kolom, dan *moving average* jendela 3 timestamp
- [x] **S1-05 (Bimbingan #1)** Selesai **Rabu, 16 Desember 2026**: dukungan penuh Pak Hafiz, dataset DEAM aman dipakai, target Sempro Februari 2027, dan bimbingan daring/luring dibuka. Log di [[01-Notulensi-Bimbingan]].

> [!note] Carry-Over ke [[Sprint-2-Bab2-Baseline]] (Reschedule 28 Des 2026 – 3 Jan 2027)
> Audit & perombakan kualitas penulisan `chapter-1.tex`, `chapter-2.tex`, dan `chapter-3.tex`, audit rasio sitasi 2024–2027 (36% → ≥70%), serta perbaikan prasyarat kode (`redmibook-cpu`, `deam_loader.py`, `utils_cuda.py`) digabungkan ke **Sprint Padat 7 Hari**.

---

## 🎯 Checklist Eksekusi Detail Sprint S1

### Blok 1: Persiapan Pertemuan, Audit Bab I & Sinkronisasi Bab III terhadap Kode (12–15 Des 2026)
- [ ] **S1-00** Persiapan & Pertemuan Negosiasi bersama Pak Hafiz *(Sab, 12 Des: `13:30–14:45` persiapan, `15:00–16:00` temu Pak Hafiz)*
  - Paparkan kondisi bebas MK lain/asdos, progres riil (DEAM + Baseline 540 run + PoC + draf Bab I–III), target daftar Sempro `<= 25 Jan` (sidang `Feb 2027`), dan ajukan jadwal bimbingan **Desember–Januari** (4+ pertemuan TASYS). Lihat panduan lengkap di [[06-Agenda-Pertemuan-Pak-Hafiz-2026-12-12]].
- [ ] **S1-01** Audit menyeluruh `proposal-penelitian-andryano-123140205/chapters/chapter-1.tex` *(Min, 13 Des — `08:30–11:00` reschedule dari Sab 12 Des)*
  - Verifikasi kesesuaian angka statistik DEAM, 3 Rumusan Masalah, 3 Tujuan, dan 7 Batasan dengan standar UNESCO IF ITERA (tanpa em-dash, bebas typo, cek konsistensi sitasi `\cite{...}`).
- [ ] **S1-02** Sinkronisasi `chapters/chapter-3.tex` ke arsitektur kode aktual *(Min, 13 Des `13:30–15:30` reschedule dari Sab 12 Des; kompilasi & sitasi Sel, 15 Des `08:30–10:30`)*
  - Koreksi salah tulis `90 timestamp` menjadi `60 timestamp` untuk segmen 30 detik pada laju 2 Hz (baris 56).
  - Perbarui Persamaan `(3.3)` mengikuti waypoint adaptif Gaur (`calculate_target_waypoint`) dan Persamaan `(3.7)` mengikuti fungsi maksimasi `composite_rerank_score` ($w_{\mathrm{audio}} \mathrm{Sim}_{\mathrm{audio}} + w_{\mathrm{traj}} \mathrm{Sim}_{\mathrm{traj}} - w_{\mathrm{bjc}} \mathcal{BJC}$).
  - Perbarui deskripsi rentang segmen intro/outro (6 timestamp: 15,0–17,5 s dan 42,0–44,5 s) serta nama direktori kode aktual (`baseline_gaur/src/` dan `proposed_trajectory/src/`).
- [x] **S1-03** Sinkronisasi kode `EXPERIMENT/Code/proposed_trajectory/src/trajectory_extractor.py` *(Sen, 14 Des)*
  - Terapkan *moving average filter* 1D jendela 3-timestamp sesuai Persamaan `(3.2)` pada 60 timestamp stabil.
  - Seragamkan `INTRO_COLS` menjadi 6 kolom (`15000ms` sampai `17500ms`) agar simetris dengan `OUTRO_COLS`.
  - Jalankan `python EXPERIMENT/Code/proposed_trajectory/experiments/smoke_test.py` dan pastikan hasil komparasi Baseline vs Ablation OFF vs Trajectory ON berjalan tanpa error.

### Blok 2: Persiapan & Eksekusi Bimbingan #1 (15–16 Des 2026)
- [ ] **S1-04** Pengiriman Draf H-1 & Permohonan Asistensi *(Sel, 15 Des — H-1 Bimbingan)*
  - Kompilasi `thesis.pdf` sementara; unggah draf Bab I + Bab III + Kartu Kendali ke folder Drive Dosen Pembimbing.
  - Kirim email H-1 ke `hafiz.budi@if.itera.ac.id` mengikuti format [[05-Mekanisme-dan-Persiapan-Email-Asistensi]] (konfirmasi jam negosiasi Desember).
- [x] **S1-05** **Bimbingan #1** bersama Pak Hafiz *(Rab, 16 Des, 14.00–15.30 WIB atau slot negosiasi)*
  - Agenda: Validasi judul final, urgensi masalah, 3 Rumusan Masalah Bab I, dan kesepakatan formulasi Tahap 2 Bab III.
  - Luaran: Catat seluruh arahan di [[01-Notulensi-Bimbingan]] dan ajukan centang pertemuan #1 di TASYS / [[03-Tracker-Prasyarat-Sempro]].

### Blok 3: Tindak Lanjut Revisi Bimbingan #1 (17–21 Des 2026)
- [ ] **S1-06** Eksekusi revisi hasil Bimbingan #1 pada `chapter-1.tex` dan `chapter-3.tex` *(Kam–Jum, 17–18 Des)*
- [ ] **S1-07** Lakukan **commit Git berkala** pada repositori naskah & kode, serta buat **kerangka pendalaman Bab II** (`chapter-2.tex`) sebagai persiapan langsung masuk Sprint S2 *(Sen, 21 Des)*.

---

## 🗓️ Alokasi Harian Ringkas

| Tanggal | Blok Jam (WIB) | Agenda Spesifik (Sinkron Google Calendar) | Deliverable Harian |
| :--- | :---: | :--- | :--- |
| **Sab 12 Des** | `13:30–14:45` | `[TA S1] S1-00:` Persiapan poin komunikasi pertemuan Pak Hafiz | Lembar poin komunikasi siap |
| **Sab 12 Des** | `15:00–16:00` | **`[BIMBINGAN #0]` Pertemuan Pak Hafiz (Kondisi TA, Sempro Feb, Jadwal Des–Jan)** | Slot bimbingan Des–Jan disepakati |
| **Min 13 Des** | `08:30–11:00` | `[TA S1] S1-01:` Audit final draf Bab I (`chapter-1.tex`) *(reschedule Sab)* | `chapter-1.tex` tervalidasi |
| **Min 13 Des** | `13:30–15:30` | `[TA S1] S1-02:` Review konsistensi Bab III, rumus, & tata tulis UNESCO *(reschedule Sab)* | `chapter-3.tex` bersih |
| **Sen 14 Des** | `08:30–11:00` | `[TA S1] S1-03:` Verifikasi pipeline PoC (`smoke_test.py`) & log | Log output smoke test |
| **Sen 14 Des** | `13:30–15:30` | `[TA S1] S1-03b:` Kemas bahan konsultasi (Drive + Kartu Kendali) | Link Drive & PDF siap |
| **Sel 15 Des** | `08:30–10:30` | `[TA S1] S1-02b:` Verifikasi sitasi & kompilasi `thesis.pdf` *(reschedule Min)* | `thesis.pdf` 0 error |
| **Sel 15 Des** | `13:00–13:30` | `[BIMBINGAN H-1]` Kirim email & draf Bab I+III ke Pak Hafiz | Email asistensi terkirim |
| **Rab 16 Des** | `14:00–15:30` | **`[BIMBINGAN #1]` Validasi Bab I & Kesepakatan Formulasi Bab III** | Notulensi + input TASYS |
| **Kam 17 Des** | `08:30–11:00` | `[TA S1] S1-06a:` Eksekusi revisi Bimbingan #1 pada Bab I | `chapter-1.tex` direvisi |
| **Jum 18 Des** | `08:30–11:00` | `[TA S1] S1-06b:` Eksekusi revisi Bimbingan #1 pada Bab III | `chapter-3.tex` direvisi |
| **Sen 21 Des** | `08:30–11:00` | `[TA S1] S1-07:` Commit Git berkala & pemetaan kerangka Bab II | Daftar gap & kerangka Bab II |

---

## 🏁 Definition of Done (DoD) Sprint S1
1. `chapter-1.tex` dan `chapter-3.tex` konsisten 100% dengan `trajectory_extractor.py` dan `trajectory_alignment.py`.
2. `smoke_test.py` dan kompilasi `thesis.pdf` berjalan tanpa error.
3. Minimal 1 log Bimbingan #1 tercatat resmi di [[01-Notulensi-Bimbingan]] dan diajukan di TASYS.
