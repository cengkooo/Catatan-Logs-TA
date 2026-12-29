---
title: "Implementation Plan — Pemetaan Pemikiran Awal Proposal TA & Peran Strategis Baseline KNN Gaur"
type: plan
date: 2026-11-19
time_wib: "17:52"
status: analysis
category: riset-baseline
topic: "Analisis Baseline Gaur & Taksonomi TA"
conversation_id: 65c74f6d-fb7e-4835-968d-67954c603f26
source_artifact: "65c74f6d-fb7e-4835-968d-67954c603f26/plan_baseline_gaur_thesis_role.md"
daily_log: "[[2026-11-19]]"
paired_artifacts:
  - "[[BRIEF-2026-11-19-01-baseline-gaur-ml-paradigm-analysis]]"
related_todolist:
  - "[[06-Task-Baseline-KNN-Gaur]]"
related_folders:
  - "EXPERIMENT/"
  - "EXPERIMENT/Code/"
  - "EXPERIMENT/Dataset/"
  - "Eksperimen/"
related_files:
  - "EXPERIMENT/Code/baseline_gaur/src/stage1_knn.py"
  - "EXPERIMENT/Dataset/DEAM/DEAM_Annotations/annotations/dynamic"
tags:
  - todolist
  - plan-artifact
  - riset-baseline
  - status/analysis
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-11-19, 17:52 WIB
> - **Topik Sesi:** Analisis Baseline Gaur & Taksonomi TA
> - **Status:** Analisis / Kajian (analysis)
> - **Sumber Artefak:** `65c74f6d-fb7e-4835-968d-67954c603f26/plan_baseline_gaur_thesis_role.md`
> - **Log Harian:** Daily Log: [[2026-11-19]]
> - **Pasangan Brief-Log:** [[BRIEF-2026-11-19-01-baseline-gaur-ml-paradigm-analysis]]
> - **Catatan 09-todolist Terkait:** [[06-Task-Baseline-KNN-Gaur]]
> - **Folder Terkait:** `EXPERIMENT/`, `EXPERIMENT/Code/`, `EXPERIMENT/Dataset/`, `Eksperimen/`
> - **Berkas Terkait:** `EXPERIMENT/Code/baseline_gaur/src/stage1_knn.py`, `EXPERIMENT/Dataset/DEAM/DEAM_Annotations/annotations/dynamic`
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Implementation Plan — Pemetaan Pemikiran Awal Proposal TA & Peran Strategis Baseline KNN Gaur

Dokumen ini membedah rancangan awal penelitian dari naskah resmi **Proposal Pengajuan TA** (*"Playlist Generation Berbasis Trajectory Mood-Arc"*, Andryano Shevchenko Limbong, NIM: 123140205, Dosen Pembimbing: I Wayan Wiprayoga Wisesa, S.Kom., M.Kom.) dan mendefinisikan secara eksak **posisi serta fungsi Baseline KNN Gaur untuk eksperimen lanjutan**.

---

## 🎯 Goal Description

Mengkorelasikan implementasi teknis `baseline_gaur` dengan visi ilmiah yang tertuang pada [Proposal Pengajuan TA.pdf](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Proposal%20Pengajuan%20TA.pdf). Dokumen ini bertujuan untuk:
1. Menyinkronkan pemikiran awal Anda dengan kode yang sudah selesai dibangun di `EXPERIMENT/Code/baseline_gaur/`.
2. Menjelaskan secara terstruktur mengapa pembuatan Baseline KNN Gaur merupakan langkah wajib (prasyarat mutlak) sebelum masuk ke model usulan *Trajectory-Aware*.
3. Menyusun rencana kerja (*roadmap*) teknis untuk membangun modul usulan (*Proposed Method*) di atas fondasi baseline yang sudah ada.

---

## 🧠 Bedah Pemikiran Awal Anda di Proposal Pengajuan TA

Berdasarkan Halaman 1–6 [Proposal Pengajuan TA.pdf](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Proposal%20Pengajuan%20TA.pdf), benang merah pemikiran awal Anda sangat brilian dan jernih:

```mermaid
flowchart TD
    subgraph Gap["1. Research Gap (Akar Masalah)"]
        A["Layanan Streaming Butuh Mood-Arc<br/>(Transisi Mood Terkontrol, misal: Lelah -> Fokus)"]
        B["Baseline Gaur & Donnelly (2024)<br/>Hanya Pakai Static-Point Matching (DMDD: 1 titik statis per lagu)"]
        C["Kelemahan Fatal Static Point:<br/>Dua lagu bisa punya rata-rata V-A sama, tapi pergerakan internal beda!<br/>Lagu 1: Tenang -> Intens. Lagu 2: Datar konstan."]
        A & B --> C
    end

    subgraph Solution["2. Solusi Tugas Akhir Anda: Korpus DEAM"]
        D["Dataset DEAM (1.802 Lagu):<br/>Punya Anotasi Statis + Anotasi Dinamis 2 Hz (per 500 ms)"]
        C & D --> E["Tugas Akhir: Uji Nilai Tambah Trajectory Dinamis<br/>dalam Penyusunan Playlist Mood-Arc"]
    end

    subgraph Architecture["3. Arsitektur Tri-Kondisi Eksperimen (Gambar 1 Proposal)"]
        F["Tahap 1: KNN Spatial Retrieval (IDENTIK untuk SEMUA KONDISI)<br/>Ambil K Kandidat Terdekat dari Target Waypoint S_T"]
        
        G["Tahap 2 Kondisi A: Baseline Gaur<br/>Filter Murni Kemiripan Akustik<br/>(alpha = 1.0)"]
        H["Tahap 2 Kondisi B: Proposed Trajectory-Aware<br/>Skor = alpha * Akustik + (1-alpha) * Trajectory Alignment"]
        I["Tahap 2 Kondisi C: Baseline Naive<br/>Filter Acak dari Kandidat KNN"]

        F --> G
        F --> H
        F --> I
    end

    subgraph Eval["4. Evaluasi Komparatif Head-to-Head"]
        G & H & I --> J["Evaluasi Kuantitatif:<br/>1. Smoothness (PCC)<br/>2. Evenness (Var RMSE)<br/>3. Arc-Trajectory Alignment Score (Metrik Baru Anda)"]
    end
```

---

## 🔬 3 Fungsi Strategis Baseline KNN Gaur untuk Eksperimen Lanjutan

Di dalam proposal Anda, kode `baseline_gaur` yang baru saja Anda bedah **BUKANLAH TUJUAN AKHIR**, melainkan memegang **3 peran mutlak** berikut:

### 1. Sebagai *Backbone* / Fondasi Bersama (Shared Backbone) pada Tahap 1
* Dalam diagram proposal Anda (Halaman 4, Poin 4.4 butir 3), **Tahap 1 identik untuk seluruh kondisi**.
* Artinya, modul `SongDatasetClass` (KD-Tree indeksasi ruang $V-A$) dan `query_stage1_knn` yang sudah Anda bangun di `EXPERIMENT/Code/baseline_gaur/src/stage1_knn.py` **akan dipakai kembali 100% oleh model usulan Anda!**
* Anda tidak perlu membuang kode baseline ini. Model usulan Anda hanya akan memodifikasi/memperluas **Tahap 2**.

### 2. Sebagai Kelompok Kontrol (*Control Group Benchmark*)
* Di proposal Anda, rumusan masalah nomor 2 berbunyi:
  > *"Apakah playlist yang dihasilkan dengan mempertimbangkan trajectory alignment menghasilkan smoothness dan evenness yang lebih baik dibandingkan pendekatan static-point matching (replikasi Gaur dan Donnelly)?"*
* Anda **tidak bisa mengklaim model usulan Anda lebih unggul** jika Anda tidak memiliki angka riil dari replikasi Gaur di atas dataset yang sama (DEAM).
* Angka baseline yang baru saja tervalidasi pada Mode B (fitur MP3 nyata):
  * **Smoothness (Cosine):** $0.995$ (Single Run) dan $0.852$ (Batch 540)
  * **Evenness V-A Var:** $0.000245$
  * Angka inilah yang akan menjadi **garis batas (*benchmark target*)** yang harus dibandingkan dengan model *Trajectory-Aware* Anda.

### 3. Sebagai Kondisi Khusus Parameter $\alpha = 1.0$
* Pada proposal Anda (Halaman 4, Poin 4.4 butir 5), formula pemilihan lagu model usulan didefinisikan sebagai:
  $$\text{final\_score} = \alpha \cdot \text{acoustic\_similarity} + (1 - \alpha) \cdot \text{trajectory\_alignment\_score}$$
* Perhatikan keindahan matematisnya:
  * Ketika $\mathbf{\alpha = 1.0} \implies$ Sistem berubah menjadi **Murni Baseline Gaur**!
  * Ketika $\mathbf{\alpha = 0.0} \implies$ Sistem menjadi **Murni Trajectory Alignment**.
  * Ketika $\mathbf{\alpha \in \{0.5, 0.7\}} \implies$ Sistem menjadi **Proposed Trajectory-Aware Model**.
