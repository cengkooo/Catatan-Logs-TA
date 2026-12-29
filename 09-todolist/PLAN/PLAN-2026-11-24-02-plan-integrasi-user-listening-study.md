---
title: "Rencana Integrasi User Listening Study (Pengujian Kuesioner Persepsi Pengguna)"
type: plan
date: 2026-11-24
time_wib: "14:18"
status: implemented
category: manajemen-riset
topic: "Operasional Harian, User Study, Reorganisasi & Sitasi Russell"
conversation_id: c3f294d5-8a8d-4934-9438-5aa23e792970
source_artifact: "c3f294d5-8a8d-4934-9438-5aa23e792970/plan_integrasi_user_listening_study.md"
daily_log: "[[2026-11-24]]"
prompt_history: "[[Prompt-2026-11-24]]"
paired_artifacts:
  - "[[BRIEF-2026-11-24-01-plan-penjelasan-git-status-clean]]"
  - "[[BRIEF-2026-11-24-02-plan-penjelasan-mekanisme-auto-backup]]"
  - "[[BRIEF-2026-11-24-03-reorganisasi-eksperimen-todolist-panduan-bimbingan]]"
  - "[[BRIEF-2026-11-24-04-plan-evaluasi-kebutuhan-skill-dan-memori]]"
related_todolist:
  - "[[11-Task-Bedah-Paper-Referensi-Riset]]"
  - "[[13-Task-Rencana-Penguatan-Fundamental-Draft-Kedua-Skenario]]"
related_folders:
  - "Catatan-Memori/"
  - "Catatan-Memori/Catatan-Memori-Logs/"
  - "Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/"
  - "Eksperimen/"
  - "Slides/"
  - "Slides/01-Sempro/"
  - "proposal-penelitian-andryano-123140205/"
related_files:
  - "Catatan-Memori/.../06-Naskah-Draft/Bab-1-Pendahuluan.md"
  - "Catatan-Memori/.../06-Naskah-Draft/Bab-3-Metodologi.md"
  - "Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/Protokol-Kuesioner-User-Study.md"
  - "Slides/01-Sempro/sempro_slides.typ"
  - "Slides/02-Master-Blueprint-Slide-Sempro.md"
tags:
  - todolist
  - plan-artifact
  - manajemen-riset
  - status/implemented
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-11-24, 14:18 WIB
> - **Topik Sesi:** Operasional Harian, User Study, Reorganisasi & Sitasi Russell
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `c3f294d5-8a8d-4934-9438-5aa23e792970/plan_integrasi_user_listening_study.md`
> - **Log Harian:** Daily Log: [[2026-11-24]] | Prompt History: [[Prompt-2026-11-24]]
> - **Pasangan Brief-Log:** [[BRIEF-2026-11-24-01-plan-penjelasan-git-status-clean]], [[BRIEF-2026-11-24-02-plan-penjelasan-mekanisme-auto-backup]], [[BRIEF-2026-11-24-03-reorganisasi-eksperimen-todolist-panduan-bimbingan]], [[BRIEF-2026-11-24-04-plan-evaluasi-kebutuhan-skill-dan-memori]]
> - **Catatan 09-todolist Terkait:** [[11-Task-Bedah-Paper-Referensi-Riset]], [[13-Task-Rencana-Penguatan-Fundamental-Draft-Kedua-Skenario]]
> - **Folder Terkait:** `Catatan-Memori/`, `Catatan-Memori/Catatan-Memori-Logs/`, `Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/`, `Eksperimen/`, `Slides/`, `Slides/01-Sempro/`, `proposal-penelitian-andryano-123140205/`
> - **Berkas Terkait:** `Catatan-Memori/.../06-Naskah-Draft/Bab-1-Pendahuluan.md`, `Catatan-Memori/.../06-Naskah-Draft/Bab-3-Metodologi.md`, `Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/Protokol-Kuesioner-User-Study.md`, `Slides/01-Sempro/sempro_slides.typ`, `Slides/02-Master-Blueprint-Slide-Sempro.md`
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# 🎧 Rencana Integrasi User Listening Study (Pengujian Kuesioner Persepsi Pengguna)

## 📌 Deskripsi Tujuan (Goal Description)

Berdasarkan arahan Dosen Pembimbing (Pak Hafiz Budi Firmansyah), penelitian ini akan mengintegrasikan pengujian subjektif berbasis pengguna (**User Listening Study / Kuesioner Uji Dengar**) sebagai pelengkap wajib dari metrik evaluasi komputasional objektif (*Smoothness*, *Evenness*, dan *Boundary Jump Cost*).

Penambahan ini mengubah paradigma evaluasi penelitian dari **Single Objective Computational Evaluation** menjadi **Dual Evaluation Framework (Objective Metrics + Perceptual Human Validation)**:

```mermaid
flowchart LR
    subgraph S["Pembangkitan Playlist"]
        M1["Baseline Gaur (2020)<br/>(Static-Point Matching)"]
        M2["Model Usulan<br/>(Dynamic Trajectory Alignment)"]
    end

    subgraph Eval1["1. Evaluasi Objektif (Algoritmik)"]
        O1["Smoothness Index (S)"]
        O2["Evenness Index (E)"]
        O3["Boundary Jump Cost (B)"]
    end

    subgraph Eval2["2. Evaluasi Subjektif (Human Perception)"]
        H1["Perceived Transition Smoothness"]
        H2["Mood Arc Alignment (Kesesuaian Mood)"]
        H3["Overall Coherence & Enjoyment"]
    end

    S --> Eval1
    S --> Eval2
    Eval1 -. Analisis Korelasi Spearman .-> Eval2
```

Perubahan ini secara langsung memperkuat posisi ilmiah proposal: Anda tidak hanya membuktikan penurunan angka secara matematis di GPU, tetapi juga membuktikan bahwa penurunan angka tersebut **benar-benar dirasakan dan disukai oleh telinga manusia**.

---

## ⚠️ Konfirmasi & Tinjauan Pengguna (User Review Required)

> [!IMPORTANT]
> **Revisi Batasan Penelitian (Pemisahan Tugas TA 1 vs TA 2):**
> Pada Seminar Proposal (TA 1), yang diwajibkan adalah **perancangan desain metodologi kuesioner yang matang di Bab 3** (instrumen pertanyaan, skala ukur, skenario blind test, dan teknik analisis statistik). Eksekusi penyebaran kuesioner ke $\ge 30$ responden dan analisis datanya akan dilaksanakan pada **TA 2 (tahap eksperimen penuh)** sebelum Sidang Akhir.

Mohon tinjau parameter metodologis pengujian pengguna berikut:

1. **Metode Pengujian (Blind A/B Listening Test):**
   - Responden mendengarkan 2 versi playlist untuk rute mood yang sama tanpa diberi tahu identitas algoritma (Playlist X vs Playlist Y diacak).
   - Satu versi dihasilkan oleh **Baseline Gaur (2020)** dan satu versi dihasilkan oleh **Model Usulan**.
2. **Karakteristik Sampel Responden:**
   - Target minimal $N = 30$ responden (memenuhi batas minimum uji statistik parametrik *Central Limit Theorem*).
   - Kriteria inklusi: Pendengar aktif musik digital ($\ge 3$ jam per minggu melalui Spotify/Apple Music/YouTube Music).
3. **Tiga Dimensi Pertanyaan Kuesioner (Skala Likert 1–5):**
   - **Q1 - Perceived Transition Smoothness:** *"Seberapa mulus pergantian dari satu lagu ke lagu berikutnya?"* (1 = sangat kasar/mengagetkan, 5 = sangat mulus/mengalir alami).
   - **Q2 - Mood Arc Congruence:** *"Seberapa tepat playlist ini mengarahkan suasana hati Anda dari kondisi awal ke tujuan yang dijanjikan?"* (1 = sangat tidak sesuai, 5 = sangat sesuai).
   - **Q3 - Overall Enjoyment:** *"Seberapa nyaman urutan lagu dalam playlist ini untuk didengarkan secara berkelanjutan?"* (1 = sangat tidak nyaman, 5 = sangat memuaskan).
4. **Metode Analisis Statistik:**
   - Uji beda signifikan: **Wilcoxon Signed-Rank Test** (atau Paired t-test) dengan tingkat signifikansi $\alpha = 0.05$.
   - **Korelasi Spearman Rank:** Menguji apakah penurunan *Smoothness Index* ($\mathcal{S}$) berbanding lurus dengan peningkatan skor persepsi manusia.

---

## ❓ Pertanyaan Terbuka (Open Questions)

> [!QUESTION]
> 1. Apakah Anda setuju format uji dengar menggunakan **segmen klip transisi (30–45 detik per sambungan antarlagu)** alih-alih lagu utuh?  
>    *(Rekomendasi: Klip transisi jauh lebih efektif karena responden fokus pada momen pergantian lagu dan tidak cepat lelah/fatigue dibanding harus mendengar playlist 15 menit).*
> 2. Apakah Anda ingin instrumen kuesioner lengkap (draft Google Form / web testing layout) dibuatkan dokumen tersendiri di `Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/Protokol-Kuesioner-User-Study.md`?

---

## 📋 Rincian Rencana Perubahan (Proposed Changes)

### Komponen 1: Pemutakhiran Draf Bab 1 (`Catatan-Memori/.../06-Naskah-Draft/Bab-1-Pendahuluan.md`)

#### [MODIFY] `Bab-1-Pendahuluan.md`
- **Subbab 1.2 Rumusan Masalah:** Tambahkan Rumusan Masalah ke-4:
  > *"4. Bagaimana korelasi antara metrik komputasional objektif dengan tingkat penerimaan perseptual pendengar (perceived transition smoothness dan mood alignment) yang diukur melalui pengujian kuesioner pengguna (user listening study)?"*
