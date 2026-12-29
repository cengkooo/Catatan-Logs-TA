---
id: kk7p7n6senm1hbejdchriur5e8
title: "[TA S2] Padat-2B - Audit Sitasi & Perbaikan references.bib (min 70% 2024-2027)"
allDay: false
date: 2026-12-29
startTime: "13:30"
endTime: "15:30"
type: single
completed: true
gcal_summary: "[TA S2] Padat-2B: Audit Sitasi & Perbaikan references.bib (>=70% 2024-2027)"
---

# [TA S2] Padat-2B: Audit Sitasi & Perbaikan references.bib (>=70% 2024-2027)

- **Tanggal:** `2026-12-29` | **Jam:** `13:30 - 15:30 WIB`
- **Tautan Sprint:** [[Sprint-2-Bab2-Baseline]] | [[Kalender-Blok-Semester-8]] | [[Roadmap-Sempro]] | [[17-PLAN-FIX-REFERENCES]] | [[18-PLAN-LANJUTAN-2026-12-29-MANUAL-DAN-EKSEKUSI]]
- **Google Event ID:** `kk7p7n6senm1hbejdchriur5e8`
- **Status Eksekusi:** **SELESAI + OPSI 2 (30 Des 2026)** | **Hasil Live `thesis.bbl`:** `64` referensi aktif (`0` *orphan*, `0` *missing*, `0` warning BibTeX), **`51/64 (79,7%)` ber-DOI**, **`2022-2026 = 33/64 (51,6%)` (LULUS Tabel 5.9, buffer +2)**, **`2023-2026 = 26/64 (40,6%)`**, **`2024-2026 = 22/64 (34,4%)`**, **`2025-2026 = 16/64 (25,0%)`**. Penambahan Opsi 2: 3 klasik Bab III (`yeo2000new`, `tukey1977exploratory`, `cover1967nearest`), 3 pendukung CLT/dB SPL (`kwak2017central`, `aziz2025sample`, `whoitu2022h870`), dan 3 PDF baru `2024-2025` (`deldjoo2024content`, `tran2025beyond`, `delcluze2025text2playlist`; kedua folder `referensi/` berisi **51 PDF**). Agenda konfirmasi `70%` vs `50%` tercatat di **Q4** [[02-Bank-Pertanyaan-Dosen]].

## Catatan / Deliverable

> [!info] Koreksi Snapshot (Audit Live 30 Des 2026 pada commit `b0979c0`)
> Snapshot lama (`9/25 = 36%` di catatan ini dan `47` entri di [[18-PLAN-LANJUTAN-2026-12-29-MANUAL-DAN-EKSEKUSI]]) sudah tertinggal. Kondisi aktual `thesis.bbl` adalah **49 entri aktif** (`0` *orphan*, `0` *missing*): **`2024-2026 = 14/49 (28,6%)`** dan **`2022-2026 = 24/49 (49,0%)`** (kurang 1 sumber untuk batas 50% **Tabel 5.9**).

Target akhir `Padat-2B` (setelah keputusan final):
- Membereskan seluruh bug metadata (`abdalla2024emotion`, `spotify2024webapi`, `wang2025remast`), *warning* BibTeX, dan `undefined references` pada repositori proposal (`b0979c0`).
- Menyeragamkan 3 *citekey* sesuai tahun terverifikasi di seluruh `.tex` dan catatan aktif Obsidian.
- Mengaktifkan `mariooryad2015correcting` dan `soleymani20131000songs` dari PDF lokal yang sudah ada di `referensi/`.
- Mengunduh, membaca, memverifikasi, dan mengintegrasikan **4 paper baru `2024-2026`** (min. **3** untuk pas `50,0%`, rekomendasi **4** untuk margin aman **`28/55 = 50,9%`** pada Tabel 5.9).
- Menyinkronkan [[Spreadsheet-Studi-Literatur]], [[Matriks-Sintesis]], [[02-Bank-Pertanyaan-Dosen]] (agenda **Q4**: konflik aturan `70%` Subbab 8.7 vs `50%` Tabel 5.9 dan pergeseran tahun 2026 ke 2027), serta berkas todolist terkait.

