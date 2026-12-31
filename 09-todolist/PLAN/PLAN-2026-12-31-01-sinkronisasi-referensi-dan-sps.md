---
title: "Rencana Sinkronisasi Folder referensi/ dengan Spreadsheet STUDI LITERATUR"
type: plan
date: 2026-12-31
time_wib: "01:37"
status: implemented
category: referensi-audit
topic: "Sinkronisasi 71 PDF referensi/, Highlight, references.bib, dan SPS Live"
conversation_id: 000d9644-3a57-491b-b580-89351b698969
source_artifact: "000d9644-3a57-491b-b580-89351b698969/plan_sinkronisasi_referensi_sps.md"
daily_log: "[[2026-12-31]]"
prompt_history: "[[Prompt-2026-12-31]]"
paired_artifacts: []
related_folders:
  - "referensi/"
  - "referensi/highlighted/"
  - "Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/"
  - "Catatan-Memori/Catatan-Memori-Logs/12-tutorial-catatan/"
related_files:
  - "Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/Spreadsheet-Studi-Literatur.md"
  - "Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/Matriks-Sintesis.md"
  - "Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/README.md"
  - "Catatan-Memori/Catatan-Memori-Logs/12-tutorial-catatan/08-SOP-Peraturan-Workflow-Bedah-Paper-dan-Highlight.md"
  - "proposal-penelitian-andryano-123140205/references.bib"
tags:
  - todolist
  - plan-artifact
  - referensi-audit
  - status/implemented
---

> [!success] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-12-31, 01:37 WIB
> - **Topik Sesi:** Sinkronisasi 71 PDF referensi/, Highlight, references.bib, dan SPS Live
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `000d9644-3a57-491b-b580-89351b698969/plan_sinkronisasi_referensi_sps.md`
> - **Log Harian:** Daily Log: [[2026-12-31]] | Prompt History: [[Prompt-2026-12-31]]
> - **Pasangan Brief-Log:** -
> - **Folder Terkait:** `referensi/`, `referensi/highlighted/`, `Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/`, `Catatan-Memori/Catatan-Memori-Logs/12-tutorial-catatan/`
> - **Berkas Terkait:** `Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/Spreadsheet-Studi-Literatur.md`, `Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/Matriks-Sintesis.md`, `Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/README.md`, `Catatan-Memori/Catatan-Memori-Logs/12-tutorial-catatan/08-SOP-Peraturan-Workflow-Bedah-Paper-dan-Highlight.md`, `proposal-penelitian-andryano-123140205/references.bib`
> - **Catatan Realisasi:** Selesai dijalankan pada 31 Desember 2026 pukul 01:40 WIB: 205 sel Google Sheet live STUDI LITERATUR diperbarui via gws CLI, mirror lokal Spreadsheet-Studi-Literatur.md (681 baris) dibangun ulang, serta Matriks-Sintesis.md, README.md, dan 08-SOP disinkronkan.
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Rencana Sinkronisasi Folder `referensi/` dengan Spreadsheet `STUDI LITERATUR`