* Dengan kata lain, Baseline Gaur adalah batas ekstrem (*anchor point*) dari formula model usulan Anda.

---

## 🗺️ Roadmap Eksperimen Lanjutan: Dari Baseline Menuju Model Usulan

Berdasarkan Jadwal Ringkas Proposal (Bulan 2–5), berikut adalah langkah-langkah konkret yang harus kita bangun berikutnya:

```mermaid
flowchart LR
    subgraph Done["Sudah Selesai (Baseline Gaur)"]
        B1["Ekstraksi 15 Fitur Akustik MP3"]
        B2["Pipeline Preprocessing & PCA 12D"]
        B3["Indeks KD-Tree 1.113 Titik"]
        B4["Evaluasi Baseline Gaur (alpha = 1.0)"]
    end

    subgraph Next["Eksperimen Lanjutan (Model Usulan TA)"]
        P1["Langkah 1: Ekstraksi Vektor Trajectory Dinamis<br/>(Slope regresi beta_V & beta_A dari detik 15-45)"]
        P2["Langkah 2: Hitung Vektor Arah Arc Lokal<br/>arc_direction = normalize(target[i+1] - target[i])"]
        P3["Langkah 3: Bangun Selector Stage 2 Trajectory-Aware<br/>final_score = alpha*akustik + (1-alpha)*alignment"]
        P4["Langkah 4: Hitung Metrik Baru<br/>Arc-Trajectory Alignment Score"]
        P5["Langkah 5: Head-to-Head Benchmark<br/>(Baseline vs Proposed vs Naive)"]
    end

    Done --> Next
```

### Rincian Modul yang Akan Dibangun:

1. **Modul Ekstraksi Trajectory (`src/trajectory_extractor.py`):**
   * Membaca file `valence.csv` dan `arousal.csv` (dinamis 2 Hz) di `EXPERIMENT/Dataset/DEAM/DEAM_Annotations/annotations/dynamic (per second annotations)/`.
   * Membuang 15 detik awal (sampel detik 0–15) karena instabilitas annotator (sesuai Poin 4.2 butir 2a di proposal Anda).
   * Menghitung regresi linier sederhana terhadap waktu untuk mendapatkan kemiringan garis emosi: $\beta_V$ (slope valence) dan $\beta_A$ (slope arousal).
   * Normalisasi $(\beta_V, \beta_A)$ menjadi *unit vector* arah trajektori tiap lagu.

2. **Modul Selector Trajectory-Aware (`src/stage2_trajectory_selector.py`):**
   * Mengintegrasikan formula skor gabungan:
     $$\text{trajectory\_alignment\_score} = \cos(\vec{T}_{\text{kandidat}}, \vec{A}_{\text{segmen}})$$
   * Memilih kandidat lagu dengan `final_score` tertinggi.

3. **Modul Metrik Arc-Trajectory Alignment Score (`src/metrics_trajectory.py`):**
   * Mengukur seberapa koheren mikro-transisi di dalam lagu terhadap makro-arc playlist (metrik orisinal karya Anda).

4. **Skrip Eksperimen Tri-Komparasi (`experiments/run_comparative_experiment.py`):**
   * Menjalankan perbandingan langsung antara:
     - Kondisi 1: Baseline Gaur ($\alpha = 1.0$)
     - Kondisi 2: Proposed Model ($\alpha = 0.5$ dan $\alpha = 0.7$)
     - Kondisi 3: Naive Baseline (pemilihan kandidat secara acak)

---

## 📋 User Review Required

> [!IMPORTANT]
> **Keputusan Arsitektur:**
> Apakah Anda ingin kita membuat folder terpisah untuk model usulan (misalnya `EXPERIMENT/Code/proposed_trajectory_aware/`) yang mengimpor modul dasar dari `baseline_gaur`, atau menyatukannya di dalam satu paket eksperimen yang modular?

---

## ❓ Open Questions
1. Apakah Anda ingin kita mulai mengekstrak vektor trajektori emosi dinamis 2 Hz dari file `valence.csv` dan `arousal.csv` DEAM terlebih dahulu?
2. Di proposal Anda menyebutkan pengujian pada 3–5 skenario seed-target (misal: Lelah $\to$ Fokus, Tegang $\to$ Rileks, Sedih $\to$ Senang). Apakah Anda ingin kita formalisasikan koordinat kartesius untuk kelima skenario ini?


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
