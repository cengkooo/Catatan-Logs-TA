---
title: "Rekomendasi Alur Tambahan untuk Divisualisasikan"
type: plan
date: 2026-11-26
time_wib: "15:34"
status: implemented
category: slides-gdrive-eksperimen
topic: "Diagram Alur, Slide M01 & Arsitektur Google Drive"
conversation_id: 8d5600f1-ffdc-4ef7-9524-f172279ffbb0
source_artifact: "8d5600f1-ffdc-4ef7-9524-f172279ffbb0/recommended_flow_diagrams_plan.md"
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
  - "proposal-penelitian-andryano-123140205/"
  - "proposal-penelitian-andryano-123140205/chapters/"
related_files:
  - "Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/Alur-Uji-Coba-Baseline-Gaur.canvas"
  - "proposal-penelitian-andryano-123140205/chapters/chapter-3.tex"
tags:
  - todolist
  - plan-artifact
  - slides-gdrive-eksperimen
  - status/implemented
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-11-26, 15:34 WIB
> - **Topik Sesi:** Diagram Alur, Slide M01 & Arsitektur Google Drive
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `8d5600f1-ffdc-4ef7-9524-f172279ffbb0/recommended_flow_diagrams_plan.md`
> - **Log Harian:** Daily Log: [[2026-11-26]] | Prompt History: [[Prompt-2026-11-26]]
> - **Pasangan Brief-Log:** [[BRIEF-2026-11-26-01-penyelarasan-progres-m01-dan-chapter1]]
> - **Catatan 09-todolist Terkait:** [[08-Task-Setup-GDrive-dan-Backup]], [[14-Task-Generate-Slides-Typst-dari-Naskah]]
> - **Folder Terkait:** `Catatan-Memori/Catatan-Memori-Logs/`, `Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/`, `proposal-penelitian-andryano-123140205/`, `proposal-penelitian-andryano-123140205/chapters/`
> - **Berkas Terkait:** `Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/Alur-Uji-Coba-Baseline-Gaur.canvas`, `proposal-penelitian-andryano-123140205/chapters/chapter-3.tex`
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Rekomendasi Alur Tambahan untuk Divisualisasikan

## Goal Description

Saat ini baru tersedia node-graph untuk **Baseline Gaur** ([Alur-Uji-Coba-Baseline-Gaur.canvas](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/Alur-Uji-Coba-Baseline-Gaur.canvas)). Berdasarkan struktur Bab III ([chapter-3.tex](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/chapters/chapter-3.tex)), ada **3 alur kunci** yang belum divisualisasikan dan sangat krusial untuk persiapan Sempro:

| Prioritas | Alur yang Disarankan | Mengacu ke Bab III | Menjawab |
| :---: | :--- | :--- | :--- |
| **1** | **Alur Metode Usulan (*Dynamic Trajectory Alignment* + $\mathcal{BJC}$)** | Subbab `3.3.1`–`3.3.2` | **RM 1** (Kontribusi inti pembeda vs Baseline Gaur) |
| **2** | **Alur Evaluasi Komparatif, Uji Ablasi (ON vs OFF), & Wilcoxon** | Subbab `3.5.1`–`3.5.5` | **RM 2** (Bagaimana 3 model + ablasi diadu secara adil) |
| **3** | **Alur *Blind A/B Listening Test* (Uji Perseptual Manusia)** | Subbab `3.6.1`–`3.6.6` | **RM 3** (Bagaimana klip 30s dirangkai, diacak buta, & diuji) |

---

## Open Questions

> [!IMPORTANT]
> Dari 3 alur di atas, mana saja yang ingin dibuatkan grafik node-nya (`.canvas` + `.md` dengan Mermaid & kartu callout)?
> - **Opsi A:** Buat **semua 3 alur** sekaligus.
> - **Opsi B:** Fokus **Prioritas 1 saja** (Metode Usulan *Dynamic Trajectory Alignment*) dulu.
> - **Opsi C:** Pilih kombinasi tertentu (misal **1 & 2** saja, atau **1 & 3**).

---

## Proposed Changes (Jika Disetujui)

### 1. Alur Metode Usulan (`Alur-Metode-Usulan-Trajectory-Alignment.canvas` & `.md`)
- Memvisualisasikan ekstraksi *time-series* DEAM 2 Hz (buang 15s awal $\to$ 30s stabil / 60 *timestamp*) $\to$ pemisahan segmen *intro* & *outro* $\to$ Tahap 1 KNN Candidate Retrieval $\to$ **Tahap 2 *Dynamic Trajectory Alignment* & penalti $\mathcal{BJC}$** (dengan parameter $k, \lambda$, panjang segmen ujung) $\to$ output playlist *mood-arc*.

### 2. Alur Evaluasi & Uji Ablasi (`Alur-Evaluasi-Komparatif-dan-Ablasi.canvas` & `.md`)
- Memvisualisasikan komparasi 3 model (*Naive Random* vs *Baseline Gaur* vs *Metode Usulan*) + **Uji Ablasi** (*Trajectory Filter ON vs OFF*, sitasi `meyes2019ablation`, `bendada2023scalable`) pada 6 rute kuadran $\to$ metrik ($\mathcal{S}$, $\mathcal{CBJC}$, $\mathcal{E}$) $\to$ uji **Wilcoxon Signed-Rank** ($\alpha = 0,05$).

### 3. Alur *Blind A/B Listening Test* (`Alur-Blind-AB-Listening-Test.canvas` & `.md`)
- Memvisualisasikan alur pemilihan pasangan transisi $\to$ *audio stitching* klip sambungan 30s $\to$ pengacakan buta A vs B $\to$ *informed consent* (UU PDP No. 27/2022) & responden ($N \ge 30$) $\to$ kuesioner Likert 5 poin $\to$ *Cronbach's Alpha* ($\ge 0,70$) & korelasi Spearman.

---

## Verification Plan

### Automated Checks
- Validasi JSON seluruh file `.canvas` yang dibuat melalui `json.load()`.
- Verifikasi 0 tag `<br/>` pada blok Mermaid seluruh file `.md`.


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
