---
title: "Rencana Komprehensif [TA S2] Padat-2B: Audit Sitasi & Perbaikan references.bib (>=70% 2024-2027)"
type: plan
date: 2026-12-30
time_wib: "00:33"
status: implemented
category: referensi-audit
topic: "Audit Sitasi & Perbaikan references.bib (Padat-2B)"
conversation_id: e2313357-b5d0-401a-9077-75acf065b3d0
source_artifact: "e2313357-b5d0-401a-9077-75acf065b3d0/padat-2b-plan.md"
daily_log: "[[2026-12-30]]"
prompt_history: "[[Prompt-2026-12-30]]"
paired_artifacts:
  - "[[BRIEF-2026-12-30-01-padat-2b-dan-opsi-2-audit-sitasi]]"
related_todolist:
  - "[[17-PLAN-FIX-REFERENCES]]"
  - "[[18-PLAN-LANJUTAN-2026-12-29-MANUAL-DAN-EKSEKUSI]]"
  - "[[2026-12-29 [TA S2] Padat-2B - Audit Sitasi & Perbaikan references.bib (min 70% 2024-2027)]]"
related_folders:
  - "proposal-penelitian-andryano-123140205/"
  - "proposal-penelitian-andryano-123140205/chapters/"
  - "proposal-penelitian-andryano-123140205/referensi/"
  - "referensi/"
  - "Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/"
  - "Catatan-Memori/Catatan-Memori-Logs/03-Bimbingan/"
related_files:
  - "proposal-penelitian-andryano-123140205/references.bib"
  - "proposal-penelitian-andryano-123140205/chapters/chapter-1.tex"
  - "proposal-penelitian-andryano-123140205/chapters/chapter-2.tex"
  - "proposal-penelitian-andryano-123140205/chapters/chapter-3.tex"
  - "proposal-penelitian-andryano-123140205/thesis.pdf"
---

> [!success] Status Realisasi (30 Desember 2026)
> Rencana ini sudah **dieksekusi penuh (`implemented`)** pada commit repo proposal **`1935c72`** (perbaikan metadata, rename 3 *citekey*, integrasi 6 referensi baru `49 -> 55`), **`5383227`** (mirror PDF `45_` sampai `48_` ke `proposal/referensi/`), dan commit vault Obsidian **`508fea8`**. Rangkuman hasil dan pengujian ada di [[BRIEF-2026-12-30-01-padat-2b-dan-opsi-2-audit-sitasi]].

---

# Rencana Komprehensif `[TA S2] Padat-2B`: Audit Sitasi & Perbaikan `references.bib` (>=70% 2024-2027)

## Goal Description

Menyelesaikan tugas kalender **`[TA S2] Padat-2B`** ([2026-12-29 Padat-2B.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/13-Calendar/03-Sprint-Fase-A-Sempro/2026-12-29%20[TA%20S2]%20Padat-2B%20-%20Audit%20Sitasi%20&%20Perbaikan%20references.bib%20(min%2070%25%202024-2027).md)) secara tuntas menjelang Bimbingan #2 (**Rabu, 6 Januari 2027**; kirim paket H-1 **Selasa, 5 Januari 2027**) dengan sasaran:
1. Membereskan seluruh bug metadata, *warning* BibTeX, dan `undefined references` pada repositori proposal (base commit bersih: **`b0979c0`**).
2. Menyeragamkan *citekey* yang tahun publikasinya berubah di seluruh berkas `.tex` dan catatan aktif Obsidian.
3. Mengaktifkan 2 PDF lokal pendahulu penting (`mariooryad2015correcting` dan `soleymani20131000songs`) yang sudah tersedia di `referensi/`.
4. Mengunduh, memverifikasi isi, dan mengintegrasikan **4 paper baru `2024-2026`** (minimal **3**, direkomendasikan **4** untuk margin aman di atas `50%` pada **Tabel 5.9**).
5. Menyinkronkan `Spreadsheet-Studi-Literatur.md`, `Matriks-Sintesis.md`, `02-Bank-Pertanyaan-Dosen.md` (termasuk eskalasi aturan `70%` vs `50%` dan pergeseran tahun 2027), serta arsip rencana `Padat-2B`.

