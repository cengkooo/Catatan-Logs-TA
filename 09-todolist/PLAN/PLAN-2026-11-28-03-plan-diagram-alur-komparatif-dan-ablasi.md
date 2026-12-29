---
title: "Rencana Penambahan Diagram Alur Komparatif Model dan Uji Ablasi (Bab 3) + Pembaruan Tautan Google Docs"
type: plan
date: 2026-11-28
time_wib: "19:35"
status: implemented
category: gdrive-bimbingan
topic: "GDrive Bimbingan #01 & Diagram 4 Jalur Model"
conversation_id: de322166-5284-4e41-b4b8-3449b53cf1e0
source_artifact: "de322166-5284-4e41-b4b8-3449b53cf1e0/plan_diagram_alur_komparatif_dan_ablasi.md"
daily_log: "[[2026-11-28]]"
prompt_history: "[[Prompt-2026-11-28]]"
related_todolist:
  - "[[08-Task-Setup-GDrive-dan-Backup]]"
  - "[[03-Phase-03-Bab-3-Metodologi-Desain]]"
related_folders:
  - "EXPERIMENT/"
  - "EXPERIMENT/listdataset.md/"
  - "Eksperimen/"
  - "proposal-penelitian-andryano-123140205/"
  - "proposal-penelitian-andryano-123140205/chapters/"
  - "proposal-penelitian-andryano-123140205/references.bib/"
related_files:
  - "EXPERIMENT/listdataset.md"
  - "proposal-penelitian-andryano-123140205/chapters/chapter-3.tex"
  - "proposal-penelitian-andryano-123140205/references.bib"
tags:
  - todolist
  - plan-artifact
  - gdrive-bimbingan
  - status/implemented
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-11-28, 19:35 WIB
> - **Topik Sesi:** GDrive Bimbingan #01 & Diagram 4 Jalur Model
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `de322166-5284-4e41-b4b8-3449b53cf1e0/plan_diagram_alur_komparatif_dan_ablasi.md`
> - **Log Harian:** Daily Log: [[2026-11-28]] | Prompt History: [[Prompt-2026-11-28]]
> - **Catatan 09-todolist Terkait:** [[08-Task-Setup-GDrive-dan-Backup]], [[03-Phase-03-Bab-3-Metodologi-Desain]]
> - **Folder Terkait:** `EXPERIMENT/`, `EXPERIMENT/listdataset.md/`, `Eksperimen/`, `proposal-penelitian-andryano-123140205/`, `proposal-penelitian-andryano-123140205/chapters/`, `proposal-penelitian-andryano-123140205/references.bib/`
> - **Berkas Terkait:** `EXPERIMENT/listdataset.md`, `proposal-penelitian-andryano-123140205/chapters/chapter-3.tex`, `proposal-penelitian-andryano-123140205/references.bib`
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Rencana Penambahan Diagram Alur Komparatif Model dan Uji Ablasi (Bab 3) + Pembaruan Tautan Google Docs

## Goal Description
Berdasarkan pengecekan pada `proposal-penelitian-andryano-123140205/chapters/chapter-3.tex`, `proposal-penelitian-andryano-123140205/figure/`, dan `EXPERIMENT/Code/`:
1. **Diagram yang sudah ada saat ini:** Baru terdapat **satu** diagram alir di `chapter-3.tex` (`Gambar 3.1: Diagram Alir Tahapan Penelitian`, baris 8–36), yang hanya memetakan **7 tahapan penelitian secara makro** (Studi Literatur $\rightarrow$ Prapemrosesan DEAM $\rightarrow$ Ekstraksi Vektor $\rightarrow$ Implementasi Pipeline $\rightarrow$ Eksperimen 540 *batch run* $\rightarrow$ Evaluasi Metrik $\rightarrow$ *User Listening Study*).
2. **Diagram yang belum ada:** Belum ada diagram visual yang memetakan alur kerja dan perbandingan antara:
   - **Model Usulan:** *Two-Stage KNN + Dynamic Trajectory Alignment Reranker* dengan penalti *Boundary Jump Cost* ($\mathcal{BJC}$).
   - **Model Acuan Gaur:** *Two-Stage KNN + Static-Point Matching*.
   - **Model Kontrol:** *Random Retrieval*.
   - **Uji Ablasi:** *Trajectory Filter ON ($\lambda_{\mathrm{traj}} > 0$) vs OFF ($\lambda_{\mathrm{traj}} = 0$)*.

Rencana ini mengusulkan penambahan diagram arsitektur komparatif tersebut ke dalam `chapter-3.tex` (dan opsional ke Google Docs/Slide), sekaligus menyelesaikan pembaruan tautan pada dua Google Docs yang baru dibuat di folder Drive `01_Bimbingan_Bab1_dan_Replikasi_Baseline_DEAM`.

---

## User Review Required

> [!IMPORTANT]
> **Pratinjau Alur yang Akan Digambar (4 Jalur dari Input Korpus DEAM yang Sama):**
> Semua jalur menggunakan input identik (*Song-Level Holdout Split* DEAM: 1.442 indeks basis / 360 uji, `seed=42`, 540 sekuens pada 4 rute dengan $M \in \{5, 10, 15\}$) sebelum masuk ke blok evaluasi $\mathcal{S}$, $\mathcal{E}$, $\mathcal{CBJC}$, dan uji Wilcoxon:

```mermaid
flowchart TD
    IN["Korpus DEAM Terproses (1.802 klip, 2 Hz, Offset 15s, Normalisasi [-1, 1], Song-Level Split 80/20)"] --> WP["Interpolasi Kurva Mood-Arc -> M Waypoints (M = 5, 10, 15)"]
    IN --> CTRL["Jalur Kontrol: Random Retrieval (Seleksi Acak M Lagu)"]

    WP --> KNN["Tahap 1: KNN Retrieval (K = 20 Kandidat Terdekat per Waypoint)"]

    KNN --> GAUR["Jalur Baseline Gaur: Static-Point Matching + Kemiripan Akustik (Librosa)"]
    KNN --> ABL_OFF["Jalur Ablasi OFF (lambda_traj = 0): Penyaringan Titik Statis Tanpa Arah Trajektori & BJC"]
    KNN --> USULAN["Jalur Model Usulan / Ablasi ON (lambda_traj > 0): Dynamic Trajectory Alignment + Penalti BJC"]

    CTRL --> EVAL["Evaluasi Komputasional Objektif (S, E, CBJC) + Uji Wilcoxon (alpha = 0,05)"]
    GAUR --> EVAL
    ABL_OFF --> EVAL
    USULAN --> EVAL
```

---

## Open Questions

1. **Penempatan Diagram Alur Komparatif:** Apakah diagram TikZ ini cukup ditambahkan di `proposal-penelitian-andryano-123140205/chapters/chapter-3.tex` (sebagai **Gambar 3.2** di Subbab 3.3 atau Subbab 3.5), atau juga perlu dirender menjadi PNG untuk dimasukkan ke slide Sempro / Google Docs bimbingan?
2. **Pemisahan vs Penggabungan Diagram:** Apakah Anda lebih suka **1 diagram terpadu** (seperti pratinjau di atas) atau **2 diagram terpisah** (Gambar 3.2: Arsitektur *Pipeline* Usulan vs Baseline Gaur; dan Gambar 3.3: Skema Uji Komparatif & Ablasi ON vs OFF)?

---

## Proposed Changes

### 1. Pembaruan Tautan pada Dua Google Docs di Drive (Permintaan Sebelumnya)

#### [MODIFY] `01_Penjelasan_Pemilihan_Dataset_MER` (Google Docs ID: `1SwhPE_gpnmORZGRYsNCuHdkgN4UJpRUzWiPYeJu8EGo`)
Menambahkan tautan paper dan dataset Kaggle/resmi yang terverifikasi dari `EXPERIMENT/listdataset.md` dan `proposal-penelitian-andryano-123140205/references.bib`:
- Survei 47 Dataset MER (Kang & Herremans, 2024): `https://arxiv.org/abs/2406.08809`
- DEAM (Aljanaki et al., 2017): Paper DOI `https://doi.org/10.1371/journal.pone.0173392` dan Dataset resmi `http://cvml.unige.ch/databases/DEAM/`
- PMEmo (Zhang et al., 2018): Dataset resmi `https://github.com/HuiZhangDB/PMEmo`
- MERP (Koh et al., 2022): Dataset Kaggle `https://www.kaggle.com/datasets/kohenyan/music-emotion-recognition-with-profile-information`
- DMDD (Delbouys et al., 2018): Dataset resmi `https://github.com/deezer/deezer_mood_detection_dataset`
- Gaur & Donnelly (2024): Paper DOI `https://doi.org/10.1007/978-3-031-56992-0_11`

#### [MODIFY] `02_Tinjauan_dan_Sintesis_Literatur_25_Paper` (Google Docs ID: `1pjpFYTc6ib40nfLFJiOEtELZDTIg6ilxiIGOIyZpO6A`)
Menambahkan tautan folder Google Drive bimbingan `https://drive.google.com/drive/folders/1y6vTW57PnwzQEtvKYlYm7fSfjZzGAsRZ` pada kotak metadata dokumen.

---

### 2. Penambahan Diagram Alur Komparatif dan Uji Ablasi di Naskah Proposal

#### [MODIFY] `proposal-penelitian-andryano-123140205/chapters/chapter-3.tex`
Menambahkan gambar diagram alir TikZ baru (`\label{fig:arsitektur-komparatif-ablasi}`) yang memperlihatkan empat jalur eksperimen (Model Kontrol *Random Retrieval*, Model Acuan Gaur *Static-Point Matching*, Jalur Ablasi *Trajectory Filter OFF*, dan Model Usulan *Trajectory Filter ON + Boundary Jump Cost*) beserta titik masuk DEAM, Tahap 1 KNN ($K=20$), dan blok evaluasi ($\mathcal{S}$, $\mathcal{E}$, $\mathcal{CBJC}$, Wilcoxon), lalu merujuknya di paragraf Subbab 3.5.2 / 3.5.5.

---

## Verification Plan

### Automated Tests
1. Jalankan skrip pembaruan kedua Google Docs dan verifikasi respons API `files().update()` berhasil tanpa membuat duplikat di folder `1y6vTW57PnwzQEtvKYlYm7fSfjZzGAsRZ`.
2. Kompilasi ulang naskah LaTeX (`latexmk -xelatex thesis.tex` di `proposal-penelitian-andryano-123140205/`) untuk memastikan diagram TikZ terkompilasi tanpa error, tidak melampaui margin UNESCO (15,5 cm $\times$ 23 cm), dan penomoran `Gambar 3.x` otomatis benar.

### Manual Verification
1. Buka kedua Google Docs di browser untuk memastikan seluruh tautan paper, Kaggle, dan folder Drive dapat diklik.
2. Periksa halaman PDF `thesis.pdf` pada bagian `Gambar 3.2` untuk memastikan teks di dalam kotak TikZ terbaca jelas dan tidak tumpang tindih.


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
