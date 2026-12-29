---
title: "Implementation Plan — Taksonomi Akademik & Klasifikasi Ilmiah Pemikiran Proposal TA"
type: plan
date: 2026-11-19
time_wib: "17:55"
status: analysis
category: riset-baseline
topic: "Analisis Baseline Gaur & Taksonomi TA"
conversation_id: 65c74f6d-fb7e-4835-968d-67954c603f26
source_artifact: "65c74f6d-fb7e-4835-968d-67954c603f26/plan_academic_taxonomy_of_thesis.md"
daily_log: "[[2026-11-19]]"
paired_artifacts:
  - "[[BRIEF-2026-11-19-01-baseline-gaur-ml-paradigm-analysis]]"
related_todolist:
  - "[[06-Task-Baseline-KNN-Gaur]]"
related_folders:
  - "Eksperimen/"
tags:
  - todolist
  - plan-artifact
  - riset-baseline
  - status/analysis
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-11-19, 17:55 WIB
> - **Topik Sesi:** Analisis Baseline Gaur & Taksonomi TA
> - **Status:** Analisis / Kajian (analysis)
> - **Sumber Artefak:** `65c74f6d-fb7e-4835-968d-67954c603f26/plan_academic_taxonomy_of_thesis.md`
> - **Log Harian:** Daily Log: [[2026-11-19]]
> - **Pasangan Brief-Log:** [[BRIEF-2026-11-19-01-baseline-gaur-ml-paradigm-analysis]]
> - **Catatan 09-todolist Terkait:** [[06-Task-Baseline-KNN-Gaur]]
> - **Folder Terkait:** `Eksperimen/`
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Implementation Plan — Taksonomi Akademik & Klasifikasi Ilmiah Pemikiran Proposal TA

Dokumen ini memberikan jawaban tuntas, mendalam, dan berbasis standar taksonomi ilmu komputer internasional (ACM Computing Classification System) mengenai **apakah pemikiran awal Tugas Akhir Anda termasuk Machine Learning atau bidang lainnya**, serta bagaimana membungkusnya secara elegan dan presisi di hadapan dosen pembimbing dan penguji Program Studi Teknik Informatika ITERA.

---

## 🎯 Goal Description

Menjawab pertanyaan fundamental mahasiswa:
> *"Pemikiran awal gua di proposal itu sebenarnya termasuk Machine Learning atau apa?"*

Tujuan dokumen ini:
1. Mendefinisikan **taksonomi keilmuan resmi** dari metode yang Anda usulkan.
2. Membedah setiap komponen matematika/algoritma di proposal Anda (mana yang murni ML, mana yang Heuristik, mana yang Pemrosesan Sinyal Audio).
3. Menyiapkan **terminologi ilmiah yang kokoh dan anti-serang** untuk Bab I (Pendahuluan), Bab II (Tinjauan Pustaka), Bab III (Metodologi), dan sesi tanya-jawab ujian Sempro/Sidang.

---

## 🏛️ 1. Jawaban Langsung: Taksonomi Keilmuan Proposal Anda

> [!IMPORTANT]
> **KLASIFIKASI UTAMA PENELITIAN ANDA:**
> Proposal Anda **TIDAK TERMASUK Deep Learning / Generative AI**, melainkan berada pada irisan:
> 
> **1. Bidang Utama:** **Music Information Retrieval (MIR)** & **Content-Based Music Recommender Systems (Sequential Playlist Generation)**.  
> **2. Pendekatan Algoritmik:** **Hybrid Instance-Based Learning (KNN) & Multi-Criteria Geometric Heuristic Planning**.

Jika dipetakan dalam pohon keilmuan internasional resmi **ACM Computing Classification System (CCS)**:

```mermaid
flowchart TD
    CS["Ilmu Komputer / Teknik Informatika"] --> IS["Information Systems"]
    CS --> AI["Artificial Intelligence"]
    
    IS --> RecSys["Recommender Systems"]
    RecSys --> CBRec["Content-Based Recommendation"]
    CBRec --> SeqPlay["Sequential Playlist Generation<br/>(Fokus Utama TA Anda)"]
    
    IS --> MIR["Music Information Retrieval (MIR)"]
    MIR --> MER["Music Emotion Recognition & Affective Computing"]
    
    AI --> ML["Machine Learning"]
    ML --> LazyML["Instance-Based / Lazy Learning (KNN)"]
    ML --> StatML["Statistical Learning (OLS Linear Regression Slope)"]
    ML --> UnsupML["Unsupervised Dimensionality Reduction (PCA)"]
    
    SeqPlay --- LazyML
    SeqPlay --- StatML
    SeqPlay --- MER
```

---

## 🔬 2. Bedah Komponen: Apakah Setiap Bagian Termasuk Machine Learning?

Mari kita bedah 5 komponen teknis yang Anda tulis di [Proposal Pengajuan TA.pdf](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Proposal%20Pengajuan%20TA.pdf):

| Komponen di Proposal Anda | Metode Matematika / Algoritma | Apakah Termasuk Machine Learning? | Penjelasan Akademik |
| :--- | :--- | :---: | :--- |
| **1. Ekstraksi Trajectory Dinamis (Halaman 4, Poin 4.2 butir 2)** | Regresi Linier Sederhana (*Ordinary Least Squares* / OLS) untuk mencari slope $\beta_V$ dan $\beta_A$ dari waktu ke-15s s/d 45s | **YA (Statistical Machine Learning)** | Regresi Linier adalah salah satu algoritma *supervised learning* tertua dalam statistika/ML. Di sini OLS digunakan untuk memodelkan tren perubahan emosi terhadap waktu menjadi vektor kemiringan (*trend slope*). |
| **2. Reduksi Dimensi Fitur Audio (Halaman 4, Poin 4.2 butir 1)** | Principal Component Analysis (PCA 12-D) via Singular Value Decomposition (SVD) | **YA (Unsupervised Machine Learning)** | PCA adalah algoritma standar *Unsupervised Learning* untuk reduksi dimensi (*dimensionality reduction*), mencari sumbu variansi terbesar tanpa label. |
| **3. Tahap 1: Pencarian Kandidat (Halaman 4, Poin 4.4 butir 3)** | K-Nearest Neighbors (KNN) pada koordinat 2D $(V, A)$ menggunakan indeks KD-Tree | **YA (Instance-Based / Lazy Learning)** | KNN diklasifikasikan sebagai *Instance-Based Machine Learning* (Tom Mitchell, 1997; Hastie, 2009). Ciri khasnya adalah *zero-training phase*, di mana seluruh inferensi dilakukan pada ruang metrik saat kueri diminta. |
| **4. Tahap 2: Trajectory Alignment Score (Halaman 4, Poin 4.4 butir 5)** | Cosine Similarity antara vektor arah arc lokal $\vec{A}_{\text{segment}}$ dan vektor trajectory lagu $\vec{T}_{\text{candidate}}$ | **BUKAN (Vektor Geometri / Aljabar Linier)** | Ini adalah komputasi geometris analitik (*directional vector alignment* / aljabar linier murni). |
| **5. Tahap 2: Penggabungan Multi-Kriteria (Halaman 4, Poin 4.4 butir 5)** | $\text{score} = \alpha \cdot \text{akustik} + (1 - \alpha) \cdot \text{trajectory}$ | **BUKAN (Multi-Criteria Decision Making / MCDM)** | Ini adalah teknik optimasi pembobotan linier heuristik (*linear weighted sum model*). |

---

## ⚠️ 3. Bahaya Terbesar Jika Salah Klaim di Hadapan Dosen Penguji

Mengapa pemahaman ini sangat krusial? Karena di Program Studi Teknik Informatika ITERA, ada jebakan fatal yang sering dialami mahasiswa:

### ❌ Skenario Salah (Blunder Fatal):
Mahasiswa berkata di sidang:
> *"Tugas Akhir saya adalah melatih model AI / Deep Learning untuk membuat playlist otomatis."*
* **Reaksi Dosen Penguji:** Penguji akan langsung mencecar:
  * *"Mana fungsi loss-nya?"*
  * *"Berapa learning rate-nya? Optimizer-nya pakai apa (Adam/SGD)?"*
  * *"Mana grafik konvergensi epoch vs loss?"*
  * *"Di mana backpropagation-nya?"*
* **Akibat:** Mahasiswa gelagapan karena kodenya memang tidak memakai neural network, sehingga nilai sidang jatuh.

---

### ✅ Skenario Benar (Elegan, Ilmiah, & Anti-Debat):
Mahasiswa berkata di sidang:
> *"Tugas Akhir ini berada pada ranah **Music Information Retrieval (MIR)** dan **Content-Based Music Recommendation**, dengan fokus khusus pada **Sequential Playlist Generation Berbasis Trajectory Mood-Arc**. Pendekatan yang digunakan adalah **Pipeline Heuristik Dua Tahap** yang mengintegrasikan teknik **Instance-Based Learning (KNN)** untuk penelusuran kandidat emosi, **Linear Regression Modeling** untuk ekstraksi vektor trajektori emosi dinamis, serta **Multi-Criteria Geometric Alignment** untuk menjamin koherensi transisi musik."*
* **Reaksi Dosen Penguji:** Penguji akan mengangguk paham dan menghormati ketelitian ilmiah Anda, karena deskripsi tersebut **100% jujur, presisi, dan sesuai dengan standar publikasi Springer EvoMUSART / ISMIR**.

---

## 📊 4. Matriks Perbandingan: Deep Learning vs Metode Usulan Anda

| Dimensi | Deep Learning Playlist Generation (e.g., RNN / Transformer / RL) | Metode Usulan Anda (Proposal Pengajuan TA) |
| :--- | :--- | :--- |
| **Filosofi** | *Black-box*: Model belajar pola transisi dari jutaan data interaksi playlist pengguna | *White-box / Glass-box*: Hubungan emosi dan akustik diatur oleh aturan matematis & geometris yang transparan (*explainable*) |
| **Kebutuhan Data** | Memerlukan ratusan ribu hingga jutaan playlist pengguna (seperti Spotify Million Playlist Dataset) | Bekerja efektif pada katalog ribuan lagu beranotasi emosi berkualitas tinggi (seperti DEAM 1.802 lagu) |
| **Kebutuhan Komputasi** | Memerlukan GPU server berhari-hari untuk konvergensi bobot model | Ringan, deterministik, dan dapat dieksekusi secara instan (*real-time inference*) |
| **Keterjelikan (*Explainability*)** | Sulit dijelaskan mengapa lagu A dipilih setelah lagu B | **Sangat jelas**: Lagu A dipilih karena koordinatnya mendekati waypoint $S_T$ dan trajektori dinamika internalnya searah dengan makro-arc |

---

## 📋 User Review Required

> [!NOTE]
> Apakah formulasi taksonomi ini sudah membuat Anda merasa yakin dan percaya diri untuk mendeskripsikan metodologi TA Anda di Bab I dan Bab III?

---

## ❓ Open Questions
1. Apakah Anda ingin deskripsi taksonomi ilmiah ini saya tambahkan sebagai catatan pendukung di Obsidian dengan nama **`3_TAKSONOMI_DAN_KLASIFIKASI_TA.md`** di folder `05-Eksperimen/`?
2. Pada naskah `thesis.tex` atau draf Bab 1, apakah Anda ingin kita periksa bersama istilah-istilah yang masih menyebut "melatih model AI" agar kita selaraskan dengan taksonomi MIR/Recommender System ini?


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
