---
title: "Audit Jarak Tipografi & Rencana Penyelarasan (Template Word Resmi vs LaTeX)"
type: plan
date: 2026-11-25
time_wib: "14:23"
status: implemented
category: naskah
topic: "Finalisasi Bab 1, Tipografi UNESCO & Auto-Sync Vault"
conversation_id: 2663438a-1316-467a-8995-db414b924042
source_artifact: "2663438a-1316-467a-8995-db414b924042/spacing_alignment_plan.md"
daily_log: "[[2026-11-25]]"
prompt_history: "[[Prompt-2026-11-25]]"
related_todolist:
  - "[[01-Phase-01-Bab-1-Pendahuluan]]"
  - "[[10-Task-Migrasi-Template-UNESCO-Bentuk1]]"
  - "[[12-Task-Penguatan-Draft-Naskah-dan-Sinkronisasi-LaTeX]]"
related_folders:
  - "proposal-penelitian-andryano-123140205/"
  - "proposal-penelitian-andryano-123140205/config/"
  - "proposal-penelitian-andryano-123140205/thesis.pdf/"
related_files:
  - "proposal-penelitian-andryano-123140205/config/config.sty"
  - "proposal-penelitian-andryano-123140205/thesis.pdf"
tags:
  - todolist
  - plan-artifact
  - naskah
  - status/implemented
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-11-25, 14:23 WIB
> - **Topik Sesi:** Finalisasi Bab 1, Tipografi UNESCO & Auto-Sync Vault
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `2663438a-1316-467a-8995-db414b924042/spacing_alignment_plan.md`
> - **Log Harian:** Daily Log: [[2026-11-25]] | Prompt History: [[Prompt-2026-11-25]]
> - **Catatan 09-todolist Terkait:** [[01-Phase-01-Bab-1-Pendahuluan]], [[10-Task-Migrasi-Template-UNESCO-Bentuk1]], [[12-Task-Penguatan-Draft-Naskah-dan-Sinkronisasi-LaTeX]]
> - **Folder Terkait:** `proposal-penelitian-andryano-123140205/`, `proposal-penelitian-andryano-123140205/config/`, `proposal-penelitian-andryano-123140205/thesis.pdf/`
> - **Berkas Terkait:** `proposal-penelitian-andryano-123140205/config/config.sty`, `proposal-penelitian-andryano-123140205/thesis.pdf`
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Audit Jarak Tipografi & Rencana Penyelarasan (Template Word Resmi vs LaTeX)

## Deskripsi Sasaran (Goal Description)
Dokumen ini membandingkan secara presisi ukuran jarak antar elemen (kertas, margin, antar baris, antar paragraf, antar sub-bab, antar kata, dan antar kalimat) antara templat resmi Prodi Teknik Informatika ITERA ([Templat_Laporan_TA_Bentuk1_Penelitian_Konvensional.docx](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/dokumen-template-if/Templat_Laporan_TA_Bentuk1_Penelitian_Konvensional.docx)) dengan implementasi LaTeX saat ini ([config.sty](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/config/config.sty)), serta menyediakan rencana penyelarasan jika diperlukan.

---

## Matriks Perbandingan Jarak (cm / mm / pt)

