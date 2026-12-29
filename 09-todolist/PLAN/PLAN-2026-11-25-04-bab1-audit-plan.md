---
title: "Rencana Perbaikan Komprehensif Bab I & Keselarasan Metrik (Masalah 1–4)"
type: plan
date: 2026-11-25
time_wib: "17:32"
status: implemented
category: naskah
topic: "Finalisasi Bab 1, Tipografi UNESCO & Auto-Sync Vault"
conversation_id: 2663438a-1316-467a-8995-db414b924042
source_artifact: "2663438a-1316-467a-8995-db414b924042/bab1_audit_plan.md"
daily_log: "[[2026-11-25]]"
prompt_history: "[[Prompt-2026-11-25]]"
related_todolist:
  - "[[01-Phase-01-Bab-1-Pendahuluan]]"
  - "[[10-Task-Migrasi-Template-UNESCO-Bentuk1]]"
  - "[[12-Task-Penguatan-Draft-Naskah-dan-Sinkronisasi-LaTeX]]"
related_folders:
  - "Catatan-Memori/Catatan-Memori-Logs/"
  - "Catatan-Memori/Catatan-Memori-Logs/06-Naskah-Draft/"
  - "EXPERIMENT/"
  - "EXPERIMENT/Code/"
  - "proposal-penelitian-andryano-123140205/"
  - "proposal-penelitian-andryano-123140205/chapters/"
  - "referensi/"
  - "referensi/jurnal/"
related_files:
  - "Catatan-Memori/Catatan-Memori-Logs/06-Naskah-Draft/02-Skenario-Dual-Evaluation-User-Study/Bab-1-Pendahuluan.md"
  - "Catatan-Memori/Catatan-Memori-Logs/06-Naskah-Draft/02-Skenario-Dual-Evaluation-User-Study/Bab-3-Metodologi.md"
  - "EXPERIMENT/Code/baseline_gaur/src/metrics.py"
  - "proposal-penelitian-andryano-123140205/chapters/chapter-1.tex"
  - "proposal-penelitian-andryano-123140205/chapters/chapter-3.tex"
  - "referensi/jurnal"
tags:
  - todolist
  - plan-artifact
  - naskah
  - status/implemented
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-11-25, 17:32 WIB
> - **Topik Sesi:** Finalisasi Bab 1, Tipografi UNESCO & Auto-Sync Vault
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `2663438a-1316-467a-8995-db414b924042/bab1_audit_plan.md`
> - **Log Harian:** Daily Log: [[2026-11-25]] | Prompt History: [[Prompt-2026-11-25]]
> - **Catatan 09-todolist Terkait:** [[01-Phase-01-Bab-1-Pendahuluan]], [[10-Task-Migrasi-Template-UNESCO-Bentuk1]], [[12-Task-Penguatan-Draft-Naskah-dan-Sinkronisasi-LaTeX]]
> - **Folder Terkait:** `Catatan-Memori/Catatan-Memori-Logs/`, `Catatan-Memori/Catatan-Memori-Logs/06-Naskah-Draft/`, `EXPERIMENT/`, `EXPERIMENT/Code/`, `proposal-penelitian-andryano-123140205/`, `proposal-penelitian-andryano-123140205/chapters/`, `referensi/`, `referensi/jurnal/`
> - **Berkas Terkait:** `Catatan-Memori/Catatan-Memori-Logs/06-Naskah-Draft/02-Skenario-Dual-Evaluation-User-Study/Bab-1-Pendahuluan.md`, `Catatan-Memori/Catatan-Memori-Logs/06-Naskah-Draft/02-Skenario-Dual-Evaluation-User-Study/Bab-3-Metodologi.md`, `EXPERIMENT/Code/baseline_gaur/src/metrics.py`, `proposal-penelitian-andryano-123140205/chapters/chapter-1.tex`, `proposal-penelitian-andryano-123140205/chapters/chapter-3.tex`, `referensi/jurnal`
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Rencana Perbaikan Komprehensif Bab I & Keselarasan Metrik (Masalah 1–4)

## Deskripsi Sasaran (Goal Description)
Menuntaskan 4 celah teknis pada [chapter-1.tex](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/chapters/chapter-1.tex) (dan menyinkronkannya ke [chapter-3.tex](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/chapters/chapter-3.tex) serta draf Obsidian), dengan fokus utama pada **Masalah 2** (klaim tanpa sitasi) dan **Masalah 3** (ambiguitas metrik *Smoothness* PCC vs jarak $\mathcal{BJC}$).

