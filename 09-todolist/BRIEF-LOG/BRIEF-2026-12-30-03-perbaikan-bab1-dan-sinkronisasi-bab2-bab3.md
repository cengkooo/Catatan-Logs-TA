---
title: "Walkthrough Perbaikan Bab I dan Sinkronisasi Lintas Bab"
type: brief-log
date: 2026-12-30
time_wib: "19:15"
status: implemented
category: naskah-latex
topic: "Perbaikan Bab I, Sinkronisasi Bab II-III, dan Biber 2.22"
conversation_id: 4a01b266-a56d-4a5e-ae0b-8d6b3fc939f3
source_artifact: "4a01b266-a56d-4a5e-ae0b-8d6b3fc939f3/walkthrough.md"
daily_log: "[[2026-12-30]]"
prompt_history: "[[Prompt-2026-12-30]]"
paired_artifacts:
  - "[[PLAN-2026-12-30-07-perbaikan-bab1-dan-sinkronisasi-bab2-bab3]]"
related_folders:
  - "proposal-penelitian-andryano-123140205/"
  - "proposal-penelitian-andryano-123140205/chapters/"
  - "Eksperimen/code/"
  - "Eksperimen/results/tables/"
related_files:
  - "proposal-penelitian-andryano-123140205/chapters/chapter-1.tex"
  - "proposal-penelitian-andryano-123140205/chapters/chapter-2.tex"
  - "proposal-penelitian-andryano-123140205/chapters/chapter-3.tex"
  - "proposal-penelitian-andryano-123140205/config/config.sty"
  - "proposal-penelitian-andryano-123140205/thesis.pdf"
tags:
  - todolist
  - brief-log-artifact
  - naskah-latex
  - status/implemented
---

> [!success] Metadata Brief / Walkthrough (BRIEF-LOG) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-12-30, 19:15 WIB
> - **Topik Sesi:** Perbaikan Bab I, Sinkronisasi Bab II-III, dan Biber 2.22
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `4a01b266-a56d-4a5e-ae0b-8d6b3fc939f3/walkthrough.md`
> - **Log Harian:** Daily Log: [[2026-12-30]] | Prompt History: [[Prompt-2026-12-30]]
> - **Pasangan Plan:** [[PLAN-2026-12-30-07-perbaikan-bab1-dan-sinkronisasi-bab2-bab3]]
> - **Folder Terkait:** `proposal-penelitian-andryano-123140205/`, `proposal-penelitian-andryano-123140205/chapters/`, `Eksperimen/code/`, `Eksperimen/results/tables/`
> - **Berkas Terkait:** `proposal-penelitian-andryano-123140205/chapters/chapter-1.tex`, `proposal-penelitian-andryano-123140205/chapters/chapter-2.tex`, `proposal-penelitian-andryano-123140205/chapters/chapter-3.tex`, `proposal-penelitian-andryano-123140205/config/config.sty`, `proposal-penelitian-andryano-123140205/thesis.pdf`
> - **Catatan Realisasi:** Terverifikasi: pytest 20 passed, xelatex + biber + xelatex (x2) exit 0 (73 halaman sebelum perapian ai-statement), 0 error, 0 undefined reference.
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Walkthrough Perbaikan Bab I & Sinkronisasi Lintas Bab

## Ringkasan Perubahan

