---
title: "Workflow Bedah Paper, Aturan Highlight 5 Warna, Analisis SWOT, dan Rencana Perbaikan"
type: plan
date: 2026-12-30
time_wib: "01:40"
status: implemented
category: referensi-highlight
topic: "Analisis SWOT Workflow Bedah Paper dan Highlight 5 Warna"
conversation_id: 5a83113a-7c75-4be2-9d15-60bc9d483830
source_artifact: "5a83113a-7c75-4be2-9d15-60bc9d483830/workflow_bedah_paper_swot_plan.md"
daily_log: "[[2026-12-30]]"
prompt_history: "[[Prompt-2026-12-30]]"
paired_artifacts:
  - "[[BRIEF-2026-12-30-02-eksekusi-bedah-paper-51-pdf]]"
related_folders:
  - "referensi/"
  - "referensi/highlighted/"
  - "Catatan-Memori/Catatan-Memori-Logs/12-tutorial-catatan/"
  - "Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/"
related_files:
  - "Catatan-Memori/Catatan-Memori-Logs/12-tutorial-catatan/07-Tutorial-Bedah-Paper.md"
  - "Catatan-Memori/Catatan-Memori-Logs/12-tutorial-catatan/08-SOP-Peraturan-Workflow-Bedah-Paper-dan-Highlight.md"
  - "scripts/validate_paper_highlights.py"
tags:
  - todolist
  - plan-artifact
  - referensi-highlight
  - status/implemented
---

> [!success] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-12-30, 01:40 WIB
> - **Topik Sesi:** Analisis SWOT Workflow Bedah Paper dan Highlight 5 Warna
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `5a83113a-7c75-4be2-9d15-60bc9d483830/workflow_bedah_paper_swot_plan.md`
> - **Log Harian:** Daily Log: [[2026-12-30]] | Prompt History: [[Prompt-2026-12-30]]
> - **Pasangan Brief-Log:** [[BRIEF-2026-12-30-02-eksekusi-bedah-paper-51-pdf]]
> - **Folder Terkait:** `referensi/`, `referensi/highlighted/`, `Catatan-Memori/Catatan-Memori-Logs/12-tutorial-catatan/`, `Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/`
> - **Berkas Terkait:** `Catatan-Memori/Catatan-Memori-Logs/12-tutorial-catatan/07-Tutorial-Bedah-Paper.md`, `Catatan-Memori/Catatan-Memori-Logs/12-tutorial-catatan/08-SOP-Peraturan-Workflow-Bedah-Paper-dan-Highlight.md`, `scripts/validate_paper_highlights.py`
> - **Catatan Realisasi:** Temuan SWOT dan rekonsiliasi 51 PDF ditindaklanjuti pada [[PLAN-2026-12-30-06-eksekusi-bedah-paper-51-pdf]] dan dirangkum di [[BRIEF-2026-12-30-02-eksekusi-bedah-paper-51-pdf]].
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Workflow bedah paper, aturan highlight 5 warna, analisis SWOT, dan rencana perbaikan

## Goal Description

Dokumen ini merangkum seluruh aturan dan alur kerja terbaru untuk membedah paper, tesis, standar, regulasi, dan buku teks PDF di folder [referensi/](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/referensi), merekonsiliasi rencana tertulis dengan kondisi aktual di disk per **30 Desember 2026**, mengevaluasi sistem tersebut lewat analisis **SWOT**, dan mengusulkan langkah perbaikan berurutan sebelum eksekusi lanjutan dijalankan.

> [!IMPORTANT] Batasan mode rencana
> Tidak ada berkas proyek yang diubah pada tahap ini. Bagian **Proposed Changes** hanya dijalankan setelah kamu menyetujui opsi perbaikan dan keputusan pada bagian **Open Questions**.

---

## 1. Penjelasan workflow dan aturan terbaru

Sistem bedah paper kamu saat ini dibangun di atas **4 lapis aturan** yang saling menyambung dari PDF mentah sampai ke naskah LaTeX dan vault Obsidian.

```mermaid
flowchart TD
    A["1. Ingesti dan klasifikasi PDF<br/>referensi/ (51 PDF) -> Tier 1, 2, 3"] --> B["2. Pre-flight check<br/>Cek OCR (03), audit lama, catatan .md"]
    B --> C["3. Bedah forensik 11 langkah<br/>Step 0 sampai Step 10 + 8 Red Flags"]
    C --> D["4. Highlight 5 warna PdfCraft<br/>Kuning, Hijau, Biru, Merah/pink, Ungu + 2 note"]
    D --> E["5. QA visual dan simpan terpisah<br/>render_preview -> *_BONGKAR.pdf + ringkasan"]
    E --> F["6. Sinkronisasi Obsidian dan LaTeX<br/>Papers/*.md -> Matriks -> Spreadsheet -> .bib/.tex"]
    F --> G["7. Gate integritas akademik<br/>Audit klaim PDF asli + xelatex/bibtex 0 warning"]
```

