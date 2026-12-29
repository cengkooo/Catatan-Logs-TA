---
title: "Walkthrough Perbaikan Konsistensi Replikasi Gaur (2023) & DEAM"
type: brief-log
date: 2026-12-29
time_wib: "20:53"
status: implemented
category: naskah-audit
topic: "Perbaikan Konsistensi v2 Replikasi Gaur vs DEAM"
conversation_id: 483f64e0-5f22-48c4-9c8b-9c2040411c63
source_artifact: "483f64e0-5f22-48c4-9c8b-9c2040411c63/walkthrough.md"
daily_log: "[[2026-12-29]]"
prompt_history: "[[Prompt-2026-12-29]]"
paired_artifacts:
  - "[[PLAN-2026-12-29-04-perbaikan-konsistensi-gaur-vs-deam-v2]]"
related_todolist:
  - "[[06-Task-Baseline-KNN-Gaur]]"
  - "[[01-Phase-01-Bab-1-Pendahuluan]]"
  - "[[03-Phase-03-Bab-3-Metodologi-Desain]]"
related_folders:
  - "Catatan-Memori/Catatan-Memori-Logs/"
  - "Catatan-Memori/Catatan-Memori-Logs/01-Sprints/"
  - "Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/"
  - "Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/"
  - "Eksperimen/"
  - "Eksperimen/results/"
  - "Slides/"
  - "Slides/02-Progress/"
  - "google_workspace/"
  - "google_workspace/google_sheets/"
  - "proposal-penelitian-andryano-123140205/"
  - "proposal-penelitian-andryano-123140205/chapters/"
related_files:
  - "Catatan-Memori/Catatan-Memori-Logs/01-Sprints/Sprint-2-Bab2-Baseline.md"
  - "Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/Rencana-Penguatan-Latar-Belakang-Bukti-Asumsi-Hipotesis.md"
  - "Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/12-Bedah-Hasil-Replikasi-Gaur-2023.md"
  - "Eksperimen/results/tables/deam_intra_song_stats.json"
  - "Slides/02-Progress/01-Minggu-01-Baseline-DEAM/progres_m01.typ"
  - "google_workspace/google_sheets/overhaul_sempro_spreadsheet.py"
  - "proposal-penelitian-andryano-123140205/chapters/chapter-1.tex"
  - "proposal-penelitian-andryano-123140205/chapters/chapter-3.tex"
  - "proposal-penelitian-andryano-123140205/references.bib"
tags:
  - todolist
  - brief-log
  - naskah-audit
  - status/implemented
---

> [!success] Metadata Brief / Walkthrough & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-12-29, 20:53 WIB
> - **Topik Sesi:** Perbaikan Konsistensi v2 Replikasi Gaur vs DEAM
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `483f64e0-5f22-48c4-9c8b-9c2040411c63/walkthrough.md`
> - **Log Harian:** Daily Log: [[2026-12-29]] | Prompt History: [[Prompt-2026-12-29]]
> - **Pasangan Plan:** [[PLAN-2026-12-29-04-perbaikan-konsistensi-gaur-vs-deam-v2]]
> - **Catatan 09-todolist Terkait:** [[06-Task-Baseline-KNN-Gaur]], [[01-Phase-01-Bab-1-Pendahuluan]], [[03-Phase-03-Bab-3-Metodologi-Desain]]
> - **Folder Terkait:** `Catatan-Memori/Catatan-Memori-Logs/`, `Catatan-Memori/Catatan-Memori-Logs/01-Sprints/`, `Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/`, `Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/`, `Eksperimen/`, `Eksperimen/results/`, `Slides/`, `Slides/02-Progress/`, `google_workspace/`, `google_workspace/google_sheets/`, `proposal-penelitian-andryano-123140205/`, `proposal-penelitian-andryano-123140205/chapters/`
> - **Berkas Terkait:** `Catatan-Memori/Catatan-Memori-Logs/01-Sprints/Sprint-2-Bab2-Baseline.md`, `Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/Rencana-Penguatan-Latar-Belakang-Bukti-Asumsi-Hipotesis.md`, `Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/12-Bedah-Hasil-Replikasi-Gaur-2023.md`, `Eksperimen/results/tables/deam_intra_song_stats.json`, `Slides/02-Progress/01-Minggu-01-Baseline-DEAM/progres_m01.typ`, `google_workspace/google_sheets/overhaul_sempro_spreadsheet.py`, `proposal-penelitian-andryano-123140205/chapters/chapter-1.tex`, `proposal-penelitian-andryano-123140205/chapters/chapter-3.tex` (+1 lainnya di frontmatter)
> - **Navigasi:** [[00-Index-BRIEF-LOG]] | [[00-Index-PLAN]] | [[00-Index-Todolist]]

---

# Walkthrough Perbaikan Konsistensi Replikasi Gaur (2023) & DEAM

Seluruh perubahan pada rencana [[PLAN-2026-12-29-04-perbaikan-konsistensi-gaur-vs-deam-v2|implementation_plan.md]] (Tier 1 dan seluruh 7 kelompok Tier 2) telah dieksekusi dan diverifikasi.

