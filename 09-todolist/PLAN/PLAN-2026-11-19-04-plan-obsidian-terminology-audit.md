---
title: "Implementation Plan — Audit Terminologi Obsidian: Penyelarasan MIR & Recommender System vs Miskonsepsi Training ML"
type: plan
date: 2026-11-19
time_wib: "17:59"
status: analysis
category: riset-baseline
topic: "Analisis Baseline Gaur & Taksonomi TA"
conversation_id: 65c74f6d-fb7e-4835-968d-67954c603f26
source_artifact: "65c74f6d-fb7e-4835-968d-67954c603f26/plan_obsidian_terminology_audit.md"
daily_log: "[[2026-11-19]]"
paired_artifacts:
  - "[[BRIEF-2026-11-19-01-baseline-gaur-ml-paradigm-analysis]]"
related_todolist:
  - "[[06-Task-Baseline-KNN-Gaur]]"
related_folders:
  - "Catatan-Memori/Catatan-Memori-Logs/"
  - "EXPERIMENT/"
  - "EXPERIMENT/Code/"
  - "Eksperimen/"
  - "Eksperimen/Panduan-Pra-Training-DEAM-Baseline-Gaur.md/"
related_files:
  - "EXPERIMENT/Code/baseline_gaur"
  - "EXPERIMENT/Code/baseline_gaur/traine1.md"
  - "EXPERIMENT/Code/baseline_gaur/wandb-set-up.py"
  - "Eksperimen/Panduan-Pra-Training-DEAM-Baseline-Gaur.md"
tags:
  - todolist
  - plan-artifact
  - riset-baseline
  - status/analysis
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-11-19, 17:59 WIB
> - **Topik Sesi:** Analisis Baseline Gaur & Taksonomi TA
> - **Status:** Analisis / Kajian (analysis)
> - **Sumber Artefak:** `65c74f6d-fb7e-4835-968d-67954c603f26/plan_obsidian_terminology_audit.md`
> - **Log Harian:** Daily Log: [[2026-11-19]]
> - **Pasangan Brief-Log:** [[BRIEF-2026-11-19-01-baseline-gaur-ml-paradigm-analysis]]
> - **Catatan 09-todolist Terkait:** [[06-Task-Baseline-KNN-Gaur]]
> - **Folder Terkait:** `Catatan-Memori/Catatan-Memori-Logs/`, `EXPERIMENT/`, `EXPERIMENT/Code/`, `Eksperimen/`, `Eksperimen/Panduan-Pra-Training-DEAM-Baseline-Gaur.md/`
> - **Berkas Terkait:** `EXPERIMENT/Code/baseline_gaur`, `EXPERIMENT/Code/baseline_gaur/traine1.md`, `EXPERIMENT/Code/baseline_gaur/wandb-set-up.py`, `Eksperimen/Panduan-Pra-Training-DEAM-Baseline-Gaur.md`
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Implementation Plan — Audit Terminologi Obsidian: Penyelarasan MIR & Recommender System vs Miskonsepsi Training ML

Dokumen ini menyajikan hasil **audit menyeluruh terhadap seluruh catatan di vault Obsidian Anda** (`Catatan-Memori/Catatan-Memori-Logs/`), menjawab apakah istilah **MIR** dan **Content-Based Music Recommendation** sudah tercantum, di mana letak istilah **"Machine Learning" / "Training"** yang memicu kerancuan, serta **rencana perbaikan konkret pada *planning* dan draf naskah Anda**.

---

## 🎯 Goal Description

Mencegah terjadinya inkonsistensi terminologi akademik dan *blunder* saat ujian Seminar Proposal (Sempro) dan Sidang Tugas Akhir ITERA.
1. Memetakan catatan Obsidian mana saja yang sudah benar menyebut **MIR** dan **Content-Based Recommendation**.
2. Mengidentifikasi berkas perencanaan yang masih salah kaprah menggunakan kata **"Training / Pra-Training / Training dummy"**.
3. Menyusun rencana aksi (*Action Plan*) untuk membersihkan istilah rancu tersebut agar naskah, todolist, dan slide Sempro Anda selaras $100\%$ dengan kaidah ilmiah *Music Information Retrieval*.