---

## Keputusan Final yang Sudah Disetujui

| No | Keputusan | Nilai Final |
| :---: | :--- | :--- |
| 1 | Strategi rasio & kedalaman audit | **Opsi A1 + Opsi B2** (amankan `2022-2026 >= 50%` + audit metadata lengkap + eskalasi `70%` ke Pak Hafiz) |
| 2 | Sumber baru penyeimbang `2024-2026` | **Paper jurnal/konferensi/arXiv baru** (wajib unduh PDF ke `referensi/` dan verifikasi isi sebelum disitasi) |
| 3 | Penyeragaman *citekey* | **Rename 3 *citekey***: `wen2025leakage` -> `wen2026leakage`, `belaref2024datadriven` -> `belaref2026datadriven`, `wang2024remast` -> `wang2025remast` |
| 4 | Status Git & sumber tambahan | Repo proposal sudah di-commit & di-push di **`b0979c0`** (`update: isi dari appendix chapter etc`); **`41_artikel_2013_1000 Songs...pdf` (`soleymani20131000songs`) ikut diaktifkan** |

---

## Baseline Live vs Proyeksi Target

| Metrik | Baseline Live (`b0979c0`) | Proyeksi Min. (+2 klasik +3 baru) | Proyeksi Rekomendasi (+2 klasik +4 baru) | Acuan Pedoman |
| :--- | :---: | :---: | :---: | :--- |
| Total entri aktif (`thesis.bbl`) | **49** (`0` orphan) | **54** | **55** | Min. 15 sumber |
| Entri `< 2022` | 25 | **27** (+Mariooryad 2015, +Soleymani 2013) | **27** | Penyebut Tabel 5.9 |
| Entri `< 2024` | 35 | **37** | **37** | Penyebut Subbab 8.7 |
| Rasio **2022 sampai 2026** (5 thn dari 2026) | 24 / 49 (**49,0%**) | 27 / 54 (**50,0%**) | 28 / 55 (**50,9%**) | Min. **50%** (**Tabel 5.9**) |
| Rasio **2024 sampai 2026** (3 thn dari 2026) | 14 / 49 (**28,6%**) | 17 / 54 (**31,5%**) | 18 / 55 (**32,7%**) | Min. **70%** (Subbab 8.7, dieskalasi ke dosen) |
| Rasio **2023 sampai 2026** (5 thn jika dihitung dari 2027) | 18 / 49 (**36,7%**) | 21 / 54 (**38,9%**) | 22 / 55 (**40,0%**) | Dicatat untuk klarifikasi Bimbingan #2 |
| Rasio **2025 sampai 2026** (3 thn ketat dari 2027) | 8 / 49 (**16,3%**) | ~11-12 / 54 (**20,4%-22,2%**)* | ~12-13 / 55 (**21,8%-23,6%**)* | Bergantung tahun final PDF baru & `kang2025unified` |
| Subset SOTA (`24` -> `28` paper) `2024-2026` | 12 / 24 (**50,0%**) | 15 / 27 (**55,6%**) | 16 / 28 (**57,1%**) | Pembanding diskusi pembimbing |
| Subset SOTA (`24` -> `28` paper) `2022-2026` | 20 / 24 (**83,3%**) | 23 / 27 (**85,2%**) | 24 / 28 (**85,7%**) | Jauh di atas 50% |

*Catatan: Angka `2025-2026` bersifat proyeksi sampai PDF final diunduh dan tahun terbit resminya diverifikasi. Untuk memenuhi 70% secara harfiah dari 49 entri (`35` entri `< 2024`), dibutuhkan `82` total entri `2024-2026` (+68 paper baru, total 117 referensi), atau dari 24 paper SOTA saja dibutuhkan `28` total (`+16` paper SOTA baru). Oleh karena itu aturan `70%` vs `50%` dieskalasi ke Pak Hafiz pada Bimbingan #2 (6 Jan 2027).*

