---
title: "Rencana Implementasi & Analisis Komparatif: pdfLaTeX vs. XeLaTeX"
type: plan
date: 2026-11-23
time_wib: "12:40"
status: analysis
category: naskah
topic: "Analisis Komparatif pdfLaTeX vs XeLaTeX"
conversation_id: cd0e0e28-b041-4964-923e-1158c0edc102
source_artifact: "cd0e0e28-b041-4964-923e-1158c0edc102/pdflatex_vs_xelatex_plan.md"
daily_log: "[[2026-11-23]]"
prompt_history: "[[Prompt-2026-11-23]]"
related_todolist:
  - "[[10-Task-Migrasi-Template-UNESCO-Bentuk1]]"
related_folders:
  - "proposal-penelitian-andryano-123140205/"
  - "proposal-penelitian-andryano-123140205/config/"
  - "proposal-penelitian-andryano-123140205/laporan-ta.tex/"
  - "proposal-penelitian-andryano-123140205/thesis.pdf/"
  - "proposal-penelitian-andryano-123140205/thesis.tex/"
  - "referensi/"
related_files:
  - "proposal-penelitian-andryano-123140205/config/config.sty"
  - "proposal-penelitian-andryano-123140205/laporan-ta.tex"
  - "proposal-penelitian-andryano-123140205/thesis.pdf"
  - "proposal-penelitian-andryano-123140205/thesis.tex"
tags:
  - todolist
  - plan-artifact
  - naskah
  - status/analysis
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-11-23, 12:40 WIB
> - **Topik Sesi:** Analisis Komparatif pdfLaTeX vs XeLaTeX
> - **Status:** Analisis / Kajian (analysis)
> - **Sumber Artefak:** `cd0e0e28-b041-4964-923e-1158c0edc102/pdflatex_vs_xelatex_plan.md`
> - **Log Harian:** Daily Log: [[2026-11-23]] | Prompt History: [[Prompt-2026-11-23]]
> - **Catatan 09-todolist Terkait:** [[10-Task-Migrasi-Template-UNESCO-Bentuk1]]
> - **Folder Terkait:** `proposal-penelitian-andryano-123140205/`, `proposal-penelitian-andryano-123140205/config/`, `proposal-penelitian-andryano-123140205/laporan-ta.tex/`, `proposal-penelitian-andryano-123140205/thesis.pdf/`, `proposal-penelitian-andryano-123140205/thesis.tex/`, `referensi/`
> - **Berkas Terkait:** `proposal-penelitian-andryano-123140205/config/config.sty`, `proposal-penelitian-andryano-123140205/laporan-ta.tex`, `proposal-penelitian-andryano-123140205/thesis.pdf`, `proposal-penelitian-andryano-123140205/thesis.tex`
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Rencana Implementasi & Analisis Komparatif: pdfLaTeX vs. XeLaTeX
**Sub-Project:** `proposal-penelitian-andryano-123140205`  
**Konteks Dokumen:** Proposal & Laporan Tugas Akhir Teknik Informatika ITERA (Format Buku UNESCO 15,5 cm $\times$ 23 cm)

---

## 1. Analisis Komparatif Arsitektur: pdfLaTeX vs. XeLaTeX

Pemilihan *typesetting engine* dalam LaTeX secara langsung memengaruhi cara pemrosesan fon, enkoding karakter Unicode, algoritma pemutus baris (*line breaking* & *microtypography*), performa waktu kompilasi, serta portabilitas dokumen antar-lingkungan kerja (Windows lokal, macOS, Linux, hingga Overleaf / CI/CD).

