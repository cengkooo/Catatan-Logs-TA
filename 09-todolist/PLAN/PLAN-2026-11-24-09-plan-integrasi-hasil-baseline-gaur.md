---
title: "Rencana Integrasi Hasil Replikasi Baseline Gaur ke Naskah Draf TA 1"
type: plan
date: 2026-11-24
time_wib: "22:00"
status: implemented
category: naskah
topic: "Integrasi Hasil Baseline Gaur ke Bab 3"
conversation_id: ee38c501-ab09-4aed-8c1b-4f2aeea4a808
source_artifact: "ee38c501-ab09-4aed-8c1b-4f2aeea4a808/plan_integrasi_hasil_baseline_gaur.md"
daily_log: "[[2026-11-24]]"
prompt_history: "[[Prompt-2026-11-24]]"
paired_artifacts:
  - "[[BRIEF-2026-11-24-05-integrasi-hasil-baseline-gaur-bab3]]"
related_todolist:
  - "[[03-Phase-03-Bab-3-Metodologi-Desain]]"
  - "[[06-Task-Baseline-KNN-Gaur]]"
related_folders:
  - "Catatan-Memori/Catatan-Memori-Logs/"
  - "EXPERIMENT/"
  - "Eksperimen/"
related_files:
  - "Catatan-Memori/Catatan-Memori-Logs"
tags:
  - todolist
  - plan-artifact
  - naskah
  - status/implemented
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-11-24, 22:00 WIB
> - **Topik Sesi:** Integrasi Hasil Baseline Gaur ke Bab 3
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `ee38c501-ab09-4aed-8c1b-4f2aeea4a808/plan_integrasi_hasil_baseline_gaur.md`
> - **Log Harian:** Daily Log: [[2026-11-24]] | Prompt History: [[Prompt-2026-11-24]]
> - **Pasangan Brief-Log:** [[BRIEF-2026-11-24-05-integrasi-hasil-baseline-gaur-bab3]]
> - **Catatan 09-todolist Terkait:** [[03-Phase-03-Bab-3-Metodologi-Desain]], [[06-Task-Baseline-KNN-Gaur]]
> - **Folder Terkait:** `Catatan-Memori/Catatan-Memori-Logs/`, `EXPERIMENT/`, `Eksperimen/`
> - **Berkas Terkait:** `Catatan-Memori/Catatan-Memori-Logs`
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# 📋 Rencana Integrasi Hasil Replikasi Baseline Gaur ke Naskah Draf TA 1

Dokumen ini memetakan status pemanfaatan hasil replikasi baseline Gaur & Donnelly (2020) yang telah dieksekusi di `EXPERIMENT/Code/baseline_gaur/experiments/results/` ke dalam draf naskah proposal di `Catatan-Memori/Catatan-Memori-Logs/06-Naskah-Draft/`, serta langkah implementasi untuk melengkapi integrasinya.

---

## ⚖️ Status Eksisting: YES vs NO

| Komponen Hasil Eksperimen Baseline | File Sumber | Status di Naskah | Lokasi di Naskah Draf |
| :--- | :--- | :---: | :--- |
| **Statistik Intra-Song Dynamics DEAM**<br>(98,11% pergeseran kuadran, $\Delta = 0,1937 - 0,5950$, sampling 2 Hz) | `deam_intra_song_stats.json` | **YES**<br>(Sudah Terintegrasi) | • **Bab 1:** Subbab 1.1 Paragraf 5, Subbab 1.2 Poin 3, Subbab 1.3 Poin 3<br>• **Bab 2:** Subbab 2.1.2 & Subbab 2.1.5<br>• **Bab 3:** Subbab 3.1 & Subbab 3.3.1 |
| **Temuan Pola 540 Batch Run Gaur**<br>(Skor kehalusan rute diagonal ~0,99 vs rute lintas kuadran anjlok ke ~0,61–0,71) | `batch_quadrant_experiments_deam.csv` | **YES**<br>(Sudah Terintegrasi Naratif) | • **Bab 1:** Subbab 1.1 Paragraf 6 (Bukti empiris *Boundary Jump Problem*)<br>• **Bab 3:** Subbab 3.5.2 (Dasar penentuan desain 540 run) |
| **Tabel Angka Metrik Komparasi Jarak**<br>(Cosine: PCC 0,9781, Var 0,000349; Euclidean: PCC 0,9876; Manhattan: PCC 0,9762) | `metrics_comparison_deam.csv` | **NO**<br>(Belum Masuk Tabel Formal) | Belum disajikan sebagai tabel angka formal di Bab 3 Subbab 3.5 sebagai *Preliminary Baseline Benchmark PoC* |
| **Visualisasi Trajectory Traversal Baseline**<br>(Grafik lintasan sekuens lagu DEAM di bidang Valence-Arousal) | `baseline_deam_traversal_plot.png` | **NO**<br>(Belum Disematkan Gambar) | Belum disematkan sebagai visualisasi pembuktian empiris awal di Bab 3 |

