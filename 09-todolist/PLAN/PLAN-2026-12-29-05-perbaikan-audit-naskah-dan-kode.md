---
title: "Rencana Implementasi Komprehensif: Perbaikan Audit Naskah Proposal dan Kode Eksperimen"
type: plan
date: 2026-12-29
time_wib: "21:24"
status: implemented
category: naskah-audit
topic: "Perbaikan Audit Naskah Proposal & Kode Eksperimen"
conversation_id: fce58a10-f70e-4ae6-ace6-e11f75eb730a
source_artifact: "fce58a10-f70e-4ae6-ace6-e11f75eb730a/implementation_plan.md"
daily_log: "[[2026-12-29]]"
prompt_history: "[[Prompt-2026-12-29]]"
paired_artifacts:
  - "[[BRIEF-2026-12-29-03-perbaikan-audit-naskah-dan-kode]]"
related_todolist:
  - "[[02-Phase-02-Bab-2-Tinjauan-Pustaka]]"
  - "[[03-Phase-03-Bab-3-Metodologi-Desain]]"
  - "[[10-Task-Migrasi-Template-UNESCO-Bentuk1]]"
related_folders:
  - "Eksperimen/"
  - "Eksperimen/AGENTS.md/"
  - "Eksperimen/docs/"
  - "Eksperimen/src/"
  - "proposal-penelitian-andryano-123140205/"
  - "proposal-penelitian-andryano-123140205/chapters/"
  - "proposal-penelitian-andryano-123140205/config/"
  - "proposal-penelitian-andryano-123140205/thesis.pdf/"
  - "proposal-penelitian-andryano-123140205/thesis.tex/"
related_files:
  - "Eksperimen/AGENTS.md"
  - "Eksperimen/docs/baseline_gaur_README.md"
  - "Eksperimen/src/models/proposed_trajectory/proposed_generator.py"
  - "Eksperimen/src/tests/test_baseline.py"
  - "proposal-penelitian-andryano-123140205/chapters/appendix.tex"
  - "proposal-penelitian-andryano-123140205/chapters/chapter-2.tex"
  - "proposal-penelitian-andryano-123140205/chapters/chapter-3.tex"
  - "proposal-penelitian-andryano-123140205/config/config.sty"
  - "proposal-penelitian-andryano-123140205/thesis.pdf"
  - "proposal-penelitian-andryano-123140205/thesis.tex"
tags:
  - todolist
  - plan-artifact
  - naskah-audit
  - status/implemented
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-12-29, 21:24 WIB
> - **Topik Sesi:** Perbaikan Audit Naskah Proposal & Kode Eksperimen
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `fce58a10-f70e-4ae6-ace6-e11f75eb730a/implementation_plan.md`
> - **Log Harian:** Daily Log: [[2026-12-29]] | Prompt History: [[Prompt-2026-12-29]]
> - **Pasangan Brief-Log:** [[BRIEF-2026-12-29-03-perbaikan-audit-naskah-dan-kode]]
> - **Catatan 09-todolist Terkait:** [[02-Phase-02-Bab-2-Tinjauan-Pustaka]], [[03-Phase-03-Bab-3-Metodologi-Desain]], [[10-Task-Migrasi-Template-UNESCO-Bentuk1]]
> - **Folder Terkait:** `Eksperimen/`, `Eksperimen/AGENTS.md/`, `Eksperimen/docs/`, `Eksperimen/src/`, `proposal-penelitian-andryano-123140205/`, `proposal-penelitian-andryano-123140205/chapters/`, `proposal-penelitian-andryano-123140205/config/`, `proposal-penelitian-andryano-123140205/thesis.pdf/`, `proposal-penelitian-andryano-123140205/thesis.tex/`
> - **Berkas Terkait:** `Eksperimen/AGENTS.md`, `Eksperimen/docs/baseline_gaur_README.md`, `Eksperimen/src/models/proposed_trajectory/proposed_generator.py`, `Eksperimen/src/tests/test_baseline.py`, `proposal-penelitian-andryano-123140205/chapters/appendix.tex`, `proposal-penelitian-andryano-123140205/chapters/chapter-2.tex`, `proposal-penelitian-andryano-123140205/chapters/chapter-3.tex`, `proposal-penelitian-andryano-123140205/config/config.sty` (+2 lainnya di frontmatter)
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Rencana Implementasi Komprehensif: Perbaikan Audit Naskah Proposal dan Kode Eksperimen

## Goal Description

Menyelesaikan secara tuntas tiga kelompok temuan audit pada [thesis.pdf](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/thesis.pdf) dan repositori [Eksperimen/](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen), beserta dua temuan tambahan LaTeX yang ditemukan saat audit langsung terhadap berkas `.aux`, `.log`, `.pdf`, dan dataset mentah DEAM.

### Keputusan Pengguna yang Telah Dikonfirmasi

| No. | Keputusan Desain | Pilihan Final | Dampak Implementasi |
| :---: | :--- | :--- | :--- |
| 1 | Label bahasa caption gambar dan tabel di `config/config.sty` | **Ya** | Menambahkan `\gappto\captionsenglish` untuk mengubah `Figure` menjadi `Gambar` dan `Table` menjadi `Tabel` |
| 2 | Rasio split korpus DEAM | **Opsi 2A (70/15/15 stratified)** | Menyamakan `chapter-3.tex:68` dengan `split_summary.json` (`train=1.261`, `val=270`, `test=271`, total `1.802`) |
| 3 | Perilaku `trajectory_filter=False` (ablasi OFF) | **Opsi 3A (`gaur_vector` eksplisit)** | Mengoper `target_audio_step` dan `stage2_mode="gaur_vector"` di `proposed_generator.py`, serta menyelaraskan narasi Subbab 3.5.5 |

> [!NOTE]
> Belum ada berkas naskah maupun kode sumber di repositori yang diubah. Eksekusi dilakukan setelah Anda menyetujui rencana final ini.

---

## Ringkasan Akar Masalah dan Arsitektur Perbaikan

```mermaid
flowchart LR
    subgraph Before["Kondisi Saat Ini (Bermasalah)"]
        A1["config.sty: \\babbaru tanpa \\refstepcounter{chapter}"] --> A2["chapter = 0 di seluruh naskah"]
        A2 --> A3["Persamaan (0.1)-(0.16), Figure 0.1-0.2, tab:2.1=0.1, tab:3.1=0.3, tab:3.2=0.4"]
        B1["chapter-2.tex: longtable menaikkan counter tabel ganda"] --> A3
        C1["polyglossia english: caption mencetak Figure/Table"] --> A3
        D1["chapter-3.tex: split 80/20 (1.442/360) vs manifest 70/15/15"] --> D2["Inkonsistensi dokumen vs artefak"]
        E1["chapter-3.tex: eq:norm, eq:waypoint, eq:evenness"] --> E2["Beda dengan deam_loader, stage1_knn, metrics.py"]
        F1["proposed_generator.py: tanpa target_audio_step"] --> F2["Jatuh diam-diam ke static_last"]
    end

    subgraph After["Target Setelah Perbaikan"]
        G1["\\babbaru (Bab I-V) + \\babbaru* (DP & Lampiran)"] --> G2["chapter 1-5, reset figure/table/equation"]
        G2 --> G3["Persamaan (2.1), (3.1)-(3.15); Gambar 2.1, 3.1; Tabel 2.1, 3.1, 3.2"]
        H1["\\addtocounter{table}{-1} sesudah longtable"] --> G3
        I1["\\gappto\\captionsenglish -> Gambar/Tabel"] --> G3
        J1["chapter-3.tex selaras 70/15/15 (1.261/270/271)"] --> J2["Siap tuning w di val, uji akhir di test"]
        K1["eq:norm, eq:smooth, eq:waypoint, eq:evenness diselaraskan"] --> K2["100% akurat untuk Code Walkthrough"]
        L1["stage2_mode='gaur_vector' + target_audio_step eksplisit"] --> L2["Ablasi OFF adil dan terverifikasi unit test"]
    end
```

---

## Inventaris Bukti Audit Terverifikasi