```
                      +------------------------------------------+
                      |         Dokumen LaTeX (.tex)             |
                      +------------------------------------------+
                                    /              \
                                   /                \
        [ Jalur pdfLaTeX ]        /                  \        [ Jalur XeLaTeX ]
                                 v                    v
                   +-----------------------+   +-----------------------+
                   |  Enkoding 8-bit (T1)  |   |  Native Unicode UTF-8 |
                   | (inputenc / fontenc)  |   | (fontspec / HarfBuzz) |
                   +-----------------------+   +-----------------------+
                                 |                         |
                                 v                         v
                   +-----------------------+   +-----------------------+
                   | Font Type 1 / TeX TFM |   | TrueType / OpenType   |
                   | (newtxtext, tgtermes) |   | (System / OTF files)  |
                   +-----------------------+   +-----------------------+
                                 |                         |
                                 v                         v
                   +-----------------------+   +-----------------------+
                   | microtype (Penuh)     |   | microtype (Sebagian)  |
                   | Protrusion + Expansion|   | Hanya Margin Kerning  |
                   +-----------------------+   +-----------------------+
                                 \                        /
                                  \                      /
                                   v                    v
                                 +------------------------+
                                 |      Berkas PDF        |
                                 |  Standar UNESCO ITERA  |
                                 +------------------------+
```

### 1.1 Tabel Perbandingan Menyeluruh

| Dimensi Evaluasi | pdfLaTeX | XeLaTeX | LuaLaTeX (Pembanding Modern) |
| :--- | :--- | :--- | :--- |
| **Arsitektur Internal** | Mesin TeX klasik 8-bit diperluas (Hàn Thế Thành, 1996) yang langsung mencetak PDF. | Mesin TeX Unicode native (Jonathan Kew, 2004) terintegrasi dengan layout engine modern. | Penerus modern TeX dengan integrasi bahasa skrip Lua dan native Unicode. |
| **Dukungan Fon** | Hanya mendukung fon Type 1 PostScript (`.pfb`), virtual fonts (`.vf`), dan TeX Font Metric (`.tfm`). | Mendukung penuh fon sistem (`.ttf`, `.otf`, `.ttc`) via paket `fontspec` dan fontconfig / Windows GDI. | Mendukung fon OpenType/TrueType via `fontspec` dengan *shaping engine* berbasis Lua. |
| **Enkoding Karakter (Unicode)** | Memerlukan emulasi via `\usepackage[utf8]{inputenc}`. Karakter non-ASCII dipetakan ke makro 8-bit. | **100% Native UTF-8/UTF-16**. Karakter Unicode apa pun dapat diketik langsung di naskah. | **100% Native UTF-8**. Penanganan memori dinamis dan tabel Unicode lengkap. |
| **Kebutuhan Font Times New Roman (Pedoman TA ITERA)** | Memakai paket klon metrik presisi: `newtxtext, newtxmath` atau `tgtermes`. | Dapat langsung memanggil fon asli Windows (`Times New Roman`) atau klon OTF (`TeX Gyre Termes`). | Sama seperti XeLaTeX (`\setmainfont{Times New Roman}`). |
| **Microtypography (`microtype`)** | **Sempurna & Lengkap**: Mendukung *margin protrusion* (menggantung tanda baca) dan *font expansion* (hz-algorithm). | **Terbatas**: Mendukung *margin protrusion*, tetapi *font expansion* umumnya dinonaktifkan/tidak stabil pada `xdvipdfmx`. | **Lengkap**: Mendukung protrusion dan expansion penuh via antarmuka font Lua. |
| **Kecepatan Kompilasi** | **Sangat Cepat** (baseline 1x: 1–2 detik untuk naskah 50 halaman). | **Lambat** (2,5x–4x lebih lama karena *font scanning* dan HarfBuzz text shaping). | Sedang (1,5x–2,5x lebih lambat dari pdfLaTeX). |
| **Paket Bahasa & Pemenggalan Kata** | `babel` (sangat stabil, mendukung pola hipenasi bahasa Indonesia `bahasa.ldf`). | `polyglossia` (standar untuk XeTeX) atau `babel` modern. | `babel` atau `polyglossia`. |
| **Bibliografi (BibLaTeX vs. BibTeX)** | Mendukung `biblatex` (backend `biber` atau `bibtex`) dan `natbib` / `IEEEtran.bst`. | Mendukung `biblatex` (paling ideal dengan `biber`) dan `bibtex` konvensional. | Mendukung `biblatex` + `biber`. |
| **Portabilitas Multi-Platform / Overleaf** | **Sangat Tinggi**: Fon sudah terbundel di semua distribusi TeX (TeX Live, MiKTeX, Overleaf, Linux container). | **Sensitif**: Jika kode merujuk jalur direktori Windows atau nama fon spesifik OS, kompilasi gagal di Linux/Overleaf. | Tinggi bila menggunakan nama fon standar TeX Live. |

