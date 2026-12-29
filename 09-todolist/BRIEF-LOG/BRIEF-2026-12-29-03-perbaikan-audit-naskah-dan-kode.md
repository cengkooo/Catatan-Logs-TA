---
title: "Walkthrough: Perbaikan Hasil Audit Naskah Proposal dan Kode Eksperimen"
type: brief-log
date: 2026-12-29
time_wib: "21:31"
status: implemented
category: naskah-audit
topic: "Perbaikan Audit Naskah Proposal & Kode Eksperimen"
conversation_id: fce58a10-f70e-4ae6-ace6-e11f75eb730a
source_artifact: "fce58a10-f70e-4ae6-ace6-e11f75eb730a/walkthrough.md"
daily_log: "[[2026-12-29]]"
prompt_history: "[[Prompt-2026-12-29]]"
paired_artifacts:
  - "[[PLAN-2026-12-29-05-perbaikan-audit-naskah-dan-kode]]"
related_todolist:
  - "[[02-Phase-02-Bab-2-Tinjauan-Pustaka]]"
  - "[[03-Phase-03-Bab-3-Metodologi-Desain]]"
  - "[[10-Task-Migrasi-Template-UNESCO-Bentuk1]]"
related_folders:
  - "Eksperimen/"
  - "Eksperimen/src/"
  - "proposal-penelitian-andryano-123140205/"
  - "proposal-penelitian-andryano-123140205/chapters/"
  - "proposal-penelitian-andryano-123140205/config/"
  - "proposal-penelitian-andryano-123140205/thesis.tex/"
related_files:
  - "Eksperimen/src/models/proposed_trajectory/proposed_generator.py"
  - "Eksperimen/src/tests/test_baseline.py"
  - "proposal-penelitian-andryano-123140205/chapters/appendix.tex"
  - "proposal-penelitian-andryano-123140205/chapters/chapter-2.tex"
  - "proposal-penelitian-andryano-123140205/chapters/chapter-3.tex"
  - "proposal-penelitian-andryano-123140205/config/config.sty"
  - "proposal-penelitian-andryano-123140205/thesis.tex"
tags:
  - todolist
  - brief-log
  - naskah-audit
  - status/implemented
---

> [!success] Metadata Brief / Walkthrough & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-12-29, 21:31 WIB
> - **Topik Sesi:** Perbaikan Audit Naskah Proposal & Kode Eksperimen
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `fce58a10-f70e-4ae6-ace6-e11f75eb730a/walkthrough.md`
> - **Log Harian:** Daily Log: [[2026-12-29]] | Prompt History: [[Prompt-2026-12-29]]
> - **Pasangan Plan:** [[PLAN-2026-12-29-05-perbaikan-audit-naskah-dan-kode]]
> - **Catatan 09-todolist Terkait:** [[02-Phase-02-Bab-2-Tinjauan-Pustaka]], [[03-Phase-03-Bab-3-Metodologi-Desain]], [[10-Task-Migrasi-Template-UNESCO-Bentuk1]]
> - **Folder Terkait:** `Eksperimen/`, `Eksperimen/src/`, `proposal-penelitian-andryano-123140205/`, `proposal-penelitian-andryano-123140205/chapters/`, `proposal-penelitian-andryano-123140205/config/`, `proposal-penelitian-andryano-123140205/thesis.tex/`
> - **Berkas Terkait:** `Eksperimen/src/models/proposed_trajectory/proposed_generator.py`, `Eksperimen/src/tests/test_baseline.py`, `proposal-penelitian-andryano-123140205/chapters/appendix.tex`, `proposal-penelitian-andryano-123140205/chapters/chapter-2.tex`, `proposal-penelitian-andryano-123140205/chapters/chapter-3.tex`, `proposal-penelitian-andryano-123140205/config/config.sty`, `proposal-penelitian-andryano-123140205/thesis.tex`
> - **Navigasi:** [[00-Index-BRIEF-LOG]] | [[00-Index-PLAN]] | [[00-Index-Todolist]]

---

# Walkthrough: Perbaikan Hasil Audit Naskah Proposal dan Kode Eksperimen

Seluruh perubahan yang disetujui pada [[PLAN-2026-12-29-05-perbaikan-audit-naskah-dan-kode|implementation_plan.md]] (**1: ya**, **2: Opsi 2A 70/15/15**, **3: Opsi 3A `gaur_vector` eksplisit**) telah diterapkan dan diverifikasi pada kedua repositori ([proposal-penelitian-andryano-123140205/](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205) dan [Eksperimen/](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen)).

