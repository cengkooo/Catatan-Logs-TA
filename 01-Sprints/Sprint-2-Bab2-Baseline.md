---
title: "Sprint S2 (Fase A): Reschedule Padat 7 Hari (Env CPU, Rombak Bab I–III, Sitasi ≥70%, Slide v1)"
status: "IN PROGRESS"
tags:
  - sprint
  - fase-a
  - sempro
  - bab1
  - bab2
  - bab3
  - slides
window: "2026-12-28 → 2027-01-04"
deadline: 2027-01-04
updated: 2026-12-30
---

# 🔬 Sprint S2 (Fase A): Reschedule Padat 7 Hari (28 Des 2026 sampai 4 Jan 2027)

> [!info] Re-baseline 27 Desember 2026 (Pasca Bimbingan #1)
> - **Bimbingan #1 sudah selesai** (Rabu, 16 Des 2026): Pak Hafiz mendukung penuh, dataset DEAM aman dipakai, target Sempro Februari 2027 disetujui, dan bimbingan bisa daring maupun luring.
> - **Rabu, 30 Des 2026 diliburkan** dari bimbingan karena masa libur akhir tahun; **Bimbingan #2** digeser ke **Rabu, 6 Januari 2027**.
> - **Kondisi laptop aktif (`redmibook-cpu`, i3-1115G4 CPU):** fokus pada setup ringan (`uv`, `ffmpeg`, Python 3.11, `ruff`, `pytest`), perbaikan prasyarat kode, perombakan Bab I–III, audit rasio sitasi, `metadata.tex`, dan Slide Sempro v1. Komputasi berat tetap untuk `pc-5060ti` atau Colab.
> - **Rencana Induk:** [[Roadmap-Sempro]] · [[Master-Dashboard]]

- **Status:** `IN PROGRESS`
- **Window:** Senin, 28 Desember 2026 sampai Senin, 4 Januari 2027
- **Kapasitas Kerja:** 4–5 jam/hari (31 Des pagi & 1 Jan siang dibuat ringan)
- **Target Luaran:** Environment `redmibook-cpu` siap, kode prasyarat beres, Bab I–III terombak (`thesis.pdf`, 0 error, 0 `[?]`, rasio sitasi 2024–2027 menuju ≥70%), form `administrasi-ta/out/*.pdf` terisi data asli, dan `sempro_slides.pdf` v1 siap kirim Selasa 5 Jan 2027.

---

## 🎯 Checklist Eksekusi Padat 7 Hari (28 Des 2026 – 3 Jan 2027)

### Hari 1 — Sen, 28 Des 2026: Environment `redmibook-cpu` & Prasyarat Kode
- [x] **P1-A** Setup `redmibook-cpu` sesuai `EXPERIMENT/ENVIRONMENT.md` *(08:30–11:00)*
  - Pasang `uv`, `ffmpeg`, Python 3.11, venv `C:\dev\venvs\ta-experiment`, dan `.env` lokal (`ENV_NAME=redmibook-cpu`).
  - Lengkapi & pastikan pencatatan Bimbingan #1 (Rab 16 Des 2026) di [[01-Notulensi-Bimbingan]] dan input TASYS (`1/4`).
- [x] **P1-B** Perbaikan prasyarat kode `EXPERIMENT/` *(13:30–15:30)*
  - Matikan fallback sintetis diam-diam di `baseline_gaur/src/deam_loader.py` (`allow_synthetic=False`).
  - Ganti label hardcoded `[RTX 3070 Ti VRAM]` di `baseline_gaur/src/utils_cuda.py` menjadi nama GPU dinamis.
  - Tambah `.env.example`, `.gitattributes` (LF), `ruff`, `pytest`, lalu jalankan `smoke_test.py` di CPU.

### Hari 2 — Sel, 29 Des 2026: Rombak Bab I & Audit Sitasi Kritis
- [x] **P2-A** Rombak `chapters/chapter-1.tex` *(08:30–11:00)* — *Diverifikasi & lulus audit 30 Des 2026.*
  - Tajamkan alur: urgensi industri → kelemahan struktural dataset statis DMDD → gap riset satu kalimat → 3 rumusan masalah, tujuan, dan batasan.
  - Pastikan angka DEAM konsisten (`1.802` klip, `18,76%` = `338/1.802` klip berpindah kuadran pada `15,0s–44,5s`, $\Delta = 0{,}1261$).
- [x] **P2-B** Audit & perbaiki rasio sitasi di `references.bib` *(13:30–15:30)* — *Selesai + Opsi 2 (30 Des 2026).*
  - **Hasil akhir `thesis.bbl`:** `64` referensi aktif (`0` warning/missing BibTeX, DOI `51/64` = `79,7%`).
  - **Dua rasio kebaruan terpisah (SOP Bagian 8):** `2022–2026 = 33/64 (51,6%)` (**lulus Tabel 5.9**); `2024–2026 = 22/64 (34,4%)` (konflik aturan `70%` Subbab 8.7 vs `50%` Tabel 5.9 dieskalasi ke **Q4** pada Bimbingan #2, 6 Jan 2027).

### Hari 3 — Rab, 30 Des 2026: Rombak Bab II *(pengganti slot bimbingan libur)*
- [ ] **P3-A** Perdalam Subbab `2.1 Landasan Teori` di `chapter-2.tex` *(08:30–11:00)*
  - Tajamkan Russell + validasi modern, inersia temporal, fitur Librosa vs MERT/HuBERT, REMAST, dan dasar psikoakustik *Blind A/B Test*.
- [ ] **P3-B** Sintesis kritis `Tabel 2.1` & Kerangka Pemikiran *(13:30–15:30)*
  - Kelompokkan kelemahan penelitian terdahulu per klaster masalah menuju 3 lapis gap riset (bukan mengulang baris tabel), serta cek diagram TikZ `fig:kerangka-pemikiran` agar pas margin UNESCO `15,5 x 23 cm`.

### Hari 4 — Kam, 31 Des 2026 *(Ringan)*: Poles Bab III
- [ ] **P4** Rombak & rapikan `chapters/chapter-3.tex` *(08:30–11:00; sore bebas malam tahun baru)*
  - Rapikan narasi metodologi, definisi variabel persamaan, skenario 540 run, Uji Ablasi, *Blind A/B*, dan *Threats to Validity*.

### Hari 5 — Jum, 1 Jan 2027 *(Ringan)*: Administrasi & Abstrak
- [ ] **P5** Lengkapi `administrasi-ta/metadata.tex`, `abstract-id.tex` & build form *(13:30–15:00; pagi bebas Tahun Baru)*
  - Isi identitas asli, judul final, NIP/nama dosen, lalu jalankan `administrasi-ta/build.ps1`.

### Hari 6 — Sab, 2 Jan 2027: Kompilasi `thesis.pdf` & Sinkron Slide Sempro v1
- [ ] **P6-A** Kompilasi & audit UNESCO `thesis.pdf` *(08:30–11:00)*
  - Pastikan 0 error, 0 sitasi `[?]`, ukuran `15,5 x 23 cm`, margin 2/2/2/2,5 cm, TNR 11 pt, spasi 1,5, dan hitung ulang rasio sitasi ≥70%.
- [ ] **P6-B** Sinkron `Slides/01-Sempro/sempro_slides.typ` → `sempro_slides.pdf` *(13:30–15:30)*
  - Selaraskan 14–15 slide Bentuk 1 IF ITERA dengan Bab I–III terbaru, hasil PoC, dan rencana TA 2.

### Hari 7 — Min, 3 Jan 2027: Review Mandiri, Git & Upload Drive
- [ ] **P7** Review menyeluruh, commit Git & backup Drive *(08:30–11:00)*
  - Baca ulang Bab I–III dengan kacamata penguji, commit Git di semua repo aktif, dan unggah paket terbaru ke `G:\My Drive\Tugas Akhir\00_PORTAL_DOSEN_PEMBIMBING\`.

### Buffer Senin, 4 Jan 2027 (Siap Kirim H-1 Selasa 5 Jan)
- [ ] **S2-08a** Uji tampilan & finalisasi visual Slide Sempro v1 *(08:30–11:00)*
- [ ] **S2-08b** Final check tautan Drive paket H-1 **Bimbingan #2** (`thesis.pdf`, Kartu Kendali `1/4`, log `smoke_test.py`, `sempro_slides.pdf`) *(13:30–15:30)*

---

## 🏁 Definition of Done (DoD) Sprint S2
1. Environment `redmibook-cpu` siap (`uv`, `ffmpeg`, `ruff`, `pytest`, `.env`), `deam_loader.py` & `utils_cuda.py` diperbaiki, dan `smoke_test.py` lulus di CPU.
2. `thesis.pdf` v1 (Bab I–III utuh) terkompilasi bersih dengan 0 error, 0 `[?]`, dan rasio sitasi 2024–2027 mendekati/mencapai ≥70%.
3. Seluruh PDF administrasi di `administrasi-ta/out/` terisi identitas asli dan siap cetak.
4. `Slides/01-Sempro/sempro_slides.pdf` v1 siap dibawa ke **Bimbingan #2 (Rabu, 6 Jan 2027)**.