---

## 2. Audit Kritis Konfigurasi Naskah Saat Ini

Berdasarkan pemeriksaan langsung pada berkas [thesis.tex](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/thesis.tex), [config/config.sty](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/config/config.sty), dan [laporan-ta.tex](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/laporan-ta.tex), ditemukan beberapa temuan teknis penting:

### 2.1 Jalur Fon Absolut yang Bersifat Rapuh (*Hardcoded Path*)
Pada `config/config.sty` baris 16–26:
```latex
\usepackage{fontspec}
\IfFontExistsTF{TeXGyreTermesX-Regular.otf}{%
  \setmainfont[
    Path=D:/LaTex/fonts/opentype/public/newtx/,
    UprightFont=TeXGyreTermesX-Regular.otf,
    ...
  ]{TeXGyreTermesX}
}{%
  \setmainfont{Times New Roman}
}
```
> [!WARNING]
> Penulisan `Path=D:/LaTex/fonts/opentype/public/newtx/` mengikat naskah hanya pada komputer lokal Andryano dengan partisi `D:`. Jika proyek dibuka di komputer dosen pembimbing, laptop lain (partisi `C:`), atau diunggah ke Overleaf / GitHub Actions, fon tersebut gagal dimuat dan beralih ke *fallback* atau memunculkan peringatan.

### 2.2 Penumpukan Peringatan `Underfull \hbox` Akibat Penalti Pemenggalan Kata
Pada `config/config.sty` baris 41:
```latex
\hyphenpenalty=10000       % Mencegah pemotongan kata berlebih di akhir baris
```
Serta pada `thesis.tex` baris 18:
```latex
\sloppy
```
Dan konfigurasi bahasa pada `config/config.sty` baris 30:
```latex
\setdefaultlanguage{english}
\setotherlanguage{bahasa}
```
> [!CAUTION]
> Nilai `\hyphenpenalty=10000` mematikan mekanisme pemenggalan kata hampir secara mutlak. Pada XeLaTeX (yang tidak memiliki fitur *font expansion* dari `microtype`), LaTeX terpaksa meregangkan spasi antar-kata secara berlebihan agar teks rata kanan-kiri (*justified*). Akibatnya:
> 1. Muncul puluhan peringatan `Underfull \hbox (badness 10000)` di `thesis.log`.
> 2. Kerapatan teks menjadi tidak seragam (*loose lines* / efek "sungai putih" di dalam paragraf), yang melanggar estetika tipografi buku UNESCO.
> 3. Bahasa utama masih diatur ke `english`, sehingga pemenggalan kata bahasa Indonesia tidak bekerja optimal.

### 2.3 Inkonsistensi Dokumentasi Panduan (`AGENTS.md` vs. Berkas Naskah)
* Berkas `thesis.tex` dan `laporan-ta.tex` menyatakan: `% !TEX program = xelatex`
* Berkas `AGENTS.md` Bagian 5 menyatakan: `"Sebelum melakukan kompilasi pdflatex / latexmk:"`
* Konfigurasi saat ini menggunakan paket `fontspec` dan `polyglossia`, yang secara teknis **TIDAK BISA** dikompilasi menggunakan `pdflatex` (akan memicu galat fatal *fatal error: fontspec requires XeTeX or LuaTeX*).

---

## 3. Opsi Strategis & Rekomendasi

### Pilihan Strategi:

1. **Opsi A (Rekomendasi Utama: Standarisasi & Optimasi XeLaTeX):**
   * Pertahankan **XeLaTeX** sebagai engine resmi karena naskah sudah berbasis `fontspec` dan UTF-8 native.
   * Hilangkan *hardcoded path* `D:/LaTex/...`, ganti dengan pemanggilan fon sistem portabel (`Times New Roman` atau `TeX Gyre Termes`).
   * Perbaiki konfigurasi bahasa utama ke `bahasa` dengan pemenggalan kata bahasa Indonesia yang benar.
   * Turunkan `\hyphenpenalty` ke nilai proporsional (misalnya `1000`–`2000`) dan aktifkan `\usepackage[protrusion=true]{microtype}` untuk mereduksi *underfull \hbox*.
   * Gunakan `latexmk` dengan berkas `.latexmkrc` agar proses kompilasi biblatex/xelatex berjalan otomatis dalam satu perintah.

2. **Opsi B (Dual-Engine Compatibility via `iftex`):**
   * Gunakan paket `iftex` untuk membuat `config.sty` adaptif secara otomatis:
     - Jika dikompilasi dengan `xelatex`: memuat `fontspec`, `polyglossia`, dan fon TrueType/OpenType.
     - Jika dikompilasi dengan `pdflatex`: memuat `inputenc[utf8]`, `fontenc[T1]`, `newtxtext, newtxmath`, dan `babel[indonesian]`.
   * Fleksibel, tetapi menambah kompleksitas pengujian dua engine secara paralel.

3. **Opsi C (Migrasi Total ke pdfLaTeX):**
   * Tinggalkan `fontspec` dan `polyglossia`.
   * Beralih ke `newtxtext, newtxmath` + `babel` + `microtype` (font expansion aktif).
   * Keuntungan: kompilasi secepat kilat (1 detik) dan tipografi margin paling rapat.
   * Kekurangan: karakter Unicode khusus harus diatur secara manual melalui makro LaTeX.

---

## User Review Required

> [!IMPORTANT]
> **Keputusan Engine Resmi:** Apakah Anda menyetujui penerapan **Opsi A (Standarisasi XeLaTeX yang Bersih & Portabel)** sebagai engine baku proyek ini, dengan membersihkan jalur *hardcode*, memperbaiki bahasa utama ke bahasa Indonesia, dan menormalkan penalti hipenasi agar peringatan *underfull \hbox* teratasi?

---

## Open Questions

> [!NOTE]
> 1. **Kompilasi Lokal vs. Cloud:** Apakah naskah ini akan sering dikompilasi di Overleaf atau perangkat non-Windows (macOS/Linux), atau hanya di komputer lokal Anda (Windows 11)?
> 2. **Backend Bibliografi:** Saat ini `biblatex` menggunakan `backend=bibtex`. Apakah Anda ingin menstandarkannya ke `backend=biber` (yang merupakan standar modern untuk penanganan sitasi Unicode lengkap) atau tetap `backend=bibtex`?

---

## Proposed Changes (Bila Opsi A Disetujui)

Di bawah ini adalah rincian perubahan teknis yang akan diimplementasikan setelah persetujuan:

### Konfigurasi Tipografi & Fon (`config/config.sty`)

#### [MODIFY] config.sty
- Menghapus jalur absolut `Path=D:/LaTex/...`.
- Mengonfigurasi `\setmainfont` agar langsung mengenali `Times New Roman` (standar sistem) dengan *fallback* aman ke `TeX Gyre Termes`.
- Mengatur `\setdefaultlanguage{bahasa}` dan `\setotherlanguage{english}` pada `polyglossia`.
- Memasang paket `microtype` khusus XeTeX (`protrusion=true`).
- Mengubah `\hyphenpenalty=10000` menjadi nilai tipografi berimbang (`\hyphenpenalty=1500`, `\tolerance=2000`) untuk menghilangkan peregangan spasi liar (*badness 10000*).

