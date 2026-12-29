---
title: "Pemetaan Halaman Sumber Gaur (2023) & Rencana Anotasi Node-Graph"
type: plan
date: 2026-11-26
time_wib: "15:27"
status: implemented
category: slides-gdrive-eksperimen
topic: "Diagram Alur, Slide M01 & Arsitektur Google Drive"
conversation_id: 8d5600f1-ffdc-4ef7-9524-f172279ffbb0
source_artifact: "8d5600f1-ffdc-4ef7-9524-f172279ffbb0/gaur_page_mapping_plan.md"
daily_log: "[[2026-11-26]]"
prompt_history: "[[Prompt-2026-11-26]]"
paired_artifacts:
  - "[[BRIEF-2026-11-26-01-penyelarasan-progres-m01-dan-chapter1]]"
related_todolist:
  - "[[08-Task-Setup-GDrive-dan-Backup]]"
  - "[[14-Task-Generate-Slides-Typst-dari-Naskah]]"
related_folders:
  - "Catatan-Memori/Catatan-Memori-Logs/"
  - "Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/"
  - "EXPERIMENT/"
  - "referensi/"
related_files:
  - "Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/Alur-Uji-Coba-Baseline-Gaur.canvas"
  - "Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/Alur-Uji-Coba-Baseline-Gaur.md"
  - "Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/jurnal"
tags:
  - todolist
  - plan-artifact
  - slides-gdrive-eksperimen
  - status/implemented
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-11-26, 15:27 WIB
> - **Topik Sesi:** Diagram Alur, Slide M01 & Arsitektur Google Drive
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `8d5600f1-ffdc-4ef7-9524-f172279ffbb0/gaur_page_mapping_plan.md`
> - **Log Harian:** Daily Log: [[2026-11-26]] | Prompt History: [[Prompt-2026-11-26]]
> - **Pasangan Brief-Log:** [[BRIEF-2026-11-26-01-penyelarasan-progres-m01-dan-chapter1]]
> - **Catatan 09-todolist Terkait:** [[08-Task-Setup-GDrive-dan-Backup]], [[14-Task-Generate-Slides-Typst-dari-Naskah]]
> - **Folder Terkait:** `Catatan-Memori/Catatan-Memori-Logs/`, `Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/`, `EXPERIMENT/`, `referensi/`
> - **Berkas Terkait:** `Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/Alur-Uji-Coba-Baseline-Gaur.canvas`, `Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/Alur-Uji-Coba-Baseline-Gaur.md`, `Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/jurnal`
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Pemetaan Halaman Sumber Gaur (2023) & Rencana Anotasi Node-Graph

## Goal Description

Menjawab asal-usul setiap langkah pada [Alur-Uji-Coba-Baseline-Gaur.canvas](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/Alur-Uji-Coba-Baseline-Gaur.canvas) berdasarkan naskah asli tesis **Shaurya Gaur (2023)** ([`01_artikel_2023_Mood-Dynamic Playlist Interpolating a Path of Emotions Using a KNN Algorithm.md`](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/jurnal%20as%20md/01_artikel_2023_Mood-Dynamic%20Playlist%20Interpolating%20a%20Path%20of%20Emotions%20Using%20a%20KNN%20Algorithm.md)), sekaligus memisahkan bagian yang berasal dari **Gaur (2023)** vs **adaptasi/penguatan lokal** pada kode `EXPERIMENT/Code/baseline_gaur/`.

---

## Tabel Pemetaan Sumber (Gaur 2023 vs Adaptasi Lokal)