---

## 🔍 1. Hasil Audit Vault Obsidian: Apakah Sudah Mention MIR & Content-Based?

### ✅ TEMUAN POSITIF: Obsidian Anda SUDAH Menyebut MIR & Content-Based!
Anda sebenarnya sudah berada di jalur yang benar sejak awal. Konsep **MIR** dan **Sistem Rekomendasi Berbasis Konten** sudah tercatat di beberapa file kunci:

1. **`06-Naskah-Draft/Bab-2-Tinjauan-Pustaka.md` (Baris 19 & 24):**
   * Sudah mencantumkan subbab resmi:
     * `## 2.2 Music Information Retrieval (MIR) & Fitur Akustik`
     * `## 2.3 Perkembangan Algoritma Playlist Generation - Sistem rekomendasi konvensional (Collaborative Filtering, Content-Based)`
2. **`09-todolist/Phase-01-Bab-1-Pendahuluan.md` (Baris 72):**
   * Tertulis tegas:
     > *"Teoritis: Memperluas literatur Music Information Retrieval (MIR) mengenai pemanfaatan anotasi deret waktu afektif pada sistem rekomendasi sekuensial."*
3. **`04-Literatur-Review/Spreadsheet-Studi-Literatur.md` (Baris 73, 242, 250):**
   * Mengklasifikasikan paper acuan (Russell, Delbouys, Defferrard) ke dalam klaster:
     * `Music Information Retrieval (MIR)`
     * `Studi Persepsi Human vs Algorithmic MIR`
     * `Dataset Fondasi MIR Terbuka (ISMIR)`

---

## ⚠️ 2. Titik Kerancuan: Di Mana Istilah "Training" Masih Menyelip?

Meskipun konsep MIR sudah ada, istilah **"Training"** dan **"ML Training"** masih bertebaran di dokumen *planning* harian Anda sehingga secara psikologis membuat Anda bingung seolah-olah Anda sedang melatih model AI:

| Lokasi File | Teks yang Tertulis Saat Ini | Mengapa Ini Menjadi Miskonsepsi? |
| :--- | :--- | :--- |
| **`00-Dashboard/Roadmap-Sempro.md`** (Baris 74) | `Sab 13:00–15:30 \| T-07 \| Training dummy` | Menggunakan kata **"Training"**, padahal tugas T-07 hanyalah melakukan *sanity run* evaluasi baseline di terminal. |
| **`01-Sprints/Sprint-2-Bab2-Baseline.md`** (Baris 48) | `Sab 13:00–15:30 \| T-07 training dummy \| 1 run + metrik` | Istilah "training dummy" menciptakan ilusi adanya model yang sedang dilatih per epoch. |
| **`05-Eksperimen/Panduan-Pra-Training-DEAM-Baseline-Gaur.md`** (Judul & Baris 16, 20) | `# Panduan Pra-Training DEAM Baseline Gaur... wajib dilakukan sebelum fitting/training baseline` | Judul "Pra-Training" mengadopsi istilah Deep Learning (seperti pre-training BERT/GPT), padahal isinya adalah ekstraksi audio Librosa & fitting PCA. |
| **`EXPERIMENT/Code/baseline_gaur/traine1.md`** | Judul: `# Traine 1 — Eksekusi Pipeline Baseline Gaur` | Judul "Traine 1" (salah eja dari Training) menimbulkan kesan seolah-olah ada iterasi *training round*. |
| **`EXPERIMENT/Code/baseline_gaur/wandb-set-up.py`** | Script bawaan: `config={"architecture": "CNN", "dataset": "CIFAR-100", "epochs": 10}` | Skrip dummy ini mencatat grafik loss/accuracy fiktif di Weights & Biases yang sama sekali bukan milik TA Anda. |

---