> [!warning] Dua Catatan Kecil Sebelum Mulai Eksekusi
> 1. **`kang2025unified` (`referensi/09_artikel_2025_...pdf`):** footer PDF lokal memuat **`arXiv:2502.03979v3 [cs.SD] 2 Oct 2026`**. Default rencana tetap memakai `kang2025unified` (`year={2025}`, rilis v1 Feb 2025). Konfirmasi saat mulai eksekusi jika ingin ikut di-rename ke `kang2026unified`.
> 2. **Token OAuth Google Workspace CLI:** saat pemeriksaan 30 Des 2026 mengembalikan `invalid_grant`. Untuk sinkronisasi status kembali ke Google Calendar/Sheets setelah `Padat-2B` selesai, jalankan `python google_workspace/connect_workspace.py` secara manual.

---

## Peta Alur Eksekusi (8 Fase, ~115-125 Menit)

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

---

## Rincian Fase per Fase

### Fase 0: Preflight Repo & Snapshot Baseline (~5 menit)

- [x] Verifikasi `git status -s` dan `git log -n 2 --oneline` pada `proposal-penelitian-andryano-123140205/` (tracked bersih di **`b0979c0`**; abaikan berkas *untracked* seperti `Pedoman ...html`, `Templat_*.docx`, `laporan-ta.*`).
- [x] Jalankan skrip audit read-only untuk merekam baseline eksak (`Active=49`, `2024-2026=14/49 (28,6%)`, `2022-2026=24/49 (49,0%)`, `DOI=29/49`).
- **Exit Gate:** `b0979c0` terkonfirmasi sebagai titik awal bersih (rollback aman via `git restore`).

---

### Fase 1: Perbaikan Bug Metadata, Warning BibTeX & Kelengkapan DOI (~15 menit)

**Berkas target:** `proposal-penelitian-andryano-123140205/references.bib`

#### 1.1 Perbaikan Bug Kritis (Wajib)
- [x] **`abdalla2024emotion`** (PDF lokal `referensi/20_artikel_2024_...pdf` + `arXiv:2406.08623`): salah penulis ke-3 (`Razvan Marinescu` -> **`R{\u{a}}zvan Andonie`**) dan salah venue (`ICASSP 2024` -> **`arXiv preprint arXiv:2406.08623`**).
```diff
-@inproceedings{abdalla2024emotion,
-	author={Adel N. Abdalla and Jared Osborne and Razvan Marinescu},
-	title={Emotion Manipulation Through Music -- A Deep Learning Interactive Visual Approach},
-	booktitle={Proceedings of the IEEE International Conference on Acoustics, Speech and Signal Processing (ICASSP)},
-	year={2024}
-}
+@article{abdalla2024emotion,
+	author={Adel N. Abdalla and Jared Osborne and R{\u{a}}zvan Andonie},
+	title={Emotion Manipulation Through Music -- A Deep Learning Interactive Visual Approach},
+	journal={arXiv preprint arXiv:2406.08623},
+	year={2024},
+	eprint={2406.08623},
+	archivePrefix={arXiv},
+	doi={10.48550/arXiv.2406.08623}
+}
```
- [x] **`spotify2024webapi`** (`thesis.log:1338-1340`): `month={nov}` memicu `Invalid format of field 'month'`. Ubah ke `month={11}`.
```diff
-	month={nov},
+	month={11},
```
- [x] **`wang2024remast`** (akan di-rename menjadi `wang2025remast` pada Fase 2): ubah `year={2024}` -> **`year={2025}`**, tambahkan `note={Early access 2024; isu jurnal April--Juni 2025}`, pertahankan `doi={10.1109/TAFFC.2024.3486224}`.

#### 1.2 Pelengkapan DOI / eprint / Halaman / URL Terverifikasi