### Lapis 1: Sumber aturan resmi di repositori

- **Framework forensik 11 langkah:** [07-Tutorial-Bedah-Paper.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/12-tutorial-catatan/07-Tutorial-Bedah-Paper.md)
- **Aturan 5 warna, batching, dan SOP PdfCraft:** [PLAN-2026-12-28-02-plan-highlight-referensi-pdfcraft.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/09-todolist/PLAN/PLAN-2026-12-28-02-plan-highlight-referensi-pdfcraft.md)
- **Taksonomi dan indeks literatur:** [04-Literatur-Review/README.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/README.md) dan [Matriks-Sintesis.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/Matriks-Sintesis.md)
- **Template dan tutorial Dataview:** [Template-Paper-Review.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/99-Templates/Template-Paper-Review.md) dan [03-Tutorial-Review-Paper-dan-Matriks-Sintesis.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/12-tutorial-catatan/03-Tutorial-Review-Paper-dan-Matriks-Sintesis.md)
- **Audit sitasi dan anti-halusinasi:** [17-PLAN-FIX-REFERENCES.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/09-todolist/17-PLAN-FIX-REFERENCES.md) dan [PLAN-2026-12-28-01-plan-perbaikan-halusinasi.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/09-todolist/PLAN/PLAN-2026-12-28-01-plan-perbaikan-halusinasi.md)
- **Aturan kampus dan etika AI:** [AGENTS.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/AGENTS.md) dan [GEMINI.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/GEMINI.md)

### Lapis 2: Aturan 5 warna highlight PdfCraft

Seluruh anotasi baru memakai `author: "Bongkar-Paper TA"` agar terpisah dari highlight lama (`null` pada PDF asli `02_` dan `"Audit TA"` pada folder `audit_highlighted/`), disimpan non-destruktif dengan akhiran `*_BONGKAR.pdf`, serta wajib membawa komentar berformat:

```text
[KATEGORI | Step X] Inti catatan singkat (maks. 2 kalimat). -> Kaitan: Bab X.Y / Aksi / Red Flag.
```

| Warna | Hex | Kategori | Cakupan isi | Batas kepadatan per halaman inti |
| :--- | :--- | :--- | :--- | :--- |
| Kuning | `#FFE600` | Inti | Klaim utama, ide pokok tiap bagian, hasil pokok abstrak, dan kesimpulan. Uji baca: membaca bagian kuning saja sudah cukup untuk memahami alur artikel. | Maks. 2 sampai 4 blok pendek |
| Hijau | `#66E07A` | Bukti | Angka eksperimen, metrik (`Smoothness`, `Evenness`, `CCC`, `r`, `alpha`, `p-value`), ukuran dataset, CI/SD, peningkatan performa, hasil ablasi, dan korelasi. | Maks. 3 sampai 5 fragmen data |
| Biru | `#5EB8FF` | Metode dan istilah | Definisi konsep, nama model/arsitektur, dataset, rumus/variabel kunci, hyperparameter, langkah metodologi, prosedur anotasi, protokol evaluasi, dan metadata Step 0. | Maks. 3 sampai 5 istilah/langkah |
| Merah/pink | `#FF6B81` | Kritis | Limitasi tertulis atau tersembunyi, *research gap*, asumsi lemah, 8 *red flags* (data leakage, *single-run*, *strawman baseline*, *overclaim*, dll.), serta ketidaksesuaian dengan naskah TA. | Maks. 2 sampai 4 temuan |
| Ungu | `#B983FF` | Tindak lanjut | Target sitasi ke Bab I sampai III, referensi primer baru (*citation trail*), *future work* penulis, dan ide desain/eksperimen TA sendiri. | Maks. 2 sampai 3 penanda |

### Lapis 3: Pemetaan framework 11 langkah ke warna dan radar *red flags*