## Perubahan yang Dilakukan

### 1. Replikasi Gaur vs Tabel 18 & Sitasi
- [12-Bedah-Hasil-Replikasi-Gaur-2023.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/12-Bedah-Hasil-Replikasi-Gaur-2023.md):
  - Baris 19 diperbaiki menjadi `"delapan eksekusi (*run*) aktif Weights & Biases (W&B) *cloud* (setelah satu *run dummy* dihapus)"`. Judul Tabel 1 dipertahankan karena menampilkan 9 baris historis (`8 aktif + 1 dummy dihapus`).
  - §4.4 dilengkapi perbandingan jujur terhadap Tabel 18 tesis Gaur (2023): rute tunggal terendah replikasi (`Vertical_Q3_to_Q2` / `Vertical_Q2_to_Q3`) dibandingkan `II <-> III` (`1.770` titik unik, `0,8888–0,8897`) dan `Horizontal I <-> II` terendah (`0,7946–0,7961`) di Tabel 18 Gaur, beserta penyebabnya (pergeseran titik asal akibat *min-max scaling* di `dmdd_loader.py`: `Q2` menyusut `832 -> 497` dan `Q4` naik `339 -> 622`, plus `5` pasangan acak per konfigurasi).
  - Dua placeholder `[RUJUKAN DIPERLUKAN]` di §6 diganti sitasi `(Spotify for Developers, 2024)` dengan cakupan pembatasan yang presisi (aplikasi baru dan *development mode* tanpa persetujuan *extended quota* sebelum 27 Nov 2024), dan ditambahkan sebagai entri #7 di Daftar Referensi Terverifikasi.
  - Rujukan baris §7 diselaraskan ke `chapter-1.tex` (baris 17) dan `chapter-3.tex` (baris 127–130, 174–208).
- [references.bib](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/references.bib): ditambahkan entri `bertinmahieux2011msd` (4 penulis lengkap, ISMIR 2011, hlm. 591–596, DOI `10.7916/D8NZ8J07`) dan `spotify2024webapi` (27 Nov 2024, URL terverifikasi HTTP `200`).

### 2. Regenerasi JSON DEAM 2 Hz & Sinkronisasi Aset Slide
- [deam_intra_song_stats.json](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/results/tables/deam_intra_song_stats.json) diregenerasi via `python Eksperimen\code\analyze_intra_song.py` (`15.0s - 44.5s`, `60` *frame*, `0 NaN`).
- `Slides\scripts\sync_experiment_assets.ps1` dijalankan penuh sehingga 22 berkas gambar/tabel/playlist terbaru (termasuk `deam_intra_song_stats.json` dan 5 grafik replikasi DMDD/MSD-224) tersinkronisasi ke `Slides/assets/experiments/`.