### A. Bukti `thesis.aux`, `thesis.lof`, `thesis.lot`, dan `thesis.pdf`

| Elemen | Label | Nilai `thesis.aux` Saat Ini | Nilai Tampil di PDF Saat Ini | Target Setelah Perbaikan |
| :--- | :--- | :---: | :--- | :---: |
| Persamaan REMAST (Bab II) | `eq:remast-fusion` | `0.1` | `(0.1)` (narasi *hardcode* `(2.1)`) | `2.1` |
| Tabel SOTA (Bab II) | `tab:2.1` | `0.1` | `Tabel 2.1` (*hardcode*; `longtable` menaikkan ke `2`) | `2.1` (counter akhir Bab II tetap `1`) |
| Gambar Kerangka Pemikiran | `fig:kerangka-pemikiran` | `0.1` | `Figure 0.1` (`lof`: `0.1`) | `Gambar 2.1` (`lof`: `2.1`) |
| Gambar Diagram Alir | `fig:alur-penelitian` | `0.2` | `Figure 0.2` (`lof`: `0.2`, narasi `Gambar 0.2`) | `Gambar 3.1` (`lof`: `3.1`) |
| Persamaan Bab III (15 buah) | `eq:norm` sampai `eq:spearman` | `0.2` sampai `0.16` | `(0.2)` sampai `(0.16)` | `(3.1)` sampai `(3.15)` |
| Tabel Replikasi DMDD | `tab:3.1` | `0.3` | `Tabel 3.1` (*hardcode*) | `3.1` |
| Tabel Replikasi MSD-224 | `tab:3.2` | `0.4` | `Tabel 3.2` (*hardcode*) | `3.2` |

Pemetaan rinci 16 label persamaan (`eq:*`) yang akan bergeser otomatis:

| Label | Bab | Nilai Lama | Nilai Baru | Fungsi / Padanan Kode Aktual |
| :--- | :---: | :---: | :---: | :--- |
| `eq:remast-fusion` | II | `0.1` | **`2.1`** | Ilustrasi adaptasi fusi inersia REMAST (konseptual) |
| `eq:norm` | III | `0.2` | **`3.1`** | `deam_loader.py:109-110` (anotasi statis saja; dinamis sudah `[-1, 1]`) |
| `eq:smooth` | III | `0.3` | **`3.2`** | `trajectory_extractor.py:25-32` (`rolling(window=3, center=True, min_periods=1)`) |
| `eq:waypoint` | III | `0.4` | **`3.3`** | `stage1_knn.py:23-43` (sebelumnya penyebut salah `(M-1)-j`; target `M-j`) |
| `eq:knn-dist` | III | `0.5` | **`3.4`** | `stage1_knn.py:96` (`KD-Tree` Euclidean pada koordinat V-A unik) |
| `eq:traj-vec` | III | `0.6` | **`3.5`** | `trajectory_extractor.py:80-95` (`outro_va - intro_va`, 6 sampel awal/akhir) |
| `eq:target-vec` | III | `0.7` | **`3.6`** | `proposed_generator.py:131` (`target_dir = s_dest_va - s_last_va`) |
| `eq:cos-sim` | III | `0.8` | **`3.7`** | `trajectory_alignment.py:14-23` (guard `norm < 1e-8 -> 0.0`) |
| `eq:bjc` | III | `0.9` | **`3.8`** | `trajectory_alignment.py:26-31` (`norm(cand_intro_va - prev_outro_va)`) |
| `eq:score` | III | `0.10` | **`3.9`** | `trajectory_alignment.py:41-59` (`w_audio=0.4, w_traj=0.3, w_bjc=0.3`) |
| `eq:smoothness` | III | `0.11` | **`3.10`** | `trajectory_metrics.py:10-26` (kunci output `mean_bjc`) |
| `eq:evenness` | III | `0.12` | **`3.11`** | `metrics.py:77-97` (sebelumnya salah; diselaraskan ke `ddof=1`, `sqrt(D)`, lagu `L_j`) |
| `eq:cbjc` | III | `0.13` | **`3.12`** | `trajectory_metrics.py:22` (kunci output `cbjc`) |
| `eq:stimulus` | III | `0.14` | **`3.13`** | Desain stimulus uji dengar TA 2 (15 s outro + 15 s intro) |
| `eq:cronbach` | III | `0.15` | **`3.14`** | Analisis statistik TA 2 (*Cronbach's Alpha*) |
| `eq:spearman` | III | `0.16` | **`3.15`** | Analisis statistik TA 2 (*Spearman rank correlation*) |

> [!TIP]
> Seluruh rujukan di `chapter-3.tex` sudah memakai `Persamaan~\eqref{...}` sehingga akan ikut berubah otomatis dari `(0.x)` menjadi `(3.x)`. Perhatikan docstring `trajectory_extractor.py:7` yang menulis `matching Equation (3.2) in Chapter 3`: setelah perbaikan ini, nomor `eq:smooth` di PDF benar-benar menjadi **(3.2)** sehingga docstring tersebut kembali akurat.

### B. Bukti Verifikasi Dataset Mentah DEAM & Manifest Split

1. **Rentang nilai mentah DEAM (dibaca langsung dari `Eksperimen/src/data/raw/DEAM/`):**
   - `static_annotations_averaged_songs_1_2000.csv` (1.744 baris): `valence_mean` `1,6` sampai `8,4`; `arousal_mean` `1,6` sampai `8,1`.
   - `static_annotations_averaged_songs_2000_2058.csv` (58 baris): `valence_mean` `3,0` sampai `7,2`; `arousal_mean` `3,0` sampai `7,0`.
   - Gabungan statis (1.802 baris): skala Likert `[1,0, 9,0]`, dinormalisasi di `deam_loader.py:109-110` dengan `np.clip((x - 5.0) / 4.0, -1.0, 1.0)` (identik secara aljabar dengan $2 \cdot \frac{x - 1}{9 - 1} - 1$).
   - `valence.csv` dinamis 2 Hz (1.802 baris, 1.223 kolom sampel): seluruh kolom `-0,832` sampai `0,716`; segmen stabil detik 15,0 sampai 44,5 (60 kolom, 0 NaN) **`-0,679353` sampai `0,716`**.
   - `arousal.csv` dinamis 2 Hz (1.802 baris, 1.224 kolom sampel): seluruh kolom `-0,772351` sampai `0,898`; segmen stabil detik 15,0 sampai 44,5 (60 kolom, 0 NaN) **`-0,772351` sampai `0,83`**.
2. **Integritas manifest split 70/15/15 (`Eksperimen/src/data/splits/`):**
   - `deam_train_manifest.csv`: **1.261** lagu unik (69,98%): Q3 519 (41,16%), Q1 416 (32,99%), Q4 166 (13,16%), Q2 160 (12,69%).
   - `deam_val_manifest.csv`: **270** lagu unik (14,98%): Q3 111 (41,11%), Q1 89 (32,96%), Q2 35 (12,96%), Q4 35 (12,96%).
   - `deam_test_manifest.csv`: **271** lagu unik (15,04%): Q3 112 (41,33%), Q1 89 (32,84%), Q4 36 (13,28%), Q2 34 (12,55%).
   - Irisan antarhimpunan: train-val = `0`, train-test = `0`, val-test = `0`, gabungan unik = **`1.802`**.
   - Pembanding: `split_utils.py:create_catalog_query_split(..., 0.80, random_state=42)` secara aktual menghasilkan `1.441 / 361` (bukan `1.442 / 360` seperti tertulis di `chapter-3.tex:68`).

### C. Verifikasi Analitik Formula Waypoint ($M = 4$, Indeks `0, 1, 2, 3`)

Misalkan $\mathbf{p}_{\mathrm{start}} = (0, 0)$ di indeks `0` dan $\mathbf{p}_{\mathrm{target}} = (1, 1)$ di indeks `3` (`total_steps = 3`):

| Iterasi `j` (`current_step`) | Lagu Terakhir (`last_idx = j - 1`) | Rumus Lama `(M - 1) - j` (Salah) | Rumus Baru `M - j` (Benar) | Nilai di Kode & `test_11`/`test_14` |
| :---: | :---: | :---: | :---: | :---: |
| `j = 1` | `L_0` (indeks `0`) | `(4 - 1) - 1 = 2` (lompat 50%) | `4 - 1 = 3` (langkah 33,3%) | `(current_step=0, total_steps=3, rem=3)` |
| `j = 2` | `L_1` (indeks `1`) | `(4 - 1) - 2 = 1` (**melompat ke target!**) | `4 - 2 = 2` (langkah 50% sisa jarak) | `(current_step=1, total_steps=3, rem=2)` |

### D. Perbandingan Detail `eq:evenness` vs `metrics.py:calculate_evenness_variance`

| Aspek | Naskah Saat Ini (`chapter-3.tex:146`) | Kode Aktual (`metrics.py:77-97`) | Dampak Numerik |
| :--- | :--- | :--- | :--- |
| Vektor input | *Waypoint* target $\mathbf{w}_j$ | Fitur lagu terpilih $\mathbf{x}_{L_j}$ (V-A $D=2$ atau PCA $D=12$) | Mengukur jarak lagu nyata, bukan jarak titik acuan ideal |
| Normalisasi dimensi | Tanpa $\sqrt{D}$ | `step_rmse = l2_norms / np.sqrt(d)` | Variansi V-A berkurang faktor $\frac{1}{2}$; PCA 12D faktor $\frac{1}{12}$ |
| Pembagi variansi | $M - 1$ (populasi) | `np.var(..., ddof=1)` -> $(M - 1) - 1 = M - 2$ | Untuk $M = 12$, nilai variansi `11/10 = 1,1x` lebih besar |
| Kasus tepi $M \le 2$ | Tidak didefinisikan (pembagi `0` saat $M = 1$) | Mengembalikan `0.0` saat `len(step_rmse) <= 1` | Mencegah pembagian nol saat $M = 2$ |

### E. Inventaris Cakupan Perubahan dan Peringatan Pra-Eksisting

| Berkas | Status Rencana | Alasan |
| :--- | :---: | :--- |
| `proposal-penelitian-andryano-123140205/config/config.sty` | **Ubah** | Tambah `\babbaru` vs `\babbaru*` serta `\gappto\captionsenglish` (`Gambar`/`Tabel`) |
| `proposal-penelitian-andryano-123140205/thesis.tex` | **Ubah** | Baris 97: `\babbaru*{DAFTAR PUSTAKA}{}` |
| `proposal-penelitian-andryano-123140205/chapters/appendix.tex` | **Ubah** | 10 baris (`1, 21, 26, 31, 36, 42, 47, 52, 57, 62`): `\babbaru*{...}` |
| `proposal-penelitian-andryano-123140205/chapters/chapter-2.tex` | **Ubah** | `\eqref{eq:remast-fusion}`, `\ref{tab:2.1}`, `\thetable`, `\addtocounter{table}{-1}` |
| `proposal-penelitian-andryano-123140205/chapters/chapter-3.tex` | **Ubah** | `eq:norm`, `eq:smooth`, split 70/15/15, `eq:waypoint`, `eq:evenness`, `\ref{tab:3.1/3.2}`, Subbab 3.5.5 |
| `Eksperimen/src/models/proposed_trajectory/proposed_generator.py` | **Ubah** | Opsi 3A: oper `target_audio_step` dan `stage2_mode="gaur_vector"` eksplisit + `current_step` |
| `Eksperimen/src/tests/test_baseline.py` | **Ubah** | Tambah `test_20_ablation_off_uses_explicit_gaur_vector` (uji spy dan uji perilaku) |
| `chapter-1.tex`, `chapter-4.tex`, `chapter-5.tex` | **Tidak diubah** | `\babbaru` otomatis menaikkan `chapter` menjadi I, IV, dan V |
| `split_utils.py`, `deam_loader.py`, `stage1_knn.py`, `stage2_selector.py`, `metrics.py`, `trajectory_extractor.py`, `trajectory_alignment.py`, `trajectory_metrics.py`, `deam_*_manifest.csv` | **Tidak diubah** | Sudah sesuai kontrak desain; tidak ada bug di berkas tersebut |
| `references.bib`, `baseline_gaur_README.md`, `run_baseline.py`, `run_quadrant_batch.py` | **Tidak diubah** | Di luar cakupan patch ini (dicatat sebagai catatan lanjutan di bawah) |

> [!WARNING]
> **Peringatan & pekerjaan lanjutan di luar cakupan (tidak memblokir patch ini):**
> 1. **Integrasi manifest split ke skrip eksperimen (TA 2):** Saat ini `run_baseline.py`, `run_quadrant_batch.py`, dan `smoke_test.py` belum memuat `deam_{train,val,test}_manifest.csv`. Sebelum menjalankan benchmark utama TA 2, skrip tersebut wajib memakai `fit_transform()` pada set latih (1.261), penyesuaian bobot pada validasi (270), dan evaluasi akhir pada uji (271). Narasi Bab III akan ditulis jujur agar selaras dengan kesiapan kode.
> 2. **Peringatan `thesis.log` pra-eksisting:** `Language 'bahasam' not supported.` (`biblatex`), `spotify2024webapi` (`month={nov}` pada backend `bibtex`), dan `Unused \captionsetup[table]` / `[lstlisting]` (karena judul tabel memakai blok manual sesuai templat Word ITERA, bukan `\caption`). Semuanya tidak menghalangi kompilasi dan dibiarkan agar tidak memicu regresi tata letak.
> 3. **Rujukan tabel eksternal:** `Tabel~2`, `Tabel~3`, `Tabel~15`, dan `Tabel~18` pada `chapter-1.tex` dan `chapter-3.tex` merujuk pada tesis Gaur [9], sehingga **tidak** diubah menjadi `\ref{...}`.
> 4. **Dokumentasi sekunder `Eksperimen/docs/baseline_gaur_README.md:85-86`:** Masih mencantumkan deskripsi Skenario B (80/20 *catalog-query*) di samping Skenario A (70/15/15). Karena `split_utils.py` masih menyediakan fungsi `create_catalog_query_split()`, dokumentasi itu tidak bertentangan secara fatal, namun dapat dirapikan saat TA 2 agar tidak membingungkan pembaca baru.
> 5. **Guard vektor nol pada `eq:cos-sim`:** `trajectory_alignment.py:21` mengembalikan `0.0` bila norma vektor `< 1e-8`; layak dicatat sebagai keterangan singkat saat *code walkthrough* tanpa perlu mengubah rumus baku `eq:cos-sim`.

---

## Proposed Changes

Perubahan disusun berdasarkan urutan ketergantungan: konfigurasi LaTeX terlebih dahulu, lalu berkas `thesis.tex`, `appendix.tex`, `chapter-2.tex`, `chapter-3.tex`, diikuti perbaikan kode `proposed_generator.py` dan uji unit `test_baseline.py`.

---

### Komponen 1: Infrastruktur Counter Bab, `hyperref` Anchor, dan Label Bahasa Caption

#### [MODIFY] [config.sty](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/config/config.sty)

1. Menambahkan `\gappto\captionsenglish` tepat setelah `\setotherlanguage{bahasa}` (baris 31) agar `polyglossia` (`gloss-english.ldf:142-154`) selalu merender `Gambar` dan `Tabel`. Menggunakan `\gappto` (dari `etoolbox`, dimuat oleh `polyglossia` dan `biblatex`) sehingga tidak menimpa string bahasa Inggris lainnya.
2. Memodifikasi `\babbaru` (baris 148 sampai 154) dengan pola standar `\@ifstar`:
   - `\babbaru{JUDUL}{sub}` memanggil `\refstepcounter{chapter}` (mereset `section`, `subsection`, `figure`, `table`, dan `equation` di kelas `report`, sekaligus membuat *anchor* `hyperref` unik `chapter.1` sampai `chapter.5` tanpa memanggil `\phantomsection` ganda).
   - `\babbaru*{JUDUL}{sub}` tidak menaikkan counter `chapter` dan tetap memakai `\phantomsection` agar *bookmark* PDF Daftar Pustaka dan Lampiran tetap valid.

```diff
 % ---------- Bahasa & Pemenggalan Kata ----------
 \usepackage{polyglossia}
 \setdefaultlanguage{english}
 \setotherlanguage{bahasa}
+\gappto\captionsenglish{%
+  \renewcommand{\figurename}{Gambar}%
+  \renewcommand{\tablename}{Tabel}%
+}
```

```diff
-% Perintah transisi bab & bagian
-\newcommand{\babbaru}[2]{%
-  \clearpage
-  \thispagestyle{plain}%
-  \phantomsection\addcontentsline{toc}{chapter}{#1}%
-  \judulbagian{#1}%
-  #2%
-}
+% Perintah transisi bab bernomor (\babbaru) & bagian tanpa nomor bab (\babbaru*)
+\makeatletter
+\newcommand{\babbaru}{\@ifstar{\@babbarustar}{\@babbarunom}}
+\newcommand{\@babbarunom}[2]{%
+  \clearpage
+  \thispagestyle{plain}%
+  \refstepcounter{chapter}%
+  \addcontentsline{toc}{chapter}{#1}%
+  \judulbagian{#1}%
+  #2%
+}
+\newcommand{\@babbarustar}[2]{%
+  \clearpage
+  \thispagestyle{plain}%
+  \phantomsection\addcontentsline{toc}{chapter}{#1}%
+  \judulbagian{#1}%
+  #2%
+}
+\makeatother
```

*Catatan kompatibilitas:* `config.sty` tidak mendefinisikan ulang `\thechapter`, sehingga `\arabic{chapter}` bernilai `1, 2, 3, 4, 5` pada Bab I sampai V. Pemakaian `\judulbagian{#1}` tetap menjaga format judul bab UNESCO (14 pt, bold, uppercase, tengah) tanpa memunculkan teks `"Chapter 1"` bawaan kelas `report`.

#### [MODIFY] [thesis.tex](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/thesis.tex)

```diff
 % ============================================================================
 % BAGIAN AKHIR (BACK MATTER) -- Daftar Pustaka & Lampiran
 % ============================================================================
-\babbaru{DAFTAR PUSTAKA}{}
+\babbaru*{DAFTAR PUSTAKA}{}
```

#### [MODIFY] [appendix.tex](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/chapters/appendix.tex)

Mengubah seluruh 10 pemanggilan `\babbaru{...}` (baris `1, 21, 26, 31, 36, 42, 47, 52, 57, 62`) menjadi `\babbaru*{...}` agar `DAFTAR LAMPIRAN` dan `LAMPIRAN 1` sampai `LAMPIRAN 9` tidak menaikkan counter `chapter`:

```diff
-\babbaru{DAFTAR LAMPIRAN}{%
+\babbaru*{DAFTAR LAMPIRAN}{%
 ...
-\babbaru{LAMPIRAN 1. FORM KENDALI BIMBINGAN}{%
+\babbaru*{LAMPIRAN 1. FORM KENDALI BIMBINGAN}{%
 ...
-\babbaru{LAMPIRAN 2. BERITA ACARA SEMINAR PROPOSAL}{%
+\babbaru*{LAMPIRAN 2. BERITA ACARA SEMINAR PROPOSAL}{%
 ...
-\babbaru{LAMPIRAN 3. KODE SUMBER DAN REPOSITORI}{%
+\babbaru*{LAMPIRAN 3. KODE SUMBER DAN REPOSITORI}{%
 ...
-\babbaru{LAMPIRAN 4. PETA KODE UNTUK CODE WALKTHROUGH}{%
+\babbaru*{LAMPIRAN 4. PETA KODE UNTUK CODE WALKTHROUGH}{%
 ...
-\babbaru{LAMPIRAN 5. DATASET DAN DOKUMENTASI DATA}{%
+\babbaru*{LAMPIRAN 5. DATASET DAN DOKUMENTASI DATA}{%
 ...
-\babbaru{LAMPIRAN 6. HASIL UJI SIMILARITY}{%
+\babbaru*{LAMPIRAN 6. HASIL UJI SIMILARITY}{%
 ...
-\babbaru{LAMPIRAN 7. LOG SESI AI}{%
+\babbaru*{LAMPIRAN 7. LOG SESI AI}{%
 ...
-\babbaru{LAMPIRAN 8. BUKTI RIWAYAT VERSI LAPORAN DAN KODE}{%
+\babbaru*{LAMPIRAN 8. BUKTI RIWAYAT VERSI LAPORAN DAN KODE}{%
 ...
-\babbaru{LAMPIRAN 9. DAFTAR RIWAYAT HIDUP}{%
+\babbaru*{LAMPIRAN 9. DAFTAR RIWAYAT HIDUP}{%
```

---

### Komponen 2: Perbaikan Double-Increment `longtable` dan Rujukan Dinamis Bab II

#### [MODIFY] [chapter-2.tex](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/chapters/chapter-2.tex)

- Baris 33: `Persamaan~(2.1)` -> `Persamaan~\eqref{eq:remast-fusion}`.
- Baris 53: `Tabel~2.1` -> `Tabel~\ref{tab:2.1}`.
- Baris 57 sampai 58: gunakan `\thetable` pada teks judul dan `\numberline{\thetable}` agar `thesis.lot` selalu mengikuti counter asli.
- Baris 84 (setelah `\end{longtable}`): tambahkan `\addtocounter{table}{-1}` untuk mengompensasi kenaikan counter internal `longtable`. Penempatan setelah `\end{longtable}` menjamin `\label{tab:2.1}` (baris 56) tetap menyimpan `2.1` dan tabel berikutnya di Bab II kelak akan bernomor `2.2` (bukan `2.3`).
- Baris 90: `Tabel~2.1` -> `Tabel~\ref{tab:2.1}`.

```diff
-...(yang dalam naskah aslinya menguji tiga variasi pengkondisian: \textit{Median Emotion}, \textit{Emotion Concat}, dan \textit{Features Concat}) dapat diilustrasikan melalui formulasi adaptasi sederhana pada Persamaan~(2.1):
+...(yang dalam naskah aslinya menguji tiga variasi pengkondisian: \textit{Median Emotion}, \textit{Emotion Concat}, dan \textit{Features Concat}) dapat diilustrasikan melalui formulasi adaptasi sederhana pada Persamaan~\eqref{eq:remast-fusion}:
```

```diff
-Perkembangan penelitian mengenai pembangkitan daftar putar dan analisis afektif musik dirangkum pada Tabel~2.1. Pengurutan disusun secara kronologis dan tematik untuk memperlihatkan evolusi metode dari pemetaan statis menuju optimasi trajektori dinamis dan evaluasi perseptual.
+Perkembangan penelitian mengenai pembangkitan daftar putar dan analisis afektif musik dirangkum pada Tabel~\ref{tab:2.1}. Pengurutan disusun secara kronologis dan tematik untuk memperlihatkan evolusi metode dari pemetaan statis menuju optimasi trajektori dinamis dan evaluasi perseptual.

 \begin{center}
 \refstepcounter{table}\label{tab:2.1}
-{\bfseries Tabel 2.1 Perbandingan Penelitian Terdahulu}\par
-\addcontentsline{lot}{table}{\protect\numberline{2.1}Perbandingan Penelitian Terdahulu}
+{\bfseries Tabel \thetable\ Perbandingan Penelitian Terdahulu}\par
+\addcontentsline{lot}{table}{\protect\numberline{\thetable}Perbandingan Penelitian Terdahulu}
 \end{center}
 ...
 \end{longtable}
+\addtocounter{table}{-1}
 \endgroup
```

```diff
-Berdasarkan pemetaan pada Tabel~2.1, kesenjangan penelitian dirumuskan ke dalam tiga lapis.
+Berdasarkan pemetaan pada Tabel~\ref{tab:2.1}, kesenjangan penelitian dirumuskan ke dalam tiga lapis.
```

---

### Komponen 3: Sinkronisasi Split 70/15/15, Rumus Matematis, dan Rujukan Dinamis Bab III

#### [MODIFY] [chapter-3.tex](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/chapters/chapter-3.tex)

Semua redaksi mengikuti ragam resmi akademik baku (`bahasa-inti` dan `bahasa-peneliti`: tanpa *em dash*, tanpa *AI slop*, tanpa kata ganti orang pertama, istilah asing miring).

1. **Normalisasi (`eq:norm`, baris 57 sampai 61):** memisahkan secara tegas anotasi statis (`[1,0, 9,0]` -> `[-1,0, +1,0]`) dan anotasi dinamis 2 Hz (sudah di `[-1,0, +1,0]` sejak rilis DEAM), lengkap dengan rentang teramati aktual.
```diff
-  \item Normalisasi ruang emosi simetris: nilai anotasi mentah DEAM pada rentang skala $[1{,}0, 9{,}0]$ ditransformasikan secara linier ke koordinat Cartesian simetris $[-1{,}0, +1{,}0]$ melalui Persamaan~\eqref{eq:norm}:
+  \item Normalisasi ruang emosi simetris: anotasi statis DEAM (\texttt{valence\_mean} dan \texttt{arousal\_mean}, rentang teramati $[1{,}6, 8{,}4]$ dan $[1{,}6, 8{,}1]$ pada skala Likert $[1{,}0, 9{,}0]$) ditransformasikan secara linier ke koordinat Cartesian simetris $[-1{,}0, +1{,}0]$ melalui Persamaan~\eqref{eq:norm} (diimplementasikan sebagai $\mathrm{clip}((x - 5{,}0)/4{,}0, -1{,}0, +1{,}0)$):
   \begin{equation}
     v_{\mathrm{norm}} = 2 \cdot \left(\frac{v - v_{\min}}{v_{\max} - v_{\min}}\right) - 1, \quad a_{\mathrm{norm}} = 2 \cdot \left(\frac{a - a_{\min}}{a_{\max} - a_{\min}}\right) - 1
     \label{eq:norm}
   \end{equation}
-  dengan $v_{\min} = 1{,}0$ dan $v_{\max} = 9{,}0$. Transformasi ini menempatkan titik netralitas afektif tepat pada pusat koordinat $(0, 0)$.
+  dengan $v_{\min} = a_{\min} = 1{,}0$ dan $v_{\max} = a_{\max} = 9{,}0$, sehingga titik netralitas afektif berada tepat pada $(0, 0)$. Sebaliknya, berkas anotasi dinamis 2~Hz (\texttt{valence.csv} dan \texttt{arousal.csv}) pada rilis resmi DEAM sudah berada dalam skala $[-1{,}0, +1{,}0]$ (rentang teramati pada segmen stabil detik ke-15,0 sampai ke-44,5 adalah $[-0{,}679353, 0{,}716]$ untuk \textit{Valence} dan $[-0{,}772351, 0{,}83]$ untuk \textit{Arousal}; tanpa nilai kosong), sehingga langsung digunakan tanpa penskalaan ulang.
```

2. **Catatan titik tepi `moving average` (`eq:smooth`, baris 63 sampai 67):**
```diff
   \begin{equation}
     \bar{v}_t = \frac{1}{3} \sum_{i=-1}^{1} v_{t+i}, \quad \bar{a}_t = \frac{1}{3} \sum_{i=-1}^{1} a_{t+i}
     \label{eq:smooth}
   \end{equation}
+  Pada dua titik tepi segmen stabil ($t = 0$ dan $t = 59$), jendela perata bergerak hanya menghitung rata-rata dari dua titik yang tersedia (\texttt{min\_periods=1}).
```

3. **Rasio split DEAM 70/15/15 (baris 68, Opsi 2A):**
```diff
-  \item Protokol integritas data bebas kebocoran (\textit{song-level holdout split}): mengadopsi audit kebocoran data Wen et al.~\cite{wen2025leakage}, pemisahan dataset dilakukan berbasis identitas lagu utuh (\textit{song-disjoint}), bukan pemisahan \textit{frame} atau jendela waktu secara acak. Wen et al.~\cite{wen2025leakage} menunjukkan bahwa validasi silang acak tidak sah untuk sampel deret waktu yang saling bergantung dan bahwa pemrosesan audio lagu utuh (\textit{full-song encoding}) membocorkan informasi pasca-\textit{cutoff} (selisih L2 relatif 0,350 hingga 0,445 pada 10 detik sebelum batas potong). Korpus dibagi menjadi himpunan indeks basis sebesar 80\% (1.442 lagu) dan himpunan uji validasi sebesar 20\% (360 lagu).
+  \item Protokol integritas data bebas kebocoran (\textit{song-level holdout split}): mengadopsi audit kebocoran data Wen et al.~\cite{wen2025leakage}, pemisahan dataset dilakukan berbasis identitas lagu utuh (\textit{song-disjoint}), bukan pemisahan \textit{frame} atau jendela waktu secara acak. Wen et al.~\cite{wen2025leakage} menunjukkan bahwa validasi silang acak tidak sah untuk sampel deret waktu yang saling bergantung dan bahwa pemrosesan audio lagu utuh (\textit{full-song encoding}) membocorkan informasi pasca-\textit{cutoff} (selisih L2 relatif 0,350 hingga 0,445 pada 10 detik sebelum batas potong). Mengacu pada manifest terstratifikasi empat kuadran emosi Russell (\texttt{split\_summary.json}, \texttt{seed=42}, tanpa tumpang tindih antarhimpunan), korpus 1.802 lagu dibagi dengan rasio 70\%/15\%/15\% menjadi himpunan latih sebesar 1.261 lagu (69,98\%; untuk \textit{fitting} parameter prapemrosesan IQR, Yeo-Johnson, PCA, dan penskalaan \textit{MinMax}), himpunan validasi sebesar 270 lagu (14,98\%; untuk penyetelan bobot $(w_{\mathrm{audio}}, w_{\mathrm{traj}}, w_{\mathrm{bjc}})$ dan hiperparameter), serta himpunan uji akhir sebesar 271 lagu (15,04\%; evaluasi akhir bebas kebocoran pada tahap Tugas Akhir~2).
```

4. **Waypoint (`eq:waypoint`, baris 77 sampai 81):**
```diff
 Diberikan titik awal suasana hati $\mathbf{p}_{\mathrm{start}} = (v_s, a_s)$ pada posisi ke-0, titik akhir target $\mathbf{p}_{\mathrm{target}} = (v_t, a_t)$ pada posisi ke-$(M-1)$, dan panjang daftar putar $M$, setiap titik acuan perantara (\textit{waypoint}) $\mathbf{w}_j$ dihitung secara adaptif dari koordinat rata-rata lagu terakhir yang terpilih $\bar{\mathbf{p}}_{L_{j-1}}$ menggunakan Persamaan~\eqref{eq:waypoint}:
 \begin{equation}
-  \mathbf{w}_j = \bar{\mathbf{p}}_{L_{j-1}} + \frac{\mathbf{p}_{\mathrm{target}} - \bar{\mathbf{p}}_{L_{j-1}}}{(M - 1) - j}, \quad \forall j \in \{1, 2, \dots, M-2\}
+  \mathbf{w}_j = \bar{\mathbf{p}}_{L_{j-1}} + \frac{\mathbf{p}_{\mathrm{target}} - \bar{\mathbf{p}}_{L_{j-1}}}{M - j}, \quad \forall j \in \{1, 2, \dots, M-2\}
   \label{eq:waypoint}
 \end{equation}
+Karena lagu terakhir terpilih $L_{j-1}$ berada pada indeks $j - 1$ dan lagu tujuan pada indeks $M - 1$, sisa langkah transisi bernilai $(M - 1) - (j - 1) = M - j$ (misalnya pada $j = M - 2$, penyebut bernilai 2 sehingga $\mathbf{w}_{M-2}$ berada tepat di tengah menuju $\mathbf{p}_{\mathrm{target}}$).
```

5. **Evenness Index (`eq:evenness`, baris 144 sampai 149):**
```diff
-Nilai $\mathcal{S}$ yang semakin kecil menunjukkan transisi antartrek yang semakin halus. Kedua, \textit{Evenness Index} ($\mathcal{E}$) yang mengukur variansi laju perubahan jarak Euclidean antar-waypoint pada Persamaan~\eqref{eq:evenness}:
+Nilai $\mathcal{S}$ yang semakin kecil menunjukkan transisi antartrek yang semakin halus. Kedua, \textit{Evenness Index} ($\mathcal{E}$) yang mengukur variansi sampel (\textit{ddof}=1) atas jarak langkah RMSE ternormalisasi antarlagu terpilih berurutan $L_j$ dan $L_{j+1}$ (dengan $M \ge 3$; bernilai $0$ untuk $M \le 2$) pada Persamaan~\eqref{eq:evenness}:
 \begin{equation}
-  \mathcal{E} = \frac{1}{M-1} \sum_{j=1}^{M-1} \left(d_j - \bar{d}\right)^2, \quad d_j = \|\mathbf{w}_{j+1} - \mathbf{w}_j\|_2
+  \mathcal{E} = \frac{1}{M-2} \sum_{j=1}^{M-1} \left(d_j - \bar{d}\right)^2, \quad d_j = \frac{\|\mathbf{x}_{L_{j+1}} - \mathbf{x}_{L_j}\|_2}{\sqrt{D}}
   \label{eq:evenness}
 \end{equation}
-Nilai $\mathcal{E}$ yang mendekati nol menandakan kecepatan progresi emosi yang seragam. Ketiga, \textit{Cumulative Boundary Jump Cost} ($\mathcal{CBJC}$) yang mengakumulasikan total penalti lompatan perbatasan di sepanjang daftar putar melalui Persamaan~\eqref{eq:cbjc}:
+dengan $\bar{d} = \frac{1}{M-1}\sum_{j=1}^{M-1} d_j$, serta $\mathbf{x}_{L_j} \in \mathbb{R}^{D}$ menyatakan vektor koordinat \textit{Valence-Arousal} $\bar{\mathbf{p}}_{L_j}$ ($D = 2$) untuk \textit{Evenness V-A} atau vektor fitur akustik hasil reduksi PCA ($D = 12$) untuk \textit{Evenness Audio}. Pembagian dengan $\sqrt{D}$ mengikuti maksud teks Gaur~\cite{gaur2023mooddynamic} untuk menormalkan jarak langkah terhadap jumlah dimensi fitur (alih-alih salah cetak $\sqrt{N}$ pada dokumen aslinya). Pada Subbab~3.5.1, indeks lagu menggunakan penomoran berbasis satu ($L_1, \dots, L_M$, berkorespondensi dengan indeks array berbasis nol $0, \dots, M-1$ pada kode). Nilai $\mathcal{E}$ yang mendekati nol menandakan kecepatan progresi antartrek yang seragam. Ketiga, \textit{Cumulative Boundary Jump Cost} ($\mathcal{CBJC}$) yang mengakumulasikan total penalti lompatan perbatasan di sepanjang daftar putar melalui Persamaan~\eqref{eq:cbjc}:
```

6. **Rujukan dinamis `Tabel 3.1` dan `Tabel 3.2` (baris 162, 166, 167, 186, 191, 192, 211):**
```diff
-...disajikan berdampingan dengan acuan Tabel~15 baris \textit{Deezer} tesis Gaur~\cite{gaur2023mooddynamic} pada Tabel~3.1.
+...disajikan berdampingan dengan acuan Tabel~15 baris \textit{Deezer} tesis Gaur~\cite{gaur2023mooddynamic} pada Tabel~\ref{tab:3.1}.

 \begin{center}
 \refstepcounter{table}\label{tab:3.1}
-{\bfseries Tabel 3.1 Hasil Replikasi Model Acuan pada DMDD Mood-Only ($n = 4.500$)}\par
-\addcontentsline{lot}{table}{\protect\numberline{3.1}Hasil Replikasi Model Acuan pada DMDD Mood-Only ($n = 4.500$)}
+{\bfseries Tabel \thetable\ Hasil Replikasi Model Acuan pada DMDD Mood-Only ($n = 4.500$)}\par
+\addcontentsline{lot}{table}{\protect\numberline{\thetable}Hasil Replikasi Model Acuan pada DMDD Mood-Only ($n = 4.500$)}
 \end{center}
```

```diff
-Tabel~3.1 memperlihatkan dua perilaku utama rujukan asli:... sebagaimana dirangkum pada Tabel~3.2.
+Tabel~\ref{tab:3.1} memperlihatkan dua perilaku utama rujukan asli:... sebagaimana dirangkum pada Tabel~\ref{tab:3.2}.

 \begin{center}
 \refstepcounter{table}\label{tab:3.2}
-{\bfseries Tabel 3.2 Hasil Replikasi pada Irisan DMDD dan MSD-224 ($n = 1.800$)}\par
-\addcontentsline{lot}{table}{\protect\numberline{3.2}Hasil Replikasi pada Irisan DMDD dan MSD-224 ($n = 1.800$)}
+{\bfseries Tabel \thetable\ Hasil Replikasi pada Irisan DMDD dan MSD-224 ($n = 1.800$)}\par
+\addcontentsline{lot}{table}{\protect\numberline{\thetable}Hasil Replikasi pada Irisan DMDD dan MSD-224 ($n = 1.800$)}
 \end{center}
```

```diff
-Pada Tabel~3.2, uji peringkat bertanda Wilcoxon berpasangan ($N = 360$) mengonfirmasi ketiadaan perbedaan signifikan...
+Pada Tabel~\ref{tab:3.2}, uji peringkat bertanda Wilcoxon berpasangan ($N = 360$) mengonfirmasi ketiadaan perbedaan signifikan...
```

7. **Penyelarasan narasi mode ablasi OFF (baris 214 sampai 219, Opsi 3A):**
```diff
-Pengujian ablasi membandingkan dua konfigurasi identik pada seluruh 540 \textit{batch run} dengan \textit{seed}, korpus DEAM, jumlah kandidat $k$, dan bobot jarak KNN yang sama:
+Pengujian ablasi membandingkan dua konfigurasi identik pada seluruh 540 \textit{batch run} dengan \textit{seed}, korpus DEAM, dan himpunan kandidat Tahap~1 yang sama ($K = 20$):
 \begin{enumerate}[leftmargin=*,nosep]
-  \item \textbf{Konfigurasi \textit{Trajectory Filter OFF} ($\lambda_{\mathrm{traj}} = 0$, ekuivalen dengan $w_{\mathrm{traj}} = w_{\mathrm{bjc}} = 0$ dan $w_{\mathrm{audio}} = 1{,}0$):} Tahap kedua hanya mempertahankan penyaringan kemiripan akustik model acuan tanpa memperhitungkan arah vektor trajektori internal dan penalti \textit{Boundary Jump Cost}.
-  \item \textbf{Konfigurasi \textit{Trajectory Filter ON} ($\lambda_{\mathrm{traj}} > 0$, yaitu $w_{\mathrm{traj}} > 0$ atau $w_{\mathrm{bjc}} > 0$):} \textit{Pipeline} lengkap dengan penyelarasan vektor \textit{outro-intro} serta penalti $\mathcal{BJC}$.
+  \item \textbf{Konfigurasi \textit{Trajectory Filter OFF} (\texttt{trajectory\_filter=False}, mode \texttt{gaur\_vector}):} Tahap kedua menggunakan selektor vektor langkah model acuan Gaur dan Donnelly~\cite{gaur2023mooddynamic} (\texttt{stage2\_mode="gaur\_vector"}, metrik \textit{cosine}) yang membandingkan vektor perubahan akustik kandidat $(\mathbf{a}_{\mathrm{cand}} - \mathbf{a}_{\mathrm{last}})$ terhadap vektor langkah target $(\mathbf{a}_{\mathrm{dest}} - \mathbf{a}_{\mathrm{last}}) / (M - j)$, tanpa penyelarasan arah trajektori $\mathrm{Sim}_{\mathrm{traj}}$ dan tanpa penalti $\mathcal{BJC}$. Konfigurasi ini berbeda dari sekadar menyetel $w_{\mathrm{traj}} = w_{\mathrm{bjc}} = 0$ dan $w_{\mathrm{audio}} = 1{,}0$ pada Persamaan~\eqref{eq:score}, karena Persamaan~\eqref{eq:score} menghitung kesamaan kosinus langsung terhadap $\mathbf{a}_{\mathrm{last}}$ (mode \texttt{static\_last}). Sebagai catatan perbandingan, metrik \textit{cosine} dipertahankan agar sepadan dengan suku akustik model usulan; default metrik \textit{baseline} murni pada \texttt{TwoStagePlaylistGenerator} adalah \textit{euclidean}.
+  \item \textbf{Konfigurasi \textit{Trajectory Filter ON} (\texttt{trajectory\_filter=True}, $w_{\mathrm{traj}} > 0$ atau $w_{\mathrm{bjc}} > 0$):} \textit{Pipeline} lengkap berbasis Persamaan~\eqref{eq:score} dengan penyelarasan vektor \textit{outro-intro} serta penalti $\mathcal{BJC}$.
 \end{enumerate}
```

---

### Komponen 4: Perbaikan Eksplisit Mode Ablasi OFF pada Kode Python (Opsi 3A)

#### [MODIFY] [proposed_generator.py](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/src/models/proposed_trajectory/proposed_generator.py)

Perubahan:
1. Perbarui docstring modul agar mendokumentasikan secara eksplisit bahwa `trajectory_filter=False` memanggil `select_best_candidate` dengan `stage2_mode="gaur_vector"`, `metric="cosine"`, dan `target_audio_step = (dest_audio - last_audio) / remaining_steps`.
2. Ubah tanda tangan `_select_candidate()` agar menerima `target_audio_step: np.ndarray` dan meneruskannya bersama `stage2_mode="gaur_vector"` ke `select_best_candidate()`. Jalur `trajectory_filter=True` tidak berubah sama sekali.
3. Di `generate_playlist()`, hitung `dest_audio`, `total_steps`, `last_idx`, `remaining_steps`, `last_audio`, dan `target_audio_step` dengan pola identik seperti `baseline_gaur/playlist_generator.py:63-98`, serta teruskan `current_step=current_step` ke `query_stage1_knn()`.

```diff
 """
 Proposed Two-Stage Trajectory-Aligned Playlist Generator.
 
 Reuses Stage 1 KD-Tree waypoint retrieval from baseline_gaur (with K=20 candidates),
 and applies Stage 2 Dynamic Mood Trajectory Alignment + Boundary Jump Cost (BJC)
-re-ranking. Supports `trajectory_filter=False` for ablation studies.
+re-ranking. When `trajectory_filter=False` (ablation OFF), delegates explicitly to
+`select_best_candidate(..., metric="cosine", stage2_mode="gaur_vector", target_audio_step=...)`
+so it matches Gaur's Stage 2 step-vector formulation rather than falling back to `static_last`.
 """
```

```diff
     def _select_candidate(
         self,
         candidates: List[str],
         last_song: dict,
         target_dir: np.ndarray,
+        target_audio_step: np.ndarray,
     ) -> str:
         """Selects best candidate with trajectory alignment ON or OFF (ablation)."""
         if not self.trajectory_filter:
             chosen_tid, _ = select_best_candidate(
                 dataset=self.dataset,
                 candidate_ids=candidates,
                 reference_audio_vec=last_song["audio_vector"],
                 metric="cosine",
+                target_audio_step=target_audio_step,
+                stage2_mode="gaur_vector",
             )
             return chosen_tid
```

```diff
         s_dest_va = np.array([dest_song["valence"], dest_song["arousal"]], dtype=np.float64)
+        dest_audio = np.asarray(dest_song["audio_vector"], dtype=np.float64)
         playlist_tracks = [start_song]
         visited_ids = {start_track_id}
+        total_steps = playlist_length - 1
 
         for current_step in range(1, playlist_length - 1):
             last_song = playlist_tracks[-1]
             s_last_va = np.array([last_song["valence"], last_song["arousal"]], dtype=np.float64)
+            last_audio = np.asarray(last_song["audio_vector"], dtype=np.float64)
 
             # last_song sits at index (current_step - 1); destination sits at index (playlist_length - 1).
+            last_idx = current_step - 1
+            remaining_steps = total_steps - last_idx
             target_va = calculate_target_waypoint(
                 s_last_va=s_last_va,
                 s_dest_va=s_dest_va,
-                current_step=current_step - 1,
-                total_steps=playlist_length - 1,
+                current_step=last_idx,
+                total_steps=total_steps,
             )
             candidates = query_stage1_knn(
                 dataset=self.dataset,
                 target_va=target_va,
                 k_neighbors=self.k_neighbors,
                 visited_track_ids=visited_ids,
                 dest_track_id=dest_track_id,
+                current_step=current_step,
             )
             if not candidates:
                 raise RuntimeError(f"No available candidates at step {current_step}.")
 
             target_dir = s_dest_va - s_last_va
-            chosen_tid = self._select_candidate(candidates, last_song, target_dir)
+            target_audio_step = (dest_audio - last_audio) / float(max(remaining_steps, 1))
+            chosen_tid = self._select_candidate(
+                candidates, last_song, target_dir, target_audio_step
+            )
```

*Pemeriksaan kasus tepi:*
- Saat `last_audio == dest_audio`, `target_audio_step` berupa vektor nol; `select_best_candidate_torch` dan `calculate_audio_distance` keduanya aman (mengembalikan jarak `1.0` untuk semua kandidat tanpa pembagian nol).
- `_select_candidate` bersifat privat (awalan garis bawah) dan hanya dipanggil di dalam `generate_playlist()` baris 132.
- `test_14_proposed_generator_waypoint_no_off_by_one` tetap lulus tanpa perubahan.
- `query_stage1_knn(..., current_step=current_step)` mempertahankan himpunan kandidat yang persis sama, hanya mengurangi pengulangan kueri `KD-Tree` saat banyak titik sudah terkunjungi.

#### [MODIFY] [test_baseline.py](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/src/tests/test_baseline.py)

Menambahkan `test_20_ablation_off_uses_explicit_gaur_vector` pada `TestGaurAlgorithmsStandalone` (berjalan mandiri bahkan tanpa file MP3 DEAM) dengan dua verifikasi:
1. **Verifikasi kontrak argumen (dengan `patch`):** memastikan `select_best_candidate` dipanggil dengan `stage2_mode="gaur_vector"`, `metric="cosine"`, dan `target_audio_step` bernilai `(dest - last) / remaining_steps` (tidak `None`).
2. **Verifikasi perilaku geometris (tanpa `patch`):** dataset mainan 4 lagu (`REF=[1,0]`, `NEAR_REF=[2,0]`, `TOWARD_DEST=[1,1]`, `DEST=[1,3]`) dengan panjang `M=3` (1 langkah perantara, `remaining_steps=2`, `target_step=[0, 1.5]`).
   - Pada `static_last` kosinus: `NEAR_REF` (`[2,0]`) sejajar sempurna dengan `REF` (`[1,0]`), jarak `0.0` (menang di mode lama!).
   - Pada `gaur_vector` kosinus: `TOWARD_DEST - REF = [0,1]` sejajar sempurna dengan `target_step = [0, 1.5]`, jarak `0.0` (harus menang di mode baru!).

```python
    def test_20_ablation_off_uses_explicit_gaur_vector(self):
        """Verifies ablation OFF passes explicit gaur_vector + target_audio_step (no silent static_last)."""
        from unittest.mock import patch
        from src.models.proposed_trajectory.proposed_generator import (
            TrajectoryAlignedPlaylistGenerator,
        )

        toy = pd.DataFrame({
            "track_id": ["REF", "NEAR_REF", "TOWARD_DEST", "DEST"],
            "song_title": ["R", "N", "T", "D"],
            "artist_name": ["A"] * 4,
            "valence": [0.0, 0.1, 0.1, 0.8],
            "arousal": [0.0, 0.1, 0.1, 0.8],
            "f0": [1.0, 2.0, 1.0, 1.0],
            "f1": [0.0, 0.0, 1.0, 3.0],
        })
        ds = SongDatasetClass(toy, ["f0", "f1"])
        gen = TrajectoryAlignedPlaylistGenerator(
            dataset=ds, trajectories={}, k_neighbors=2, trajectory_filter=False
        )

        # 1. Behavioral check: gaur_vector chooses TOWARD_DEST, whereas static_last chooses NEAR_REF.
        pl_df = gen.generate_playlist("REF", "DEST", playlist_length=3)
        self.assertEqual(list(pl_df["track_id"]), ["REF", "TOWARD_DEST", "DEST"])

        # 2. Explicit argument check: stage2_mode and target_audio_step are passed properly.
        recorded_kwargs = []
        original_fn = select_best_candidate

        def spy_select(*args, **kwargs):
            recorded_kwargs.append(kwargs)
            return original_fn(*args, **kwargs)

        with patch(
            "src.models.proposed_trajectory.proposed_generator.select_best_candidate",
            side_effect=spy_select,
        ):
            gen.generate_playlist("REF", "DEST", playlist_length=3)

        self.assertEqual(len(recorded_kwargs), 1)
        call = recorded_kwargs[0]
        self.assertEqual(call.get("stage2_mode"), "gaur_vector")
        self.assertEqual(call.get("metric"), "cosine")
        self.assertIsNotNone(call.get("target_audio_step"))
        np.testing.assert_allclose(call["target_audio_step"], np.array([0.0, 1.5]), rtol=1e-6)
```

*(Catatan: impor `select_best_candidate` dan `TrajectoryAlignedPlaylistGenerator` sudah ada di bagian atas `test_baseline.py`, sehingga impor ulang di dalam metode tidak diperlukan saat implementasi; dan `k_neighbors=2` memastikan kedua koordinat unik `(0.1, 0.1)` dan kandidat `NEAR_REF`/`TOWARD_DEST` sama-sama masuk tahap 2.)*

---

## Risiko dan Mitigasi

| Risiko | Dampak | Mitigasi |
| :--- | :--- | :--- |
| `\gappto\captionsenglish` tidak menimpa caption pada versi `polyglossia` lokal | Label tetap `Figure` alih-alih `Gambar` | Diuji langsung dengan ekstraksi teks PDF setelah kompilasi; cadangan: `\AtBeginDocument{\renewcommand{\figurename}{Gambar}\renewcommand{\tablename}{Tabel}}` |
| `\refstepcounter{chapter}` memicu *duplicate destination* `hyperref` atau gagal reset counter | Link TOC meleset / nomor sub-elemen tidak reset | `\phantomsection` dihapus dari cabang `\@babbarunom` (dipertahankan pada `\@babbarustar`), lalu `thesis.aux` dan `thesis.log` diperiksa ketat |
| Pergeseran panjang narasi `chapter-3.tex` mengubah pemenggalan halaman / *overfull hbox* | Tabel atau persamaan terdorong melewati margin UNESCO | Periksa peringatan `Overfull \hbox` di `thesis.log` dan tinjau halaman terdampak di `thesis.pdf` |
| `test_baseline.py` gagal pada *environment* yang salah (`Python 3.15` sistem) | Salah positif kegagalan impor | Wajib gunakan `C:\dev\venvs\ta-experiment\Scripts\python.exe` sesuai `Eksperimen/AGENTS.md` |
| Perubahan ingin dibatalkan | Perlu kembali ke kondisi awal | Kedua sub-repositori memiliki `.git` terpisah; rollback per sub-repo lewat `git diff` / `git checkout -- <berkas>` |

---

## Verification Plan

### Automated Tests

1. **Kompilasi penuh LaTeX (4 pass agar BibTeX, `\ref`, `\eqref`, TOC, LOF, dan LOT stabil):**
   ```powershell
   Push-Location "proposal-penelitian-andryano-123140205"
   xelatex -interaction=nonstopmode thesis.tex
   bibtex thesis
   xelatex -interaction=nonstopmode thesis.tex
   xelatex -interaction=nonstopmode thesis.tex
   Pop-Location
   ```

2. **Audit otomatis `thesis.aux`, `thesis.lof`, `thesis.lot`, dan `thesis.log`:**
   ```powershell
   Select-String -Path "proposal-penelitian-andryano-123140205\thesis.aux" -Pattern "newlabel\{(eq|tab|fig):"
   Write-Output "---LOF---"; Get-Content "proposal-penelitian-andryano-123140205\thesis.lof"
   Write-Output "---LOT---"; Get-Content "proposal-penelitian-andryano-123140205\thesis.lot"
   Write-Output "---WARNINGS---"
   Select-String -Path "proposal-penelitian-andryano-123140205\thesis.log" -Pattern "Undefined|multiply-defined|There were undefined references|duplicate destination|Overfull \\hbox"
   Write-Output "---STALE 0.x CHECK---"
   Select-String -Path "proposal-penelitian-andryano-123140205\thesis.aux","proposal-penelitian-andryano-123140205\thesis.lof","proposal-penelitian-andryano-123140205\thesis.lot" -Pattern "\{0\.\d+\}"
   ```
   **Kriteria lulus:**
   - `eq:remast-fusion` = `2.1`; `tab:2.1` = `2.1`; `fig:kerangka-pemikiran` = `2.1`.
   - `fig:alur-penelitian` = `3.1`; `eq:norm` = `3.1` sampai `eq:spearman` = `3.15`; `tab:3.1` = `3.1`; `tab:3.2` = `3.2`.
   - Keluaran `---STALE 0.x CHECK---` **kosong** (nol temuan `{0.x}`).
   - Tidak ada `Undefined reference`, `multiply-defined label`, maupun `duplicate destination`.

3. **Cek konsistensi rujukan *hardcode* tersisa di naskah:**
   ```powershell
   Select-String -Path "proposal-penelitian-andryano-123140205\chapters\*.tex" -Pattern "(Persamaan|Tabel|Gambar)~?\(?(2\.1|3\.1|3\.2)\)?|1\.442|360 lagu|\(M - 1\) - j|w_\{j\+1\} - w_j"
   ```
   **Kriteria lulus:** kosong (nol temuan rujukan lama).

4. **Uji unit Python (memakai venv resmi `ta-experiment`):**
   ```powershell
   Push-Location "Eksperimen"
   C:\dev\venvs\ta-experiment\Scripts\python.exe -m unittest src/tests/test_baseline.py -v
   Pop-Location
   ```
   **Kriteria lulus:** `test_11`, `test_14`, `test_16`, dan `test_20` (serta seluruh uji lain yang berjalan) lulus `OK`. Bila uji integrasi DEAM dilewati karena `deam_extracted_features.csv` belum tersedia, status `skipped` tercatat jujur tanpa *silent synthetic fallback*.

5. **Cek sintaks & diff di kedua repositori:**
   ```powershell
   git -C "proposal-penelitian-andryano-123140205" status --short
   git -C "Eksperimen" status --short
   ```

### Manual Verification

Setelah kompilasi selesai, periksa halaman kunci `proposal-penelitian-andryano-123140205/thesis.pdf` (dapat dibantu ekstraksi teks / gambar halaman):
1. **Daftar Tabel & Daftar Gambar:** menampilkan `2.1`, `3.1`, `3.2` (tanpa `0.x`).
2. **Halaman 12, 14, 19 (Bab II):** tertulis `Persamaan (2.1)`, `Tabel 2.1`, dan `Gambar 2.1` (bukan `Figure 2.1`).
3. **Halaman 20 sampai 35 (Bab III):** tertulis `Gambar 3.1`, persamaan `(3.1)` sampai `(3.15)` rata kanan dan tidak terpotong margin UNESCO (`15,5 x 23 cm`), `Tabel 3.1`, `Tabel 3.2`, penjelasan pemisahan normalisasi statis vs dinamis, rasio split `70%/15%/15%` (`1.261/270/271`), penyebut `M - j`, `Evenness` dengan `M - 2` dan `sqrt(D)`, serta narasi Subbab 3.5.5 yang menyebut `gaur_vector` eksplisit.
4. **Daftar Pustaka & Lampiran 1 sampai 9:** tampil bersih tanpa prefix nomor bab dan seluruh *bookmark* PDF bekerja.
5. **Ringkasan `walkthrough.md`:** dibuat setelah eksekusi dan verifikasi lulus.


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
