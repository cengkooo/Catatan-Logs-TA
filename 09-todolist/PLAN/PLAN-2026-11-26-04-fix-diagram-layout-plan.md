---
title: "Rencana Perbaikan Tampilan & Keterbacaan Card (`Alur-Uji-Coba-Baseline-Gaur`)"
type: plan
date: 2026-11-26
time_wib: "15:29"
status: implemented
category: slides-gdrive-eksperimen
topic: "Diagram Alur, Slide M01 & Arsitektur Google Drive"
conversation_id: 8d5600f1-ffdc-4ef7-9524-f172279ffbb0
source_artifact: "8d5600f1-ffdc-4ef7-9524-f172279ffbb0/fix_diagram_layout_plan.md"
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
related_files:
  - "Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/Alur-Uji-Coba-Baseline-Gaur.canvas"
  - "Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/Alur-Uji-Coba-Baseline-Gaur.md"
tags:
  - todolist
  - plan-artifact
  - slides-gdrive-eksperimen
  - status/implemented
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-11-26, 15:29 WIB
> - **Topik Sesi:** Diagram Alur, Slide M01 & Arsitektur Google Drive
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `8d5600f1-ffdc-4ef7-9524-f172279ffbb0/fix_diagram_layout_plan.md`
> - **Log Harian:** Daily Log: [[2026-11-26]] | Prompt History: [[Prompt-2026-11-26]]
> - **Pasangan Brief-Log:** [[BRIEF-2026-11-26-01-penyelarasan-progres-m01-dan-chapter1]]
> - **Catatan 09-todolist Terkait:** [[08-Task-Setup-GDrive-dan-Backup]], [[14-Task-Generate-Slides-Typst-dari-Naskah]]
> - **Folder Terkait:** `Catatan-Memori/Catatan-Memori-Logs/`, `Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/`
> - **Berkas Terkait:** `Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/Alur-Uji-Coba-Baseline-Gaur.canvas`, `Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/Alur-Uji-Coba-Baseline-Gaur.md`
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Rencana Perbaikan Tampilan & Keterbacaan Card (`Alur-Uji-Coba-Baseline-Gaur`)

## Goal Description

Memperbaiki tata letak dan format teks pada [Alur-Uji-Coba-Baseline-Gaur.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/Alur-Uji-Coba-Baseline-Gaur.md) (serta menyesuaikan ukuran card di [Alur-Uji-Coba-Baseline-Gaur.canvas](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/Alur-Uji-Coba-Baseline-Gaur.canvas) bila diperlukan) agar seluruh node/card tampil rapi, proporsional, dan terbaca utuh di Obsidian tanpa teks terpotong atau melebar keluar layar.

### Akar Masalah Tampilan Saat Ini
1. **Tag HTML `<br/>` dan Teks Terlalu Panjang di Mermaid:** Label node di `Alur-Uji-Coba-Baseline-Gaur.md` memakai `<br/>` serta string panjang dalam satu baris, sehingga kotak node di Obsidian menjadi terlalu lebar/terpotong.
2. **Subgraph Terlalu Padat:** 3 subgraph bertumpuk vertikal dengan cabang paralel membuat skala diagram mengecil otomatis (*auto-shrink*) di panel Markdown Obsidian.
3. **Tinggi Card di `.canvas`:** Tinggi `155–170 px` pada node yang memuat heading + rumus LaTeX + 3–4 bullet dapat memunculkan *internal scrollbar* di Obsidian Canvas.

---

## Proposed Changes

### 1. Perbaikan [Alur-Uji-Coba-Baseline-Gaur.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/Alur-Uji-Coba-Baseline-Gaur.md)
#### [MODIFY] Alur-Uji-Coba-Baseline-Gaur.md
- Menghapus seluruh tag `<br/>` dan menggantinya dengan baris baru standar di dalam label terkuotasi Mermaid `id["Baris 1\nBaris 2\nBaris 3"]`.
- Memecah diagram agar tidak mengecil ekstrem:
  - **Diagram Utama (`flowchart TD`)** yang ramping (maks 3–4 kata per baris di tiap node) untuk menggambarkan alur besar dari *Input DEAM* $\to$ *Two-Stage KNN* $\to$ *Evaluasi & Gap*.
  - **Kartu Ringkasan Terstruktur (Markdown Callouts)** untuk Tahap 1, Tahap 2, dan Tahap 3 di bawah diagram sehingga detail rumus, parameter, dan nomor halaman Gaur terbaca besar dan jelas tanpa bergantung pada ukuran font Mermaid.

---

### 2. Perbaikan Ukuran Card [Alur-Uji-Coba-Baseline-Gaur.canvas](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/Alur-Uji-Coba-Baseline-Gaur.canvas)
#### [MODIFY] Alur-Uji-Coba-Baseline-Gaur.canvas
- Memperbesar `height` tiap card dari `155–170` menjadi `215–240` px dan `width` menjadi `320–360` px, serta menyesuaikan `y` tiap baris grup agar tidak ada card yang terpotong atau butuh *scroll* di dalam Obsidian Canvas.

---

## Verification Plan

### Automated Checks
- Validasi JSON `.canvas`:
  ```powershell
  python -c "import json; d=json.load(open(r'Catatan-Memori\Catatan-Memori-Logs\04-Literatur-Review\Alur-Uji-Coba-Baseline-Gaur.canvas', encoding='utf-8')); print('Valid JSON! Nodes:', len(d['nodes']), 'Edges:', len(d['edges']))"
  ```
- Verifikasi tidak ada tag HTML `<br/>` tersisa di blok Mermaid `Alur-Uji-Coba-Baseline-Gaur.md`.

### Manual Verification
- Membuka `Alur-Uji-Coba-Baseline-Gaur.md` (Reading View) dan `Alur-Uji-Coba-Baseline-Gaur.canvas` di Obsidian untuk memastikan semua card dan teks terbaca utuh.


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