| Step | Bagian PDF | Warna utama | Warna pendukung | Keluaran wajib |
| :--- | :--- | :--- | :--- | :--- |
| Step 0 | Header hal. 1, footnote, DOI, status venue | Biru | Merah/pink (jika preprint/venue lemah) | Verifikasi judul, penulis, tahun, venue, DOI/arXiv ID |
| Step 1 | Abstrak (5 komponen) | Kuning | Hijau (angka), Merah/pink (klaim tanpa angka) | *Acid test*: jelas tanpa membaca isi |
| Step 2 | Pendahuluan | Kuning | Merah/pink (gap meragukan), Ungu (calon sitasi Bab I) | *Problem framing* dan daftar kontribusi |
| Step 3 | *Related Work* | Biru | Merah/pink (*citation gap*), Ungu (paper seminal) | Taksonomi dan keadilan pembanding |
| Step 4 | Metodologi | Biru | Kuning (intuisi), Merah/pink (asumsi rapuh/tanpa Big-O) | Formulasi matematis, reproduktibilitas, baru vs pinjaman |
| Step 5 | Setup eksperimen | Biru | Hijau (ukuran data), Merah/pink (*leakage*/*single-run*) | Audit split (*song-disjoint* vs *random*), baseline, metrik |
| Step 6 | Hasil dan ablasi | Hijau | Kuning (temuan utama), Merah/pink (*cherry-pick*/tanpa ablasi) | Tabel lengkap, *effect size*, ablasi, *error analysis* |
| Step 7 | Diskusi dan limitasi | Merah/pink | Kuning (implikasi), Ungu (celah untuk TA) | Limitasi tertulis vs tersembunyi, *threats to validity* |
| Step 8 | Kesimpulan dan *future work* | Kuning | Ungu (*future work*), Merah/pink (*overclaim*) | Audit *overclaim* dan arah lanjutan |
| Step 9 | Halaman 1 | Sticky note kuning (`type: "note"`) | Hijau (bila perlu 1 angka) | Sintesis 3 kalimat: fakta terbukti, lompatan SOTA, utilitas TA |
| Step 10 | Halaman kesimpulan | Sticky note merah/pink atau ungu | Tidak ada | *Research gap* 3 lapis: klaim penulis, audit kritis, sintesis lintas paper |

**Kedalaman per Tier:**
- **Tier 1 (Core Foundation):** audit penuh 11 langkah + 2 sticky note.
- **Tier 2 (Methodological Benchmarks):** fokus Step 0, 4, 5, 6, 7, 10 (+ abstrak/kesimpulan).
- **Tier 3 (Contextual & Toolchain):** mode ringkas (Step 0, 1, 6, 7, 9, 10; 8 sampai 15 highlight untuk paper *toolchain*).
- **Adaptasi non-paper:** skripsi panjang (`01_` lewati lampiran kode), PDF scan (`03_` OCR `ocrs` dulu, tandai kata *confidence* < 70), standar uji dengar (`29_`, `30_`), regulasi hukum (`40_` UU 27/2022 pasal riset saja), buku teks tebal (`44_` Lerch 2012 Bab 3, 5, 6, 8 saja), dan arsip (`21_` Synthesizrr dilewati).

### Lapis 4: SOP operasional 7 langkah per PDF

1. **Pre-flight check:** cek ukuran, kebutuhan OCR, keberadaan di `audit_highlighted/`, dan catatan `.md` padanan.
2. **Buka dan pindai struktur:** `doc_open`, `doc_info`, OCR khusus `03_`, lalu `text_extract` bertahap (tiap 8 sampai 10 hal. untuk PDF > 25 hal.).
3. **Verifikasi target kutipan:** gunakan `text_find` langsung di PDF asli (transkripsi `jurnal as md/` hanya alat pemetaan cepat). Pecah frasa panjang agar aman dari *line wrap*.
4. **Terapkan anotasi:** `comment_add` / `command_batch` dengan 5 warna + 2 sticky note (Step 9 dan Step 10).
5. **Spot-check visual:** `render_preview` minimal 3 halaman sampel (abstrak, hasil, limitasi/kesimpulan); koreksi dengan `edit_undo` atau `comment_delete`.
6. **Simpan non-destruktif dan tutup:** `doc_save` ke berkas `*_BONGKAR.pdf`, cek `comment_list`, `doc_close`, lalu ekspor ringkasan dengan `comments_summarize`.
7. **Sinkronisasi catatan dan naskah:** perbarui `04-Literatur-Review/Papers/`, `Matriks-Sintesis.md`, `Spreadsheet-Studi-Literatur.md`, `references.bib`, dan laporkan temuan terkait `17-PLAN-FIX-REFERENCES.md`.

---

## 2. Rekonsiliasi kondisi aktual di disk vs dokumen rencana

Pemeriksaan langsung ke filesystem per 30 Desember 2026 menemukan **7 selisih faktual** antara aturan tertulis dan keadaan nyata.

