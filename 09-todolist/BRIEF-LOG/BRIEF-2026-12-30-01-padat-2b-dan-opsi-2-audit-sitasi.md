---
title: "Walkthrough: [TA S2] Padat-2B Audit Sitasi & Opsi 2 (49 -> 55 -> 64 Referensi Aktif)"
type: brief-log
date: 2026-12-30
time_wib: "01:20"
status: implemented
category: referensi-audit
topic: "Audit Sitasi & Perbaikan references.bib (Padat-2B + Opsi 2)"
conversation_id: e2313357-b5d0-401a-9077-75acf065b3d0
source_artifact: "e2313357-b5d0-401a-9077-75acf065b3d0/walkthrough.md"
daily_log: "[[2026-12-30]]"
prompt_history: "[[Prompt-2026-12-30]]"
paired_artifacts:
  - "[[PLAN-2026-12-30-01-padat-2b-audit-sitasi-dan-references-bib]]"
  - "[[PLAN-2026-12-30-02-audit-kecukupan-48-pdf-bab1-bab3-gaur-dmdd]]"
  - "[[PLAN-2026-12-30-03-opsi-2-tutup-celah-sitasi-bab2-bab3]]"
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

# Walkthrough: `[TA S2] Padat-2B` Audit Sitasi & Opsi 2 (`49 -> 55 -> 64` Referensi)

Eksekusi penuh sesi `e2313357-b5d0-401a-9077-75acf065b3d0` selesai pada **30 Desember 2026**. Seluruh perubahan didasarkan pada pembacaan langsung PDF lokal, 7 PDF `2024-2026` yang baru diunduh (`45_` sampai `51_`), dan verifikasi kompilasi `xelatex` + `bibtex`.

---

## Bagian 1: Eksekusi `Padat-2B` (`49 -> 55` Entri Aktif)

### 1. Repositori Proposal (`TA-123140205-Latex`, commit `1935c72` & `5383227`)
- **Perbaikan bug metadata kritis ([references.bib](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/references.bib)):**
  - `abdalla2024emotion`: koreksi penulis ke-3 dari `Razvan Marinescu` ke **`R{\u{a}}zvan Andonie`** dan venue dari `ICASSP 2024` ke **`arXiv preprint arXiv:2406.08623`** (`doi:10.48550/arXiv.2406.08623`).
  - `spotify2024webapi`: `month={nov}` diubah ke `month={11}` sehingga peringatan `Invalid format of field 'month'` hilang.
  - `wang2025remast`: tahun diperbarui ke **`2025`** (*IEEE TAC* vol. 16 no. 2, April sampai Juni 2025, `note={Early access 2024; isu jurnal April--Juni 2025}`).
  - Pelengkapan DOI/eprint/halaman/URL terverifikasi pada `liyanarachchi2025survey`, `lee2021crosscultural`, `yang2007music` (dikoreksi ke workshop `HCM '07`), `defferrard2017fma`, `paszke2019pytorch`, `pedregosa2011scikit`, dan `ifpi2025global` (`https://www.ifpi.org/our-industry/global-music-report/`).
- **Rename 3 *citekey* serentak (`0` sisa di `.bib` dan `.tex`):**
  - `wen2025leakage` -> `wen2026leakage`
  - `belaref2024datadriven` -> `belaref2026datadriven`
  - `wang2024remast` -> `wang2025remast`
- **6 referensi baru terverifikasi ditambahkan & disitasi di Bab I sampai III:**
  - 2 PDF lokal lama diaktifkan: `mariooryad2015correcting` (`referensi/26_...pdf`, *reaction lag* 1 sampai 3 detik) dan `soleymani20131000songs` (`referensi/41_...pdf`, korpus pendahulu DEAM).
  - 4 PDF baru `2024-2026` diunduh ke `referensi/` dan disalin ke `proposal-penelitian-andryano-123140205/referensi/` (commit `5383227`):
    - `45_artikel_2025_...pdf`: `wilkins2025controllable` (`arXiv:2510.20759v3`, *Mood* P@1 `0,83` MTG-Jamendo / `0,96` korpus besar).
    - `46_artikel_2026_...pdf`: `zeng2026moodaware` (`arXiv:2606.13858v1`, rerata skor studi buta `2,67 -> 3,59`, `27` pasangan, `p approx 0,01`).
    - `47_artikel_2024_...pdf`: `zhang2025personalized` (`AAAI-25`, vol. 39 no. 2 hal. 1629-1637, `doi:10.1609/aaai.v39i2.32155`; DEAM Arousal PCC `0,675`, Valence PCC `0,221`).
    - `48_artikel_2026_...pdf`: `dai2026predicting` (`arXiv:2610.31202v1`, DEAM base $R^2_V = 0{,}542 / R^2_A = 0{,}529$, generalisasi MER60 $R^2_V = -0{,}127 \to 0{,}354\text{--}0{,}427$).
- **Penyelarasan naskah LaTeX:** `chapter-1.tex`, `chapter-2.tex` (termasuk 4 baris baru di Tabel 2.1), dan `chapter-3.tex` (TikZ `s1`: `47 -> 55 referensi akademik`).

