---
title: "Implementation Plan — Bedah Tuntas Fungsi Algoritma KNN dalam Paper Shaurya Gaur (2020 / 2023)"
type: plan
date: 2026-11-19
time_wib: "17:48"
status: analysis
category: riset-baseline
topic: "Analisis Baseline Gaur & Taksonomi TA"
conversation_id: 65c74f6d-fb7e-4835-968d-67954c603f26
source_artifact: "65c74f6d-fb7e-4835-968d-67954c603f26/plan_knn_role_in_gaur.md"
daily_log: "[[2026-11-19]]"
paired_artifacts:
  - "[[BRIEF-2026-11-19-01-baseline-gaur-ml-paradigm-analysis]]"
related_todolist:
  - "[[06-Task-Baseline-KNN-Gaur]]"
related_folders:
  - "EXPERIMENT/"
  - "EXPERIMENT/Code/"
  - "Eksperimen/"
  - "Eksperimen/2_FUNGSI_KNN_DI_PAPER_GAUR.md/"
related_files:
  - "EXPERIMENT/Code/baseline_gaur/src/stage1_knn.py"
  - "EXPERIMENT/Code/baseline_gaur/src/stage2_selector.py"
  - "Eksperimen/2_FUNGSI_KNN_DI_PAPER_GAUR.md"
tags:
  - todolist
  - plan-artifact
  - riset-baseline
  - status/analysis
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-11-19, 17:48 WIB
> - **Topik Sesi:** Analisis Baseline Gaur & Taksonomi TA
> - **Status:** Analisis / Kajian (analysis)
> - **Sumber Artefak:** `65c74f6d-fb7e-4835-968d-67954c603f26/plan_knn_role_in_gaur.md`
> - **Log Harian:** Daily Log: [[2026-11-19]]
> - **Pasangan Brief-Log:** [[BRIEF-2026-11-19-01-baseline-gaur-ml-paradigm-analysis]]
> - **Catatan 09-todolist Terkait:** [[06-Task-Baseline-KNN-Gaur]]
> - **Folder Terkait:** `EXPERIMENT/`, `EXPERIMENT/Code/`, `Eksperimen/`, `Eksperimen/2_FUNGSI_KNN_DI_PAPER_GAUR.md/`
> - **Berkas Terkait:** `EXPERIMENT/Code/baseline_gaur/src/stage1_knn.py`, `EXPERIMENT/Code/baseline_gaur/src/stage2_selector.py`, `Eksperimen/2_FUNGSI_KNN_DI_PAPER_GAUR.md`
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Implementation Plan — Bedah Tuntas Fungsi Algoritma KNN dalam Paper Shaurya Gaur (2020 / 2023)

Dokumen ini menyajikan rancangan penjelasan teknis, matematis, dan struktural mengenai **fungsi sebenarnya dari algoritma K-Nearest Neighbors (KNN)** dalam paper dan tesis Shaurya Gaur (*"Mood-Dynamic Playlist: Interpolating a Path of Emotions Using a KNN Algorithm"*), mengapa paper tersebut mencantumkan kata "KNN" di judulnya padahal tidak ada training, dan bagaimana menyusun penjelasannya ke dalam catatan Obsidian serta naskah Tugas Akhir ITERA.

---

## 🎯 Goal Description
Menjawab kebingungan mahasiswa secara tuntas dan ilmiah:
1. **Apa fungsi eksak KNN di paper Gaur?**
2. **Jika bukan untuk klasifikasi (menebak genre/mood) dan bukan untuk regresi, lalu KNN dipakai untuk apa?**
3. **Mengapa Gaur memberi judul papernya "... Using a KNN Algorithm"?**
4. **Menyusun artefak dokumentasi di Obsidian (`2_FUNGSI_KNN_DI_PAPER_GAUR.md`)** agar mahasiswa memiliki pegangan yang kuat saat ditanya oleh dosen pembimbing dan penguji.

---

## 🧠 Konsep Utama: Peran KNN dalam Algoritma Gaur

Dalam ilmu komputer, istilah **$K$-Nearest Neighbors (KNN)** memiliki dua makna:
1. **Supervised Learning (Klasifikasi / Regresi):** Menentukan label kelas mayoritas dari $K$ tetangga terdekat (misal: menebak lagu ini bergenre Rock atau Jazz).
2. **Metric Space Search / Spatial Query (Pencarian Spasial):** Mengambil $K$ objek yang memiliki jarak terkecil terhadap suatu titik kueri dalam ruang metrik $\mathbb{R}^D$.

> [!IMPORTANT]
> **Fungsi KNN pada Paper Gaur:**
> Gaur menggunakan makna ke-2: **KNN sebagai Mesin Pencari Spasial (Candidate Generation Engine)** di ruang emosi 2D $(Valence, Arousal)$.
> 
> Saat algoritma menghitung titik target hayalan $S_T = (V_T, A_T)$, tidak ada jaminan ada lagu yang berkoordinat persis di titik tersebut. **KNN digunakan untuk mencari $K$ lagu nyata terdekat di sekitar titik target tersebut.**