Seluruh item pada [implementation_plan.md](file:///C:/Users/kadarisman/.gemini/antigravity-cli/brain/4a01b266-a56d-4a5e-ae0b-8d6b3fc939f3/implementation_plan.md) telah dieksekusi tanpa menyentuh `references.bib`, `config/config.sty`, maupun hasil replikasi DMDD/MSD-224 (notebook `gaur_dmdd_replication.ipynb` **tidak** perlu dijalankan ulang).

### 1. Artefak EDA DEAM (`Eksperimen/`)
- [analyze_intra_song.py](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/code/analyze_intra_song.py): menambahkan perhitungan dan pencetakan `median_euclidean_displacement`.
- [deam_intra_song_stats.json](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/results/tables/deam_intra_song_stats.json): diregenerasi dari anotasi DEAM lokal (`DEAM_ROOT`, 1.802 lagu, segmen 15,0 sampai 44,5 s, 0 NaN). Nilai terverifikasi: **`0.1038797193137274` (`0,1039`)**, cocok persis dengan angka di Bab I.

### 2. Bab I ([chapter-1.tex](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/chapters/chapter-1.tex))
- Menghapus hack `\enlargethispage{25pt}` pada baris 2.
- **1.1 Latar Belakang:** memecah kalimat panjang (rerata turun dari **28–35,5 kata/kalimat** [maks. 72] menjadi **20,7–26,1 kata/kalimat**), menghilangkan kata berulang (`turut`: 3× → 0×; `tersebut`: ~9× → 1×), memperbaiki atribusi `Gaur [13] serta Gaur dan Donnelly [14]`, menambah 1 kalimat pembeda terhadap studi *playlist/mood* 2022–2026 sebelum kalimat *gap*, menegaskan *intro/outro* DEAM sebagai **proksi batas segmen stabil klip 45 detik**, menyeragamkan `kuadran I--II (Q1--Q2)`, dan meringkas detail replikasi DMDD/MSD-224 sambil merujuk ke `Subbab 3.5.4`.
- **1.2 Rumusan Masalah:** memperkenalkan notasi `(\textit{Cumulative Boundary Jump Cost} / $\mathcal{CBJC}$)` pada RM2 dan menyelaraskan cakupan diagonal, horizontal, dan vertikal.
- **1.3 Tujuan Penelitian:**
  - Memperbaiki bug arah metrik menjadi **"tanpa menaikkan variansi \textit{Evenness Index} (keseragaman distribusi langkah)"**.
  - Memperjelas hubungan matematis $\mathcal{CBJC} = (M-1)\mathcal{S}$ sehingga uji Wilcoxon difokuskan pada $\mathcal{S}$ dan $\mathcal{CBJC}$ dilaporkan sebagai beban total lintas $M$.
  - Mengunci **Opsi A** (empat rute resmi: `Q3 ke Q1`, `Q1 ke Q2`, `Q1 ke Q4`, dan `Q4 ke Q1`) dengan rincian eksplisit **`4 × 3 × 3 × 15 = 540` daftar putar benchmark** serta **`180` pasangan konfigurasi (`360` total eksekusi)** untuk uji ablasi.
  - Menyelaraskan poin 3 dengan tiga rute stimulus uji dengar (`Q3 ke Q1`, `Q1 ke Q4`, `Q4 ke Q1`).
- **1.4 Batasan Penelitian:** menegaskan detik 15,0–17,5 dan 42,0–44,5 sebagai proksi batas *intro* dan *outro* pada klip DEAM 45 detik.
- **1.6 Sistematika Penulisan:** menyamakan judul `1.6.3 Bab III Metodologi` (sebelumnya `Metodologi Penelitian`), mempertahankan format sub-subbagian **`1.6.1` sampai `1.6.5`** (tercatat di Daftar Isi), dan menambahkan `\needspace{8\baselineskip}` agar seluruh `1.6` ngumpul rapi di halaman 8 (~75% terisi, tanpa halaman 9 yatim).

### 3. Sinkronisasi Bab II & Bab III
- [chapter-2.tex](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/chapters/chapter-2.tex): memperbaiki label `Cohen's Kappa = 0,29` baris Daikoku et al. (2022) di Tabel 2.1 dari `moderat/wajar` menjadi **`cukup/fair`**, serta menyelaraskan teks kotak evaluasi Gambar 2.1 (`540 batch run benchmark dan 180 pasangan ablasi`).
- [chapter-3.tex](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/chapters/chapter-3.tex):
  - Memperbarui `3.1` (Gambar 3.1 dan butir 5) dan `3.5.2` ke **Opsi A** (`Q3 ke Q1`, `Q1 ke Q2`, `Q1 ke Q4`, `Q4 ke Q1`) beserta justifikasi `Q1 ke Q2` dan perkalian `4 × 3 × 3 × 15 = 540`.
  - Menambah kalimat hubungan $\mathcal{CBJC} = (M-1)\mathcal{S}$ di `3.5.1` (Persamaan 3.12).
  - Mengubah `3.5.5` (Uji Ablasi) dari `"seluruh 540 batch run"` menjadi **`180 pasangan konfigurasi (360 total eksekusi)`**.
  - Menambah catatan di `3.6.2` mengapa rute horizontal `Q1 ke Q2` difokuskan di evaluasi komputasional (menjaga durasi sesi 15–20 menit).

---

## Hasil Verifikasi

| Pemeriksaan | Perintah / Sumber | Hasil |
| :--- | :--- | :--- |
| EDA DEAM + Median | `python Eksperimen\code\analyze_intra_song.py` | **Lulus.** `1.802` lagu, `338` pindah kuadran (`18,76%`), `mean=0,1261`, **`median=0,1039`**, `max=0,6004`, `V_range_max=0,5070`, `A_range_max=0,5950`. |
| Unit Test Baseline | `uv run --project Eksperimen pytest Eksperimen/src/tests/test_baseline.py -q` | **20 passed, 6 warnings** (46,44 s). Catatan: `uv run` menyinkronkan ulang paket di venv `ta-experiment`. |
| Audit Sitasi & `aux`/`bbl` | Skrip Python pada `chapter-1..3.tex`, `references.bib`, `thesis.aux`, `thesis.bbl` | **Lulus.** `chapter-1`: 23 unik, `chapter-2`: 36 unik, `chapter-3`: 37 unik; total `64/64` entri `aux` cocok di `bbl`; `0` missing `\ref`/`\eqref`. |
| Audit Anti-Slop & Konsistensi | Skrip Python pada `chapter-1..3.tex` | **Lulus.** `0` em dash, `0` frasa slop, `0` `tanpa menurunkan Evenness`, `0` `Metodologi Penelitian`, `0` `moderat/wajar`, `0` `seluruh 540`. |
| Kompilasi Penuh LaTeX | `xelatex → biber → xelatex → xelatex` | **Lulus (`xe1=0, biber=0, xe2=0, xe3=0`).** Total **`73` halaman** (Biber 2.22 mencetak field `eprint`/tanggal akses IEEE lebih lengkap). `thesis.log`: **`0` undefined references, `0` LaTeX error, `0` fallback warning**. `thesis.blg`: **`0` WARN/ERROR** (`64` citekey). Peringatan `Underfull \hbox` Bab I turun dari **`73` → `44`**, `0` `Overfull \hbox`. |
| Inspeksi Visual PDF | [thesis.pdf](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/thesis.pdf) | **Bab I tepat 8 halaman (`1–8`)**, halaman 9 yatim hilang. Penomoran halaman UNESCO Tabel 8.4 tepat. Heading `3.5` pindah rapi ke puncak hal. 30 bersama `3.5.1`. Tabel 2.1 (hal. 17), `3.5.1–3.5.2` (hal. 30–31), `3.5.5` (hal. 34–35), `3.6.2` (hal. 36), dan `DAFTAR PUSTAKA` (hal. 42) rapi tanpa teks terpotong. |

---

## Status 3 Catatan Tindak Lanjut

1. **Heading `3.5` yatim di dasar halaman 29 (SELESAI):** Ditambahkan `\needspace{7\baselineskip}` sebelum `\subbagian{3.5 ...}` di [chapter-3.tex](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/chapters/chapter-3.tex#L140). Hasil PDF terverifikasi: `3.5` kini mulai di puncak halaman 30 bersama `3.5.1`.
2. **Peringatan generik `biblatex`/`bibtex` (SELESAI):** Backend diubah dari `bibtex` ke `biber` (`Biber 2.22`) di [config.sty](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/config/config.sty#L219-L220) dan komentar perintah kompilasi di [thesis.tex](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/thesis.tex#L6). Seluruh peringatan `Using fall-back bibtex backend`, `Please (re)run BibTeX`, dan `There were undefined references` hilang total (`0` WARN/ERROR di `thesis.blg` maupun `thesis.log`).
3. **Rasio kebaruan referensi (TIDAK dipaksa lewat padding/fabrikasi):** Audit [references.bib](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/references.bib) (`64` sumber aktif, `79,7%` ber-DOI):
   - **Jendela 2022–2026 (Tabel 5.9, min. 50%):** `33/64 (51,6%)` → **LULUS**.
   - **Jendela 2024–2026 (Subbab 8.7, min. 70%):** `22/64 (34,4%)`. Untuk menembus `70%` tanpa menghapus `42` rujukan fondasi (statistik, dataset, ITU-R, UU PDP, buku teks, pustaka Python), dibutuhkan **`+76` sumber baru 2024–2026 (total `140` referensi)**.
   - **Subset SOTA MER/Playlist (`31` paper):** `19/31 (61,3%)` pada 2024–2026 (`27/31 = 87,1%` pada 2022–2026). Untuk menembus `70%` di subset SOTA saja cukup menambah minimal **`+9` paper SOTA asli 2024–2026**.
   - Status saat ini tetap dicatat rapi di **Q4** [02-Bank-Pertanyaan-Dosen.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/03-Bimbingan/02-Bank-Pertanyaan-Dosen.md#L38-L46) untuk konfirmasi bimbingan ke Pak Hafiz.

---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