### 2. Sinkronisasi Vault Obsidian (`main`, commit `508fea8`, 11 berkas)
- [[Spreadsheet-Studi-Literatur]]: koreksi 12 entri (`[P-06]`, `[P-08]`, `[P-09]`, `[P-11]`, `[P-12]`, `[P-13]`, `[P-15]`, `[P-20]`, `[P-21]`, `[P-22]`, `[P-23]`, `[P-25]`) dan penambahan `[P-26]` sampai `[P-31]`.
- [[Matriks-Sintesis]], [[Rencana-Penguatan-Latar-Belakang-Bukti-Asumsi-Hipotesis]], dan 4 catatan di `04-Literatur-Review/Papers/`.
- [[02-Bank-Pertanyaan-Dosen]]: koreksi `Q1` (`2020 -> 2023/2024`) dan penambahan **`Q4`** (`70%` Subbab 8.7 vs `50%` Tabel 5.9 + batas 2026 vs 2027).
- [[17-PLAN-FIX-REFERENCES]], [[18-PLAN-LANJUTAN-2026-12-29-MANUAL-DAN-EKSEKUSI]], dan [[2026-12-29 [TA S2] Padat-2B - Audit Sitasi & Perbaikan references.bib (min 70% 2024-2027)]] (`completed: true`).

---

## Bagian 2: Eksekusi Opsi 2 (`55 -> 64` Entri Aktif)

### Perubahan yang Diterapkan
- **Repo Proposal (`TA-123140205-Latex`, commit `10f3904`, 8 berkas):**
  - 3 PDF baru (`49_`, `50_`, `51_`) tersimpan di **kedua** folder `referensi/` (masing-masing sekarang berisi **51 PDF**): `deldjoo2024content` (`arXiv:2107.11803v2`, *Computer Science Review* vol. 51, `100618`), `tran2025beyond` (**ACM RecSys '25**, `arXiv:2507.17356v2`), dan `delcluze2025text2playlist` (`arXiv:2501.05894v1`).
  - 3 klasik Bab III: `yeo2000new` (`Yeo-Johnson`, baris 69), `tukey1977exploratory` (`IQR`, baris 69), dan `cover1967nearest` (`KNN`, baris 84).
  - 3 rujukan Subbab `3.6.3` (`chapter-3.tex:240`): `kwak2017central` (`CLT n >= 30`), `aziz2025sample` (kritik `n >= 30` pada data miring), dan `whoitu2022h870` (`75-80 dBA` mendampingi `ITU-R BS.1116-3` §8.4).
  - `chapter-1.tex:9`, `chapter-2.tex` (Subbab `2.1.6` + 3 baris baru di Tabel `2.1`), dan TikZ `chapter-3.tex:19` (`55 -> 64 referensi akademik`).
- **Vault Obsidian (`main`, commit `1a7547f`, 3 berkas):** [[Spreadsheet-Studi-Literatur]] (`[P-32]` s.d. `[P-35]`), [[02-Bank-Pertanyaan-Dosen]] (**Q4** -> `64` entri), dan `Padat-2B.md`.
- **Opsi 3 dilewati** sesuai arahan pengguna (`21_SynthesizRR.pdf`, `INDEX_REFERENSI.md`, dan backup `G:\My Drive` tidak disentuh).

---

## Ringkasan Progres Metrik & Validasi Akhir

| Pemeriksaan | Awal (`b0979c0`) | Pasca `Padat-2B` (`1935c72`) | Akhir Opsi 2 (`10f3904`) |
| :--- | :---: | :---: | :---: |
| Entri aktif (`thesis.bbl`) | 49 | 55 | **64** (`Orphans=[]`, `Missing=[]`) |
| PDF di `referensi/` (root & proposal) | 44 | 48 | **51** |
| `thesis.blg` (`warning$` / `missing$`) | `0` / `0` | `0` / `0` | **`0` / `0`** (`65` incl. control) |
| `Citation/Reference undefined` & `??` | ada warning | `0` / `0` | **`0` / `0`** |
| TikZ `chapter-3.tex:19` | `47 referensi akademik` | `55 referensi akademik` | **`64 referensi akademik`** |
| Kelengkapan DOI | 29 / 49 (59,2%) | 44 / 55 (80,0%) | **51 / 64 (79,7%)** |
| **2022 sampai 2026** (Tabel 5.9 >= 50%) | 24 / 49 (49,0%) | 28 / 55 (50,9%) | **33 / 64 (51,6%) — LULUS (+2)** |
| **2023 sampai 2026** | 18 / 49 (36,7%) | 22 / 55 (40,0%) | **26 / 64 (40,6%)** |
| **2024 sampai 2026** (Subbab 8.7 >= 70%) | 14 / 49 (28,6%) | 18 / 55 (32,7%) | **22 / 64 (34,4%)** |
| **2025 sampai 2026** | 8 / 49 (16,3%) | 13 / 55 (23,6%) | **16 / 64 (25,0%)** |
| Subset SOTA (`31` paper) | `12/24` (50,0%) / `20/24` (83,3%) | `16/28` (57,1%) / `24/28` (85,7%) | **`19/31` (61,3%) / `27/31` (87,1%)** |

## Tindak Lanjut Tersisa
1. `git push` commit lokal repo proposal (`TA-123140205-Latex`: `1935c72`, `5383227`, `10f3904`).
2. Inspeksi visual `thesis.pdf` (Tabel `2.1` dan Gambar `3.1` pada margin UNESCO `15,5 x 23 cm`).
3. Login ulang Google Workspace CLI (`python google_workspace/connect_workspace.py`) bila ingin sinkron ke Google Calendar.
4. Bawa **Q4** (`70%` vs `50%` dan batas tahun 2026 vs 2027) ke Bimbingan #2 (**Rabu, 6 Jan 2027**).
5. Lanjut ke **`Padat-2A`** (rombak alur Bab I) atau **`Padat-3A`/`Padat-3B`** (Bab II, jadwal `2026-12-30`).