```mermaid
flowchart TD
    subgraph StepA["Langkah 1: Perhitungan Geometris"]
        S_L["Lagu Saat Ini (S_L)"] --> Waypoint["Target Waypoint (S_T)<br/>S_T = S_L + (S_N - S_L)/(N - L)"]
        S_N["Lagu Tujuan (S_N)"] --> Waypoint
    end

    subgraph StepB["Langkah 2: Peran KNN (Stage 1)"]
        Waypoint --> KNNQuery["KNN Spatial Query (k=7)<br/>Cari 7 lagu terdekat ke koordinat S_T di ruang 2D (V,A)"]
        DB["Katalog Lagu (1.802 DEAM)<br/>Terindeks dalam KD-Tree"] --> KNNQuery
        KNNQuery --> CandPool["K=7 Kandidat Lagu Terpilih"]
    end

    subgraph StepC["Langkah 3: Re-ranking Akustik (Stage 2)"]
        CandPool --> AudioRank["Hitung Jarak Fitur Audio 12D (PCA)<br/>Cosine / Euclidean Distance ke S_L"]
        AudioRank --> Winner["PILIH 1 LAGU TERBAIK (Argmin Jarak)<br/>Masuk ke Playlist"]
    end
```

---

## 📋 User Review Required

> [!NOTE]
> Mohon konfirmasi apakah Anda ingin penjelasan ini juga langsung dibuatkan dokumen Obsidian-nya di folder `05-Eksperimen/2_FUNGSI_KNN_DI_PAPER_GAUR.md` seperti berkas `1_TRAIN_BASELINE.md` sebelumnya.

---

## ❓ Open Questions
1. Apakah dosen pembimbing Anda pernah menanyakan peran KNN ini sebelumnya (misalnya mengira Anda membuat model klasifikasi mood)?
2. Apakah Anda ingin menambahkan perbandingan komputasi antara KNN *Brute-Force* vs *KD-Tree* di dalam naskah Bab III?

---

## 🛠️ Proposed Changes

### Komponen Catatan Obsidian (`Catatan-Memori-Logs`)
#### [NEW] `05-Eksperimen/2_FUNGSI_KNN_DI_PAPER_GAUR.md`
Catatan Obsidian terstruktur yang memuat:
1. **Dilema Judul Paper:** Mengapa Gaur menyebut "KNN Algorithm" padahal tidak ada training.
2. **Fungsi KNN Tahap 1 (Ruang Emosi 2D):**
   * Formula jarak Euclidean 2D: $d(S_T, S_i) = \sqrt{(V_T - V_i)^2 + (A_T - A_i)^2}$.
   * Kenapa harus $K$ kandidat (bukan langsung ambil 1)? Gaur menjelaskan bahwa jika langsung mengambil 1 tetangga terdekat emosi ($K=1$), transisi akustik lagu akan terdengar kasar (*abrupt acoustic transition*). Maka diambil $K=7$ untuk disaring lebih lanjut di Tahap 2.
3. **Fungsi KNN Tahap 2 (Ruang Akustik 12D):**
   * Tahap 2 sebenarnya adalah varian **1-Nearest Neighbor (1-NN)** pada ruang fitur audio 12D, dengan lagu acuan adalah lagu terakhir di playlist ($S_L$).
4. **Analogi Sederhana untuk Sidang:**
   * *Analogi:* Seperti memesan makanan di aplikasi ojek online:
     * Tahap 1 (KNN Emosi): Cari 7 restoran terdekat dari radius rumah Anda ($S_T$).
     * Tahap 2 (Re-ranking Akustik): Dari 7 restoran terdekat itu, pilih 1 restoran yang menu makanannya paling mirip dengan selera lidah Anda saat ini ($S_L$).
5. **Kelemahan Mendasar Desain KNN Gaur:**
   * Mengapa pendekatan KNN titik statis ini gagal menangkap dinamika lagu nyata (karena hanya membandingkan 1 titik rata-rata tanpa memedulikan trajektori intro/outro).

---

## 🧪 Verification Plan

### Verifikasi Kode Terhadap Teori
1. Periksa fungsi `query_stage1_knn` pada `EXPERIMENT/Code/baseline_gaur/src/stage1_knn.py`:
   - Memastikan pemanggilan `dataset.kd_tree.kneighbors([target_va], n_neighbors=...)` benar-benar mengimplementasikan KNN query.
2. Periksa fungsi `select_best_candidate` pada `EXPERIMENT/Code/baseline_gaur/src/stage2_selector.py`:
   - Memastikan argmin jarak akustik mengimplementasikan 1-NN re-ranking.
3. Verifikasi unit test `tests/test_baseline.py` memastikan kedua tahap KNN berfungsi sesuai batas parameter.


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