---

## Analisis Mendalam Masalah 2 & Masalah 3

### Masalah 2: Klaim `"lebih dari 60%"` Tanpa Sitasi
- **Fakta Audit:** Tidak ada satu pun dari 23 paper di `references.bib` dan `referensi/jurnal as md/` yang menyatakan angka `>60%` durasi mendengarkan musik berasal dari playlist.
- **Solusi:** Menghapus angka tak bersumber tersebut dan menggantinya dengan fakta empiris yang bertaut langsung ke paper primer di `references.bib` (`\cite{bontempelli2022flowmoods, schweiger2025impact}`).

### Masalah 3: Tabrakan Istilah *Smoothness* (PCC Naik = Baik vs Jarak Turun = Baik)
- **Fakta Audit Kode (`EXPERIMENT/Code/baseline_gaur/src/metrics.py` & `06-Log-Training-Baseline-Gaur.md`):**
  1. `calculate_smoothness_pcc` milik baseline Gaur menghitung **Korelasi Pearson ($|\rho| \in [0, 1]$)** antara *Valence* dan *Arousal* rata-rata lagu (**semakin tinggi = semakin lurus**). Nilainya `0,9950` pada rute diagonal Q3 $\to$ Q1 dan turun ke `0,6628–0,7189` pada rute lintas kuadran.
  2. Persamaan `(3.10)` di Bab III menghitung **rata-rata jarak Euclidean sambungan *outro-intro*** ($\mathcal{S}$ / $\overline{\mathcal{BJC}}$, **semakin kecil = semakin halus**), di mana Tujuan Penelitian menargetkan **penurunan $\ge 15\%$**.
- **Solusi:** Memisahkan penamaan dan penjelasan kedua metrik secara eksplisit:
  - Metrik Gaur (`0,9950` vs `0,6628–0,7189`) disebut ***Linearity Smoothness (PCC)*** (korelasi kelurusan titik statis).
  - Metrik lompatan sambungan antarlagu disebut ***Boundary Smoothness ($\mathcal{S}$)*** atau ***rata-rata jarak lompatan batas*** (jarak Euclidean *outro-intro*, makin kecil makin halus).

---

## Proposed Changes

### 1. [chapter-1.tex](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/chapters/chapter-1.tex)
- **Baris 7 (Masalah 2):** Mengganti kalimat pembuka tanpa sumber menjadi pernyataan berdasar `\cite{bontempelli2022flowmoods, schweiger2025impact}` tanpa angka 60% yang tak bersumber.
- **Baris 17 (Masalah 3):** Menegaskan bahwa `0,9950` dan `0,6628–0,7189` adalah nilai *Linearity Smoothness (PCC)* pada pencocokan titik statis yang tidak mengukur lompatan batas *outro-intro*.
- **Baris 23 (Masalah 4):** Menghapus `\break` manual.
- **Baris 31 & 41 (Masalah 3):** Menyebut metrik kelancaran transisi sebagai *Boundary Smoothness* / jarak lompatan batas agar jelas mengapa targetnya adalah penurunan $\ge 15\%$.
- **Baris 51 (Masalah 1):** Memperbaiki `90 timestamp` menjadi `60 timestamp` untuk durasi 30 detik pada frekuensi 2 Hz.
- **Baris 82 (Masalah 4):** Menyamakan `1.6.3 Bab III Metodologi Penelitian` menjadi `1.6.3 Bab III Metodologi`.

### 2. [chapter-3.tex](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/chapters/chapter-3.tex) & Vault Obsidian
- Menyamakan `90 timestamp` menjadi `60 timestamp` pada Subbab 3.2 poin 1.
- Menjelaskan pembedaan *Smoothness (PCC)* pada Tabel 3.1 dengan *Boundary Smoothness* ($\mathcal{S}$) pada Persamaan `(3.10)`.
- Menyinkronkan perubahan yang sama ke [Bab-1-Pendahuluan.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/06-Naskah-Draft/02-Skenario-Dual-Evaluation-User-Study/Bab-1-Pendahuluan.md) dan [Bab-3-Metodologi.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/06-Naskah-Draft/02-Skenario-Dual-Evaluation-User-Study/Bab-3-Metodologi.md).

---

## Verification Plan
- Kompilasi ulang `xelatex` pada `thesis.tex` hingga `FINAL_EXIT:0`.
- Verifikasi tidak ada `\break`, tidak ada klaim persentase tanpa `\cite`, dan tidak ada kontradiksi metrik/angka.


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