---

## Ringkasan Perubahan

| Berkas | Perubahan Utama |
| :--- | :--- |
| [config.sty](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/config/config.sty) | Menambahkan `\gappto\captionsenglish` (`\figurename` -> `Gambar`, `\tablename` -> `Tabel`). Memecah `\babbaru` memakai `\@ifstar`: `\babbaru` memanggil `\refstepcounter{chapter}` (mereset `figure`, `table`, `equation` serta membuat anchor `hyperref` `chapter.1` sampai `chapter.5`), sedangkan `\babbaru*` tidak menaikkan counter `chapter` dan tetap memakai `\phantomsection`. |
| [thesis.tex](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/thesis.tex#L97) | Mengubah `\babbaru{DAFTAR PUSTAKA}{}` menjadi `\babbaru*{DAFTAR PUSTAKA}{}`. |
| [appendix.tex](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/chapters/appendix.tex) | Mengubah 10 pemanggilan `\babbaru{` menjadi `\babbaru*{` untuk `DAFTAR LAMPIRAN` serta `LAMPIRAN 1` sampai `9`. |
| [chapter-2.tex](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/chapters/chapter-2.tex) | Mengganti `Persamaan~(2.1)` -> `\eqref{eq:remast-fusion}`, `Tabel~2.1` -> `\ref{tab:2.1}`, nomor caption/LOT -> `\thetable`, serta menambahkan `\addtocounter{table}{-1}` tepat sesudah `\end{longtable}` untuk membatalkan kenaikan ganda internal `longtable`. |
| [chapter-3.tex](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/chapters/chapter-3.tex) | Memisahkan normalisasi statis (`[1,0, 9,0]`, rentang teramati `[1,6, 8,4]` / `[1,6, 8,1]`) vs dinamis 2 Hz (sudah di `[-1,0, +1,0]`, rentang stabil `[-0,679353, 0,716]` / `[-0,772351, 0,83]`); menambah catatan `min_periods=1` pada `eq:smooth`; memperbarui split menjadi 70/15/15 stratified (`1.261 / 270 / 271` lagu sesuai `split_summary.json`); memperbaiki penyebut `eq:waypoint` menjadi `M - j`; menyelaraskan `eq:evenness` dengan `metrics.py` (`ddof=1` / pembagi `M-2`, `sqrt(D)`, jarak antarlagu `L_j`, konvensi indeks 1-based vs 0-based); mengganti rujukan `Tabel~3.1` / `3.2` dan `\numberline` menjadi `\ref` / `\thetable`; menyelaraskan narasi Subbab 3.5.5 dengan `stage2_mode="gaur_vector"`. |
| [proposed_generator.py](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/src/models/proposed_trajectory/proposed_generator.py) | Memperbarui docstring; menambah parameter `target_audio_step` pada `_select_candidate`; mengoper `target_audio_step = (dest_audio - last_audio) / max(remaining_steps, 1)` dan `stage2_mode="gaur_vector"` secara eksplisit saat `trajectory_filter=False`; meneruskan `current_step=current_step` ke `query_stage1_knn()`. Jalur `trajectory_filter=True` tidak berubah. |
| [test_baseline.py](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/src/tests/test_baseline.py#L446-L486) | Menambahkan `test_20_ablation_off_uses_explicit_gaur_vector` pada `TestGaurAlgorithmsStandalone` (uji perilaku geometris `TOWARD_DEST` vs `NEAR_REF` dan uji *spy* kontrak argumen `stage2_mode`, `metric`, serta `target_audio_step`). |

*(Berkas lain yang tampak termodifikasi di `git status`, yaitu `chapter-1.tex`, `references.bib`, serta beberapa dokumentasi/log di `Eksperimen/`, merupakan perubahan pra-eksisting sebelum sesi ini dan tidak disentuh.)*

---

## Hasil Pengujian & Verifikasi

### 1. Kompilasi Penuh LaTeX (`thesis.pdf`, 67 halaman)

Perintah: `xelatex -> bibtex -> xelatex -> xelatex` di `proposal-penelitian-andryano-123140205/`.
- **Exit code:** `xelatex1=0 bibtex=0 xelatex2=0 xelatex3=0`.
- **Hasil `thesis.aux` (seluruh label terverifikasi):**
  - Bab II: `eq:remast-fusion` = **`2.1`**, `tab:2.1` = **`2.1`**, `fig:kerangka-pemikiran` = **`2.1`**.
  - Bab III: `fig:alur-penelitian` = **`3.1`**, `eq:norm` = **`3.1`** sampai `eq:spearman` = **`3.15`**, `tab:3.1` = **`3.1`**, `tab:3.2` = **`3.2`**.
- **Hasil `thesis.lof`:** `2.1 Kerangka Pemikiran Penelitian` (hlm. 19), `3.1 Diagram Alir Tahapan Penelitian` (hlm. 20).
- **Hasil `thesis.lot`:** `2.1 Perbandingan Penelitian Terdahulu` (hlm. 14), `3.1 Hasil Replikasi Model Acuan pada DMDD Mood-Only` (hlm. 29), `3.2 Hasil Replikasi pada Irisan DMDD dan MSD-224` (hlm. 30).
- **Pengecekan `{0.x}` tersisa (`.aux`, `.lof`, `.lot`):** **0 temuan**.
- **Pengecekan rujukan *hardcode* & rumus lama di `chapters/*.tex`:** **0 temuan**.
- **Pemeriksaan `thesis.log`:** tidak ada *undefined reference*, *undefined citation*, *multiply-defined label*, maupun *duplicate destination*. Peringatan yang tersisa bersifat pra-eksisting (`bahasam.lbx`, `month={nov}` pada `spotify2024webapi` dengan backend `bibtex`, `Unused \captionsetup[table]`/`[lstlisting]`, serta 2 `Overfull \hbox` lama di `RoBERTa+wav2vec` 7,0 pt dan baris 25 sampai 35 sebesar 1,5 pt).

### 2. Pemeriksaan Visual PDF (`thesis.pdf`)

- **Daftar Tabel (hlm. xiii) & Daftar Gambar (hlm. xiv):** menampilkan `2.1`, `3.1`, `3.2` dan `2.1`, `3.1`.
- **Halaman PDF 33 dan 34 (gambar halaman diperiksa langsung):** caption tercetak tegas sebagai **`Gambar 2.1 Kerangka Pemikiran Penelitian`** dan **`Gambar 3.1 Diagram Alir Tahapan Penelitian`**, seragam dengan teks narasi `Gambar 3.1`.
- **Halaman PDF 36, 37, 38, 41, 42 (Bab III):** rumus `(3.1)`, `(3.2)`, `(3.3)` (`M - j`), `(3.11)` (`1/(M-2)` dan `sqrt(D)`), narasi split 70%/15%/15% (`1.261 / 270 / 271`), serta narasi Subbab 3.5.5 (`gaur_vector`) terbaca jernih di dalam margin UNESCO (`15,5 x 23 cm`). Catatan kosmetik kecil: nomor `(3.1)` dan `(3.13)` turun tepat di bawah baris rumus karena persamaan cukup panjang di lebar kertas UNESCO (bukan *overfull hbox*, tetap terbaca utuh).
- **Daftar Pustaka & Lampiran 1 sampai 9:** tampil bersih tanpa prefix nomor bab.

### 3. Uji Unit Python (`ta-experiment`, Python 3.11.15)

Perintah: `C:\dev\venvs\ta-experiment\Scripts\python.exe -m unittest src/tests/test_baseline.py -v` (di `Eksperimen/`).
- **Hasil:** **`Ran 20 tests in 16.928s -> OK`** (`PY_EXIT_CODE: 0`), termasuk:
  - `test_11_playlist_waypoint_no_off_by_one` ... `ok`
  - `test_14_proposed_generator_waypoint_no_off_by_one` ... `ok`
  - `test_16_stage2_gaur_vector_jaccard_and_random` ... `ok`
  - `test_20_ablation_off_uses_explicit_gaur_vector` ... `ok`

*(Catatan: `test_01` sampai `test_14` memakai `allow_synthetic=True` hanya untuk uji alur unit sesuai desain `test_baseline.py` dan bukan untuk tabel tesis.)*

---

## Catatan Tindak Lanjut TA 2

- Saat menjalankan eksperimen komparatif utama TA 2, pastikan skrip runner memuat `deam_{train,val,test}_manifest.csv` (`1.261 / 270 / 271`) agar sesuai dengan protokol yang kini tertulis di Subbab 3.2.
- Opsional kosmetik: bila ingin nomor `(3.1)` dan `(3.13)` sejajar satu baris dengan rumus, keduanya dapat dirapikan memakai `\resizebox` atau pemecahan dua baris `align`.


---

Navigasi: [[00-Index-BRIEF-LOG]] | [[00-Index-PLAN]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
