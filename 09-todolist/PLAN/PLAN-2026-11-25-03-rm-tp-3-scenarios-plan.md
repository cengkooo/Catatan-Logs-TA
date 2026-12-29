---
title: "Rencana Implementasi Final: Skenario A (3 Rumusan Masalah & 3 Tujuan Penelitian Selaras)"
type: plan
date: 2026-11-25
time_wib: "16:51"
status: implemented
category: naskah
topic: "Finalisasi Bab 1, Tipografi UNESCO & Auto-Sync Vault"
conversation_id: 2663438a-1316-467a-8995-db414b924042
source_artifact: "2663438a-1316-467a-8995-db414b924042/rm_tp_3_scenarios_plan.md"
daily_log: "[[2026-11-25]]"
prompt_history: "[[Prompt-2026-11-25]]"
related_todolist:
  - "[[01-Phase-01-Bab-1-Pendahuluan]]"
  - "[[10-Task-Migrasi-Template-UNESCO-Bentuk1]]"
  - "[[12-Task-Penguatan-Draft-Naskah-dan-Sinkronisasi-LaTeX]]"
related_folders:
  - "proposal-penelitian-andryano-123140205/"
  - "proposal-penelitian-andryano-123140205/chapters/"
  - "proposal-penelitian-andryano-123140205/thesis.pdf/"
  - "referensi/"
related_files:
  - "proposal-penelitian-andryano-123140205/chapters/chapter-1.tex"
  - "proposal-penelitian-andryano-123140205/thesis.pdf"
tags:
  - todolist
  - plan-artifact
  - naskah
  - status/implemented
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-11-25, 16:51 WIB
> - **Topik Sesi:** Finalisasi Bab 1, Tipografi UNESCO & Auto-Sync Vault
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `2663438a-1316-467a-8995-db414b924042/rm_tp_3_scenarios_plan.md`
> - **Log Harian:** Daily Log: [[2026-11-25]] | Prompt History: [[Prompt-2026-11-25]]
> - **Catatan 09-todolist Terkait:** [[01-Phase-01-Bab-1-Pendahuluan]], [[10-Task-Migrasi-Template-UNESCO-Bentuk1]], [[12-Task-Penguatan-Draft-Naskah-dan-Sinkronisasi-LaTeX]]
> - **Folder Terkait:** `proposal-penelitian-andryano-123140205/`, `proposal-penelitian-andryano-123140205/chapters/`, `proposal-penelitian-andryano-123140205/thesis.pdf/`, `referensi/`
> - **Berkas Terkait:** `proposal-penelitian-andryano-123140205/chapters/chapter-1.tex`, `proposal-penelitian-andryano-123140205/thesis.pdf`
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Rencana Implementasi Final: Skenario A (3 Rumusan Masalah & 3 Tujuan Penelitian Selaras)

## Deskripsi Sasaran (Goal Description)
Menerapkan **Skenario A** pada [chapter-1.tex](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/chapters/chapter-1.tex) untuk menyederhanakan Subbab 1.2 (Rumusan Masalah) dan Subbab 1.3 (Tujuan Penelitian) menjadi masing-masing **3 butir** yang berkorespondensi 1-ke-1 dengan Latar Belakang dan Bab III Metodologi, sekaligus **menghapus seluruh sitasi (`\cite{...}`)** dari Subbab 1.2, 1.3, dan 1.4 sesuai permintaan.

---

## Proposed Changes

### Bab I Pendahuluan (`proposal-penelitian-andryano-123140205/chapters/chapter-1.tex`)

#### [MODIFY] [chapter-1.tex](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/chapters/chapter-1.tex)

Mengubah Subbab 1.2, 1.3, dan 1.4 menjadi sebagai berikut (tanpa `\cite{...}`, tanpa *em-dash*, tanpa *bold*, dan berfokus pada objek):

