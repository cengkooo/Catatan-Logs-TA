---
title: "Rencana Implementasi: Skill Agent Anti-Slop untuk Slide Typst + Touying (Sempro ITERA)"
type: plan
date: 2026-11-18
time_wib: "18:12"
status: implemented
category: slides
topic: "Setup Slide Typst & Touying"
conversation_id: f235c038-a0ad-4dee-a3d2-2bc78a3bd513
source_artifact: "f235c038-a0ad-4dee-a3d2-2bc78a3bd513/plan_anti_slop_typst_skill.md"
daily_log: "[[2026-11-18]]"
prompt_history: "[[Prompt-2026-11-18]]"
paired_artifacts:
  - "[[BRIEF-2026-11-18-02-verifikasi-typst-dan-touying]]"
  - "[[BRIEF-2026-11-18-03-evaluasi-claude-skill-typst]]"
related_todolist:
  - "[[07-Task-Setup-Slide-Typst-Touying]]"
related_folders:
  - "Slides/"
  - "Slides/components.typ/"
  - "Slides/slides_sempro.typ/"
related_files:
  - "Slides/components.typ"
  - "Slides/slides_sempro.typ"
tags:
  - todolist
  - plan-artifact
  - slides
  - status/implemented
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-11-18, 18:12 WIB
> - **Topik Sesi:** Setup Slide Typst & Touying
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `f235c038-a0ad-4dee-a3d2-2bc78a3bd513/plan_anti_slop_typst_skill.md`
> - **Log Harian:** Daily Log: [[2026-11-18]] | Prompt History: [[Prompt-2026-11-18]]
> - **Pasangan Brief-Log:** [[BRIEF-2026-11-18-02-verifikasi-typst-dan-touying]], [[BRIEF-2026-11-18-03-evaluasi-claude-skill-typst]]
> - **Catatan 09-todolist Terkait:** [[07-Task-Setup-Slide-Typst-Touying]]
> - **Folder Terkait:** `Slides/`, `Slides/components.typ/`, `Slides/slides_sempro.typ/`
> - **Berkas Terkait:** `Slides/components.typ`, `Slides/slides_sempro.typ`
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Rencana Implementasi: Skill Agent Anti-Slop untuk Slide Typst + Touying (Sempro ITERA)

Dokumen ini memaparkan analisis mengenai *skills* Claude/Agent di ekosistem open-source untuk pembuatan slide Typst tanpa estetika "AI Slop", serta rencana pemasangan dan implementasi skill kustom **Anti-Slop Typst Slide** yang dirancang khusus untuk Seminar Proposal (Sempro) Teknik Informatika ITERA.

---

## 🎯 Deskripsi Sasaran (*Goal Description*)

Slide presentasi yang dihasilkan oleh model AI standar sering kali dicap sebagai **"AI Slop"** karena memiliki pola generik yang membosankan dan tidak berbobot:
1. **Bullet Soup:** Setiap slide hanya berisi judul dan 4–5 butir *bullet point* monoton.
2. **Emoji Berlebihan & Klise:** Terlalu banyak ikon/emoji dekoratif (🚀, 💡, 🎯, 📊) alih-alih data substantif.
3. **Pola Layout Berulang:** Selalu menggunakan 3 kartu (*card grid*) simetris yang mengambang dengan latar gradasi ungu/biru neon.
4. **Bahasa Mengambang:** Frasa abstrak seperti *"Mengoptimalkan efisiensi di era modern"* tanpa menyebutkan angka, metrik, atau algoritma spesifik.

Untuk mengatasi hal tersebut, terdapat skill open-source di komunitas Claude Code dan ekosistem Typst:
* **`touying-typ/seaslides` (SeaSlides Typst Skill):** Skill resmi dari pembuat framework Touying (`touying-typ`) untuk agen AI/Claude Code yang mengonversi dokumen sumber (Markdown, PDF, draft skripsi) menjadi slide Typst + Touying berstandar tinggi dengan verifikasi tata letak otomatis.
* **`anti-slop-design-skills` / `anti-slop-design`:** Aturan desain ketat yang melarang klise visual AI dan menegakkan disiplin tipografi editorial, rasio ruang kosong (*whitespace*), serta kontras hierarki informasi.

**Tujuan Implementasi:**  
Membangun dan memasang skill lokal di repositori ini (`.agents/skills/anti-slop-typst-slides/`) yang mengadopsi prinsip **SeaSlides** dan aturan **Anti-Slop**, serta dioptimasi khusus untuk memenuhi batasan presentasi **10 Menit Sempro IF ITERA**.

---

## ⚖️ Prinsip Desain: AI Slop vs. Human Academic Excellence

```mermaid
flowchart TD
    subgraph AISlop ["❌ Karakteristik AI Slop (DILARANG)"]
        A1["Bullet Soup (Daftar poin tak berujung)"]
        A2["Emoji dekoratif murahan (🚀💡)"]
        A3["Frasa abstrak & buzzword klise"]
        A4["Tampilan seragam di semua slide"]
    end

    subgraph AntiSlop ["✅ Karakteristik Human Academic (DIAPLIKASIKAN)"]
        B1["Satu slide = Satu gagasan inti terfokus"]
        B2["Komponen Stat Card & Data Kuantitatif (1.802 audio, 2 Hz)"]
        B3["Diagram Arsitektur & Perbandingan Asimetris (Sebelum vs Sesudah)"]
        B4["Formulasi matematis berpresisi tinggi ($V_t, A_t$)"]
    end
```

