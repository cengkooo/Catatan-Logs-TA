---
title: "Rencana Implementasi: Rekomendasi Integrasi Hasil Replikasi Baseline Gaur"
type: plan
date: 2026-11-24
time_wib: "22:02"
status: implemented
category: naskah
topic: "Integrasi Hasil Baseline Gaur ke Bab 3"
conversation_id: ee38c501-ab09-4aed-8c1b-4f2aeea4a808
source_artifact: "ee38c501-ab09-4aed-8c1b-4f2aeea4a808/rekomendasi_integrasi_baseline.md"
daily_log: "[[2026-11-24]]"
prompt_history: "[[Prompt-2026-11-24]]"
paired_artifacts:
  - "[[BRIEF-2026-11-24-05-integrasi-hasil-baseline-gaur-bab3]]"
related_todolist:
  - "[[03-Phase-03-Bab-3-Metodologi-Desain]]"
  - "[[06-Task-Baseline-KNN-Gaur]]"
related_folders:
  - "Catatan-Memori/Catatan-Memori-Logs/"
  - "Catatan-Memori/Catatan-Memori-Logs/06-Naskah-Draft/"
related_files:
  - "Catatan-Memori/Catatan-Memori-Logs"
  - "Catatan-Memori/Catatan-Memori-Logs/06-Naskah-Draft/01-Skenario-Murni-Komputasional/Bab-3-Metodologi.md"
  - "Catatan-Memori/Catatan-Memori-Logs/06-Naskah-Draft/02-Skenario-Dual-Evaluation-User-Study/Bab-3-Metodologi.md"
tags:
  - todolist
  - plan-artifact
  - naskah
  - status/implemented
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-11-24, 22:02 WIB
> - **Topik Sesi:** Integrasi Hasil Baseline Gaur ke Bab 3
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `ee38c501-ab09-4aed-8c1b-4f2aeea4a808/rekomendasi_integrasi_baseline.md`
> - **Log Harian:** Daily Log: [[2026-11-24]] | Prompt History: [[Prompt-2026-11-24]]
> - **Pasangan Brief-Log:** [[BRIEF-2026-11-24-05-integrasi-hasil-baseline-gaur-bab3]]
> - **Catatan 09-todolist Terkait:** [[03-Phase-03-Bab-3-Metodologi-Desain]], [[06-Task-Baseline-KNN-Gaur]]
> - **Folder Terkait:** `Catatan-Memori/Catatan-Memori-Logs/`, `Catatan-Memori/Catatan-Memori-Logs/06-Naskah-Draft/`
> - **Berkas Terkait:** `Catatan-Memori/Catatan-Memori-Logs`, `Catatan-Memori/Catatan-Memori-Logs/06-Naskah-Draft/01-Skenario-Murni-Komputasional/Bab-3-Metodologi.md`, `Catatan-Memori/Catatan-Memori-Logs/06-Naskah-Draft/02-Skenario-Dual-Evaluation-User-Study/Bab-3-Metodologi.md`
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# 📑 Rencana Implementasi: Rekomendasi Integrasi Hasil Replikasi Baseline Gaur

## 🎯 Deskripsi Masalah & Rekomendasi

**Pertanyaan Pengguna:** *YES OR NO, RECOMEND?* (Apakah direkomendasikan untuk memasukkan tabel hasil eksperimen baseline Gaur yang sudah dibuat ke dalam naskah draf proposal?)

**Rekomendasi Tegas:** **YES (SANGAT DIREKOMENDASIKAN / 100% STRATEGIS)**.

### Alasan Mengapa Sangat Direkomendasikan:
1. **Menghancurkan Keraguan Penguji saat Sempro (*High Feasibility & PoC*):**
   * Pertanyaan paling umum penguji pada Seminar Proposal sistem komparatif adalah: *"Apakah Anda yakin model acuan (Gaur 2020) bisa dijalankan pada dataset DEAM? Dari mana Anda tahu metriknya relevan?"*
   * Dengan mencantumkan data awal (*Preliminary Benchmark Proof-of-Concept*) di Bab 3, Anda membuktikan bahwa Anda **sudah berhasil mereplikasi baseline** di GPU lokal sebelum TA 1 selesai. Ini membuktikan kelayakan teknis (*technical feasibility*) tingkat tinggi.
2. **Menyediakan Target Ambang Batas Numerik yang Pasti (*Definitive Ground Truth*):**
   * Di Bab 1 dinyatakan target reduksi Smoothness Index $\ge 15\%$. Jika tabel baseline dimasukkan, penguji melihat angka acuan pastinya: **Cosine PCC = 0,9781** dan **Evenness V-A Var = 0,000349**. Target di TA 2 menjadi sangat terukur.
3. **Memperkuat Diferensiasi terhadap Metrik Tradisional:**
   * Menunjukkan bahwa baseline Gaur menghasilkan langkah audio yang cukup lebar (*Mean Audio Step* 0,2895–0,3506), menjadi dasar empiris mengapa *Dynamic Trajectory Alignment* dibutuhkan untuk meredam lonjakan.