```latex
\subbagian{1.2 Rumusan Masalah}
\phantomsection\addcontentsline{toc}{section}{1.2 Rumusan Masalah}

Berdasarkan latar belakang yang telah diuraikan, rumusan masalah dalam penelitian ini disusun sebagai berikut:
\begin{enumerate}[leftmargin=*,nosep]
  \item Bagaimana merancang dan mengimplementasikan arsitektur \textit{pipeline} pembangkitan daftar putar \textit{mood-arc} dua tahap pada korpus DEAM yang memadukan penelusuran kandidat KNN dengan penyelarasan vektor trajektori dinamis serta penalti lompatan batas (\textit{Boundary Jump Cost})?
  \item Bagaimana kinerja kelancaran transisi (\textit{Smoothness Index}), keseragaman sebaran (\textit{Evenness Index}), dan akumulasi penalti lompatan batas model usulan dibandingkan dengan model acuan \textit{static-point matching} pada pengujian rute diagonal maupun lintas kuadran?
  \item Bagaimana tingkat penerimaan perseptual pendengar (\textit{perceived smoothness}, \textit{acoustic continuity}, dan \textit{emotional naturalness}) terhadap transisi antarlagu yang dihasilkan model usulan, serta seberapa kuat korelasinya dengan metrik komputasional objektif?
\end{enumerate}

\subbagian{1.3 Tujuan Penelitian}
\phantomsection\addcontentsline{toc}{section}{1.3 Tujuan Penelitian}

Tujuan yang dicapai melalui penelitian ini meliputi:
\begin{enumerate}[leftmargin=*,nosep]
  \item Merancang dan mengimplementasikan arsitektur \textit{pipeline} komputasional dua tahap berbasis \textit{KNN candidate retrieval}, ekstraksi vektor trajektori internal lagu, dan penalti \textit{Boundary Jump Cost} pada korpus audio DEAM, dengan indikator keberhasilan berupa modul kode Python berbasis PyTorch yang mengeksekusi penelusuran daftar putar secara deterministik dan dapat direproduksi.
  \item Mengevaluasi performa kelancaran transisi, keseragaman sebaran, dan reduksi lompatan batas model usulan terhadap model acuan \textit{static-point matching} melalui pengujian komparatif 540 \textit{batch run} pada rute diagonal dan lintas kuadran, dengan indikator keberhasilan berupa penurunan nilai \textit{Smoothness Index} minimal 15\% tanpa menurunkan \textit{Evenness Index} secara nyata berdasarkan uji statistik non-parametrik \textit{Wilcoxon Signed-Rank Test} ($p < 0{,}05$).
  \item Mengukur dan memvalidasi tingkat penerimaan perseptual pendengar melalui pengujian dengar buta (\textit{Blind A/B Listening Test}) skala laboratorium terhadap minimal 30 responden manusia menggunakan stimulus sambungan transisi 30 detik dan kuesioner skala Likert 5 poin, serta menganalisis korelasinya terhadap metrik objektif melalui korelasi peringkat Spearman, dengan indikator keberhasilan berupa skor preferensi model usulan yang lebih tinggi ($p < 0{,}05$) dan reliabilitas instrumen \textit{Cronbach's Alpha} minimal $0{,}70$.
\end{enumerate}

\subbagian{1.4 Batasan Penelitian}
\phantomsection\addcontentsline{toc}{section}{1.4 Batasan Penelitian}

Ruang lingkup dan batasan operasional penelitian ini ditetapkan sebagai berikut:
\begin{enumerate}[leftmargin=*,nosep]
  \item Dataset terbatas pada korpus audio terbuka DEAM yang mencakup 1.802 klip musik berdurasi 45 detik dengan anotasi emosi kontinu berfrekuensi 2~Hz.
  \item Sesuai protokol resmi anotasi DEAM, 15 detik pertama dari setiap klip audio diabaikan sebagai fase adaptasi anotator, sehingga analisis dinamika internal bertumpu pada 30 detik segmen stabil (90 \textit{timestamp} per lagu).
  \item Ruang koordinat afektif dibatasi pada model sirkumpleks dua dimensi ortogonal Russell yang mencakup dimensi \textit{Valence} dan \textit{Arousal} dalam rentang ternormalisasi $[-1{,}0, +1{,}0]$.
  \item Pengujian persepsi manusia dirancang sebagai validasi subjektif komparatif skala laboratorium dengan melibatkan minimal 30 responden mahasiswa atau dewasa muda pendengar aktif musik digital (minimal 1 jam per hari) yang memiliki fungsi pendengaran normal. Stimulus difokuskan pada klip sambungan transisi terisolasi berdurasi 30 detik (15 detik \textit{outro} lagu pertama disambung 15 detik \textit{intro} lagu kedua) untuk mencegah kelelahan pendengar dan bias preferensi genre.
  \item Pelaksanaan pengujian pengguna mematuhi etika penelitian, prosedur persetujuan sadar (\textit{informed consent}), serta perlindungan data pribadi responden sesuai Undang-Undang Nomor 27 Tahun 2022 tentang Perlindungan Data Pribadi.
  \item Algoritma penelusuran kandidat tahap pertama dibatasi pada KNN deterministik guna menjaga kesetaraan pembandingan terhadap model acuan \textit{static-point matching}.
\end{enumerate}
```

---

## Verification Plan

### Automated Tests
1. Pastikan tidak ada `\cite` di dalam Subbab 1.2, 1.3, dan 1.4 serta tidak ada *em-dash* maupun `\textbf`:
```powershell
cd "D:\Kuliah\Semester 7\Tugas Akhir\Proposal Tugas Akhir\proposal-penelitian-andryano-123140205"
Select-String -Path "chapters\chapter-1.tex" -Pattern "(---|—|\\textbf)"
```
2. Kompilasi ulang dengan `xelatex`:
```powershell
xelatex -interaction=nonstopmode thesis.tex
xelatex -interaction=nonstopmode thesis.tex
```

### Manual Verification
Periksa halaman Bab I di [thesis.pdf](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/thesis.pdf) untuk memastikan butir RM 1–3 dan TP 1–3 tampil rapi dan berkorespondensi 1-ke-1.


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