### Keputusan Final yang Sudah Disetujui Pengguna

| No | Keputusan | Nilai Final |
| :---: | :--- | :--- |
| 1 | Strategi rasio & kedalaman audit | **Opsi A1 + Opsi B2** (amankan `2022-2026 >= 50%` + audit metadata lengkap + eskalasi `70%` ke Pak Hafiz) |
| 2 | Sumber baru penyeimbang `2024-2026` | **Paper jurnal/konferensi/arXiv baru (perlu unduh PDF ke `referensi/` dan verifikasi isi sebelum disitasi)** |
| 3 | Penyeragaman *citekey* | **Rename 3 *citekey* sesuai tahun terverifikasi** (`wen2025leakage` -> `wen2026leakage`, `belaref2024datadriven` -> `belaref2026datadriven`, `wang2024remast` -> `wang2025remast`) |
| 4 | Status Git & sumber tambahan | Repo proposal sudah di-commit & di-push di **`b0979c0`** (`update: isi dari appendix chapter etc`); **`41_artikel_2013_1000 Songs...pdf` (`soleymani20131000songs`) ikut diaktifkan** |

---

## Ringkasan Baseline Live vs Proyeksi Target

| Metrik | Baseline Live (`b0979c0`) | Proyeksi Min. (+2 klasik +3 baru) | Proyeksi Rekomendasi (+2 klasik +4 baru) | Acuan Pedoman |
| :--- | :---: | :---: | :---: | :--- |
| Total entri aktif (`thesis.bbl`) | **49** (`0` orphan) | **54** | **55** | Min. 15 sumber |
| Entri `< 2022` | 25 | **27** (+Mariooryad 2015, +Soleymani 2013) | **27** | Penyebut Tabel 5.9 |
| Entri `< 2024` | 35 | **37** | **37** | Penyebut Subbab 8.7 |
| Rasio **2022 sampai 2026** (5 thn dari 2026) | 24 / 49 (**49,0%**) | 27 / 54 (**50,0%**) | 28 / 55 (**50,9%**) | Min. **50%** (**Tabel 5.9**) |
| Rasio **2024 sampai 2026** (3 thn dari 2026) | 14 / 49 (**28,6%**) | 17 / 54 (**31,5%**) | 18 / 55 (**32,7%**) | Min. **70%** (Subbab 8.7, dieskalasi ke dosen) |
| Rasio **2023 sampai 2026** (5 thn jika dihitung dari 2027) | 18 / 49 (**36,7%**) | 21 / 54 (**38,9%**) | 22 / 55 (**40,0%**) | Dicatat untuk klarifikasi Bimbingan #2 |
| Rasio **2025 sampai 2026** (3 thn ketat dari 2027) | 8 / 49 (**16,3%**) | ~11-12 / 54 (**20,4%-22,2%**) | ~12-13 / 55 (**21,8%-23,6%**) | Bergantung tahun terbit final PDF baru & `kang2025unified` |
| Subset SOTA (`24` -> `28` paper) `2024-2026` | 12 / 24 (**50,0%**) | 15 / 27 (**55,6%**) | 16 / 28 (**57,1%**) | Pembanding diskusi pembimbing |
| Subset SOTA (`24` -> `28` paper) `2022-2026` | 20 / 24 (**83,3%**) | 23 / 27 (**85,2%**) | 24 / 28 (**85,7%**) | Jauh di atas 50% |

---

## Peta Alur Eksekusi (8 Fase)

