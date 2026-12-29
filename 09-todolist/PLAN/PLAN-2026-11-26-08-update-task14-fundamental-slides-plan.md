---
title: "Rencana Update `14-Task-Generate-Slides-Typst-dari-Naskah.md` (Integrasi Fundamental TA)"
type: plan
date: 2026-11-26
time_wib: "16:07"
status: implemented
category: slides-gdrive-eksperimen
topic: "Diagram Alur, Slide M01 & Arsitektur Google Drive"
conversation_id: 8d5600f1-ffdc-4ef7-9524-f172279ffbb0
source_artifact: "8d5600f1-ffdc-4ef7-9524-f172279ffbb0/update_task14_fundamental_slides_plan.md"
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
  - "Eksperimen/"
  - "Slides/"
  - "referensi/"
related_files:
  - "Catatan-Memori/Catatan-Memori-Logs/09-todolist/00-Phase-00-Fundamental-TA-dan-Penguatan-Naskah.md"
  - "Catatan-Memori/Catatan-Memori-Logs/09-todolist/14-Task-Generate-Slides-Typst-dari-Naskah.md"
tags:
  - todolist
  - plan-artifact
  - slides-gdrive-eksperimen
  - status/implemented
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-11-26, 16:07 WIB
> - **Topik Sesi:** Diagram Alur, Slide M01 & Arsitektur Google Drive
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `8d5600f1-ffdc-4ef7-9524-f172279ffbb0/update_task14_fundamental_slides_plan.md`
> - **Log Harian:** Daily Log: [[2026-11-26]] | Prompt History: [[Prompt-2026-11-26]]
> - **Pasangan Brief-Log:** [[BRIEF-2026-11-26-01-penyelarasan-progres-m01-dan-chapter1]]
> - **Catatan 09-todolist Terkait:** [[08-Task-Setup-GDrive-dan-Backup]], [[14-Task-Generate-Slides-Typst-dari-Naskah]]
> - **Folder Terkait:** `Catatan-Memori/Catatan-Memori-Logs/`, `Catatan-Memori/Catatan-Memori-Logs/09-todolist/`, `Eksperimen/`, `Slides/`, `referensi/`
> - **Berkas Terkait:** `Catatan-Memori/Catatan-Memori-Logs/09-todolist/00-Phase-00-Fundamental-TA-dan-Penguatan-Naskah.md`, `Catatan-Memori/Catatan-Memori-Logs/09-todolist/14-Task-Generate-Slides-Typst-dari-Naskah.md`
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Rencana Update `14-Task-Generate-Slides-Typst-dari-Naskah.md` (Integrasi Fundamental TA)

## Goal Description

Memperbarui [14-Task-Generate-Slides-Typst-dari-Naskah.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/09-todolist/14-Task-Generate-Slides-Typst-dari-Naskah.md) agar mencakup panduan terstruktur menyusun **Slide Fundamental TA (dari konsep paling dasar)** berdasarkan **16 Pilar** di [00-Phase-00-Fundamental-TA-dan-Penguatan-Naskah.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/09-todolist/00-Phase-00-Fundamental-TA-dan-Penguatan-Naskah.md) sebelum masuk ke slide progres mingguan dan bukti eksperimen.

---

## Proposed Changes

### `Catatan-Memori/Catatan-Memori-Logs/09-todolist/`
#### [MODIFY] [14-Task-Generate-Slides-Typst-dari-Naskah.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/09-todolist/14-Task-Generate-Slides-Typst-dari-Naskah.md)
1. **Perluasan Bagian I (Pemetaan 16 Pilar Fundamental TA $\to$ 4 Slide Dasar untuk Dosen):**
   - **Slide F1 — Akar Masalah, Gap, & Identitas Riset (Pilar 1–4):** Urgensi industri (*skip rate* 37%), keterbatasan *static-point* Gaur & Donnelly (2023), fakta DEAM 98,11%, hingga kalimat *Research Gap* & Judul.
   - **Slide F2 — Rumusan Masalah, Tujuan 1:1, & Batasan (Pilar 5–7):** Peta keterhubungan 1:1 antara 3 RM dan 3 TP terukur ($\mathcal{S}$ turun $\ge 15\%$, Wilcoxon $p < 0{,}05$, *Blind A/B* $N \ge 30$) + 7 tameng *Scope* (2D $V\text{-}A$, DEAM 30s stabil, $M \in \{5,10,15\}$).
   - **Slide F3 — Landasan Teori, Data DEAM, & Metode Usulan (Pilar 8–10, 13–14):** Russell (1980), Wang (2024) REMAST, *holdout split* DEAM 1.802 klip, arsitektur 2-tahap (*KNN* $K=20$ + *Dynamic Trajectory Alignment* & $\mathcal{BJC}$), dan pemisahan **Replikasi vs Kontribusi Baru**.
   - **Slide F4 — Evaluasi, Uji Ablasi, Risiko, & Etika (Pilar 11–12, 15–16):** Baseline (Gaur + Naive Random), **Uji Ablasi ON vs OFF** (`meyes2019ablation`, `bendada2023scalable`), *Blind A/B* + *Cronbach's Alpha* + *Spearman*, *Fallback Plan*, dan **UU PDP No. 27/2022**.
2. **Pembaruan Bagian II (Tahap 2 — Todolist Coding Typst):**
   - Menambahkan sub-langkah pembuatan **Blok Slide Fundamental (F1–F4)** tepat setelah `#cover-slide` memakai komponen `itera_theme.typ` (`#slide-header`, `#grid`, `#card-box`), sebelum masuk ke slide Matriks Progres dan Bukti Empiris DEAM.
   - Menambahkan referensi ke 4 diagram alur di `05-Eksperimen/` (`Alur-Uji-Coba-Baseline-Gaur`, `Alur-Metode-Usulan-Trajectory-Alignment`, `Alur-Evaluasi-Komparatif-dan-Ablasi`, `Alur-Blind-AB-Listening-Test`) sebagai bahan narasi visual saat bimbingan.

---

## Verification Plan

### Automated Tests
- Membaca ulang `14-Task-Generate-Slides-Typst-dari-Naskah.md` untuk memastikan seluruh 16 Pilar dari `00-Phase-00` terpetakan lengkap (Pilar 1 s.d. 16) dan tidak ada tautan rusak.

### Manual Verification
- Membuka `14-Task-Generate-Slides-Typst-dari-Naskah.md` di Obsidian untuk memastikan alur penjelasan ke dosen sudah runtut dari paling dasar hingga teknis implementasi.


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