| Done | Citekey | Sumber Verifikasi | Field yang Ditambahkan / Dikoreksi |
| :---: | :--- | :--- | :--- |
| [x] | `liyanarachchi2025survey` | PDF lokal `33_...pdf` + arXiv | `journal={arXiv preprint arXiv:2504.18799v1}`, `eprint={2504.18799}`, `archivePrefix={arXiv}`, `doi={10.48550/arXiv.2504.18799}` |
| [x] | `lee2021crosscultural` | PDF lokal `31_...pdf` + arXiv/ISMIR 2021 | `pages={366--373}`, `eprint={2108.00768}`, `archivePrefix={arXiv}`, `doi={10.48550/arXiv.2108.00768}` |
| [x] | `yang2007music` | Footer PDF lokal `18_...pdf` + ACM DL | `booktitle={Proceedings of the International Workshop on Human-Centered Multimedia (HCM '07, co-located with ACM MM '07)}`, `address={Augsburg, Bavaria, Germany}`, `doi={10.1145/1290128.1290132}` |
| [x] | `defferrard2017fma` | Footer PDF lokal `17_...pdf` | `eprint={1612.01840}`, `archivePrefix={arXiv}`, `doi={10.48550/arXiv.1612.01840}` |
| [x] | `paszke2019pytorch` | Footer PDF lokal `37_...pdf` | `eprint={1912.01703}`, `archivePrefix={arXiv}`, `doi={10.48550/arXiv.1912.01703}` |
| [x] | `pedregosa2011scikit` | Header PDF lokal `39_...pdf` | `eprint={1201.0490}`, `archivePrefix={arXiv}`, `doi={10.48550/arXiv.1201.0490}` |
| [x] | `ifpi2025global` | Portal resmi IFPI | Ganti URL umum `/resources/` ke `https://www.ifpi.org/our-industry/global-music-report/` (atau siaran pers resmi laporan 2025 + `urldate={2026-12-30}`) |
| [x] | `gaur2024smooth` | Verifikasi Springer | `LNCS 14633`, `pages={162--178}`, `doi={10.1007/978-3-031-56992-0_11}` sudah benar (tidak diubah) |
| [ ] | `cardoso2011moodetector`, `likert1932technique`, 4 buku teks | Spot-check opsional | Tambah ISBN/URL/DOI hanya jika terverifikasi dari halaman penerbit; biarkan kosong daripada menebak |
	
- **Exit Gate:** seluruh koreksi metadata bersumber dari PDF lokal atau laman resmi penerbit.

---

### Fase 2: Rename 3 *Citekey* Serentak di `.bib` & `.tex` (~10 menit)

**Pemetaan rename:**
1. `wen2025leakage` -> **`wen2026leakage`** (`arXiv:2610.23063v1`, 16 Okt 2026)
2. `belaref2024datadriven` -> **`belaref2026datadriven`** (`arXiv:2606.16843v1`, 15 Jun 2026)
3. `wang2024remast` -> **`wang2025remast`** (*IEEE TAC* vol. 16 no. 2, Apr-Jun 2025)