---

## 🔍 User Review Required

> [!IMPORTANT]
> **Penempatan di Naskah Proposal (TA 1):**
> Hasil ini dimasukkan sebagai **Subbab 3.5.4 (Hasil Awal Replikasi Model Acuan / Preliminary Baseline Benchmark)** pada Bab 3 Metodologi, BUKAN sebagai Bab 4 (karena Bab 4 Hasil & Pembahasan baru disusun saat TA 2). Di tradisi proposal akademik, studi pendahuluan (*preliminary study/proof of concept*) di Bab 3 adalah nilai plus yang sangat kuat.

---

## 💡 Open Questions
*Apakah Anda ingin tabel disajikan dengan 3 metrik jarak (Cosine, Euclidean, Manhattan) sesuai isi `metrics_comparison_deam.csv`, atau cukup metrik Cosine (yang menjadi fokus utama)?*
*(Rekomendasi: Tampilkan ketiganya dalam 1 tabel ringkas agar memperlihatkan ketuntasan eksperimen eksplorasi).*

---

## 🛠️ Proposed Changes

### Komponen Naskah Draf (06-Naskah-Draft)

```mermaid
flowchart LR
    A["metrics_comparison_deam.csv"] --> B["Format Tabel Standar UNESCO"]
    B --> C["Draf Skenario 1: Bab-3-Metodologi.md"]
    B --> D["Draf Skenario 2: Bab-3-Metodologi.md"]
    C --> E["Git Commit: Integrasi Baseline PoC"]
    D --> E
```

---

#### [MODIFY] `Catatan-Memori/Catatan-Memori-Logs/06-Naskah-Draft/01-Skenario-Murni-Komputasional/Bab-3-Metodologi.md`

Menambahkan Subbab 3.5.4 di akhir Bab 3:

```markdown
### 3.5.4 Hasil Awal Replikasi Model Acuan (Preliminary Baseline Benchmark)

Sebagai pembuktian kelayakan teknis (*proof of concept*) dan titik tolak komparasi untuk tahap implementasi Tugas Akhir 2, model acuan Gaur dan Donnelly (2020) telah direplikasi dan diuji coba pada keseluruhan korpus DEAM (1.802 klip lagu). Pengujian pendahuluan ini mengevaluasi tiga fungsi jarak (*distance metrics*) pada tahap penelusuran tetangga terdekat. Hasil komputasi disajikan pada Tabel 3.2.

**Tabel 3.2** Hasil Pengujian Awal Replikasi Baseline Gaur dan Donnelly (2020) pada Korpus DEAM
| Konfigurasi Metrik Jarak | Smoothness Index (PCC) | Evenness V-A ($\sigma^2$) | Evenness Audio ($\sigma^2$) | Rata-rata Langkah V-A | Rata-rata Langkah Audio |
| :--- | :---: | :---: | :---: | :---: | :---: |
| Cosine Distance | 0,9781 | 0,000349 | 0,005409 | 0,0436 | 0,3506 |
| Euclidean Distance | 0,9876 | 0,000238 | 0,005082 | 0,0441 | 0,3106 |
| Manhattan Distance | 0,9762 | 0,000290 | 0,004930 | 0,0435 | 0,2895 |
*Sumber: Hasil pengujian awal replikasi model acuan pada repositori lokal (2026).*

Data pada Tabel 3.2 membuktikan bahwa algoritma baseline Gaur dan Donnelly (2020) telah terverifikasi berjalan secara fungsional pada data audio lokal dengan menghasilkan korelasi arah yang tinggi (PCC $> 0,97$). Angka ini menjadi *baseline ground truth* formal yang akan dikomparasikan secara *head-to-head* terhadap model usulan *Dynamic Mood Trajectory Alignment* pada tahap eksekusi Tugas Akhir 2.
```

---

#### [MODIFY] `Catatan-Memori/Catatan-Memori-Logs/06-Naskah-Draft/02-Skenario-Dual-Evaluation-User-Study/Bab-3-Metodologi.md`

Menambahkan Subbab 3.5.4 serupa sebelum Subbab 3.6 (*Desain Protokol User Listening Study*).

---

## 🧪 Verification Plan

### Automated Checks
* Menjalankan skrip validasi markdown dan frontmatter Obsidian untuk memastikan tidak ada sintaks rusak:
  ```powershell
  python scratch/check_and_fix_frontmatter.py
  ```
* Memeriksa status git diff repositori `Catatan-Memori/Catatan-Memori-Logs`:
  ```powershell
  git -C "Catatan-Memori/Catatan-Memori-Logs" diff --stat
  ```

### Manual Verification
* Memastikan format tabel mematuhi aturan UNESCO ITERA (Tabel bold di atas rata tengah, sumber di bawah italic 10 pt, pemisah desimal menggunakan tanda koma untuk Bahasa Indonesia baku).
* Memastikan penomoran subbab dan persamaan tetap sinkron.


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
