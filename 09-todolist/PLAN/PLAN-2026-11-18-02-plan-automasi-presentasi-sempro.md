---
title: "Rencana Implementasi: Automasi Pembuatan Slide Presentasi Sempro (IF ITERA)"
type: plan
date: 2026-11-18
time_wib: "17:29"
status: implemented
category: slides
topic: "Setup Slide Typst & Touying"
conversation_id: f235c038-a0ad-4dee-a3d2-2bc78a3bd513
source_artifact: "f235c038-a0ad-4dee-a3d2-2bc78a3bd513/plan_automasi_presentasi_sempro.md"
daily_log: "[[2026-11-18]]"
prompt_history: "[[Prompt-2026-11-18]]"
paired_artifacts:
  - "[[BRIEF-2026-11-18-02-verifikasi-typst-dan-touying]]"
  - "[[BRIEF-2026-11-18-03-evaluasi-claude-skill-typst]]"
related_todolist:
  - "[[07-Task-Setup-Slide-Typst-Touying]]"
related_folders:
  - "EXPERIMENT/"
  - "Eksperimen/"
  - "proposal-penelitian-andryano-123140205/"
  - "referensi/"
tags:
  - todolist
  - plan-artifact
  - slides
  - status/implemented
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-11-18, 17:29 WIB
> - **Topik Sesi:** Setup Slide Typst & Touying
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `f235c038-a0ad-4dee-a3d2-2bc78a3bd513/plan_automasi_presentasi_sempro.md`
> - **Log Harian:** Daily Log: [[2026-11-18]] | Prompt History: [[Prompt-2026-11-18]]
> - **Pasangan Brief-Log:** [[BRIEF-2026-11-18-02-verifikasi-typst-dan-touying]], [[BRIEF-2026-11-18-03-evaluasi-claude-skill-typst]]
> - **Catatan 09-todolist Terkait:** [[07-Task-Setup-Slide-Typst-Touying]]
> - **Folder Terkait:** `EXPERIMENT/`, `Eksperimen/`, `proposal-penelitian-andryano-123140205/`, `referensi/`
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Rencana Implementasi: Automasi Pembuatan Slide Presentasi Sempro (IF ITERA)

Dokumen ini menyajikan analisis komparatif mendalam mengenai opsi teknologi untuk mengotomasi pembuatan slide presentasi Seminar Proposal (Sempro) Tugas Akhir, membandingkan **Typst (Touying)** dengan alternatif terkemuka (**Marp**, **Quarto**, **Slidev**, **LaTeX Beamer**, dan **python-pptx**), serta menyusun rancangan alur kerja (*pipeline*) otomasi yang terintegrasi dengan basis catatan riset dan eksperimen.

---

## 🎯 Deskripsi Sasaran (*Goal Description*)

Mahasiswa memerlukan sistem otomasi pembuatan slide presentasi Sempro dengan kriteria:
1. **Batas Waktu Ketat Sempro ITERA:** Tepat 10 menit presentasi (12–15 slide terstruktur padat, mencakup fenomena, *research gap*, formulasi matematis interpolasi *waypoint* & KNN, metrik evaluasi, serta hasil validasi awal DEAM).
2. **Keterhubungan dengan Kode & Naskah:** Memanfaatkan draf yang sudah ada di repositori (`proposal-penelitian-andryano-123140205`, `Catatan-Memori`, dan script eksperimen `EXPERIMENT`).
3. **Format Luaran (*Output*):** Mendukung format PDF resolusi tinggi (standar proyektor/sidang akademik) dan/atau format PPTX native yang dapat diserahkan ke dosen penguji jika diminta.
4. **Kecepatan Iterasi (*Fast Feedback Loop*):** Modifikasi poin materi langsung dari berkas teks/markdown tanpa perlu *drag-and-drop manual* di PowerPoint.

---

## 📊 Matriks Komparasi Teknologi Automasi Presentasi

