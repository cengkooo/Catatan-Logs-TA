---
title: "Pusat Studi Literatur & Matriks Riset (04-Literatur-Review)"
tags:
  - literatur
  - index
  - matriks-sintesis
  - state-of-the-art
date: 2026-12-30
---

# Pusat Studi Literatur & Matriks Riset (04-Literatur-Review)

Direktori ini disinkronkan dengan folder `referensi/` (**51 berkas PDF**: `01_` sampai `51_`, 50 aktif + `21_` arsip `archived_skip`) dan naskah LaTeX (`proposal-penelitian-andryano-123140205/references.bib`: **64 sitasi aktif** per 30 Desember 2026).

> **Acuan wajib bedah paper & highlight 5 warna:** [[08-SOP-Peraturan-Workflow-Bedah-Paper-dan-Highlight]] (output tunggal di `referensi/highlighted/`, validator `scripts/validate_paper_highlights.py`).
> **Sinkronisasi Terakhir:** 30 Desember 2026
> **Distribusi PDF di `Papers/` (target 53 berkas: 51 PDF + `00a`/`00b`):**
> - **Tier 1 (`01-Tier-1-Core-Foundation/`):** 8 catatan PDF + `00a`/`00b` (10 berkas)
> - **Tier 2 (`02-Tier-2-Methodological-Benchmarks/`):** 18 catatan PDF lama + **7 catatan baru `45_` sampai `51_`** (25 berkas)
> - **Tier 3 (`03-Tier-3-Contextual-Auxiliary/`):** 18 catatan PDF *(termasuk `21-Divekar2023` berstatus arsip/dihapus dari `.bib`)*

---

## Struktur Modul Literatur

```text
04-Literatur-Review/
│
├── Matriks-Sintesis.md                     ◄── Pusat rekap & sintesis 3 Tier
├── Kamus-Notasi-Glosarium.md               ◄── Kamus notasi matematika & simbol
├── Spreadsheet-Studi-Literatur.md          ◄── Pemetaan matriks literatur & metrik
├── Spreadsheet-Penjelasan-Dataset.md       ◄── Rincian statistik DEAM, DMDD, FMA
├── Rencana-Penguatan-Latar-Belakang-...md  ◄── Argumen & bukti empiris Bab 1
│
├── Papers/                                 ◄── Tersinkronisasi 1:1 dengan referensi/ (01–44)
│   ├── 01-Tier-1-Core-Foundation/          ◄── 00a, 00b + 01–06, 26, 41
│   ├── 02-Tier-2-Methodological-Benchmarks/◄── 07–13, 22–25, 27, 29, 31, 33, 34, 40, 44
│   └── 03-Tier-3-Contextual-Auxiliary/     ◄── 14–21, 28, 30, 32, 35–39, 42, 43
│
├── jurnal as md/                           ◄── Transkripsi Markdown (01–21)
└── README.md                               ◄── Indeks navigasi (berkas ini)
```

---

## Klasifikasi & Filterisasi 51 Berkas `referensi/`

### Tier 1 — Core Foundation & Baseline Acuan (8 PDF + `00a`/`00b`)
Inti teori, dataset DEAM, model acuan KNN, audit kebocoran data, koherensi playlist, dan *reaction lag* anotator:
- `01` Gaur (2023) · `02` Aljanaki et al. (2017) · `03` Russell (1980) · `04` (`08_` PDF) Wen et al. (2026) · `05` (`15_` PDF) Schweiger et al. (2025) · `06` (`05_` PDF) Bontempelli et al. (2022)
- **Sudah aktif di `.bib`:** `26` Mariooryad & Busso (2015, `mariooryad2015correcting`) · `41` Soleymani et al. (2013, `soleymani20131000songs`)

### Tier 2 — Methodological Benchmarks, Standards & Core Books (18 PDF)
Metodologi evaluasi, *foundation model*, *soft transition*, uji ablasi, standar *listening test*, regulasi etika, dan buku teks fitur audio:
- `07` (`06_` PDF) Eerola & Anderson (2026) · `08` (`07_` PDF) Li et al. / MERT (2024) · `09` Kang & Herremans (2025) · `10` (`12_` PDF) Thomé et al. (2022) · `11` (`13_` PDF) Daikoku et al. (2022) · `12` (`14_` PDF) Tomasi et al. (2023) · `13` (`16_` PDF) Cardoso et al. (2011) · `22` Wang et al. / REMAST (2024) · `23` Belaref et al. (2026) · `24` Meyes et al. (2019) · `25` Bendada et al. (2023)
- **Sudah aktif di `.bib` / Pendamping:** `27` Jolliffe & Cadima (2016) · `29` ITU-R BS.1116-3 (2015) · `31` Lee et al. (2021) · `33` Liyanarachchi et al. (2025) · `34` Montecchio et al. (2020) · `40` UU RI No. 27 Tahun 2022 (**⚠️ `wrong_source_pdf`: berkas lokal berisi peraturan cuti Bakamla RI, wajib ganti dari JDIH**) · `44` Lerch (2012, *edisi ke-1, belum masuk `.bib`*)
- **Batch 9 (`2024 sampai 2026`, sudah aktif di `.bib`):** `45` Wilkins et al. (2025) · `46` Zeng et al. (2026) · `47` Zhang et al. (2025) · `48` Dai et al. (2026) · `49` Deldjoo et al. (2024) · `50` Tran et al. (2025) · `51` Delcluze et al. (2025)

### Tier 3 — Contextual, Auxiliary & Toolchain (18 PDF)
Konteks dataset/metode pendamping, paper primer *toolchain* Python, dan dasar fitur klasik:
- `14` (`04_` PDF) Delbouys et al. (2018) · `15` (`10_` PDF) Liu et al. (2024) · `16` (`11_` PDF) Pyrovolakis et al. (2022) · `17` Defferrard et al. / FMA (2017) · `18` Yang et al. (2007) · `19` Sun (2025) · `20` Abdalla et al. (2024)
- **Arsip / Dilewati (`archived_skip`):** `21` Divekar & Durrett (2023, *dihapus dari `references.bib`*) · **Pendamping belum di `.bib`:** `28` Brost et al. / MSSD (2019) · `30` ITU-R BS.1534-3 / MUSHRA (2015)
- **Baru disinkronkan (Toolchain & Fitur Klasik):** `32` librosa (2015) · `35` NumPy (2020) · `36` pandas (2010) · `37` PyTorch (2019) · `38` SciPy (2020) · `39` scikit-learn (2011) · `42` Logan (2000, *belum masuk `.bib`*) · `43` Scheirer (1998, *belum masuk `.bib`*)

> **Catatan:** Sumber di `references.bib` yang berformat buku/paper klasik tanpa berkas PDF lokal (seperti `wilcoxon1945individual`, `cronbach1951coefficient`, `spearman1904proof`, `likert1932technique`, `yang2011music`, `muller2021fundamentals`, `knees2016music`, `ricci2022recommender`, `panda2023audio`, `ifpi2025global`) tetap aktif disitasi di naskah.