### 3. Naskah LaTeX (`proposal-penelitian-andryano-123140205/`, cabang `TA-123140205-Latex`)
- [chapter-1.tex](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/chapters/chapter-1.tex#L17): mengganti klaim *batch 540* DEAM pra-patch dengan hasil replikasi mandiri DMDD (`4.500`) dan MSD-224 (`1.800`) + acuan Tabel 18 Gaur, sambil mempertahankan data motivasi DEAM 2 Hz (`18,76%`, `338/1.802`, $\Delta = 0{,}1261$, maks. `0,6004`) di baris 15.
- [chapter-3.tex](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/chapters/chapter-3.tex):
  - Subbab 3.4 diperbarui ke lingkungan aktual: Google Colab (`NVIDIA Tesla T4`, `15.360 MiB`, CUDA `13.0`, Python `3.13.18`, `pytest 9.2.0`, `wandb 0.32.0`, commit `c51c8bb`) dan lokal `redmibook-cpu` (`Intel Core i3-1115G4`, RAM `8 GB`, Windows 10 build `10.0.19045`, Python `3.11.15`, `librosa 0.11.0`, `scipy 1.17.1`, `scikit-learn 1.9.1`, `numpy 2.4.6`, `pandas 3.1.2`, `h5py 3.16.0`, `wandb 0.32.0`; catatan `torch` disiapkan di GPU Colab untuk TA 2).
  - Subbab 3.5.2 menegaskan bahwa Baseline Gaur akan dieksekusi ulang pada korpus DEAM di TA 2 (*apple-to-apple*).
  - Subbab 3.5.4 (Tabel 3.1 & Tabel 3.2) diganti menjadi hasil replikasi DMDD *mood-only* (`n = 4.500`) dan irisan DMDD ∩ MSD-224 (`n = 1.800`) berdampingan dengan acuan Tabel 15 & Tabel 18 Gaur (2023), termasuk catatan pembatasan Spotify Web API dan pergeseran titik asal *min-max scaling*.

### 4. Slide & Catatan Tier 1 + Tier 2
- **Tier 1:** [progres_m01.typ](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Slides/02-Progress/01-Minggu-01-Baseline-DEAM/progres_m01.typ), `05-Eksperimen/{04,05,09,Alur-Uji-Coba-Baseline-Gaur.md,.canvas}`, [Sprint-2-Bab2-Baseline.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/01-Sprints/Sprint-2-Bab2-Baseline.md), dan 6 berkas `06-Naskah-Draft/` (kedua skenario).
- **Tier 2 (seluruh 7 kelompok):** kalender `Padat-2A.md`, [Rencana-Penguatan-Latar-Belakang-Bukti-Asumsi-Hipotesis.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/Rencana-Penguatan-Latar-Belakang-Bukti-Asumsi-Hipotesis.md) (termasuk baris 258 & 260 dengan `{,}` LaTeX yang tertangkap scan verifikasi), `10-Slides/Progress/{02,03}`, `11-Catatan-Belajar/` (2 berkas), `09-todolist/{00,01,06,10,12,13,14,16}*.md`, `Eksperimen/docs/{PENJELASAN_KODE_DAN_GAP.md,PANDUAN_VALIDASI_DAN_TESTING.md}` (status dual-mode `kbins` vs `iqr_clip` akurat per 29 Des 2026), dan [overhaul_sempro_spreadsheet.py](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/google_workspace/google_sheets/overhaul_sempro_spreadsheet.py#L283).
- **Tier 3:** arsip historis, log harian, riwayat prompt, dan kode aktif `preprocessing.py` sengaja tidak diubah.

## Hasil Verifikasi

| Pemeriksaan | Hasil |
| :--- | :--- |
| `analyze_intra_song.py` & paritas JSON | Identik (`JSON IDENTICAL: True`): `338 / 1.802` (`18.7569%`), `mean_disp = 0.126060`, `max_disp = 0.600427`. |
| Validasi Canvas JSON & syntax Python | `Canvas JSON OK`; `Spreadsheet py_compile OK`. |
| Scan sisa klaim lama di berkas aktif | Nol sisa `98,11` / `98.11` / `98{,}11` / `0,1937` / `0.1937` / `0{,}1937` / `RUJUKAN DIPERLUKAN`. Satu-satunya hit `"Sembilan Eksekusi"` yang tersisa adalah judul Tabel 1 riwayat W&B di `12-Bedah:29` (disengaja). |
| `typst compile --root Slides progres_m01.typ` | `TYPST_EXIT=0` (`696.098` byte di `%TEMP%\progres_m01_check.pdf`). Pemeriksaan visual slide 12, 15, dan 23: rapi, tanpa *overflow*. |
| `xelatex` -> `bibtex` -> `xelatex` (×2) pada `thesis.tex` | `XELATEX_EXIT=0`; `thesis.bbl` `68.106` byte (`0` warning/error BibTeX); `thesis.pdf` `769.391` byte (`66` halaman total). Pemeriksaan visual hal. fisik 17–18 (Bab I) dan 40–45 (Bab III §3.4, Tabel 3.1, Tabel 3.2): pas di dalam batas UNESCO `15,5 × 23 cm`, nol `[?]`. |
| Audit sitasi `thesis.bbl` | `49` referensi aktif (termasuk `bertinmahieux2011msd` [2011] dan `spotify2024webapi` [2024]); `>=2024` (3 tahun): `14/49` (`28,6%`); `>=2022` (5 tahun): `24/49` (`49,0%`). |

## Catatan Minor & Langkah Selanjutnya

1. **Rasio kebaruan pustaka:** saat ini `14/49` (`28,6%`) terbitan `2024–2026` (pedoman ITERA meminta `≥70%` dalam 3 tahun terakhir). Penambahan rujukan lama `bertinmahieux2011msd` dan `spotify2024webapi` tidak memicu error, namun perlu tetap dipantau saat finalisasi Bab II.
2. **Peringatan kosmetik kecil (tidak menghalangi kompilasi):**
   - `thesis.log` mencatat dua `Overfull \hbox` lama (`1.5pt` dan `7.0pt`) dan satu `There were undefined references` tanpa nama label `Undefined` spesifik (seluruh sitasi `[9]–[46]` teresolusi normal).
   - Di `thesis.pdf` hal. 44, baris `Sumber:` Tabel 3.2 sedikit merenggang (*justified*), dan di slide 23 `progres_m01.typ` subjudul masih menulis `"Ringkasan metrik replikasi DEAM"` (isi tabelnya sudah DMDD & MSD-224).
   - Berkas `Slides\02-Progress\01-Minggu-01-Baseline-DEAM\progres_m01.pdf` di repo belum ditimpa karena kompilasi verifikasi diarahkan ke `%TEMP%`.
3. **Commit Git belum dilakukan** pada ketiga repo (`Eksperimen`, `proposal-penelitian-andryano-123140205`, dan `Catatan-Memori-Logs`) sesuai batas aman agar Anda bisa meninjau `git diff` terlebih dahulu.


---

Navigasi: [[00-Index-BRIEF-LOG]] | [[00-Index-PLAN]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