## 🛠️ 3. Rencana Aksi Perbaikan Perencanaan (Action Plan)

Untuk merapikan perencanaan Anda agar tidak ada lagi celah pertanyaan membingungkan dari dosen pembimbing maupun penguji, berikut adalah daftar perbaikan yang kami usulkan:

### Komponen 1: Manajemen Tugas & Dashboard (`00-Dashboard` & `01-Sprints`)
#### [MODIFY] `00-Dashboard/Roadmap-Sempro.md`
* Ubah baris 74:
  - **Lama:** `| Sab 13:00–15:30 | T-07 | Training dummy |`
  - **Baru:** `| Sab 13:00–15:30 | T-07 | Sanity Run & Indeksasi Baseline Gaur |`

#### [MODIFY] `01-Sprints/Sprint-2-Bab2-Baseline.md`
* Ubah baris 48:
  - **Lama:** `| Sab 13:00–15:30 | T-07 training dummy | 1 run + metrik |`
  - **Baru:** `| Sab 13:00–15:30 | T-07 Benchmark Run Baseline | 1 run Q3->Q1 + metrik |`

---

### Komponen 2: Catatan Dokumentasi Eksperimen (`05-Eksperimen`)
#### [MODIFY] `05-Eksperimen/Panduan-Pra-Training-DEAM-Baseline-Gaur.md`
* Ubah judul dan istilah "Pra-Training":
  - **Lama:** `# 📖 Panduan Pra-Training & Pemanfaatan Dataset DEAM...`
  - **Baru:** `# 📖 Panduan Pra-Fitting, Ekstraksi Akustik & Indeksasi Spasial DEAM untuk Baseline Gaur...`
* Ganti frasa *"sebelum fitting/training baseline"* menjadi *"sebelum pembentukan indeks spasial dan eksekusi baseline"*.

---

### Komponen 3: Pembersihan Kode Repositori (`EXPERIMENT/Code/baseline_gaur`)
#### [DELETE] `EXPERIMENT/Code/baseline_gaur/wandb-set-up.py` & Folder `wandb/`
* Hapus file ini dan riwayat run-nya karena mencatat data palsu CNN/CIFAR-100 yang berisiko fatal jika terlihat saat *screen-share* bimbingan.
#### [MODIFY] `EXPERIMENT/Code/baseline_gaur/traine1.md`
* Ubah judul menjadi: `# Run 1 — Eksekusi Pipeline Baseline Gaur dengan Fitur Akustik Nyata (Mode B)`

---

### Komponen 4: Penajaman Draf Naskah Bab 1, 2, dan 3 (`06-Naskah-Draft`)
#### [MODIFY] `06-Naskah-Draft/Bab-3-Metodologi.md`
* Pastikan pada bagian Desain Sistem Usulan dituliskan secara tegas:
  > *"Sistem yang dibangun merupakan **Sistem Rekomendasi Musik Berbasis Konten (Content-Based Music Recommender System)** dengan pendekatan **Two-Stage Sequential Retrieval & Alignment**, bukan model prediktif terbobot."*

---

## 📋 User Review Required

> [!IMPORTANT]
> **Persetujuan Anda Diperlukan:**
> Apakah Anda menyetujui dilakukannya pembaruan istilah (penggantian kata *"Training dummy"* $\to$ *"Sanity Run Baseline"*, dan *"Pra-Training"* $\to$ *"Pra-Fitting & Ekstraksi"*) pada berkas-berkas Obsidian di atas agar vault Anda 100% konsisten dan bersih dari istilah palsu?

---

## ❓ Open Questions
1. Apakah Anda ingin script `wandb-set-up.py` langsung dihapus agar repositori GitHub Anda bersih saat dilihat dosen pembimbing?
2. Apakah Anda ingin dibuatkan satu file ringkasan baru di Obsidian bernama **`3_PANDUAN_TERMINOLOGI_SEMPRO.md`** yang berisi kamus istilah: apa yang boleh diucapkan dan apa yang dilarang diucapkan saat presentasi?


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