---

## 🎯 Tujuan Rencana Kerja

Mengintegrasikan data kuantitatif dari `metrics_comparison_deam.csv` dan visualisasi `baseline_deam_traversal_plot.png` ke dalam Subbab 3.5 di kedua skenario naskah (`01-Skenario-Murni-Komputasional` dan `02-Skenario-Dual-Evaluation-User-Study`).

### Nilai Tambah Akademik untuk Sempro (TA 1):
1. **Bukti Kesiapan Komputasi (*High Feasibility*):** Mengeliminasi keraguan penguji sidang proposal mengenai apakah algoritma baseline Gaur dapat dijalankan pada dataset DEAM.
2. **Titik Acuan Angka Pasti (*Hard Baseline Ground Truth*):** Mahasiswa memiliki target numerik definitif untuk TA 2 (misal: model usulan wajib mengungguli Smoothness Index Gaur Cosine 0,9781 dan menekan Boundary Jump Cost).
3. **Kepatuhan Format UNESCO ITERA:** Disusun menggunakan format tabel UNESCO standar (nomor/judul di atas *bold*, tanpa garis vertikal, sumber di bawah *italic* 10 pt).

---

## 🛠️ Langkah-Langkah Perubahan Naskah

```mermaid
flowchart TD
    A["Hasil Baseline Lokal (metrics_comparison_deam.csv)"] --> B["Ekstraksi Data Metrik Agregat"]
    B --> C["Sisipkan Subbab 3.5.4 di Skenario 1 (Bab-3-Metodologi.md)"]
    B --> D["Sisipkan Subbab 3.5.4 di Skenario 2 (Bab-3-Metodologi.md)"]
    C --> E["Validasi Format UNESCO & Cross-Reference Persamaan"]
    D --> E
    E --> F["Git Commit & Push ke Repositori Catatan-Logs-TA"]
```

### Langkah 1: Penambahan Subbab 3.5.4 pada Skenario 1 (Murni Komputasional)
Menambahkan Subbab **3.5.4 Hasil Awal Replikasi Model Acuan (Preliminary Baseline Benchmark)** pada `01-Skenario-Murni-Komputasional/Bab-3-Metodologi.md` yang memuat:
* **Tabel 3.2 Kinerja Baseline Gaur dan Donnelly (2020) pada Korpus DEAM**:
  - Kolom: Metrik Jarak, Smoothness Index (PCC), Evenness V-A ($\sigma^2$), Evenness Audio ($\sigma^2$), Mean V-A Step, Mean Audio Step.
  - Baris: Cosine Distance, Euclidean Distance, Manhattan Distance.
* Analisis singkat interpretasi angka: Mengapa metrik Cosine dipilih sebagai konfigurasi utama dan bagaimana nilai PCC 0,9781 menjadi *baseline threshold* yang akan dievaluasi penurunannya ($\ge 15\%$) pada TA 2.

### Langkah 2: Penambahan Subbab 3.5.4 pada Skenario 2 (Dual Evaluation)
Menambahkan subbab yang serupa pada `02-Skenario-Dual-Evaluation-User-Study/Bab-3-Metodologi.md` sebelum Subbab 3.6 (*Desain Protokol User Listening Study*), sehingga penguji melihat kesiapan komputasional sebelum memasuki penjelasan protokol eksperimen manusia.

### Langkah 3: Verifikasi Konsistensi & Commit Git
* Memastikan seluruh penomoran tabel dan persamaan tetap runtut.
* Menjalankan *commit* dan *push* pada repositori `Catatan-Memori/Catatan-Memori-Logs` agar artefak tercatat aman di GitHub.


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
