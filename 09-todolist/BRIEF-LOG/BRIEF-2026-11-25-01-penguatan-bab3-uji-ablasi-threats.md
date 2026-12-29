---
title: "Walkthrough: Penguatan Bab 3 (Uji Ablasi & Threats to Validity)"
type: brief-log
date: 2026-11-25
time_wib: "21:35"
status: implemented
category: naskah
topic: "Penguatan Bab 3 (Uji Ablasi & Threats to Validity)"
conversation_id: 21e139bf-0772-4efd-b184-f2dbaa8b5d40
source_artifact: "21e139bf-0772-4efd-b184-f2dbaa8b5d40/walkthrough.md"
daily_log: "[[2026-11-25]]"
prompt_history: "[[Prompt-2026-11-25]]"
paired_artifacts:
  - "[[PLAN-2026-11-25-07-phase00-ke-skenario-dual-evaluation]]"
related_todolist:
  - "[[00-Phase-00-Fundamental-TA-dan-Penguatan-Naskah]]"
  - "[[03-Phase-03-Bab-3-Metodologi-Desain]]"
related_folders:
  - "Catatan-Memori/Catatan-Memori-Logs/"
  - "proposal-penelitian-andryano-123140205/"
  - "proposal-penelitian-andryano-123140205/chapters/"
  - "proposal-penelitian-andryano-123140205/thesis.pdf/"
  - "proposal-penelitian-andryano-123140205/thesis.tex/"
related_files:
  - "Catatan-Memori/Catatan-Memori-Logs/06-Naskah-Draft/02-Skenario-Dual-Evaluation-User-Study/Bab-3-Metodologi.md"
  - "proposal-penelitian-andryano-123140205/chapters/chapter-3.tex"
  - "proposal-penelitian-andryano-123140205/thesis.pdf"
  - "proposal-penelitian-andryano-123140205/thesis.tex"
tags:
  - todolist
  - brief-log
  - naskah
  - status/implemented
---

> [!success] Metadata Brief / Walkthrough & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-11-25, 21:35 WIB
> - **Topik Sesi:** Penguatan Bab 3 (Uji Ablasi & Threats to Validity)
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `21e139bf-0772-4efd-b184-f2dbaa8b5d40/walkthrough.md`
> - **Log Harian:** Daily Log: [[2026-11-25]] | Prompt History: [[Prompt-2026-11-25]]
> - **Pasangan Plan:** [[PLAN-2026-11-25-07-phase00-ke-skenario-dual-evaluation]]
> - **Catatan 09-todolist Terkait:** [[00-Phase-00-Fundamental-TA-dan-Penguatan-Naskah]], [[03-Phase-03-Bab-3-Metodologi-Desain]]
> - **Folder Terkait:** `Catatan-Memori/Catatan-Memori-Logs/`, `proposal-penelitian-andryano-123140205/`, `proposal-penelitian-andryano-123140205/chapters/`, `proposal-penelitian-andryano-123140205/thesis.pdf/`, `proposal-penelitian-andryano-123140205/thesis.tex/`
> - **Berkas Terkait:** `Catatan-Memori/Catatan-Memori-Logs/06-Naskah-Draft/02-Skenario-Dual-Evaluation-User-Study/Bab-3-Metodologi.md`, `proposal-penelitian-andryano-123140205/chapters/chapter-3.tex`, `proposal-penelitian-andryano-123140205/thesis.pdf`, `proposal-penelitian-andryano-123140205/thesis.tex`
> - **Navigasi:** [[00-Index-BRIEF-LOG]] | [[00-Index-PLAN]] | [[00-Index-Todolist]]

---

# Walkthrough: Penguatan Bab 3 (Uji Ablasi & Threats to Validity)

## Perubahan yang Dibuat

1. **[Bab-3-Metodologi.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/06-Naskah-Draft/02-Skenario-Dual-Evaluation-User-Study/Bab-3-Metodologi.md):**
   - Menambahkan **Subbab 3.5.5 Desain Uji Ablasi (*Trajectory Filter ON vs OFF*)** merujuk `Meyes et al. (2019)` dan `Bendada et al. (2023)`.
   - Menambahkan **Subbab 3.7 Validitas Penelitian dan Keterbatasan Data (*Threats to Validity*)** (validitas internal dan eksternal).
2. **[chapter-3.tex](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/chapters/chapter-3.tex):**
   - Menyelaraskan penambahan **3.5.5 Desain Uji Ablasi** (`\cite{meyes2019ablation, bendada2023scalable}`) dan **3.7 Validitas Penelitian dan Keterbatasan Data**.

## Hasil Verifikasi

- Kompilasi `latexmk -xelatex` pada `proposal-penelitian-andryano-123140205/thesis.tex`: **`XELATEX_EXIT=0`**, menghasilkan [thesis.pdf](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/thesis.pdf) (**58 halaman**, `736221 bytes`).
- Pemeriksaan `thesis.log` untuk `Citation .* undefined` dan `Reference .* undefined`: **0 temuan** (sitasi `meyes2019ablation` dan `bendada2023scalable` ter-render di Daftar Pustaka).


---

Navigasi: [[00-Index-BRIEF-LOG]] | [[00-Index-PLAN]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