| Aspek | Tertulis di dokumen rencana | Kondisi aktual di disk | Dampak |
| :--- | :--- | :--- | :--- |
| **Jumlah PDF di `referensi/`** | `PLAN-2026-12-28-02` dan `04-Literatur-Review/README.md`: **44 PDF** | **51 PDF** di root `referensi/` dan salinan identik **51 PDF** di `proposal-penelitian-andryano-123140205/referensi/` (`45_` sampai `51_` baru diunduh 30 Des) | 7 PDF `2024 sampai 2026` yang sudah disitasi di `thesis.pdf` belum masuk batch highlight maupun folder `Papers/` |
| **Nama folder output highlight** | `referensi/highlighted_bongkar/` dan `_ringkasan/Ringkasan_Batch_<N>.pdf` | **`referensi/highlighted/`** (juga diduplikasi identik di `proposal-penelitian-.../referensi/highlighted/`) berisi **13 PDF `*_BONGKAR.pdf`**, 4 JSON `_logs/batch_0..3_summary.json`, dan **13 ringkasan per paper** (`Ringkasan_01_Gaur2023.pdf`, dst.) | Tautan/instruksi di plan tidak cocok dengan path asli |
| **Progres batch dan kepadatan** | 9 batch (0 sampai 8), target 12 sampai 70 highlight/PDF, wajib 5 warna + 2 sticky note | **Batch 0 sampai 3 selesai (13/51 PDF = 25,5%)**; **38 PDF tersisa** (37 aktif bila `21_` dilewati). Kepadatan turun tajam: rata-rata anotasi baru turun dari **25,5/PDF** (Batch 0) -> **17,7** (Batch 1) -> **10,7** (Batch 2) -> **7,6** (Batch 3) | Kualitas audit menyusut di Batch 2 sampai 3; **5 PDF (`41`, `07`, `09`, `12`, `23`) punya 0 warna Ungu** dan **`12_Thome2022` hanya punya 1 sticky note** |
| **Anomali berkas ringkasan** | Format seragam hasil `comments_summarize` | `Ringkasan_15_Schweiger2025.pdf` berukuran **258.813 byte (~253 KB)**, sedangkan 12 berkas ringkasan lain **1.728 sampai 5.587 byte** | Perlu inspeksi cepat (kemungkinan *font/preview* ikut tertanam atau ekspor berbeda) |
| **Skema log JSON** | Konsisten untuk audit progres | Kunci warna berubah: `batch_0` memakai `"Merah/pink (kritis)"`, sedangkan `batch_1` sampai `batch_3` memakai `"Merah/pink"`. `batch_0` tidak mencatat `size_bytes`, sementara `batch_1..3` tidak mencatat `old`/`total` | Skrip rekap otomatis berisiko gagal *parse* tanpa normalisasi skema |
| **Sinkronisasi `Matriks-Sintesis.md` dan `Papers/`** | Klaim wajib sinkron 100% dengan PDF asli | `Matriks-Sintesis.md` masih menulis **21 paper**, masih memuat klaim lama yang sudah dikoreksi (`Daikoku r=0.42-0.58`, `Eerola time lag 2-3 s`, `Kang atan2`, `Divekar` aktif, `Pyrovolakis` intro-outro), dan 3 citekey lama. `Papers/` berisi 46 berkas (`45_` sampai `51_` belum ada); hanya **23/46** berkas menyebut `Step 0`/`Step 10`/highlight | Risiko tinggi salah kutip ulang dari Obsidian ke bab naskah atau slide Sempro |
| **Drift aturan dan template** | Satu standar 11 langkah + aturan kebaruan konsisten | `Template-Paper-Review.md` masih format lama 4 seksi; `11-Task-Bedah-Paper` masih 21 paper (`COMPLETED`); `03-Tutorial` masih menyebut 70% tanpa catatan Tabel 5.9 (`50%`); `AGENTS.md` dan `GEMINI.md` masih menulis **"Gaur & Donnelly 2020"** (PDF asli 2023/2024) | Agen AI atau penulis bisa mengikuti template dan tahun acuan yang berbeda |

### Tabel penyusutan anotasi aktual (Batch 0 sampai Batch 3)

| Batch | Berkas | Target rencana | Aktual baru (Text + Highlight) | Kuning | Hijau | Biru | Merah/pink | Ungu | Catatan QA |
| :---: | :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :--- |
| 0 | `05_Bontempelli2022` | 18 sampai 28 | **22** (2 + 20) | 4 | 2 | 7 | 4 | 3 | Sesuai target |
| 0 | `02_Aljanaki2017` | 35 sampai 55 | **29** (2 + 27; +6 lama = 35) | 3 | 6 | 9 | 6 | 3 | Total 35 pas batas bawah |
| 1 | `08_Wen2026` | 30 sampai 45 | **18** (2 + 16) | 2 | 5 | 5 | 3 | 1 | 40% sampai 60% di bawah target |
| 1 | `15_Schweiger2025` | 40 sampai 60 | **14** (2 + 12) | 3 | 2 | 3 | 3 | 1 | 23% sampai 35% dari target; ringkasan 253 KB |
| 1 | `01_Gaur2023` | 45 sampai 70 | **21** (2 + 19) | 3 | 5 | 5 | 3 | 3 | 30% sampai 47% dari target |
| 2 | `03_Russell1980` | 25 sampai 40 | **11** (2 + 9) | 2 | 3 | 2 | 1 | 1 | 28% sampai 44% dari target |
| 2 | `26_Mariooryad2015` | 25 sampai 40 | **11** (2 + 9) | 1 | 4 | 2 | 1 | 1 | 28% sampai 44% dari target |
| 2 | `41_Soleymani2013` | 18 sampai 28 | **10** (2 + 8) | 2 | 3 | 2 | 1 | **0** | Warna Ungu hilang |
| 3 | `06_Eerola2026` | 30 sampai 45 | **11** (2 + 9) | 1 | 4 | 2 | 1 | 1 | 24% sampai 37% dari target |
| 3 | `07_Li2024_MERT` | 25 sampai 40 | **7** (2 + 5) | 1 | 2 | 1 | 1 | **0** | Warna Ungu hilang |
| 3 | `09_Kang2025` | 20 sampai 32 | **7** (2 + 5) | 1 | 2 | 1 | 1 | **0** | Warna Ungu hilang |
| 3 | `12_Thome2022` | 12 sampai 18 | **5** (**1** + 4) | 1 | 1 | 1 | 1 | **0** | Ungu hilang; hanya 1 sticky note |
| 3 | `23_Belaref2026` | 22 sampai 35 | **8** (2 + 6) | 1 | 1 | 2 | 2 | **0** | Warna Ungu hilang |