| Done | Berkas | Baris | Perubahan Eksak |
| :---: | :--- | :---: | :--- |
| [x] | `references.bib` | `185` | `@article{wen2025leakage,` -> `@article{wen2026leakage,` |
| [x] | `references.bib` | `249` | `@article{wang2024remast,` -> `@article{wang2025remast,` |
| [x] | `references.bib` | `260` | `@article{belaref2024datadriven,` -> `@article{belaref2026datadriven,` |
| [x] | `chapters/chapter-1.tex` | `11` | `\cite{belaref2024datadriven}` -> `\cite{belaref2026datadriven}` |
| [x] | `chapters/chapter-1.tex` | `15` | `\cite{wang2024remast}` -> `\cite{wang2025remast}` |
| [x] | `chapters/chapter-2.tex` | `15` | `\cite{belaref2024datadriven}` -> `\cite{belaref2026datadriven}` |
| [x] | `chapters/chapter-2.tex` | `18` | `\cite{wen2025leakage}` -> `\cite{wen2026leakage}` |
| [x] | `chapters/chapter-2.tex` | `33` | `\cite{wang2024remast}` -> `\cite{wang2025remast}` |
| [x] | `chapters/chapter-2.tex` | `78` | `\cite{belaref2024datadriven}` -> `\cite{belaref2026datadriven}` |
| [x] | `chapters/chapter-2.tex` | `79` | `Wang et al. (2024)~\cite{wang2024remast}` -> `Wang et al. (2025)~\cite{wang2025remast}` |
| [x] | `chapters/chapter-2.tex` | `80` | `\cite{wen2025leakage}` -> `\cite{wen2026leakage}` |
| [x] | `chapters/chapter-2.tex` | `93` | `\cite{wang2024remast}` -> `\cite{wang2025remast}` |
| [x] | `chapters/chapter-3.tex` | `40` | `\cite{belaref2024datadriven}` -> `\cite{belaref2026datadriven}` |
| [x] | `chapters/chapter-3.tex` | `41` | `\cite{wen2025leakage}` -> `\cite{wen2026leakage}` |
| [x] | `chapters/chapter-3.tex` | `69` | `2` token `\cite{wen2025leakage}` -> `\cite{wen2026leakage}` |
| [x] | `chapters/chapter-3.tex` | `111` | `\cite{wang2024remast}` -> `\cite{wang2025remast}` |

- **Exit Gate:** `Select-String -Pattern "wen2025leakage|belaref2024datadriven|wang2024remast"` pada folder `proposal-penelitian-andryano-123140205/` menghasilkan **0 hits**.
- **Commit Checkpoint 1 (Fase 1-2):** `chore(bib): fix abdalla2024/spotify/wang metadata, add DOIs, and rename 3 citekeys`.

---

### Fase 3: Unduh, Baca & Verifikasi 4 PDF Paper Baru `2024-2026` (~25-35 menit)

> [!note] Guardrail `AGENTS.md`
> Dilarang menambahkan entri `.bib` sebelum PDF terunduh ke `referensi/` dan abstrak/metodologi/hasil kuantitatifnya dibaca. Jika ada kandidat gagal diakses atau kurang relevan, ganti dengan kandidat cadangan arXiv/ISMIR/RecSys sebelum masuk Fase 4.

| Done | File Target di `referensi/`                                                                                                        | Kandidat Paper                                                                                                               | ID / Sumber                  | Titik Sitasi Rencana                           |
| :--: | :--------------------------------------------------------------------------------------------------------------------------------- | :--------------------------------------------------------------------------------------------------------------------------- | :--------------------------- | :--------------------------------------------- |
| [x]  | `45_artikel_2025_Controllable Embedding Transformation for Mood-Guided Music Retrieval.pdf`                                        | Wilkins, J., Kim, J., Davies, M. E. P., Bello, J. P., & McCallum, M. C. (Okt 2025)                                           | `arXiv:2510.20759`           | Bab `1.1`, Bab `2.1.6`, Tabel `2.1`            |
| [x]  | `46_artikel_2026_Mood-Aware Music Recommendation Integrating User Affective Signals into Ranking Systems.pdf`                      | Zeng, T. & Umrawal, A. K. (Jun 2026)                                                                                         | `arXiv:2606.13858`           | Bab `1.1`, Bab `2.1.6`, Tabel `2.1`, Bab `3.3` |
| [x]  | `47_artikel_2024_Personalized Dynamic Music Emotion Recognition with Dual-Scale Attention-Based Meta-Learning.pdf`                 | Zhang, D., You, W., Liu, Z., Sun, L., & Chen, P. (**AAAI-25**, vol. 39 no. 2 hal. 1629-1637, `doi:10.1609/aaai.v39i2.32155`) | `arXiv:2412.19200` / AAAI-25 | Bab `2.1.5`, Tabel `2.1`                       |
| [x]  | `48_artikel_2026_Predicting Music Valence and Arousal via Textual and Multimodal In-Context Learning in Large Language Models.pdf` | Dai, C.-E., Tan, C.-P., & Yang, Y.-H. (Okt 2026)                                                                             | `arXiv:2610.31202`           | Bab `2.1.2`, Tabel `2.1`                       |

