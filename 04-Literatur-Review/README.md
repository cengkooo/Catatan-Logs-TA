---
title: "Pusat Studi Literatur & Matriks Riset (04-Literatur-Review)"
tags:
  - literatur
  - index
  - matriks-sintesis
  - state-of-the-art
date: 2026-12-31
---

# Pusat Studi Literatur & Matriks Riset (04-Literatur-Review)

Direktori ini disinkronkan dengan folder `referensi/` (**71 berkas PDF**: `01_` sampai `71_`, **70 aktif** + `21_` arsip `archived_skip`), `referensi/highlighted/` (**60 PDF `pass`**), dan naskah LaTeX (`proposal-penelitian-andryano-123140205/references.bib`: **64 sitasi aktif** per 31 Desember 2026).

> **Acuan wajib bedah paper & highlight 5 warna:** [[08-SOP-Peraturan-Workflow-Bedah-Paper-dan-Highlight]] (output tunggal di `referensi/highlighted/`, validator `scripts/validate_paper_highlights.py`).
> **Sinkronisasi Terakhir:** 31 Desember 2026 (selaras dengan Google Sheet `STUDI LITERATUR` Tab 1 sampai 3)
> **Distribusi catatan di `Papers/` (63 berkas: 61 PDF + `00a`/`00b`):**
> - **Tier 1 (`01-Tier-1-Core-Foundation/`):** 8 catatan PDF + `00a`/`00b` (**10 berkas**)
> - **Tier 2 (`02-Tier-2-Methodological-Benchmarks/`):** 18 lama + 7 Batch 9 (`45_` sampai `51_`) + 8 Batch 10 (`52, 53, 66` sampai `71`) (**33 berkas**)
> - **Tier 3 (`03-Tier-3-Contextual-Auxiliary/`):** 18 lama (termasuk `21_` arsip) + 2 Batch 10 (`54, 57`) (**20 berkas**)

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
├── Papers/                                 ◄── Tersinkronisasi dengan referensi/ (01-54, 57, 66-71; 10 pending)
│   ├── 01-Tier-1-Core-Foundation/          ◄── 00a, 00b + 01-06, 26, 41 (10 berkas)
│   ├── 02-Tier-2-Methodological-Benchmarks/◄── 07-13, 22-25, 27, 29, 31, 33, 34, 40, 44-53, 66-71 (33 berkas)
│   └── 03-Tier-3-Contextual-Auxiliary/     ◄── 14-21, 28, 30, 32, 35-39, 42, 43, 54, 57 (20 berkas)
│
├── jurnal as md/                           ◄── Transkripsi Markdown (01–21)
└── README.md                               ◄── Indeks navigasi (berkas ini)
```

---

## Klasifikasi & Filterisasi 71 Berkas `referensi/`

### Tier 1 — Core Foundation & Baseline Acuan (8 PDF + `00a`/`00b`)
Inti teori, dataset DEAM, model acuan KNN, audit kebocoran data, koherensi playlist, dan *reaction lag* anotator:
- `01` Gaur (2023) · `02` Aljanaki et al. (2017) · `03` Russell (1980) · `04` (`08_` PDF) Wen et al. (2026) · `05` (`15_` PDF) Schweiger et al. (2025) · `06` (`05_` PDF) Bontempelli et al. (2022)
- **Sudah aktif di `.bib`:** `26` Mariooryad & Busso (2015, `mariooryad2015correcting`) · `41` Soleymani et al. (2013, `soleymani20131000songs`)

### Tier 2 — Methodological Benchmarks, Standards & Core Books (26 PDF `pass`)
Metodologi evaluasi, *foundation model*, *soft transition*, uji ablasi, standar *listening test*, regulasi etika, dan buku teks fitur audio:
- `07` (`06_` PDF) Eerola & Anderson (2026) · `08` (`07_` PDF) Li et al. / MERT (2024) · `09` Kang & Herremans (2025) · `10` (`12_` PDF) Thomé et al. (2022) · `11` (`13_` PDF) Daikoku et al. (2022) · `12` (`14_` PDF) Tomasi et al. (2023) · `13` (`16_` PDF) Cardoso et al. (2011) · `22` Wang et al. / REMAST (2024) · `23` Belaref et al. (2026) · `24` Meyes et al. (2019) · `25` Bendada et al. (2023)
- **Sudah aktif di `.bib` / Pendamping:** `27` Jolliffe & Cadima (2016) · `29` ITU-R BS.1116-3 (2015) · `31` Lee et al. (2021) · `33` Liyanarachchi et al. (2025) · `34` Montecchio et al. (2020) · `40` UU RI No. 27 Tahun 2022 (**✅ sumber resmi 50 hal. & highlight ulang `pass`, 30 Des 2026**) · `44` Lerch (2012, *edisi ke-1, belum masuk `.bib`*)
- **Batch 9 (`2024 sampai 2026`, sudah aktif di `.bib`):** `45` Wilkins et al. (2025) · `46` Zeng et al. (2026) · `47` Zhang et al. (2025) · `48` Dai et al. (2026) · `49` Deldjoo et al. (2024) · `50` Tran et al. (2025) · `51` Delcluze et al. (2025)
- **Batch 10 (aktif di `.bib`, `pass`):** `52` Aziz et al. (2025) · `53` Panda et al. (2023, PDF lokal Early Access 2020) · `66` Lin et al. (2025) · `67` Peres (2026) · `68` Ferrando et al. (2025) · `69` Elmawazini et al. (2026) · `70` Halder et al. (2024) · `71` Ji et al. (2026)

### Tier 3 — Contextual, Auxiliary & Toolchain (20 PDF `pass`/arsip)
Konteks dataset/metode pendamping, paper primer *toolchain* Python, dan dasar fitur klasik:
- `14` (`04_` PDF) Delbouys et al. (2018) · `15` (`10_` PDF) Liu et al. (2024) · `16` (`11_` PDF) Pyrovolakis et al. (2022) · `17` Defferrard et al. / FMA (2017) · `18` Yang et al. (2007) · `19` Sun (2025) · `20` Abdalla et al. (2024)
- **Arsip / Dilewati (`archived_skip`):** `21` Divekar & Durrett (2023, *dihapus dari `references.bib`*) · **Pendamping belum di `.bib`:** `28` Brost et al. / MSSD (2019) · `30` ITU-R BS.1534-3 / MUSHRA (2015)
- **Baru disinkronkan (Toolchain & Fitur Klasik):** `32` librosa (2015) · `35` NumPy (2020) · `36` pandas (2010) · `37` PyTorch (2019) · `38` SciPy (2020) · `39` scikit-learn (2011) · `42` Logan (2000, *belum masuk `.bib`*) · `43` Scheirer (1998, *belum masuk `.bib`*)
- **Batch 10 (statistik klasik, aktif di `.bib`, `pass`):** `54` Kwak & Kim (2017, `kwak2017central`) · `57` Yeo & Johnson (2000, `yeo2000new`)

### Belum Di-highlight / Belum Dicatat di `_logs/` (10 PDF aktif: `55, 56, 58` sampai `65`)
- **Aktif di `.bib` (PDF penuh):** `55` Knees & Schedl (2016, `knees2016music`) · `56` Bertin-Mahieux et al. (2011, `bertinmahieux2011msd`) · `63` Ricci et al. (2011, `ricci2011recommender`, Ed. 1) · `64` Müller (2015, `muller2015fundamentals`, Ed. 1, 52,9 MB)
- **Parsial / Erratum saja:** `62` Yang & Chen (2011, `yang2011music`, preview Bab 1 dan daftar pustaka) · `65` ITU-T H.870 Erratum 1 (2019, `whoitu2022h870`, bukan standar penuh 2022)
- **Di luar `.bib`:** `58` Cover & Hart (1967) · `59` Cronbach (1951) · `60` Yang & Chen (2012) · `61` Kambaiahgari & Uma Rao (2021, preprint)

> **Catatan:** Sumber aktif di `references.bib` tanpa berkas PDF lokal meliputi `gaur2024smooth`, `ifpi2025global`, dan `spotify2024webapi` (ditambah 2 berkas parsial/erratum `62_` dan `65_`).