---

## 3. Analisis SWOT berbasis bukti

### Strengths (kekuatan internal)

1. **Tahan halusinasi lewat verifikasi PDF asli.** Aturan wajib `text_find` langsung di PDF asli (tidak percaya begitu saja pada Markdown atau ingatan AI) terbukti menangkap kesalahan nyata pada `wen2026leakage`, `belaref2026datadriven`, `schweiger2025impact`, `daikoku2022agreement`, `eerola2026metaanalysis`, dan `pyrovolakis2022multimodal`.
2. **Pemetaan warna yang terikat langsung ke struktur analisis.** Setiap warna terhubung ke langkah Step 0 sampai Step 10 dan format komentar `[KATEGORI | Step X] ... -> Kaitan: ...`, disertai uji baca kuning (*yellow-only acid test*) dan 2 *sticky note* wajib (Sintesis 3 Kalimat dan Gap 3 Lapis).
3. **Arsip non-destruktif dan pemisahan penulis anotasi.** PDF asli tetap utuh, `audit_highlighted/` terpisah, dan semua anotasi baru diberi `author: "Bongkar-Paper TA"` sehingga mudah difilter dan diaudit ulang.
4. **Adaptasi realistis untuk dokumen non-paper.** Standar ITU-R, UU 27/2022, buku teks Lerch 259 halaman (hanya 4 bab), paper *toolchain* Python, PDF scan (`03_` dengan OCR `ocrs`), dan dokumen arsip (`21_`) diperlakukan berbeda sesuai fungsinya.
5. **Kepatuhan teknis sitasi sudah kuat.** Pasca Opsi 2 (30 Des 2026), `thesis.bbl` memiliki 64 referensi aktif, `0` *orphan*, `0` *missing*, `0` warning BibTeX, DOI 51/64 (79,7%), dan lulus ambang 5 tahun Tabel 5.9 (`33/64 = 51,6%`).

### Weaknesses (kelemahan internal)

1. **Kepadatan highlight turun tajam dan aturan QA belum terotomatisasi.** Rata-rata anotasi baru turun 70% dari Batch 0 (25,5) ke Batch 3 (7,6). Lima dari 13 paper tidak memiliki warna Ungu, dan `12_Thome2022` hanya memiliki 1 *sticky note*. Artinya checklist QA saat ini bersifat manual tanpa skrip validasi keras.
2. **Banyak sumber aturan yang tidak sinkron (*documentation drift*).** Detail workflow tersebar di minimal 8 file (`07-Tutorial`, `PLAN-2026-12-28-02`, `04-Literatur-Review/README`, `Matriks-Sintesis`, `11-Task`, `Template-Paper-Review`, `03-Tutorial`, `AGENTS.md`/`GEMINI.md`). `Matriks-Sintesis.md` masih memuat klaim salah yang sudah dibereskan di LaTeX, `AGENTS.md` masih menyebut "Gaur & Donnelly 2020", dan template review belum memuat 11 langkah maupun warna highlight.
3. **Duplikasi berkas fisik dan inkonsistensi nama folder/skema log.** Seluruh 51 PDF dan 13 PDF `*_BONGKAR.pdf` disimpan ganda di `referensi/` dan `proposal-penelitian-andryano-123140205/referensi/`. Nama folder di dokumen (`highlighted_bongkar/`) beda dari disk (`highlighted/`), format ringkasan berubah dari per batch ke per paper, dan skema JSON berubah antar batch.
4. **Terlalu berat untuk dieksekusi merata pada 51 PDF jelang Sempro.** Sisa **38 PDF** (termasuk buku Lerch 259 hal., regulasi UU 42 hal., dan 2 standar ITU-R 68 hal.) akan menyedot waktu besar bila diperlakukan seperti Batch 0. Padahal `PLAN-2026-12-30-02` menilai kecukupan literatur Sempro sudah selesai.
5. **Tujuh PDF terbaru (`45_` sampai `51_`) dan 23 file `Papers/` tertinggal dari workflow.** PDF `45_` sampai `51_` yang sudah masuk `thesis.pdf` belum ada di batch highlight maupun di `04-Literatur-Review/Papers/`.