| Elemen Tata Letak | Template Word Resmi (`.docx`) | Konfigurasi LaTeX Saat Ini (`config.sty`) | Selisih |
| :--- | :--- | :--- | :--- |
| **Ukuran Kertas** | 15,50 cm $\times$ 23,00 cm | 15,50 cm $\times$ 23,00 cm | **0,00 mm** (Identik) |
| **Margin (Atas / Bawah / Luar / Dalam)** | 2,00 / 2,00 / 2,00 / 2,50 cm | 2,00 / 2,00 / 2,00 / 2,50 cm | **0,00 mm** (Identik) |
| **Indentasi Paragraf Baru** | 1,00 cm (567 twips / 10,0 mm) | 1,00 cm (10,0 mm) | **0,00 mm** (Identik) |
| **Jarak Antar Paragraf (*Parskip*)** | 0 pt (0,00 mm) | 0 pt (0,00 mm) | **0,00 mm** (Identik) |
| **Jarak Antar Baris (*1,5 Spasi*)** | ~18,98 pt (**6,70 mm** per baris) | 16,50 pt (**5,82 mm** per baris via `\onehalfspacing`) | **LaTeX lebih rapat ~0,88 mm/baris** |
| **Jarak Sebelum Sub-bab (`1.1`, `2.1`)** | 6 pt (**2,12 mm**) pada dokumen; 10 pt (**3,53 mm**) pada style `Heading2` | 2 pt (**0,71 mm**) pada `\subbagian` | **LaTeX lebih rapat 1,41–2,82 mm** |
| **Jarak Sesudah Sub-bab (`1.1`, `2.1`)** | 0 pt (**0,00 mm**) pada dokumen; 3 pt (**1,06 mm**) pada style `Heading2` | 0 pt (**0,00 mm**) | **0,00–1,06 mm** |
| **Jarak Sub-sub-bab (`2.1.1`, `3.3.1`)** | 0 pt (**0,00 mm**) sebelum & sesudah (`Heading3`) | ~14,5 pt (**5,1 mm**) sebelum, ~6,7 pt (**2,36 mm**) sesudah (`\subsubsection*` bawaan) | **LaTeX lebih renggang ~5,1 mm (sebelum) & ~2,36 mm (sesudah)** |
| **Jarak Antar Kata** | ~2,75 pt (**0,97 mm**) normal | ~2,75 pt (**0,97 mm**), namun meregang lebih lebar saat baris panjang karena `\sloppy` + `\hyphenpenalty=10000` | Bervariasi (0–2 mm saat baris meregang) |
| **Jarak Antar Kalimat** | Sama dengan antar kata (**0,97 mm**) | Lebih lebar $\approx 1{,}33\times$ (**~1,29 mm**) karena `\frenchspacing` belum aktif | **LaTeX lebih lebar ~0,32 mm** setelah titik |

---

## User Review Required

> [!IMPORTANT]
> Secara regulasi Bab 8 Pedoman TA ITERA, dokumen LaTeX saat ini **sudah sah dan memenuhi syarat** (UNESCO 15,5 $\times$ 23 cm, margin 2/2/2/2,5 cm, Times New Roman 11 pt, `\onehalfspacing`, indentasi 1 cm).
> 
> Namun, jika ingin menyamakan jarak visual **sub-sub-bab (`2.1.1`)**, **sub-bab (`1.1`)**, dan **spasi antar kalimat** agar mendekati templat Word resmi hingga satuan milimeter, perubahan berikut dapat diterapkan pada `config/config.sty`.

---

## Proposed Changes

### Konfigurasi Tipografi LaTeX (`proposal-penelitian-andryano-123140205/config/config.sty`)

#### [MODIFY] [config.sty](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/config/config.sty)
1. **Menyamakan spasi antar kalimat dengan Word:** Menambahkan `\frenchspacing` agar jarak setelah tanda titik antar kalimat sama persis dengan jarak antar kata (~0,97 mm), tidak lebih lebar 0,32 mm.
2. **Menyamakan jarak sebelum Sub-bab (`\subbagian`):** Mengubah `\vspace{2pt}` menjadi `\vspace{6pt}` (2,12 mm) agar sesuai dengan `before="120"` twips pada `1.1 Latar Belakang` di templat Word.
3. **Menyamakan jarak Sub-sub-bab (`\subsubbagian` / `\subsubsection*`):** Mendefinisikan makro `\subsubbagian` dengan jarak sebelum `4pt` (1,41 mm) dan sesudah `0pt` (0 mm) agar tidak terlalu renggang (mengurangi lonjakan 5,1 mm bawaan `\subsubsection*`).
4. *(Opsional)* **Menyamakan tinggi baris 1,5 Word:** Mengganti `\onehalfspacing` dengan `\setstretch{1.35}` jika ingin tinggi baris mendekati 6,7 mm seperti Microsoft Word (atau tetap mempertahankan `\onehalfspacing` sebagai standar baku LaTeX).

---

## Verification Plan

### Automated Tests
Jika perubahan disetujui, kompilasi ulang dengan perintah berikut dan verifikasi hasil PDF 0 error:
```powershell
cd "D:\Kuliah\Semester 7\Tugas Akhir\Proposal Tugas Akhir\proposal-penelitian-andryano-123140205"
xelatex -interaction=nonstopmode thesis.tex
xelatex -interaction=nonstopmode thesis.tex
```

### Manual Verification
Bandingkan halaman isi [thesis.pdf](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/thesis.pdf) sebelum dan sesudah penyesuaian, khususnya pada area sub-bab `2.1.1` (Bab II) dan `3.3.1` (Bab III).


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