- **Subbab 1.3 Tujuan Penelitian:** Tambahkan Tujuan Penelitian ke-4:
  > *"4. Mengukur dan memvalidasi penerimaan perseptual pengguna melalui user listening study berskala laboratorium ($N \ge 30$) dengan skala Likert 5 poin (indikator keberhasilan: skor Mean Opinion Score (MOS) kelancaran transisi model usulan lebih tinggi secara signifikan dibanding baseline dengan nilai $p < 0.05$ pada uji Wilcoxon Signed-Rank)."*
- **Subbab 1.4 Batasan Penelitian (Revisi Poin 4):**
  - Mengubah narasi dari *"tidak mencakup uji persepsi manusia"* menjadi:
  > *"4. Pengujian persepsi manusia (user listening study) dirancang sebagai validasi subjektif komparatif (blind A/B testing) pada skala laboratorium terbatas yang melibatkan minimal 30 responden pendengar aktif musik digital, dievaluasi menggunakan instrumen kuesioner skala Likert 5 poin dan diuji signifikansinya secara statistik."*
- **Subbab 1.5 Manfaat Penelitian:**
  - Tambahkan manfaat praktis: membuktikan secara psikomusikologis bahwa optimasi matematis berdampak langsung pada pengalaman nyata pengguna.

---

### Komponen 2: Penambahan Metodologi Evaluasi Subjektif Bab 3 (`Catatan-Memori/.../06-Naskah-Draft/Bab-3-Metodologi.md`)

#### [MODIFY] `Bab-3-Metodologi.md`
- Menambahkan **Subbab 3.6 Metode Pengujian Subjektif (User Listening Study)** yang memuat:
  - 3.6.1 Desain Eksperimen Blind A/B Listening Test.
  - 3.6.2 Pemilihan Stimulus Audio (Pasangan Transisi Lintas Kuadran: Calm $\rightarrow$ Happy, Sad $\rightarrow$ Energetic).
  - 3.6.3 Profil Partisipan & Kriteria Sampling ($N \ge 30$).
  - 3.6.4 Instrumen Kuesioner (Tiga Dimensi Ukur).
  - 3.6.5 Prosedur Pengujian Hipotesis Statistik (Wilcoxon Signed-Rank Test & Korelasi Spearman).

---

### Komponen 3: Pembuatan Dokumen Protokol Eksperimen Kuesioner

#### [NEW] `Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/Protokol-Kuesioner-User-Study.md`
- Lembar panduan operasional kuesioner siap pakai untuk TA 2:
  - Teks penjelasan untuk responden (*briefing text*).
  - Daftar butir pertanyaan Google Form.
  - Skrip pengolahan data kuesioner menggunakan Python (`scipy.stats` untuk Wilcoxon & Spearman).

---

### Komponen 4: Sinkronisasi Naskah Proposal LaTeX UNESCO (`proposal-penelitian-andryano-123140205`)

#### [MODIFY] `chapters/chapter-1.tex` & `chapters/chapter-3.tex`
- Menyelaraskan 4 butir Rumusan Masalah, 4 butir Tujuan Penelitian, revisi Batasan Penelitian butir 4, dan subbab metodologi pengujian subjektif pada naskah LaTeX.

---

### Komponen 5: Sinkronisasi Slide Presentasi Sempro (`Slides/01-Sempro/sempro_slides.typ`)

#### [MODIFY] `sempro_slides.typ` & `10-Slides/02-Master-Blueprint-Slide-Sempro.md`
- Memperbarui Slide 10 menjadi **"Dual Evaluation Framework: Metrik Objektif & User Listening Study"**:
  - Menampilkan skema komparasi A/B blind test dan hipotesis $p < 0.05$.
  - Menunjukkan kepada dewan penguji bahwa riset ini komprehensif (algoritma kuat + validasi manusia nyata).

---

## 🔍 Rencana Verifikasi (Verification Plan)

### Pengujian Otomatis (Automated Checks)
1. **Audit Konsistensi Naskah (Script Python):**
   - Menjalankan skrip pemeriksa konsistensi untuk memverifikasi keselarasan 4 butir RM $\leftrightarrow$ 4 butir TP $\leftrightarrow$ 5 butir BP pada seluruh berkas Markdown dan LaTeX.
2. **Kompilasi LaTeX & Typst:**
   - Memastikan `thesis.tex` dan `sempro_slides.typ` terkompilasi 100% tanpa error (`Exit Code 0`).

### Verifikasi Manual (Manual Checklist)
1. Tinjau apakah narasi pemisahan antara perancangan protokol (TA 1) dan eksekusi survei (TA 2) sudah tegas agar tidak menjadi beban berlebih sebelum Sempro.
2. Pastikan instrumen kuesioner mudah dipahami oleh responden awam tanpa istilah teknis yang membingungkan.


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