### Opportunities (peluang eksternal)

1. **Otomasi QA ringan memakai skrip Python.** Karena PdfCraft mengekspor komentar dan JSON sudah ada, satu skrip pemeriksa kecil bisa memvalidasi kelengkapan 5 warna, 2 *sticky note*, keseragaman skema JSON, dan status `highlighted/` terhadap `references.bib` sebelum batch ditutup.
2. **Integrasi langsung ke Q&A Sempro dan *Literature Review* Bab II.** `comments_summarize` per paper (dan gabungan per Tier) dapat dipakai sebagai bahan baca cepat menjelang Bimbingan #2 (6 Jan 2027) dan tanya jawab 30 menit Sempro.
3. **Penyelesaian cepat untuk PDF bernilai tinggi saja.** Alih-alih memaksa 38 PDF sekaligus, memprioritaskan 7 PDF baru (`45_` sampai `51_`) plus `22_REMAST`, `31_Lee2021`, `34_Montecchio2020`, `33_Liyanarachchi2025`, `13_Daikoku2022`, dan `11_Pyrovolakis2022` memberi dampak terbesar pada pertahanan Bab I sampai III.
4. **Pemanfaatan *plugin* `obsidian-zotero-desktop-connector` yang sudah terpasang.** Terlihat di `.obsidian/community-plugins.json`/folder plugin vault; manajemen metadata dan anotasi PDF bisa dipadukan agar tidak perlu input dua kali jika di masa depan menambah jurnal baru.
5. **Standarisasi satu berkas aturan (*single source of truth*).** Menyatukan konvensi highlight, 11 langkah, dan aturan kebaruan sitasi memudahkan agen AI maupun mahasiswa mematuhi aturan yang sama setiap sesi.

### Threats (ancaman eksternal)