- [x] Unduh PDF langsung dari `https://arxiv.org/pdf/<id>.pdf`.
- [x] Ekstrak header halaman 1, abstrak, metodologi, dataset, metrik, dan kesimpulan menggunakan `pypdf`; seluruh author, tahun, dan angka kunci eksak terverifikasi.
- **Exit Gate:** 4 PDF `2024-2026` tersimpan lokal di `referensi/45_` s.d. `48_`, terbaca utuh oleh `pypdf`, dan klaim kuantitatifnya terverifikasi.

---

### Fase 4: Integrasi `Mariooryad 2015`, `Soleymani 2013`, dan 4 Paper Baru ke `references.bib` (~20 menit)

- [x] Tambahkan **`mariooryad2015correcting`** (PDF lokal `referensi/26_artikel_2015_...pdf`, menyebut *delays 1-3 seconds* di halaman 1):
```bibtex
@article{mariooryad2015correcting,
	author={Mariooryad, Soroosh and Busso, Carlos},
	title={Correcting Time-Continuous Emotional Labels by Modeling the Reaction Lag of Evaluators},
	journal={IEEE Transactions on Affective Computing},
	volume={6},
	number={2},
	pages={97--108},
	year={2015},
	note={Early access 2014},
	doi={10.1109/TAFFC.2014.2334294}
}
```
- [x] Tambahkan **`soleymani20131000songs`** (PDF lokal `referensi/41_artikel_2013_...pdf`, pendahulu langsung korpus DEAM):
```bibtex
@inproceedings{soleymani20131000songs,
	author={Soleymani, Mohammad and Caro, Michael N. and Schmidt, Erik M. and Sha, Cheng-Ya and Yang, Yi-Hsuan},
	title={1000 Songs for Emotional Analysis of Music},
	booktitle={Proceedings of the 2nd ACM International Workshop on Crowdsourcing for Multimedia (CrowdMM '13)},
	pages={1--6},
	year={2013},
	doi={10.1145/2506364.2506365}
}
```
- [x] Tambahkan 4 entri baru `2024-2026` hasil verifikasi Fase 3 (`wilkins2025controllable`, `zeng2026moodaware`, `zhang2025personalized`, dan `dai2026predicting`).
- **Exit Gate:** `references.bib` berisi **`55` entri unik** tanpa duplikat key.

---

### Fase 5: Penyelarasan Teks Bab I sampai III & TikZ (~10 menit)

*(Patuhi `AGENTS.md`: parafrasa kritis bahasa Indonesia baku demi Turnitin `<= 25%`; batas perubahan `chapter-1.tex` di `Padat-2B` hanya penyisipan sitasi baru & rename, perombakan alur menyeluruh tetap di `Padat-2A`.)*