| Node | Komponen di Canvas / Kode | Sumber Asli di Tesis Gaur (2023) | Keterangan |
| :--- | :--- | :--- | :--- |
| **1** | Load Dataset DEAM (`deam_loader.py`) | **Adaptasi Lokal** *(Gaur pakai DMDD/Spotify/MSD di **Sec. 5, hal. 13–22**)* | Mengganti DMDD dengan **DEAM** (1.802 klip, anotasi statis & 2 Hz) |
| **2** | Preprocessing: PCA 12D, Yeo-Johnson, `5.5 × IQR`, `MinMaxScaler` (`preprocessing.py`) | **Sec. 6.1–6.2, hal. 23–25** | Identik dengan pipeline Gaur (Tabel 10 hal. 23–24, `5.5 × IQR` & Yeo-Johnson hal. 24–25) |
| **3** | Stratified 4-Quadrant Split (`split_utils.py`) | **Adaptasi Lokal** *(tidak ada di Gaur 2023)* | Penguatan anti-*data leakage* (70/15/15) agar kelas kuadran Q1–Q4 seimbang |
| **4** | Spatial Index KD-Tree (`dataset.py` / `SongDatasetClass`) | **Sec. 6.3, hal. 26** | Nama kelas `SongDatasetClass` diambil langsung dari Sec. 6.3 hal. 26 |
| **5–8** | `TwoStagePlaylistGenerator`: Algorithm 1, Eq. 5 Waypoint + Stage 1 KNN + Stage 2 Audio Distance | **Sec. 7 (Algorithm 1), Sec. 7.1–7.2, hal. 27–30** | Eq. 5 Waypoint & $K=7$ di Sec. 7.1 (hal. 29); Stage 2 distance di Sec. 7.2 (hal. 30) |
| **9A–9B** | Uji Single-Run & Batch 6 Rute Kuadran (`run_experiment.py`, `run_quadrant_experiments.py`) | **Sec. 8.1 (hal. 32–33) & Sec. 9.1–9.4 (hal. 36–44)** | Variasi metrik jarak (Sec. 9.1 hal. 36), nilai $K$ (Sec. 9.3 hal. 42), panjang $N$ (Sec. 9.4 hal. 43) |
| **10** | Metrik Evaluasi: Smoothness PCC (Eq. 6) & Evenness $\text{Var}(\text{RMSE})$ (Eq. 7) | **Sec. 8.2.1–8.2.2, hal. 33–35** | Rumus Eq. 6 (hal. 33–34) & Eq. 7 (hal. 34–35) |
| **11** | Audit Dinamika Intra-Lagu 98,11% (`analyze_intra_song_dynamics.py`) | **Adaptasi Lokal** *(mengisi gap **Sec. 10.2 Limitations, hal. 50**)* | Bukti empiris lokal di DEAM untuk menguji limitasi titik statis Gaur |

---

## Open Questions

> [!IMPORTANT]
> Apakah Anda ingin saya **memperbarui** [Alur-Uji-Coba-Baseline-Gaur.canvas](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/Alur-Uji-Coba-Baseline-Gaur.canvas) dan [Alur-Uji-Coba-Baseline-Gaur.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/Alur-Uji-Coba-Baseline-Gaur.md) agar setiap node mencantumkan label referensi **`[Gaur 2023, Sec. X, hal. Y]`** dan **`[Adaptasi Lokal]`**?

---

## Proposed Changes (Jika Disetujui)

### `Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/`
#### [MODIFY] [Alur-Uji-Coba-Baseline-Gaur.canvas](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/Alur-Uji-Coba-Baseline-Gaur.canvas)
- Menambahkan tag referensi halaman Gaur (`Sec. 6.1–6.3 hal. 23–26`, `Sec. 7 hal. 27–30`, `Sec. 8.1–8.2 hal. 32–35`, `Sec. 9.1–9.4 hal. 36–44`) pada teks masing-masing node, serta menandai node 1, 3, dan 11 sebagai `[Adaptasi Lokal]`.

#### [MODIFY] [Alur-Uji-Coba-Baseline-Gaur.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/Alur-Uji-Coba-Baseline-Gaur.md)
- Menambahkan tabel pemetaan halaman Gaur (2023) vs adaptasi lokal di bawah diagram Mermaid.

---

## Verification Plan

### Automated Tests
```powershell
python -c "import json; d=json.load(open(r'Catatan-Memori\Catatan-Memori-Logs\04-Literatur-Review\Alur-Uji-Coba-Baseline-Gaur.canvas', encoding='utf-8')); print('Valid JSON! Nodes:', len(d['nodes']), 'Edges:', len(d['edges']))"
```


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