---

## 🔍 User Review Required

> [!IMPORTANT]
> **Pilihan Strategi Pemasangan Skill:**
> - **Rekomendasi Utama (Custom Local Skill):** Kita buatkan skill agen khusus di `.agents/skills/anti-slop-typst-slides/SKILL.md` yang memadukan keunggulan arsitektur *SeaSlides* dengan aturan format resmi Sempro IF ITERA (10 menit, 14 slide, rujukan langsung ke `thesis.tex` dan dataset DEAM).
> - **Alternatif Eksternal:** Mengunduh modul *SeaSlides* utuh via `npx skills add https://github.com/touying-typ/seaslides`. (Catatan: SeaSlides eksternal bersifat umum dan belum tentu mengenal aturan Sempro ITERA atau path dataset lokal DEAM).

---

## 🛠️ Proposed Changes

### Komponen 1: Pembuatan Skill Agen Lokal Anti-Slop
#### [NEW] `.agents/skills/anti-slop-typst-slides/SKILL.md`
Mendefinisikan instruksi sistem, aturan desain anti-slop, dan pustaka komponen Typst:
- **Aturan Tipografi & Warna:** Palet warna institusional ITERA (Burgundy `#8B0000`, Warm Charcoal `#222222`, Muted Grey `#F4F5F7`, Soft Gold Accent `#D4AF37`).
- **Aturan Tata Letak Non-Monoton:**
  * Larangan keras membuat lebih dari 3 bullet point berurutan.
  * Wajib menggunakan komponen *Stat Card* dengan angka raksasa untuk data empiris (contoh: **1.802** klip lagu, sampling **500 ms**).
  * Komponen *Comparison Grid* (Kelemahan Baseline DMDD 1-titik vs. Kekuatan Trajectory Dinamis DEAM).
  * Komponen *Math Highlight Box* untuk persamaan jarak trajektori emosi.
- **Daftar Komponen Typst Reusable:** Modul fungsi Typst siap pakai (`#stat-card()`, `#gap-box()`, `#pipeline-step()`).

### Komponen 2: Berkas Template Komponen Typst
#### [NEW] `Slides/components.typ`
Kumpulan fungsi komponen visual Typst untuk mempermudah perakitan slide tanpa kode berulang:
- `#stat-callout(number, label, description)`
- `#versus-box(left-title, left-content, right-title, right-content)`
- `#quote-highlight(text, author)`
- `#formula-card(math-expr, caption)`

### Komponen 3: Draft Naskah Slide Sempro Lengkap (14 Slide)
#### [NEW] `Slides/slides_sempro.typ`
Naskah slide presentasi utuh berdasarkan draf Bab 1–3 naskah skripsi:
1. Cover Title & Identitas Kampus ITERA.
2. The Hook: Masalah Transisi Emosi di Streaming Musik Modern.
3. Data Kuantitatif & Fakta Kunci (Stat Cards).
4. Baseline Gaur & Donnelly (2020) & Akar Kelemahan Struktural DMDD.
5. Research Gap & Hipotesis Kontribusi Utama.
6. Tiga Rumusan Masalah & Tujuan Penelitian.
7. Model Emosi 2D Russell & Profil Dataset DEAM (Resolusi 2 Hz).
8. Diagram Alir Arsitektur Dua Tahap (*Two-Stage Pipeline*).
9. Formulasi Tahap 1: Interpolasi Waypoint & Algoritma KNN Retrieval.
10. Formulasi Tahap 2: Dynamic Trajectory Alignment & Penalti Emosi.
11. Tiga Metrik Evaluasi Objektif (*Smoothness*, *Evenness*, *Cosine Similarity*).
12. Hasil Awal Validasi Data DEAM (Visualisasi Sebaran Trajektori).
13. Rencana Kerja & Roadmap Penyelesaian TA 2.
14. Slide Penutup & Q&A.

---

## 🧪 Verification Plan

### Automated Tests
1. Uji kompilasi dokumen `slides_sempro.typ`:
   ```powershell
   & "D:\Typst\typst-x86_64-pc-windows-msvc\typst.exe" compile "Slides\slides_sempro.typ" "Slides\slides_sempro.pdf"
   ```
2. Pastikan kompilasi bebas dari peringatan sintaks (*zero warnings/errors*).

### Manual Verification
1. **Pemeriksaan Visual Anti-Slop:**
   - Memastikan tidak ada slide yang hanya berupa tumpukan *bullet points*.
   - Memeriksa keterbacaan angka pada *stat cards* dari jarak pandang proyektor.
   - Memastikan formula matematika ter-render tajam dan simetris.
2. **Pemeriksaan Alokasi Waktu (10 Menit):**
   - Menghitung rata-rata waktu per slide (~40–45 detik per slide untuk 14 slide).


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