```mermaid
flowchart TD
    F0["Fase 0: Preflight Repo &<br/>Snapshot Awal (5 mnt)"] --> F1["Fase 1: Perbaikan Bug Metadata,<br/>Warning BibTeX & DOI (15 mnt)"]
    F1 --> F2["Fase 2: Rename 3 Citekey<br/>di .bib & Bab I-III (10 mnt)"]
    F2 --> F3["Fase 3: Unduh, Baca & Verifikasi<br/>4 PDF Baru 2024-2026 (25-35 mnt)"]
    F3 --> F4["Fase 4: Integrasi Mariooryad 2015,<br/>Soleymani 2013 & 4 Paper Baru (20 mnt)"]
    F4 --> F5["Fase 5: Update Teks Bab I-III &<br/>TikZ Jumlah Referensi (10 mnt)"]
    F5 --> F6["Fase 6: Kompilasi 4x & Audit Otomatis<br/>(0 warning, rasio >=50,9%) (10 mnt)"]
    F6 --> F7["Fase 7: Sinkron Vault Obsidian,<br/>Bank Pertanyaan & Commit Git (20 mnt)"]
```

## Ringkasan Fase yang Direncanakan & Dieksekusi

1. **Fase 0 (Preflight):** verifikasi base commit `b0979c0` dan baseline `49` aktif (`2024-2026 = 14/49 = 28,6%`, `2022-2026 = 24/49 = 49,0%`).
2. **Fase 1 (Perbaikan Metadata & DOI):** koreksi `abdalla2024emotion` (`R{\u{a}}zvan Andonie`, `arXiv:2406.08623`), `spotify2024webapi` (`month={11}`), `wang2025remast` (`year={2025}`), serta pelengkapan DOI/eprint/halaman/URL untuk `liyanarachchi2025survey`, `lee2021crosscultural`, `yang2007music` (`HCM '07`), `defferrard2017fma`, `paszke2019pytorch`, `pedregosa2011scikit`, dan `ifpi2025global`.
3. **Fase 2 (Rename 3 *Citekey*):** `wen2025leakage` -> `wen2026leakage`, `belaref2024datadriven` -> `belaref2026datadriven`, dan `wang2024remast` -> `wang2025remast` serentak di `references.bib` dan `chapter-1/2/3.tex` (`0` sisa).
4. **Fase 3 (Unduh & Verifikasi PDF `45_` sampai `48_`):** `wilkins2025controllable` (`arXiv:2510.20759`), `zeng2026moodaware` (`arXiv:2606.13858`), `zhang2025personalized` (`AAAI-25`, `arXiv:2412.19200`), dan `dai2026predicting` (`arXiv:2610.31202`).
5. **Fase 4 (Integrasi ke `references.bib`):** tambah `mariooryad2015correcting`, `soleymani20131000songs`, dan 4 paper `2024-2026` terverifikasi (`49 -> 55` entri unik).
6. **Fase 5 (Sinkron Bab I sampai III & TikZ):** sisipkan sitasi baru, tambah 4 baris di Tabel `2.1`, dan perbarui TikZ `chapter-3.tex:19` (`47 -> 55 referensi akademik`).
7. **Fase 6 (Kompilasi 4x & Audit Otomatis):** `xelatex -> bibtex -> xelatex x2`, cek `thesis.blg`, `thesis.log`, `pdftotext`, DOI, dan rasio `2022-2026 = 28/55 (50,9%)`.
8. **Fase 7 (Sinkron Obsidian & Commit Git):** perbarui `Spreadsheet-Studi-Literatur.md` (12 entri + `[P-26]` s.d. `[P-31]`), `Matriks-Sintesis.md`, `Rencana-Penguatan-...md`, 4 catatan `Papers/`, `02-Bank-Pertanyaan-Dosen.md` (koreksi Q1 + tambah **Q4**), `17-PLAN-FIX-REFERENCES.md`, `18-PLAN-LANJUTAN...md`, dan `Padat-2B.md`.

Lihat detail teknis asli pada berkas artefak sesi `e2313357-b5d0-401a-9077-75acf065b3d0/padat-2b-plan.md` dan hasil akhir terverifikasi pada [[BRIEF-2026-12-30-01-padat-2b-dan-opsi-2-audit-sitasi]].