| Kriteria / Fitur | **Typst (Touying)** | **Marp (CLI/VS Code)** | **Quarto (qmd)** | **Slidev** | **LaTeX Beamer** | **python-pptx** |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Sintaks Dasar** | Typst markup | Standard Markdown | Markdown + Pandoc | Markdown + Vue 3 | LaTeX syntax | Python Code |
| **Kecepatan Kompilasi** | ⚡ Instan (< 0.2 detik) | ⚡ Sangat Cepat (< 1 dtk) | 🟡 Sedang (2–5 dtk) | 🟡 Sedang (Vite HMR) | 🔴 Sangat Lambat (5–15 dtk) | ⚡ Instan (< 1 detik) |
| **Output Utama** | PDF Vektor | PDF, PPTX, HTML | PPTX, HTML, PDF | HTML SPA, PDF | PDF Vektor | PPTX Asli (.pptx) |
| **Editability PPTX** | ❌ Tidak (hanya PDF) | 🟡 Gambar per slide | 🟢 Native Editable PPTX | 🟡 Gambar per slide | ❌ Tidak | 🟢 100% Native Editable |
| **Tipografi & Matematika** | 🟢 Sangat Elegan, Modern | 🟡 KaTeX/MathJax | 🟢 LaTeX Math (Pandoc) | 🟡 KaTeX | 🟢 Standar Emas LaTeX | ❌ Manual/Kompleks |
| **Eksekusi Kode/Plot** | ❌ Belum native | ❌ Tidak | 🟢 Native Python Chunks | 🟡 Perlu plugin/API | ❌ Tidak | 🟢 Python Scriptable |
| **Learning Curve** | 🟢 Rendah - Menengah | 🟢 Sangat Rendah | 🟡 Menengah | 🟡 Menengah | 🔴 Tinggi | 🔴 Menengah - Tinggi |
| **Kesesuaian Sempro IF** | ⭐⭐⭐⭐⭐ (Terbaik PDF) | ⭐⭐⭐⭐ (Tercepat) | ⭐⭐⭐⭐⭐ (Terbaik PPTX/Riset) | ⭐⭐⭐ (Overkill) | ⭐⭐⭐ (Kuno/Kaku) | ⭐⭐⭐ (Terlalu low-level) |

---

## 🔍 Analisis Mendalam: Kelebihan & Kekurangan Tiap Teknologi

### 1. Typst (dengan ekosistem paket `touying` atau `polylux`)
Typst adalah bahasa *typesetting* modern berbasis Rust yang dirancang sebagai penerus modern LaTeX. Untuk presentasi, paket **Touying** menyediakan tema-tema modern (seperti Metropolis, Aqua, Stanford) dengan arsitektur slide deklaratif.

* **Kelebihan:**
  - **Kompilasi Super Cepat (Sub-detik):** Feedback instan saat mengetik; mendukung *live watch preview* tanpa jeda *loading*.
  - **Tipografi & Rumus Matematika Tingkat Tinggi:** Hasil rendering teks, perataan formula ($V_t, A_t$, jarak Euclidean, cosine similarity), dan layout kolom terlihat sangat elegan sekelas jurnal internasional.
  - **Sintaks Sangat Bersih:** Jauh lebih ringkas dari LaTeX Beamer tanpa `\begin{frame}` atau `\end{itemize}` yang berantakan.
  - **Tata Letak Grid & Komponen:** Sangat mudah membuat layout 2 kolom (kiri: teks masalah, kanan: diagram arsitektur) dengan `#grid(columns: (1fr, 1fr))`.
* **Kekurangan:**
  - **Tidak Menghasilkan File PPTX Asli:** Luaran murni berupa PDF vektor resolusi tinggi. Jika penguji meminta berkas mentah `.pptx` untuk disunting/diberi komentar via PowerPoint, Typst tidak menyediakannya secara langsung (harus dikonversi via PDF/Pandoc).
  - **Ekosistem Baru:** Walaupun bertumbuh sangat pesat, jumlah template bawaan belum sebanyak ekosistem beamer yang berusia puluhan tahun.

---

### 2. Marp (Markdown Presentation Ecosystem — Marp CLI)
Marp mengubah berkas Markdown murni menjadi slide presentasi menggunakan engine HTML/CSS/Chromium.

* **Kelebihan:**
  - **Sintaks 100% CommonMark:** Cukup pisahkan slide dengan garis `---`. Siapapun yang terbiasa menulis di Obsidian/VS Code dapat membuat slide dalam 5 menit.
  - **Dukungan CLI Instan:** Tersedia via Node.js / `npx @marp-team/marp-cli slide.md -o sempro.pptx` atau `-o sempro.pdf` (Node.js sudah terpasang di sistem pengguna).
  - **Ekspor Multi-Format:** Mampu mengekspor ke PDF, HTML, dan PowerPoint (`.pptx`).
  - **Kustomisasi CSS:** Mudah mengatur warna identitas kampus (misal warna tema ITERA: emas/marun/biru tua) menggunakan variabel CSS.
* **Kekurangan:**
  - **Ekspor PPTX Berbasis Gambar:** Secara default, Marp mengekspor slide PPTX dengan merender tampilan HTML menjadi gambar beresolusi tinggi di setiap halaman slide (kecuali mengaktifkan opsi eksperimental editable, namun format teksnya sering bergeser).
  - **Layout Kompleks Membutuhkan Inline CSS:** Mengatur posisi side-by-side tertentu terkadang memerlukan tag `<div class="columns">` atau styling CSS manual.

