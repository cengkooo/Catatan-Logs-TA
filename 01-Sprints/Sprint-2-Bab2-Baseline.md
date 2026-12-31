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
updated: 2027-01-01
---

# 🔬 Sprint S2 (Fase A): Reschedule Padat 7 Hari (28 Des 2026 sampai 4 Jan 2027)

> [!info] Re-baseline 27 Desember 2026 (Pasca Bimbingan #1)
> - **Bimbingan #1 sudah selesai** (Rabu, 16 Des 2026): Pak Hafiz mendukung penuh, dataset DEAM aman dipakai, target Sempro Februari 2027 disetujui, dan bimbingan bisa daring maupun luring.
> - **Rabu, 30 Des 2026 diliburkan** dari bimbingan karena masa libur akhir tahun; **Bimbingan #2** digeser ke **Rabu, 6 Januari 2027**.
> - **Kondisi laptop aktif (`redmibook-cpu`, i3-1115G4 CPU):** fokus pada setup ringan (`uv`, `ffmpeg`, Python 3.11, `ruff`, `pytest`), perbaikan prasyarat kode, perombakan Bab I–III, audit rasio sitasi, `metadata.tex`, dan Slide Sempro v1. Komputasi berat tetap untuk `pc-5060ti` atau Colab.
> - **Sinkronisasi 1 Jan 2027 WIB (dari log 30–31 Des 2026):** QA Simulasi Sidang Bab I sudah **23/23 selesai** (`0272a0f` & `42475a8`), 6 rujukan klasik dimodernisasi ke `batch_10` (`peres2026effect`, `ferrando2025likert`, `elmawazini2026spearman`, `ji2026assumption`, `lin2025tukey`, `halder2024enhancing`), backend berpindah ke **`Biber 2.22`**, dan `40_UU-27-2022` + `STUDI LITERATUR` (3 tab) sudah sinkron. **Penting:** per `2027-01-01 03:05 WIB`, remote `origin/TA-123140205-Latex` masih di `871f0d1` — *push* commit 31 Des dari laptop lalu `git pull` sebelum menyunting `chapter-2.tex`.
> - **Rencana Induk:** [[Roadmap-Sempro]] · [[Master-Dashboard]]

- **Status:** `IN PROGRESS`
- **Window:** Senin, 28 Desember 2026 sampai Senin, 4 Januari 2027
- **Kapasitas Kerja:** 4–5 jam/hari (31 Des pagi & 1 Jan siang dibuat ringan)
- **Target Luaran:** Environment `redmibook-cpu` siap, kode prasyarat beres, Bab I–III terombak (`thesis.pdf`, `Biber 2.22`, 0 error, 0 `[?]`, rasio **Tabel 5.9 `2022–2026`: `38/64 (59,4%, LULUS)`** & **Subbab 8.7 `2024–2026`: `28/64 (43,8%, Q4)`**), form `administrasi-ta/out/*.pdf` terisi data asli, dan `sempro_slides.pdf` v1 siap kirim Selasa 5 Jan 2027.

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
- [x] **P2-A** Rombak `chapters/chapter-1.tex` *(08:30–11:00)* — *Diverifikasi 30 Des 2026; seluruh **23/23 temuan QA Simulasi Sidang Bab I** ditutup 31 Des 2026 (`0272a0f` & `42475a8`, belum ter-push ke remote per 1 Jan 2027).*
  - Tajamkan alur: urgensi industri → kelemahan struktural dataset statis DMDD → gap riset satu kalimat → 3 rumusan masalah, tujuan, dan batasan.
  - Pastikan angka DEAM konsisten dengan `chapter-1.tex` (`42475a8`) beserta penyebut populasi (`seluruh 1.802 klip`) dan catatan *near-axis*.
- [x] **P2-B** Audit & perbaiki rasio sitasi di `references.bib` *(13:30–15:30)* — *Selesai + Opsi 2 (30 Des) + Modernisasi `batch_10` & 2 buku penuh (31 Des 2026).*
  - **Hasil akhir `references.bib` / Tab 3 SPS (31 Des 2026):** `64` referensi aktif (`0` warning/missing, **`Biber 2.22`**, DOI **`55/64 = 85,9%`**), 6 rujukan klasik diganti (`lin2025tukey`, `peres2026effect`, `ferrando2025likert`, `elmawazini2026spearman`, `halder2024enhancing`, `ji2026assumption`), `muller2015fundamentals` & `ricci2011recommender` penuh, serta `40_UU-27-2022` `pass`.
  - **Dua rasio kebaruan terpisah (SOP Bagian 8):** `2022–2026 = 38/64 (59,4%)` (**LULUS Tabel 5.9**); `2024–2026 = 28/64 (43,8%)` (konflik aturan `70%` Subbab 8.7 vs `50%` Tabel 5.9 dieskalasi ke **Q4** pada Bimbingan #2, 6 Jan 2027).

### Hari 3 — Rab, 30 Des 2026: Rombak Bab II *(pengganti slot bimbingan libur; direvisi 1 Jan 2027)*
- [ ] **P3-A** Perdalam Subbab `2.1 Landasan Teori` di `chapter-2.tex` *(~160 mnt; lihat [[2026-12-30 [TA S2] Padat-3A - Rombak Bab II Bagian 2.1 (Landasan Teori)]])*
  - **Fase 0 wajib:** *push* `0272a0f` & `42475a8` dari laptop → `git pull` → kunci 4 kontrak Bab I (angka EDA DEAM, nama model ke-3, status `Q1→Q2`, glosarium 8 istilah baku).
  - Tajamkan Russell (pembeda *emosi/mood/afektif*, batas domain `belaref2026`), dinamika temporal/kebocoran, `2.1.3` (`mcfee2015librosa`, `panda2023audio`, `muller2015fundamentals`, **tabel Librosa vs MERT vs HuBERT**), REMAST + `montecchio2020`, `2.1.5` (`ricci2011`, rujukan `batch_10` tanpa salah atribusi `ji2026`), serta `2.1.6` (alasan KNN `halder2024`, cakupan akurat `deldjoo2024`/`wilkins2025`, **ilustrasi hipotetis *Boundary Jump***), lulus 5 aturan `-nya` & `Biber 2.22`.
- [ ] **P3-B** Sintesis kritis `Tabel 2.1` & Kerangka Pemikiran *(~135 mnt; lihat [[2026-12-30 [TA S2] Padat-3B - Sintesis Kritis Tabel 2.1 & Kerangka Pemikiran Bab II]])*
  - Kelompokkan `20` studi ke **Klaster A / B / C** dengan **sub-header halus**, tulis ulang `2.2.1` (3 klaster → 3 lapis *gap*, pisahkan EDA lokal DEAM, tanpa `"2 Hz"` absolut / `"belum pernah"`) + **matriks *gap* mini `3 × 4`**, dan poles `2.3`/`fig:kerangka-pemikiran` (tanpa `"krusial"`, `GPU`, `Task 2` mentah; selaras 3 model, `Q1→Q2`, *pilot* `N = 30`, 2 tingkat Likert, `peres2026`/`elmawazini2026`/`ji2026`). *(Item `daikoku` `cukup/fair`, `Penelitian Ini` non-prematur, dan hapus `GPU` cukup verifikasi pasca-pull.)*

### Hari 4 — Kam, 31 Des 2026 *(Ringan)*: Poles Bab III
- [ ] **P4** Rombak & rapikan `chapters/chapter-3.tex` *(08:30–11:00; sore bebas malam tahun baru)*
  - Rapikan narasi metodologi, definisi variabel persamaan, skenario 540 run, Uji Ablasi, *Blind A/B*, dan *Threats to Validity*.

### Hari 5 — Jum, 1 Jan 2027 *(Ringan)*: Administrasi & Abstrak
- [ ] **P5** Lengkapi `administrasi-ta/metadata.tex`, `abstract-id.tex` & build form *(13:30–15:00; pagi bebas Tahun Baru)*
  - Isi identitas asli, judul final, NIP/nama dosen, lalu jalankan `administrasi-ta/build.ps1`.

### Hari 6 — Sab, 2 Jan 2027: Kompilasi `thesis.pdf` & Sinkron Slide Sempro v1
- [ ] **P6-A** Kompilasi & audit UNESCO `thesis.pdf` *(08:30–11:00)*
  - Jalankan `xelatex → biber → xelatex × 2` (`Biber 2.22`); pastikan 0 error, 0 sitasi `[?]`, ukuran `15,5 x 23 cm`, margin 2/2/2/2,5 cm, TNR 11 pt, spasi 1,5, bersihkan `thesis.equ`, serta cek ulang rasio ganda (`Tabel 5.9: 59,4%` vs `Subbab 8.7: 43,8%` untuk Q4).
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
2. `thesis.pdf` v1 (Bab I–III utuh) terkompilasi bersih via `Biber 2.22` dengan 0 error, 0 `[?]`, **Tabel 5.9 (`2022–2026`) ≥ 50%** (`38/64 = 59,4%`), dan isu **Subbab 8.7 (`2024–2026`)** tercatat di Q4.
3. Seluruh PDF administrasi di `administrasi-ta/out/` terisi identitas asli dan siap cetak.
4. `Slides/01-Sempro/sempro_slides.pdf` v1 siap dibawa ke **Bimbingan #2 (Rabu, 6 Jan 2027)**.