**Status saat ini: belum sinkron penuh.** Google Spreadsheet *live* `STUDI LITERATUR` ([1rLIr500lLbXeltTCZLF58RETTJvEALd6SFic8OUHtUY](https://docs.google.com/spreadsheets/d/1rLIr500lLbXeltTCZLF58RETTJvEALd6SFic8OUHtUY)) sudah menerima pembaruan daftar 64 sitasi pada Tab 3 (`31 Desember 2026`), tetapi belum memuat hasil highlight dan bedah **Batch 10** (`52, 53, 54, 57, 66` sampai `71`). Di sisi lokal, [Spreadsheet-Studi-Literatur.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/Spreadsheet-Studi-Literatur.md) mengalami benturan penomoran ID `P-36` sampai `P-41` dengan Tab 1 *live*, dan terdapat **10 PDF aktif baru** (`55, 56, 58` sampai `65`) di [referensi/](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/referensi) yang belum di-highlight maupun dicatat di `_logs/`.

> [!IMPORTANT]
> Dokumen ini berupa rencana (*read-only*). Tidak ada berkas repositori maupun sel Google Spreadsheet yang diubah sebelum Anda menyetujui ruang lingkup eksekusi.

---

## 1. Ringkasan Audit Lintas Sumber (per 31 Desember 2026)

| Sumber data | Kondisi aktual terverifikasi | Status sinkron |
| :--- | :--- | :--- |
| [referensi/](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/referensi) | **71 PDF** (`01_` sampai `71_`): **70 aktif** + `21_` arsip (`archived_skip`). | Acuan sumber PDF |
| [referensi/highlighted/](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/referensi/highlighted) dan `_logs/` | **60 PDF** `*_BONGKAR.pdf` dan **60 entri** log (`batch_0` sampai `batch_10`). **10 PDF aktif belum di-highlight/log**: `55, 56, 58` sampai `65`. | Tertinggal 10 PDF |
| [references.bib](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/references.bib) | **64 sitasi aktif** (0 *missing* terhadap Tab 3 *live*, `DOI: 55/64 = 85,9%`). | Acuan sitasi LaTeX |
| Live Google Sheet Tab 1 (`📚 Matriks Sintesis SOTA`) | **42 baris data** (`R5:R46`: `41` aktif + `1` arsip `P-21`). `P-35` (`aziz2025sample`) masih tertulis `tanpa PDF lokal`; **9 paper Batch 10 lainnya belum masuk**. Rumus KPI `R3` masih mengunci rentang `:46`. | Belum sinkron |
| Live Google Sheet Tab 2 (`📐 Kamus Notasi & Glosarium`) | **61 baris** (pembaruan `30 Desember 2026`), selaras dengan Bab II sampai III. Tidak terdampak Batch 10. | Sinkron |
| Live Google Sheet Tab 3 (`📋 Inventaris 64 Sitasi & PDF`) | **64 baris** (`R9:R72`), **0 selisih citekey** terhadap `.bib`. Namun **10 baris Batch 10** (`52, 53, 54, 57, 66` sampai `71`) masih tertulis `belum` (seharusnya `pass`), sehingga header `R2` dan catatan `R5` masih menampilkan `50 pass total` (`45` di Tab 3 + `5` pendamping). | Belum sinkron |
| [Spreadsheet-Studi-Literatur.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/Spreadsheet-Studi-Literatur.md) | Header masih tertulis `25 Paper` dan `28 November 2026` (hanya 2 tab, tanpa Tab 3). **Benturan ID**: `P-36` sampai `P-44` dipakai untuk Batch 10, bertabrakan dengan `P-36` sampai `P-41` di Tab 1 *live*. Sebanyak **20 citekey `.bib`** belum tercakup. | Belum sinkron dan bentrok ID |
| [Matriks-Sintesis.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/Matriks-Sintesis.md) | Header masih tertulis `51 PDF` / `50 aktif`, angka kebaruan basi (`33/64` dan `22/64`, DOI `51/64`), entri **`40_` masih berstatus `wrong_source_pdf` (Bakamla)** padahal sudah diganti UU PDP 27/2022 resmi (`pass`), serta **9 citekey `.bib`** belum masuk. | Belum sinkron |
| [04-Literatur-Review/README.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/README.md) | Masih mencatat `51 berkas PDF (01_ sampai 51_)` dan `30 Desember 2026`; daftar `Papers/` belum memasukkan Batch 10. | Belum sinkron |
| [08-SOP-Peraturan-Workflow-Bedah-Paper-dan-Highlight.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/12-tutorial-catatan/08-SOP-Peraturan-Workflow-Bedah-Paper-dan-Highlight.md) | Bagian 1 dan Bagian 10 masih menyebut `51 berkas (50 aktif)`. | Perlu pembaruan angka |
| [proposal-.../referensi/](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/referensi) | **51 PDF**: kurang seluruh 20 PDF baru (`52_` sampai `71_`), dan berkas `40_` salah nama (`..._BONGKAR.pdf`, ukuran identik `2.977.828` B). | Di luar cakupan SOP (opsional) |

### Laporan kebaruan sitasi ganda (sesuai `references.bib` dan Tab 3 *live*)

- **Tabel 5.9 (5 tahun, `2022` sampai `2026`, ambang min. 50%):** **38/64 (59,4%)**, status **LULUS**.
- **Subbab 8.7 (3 tahun, `2024` sampai `2026`, ambang min. 70%):** **28/64 (43,8%)**, status **KONFIRMASI Q4** (keputusan pengecualian klasik, buku, standar, regulasi, dan *toolchain* di Bimbingan #2).
- **Rincian pelengkap:** `2023` sampai `2026` sebanyak `32/64 (50,0%)`; `2025` sampai `2026` sebanyak `21/64 (32,8%)`; DOI sebanyak `55/64 (85,9%)`.

---

## 2. Daftar Ketidaksinkronan dan Risiko Spesifik

### A. Benturan ID `P-36` sampai `P-41` (prioritas tinggi)

| ID | Di Live Sheet Tab 1 (`📚 Matriks Sintesis SOTA`) | Di Lokal `Spreadsheet-Studi-Literatur.md` |
| :--- | :--- | :--- |
| `P-35` | `aziz2025sample` (`tanpa PDF lokal`, **basi**) | `aziz2025sample` (sudah diperbarui dari `52_`) |
| `P-36` | `liyanarachchi2025survey` (`pass`) | `elmawazini2026spearman` (**bentrok**) |
| `P-37` | `lee2021crosscultural` (`pass`) | `ji2026assumption` (**bentrok**) |
| `P-38` | `montecchio2020skipping` (`pass`) | `peres2026effect` (**bentrok**) |
| `P-39` | `jolliffe2016principal` (`pass`) | `ferrando2025likert` (**bentrok**) |
| `P-40` | `itur2015bs1116` (`pass`) | `lin2025tukey` (**bentrok**) |
| `P-41` | `uu272022pdp` (`pass`) | `halder2024enhancing` (**bentrok**) |
| `P-42` | *(kosong)* | `panda2023audio` |
| `P-43` | *(kosong)* | `kwak2017central` |
| `P-44` | *(kosong)* | `yeo2000new` |

**Usulan resolusi:** gunakan penomoran **Live Sheet Tab 1** sebagai acuan tunggal (`P-36` sampai `P-41` tetap milik `liyanarachchi2025` sampai `uu272022pdp`), lalu beri nomor **`P-42` sampai `P-50`** untuk 9 paper Batch 10 lainnya (`elmawazini2026spearman` = `P-42`, `ji2026assumption` = `P-43`, `peres2026effect` = `P-44`, `ferrando2025likert` = `P-45`, `lin2025tukey` = `P-46`, `halder2024enhancing` = `P-47`, `panda2023audio` = `P-48`, `kwak2017central` = `P-49`, `yeo2000new` = `P-50`).

### B. Sepuluh PDF di `referensi/` yang belum di-highlight dan belum dicatat di `_logs/`

| No. | Berkas di `referensi/` | Ukuran | Ada di `.bib` / Tab 3? | Catatan khusus |
| :---: | :--- | ---: | :--- | :--- |
| `55_` | `Music Similarity and Retrieval` (Knees & Schedl, 2016) | 11,6 MB | Ya (`knees2016music`, `belum`) | Buku penuh |
| `56_` | `The Million Song Dataset` (Bertin-Mahieux et al., 2011) | 283 KB | Ya (`bertinmahieux2011msd`, `belum`) | Artikel ISMIR penuh |
| `58_` | `Nearest neighbor pattern classification` (Cover & Hart, 1967) | 1,0 MB | **Tidak** | Luar tabel `.bib` |
| `59_` | `Coefficient Alpha and the Internal Structure of Tests` (Cronbach, 1951) | 2,2 MB | **Tidak** | Luar tabel `.bib` (sempat diganti/dihapus dari `.bib`) |
| `60_` | `Machine Recognition of Music Emotion A Review` (Yang & Chen, 2012) | 797 KB | **Tidak** | Luar tabel `.bib` |
| `61_` | `Music Emotion Recognition` (Kambaiahgari & Uma Rao, 2021) | 392 KB | **Tidak** | Preprint, luar tabel `.bib` |
| `62_` | `Music Emotion Recognition (Preview Bab 1 dan Daftar Pustaka)` (2011) | 9,5 MB | Parsial (`yang2011music`, `parsial (preview)`) | Hanya pratinjau |
| `63_` | `Recommender Systems Handbook` (Ricci et al., 2011) | 14,1 MB | Ya (`ricci2011recommender`, `belum`) | Buku penuh Ed. 1 |
| `64_` | `Fundamentals of Music Processing` (Müller, 2015) | 52,9 MB | Ya (`muller2015fundamentals`, `belum`) | Buku penuh sangat besar Ed. 1 |
| `65_` | `ITU-T H.870 Erratum 1 (Revisi Gambar 2018 Saja)` (2019) | 466 KB | Parsial (`whoitu2022h870`, `erratum saja (2018)`) | Bukan standar penuh 2022 |

### C. Kendala teknis autentikasi yang ditemukan

- `google_workspace/token.json` kedaluwarsa (`invalid_grant: Token has been expired or revoked`). Jika Anda ingin toolkit Python (`google_workspace/core/sheets_client.py`) aktif kembali, perlu otorisasi ulang manual lewat `python google_workspace/connect_workspace.py`.
- **`gws` CLI tetap terautentikasi penuh.** Pemanggilan langsung `node .../@googleworkspace/cli/run.js` via `subprocess.run(..., shell=False)` juga melewati kendala `cmd.exe` yang memotong karakter `&` pada nama Tab 3 (`📋 Inventaris 64 Sitasi & PDF`).

---

## 3. Rencana Perubahan yang Diusulkan

### Tahap 1: Pembaruan Live Google Spreadsheet (`STUDI LITERATUR`) via `gws` CLI

> [!WARNING]
> Operasi ini menulis langsung ke Google Spreadsheet produksi `1rLIr500lLbXeltTCZLF58RETTJvEALd6SFic8OUHtUY`. Nilai lama dicadangkan terlebih dahulu ke berkas JSON di direktori `scratch/` (sudah tersimpan: `gsheet_tab1_val.json`, `gsheet_tab2_val.json`, `gsheet_tab3_val.json`, `gsheet_tab1_fml.json`, `gsheet_tab3_fml.json`).

1. **Tab 1 (`📚 Matriks Sintesis SOTA`):**
   - Perbarui sel `R2` (tanggal `31 Desember 2026`, jumlah `referensi/ (71 PDF)`).
   - Perbarui baris `P-35` (`R39`, `aziz2025sample`): kolom `G39` dari `tanpa PDF lokal` menjadi `pass`, lalu selaraskan kolom hasil dan keterbatasan dengan temuan audit PDF `52_` (uji data medis `skewness = 1,51`, lolos mulai `n = 60`, anomali Tabel 3.2, dan salah jurnal Kwak & Kim 2017).
   - Tambahkan 9 baris Batch 10 (`P-42` sampai `P-50`, 18 kolom penuh, `Tabel 2.1? = Tidak`, `PDF / Highlight = pass`) dengan ringkasan audit terverifikasi dari catatan `.md` masing-masing:
     - `P-42` `elmawazini2026spearman`, `P-43` `ji2026assumption`, `P-44` `peres2026effect`, `P-45` `ferrando2025likert`, `P-46` `lin2025tukey`, `P-47` `halder2024enhancing`, `P-48` `panda2023audio`, `P-49` `kwak2017central`, `P-50` `yeo2000new`.
   - Perluas rumus KPI pada `R3` dari `:46` menjadi `:55` (`Aktif = 50`, `Tabel 2.1 = 20`, `Highlight pass = 49` jika `gaur2024smooth` tetap `tanpa PDF lokal`, `Arsip = 1`).
2. **Tab 3 (`📋 Inventaris 64 Sitasi & PDF`):**
   - Ubah kolom `E` (*Highlight*) dari `belum` menjadi `pass` untuk 10 baris Batch 10: `R12` (`elmawazini2026spearman`), `R13` (`ji2026assumption`), `R14` (`peres2026effect`), `R17` (`aziz2025sample`), `R19` (`ferrando2025likert`), `R22` (`lin2025tukey`), `R33` (`halder2024enhancing`), `R39` (`panda2023audio`), `R56` (`kwak2017central`), dan `R71` (`yeo2000new`).
   - Perbarui header `R2` dan catatan `R5` agar mencerminkan angka terbaru setelah Batch 10: `59 ber-PDF: 55 pass + 4 belum highlight` (`55, 56, 63, 64`) dan `60 pass total` di `referensi/highlighted/`.
   - Biarkan rumus `R5:R7` dan kolom `N:Q` tetap utuh agar angka kebaruan tetap terhitung otomatis.

### Tahap 2: Rekonsiliasi Mirror Lokal [Spreadsheet-Studi-Literatur.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/Spreadsheet-Studi-Literatur.md)

1. Perbarui frontmatter dan header dari `25 Paper` / `28 November 2026` / 2 tab menjadi **3 tab**, tanggal `31 Desember 2026`, `71 PDF`, dan `64 sitasi aktif`.
2. Selaraskan `P-01` dengan struktur `P-01a` (`gaur2023mooddynamic`) dan `P-01b` (`gaur2024smooth`), serta perbarui `P-35` sesuai Tab 1 *live*.
3. **Selesaikan benturan ID:** tambahkan `P-36` sampai `P-41` dari Tab 1 *live* (`liyanarachchi2025survey`, `lee2021crosscultural`, `montecchio2020skipping`, `jolliffe2016principal`, `itur2015bs1116`, `uu272022pdp`), lalu ubah penomoran 9 paper Batch 10 dari `P-36..P-44` menjadi **`P-42..P-50`**.
4. Tambahkan ringkasan **Tab 3 (`Inventaris 64 Sitasi & PDF`)** lengkap dengan tabel 64 baris yang dihasilkan langsung dari JSON Tab 3 pasca-pembaruan sehingga seluruh **20 citekey yang sebelumnya hilang** di mirror lokal (termasuk buku, *toolchain* Python, `ifpi2025global`, `spotify2024webapi`, `bertinmahieux2011msd`, `whoitu2022h870`) ikut tercakup.

### Tahap 3: Pembaruan Indeks Vault Obsidian

1. [Matriks-Sintesis.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/Matriks-Sintesis.md):
   - Perbarui header `51 berkas PDF (50 aktif)` menjadi **`71 berkas PDF (70 aktif + 21_ arsip)`**.
   - Perbarui kotak kepatuhan sitasi ke angka terverifikasi Tab 3 (`2022` sampai `2026`: `38/64 = 59,4%`, `2024` sampai `2026`: `28/64 = 43,8%`, DOI `55/64 = 85,9%`, `60 pass`, `10` belum di-highlight).
   - Perbaiki entri **`40_` (`uu272022pdp`)** dari `⚠️ wrong_source_pdf` (Bakamla) menjadi status resmi `pass` (UU 27/2022, 50 halaman, 30 Des 2026).
   - Tambahkan catatan ringkas untuk 9 citekey `.bib` yang belum tercantum (`gaur2024smooth`, `yang2011music`, `muller2015fundamentals`, `knees2016music`, `ricci2011recommender`, `ifpi2025global`, `bertinmahieux2011msd`, `spotify2024webapi`, `whoitu2022h870`) lengkap dengan status berkas lokal (`penuh`/`preview`/`erratum`/`web`).
   - Perbarui hitungan berkas di pohon direktori (`01-Tier-1`: 10, `02-Tier-2`: 33, `03-Tier-3`: 20).
2. [04-Literatur-Review/README.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/README.md):
   - Perbarui tanggal (`31 Desember 2026`), hitungan korpus (`71 PDF`, `60 pass`, `63` catatan `.md` di `Papers/`), pindahkan `panda2023audio` dari daftar tanpa PDF lokal, dan cantumkan `52, 53, 54, 57, 66` sampai `71` serta kelompok `55, 56, 58` sampai `65` (status belum highlight).
3. [08-SOP-Peraturan-Workflow-Bedah-Paper-dan-Highlight.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/12-tutorial-catatan/08-SOP-Peraturan-Workflow-Bedah-Paper-dan-Highlight.md):
   - Perbarui angka korpus pada Bagian 1 dan Bagian 10 dari `51 berkas (50 aktif)` menjadi `71 berkas (70 aktif + 21_ arsip)` (dengan catatan bahwa jumlah dapat bertambah seiring batch baru).

### Tahap 4 (Opsional, menunggu keputusan Anda)

- **Highlight dan bedah Batch 11** untuk 4 PDF penuh aktif yang sudah disitasi di `.bib` (`56_` artikel MSD, serta bab inti buku `55_`, `63_`, `64_` dengan cakupan selektif mengingat ukuran `64_` mencapai 52,9 MB), plus keputusan untuk `58_` sampai `61_` (luar `.bib`) dan `62_`/`65_` (parsial/erratum).
- **Sinkronisasi `proposal-penelitian-andryano-123140205/referensi/`** (salin `52_` sampai `71_` dan ganti nama `40_..._BONGKAR.pdf` menjadi nama polos tanpa sufiks `_BONGKAR`).
- **Otorisasi ulang `google_workspace/token.json`** via `python google_workspace/connect_workspace.py`.

---

## 4. Keputusan yang Diperlukan Sebelum Eksekusi

1. **Penulisan ke Google Sheet *live*:** setuju memperbarui Tab 1 (`P-35`, tambah `P-42` sampai `P-50`, rumus `R3`) dan Tab 3 (10 baris Batch 10 ke `pass` + header `R2`/`R5`) langsung via `gws` CLI?
2. **Penempatan baris arsip `P-21` di Tab 1:** tetap di `R46` (lalu `P-42` sampai `P-50` di `R47:R55`) atau pindahkan `P-21` ke baris paling bawah `R55`? (Rumus `COUNTIF/COUNTIFS` bekerja benar pada kedua opsi.)
3. **10 PDF tersisa (`55, 56, 58` sampai `65`):** biarkan berstatus `belum` dulu saat sinkronisasi ini selesai, atau lanjutkan ke **Batch 11** setelah sinkronisasi (misal fokus pada `56_` + bab relevan buku `55_, 63_, 64_`)?
4. **Salinan `proposal-penelitian-andryano-123140205/referensi/`:** tetap dibiarkan di luar cakupan sesuai `08-SOP`, atau ikut disalin `52_` sampai `71_` dan dirapikan nama `40_`?
5. **Ruang lingkup perbaikan `Matriks-Sintesis.md`, `README.md`, dan `08-SOP`:** setuju seluruhnya diperbarui sekaligus agar angka konsisten 100%?

---

## 5. Rencana Verifikasi Pasca-Eksekusi

1. Tarik ulang Tab 1 (`R1:R55`) dan Tab 3 (`R1:R72`) via `gws` CLI (menggunakan `node` + `run.js`), lalu pastikan:
   - Tab 1 `R3` menunjukkan `Aktif = 50`, `Tabel 2.1 = 20`, `Highlight pass = 49`, `Arsip = 1`.
   - Tab 3 menunjukkan `pass = 55`, `belum = 4` (`55, 56, 63, 64`), `2022` sampai `2026 = 38/64 (59,4%)`, `2024` sampai `2026 = 28/64 (43,8%)`.
   - Zero error formula (`#REF!`, `#NAME?`, `#VALUE!`, `#ERROR!`).
2. Jalankan skrip audit silang lokal untuk memastikan **0 benturan ID** antara Tab 1 *live* dan `Spreadsheet-Studi-Literatur.md`, serta **0 citekey `.bib` hilang** dari `Matriks-Sintesis.md` dan mirror lokal Tab 3.
3. Jalankan `python scripts/validate_paper_highlights.py --strict` untuk memastikan status `referensi/highlighted/` tetap `0 errors` (dan 10 PDF `55, 56, 58` sampai `65` tercatat akurat sesuai keputusan Tahap 4).
4. Periksa bebas *em dash* (`—`) dan konsistensi ejaan Indonesia baku pada dokumen `.md` yang diperbarui.

---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