---

### 3. Quarto (`.qmd` Presentation Engine)
Quarto adalah sistem publikasi ilmiah multi-bahasa generasi berikutnya dari pembuat RStudio/Posit, berbasis Pandoc.

* **Kelebihan:**
  - **Dua Dunia Sekaligus (Native PPTX & Web Reveal.js):** Quarto dapat merender dokumen markdown yang sama ke dalam PowerPoint (`.pptx`) dengan *text box* dan *shape* asli yang dapat diedit, atau ke Reveal.js/PDF.
  - **Dukungan Python Interaktif:** Mampu menjalankan kode Python langsung di dalam dokumen slide (misal mengeksekusi script evaluasi DEAM dan langsung menempelkan gambar grafik *scatter plot* atau metrik ke dalam slide tanpa copy-paste manual).
  - **Sangat Akademis:** Mendukung sitasi otomatis dari file `references.bib` dan penomoran formula matematika yang sinkron dengan naskah LaTeX.
* **Kekurangan:**
  - Memerlukan instalasi binary Quarto CLI tersendiri di sistem operasi.
  - Kustomisasi styling pada format PowerPoint `.pptx` membutuhkan file template master PowerPoint referensi (`reference-doc: template.potx`).

---

### 4. Slidev (Slide Maker for Developers)
Slidev dirancang khusus untuk presentasi teknis pengembang dengan ekosistem Vue 3, Vite, dan UnoCSS/Tailwind.

* **Kelebihan:**
  - Tampilan visual, animasi transisi, dan *syntax highlighting* kode paling atraktif dan modern.
  - Mendukung komponen interaktif, pemutar audio/video terintegrasi, dan diagram Mermaid interaktif langsung di slide.
* **Kekurangan:**
  - *Overkill* untuk kebutuhan seminar proposal akademis formal.
  - Bergantung pada heavy Node.js dev server; ekspor ke PDF/PPTX membutuhkan Playwright headless browser yang memakan resource dan memori.
  - Slide di PPTX hanya berupa screenshot bitmap utuh.

---

### 5. LaTeX Beamer
Standar klasik presentasi akademis di rumpun ilmu komputer dan matematika.

* **Kelebihan:**
  - 100% kompatibel dengan file proposal LaTeX (`thesis.tex`), file bibtex (`references.bib`), serta seluruh macro dan simbol persamaan matematika yang telah didefinisikan sebelumnya.
  - Diakui secara luas oleh seluruh akademisi dunia.
* **Kekurangan:**
  - Sintaks verbose dan rawan error kompilasi.
  - Tampilan default kaku dan kuno kecuali memakai tema modern seperti *Metropolis*.
  - Waktu kompilasi lambat dan tidak ada ekspor ke PPTX.

---

### 6. python-pptx (Programmatic PowerPoint Generation)
Library Python untuk membuat dan memanipulasi file PowerPoint `.pptx` secara murni melalui script.

* **Kelebihan:**
  - Menghasilkan file PowerPoint murni 100% native dan dapat diedit sepenuhnya (teks asli, bentuk asli, tabel asli).
  - Terintegrasi total ke dalam alur kerja Python eksperimen (`EXPERIMENT/`).
* **Kekurangan:**
  - Bukan bahasa markup: tata letak harus dihitung secara manual menggunakan koordinat piksel/inci (`Inches(1.0)`, `Inches(2.5)`).
  - Menulis rumus matematika kompleks sangat sulit karena PPTX tidak memiliki parser LaTeX math bawaan yang mudah diakses dari library ini.

---

## 💡 Rekomendasi Solusi & Arsitektur Terbaik

Berdasarkan analisis kebutuhan Sempro IF ITERA (durasi 10 menit, 12-15 slide, diagram pipeline, rumus interpolasi/KNN, dan grafik DEAM), terdapat **dua rute rekomendasi utama**:

> [!TIP]
> **Rute A (Rekomendasi Utama — Kecepatan & Elegan): TYPST + TOUYING (Output: PDF)**  
> Jika presentasi dilakukan menggunakan laptop sendiri melalui layar proyektor / sharing PDF fullscreen (praktik standar di sidang Sempro IF ITERA), **Typst dengan template Touying Metropolis** adalah opsi paling superior:
> 1. Rumus matematika dan diagram seindah LaTeX, namun kompilasi secepat kilat.
> 2. Kode presentasi sangat ringkas dan mudah di-generate otomatis oleh AI dari berkas `Phase-05-Finalisasi-Sempro-Administrasi.md`.
> 3. Layout bersih 16:9 siap tayang.