```diff
- % ---------- Tipografi: Times New Roman 11 pt via TeXGyreTermesX / fontspec ----------
- \usepackage{fontspec}
- \IfFontExistsTF{TeXGyreTermesX-Regular.otf}{%
-   \setmainfont[
-     Path=D:/LaTex/fonts/opentype/public/newtx/,
-     UprightFont=TeXGyreTermesX-Regular.otf,
-     BoldFont=TeXGyreTermesX-Bold.otf,
-     ItalicFont=TeXGyreTermesX-Italic.otf,
-     BoldItalicFont=TeXGyreTermesX-BoldItalic.otf
-   ]{TeXGyreTermesX}
- }{%
-   \setmainfont{Times New Roman}
- }
+ % ---------- Tipografi: Times New Roman 11 pt (Portabel & Bersih) ----------
+ \usepackage{fontspec}
+ \IfFontExistsTF{Times New Roman}{%
+   \setmainfont{Times New Roman}
+ }{%
+   \setmainfont{TeX Gyre Termes}
+ }
+ \usepackage[protrusion=true]{microtype}

- \usepackage{polyglossia}
- \setdefaultlanguage{english}
- \setotherlanguage{bahasa}
+ \usepackage{polyglossia}
+ \setdefaultlanguage{bahasa}
+ \setotherlanguage{english}

- \hyphenpenalty=10000       % Mencegah pemotongan kata berlebih di akhir baris
+ \hyphenpenalty=1500        % Batasi pemenggalan tanpa merusak kerapatan spasi
+ \tolerance=2500
+ \emergencystretch=1.5em
```

---

### Otomasi Kompilasi (`.latexmkrc`)

#### [NEW] .latexmkrc
Menyediakan berkas otomasi kompilasi agar perintah `latexmk thesis.tex` langsung menjalankan alur `xelatex -> bibtex/biber -> xelatex -> xelatex` secara otomatis hingga seluruh nomor halaman dan sitasi stabil.

```perl
$pdf_mode = 5; # 5 = xelatex
$xelatex = 'xelatex -synctex=1 -interaction=nonstopmode -file-line-error %O %S';
$bibtex_use = 2;
```

---

### Sinkronisasi Guardrails (`AGENTS.md` & `GEMINI.md`)

#### [MODIFY] AGENTS.md & GEMINI.md
Memperbarui checklist kompilasi agar konsisten menyebut `xelatex` / `latexmk` dan menyingkirkan referensi usang terhadap `pdflatex` langsung.

---

## Verification Plan

### Automated Tests
1. **Kompilasi Penuh Dokumen Utama (`thesis.tex`):**
   ```powershell
   xelatex -interaction=nonstopmode -file-line-error thesis.tex
   bibtex thesis
   xelatex -interaction=nonstopmode -file-line-error thesis.tex
   xelatex -interaction=nonstopmode -file-line-error thesis.tex
   ```
2. **Kompilasi Templat Standalone (`laporan-ta.tex`):**
   ```powershell
   xelatex -interaction=nonstopmode -file-line-error laporan-ta.tex
   ```
3. **Pemeriksaan Berkas Log Bebas Galat:**
   Memeriksa bahwa exit code adalah 0 dan tidak ada galat font atau kegagalan paket.
4. **Verifikasi Penurunan Peringatan `Underfull \hbox`:**
   Membandingkan jumlah kemunculan `Underfull \hbox (badness 10000)` pada log sebelum dan sesudah perbaikan.

### Manual Verification
1. Buka berkas [thesis.pdf](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/thesis.pdf).
2. Periksa keseragaman kerapatan teks (*justification*) pada Bab 1–3: tidak ada spasi renggang abnormal antar-kata.
3. Periksa margin UNESCO (atas 2 cm, bawah 2 cm, luar 2 cm, dalam 2,5 cm) dan nomor halaman ganjil-genap sesuai Tabel 8.4 Pedoman TA ITERA.


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