- [x] `chapters/chapter-1.tex` (Subbab `1.1`): sisipkan 1-2 kalimat kontekstual untuk `wilkins2025controllable` dan `zeng2026moodaware`.
- [x] `chapters/chapter-2.tex` (Subbab `2.1.2`, baris `20`): sitasikan `\cite{mariooryad2015correcting}` untuk rentang *reaction lag* anotator `1-3` detik sebagai dasar *moving average* 3 *timestamp* (`1,5` detik).
- [x] `chapters/chapter-2.tex` (Subbab `2.1.5` & `2.1.6`): integrasikan `zhang2025personalized`, `wilkins2025controllable`, `zeng2026moodaware`, dan `dai2026predicting`.
- [x] `chapters/chapter-2.tex` (Tabel `2.1`, baris `70`-`86`): pastikan baris `Wang et al. (2025)` selaras dan tambahkan baris ringkas untuk 4 paper baru `2024-2026`.
- [x] `chapters/chapter-3.tex` (TikZ `s1`, baris `19`): ubah `kajian 47 referensi akademik` -> **`kajian 55 referensi akademik`** (cocokkan eksak dengan jumlah `thesis.bbl`).
- [x] `chapters/chapter-3.tex` (Subbab `3.2`, paragraf awal & baris `63`): sitasikan `\cite{soleymani20131000songs}` sebagai pendahulu DEAM dan `\cite{mariooryad2015correcting}` pada butir `3` (*noise smoothing* `1,5` detik).
- **Exit Gate:** seluruh `55` entri disitasi minimal sekali di Bab I-III dan 0 klaim menyimpang dari PDF asli.

---

### Fase 6: Kompilasi Penuh 4x & Audit Otomatis (~10 menit)

Jalankan dari `D:\Kuliah\Semester 7\Tugas Akhir\Proposal Tugas Akhir\proposal-penelitian-andryano-123140205`:

```powershell
# 1. Siklus kompilasi penuh
xelatex -interaction=nonstopmode thesis.tex
bibtex thesis
xelatex -interaction=nonstopmode thesis.tex
xelatex -interaction=nonstopmode thesis.tex

# 2. Cek warning BibTeX & LaTeX
Select-String -Path thesis.blg -Pattern "warning|missing|error"
Select-String -Path thesis.log -Pattern "undefined|Invalid format|Please \(re\)run BibTeX|multiply defined"

# 3. Pastikan citekey lama = 0 hasil
Select-String -Path thesis.tex,chapters\*.tex,references.bib -Pattern "wen2025leakage|belaref2024datadriven|wang2024remast"
```

```powershell
# 4. Audit jumlah aktif, orphan, duplicate, DOI, rasio tahun & TikZ
@'
import re, pathlib
from collections import Counter

base = pathlib.Path('.')
bib = (base / 'references.bib').read_text(encoding='utf-8')
bbl = (base / 'thesis.bbl').read_text(encoding='utf-8')
bib_keys = re.findall(r'@\w+\s*\{\s*([^,\s]+)\s*,', bib)
bbl_keys = re.findall(r'\\entry\{([^}]+)\}', bbl)
assert len(bib_keys) == len(set(bib_keys)), f"Duplicate keys: {[k for k,c in Counter(bib_keys).items() if c>1]}"
orphans = sorted(set(bib_keys) - set(bbl_keys))
missing = sorted(set(bbl_keys) - set(bib_keys))
print(f"Active={len(bbl_keys)} Orphans={orphans} Missing={missing}")
assert not orphans and not missing

years, dois = {}, 0
for b in re.split(r'\n(?=@)', bib):
    m = re.match(r'@\w+\s*\{\s*([^,\s]+)\s*,', b.strip())
    if not m: continue
    k = m.group(1)
    ym = re.search(r'\byear\s*=\s*[{"]([^}"]+)[}"]', b)
    years[k] = int(ym.group(1))
    if re.search(r'\bdoi\s*=\s*[{"]([^}"]+)[}"]', b): dois += 1

n = len(bbl_keys)
for lbl, yr in [('2022-2026', 2022), ('2023-2026', 2023), ('2024-2026', 2024), ('2025-2026', 2025)]:
    c = sum(1 for k in bbl_keys if years[k] >= yr)
    print(f"{lbl}: {c}/{n} ({c/n*100:.1f}%)")
print(f"DOI={dois}/{n} ({dois/n*100:.1f}%)")
print("TikZ line:", [l.strip() for l in (base/'chapters/chapter-3.tex').read_text(encoding='utf-8').splitlines() if 'referensi akademik' in l])
'@ | python -
```

