---
title: "Rencana Penyusunan Pertanyaan & Poin Diskusi (16 Pilar Fondasi TA)"
type: plan
date: 2026-11-26
time_wib: "16:46"
status: implemented
category: slides-gdrive-eksperimen
topic: "Diagram Alur, Slide M01 & Arsitektur Google Drive"
conversation_id: 8d5600f1-ffdc-4ef7-9524-f172279ffbb0
source_artifact: "8d5600f1-ffdc-4ef7-9524-f172279ffbb0/discussion_questions_16_pillars_plan.md"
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
  - "Slides/02-Progress/"
related_files:
  - "Catatan-Memori/Catatan-Memori-Logs/09-todolist/00-Phase-00-Fundamental-TA-dan-Penguatan-Naskah.md"
  - "Slides/02-Progress/01-Minggu-01-Baseline-DEAM/progres_m01.typ"
tags:
  - todolist
  - plan-artifact
  - slides-gdrive-eksperimen
  - status/implemented
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-11-26, 16:46 WIB
> - **Topik Sesi:** Diagram Alur, Slide M01 & Arsitektur Google Drive
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `8d5600f1-ffdc-4ef7-9524-f172279ffbb0/discussion_questions_16_pillars_plan.md`
> - **Log Harian:** Daily Log: [[2026-11-26]] | Prompt History: [[Prompt-2026-11-26]]
> - **Pasangan Brief-Log:** [[BRIEF-2026-11-26-01-penyelarasan-progres-m01-dan-chapter1]]
> - **Catatan 09-todolist Terkait:** [[08-Task-Setup-GDrive-dan-Backup]], [[14-Task-Generate-Slides-Typst-dari-Naskah]]
> - **Folder Terkait:** `Catatan-Memori/Catatan-Memori-Logs/`, `Catatan-Memori/Catatan-Memori-Logs/09-todolist/`, `Slides/`, `Slides/02-Progress/`
> - **Berkas Terkait:** `Catatan-Memori/Catatan-Memori-Logs/09-todolist/00-Phase-00-Fundamental-TA-dan-Penguatan-Naskah.md`, `Slides/02-Progress/01-Minggu-01-Baseline-DEAM/progres_m01.typ`
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Rencana Penyusunan Pertanyaan & Poin Diskusi (16 Pilar Fondasi TA)

## Goal Description

Menyusun ulang bagian akhir [progres_m01.typ](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Slides/02-Progress/01-Minggu-01-Baseline-DEAM/progres_m01.typ) agar **pertanyaan & poin diskusi kepada dosen pembimbing** benar-benar mengunci seluruh **16 Pilar Fondasi TA** di [00-Phase-00-Fundamental-TA-dan-Penguatan-Naskah.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/09-todolist/00-Phase-00-Fundamental-TA-dan-Penguatan-Naskah.md).

---

## 4 Blok Pertanyaan Kunci (Mencakup Pilar 1–16)

1. **Blok 1 — Penguncian Judul, Gap, RM–TP, & Batasan (Pilar 1–7):**
   - *Pertanyaan:* Apakah *framing* *Research Gap* (*static-point* Gaur vs *Dynamic Mood Trajectory*), keselarasan 1:1 antara 3 RM & 3 TP, serta **7 Batasan Masalah** (DEAM 30s stabil, non-*real-time*) sudah dinilai cukup tajam dan realistis untuk Sempro?
2. **Blok 2 — Desain Metode Usulan, Intro/Outro, & Kontribusi (Pilar 8–10, 13–14):**
   - *Pertanyaan:* Pada Tahap 2, apakah jendela *intro/outro* **6 *timestamp* (3 detik)** dan skema bobot komposit ($w_1, w_2, w_3$) perlu *grid search* atau cukup diuji sensitivitasnya, serta apakah batas **Replikasi vs Kontribusi Baru** sudah cukup jelas?
3. **Blok 3 — Baseline, Uji Ablasi, Statistik, & Fallback Plan (Pilar 11–12, 15):**
   - *Pertanyaan:* Apakah pembanding **Gaur + Naive Random** ditambah **Uji Ablasi (*Trajectory Filter ON vs OFF*)** pada 540 *batch run* (Wilcoxon $\alpha = 0{,}05$) sudah memadai, dan apakah *Fallback Plan* (analisis diagnostik per kuadran) disetujui?
4. **Blok 4 — Protokol *Blind A/B*, Validitas, & Etika UU PDP (Pilar 16):**
   - *Pertanyaan:* Apakah desain **6 pasang klip 30 detik** ($N \ge 30$, Likert 5 poin, *Cronbach's Alpha* $\ge 0{,}70$, anonimisasi `R01–R30` sesuai **UU PDP No. 27/2022**) sudah siap dijalankan pasca-Sempro?

---

## Open Questions

> [!IMPORTANT]
> Pilih tata letak yang Anda inginkan di `progres_m01.typ`:
> - **Opsi A (Disarankan — 11 Slide):** **Slide 10** khusus memuat **4 Blok Pertanyaan Diskusi (grid 2x2)** agar lega & tidak sesak, lalu **Slide 11** berisi **Rencana Kerja Berikutnya & Target ACC Sempro**.
> - **Opsi B (Tetap 10 Slide):** Padatkan 4 pertanyaan ke kolom kiri Slide 10 dan Rencana Kerja di kolom kanan Slide 10.

---

## Proposed Changes

### [MODIFY] [progres_m01.typ](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Slides/02-Progress/01-Minggu-01-Baseline-DEAM/progres_m01.typ)
- Mengganti Slide 10 lama dengan 4 blok pertanyaan berbasis 16 Pilar (Opsi A: Slide 10 + Slide 11; atau Opsi B: Slide 10 padat).

---

## Verification Plan
- Kompilasi `progres_m01.typ` dengan `typst.exe` (`TYPST_EXIT=0`, `0` warning, dan cek jumlah halaman sesuai opsi yang dipilih).


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
