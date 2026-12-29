---
title: "Rencana Penambahan Contoh Penerapan Algoritma di Platform Musik Mainstream"
type: plan
date: 2026-11-26
time_wib: "16:23"
status: implemented
category: slides-gdrive-eksperimen
topic: "Diagram Alur, Slide M01 & Arsitektur Google Drive"
conversation_id: 8d5600f1-ffdc-4ef7-9524-f172279ffbb0
source_artifact: "8d5600f1-ffdc-4ef7-9524-f172279ffbb0/add_streaming_platforms_examples_plan.md"
daily_log: "[[2026-11-26]]"
prompt_history: "[[Prompt-2026-11-26]]"
paired_artifacts:
  - "[[BRIEF-2026-11-26-01-penyelarasan-progres-m01-dan-chapter1]]"
related_todolist:
  - "[[08-Task-Setup-GDrive-dan-Backup]]"
  - "[[14-Task-Generate-Slides-Typst-dari-Naskah]]"
related_folders:
  - "Catatan-Memori/Catatan-Memori-Logs/"
  - "Catatan-Memori/Catatan-Memori-Logs/09-todolist/"
  - "Slides/"
related_files:
  - "Catatan-Memori/Catatan-Memori-Logs/09-todolist/14-Task-Generate-Slides-Typst-dari-Naskah.md"
tags:
  - todolist
  - plan-artifact
  - slides-gdrive-eksperimen
  - status/implemented
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-11-26, 16:23 WIB
> - **Topik Sesi:** Diagram Alur, Slide M01 & Arsitektur Google Drive
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `8d5600f1-ffdc-4ef7-9524-f172279ffbb0/add_streaming_platforms_examples_plan.md`
> - **Log Harian:** Daily Log: [[2026-11-26]] | Prompt History: [[Prompt-2026-11-26]]
> - **Pasangan Brief-Log:** [[BRIEF-2026-11-26-01-penyelarasan-progres-m01-dan-chapter1]]
> - **Catatan 09-todolist Terkait:** [[08-Task-Setup-GDrive-dan-Backup]], [[14-Task-Generate-Slides-Typst-dari-Naskah]]
> - **Folder Terkait:** `Catatan-Memori/Catatan-Memori-Logs/`, `Catatan-Memori/Catatan-Memori-Logs/09-todolist/`, `Slides/`
> - **Berkas Terkait:** `Catatan-Memori/Catatan-Memori-Logs/09-todolist/14-Task-Generate-Slides-Typst-dari-Naskah.md`
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Rencana Penambahan Contoh Penerapan Algoritma di Platform Musik Mainstream

## Goal Description

Menambahkan bagian khusus pada [14-Task-Generate-Slides-Typst-dari-Naskah.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/09-todolist/14-Task-Generate-Slides-Typst-dari-Naskah.md) yang merangkum **contoh nyata penerapan algoritma *playlist* & *mood* di platform musik mainstream** (**Spotify**, **Deezer**, **YouTube Music**, dan **Apple Music**) lengkap dengan perbandingan keterbatasannya terhadap metode usulan TA (*Dynamic Trajectory Alignment*).

---

## Proposed Changes

### `Catatan-Memori/Catatan-Memori-Logs/09-todolist/`
#### [MODIFY] [14-Task-Generate-Slides-Typst-dari-Naskah.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/09-todolist/14-Task-Generate-Slides-Typst-dari-Naskah.md)
Menambahkan subbagian **Contoh Penerapan Algoritma di Platform Musik Mainstream (Konteks Industri untuk Slide F1 & Q&A)** di bawah `Bagian I`:
1. **Spotify:**
   - *Simulation-based Reinforcement Learning* (`tomasi2023automatic`) untuk urutan trek sekuensial (*Autoplay/Daily Mix*), serta fitur audio *Valence/Energy* dan studi empiris koherensi *skip rate* 37% (`schweiger2025impact`).
   - *Batasan:* *Black-box*, biaya komputasi tinggi, belum mengikuti kurva $V\text{-}A$ eksplisit antar-ujung lagu.
2. **Deezer:**
   - **Flow Moods** (`bontempelli2022flowmoods`) untuk radio berbasis mood & **Two-Stage Scalable Playlist Continuation** (`bendada2023scalable`, ACM SIGIR) untuk *candidate generation + reranking*.
   - *Batasan:* *Flow Moods* terkunci pada satu kategori mood tunggal (belum *mood-arc* dinamis kontinu).
3. **YouTube Music:**
   - *Mood Filters* (*Energize, Relax, Focus, Sad*) + *Session-Based Sequential Recommendation* pada fitur *Up Next / Radio*.
   - *Batasan:* Berorientasi pada riwayat sesi & *engagement*, belum menyelaraskan trajektori emosi *outro-intro* 2 Hz.
4. **Apple Music:**
   - *Editorial Curation + Collaborative Filtering* + transisi audio (*Crossfade / AutoMix* berbasis tempo/beat).
   - *Batasan:* Menjaga transisi ritme/akustik, namun belum memodelkan lintasan emosi afektif 2D $V\text{-}A$ secara matematis.

---

## Verification Plan
- Membaca ulang `14-Task-Generate-Slides-Typst-dari-Naskah.md` untuk memastikan seluruh platform tercantum, sitasi paper sesuai `references.bib` (tanpa fabrikasi sitasi untuk klaim non-paper), dan selaras dengan `Slide F1 (Urgency)`.


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