- [x] **Exit Gate Otomatis:** `thesis.blg` (`0` warning/missing/error, `56` used incl. control entry), `0` `Citation/Reference undefined`, `0` `Invalid format of field 'month'`, `Orphans=[]`, `Missing=[]`, `Active=55`, `DOI=44/55 (80,0%)`, TikZ cocok, dan **`2022-2026 = 28/55 (50,9%)`**. *(Catatan: `Please (re)run BibTeX` bawaan fallback `backend=bibtex` pada `biblatex` tanpa entri undefined nyata).*
- [x] **Exit Gate Visual/Teks `thesis.pdf`:** diverifikasi via `pdftotext` (`Andonie` muncul, `Marinescu` 0 hit, `55 referensi akademik` 1 hit, `47` 0 hit, `[55]` 2 hit).

---

### Fase 7: Sinkron Vault Obsidian, Bank Pertanyaan & Commit Git (~20 menit)

#### 7.1 Berkas Aktif Obsidian yang Wajib Disinkronkan
- [x] **`04-Literatur-Review/Spreadsheet-Studi-Literatur.md`:** perbaiki 12 entri + tambahkan **`[P-26]` s.d. `[P-31]`**.
- [x] **`04-Literatur-Review/Matriks-Sintesis.md`** & **`Rencana-Penguatan-Latar-Belakang-Bukti-Asumsi-Hipotesis.md`:** perbarui 3 *citekey* yang di-rename.
- [x] **5 berkas di `04-Literatur-Review/Papers/`** (`03-Russell1980`, `04-Wen2025`, `09-Kang2025`, `22-Wang2024`, `23-Belaref2024`): perbarui *citekey* di isi catatan (biarkan nama berkas tetap agar wikilink Obsidian tidak putus).
- [x] **`03-Bimbingan/02-Bank-Pertanyaan-Dosen.md`:** perbaiki `Q1` (`Gaur & Donnelly (2020)` -> `2023/2024`) dan tambah **`Q4`** tentang kebijakan rasio kebaruan (**Subbab 8.7 `>= 70%` 3 thn** vs **Tabel 5.9 `>= 50%` 5 thn**, plus risiko pergeseran jendela 2026 ke 2027) lengkap dengan angka akhir `thesis.bbl`.
- [x] **`09-todolist/17-PLAN-FIX-REFERENCES.md`** & **`18-PLAN-LANJUTAN-2026-12-29-MANUAL-DAN-EKSEKUSI.md`:** tandai item selesai dan perbarui snapshot (`25`/`47` -> `55`, commit base `b0979c0`).
- [x] **Berkas kalender ini (`Padat-2B.md`):** isi ringkasan hasil akhir `thesis.bbl` dan ubah `completed: true` *(sinkron `gws` menunggu login ulang token OAuth)*.

*Log historis lama (`02-Daily-Logs/2026-12-28.md`, `PLAN-2026-11-24-*`, `PLAN-2026-12-28-*`, `PLAN-2026-12-29-*`) sengaja tidak diubah mundur agar rekam jejak keputusan tetap autentik.*

#### 7.2 Commit Git Bertahap (Stage Spesifik, Jangan `git add .`)
- [x] Commit repo proposal (branch `TA-123140205-Latex`, commit **`1935c72`**, 5 berkas `+138/-41`; belum di-push): `feat(refs): audit references.bib (55 active, 80% DOI, 50.9% 2022-2026), fix metadata, rename 3 citekeys, add 6 verified refs`
- [x] Commit catatan Obsidian (hanya 11 berkas yang disentuh pada `Padat-2B`): `docs(obsidian): sync literature matrix, Q4 bank pertanyaan, and Padat-2B`

- **Exit Gate Final `Padat-2B`:** `git status` repo proposal bersih dari perubahan *tracked*, `Padat-2B` bertanda `completed: true`, dan siap lanjut ke `Padat-2A` (rombak alur Bab I) serta `Padat-3A`/`Padat-3B` (Bab II, jadwal `2026-12-30`).