1. **Kontaminasi ulang naskah akibat catatan Obsidian basi.** Jika saat mengerjakan `Padat-2A`, `Padat-3A`, atau `Padat-3B` nanti agen atau penulis merujuk `Matriks-Sintesis.md`, angka salah lama (`Daikoku r=0.42-0.58`, `Eerola 2-3 s`, `Divekar` aktif) bisa masuk kembali ke Bab I sampai II atau slide.
2. **Risiko etika AI dan *code/reading walkthrough* saat Sempro/Sidang.** Mengandalkan agen PdfCraft untuk menyorot dan meringkas puluhan paper tanpa dibaca langsung oleh mahasiswa berisiko melanggar prinsip AI Tingkat 2 dan 3 (`AGENTS.md`: *augmentator*, bukan pengganti mahasiswa) serta membuat mahasiswa gugup saat penguji bertanya detail paper di sesi tanya jawab 30 menit.
3. **Risiko kebingungan aturan kebaruan 70% vs 50%.** Dokumen internal masih saling bertentangan (70% 3 tahun vs 50% 5 tahun). Tanpa keputusan tertulis pembimbing (Q4 di Bimbingan #2), rasio saat ini `34,4%` (2024 sampai 2026) bisa dipermasalahkan penguji meski `51,6%` (2022 sampai 2026) lulus.
4. **Risiko pelanggaran lisensi saat *Open Data* pasca-sidang.** Kewajiban publikasi terbuka maksimal 30 hari pasca-sidang (`AGENTS.md`) tidak boleh ikut mengunggah PDF jurnal berhak cipta dari `referensi/` dan `referensi/highlighted/` (kecuali metadata, DOI, dan catatan sintesis pribadi).
5. **Batas waktu Sempro dan salah baca OCR/layout 2 kolom.** Memaksakan penyelesaian seluruh 51 PDF dapat mengganggu jadwal `Padat-2A` (Bab I), `Padat-3A`/`3B` (Bab II), dan *re-run* baseline Colab sebelum Bimbingan #2 (6 Jan 2027) dan pendaftaran Sempro (25 Jan 2027). Risiko teknis lain: salah baca angka pada OCR `03_Russell1980` (*confidence* rendah) atau *highlight* meleset pada PDF 2 kolom.

### Matriks strategi silang (TOWS)

| Kuadran | Strategi konkret |
| :--- | :--- |
| **SO** (pakai kekuatan untuk raih peluang) | Bangun skrip QA ringan di atas format `[KATEGORI \| Step X]` dan `author: "Bongkar-Paper TA"` untuk menjaga konsistensi warna, lalu ekspor lembar contekan Q&A Sempro untuk paper Tier 1 dan `45_` sampai `51_`. |
| **WO** (tutup kelemahan dengan peluang) | Tetapkan satu *single source of truth* (perbaiki path `highlighted/`, seragamkan JSON, perbarui `Template-Paper-Review.md`, `README.md`, `AGENTS.md`), lalu jalankan highlight selektif hanya pada PDF prioritas Bab I sampai III (bukan semua 38 sekaligus). |
| **ST** (pakai kekuatan untuk redam ancaman) | Gunakan verifikasi PDF asli (`*_BONGKAR.pdf` + `thesis.bbl`) untuk membersihkan klaim basi di `Matriks-Sintesis.md`, pisahkan daftar artefak *Open Data* dari PDF berhak cipta, dan batasi AI sebagai penyusun draf sorotan yang tetap dibaca mandiri oleh mahasiswa sebelum Sempro. |
| **WT** (minimalkan kelemahan dan ancaman) | Bekukan perluasan highlight Tier 3/toolchain dan `44_Lerch2012` sampai `Padat-2A`/`3A`/`3B` dan *re-run* Colab beres, serta kunci keputusan rasio 70% vs 50% lewat Q4 pada Bimbingan #2 (6 Jan 2027). |

---

## 4. Open Questions (perlu keputusan sebelum eksekusi)

> [!WARNING] Putuskan 4 poin ini sebelum saya mengubah file apa pun
> 1. **Penamaan folder output highlight:** samakan dokumen ke folder aktual **`referensi/highlighted/`** (lebih hemat, tidak memindah file), atau pindahkan folder fisik ke `referensi/highlighted_bongkar/`?
> 2. **Cakupan lanjutan highlight sisa 38 PDF:** pilih salah satu:
>    - *(Rekomendasi)* **Gelombang fokus Sempro:** perbaiki kekurangan Batch 3 (`41`, `07`, `09`, `12`, `23`) + highlight 7 PDF baru (`45_` sampai `51_`) + 6 PDF penting yang belum disentuh (`22_`, `31_`, `34_`, `33_`, `13_`, `11_`); tunda `Batch 6` buku/standar dan `Batch 8` toolchain sampai pasca-Sempro.
>    - **Lanjut penuh** seluruh Batch 4 sampai 8 + `45_` sampai `51_` (akan memakan waktu jauh lebih lama sebelum 6 Jan 2027).
> 3. **Kebijakan duplikasi `referensi/`:** biarkan kedua salinan (`referensi/` dan `proposal-penelitian-andryano-123140205/referensi/`) dengan skrip sinkron satu arah, atau jadikan `proposal-penelitian-.../referensi/` satu-satunya sumber (dan hapus/symlink duplikat di root)?
> 4. **Prioritas sinkronisasi Obsidian:** apakah perbaikan klaim basi di `Matriks-Sintesis.md`, `04-Literatur-Review/README.md`, `Template-Paper-Review.md`, `11-Task-Bedah-Paper`, `03-Tutorial`, dan `AGENTS.md`/`GEMINI.md` ("Gaur & Donnelly 2020" -> 2023/2024) mau langsung dieksekusi dalam satu paket?

---

## 5. Proposed Changes (usulan rencana eksekusi setelah disetujui)

Urutan disusun dari perbaikan sumber kebenaran paling berisiko rendah sampai eksekusi lanjutan PDF.

### Komponen 1: Pembersihan sumber kebenaran dan perbaikan *drift* dokumen

#### [MODIFY] [Matriks-Sintesis.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/Matriks-Sintesis.md)
- Perbarui jumlah korpus dari `21` menjadi `51 PDF (64 sitasi aktif di thesis.bbl)` dan pisahkan rasio kebaruan `2022 sampai 2026 (51,6%)` vs `2024 sampai 2026 (34,4%)` dengan rujukan Q4.
- Koreksi klaim basi agar 100% cocok dengan `references.bib` dan PDF asli: `Daikoku (2022)` (`r < 0,2`; `0,49 sampai 0,63` milik Lee et al. 2021), `Eerola (2026)` (hapus *time lag 2 sampai 3 s*, pindah ke Mariooryad & Busso 2015), `Kang (2025)` (hapus klaim rumus polar `atan2`), `Pyrovolakis (2022)` (sesuaikan ke MoodyLyrics 4 kelas klip 10 s), dan tandai `Divekar (2023)` sebagai arsip (dihapus dari `.bib`).
- Seragamkan citekey: `schweiger2025impact`, `bontempelli2022flowmoods`, `eerola2026metaanalysis`.

#### [MODIFY] [README.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/README.md), [11-Task-Bedah-Paper-Referensi-Riset.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/09-todolist/11-Task-Bedah-Paper-Referensi-Riset.md), [03-Tutorial-Review-Paper-dan-Matriks-Sintesis.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/12-tutorial-catatan/03-Tutorial-Review-Paper-dan-Matriks-Sintesis.md)
- Mutakhirkan hitungan `44 PDF / 47 sitasi` -> `51 PDF / 64 sitasi`, tambahkan `45_` sampai `51_`, perbaiki contoh YAML dan query Dataview, serta tambahkan catatan kebijakan kebaruan (Subbab 8.7 vs Tabel 5.9).

#### [MODIFY] [Template-Paper-Review.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/99-Templates/Template-Paper-Review.md)
- Perbarui template agar memuat frontmatter lengkap (`citekey`, `venue`, `tier`, `gap_utama`, `highlight_status`), kerangka 11 langkah (Step 0 sampai Step 10), checklist 8 *red flags*, dan penanda keterkaitan 5 warna highlight PdfCraft.

#### [MODIFY] [PLAN-2026-12-28-02-plan-highlight-referensi-pdfcraft.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/09-todolist/PLAN/PLAN-2026-12-28-02-plan-highlight-referensi-pdfcraft.md)
- Koreksi path `highlighted_bongkar/` -> `highlighted/` (atau sesuai jawaban Open Question #1), tambahkan Batch 9 untuk `45_` sampai `51_`, perbaiki hitung halaman Batch 5 (`81 hal.`) dan Batch 7 (`121 hal.`), serta sesuaikan target kepadatan per Tier agar realistis dan konsisten.

#### [MODIFY] [AGENTS.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/AGENTS.md) dan [GEMINI.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/GEMINI.md)
- Perbaiki rujukan `"Gaur & Donnelly 2020"` menjadi `"Gaur & Donnelly 2023/2024"`.
- Tambahkan pengingat eksplisit agar paket *Open Data* pasca-sidang tidak menyertakan PDF berhak cipta dari `referensi/` maupun `referensi/highlighted/`.

---

### Komponen 2: Normalisasi log, skrip QA otomatis, dan catatan `45_` sampai `51_`

#### [NEW] `scripts/validate_paper_highlights.py`
- Skrip Python ringan (hanya pustaka standar) untuk:
  - menormalisasi skema `_logs/batch_*_summary.json` (menyatukan `"Merah/pink (kritis)"` -> `"Merah/pink"`, dst.);
  - memvalidasi kelengkapan 5 kategori warna (memberi peringatan bila Ungu = 0 di Tier 1/2), jumlah *sticky note* (`Text >= 2`), dan anomali ukuran `Ringkasan_*.pdf`;
  - mencocokkan daftar 51 PDF di `referensi/` terhadap `highlighted/`, `Papers/*.md`, dan `references.bib` (menghasilkan tabel status otomatis).

#### [NEW] Catatan `04-Literatur-Review/Papers/` untuk `45_` sampai `51_`
- Buat 7 catatan Markdown memakai `Template-Paper-Review.md` baru untuk:
  - `45_` Wilkins et al. (2025), `46_` Zeng et al. (2026), `47_` Zhang et al. (2025), `48_` Dai et al. (2026), `49_` Deldjoo et al. (2024), `50_` Tran et al. (2025), dan `51_` Delcluze et al. (2025).

---

### Komponen 3: Inspeksi anomali dan eksekusi lanjutan highlight PDF (opsional sesuai Q2)

- Inspeksi `referensi/highlighted/_ringkasan/Ringkasan_15_Schweiger2025.pdf` (253 KB) lewat PdfCraft (`doc_info` dan `render_preview`) untuk memastikan bukan ekspor halaman penuh tak sengaja.
- Tambah 1 *sticky note* dan warna Ungu yang kurang pada `41`, `07`, `09`, `12`, dan `23` (Batch 2 sampai 3).
- Jalankan highlight gelombang fokus Sempro (`45_` sampai `51_` + `22_`, `31_`, `34_`, `33_`, `13_`, `11_`) dengan `render_preview` 3 halaman sampel per PDF.

---

## 6. Verification Plan

### Automated Checks
- Jalankan `python scripts/validate_paper_highlights.py` dan pastikan 0 galat skema JSON, 0 file hilang antara indeks `Papers/` dan `referensi/`, serta 100% file pada gelombang target memenuhi syarat 5 warna + 2 *sticky note*.
- Jalankan pencarian regresi (`Select-String`) di `Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/`, `AGENTS.md`, dan `GEMINI.md` untuk memastikan 0 kemunculan aktif klaim salah: `0.42-0.58`, `0,42 hingga 0,58`, `time lag 2–3`, `Gaur & Donnelly 2020`, `highlighted_bongkar`, dan `schweiger2025playlist`.

### Manual Verification
- Cek visual `Ringkasan_15_Schweiger2025.pdf` dan sampel `render_preview` hasil Batch gelombang fokus (pastikan teks tetap terbaca, tidak ada blok meleset antar kolom).
- Mahasiswa membaca langsung minimal ringkasan `*_BONGKAR.pdf` untuk seluruh paper Tier 1 dan `45_` sampai `51_` agar siap menjawab pertanyaan penguji selama 30 menit saat Sempro.
- Pastikan keputusan rasio kebaruan (`70%` vs `50%`) dikonfirmasi ke Pak Hafiz pada Bimbingan #2 (**Rabu, 6 Jan 2027**).

---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