> [!TIP]
> **Rute B (Rekomendasi Alternatif — Wajib Format PPTX Asli): MARP CLI atau QUARTO**  
> Jika dosen pembimbing/penguji **mewajibkan** pengumpulan berkas berformat `.pptx`:
> 1. Gunakan **Marp CLI** (eksekusi via `npx @marp-team/marp-cli`) untuk membuat `.pptx` tercepat langsung dari file Markdown.
> 2. Atau gunakan **Quarto** jika membutuhkan *text box* yang benar-benar native editable di PowerPoint.

---

## 🛠️ Usulan Desain Arsitektur Otomasi

Berikut alur integrasi otomatis dari proposal ke slide presentasi:

```mermaid
flowchart LR
    A["Draf Bab 1-3 & Catatan Todolist<br/>(Markdown / LaTeX)"] --> B["Generator Skrip / Agen AI"]
    B --> C["Source File Presentasi<br/>(slides.typ ATAU slides.marp.md)"]
    C --> D{"Compiler Engine"}
    D -->|Typst CLI| E["sempro-presentation.pdf<br/>(Ultra High Quality Vector)"]
    D -->|Marp CLI (npx)| F["sempro-presentation.pptx<br/>(PowerPoint Presentation)"]
    E --> G["Simulasi Sidang 10 Menit<br/>(14 Slide Terstruktur)"]
    F --> G
```

---

## 📂 Rencana Implementasi Modul Berkas Slide

Berikut struktur berkas yang diusulkan untuk diletakkan di repositori:

```text
proposal-penelitian-andryano-123140205/
└── presentation/
    ├── Makefile (atau run_slides.ps1)       # Script satu-perintah untuk compile otomatis
    ├── assets/                              # Diagram pipeline, logo ITERA, grafik EDA DEAM
    │   ├── itera-logo.png
    │   ├── pipeline-arsitektur.png
    │   └── deam-trajectory-sample.png
    ├── slides.typ                           # Jika memilih opsi Typst (Touying)
    └── slides.md                            # Jika memilih opsi Marp (Markdown)
```

### Kerangka Struktur Slide (10 Menit Sempro ITERA — 14 Slide):
1. **Slide 1:** Judul Penelitian, Nama Mahasiswa (121140205), Pembimbing, Program Studi IF ITERA.
2. **Slide 2:** Latar Belakang & Fenomena Industri Musik Streaming (*Dynamic Context & Mood-Arc*).
3. **Slide 3:** Akar Masalah Riset: Kelemahan Struktural Baseline Gaur & Donnelly (Dataset DMDD statis 1 titik).
4. **Slide 4:** *Research Gap* & Hipotesis Kontribusi Utama.
5. **Slide 5:** Rumusan Masalah (3 Butir Spesifik) & Tujuan Penelitian.
6. **Slide 6:** Kerangka Teori Emosi 2D Russell & Dataset Utama DEAM (1.802 lagu, anotasi 2 Hz).
7. **Slide 7:** Diagram Alir Arsitektur Solusi (*Two-Stage Pipeline*).
8. **Slide 8:** Tahap 1: Interpolasi Waypoint (*Linear/Spline*) & Algoritma KNN Retrieval.
9. **Slide 9:** Tahap 2: *Trajectory Alignment* Dinamis & Penalti Perubahan Emosi.
10. **Slide 10:** Metrik Evaluasi Kuantitatif (*Smoothness*, *Evenness*, *Cosine Similarity*).
11. **Slide 11:** Hasil Awal Eksperimen & Validasi Anotasi DEAM (*Trajectory Dispersion*).
12. **Slide 12:** Jadwal & Rencana Kerja Penyelesaian TA 2.
13. **Slide 13:** Kesimpulan Proposal.
14. **Slide 14:** Referensi Kunci.

---

## ❓ Pertanyaan Terbuka untuk Pengguna (*User Review Required*)

> [!IMPORTANT]
> **Keputusan Format Luaran & Pilihan Engine:**
> 1. **Apakah saat Sempro di ITERA nanti Anda akan mempresentasikan slide langsung dalam format PDF (layar penuh), atau dosen penguji mewajibkan pengumpulan file dalam format PowerPoint (`.pptx`)?**
>    - Jika **PDF**: Kita akan langsung implementasikan menggunakan **Typst + Touying** (hasil rendering paling presisi, estetis, dan modern).
>    - Jika **PPTX**: Kita akan gunakan **Marp CLI** (eksekusi via `npx` langsung tanpa install runtime tambahan) atau **Quarto**.
> 2. **Apakah Anda ingin script otomatisasi ini dihubungkan langsung ke data eksperimen Python di `EXPERIMENT/`** (sehingga ketika grafik visualisasi trajectory di-generate, slide otomatis ter-update)?


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
