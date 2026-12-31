---
title: "Rencana Implementasi: Standarisasi SOP Bedah Paper, Perbaikan Drift Obsidian, dan Penuntasan 51 PDF"
type: plan
date: 2026-12-30
time_wib: "01:46"
status: implemented
category: referensi-highlight
topic: "Standarisasi SOP Bedah Paper dan Highlight 51 PDF"
conversation_id: 5a83113a-7c75-4be2-9d15-60bc9d483830
source_artifact: "5a83113a-7c75-4be2-9d15-60bc9d483830/plan_eksekusi_bedah_paper_51_pdf.md"
daily_log: "[[2026-12-30]]"
prompt_history: "[[Prompt-2026-12-30]]"
paired_artifacts:
  - "[[BRIEF-2026-12-30-02-eksekusi-bedah-paper-51-pdf]]"
related_folders:
  - "referensi/"
  - "referensi/highlighted/"
  - "scripts/"
  - "Catatan-Memori/Catatan-Memori-Logs/12-tutorial-catatan/"
  - "Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/Papers/"
related_files:
  - "Catatan-Memori/Catatan-Memori-Logs/12-tutorial-catatan/08-SOP-Peraturan-Workflow-Bedah-Paper-dan-Highlight.md"
  - "scripts/validate_paper_highlights.py"
  - "AGENTS.md"
  - "GEMINI.md"
tags:
  - todolist
  - plan-artifact
  - referensi-highlight
  - status/implemented
---

> [!success] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-12-30, 01:46 WIB
> - **Topik Sesi:** Standarisasi SOP Bedah Paper dan Highlight 51 PDF
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `5a83113a-7c75-4be2-9d15-60bc9d483830/plan_eksekusi_bedah_paper_51_pdf.md`
> - **Log Harian:** Daily Log: [[2026-12-30]] | Prompt History: [[Prompt-2026-12-30]]
> - **Pasangan Brief-Log:** [[BRIEF-2026-12-30-02-eksekusi-bedah-paper-51-pdf]]
> - **Folder Terkait:** `referensi/`, `referensi/highlighted/`, `scripts/`, `Catatan-Memori/Catatan-Memori-Logs/12-tutorial-catatan/`, `Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/Papers/`
> - **Berkas Terkait:** `Catatan-Memori/Catatan-Memori-Logs/12-tutorial-catatan/08-SOP-Peraturan-Workflow-Bedah-Paper-dan-Highlight.md`, `scripts/validate_paper_highlights.py`, `AGENTS.md`, `GEMINI.md`
> - **Catatan Realisasi:** Selesai dijalankan pada 30 Desember 2026 (49 pass, 1 wrong_source_pdf untuk 40_ yang kemudian diganti dan lulus pass sore harinya, 1 archived_skip untuk 21_). Rincian ada di [[BRIEF-2026-12-30-02-eksekusi-bedah-paper-51-pdf]].
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Rencana Implementasi: Standarisasi SOP Bedah Paper, Perbaikan Drift Obsidian, dan Penuntasan 51 PDF di `referensi/`

## Goal Description

Menyusun satu standar tunggal (*single source of truth*) untuk workflow bedah paper dan aturan highlight 5 warna PdfCraft di Obsidian, memperbaiki seluruh ketidaksinkronan dan klaim lama di vault serta berkas aturan agen, membangun validator QA otomatis berbasis Python, menambal kekurangan Batch 0 sampai 3, lalu menuntaskan proses highlight dan catatan review untuk **seluruh PDF aktif yang tersisa (37 PDF, 803 halaman)** khusus di dalam [referensi/](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/referensi).

### Keputusan Pengguna yang Sudah Dikunci

| Poin | Keputusan Final |
| :--- | :--- |
| **1. Folder output highlight** | Gunakan **`referensi/highlighted/`** sebagai path resmi tunggal (bukan `highlighted_bongkar/`). |
| **2. Cakupan PDF** | Tuntaskan **seluruh sisa PDF yang belum di-highlight** (Batch 4 sampai Batch 9, termasuk `45_` sampai `51_`), ditambah perbaikan QA pada Batch 2 sampai 3. |
| **3. Batas direktori PDF** | Kerjakan **hanya di [referensi/](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/referensi)**. Folder `proposal-penelitian-andryano-123140205/referensi/` **tidak diubah atau disinkronkan**. |
| **4. Perbaikan & aturan baru** | Wajib perbaiki seluruh *drift* dokumentasi/klaim basi, dan tambahkan **peraturan/SOP baru** sebagai berkas Markdown khusus di dalam vault Obsidian (`Catatan-Memori-Logs`). |

---

## User Review Required

> [!IMPORTANT] Batas cakupan ketat pada folder PDF
> Seluruh operasi baca/tulis PDF highlight, `_logs/`, dan `_ringkasan/` hanya menyentuh `D:\Kuliah\Semester 7\Tugas Akhir\Proposal Tugas Akhir\referensi\`. Salinan di `proposal-penelitian-andryano-123140205\referensi\` (termasuk subfolder `highlighted\` lamanya) sengaja dibiarkan utuh sesuai arahan poin 3. Perubahan di repo LaTeX tidak dilakukan dalam rencana ini.

> [!WARNING] Konsekuensi durasi & manajemen konteks untuk 37 PDF (803 halaman)
> Menjalankan 37 PDF (termasuk `22_REMAST` 15,1 MB, `19_HuBERT` 47 hal., `40_UU27` 42 hal., `29_`+`30_` ITU-R 68 hal., dan `44_Lerch2012` 259 hal. selektif 4 bab) tidak aman dipaksakan dalam satu giliran tanpa jeda karena berisiko menurunkan kepadatan highlight lagi (seperti penurunan dari `25,5` ke `7,6`/PDF di Batch 0 sampai 3). Karena itu, rencana membagi eksekusi ke **9 fase terverifikasi dengan *checkpoint* QA per batch**. Setiap batch wajib lolos `scripts/validate_paper_highlights.py` dan *spot-check* `render_preview` sebelum batch berikutnya dimulai.

> [!CAUTION] Kepatuhan lisensi Open Data & etika AI (Pedoman TA IF ITERA)
> 1. **Open Data (maks. 30 hari pasca-sidang):** PDF berhak cipta di `referensi/` dan `referensi/highlighted/` **dilarang** diunggah ke repositori publik GitHub/Zenodo. Yang boleh dipublikasikan hanya daftar metadata/DOI, skrip validator, dan catatan sintesis pribadi.
> 2. **Etika AI Tingkat 2 & 3:** Seluruh highlight bertanda `author: "Bongkar-Paper TA"` adalah alat bantu navigasi baca. Mahasiswa tetap wajib membaca ringkasan `Ringkasan_*.pdf` / `*_BONGKAR.pdf` untuk paper Tier 1, Tier 2 utama, dan `45_` sampai `51_` serta mencatat pemakaian PdfCraft/AI di Lampiran 2.

---

## Open Questions

Hanya **2 keputusan kecil** sebelum eksekusi dimulai (bila cocok dengan default, cukup balas `"gas default"`):

1. **Perlakuan berkas arsip `21_Synthesizrr` (28 hal., sudah dihapus dari `references.bib`):**
   - *(Rekomendasi)* **Lewati tanpa mengotori `highlighted/`** dan catat status `archived_skip` di log progres serta SOP, agar statistik PDF aktif = `50` (`13` selesai + `37` tersisa).
   - Opsi lain: beri 1 *stamp* `void` + 1 *sticky note* arsip di halaman 1 saja ke `referensi/highlighted/21_..._BONGKAR.pdf`.
2. **Perlakuan Batch 0 sampai 3 yang sudah selesai tetapi lebih tipis dari target lama (`01`, `08`, `15`, `03`, `26`, `06`):**
   - *(Rekomendasi)* **Tambalan QA minimum** dulu: tambah warna Ungu yang kosong di `41`, `07`, `09`, `12`, `23` dan tambah *sticky note* kedua di `12_Thome2022` (memenuhi syarat 5 warna + 2 *note* pada seluruh paper), tanpa membongkar ulang paper yang sudah rapi.
   - Opsi lain: lakukan *top-up* kepadatan penuh di `01_Gaur2023`, `08_Wen2026`, `15_Schweiger2025`, `03_Russell1980`, `26_Mariooryad2015`, dan `06_Eerola2026` sebelum masuk Batch 9.

---

## Peta arsitektur eksekusi (9 fase berurutan)

```mermaid
flowchart TD
    F1["Fase 1: SOP baru & perapian SSOT<br/>08-SOP + perbaiki drift 9 dokumen"] --> F2["Fase 2: Skrip QA & skema JSON v2<br/>validate_paper_highlights.py + migrasi log 0-3"]
    F2 --> F3["Fase 3: QA patch Batch 0-3<br/>Cek Ringkasan_15 + tambal Ungu/note"]
    F3 --> F4["Fase 4: Batch 9 (45-51)<br/>7 PDF baru 2024-2026 | 74 hal."]
    F4 --> F5["Fase 5: Batch 4 (22,13,31,14,24)<br/>5 PDF Tier 2 Transisi | 59 hal."]
    F5 --> F6["Fase 6: Batch 5 (25,34,33,27,16)<br/>5 PDF Tier 2 Konteks | 81 hal."]
    F6 --> F7["Fase 7: Batch 6 (29,30,40,44)<br/>4 PDF Standar/Regulasi/Buku | 369 hal. selektif"]
    F7 --> F8["Fase 8: Batch 7 (04,10,11,17,18,19,20,28)<br/>8 PDF Tier 3 MER | 121 hal."]
    F8 --> F9["Fase 9: Batch 8 (32,35,36,37,38,39,42,43)<br/>8 PDF Toolchain/Klasik | 99 hal. + audit akhir"]
```

**Catatan urutan:** Batch 9 (`45_` sampai `51_`) diletakkan **lebih dulu** tepat setelah Fase 3 karena ketujuh PDF tersebut adalah sumber `2024 sampai 2026` yang sudah aktif dikutip di `thesis.pdf` dan belum memiliki catatan Markdown di `04-Literatur-Review/Papers/`.

---

## Proposed Changes

### Komponen 1: Peraturan/SOP baru dan perbaikan *drift* di Obsidian + guardrail repo

#### Penempatan berkas aturan baru
Folder `07-panduan-ta/` dikhususkan bagi salinan resmi **Pedoman TA IF ITERA Changelog 1.2.0** (aturan prodi/kampus). Oleh karena itu, peraturan operasional pribadi ditempatkan di **`12-tutorial-catatan/`**, berdampingan langsung dengan [07-Tutorial-Bedah-Paper.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/12-tutorial-catatan/07-Tutorial-Bedah-Paper.md) dan [03-Tutorial-Review-Paper-dan-Matriks-Sintesis.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/12-tutorial-catatan/03-Tutorial-Review-Paper-dan-Matriks-Sintesis.md), lalu ditautkan dari `04-Literatur-Review/README.md`, `00-Index-Tutorial.md`, `Master-Dashboard.md`, `AGENTS.md`, dan `GEMINI.md`.

#### [NEW] `Catatan-Memori/Catatan-Memori-Logs/12-tutorial-catatan/08-SOP-Peraturan-Workflow-Bedah-Paper-dan-Highlight.md`
Menjadi **Single Source of Truth (SSOT)** seluruh aturan bedah paper dan highlight PDF, berisi 10 bagian baku:
1. **Ruang lingkup & SSOT direktori:** sumber PDF dan output highlight resmi hanya `referensi/` dan `referensi/highlighted/` (`*_BONGKAR.pdf`, `_logs/`, `_ringkasan/`). `audit_highlighted/` bersifat *read-only* sebagai arsip bukti. `proposal-penelitian-andryano-123140205/referensi/` tidak dipakai sebagai target highlight.
2. **Konvensi 5 warna & parameter wajib PdfCraft:**
   - Tabel warna + hex (`#FFE600` Kuning, `#66E07A` Hijau, `#5EB8FF` Biru, `#FF6B81` Merah/pink, `#B983FF` Ungu).
   - `author: "Bongkar-Paper TA"`, `opacity` transparan bawaan (tidak boleh warna gelap/pekat).
   - Format komentar wajib: `[KATEGORI | Step X] Inti catatan singkat (maks. 2 kalimat). -> Kaitan: Bab X.Y / Aksi / Red Flag.`
   - **2 *sticky note* wajib** (`type: "note"`): `Note Step 9` (Sintesis 3 Kalimat di hal. 1) dan `Note Step 10` (Gap 3 Lapis di hal. kesimpulan). *Pengecualian eksplisit:* hanya berlaku opsional untuk standar/regulasi/toolchain (`29_`, `30_`, `40_`, `32_`, `35_` sampai `39_`), **wajib 2 *note*** untuk semua artikel riset/tesis/survei.
3. **Batas minimum dan maksimum kepadatan per Tier (revisi realistis anti-merosot):**

| Tipe / Tier | Min. Highlight | Rentang ideal | Min. warna wajib | Sticky note wajib |
| :--- | :---: | :---: | :---: | :---: |
| **Tier 1 (Core Foundation / Tesis)** | `18` | `20 sampai 45` | **5/5** (termasuk min. 1 Ungu) | `2` (Step 9 & Step 10) |
| **Tier 2 (Methodological / Survey)** | `12` | `15 sampai 32` | **5/5** (termasuk min. 1 Ungu) | `2` (Step 9 & Step 10) |
| **Tier 3 (Contextual MER)** | `8` | `10 sampai 20` | **5/5** (min. 1 Ungu bila masuk `.bib`, min. 4/5 bila arsip konteks) | `2` (Step 9 & Step 10) |
| **Toolchain Python & Klasik (`32`, `35-39`, `42-43`)** | `8` | `8 sampai 15` | Min. **4/5** (Ungu disarankan untuk Bab 3.4) | `1 sampai 2` |
| **Standar / Regulasi (`29`, `30`, `40`)** | `15` | `18 sampai 30` | Min. **4/5** (Ungu wajib untuk pasal/ketentuan yang dipakai Bab 3.6) | `1 sampai 2` |
| **Buku Teks Tebal (`44` Lerch, 4 bab)** | `28` | `30 sampai 50` | **5/5** | `2` (hal. awal + akhir Bab 8) |

4. **Aturan anti-halusinasi & verifikasi primer (hasil insiden 28 Des 2026):**
   - Dilarang mengandalkan `jurnal as md/` atau ingatan AI untuk menulis angka/penulis/DOI; **wajib** `text_find` langsung di PDF asli.
   - Setiap klaim angka `Hijau` yang akan masuk Bab I sampai III wajib dicek kecocokan satuan, basis pembanding (mis. `50,6%` REMAST terhadap `TG-Muhamed`), domain model (mis. Belaref teks/wicara vs musik), dan status publikasi (preprint arXiv vs prosiding/jurnal).
   - Bila PDF adalah *scan* (0 karakter), wajib `ocr_recognize` (`ocrs`) dan periksa band `low` (`< 70`) lewat `ocr_words` sebelum mengutip angka.
5. **SOP operasional 7 langkah per PDF + protokol anti-gagal 2 kolom:**
   - Daftar perintah exact PdfCraft (`doc_open`, `doc_info`, `text_extract`, `text_find`, `comment_add`/`command_batch`, `render_preview`, `comment_list`, `comments_summarize`, `doc_save`, `doc_close`).
   - Wajib pecah frasa pencarian jadi 4 sampai 10 kata bila terjadi *line wrap* / pemenggalan kolom; wajib *spot-check* `render_preview` minimal 3 halaman (hal. 1, 1 hal. tabel/hasil, 1 hal. limitasi/kesimpulan).
   - Untuk PDF > 25 halaman atau > 10 MB (`19_`, `22_`, `29_`, `30_`, `40_`, `44_`), ekstrak teks per 5 sampai 8 halaman dan tutup dokumen segera setelah `doc_save`.
6. **Standar penamaan output & skema log JSON v2 (seragam untuk semua batch):**
   - Highlight: `referensi/highlighted/<nama_asli_tanpa_ext>_BONGKAR.pdf`
   - Ringkasan per paper: `referensi/highlighted/_ringkasan/Ringkasan_<No>_<PenulisTahun>.pdf` *(disesuaikan dengan praktik aktual yang sudah berjalan; bukan per batch).*
   - Log JSON per batch: `referensi/highlighted/_logs/batch_<N>_summary.json` memakai kunci kanonis baku:
   ```json
   {
     "schema_version": 2,
     "batch": "batch_9",
     "updated_at": "2026-12-30",
     "items": {
       "45_Wilkins2025": {
         "source_pdf": "45_artikel_2025_Controllable Embedding Transformation for Mood-Guided Music Retrieval.pdf",
         "output_pdf": "45_artikel_2025_Controllable Embedding Transformation for Mood-Guided Music Retrieval_BONGKAR.pdf",
         "summary_pdf": "Ringkasan_45_Wilkins2025.pdf",
         "citekey": "wilkins2025controllable",
         "tier": "tier-2",
         "doc_type": "paper",
         "pages": 5,
         "size_bytes": 0,
         "old_annotations": 0,
         "new_annotations": 16,
         "total_annotations": 16,
         "types": { "Highlight": 14, "Text": 2 },
         "colors": {
           "Kuning": 3,
           "Hijau": 4,
           "Biru": 4,
           "Merah/pink": 2,
           "Ungu": 1
         },
         "preview_pages_checked": [1, 3, 5],
         "ocr_used": false,
         "status": "pass",
         "notes_md": "04-Literatur-Review/Papers/02-Tier-2-Methodological-Benchmarks/45-Wilkins2025-Controllable-Mood-Retrieval.md"
       }
     }
   }
   ```
7. **Aturan sinkronisasi 4 titik wajib pasca-batch:** `Papers/*.md` -> `Matriks-Sintesis.md` -> `Spreadsheet-Studi-Literatur.md` -> `references.bib` (bila ada temuan metadata baru).
8. **Aturan kebaruan sitasi ganda:** rujuk eksplisit **Subbab 8.7 (≥ 70% dalam 3 tahun terakhir)** dan **Tabel 5.9 (≥ 50% dalam 5 tahun terakhir)** serta status konfirmasi **Q4** pada Bimbingan #2 (`02-Bank-Pertanyaan-Dosen.md`). Jangan mengklaim "70% terpenuhi" untuk keseluruhan `.bib` bila baru tercapai pada subset SOTA.
9. **Guardrail lisensi *Open Data* dan etika AI:** PDF komersial dilarang masuk rilis publik GitHub/Zenodo; highlight AI wajib dibaca dan diverifikasi mahasiswa serta dicatat di Lampiran 2.
10. **Checklist QA (DoD) otomatis & manual** merujuk ke `scripts/validate_paper_highlights.py`.

#### [MODIFY] `Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/Matriks-Sintesis.md`
- Ubah narasi lama `"21 literatur primer"` dan `"16 dari 21 paper (76.2%)"` menjadi **`51 PDF di referensi/ (45 aktif di .bib + 6 belum disitasi/arsip) dan 64 sitasi aktif di thesis.bbl`**.
- Cantumkan angka kebaruan aktual: `2022 sampai 2026 = 33/64 (51,6%, lulus Tabel 5.9)` dan `2024 sampai 2026 = 22/64 (34,4%, menunggu keputusan Q4)`.
- Koreksi seluruh klaim salah yang masih tersisa:
  - `Daikoku (2022)`: `r = 0.42–0.58` -> korelasi lemah `r < 0,2` (catat `Lee et al. 2021` untuk `r = 0,49–0,63`).
  - `Eerola (2026)`: hapus klaim *perceptual time lag 2–3 detik*, arahkan ke meta-analisis regresi (`Valence Max r = 0,669`, `Arousal Max r = 0,809`, 34 studi / 290 model); pindahkan *reaction lag* ke `Mariooryad & Busso (2015)`.
  - `Kang (2025)`: hapus klaim sudut polar `atan2`; ganti ke *multitask learning* + *knowledge distillation* lintas dataset kategorikal dan dimensional.
  - `Pyrovolakis (2022)`: hapus klaim *"atensi intro dan outro"*; ganti ke fakta PDF (*MoodyLyrics* 4 kelas diskrit, rata-rata segmen 10 s).
  - `Divekar (2023)`: pindahkan ke catatan arsip (`dihapus dari references.bib`).
  - Perbaiki 3 citekey lama: `schweiger2025playlist` -> `schweiger2025impact`, `bontempelli2022flow` -> `bontempelli2022flowmoods`, `eerola2026meta` -> `eerola2026metaanalysis`.
- Tambahkan baris baru untuk `26`, `41`, dan `45_` sampai `51_` (serta tautan ke `08-SOP-Peraturan-Workflow-Bedah-Paper-dan-Highlight`).

#### [MODIFY] `Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/README.md`
- Mutakhirkan hitungan `44 PDF / 47 sitasi` -> `51 PDF (45 aktif di .bib + 5 belum disitasi + 1 arsip 21_) / 64 sitasi aktif`.
- Tambahkan daftar `45_` sampai `51_` pada blok Tier yang relevan (dan rencana sinkron ke `Papers/`).
- Cantumkan tautan tegas ke `[[08-SOP-Peraturan-Workflow-Bedah-Paper-dan-Highlight]]` dan path output resmi `referensi/highlighted/`.

#### [MODIFY] `Catatan-Memori/Catatan-Memori-Logs/99-Templates/Template-Paper-Review.md`
- Upgrade dari format lama 4 seksi ke **Template 11 Langkah + Metadata Highlight 5 Warna**:
  - YAML: `title`, `author`, `year`, `venue`, `citekey`, `tier`, `doc_type`, `dataset`, `metode`, `gap_utama`, `highlight_status`, `highlight_pdf`, `tags: [literatur, paper-review]`.
  - Bagian Step 0 sampai Step 10, Checklist 8 *Red Flags*, ringkasan penanda 5 warna (`Kuning`, `Hijau`, `Biru`, `Merah/pink`, `Ungu`), dan tautan silang ke `[[Matriks-Sintesis]]`, `[[08-SOP-Peraturan-Workflow-Bedah-Paper-dan-Highlight]]`.

#### [MODIFY] `Catatan-Memori/Catatan-Memori-Logs/12-tutorial-catatan/00-Index-Tutorial.md`, `03-Tutorial-Review-Paper-dan-Matriks-Sintesis.md`, dan `07-Tutorial-Bedah-Paper.md`
- `00-Index-Tutorial.md`: tambahkan baris `08-SOP-Peraturan-Workflow-Bedah-Paper-dan-Highlight` pada diagram Mermaid dan tabel modul.
- `03-Tutorial-Review-Paper-dan-Matriks-Sintesis.md`: selaraskan YAML dan query Dataview dengan `Template-Paper-Review.md` baru, tambahkan catatan ganda rasio kebaruan (`70%` Subbab 8.7 vs `50%` Tabel 5.9 + Q4), tautkan ke `08-SOP`.
- `07-Tutorial-Bedah-Paper.md`: tambahkan kotak rujukan singkat ke `[[08-SOP-Peraturan-Workflow-Bedah-Paper-dan-Highlight]]` untuk aturan warna PdfCraft dan QA.

#### [MODIFY] `Catatan-Memori/Catatan-Memori-Logs/09-todolist/11-Task-Bedah-Paper-Referensi-Riset.md` dan `PLAN/PLAN-2026-12-28-02-plan-highlight-referensi-pdfcraft.md`
- `11-Task-Bedah-Paper-Referensi-Riset.md`: ubah cakupan historis `21/21` menjadi status arsip gelombang 1 lalu tambahkan tabel pelacakan penuh `51 PDF` (merujuk `08-SOP` dan `PLAN-2026-12-28-02`) serta perbaiki nama berkas target dengan prefix nomor folder.
- `PLAN-2026-12-28-02-plan-highlight-referensi-pdfcraft.md`: ganti semua path `highlighted_bongkar/` -> `highlighted/`, ubah `Ringkasan_Batch_<N>.pdf` -> `Ringkasan_<No>_<PenulisTahun>.pdf`, perbaiki hitung halaman Batch 4 (`69` -> `59 hal.`), Batch 5 (`77` -> `81 hal.`), Batch 7 (`126` -> `121 hal.`), tambahkan **Batch 9 (`45_` sampai `51_`, 74 hal.)**, dan rujuk `08-SOP` sebagai aturan operasional terbaru.

#### [MODIFY] `Catatan-Memori/Catatan-Memori-Logs/00-Dashboard/Master-Dashboard.md`, `AGENTS.md`, dan `GEMINI.md`
- `Master-Dashboard.md`: tambahkan tautan `[[08-SOP-Peraturan-Workflow-Bedah-Paper-dan-Highlight|SOP Bedah Paper & Highlight]]` di bagian Pusat Kendali.
- `AGENTS.md` & `GEMINI.md`:
  - Ganti `"Gaur & Donnelly 2020"` -> `"Gaur & Donnelly 2023/2024"`.
  - Tambahkan pengingat **SOP Bedah Paper** (`12-tutorial-catatan/08-SOP-...md`), path tunggal **`referensi/highlighted/`**, catatan ganda kebaruan (Subbab 8.7 vs Tabel 5.9), dan larangan unggah PDF berhak cipta ke repositori *Open Data*.

---

### Komponen 2: Skrip QA otomatis dan normalisasi skema JSON v2

#### [NEW] `scripts/validate_paper_highlights.py`
Skrip Python murni (hanya `stdlib`: `json`, `pathlib`, `re`, `argparse`, `sys`, plus opsi opsional `pypdf` untuk menghitung halaman dan membaca jumlah anotasi aktual di `*_BONGKAR.pdf`).

Fitur utama:
1. **Validasi 1:1** antara 51 PDF di `referensi/`, berkas `*_BONGKAR.pdf` di `referensi/highlighted/`, berkas `Ringkasan_*.pdf` di `referensi/highlighted/_ringkasan/`, catatan `Papers/*.md`, dan `proposal-penelitian-andryano-123140205/references.bib` (hanya *read-only* pada `.bib`).
2. **Validasi skema JSON v2** untuk semua `referensi/highlighted/_logs/batch_*_summary.json` (tolak kunci warna tidak kanonis seperti `"Merah/pink (kritis)"`).
3. **Validasi aturan warna dan kepadatan per Tier** sesuai tabel `08-SOP`:
   - cek jumlah minimum highlight per Tier,
   - cek kelengkapan warna wajib (peringatan/gagal bila `Ungu == 0` pada Tier 1/2/3 aktif),
   - cek `Text >= 2` (Step 9 dan Step 10) untuk paper riset/tesis/survei.
4. **Deteksi anomali ukuran** (`Ringkasan_*.pdf > 50 KB` atau `0 byte`, `*_BONGKAR.pdf < source_pdf` terlalu jauh).
5. **Mode `--markdown-report`** untuk mencetak tabel status 51 PDF yang siap ditempel ke `08-SOP` atau `11-Task`.

```text
Contoh pemakaian:
python scripts/validate_paper_highlights.py
python scripts/validate_paper_highlights.py --batch batch_9
python scripts/validate_paper_highlights.py --strict --markdown-report
```

#### [MODIFY] `referensi/highlighted/_logs/batch_0_summary.json` sampai `batch_3_summary.json`
- Migrasikan keempat file log lama ke **skema JSON v2** (seragamkan nama warna `"Merah/pink"`, `"Kuning"`, `"Hijau"`, `"Biru"`, `"Ungu"`, lengkapi `source_pdf`, `output_pdf`, `summary_pdf`, `citekey`, `tier`, `pages`, `size_bytes`, `old_annotations`, `new_annotations`, `total_annotations`, `notes_md`, `status`).

---

### Komponen 3: Inspeksi anomali dan QA patch Batch 0 sampai 3

1. **Inspeksi `Ringkasan_15_Schweiger2025.pdf` (258.813 byte):** panggil `doc_open` + `tool_call(name="doc_audit_space", arguments={"doc": ...})` di PdfCraft untuk memastikan besarnya file murni karena *font subset* (sudah terkonfirmasi 2 halaman, 0 gambar/XObject). Bila ada konten berlebih, regenerasi dari `15_..._BONGKAR.pdf` dengan `comments_summarize(sort="page")`.
2. **Tambalan QA pada 5 PDF Batch 2 sampai 3 (sesuai Open Question #2 default):**
   - `41_Soleymani2013`: tambah minimal 1 highlight **Ungu** (kaitan korpus pendahulu DEAM di Bab 3.2).
   - `07_Li2024_MERT`: tambah minimal 1 highlight **Ungu** (kaitan tolok ukur *foundation model* vs Librosa di Bab 2.1.3).
   - `09_Kang2025`: tambah minimal 1 highlight **Ungu** (kaitan unifikasi dimensional-kategorikal di Bab 2.1.1).
   - `12_Thome2022`: tambah minimal 1 highlight **Ungu** (kaitan jarak akustik pada reranking Bab 2.1.5) **dan** tambah *sticky note* kedua (lengkap Step 9 dan Step 10).
   - `23_Belaref2026`: tambah minimal 1 highlight **Ungu** (kaitan batas domain teks/wicara vs musik di Bab 2.1.1 dan Tabel 2.1).
   - Regenerasi `Ringkasan_*.pdf` dan perbarui `batch_2_summary.json` / `batch_3_summary.json` setelah `render_preview`.

---

### Komponen 4: Eksekusi highlight seluruh sisa PDF di `referensi/` (Batch 9 + Batch 4 sampai 8)

Seluruh **37 PDF aktif (803 halaman)** sudah terverifikasi memiliki teks tertanam (*searchable*, `0` perlu OCR tambahan).

#### Fase 4 — Batch 9: 7 PDF baru `2024 sampai 2026` (7 PDF | 74 hal. | Prioritas Tertinggi)

| No. | Berkas ringkas | Hal. | Citekey `.bib` | Tier | Target hl + note | Fokus bedah utama |
| :---: | :--- | :---: | :--- | :---: | :---: | :--- |
| `45` | Wilkins et al. (2025) Controllable Embedding | 5 | `wilkins2025controllable` | Tier 2 | 14 sampai 20 + 2 | Transformasi *embedding* mood-guided, P@1 `0,83` MTG-Jamendo / `0,96` korpus besar, batas komputasi. |
| `46` | Zeng et al. (2026) Mood-Aware Music Rec | 13 | `zeng2026moodaware` | Tier 2 | 16 sampai 24 + 2 | Integrasi sinyal afektif ke ranking, studi buta `2,67 -> 3,59` (`27` pasang, `p≈0,01`), audit desain uji. |
| `47` | Zhang et al. (2025) Personalized Dynamic MER | 9 | `zhang2025personalized` | Tier 2 | 16 sampai 24 + 2 | *Dual-scale attention meta-learning* (AAAI-25), DEAM Arousal PCC `0,675` vs Valence `0,221`. |
| `48` | Dai et al. (2026) Predicting V-A via LLM ICL | 5 | `dai2026predicting` | Tier 2 | 14 sampai 20 + 2 | DEAM base `R²_V=0,542 / R²_A=0,529`, generalisasi MER60 (`-0,127 -> 0,354 sampai 0,427`), risiko *prompt sensitivity*. |
| `49` | Deldjoo et al. (2024) Content-driven Rec Survey | 29 | `deldjoo2024content` | Tier 2 | 20 sampai 30 + 2 | Tinjauan 55 artikel (*onion model* 5 lapis), 6 tantangan termasuk *sequence rec* dan *context-awareness*. |
| `50` | Tran et al. (2025) Beyond the Past (REACTA) | 6 | `tran2025beyond` | Tier 2 | 14 sampai 20 + 2 | ACM RecSys '25, audio + memori manusia, katalog 50.000 trek, `NDCG_Exp = 3,30%`. |
| `51` | Delcluze et al. (2025) Text2Playlist Deezer | 7 | `delcluze2025text2playlist` | Tier 2 | 14 sampai 20 + 2 | Produksi Deezer (`5% -> 20%` trafik), retensi playlist sistem `45%` vs manual `27%`. |

#### Fase 5 — Batch 4: Tier 2 Transisi & Evaluasi Manusia (5 PDF | 59 hal.)

| No. | Berkas ringkas | Hal. | Citekey `.bib` | Status awal | Target hl + note | Fokus bedah utama |
| :---: | :--- | :---: | :--- | :--- | :---: | :--- |
| `22` | Wang et al. (2025) REMAST (15,1 MB) | 15 | `wang2025remast` | `AUDIT` (4 hl) | 20 sampai 32 + 2 | Setting #1–#3, CEC `7,51 -> 3,71` (`50,6%` vs `TG-Muhamed`), *softness* `3,79/5,00`, ekstrak bertahap 5 hal./call. |
| `13` | Daikoku et al. (2022) Human vs Auto Similarity | 7 | `daikoku2022agreement` | `AUDIT` (3 hl) | 15 sampai 24 + 2 | 8 penulis (`Taiki Shimizono`), korelasi `r < 0,2` (30 lagu tradisional, 62 partisipan), Kappa antarmanusia. |
| `31` | Lee et al. (2021) Cross-Cultural Mood | 8 | `lee2021crosscultural` | Bersih | 15 sampai 24 + 2 | Bukti primer `r = 0,49 sampai 0,63` lintas budaya (USA, Brasil, Korea). |
| `14` | Tomasi et al. (2023) Playlist via RL | 10 | `tomasi2023automatic` | Bersih | 15 sampai 24 + 2 | Simulasi RL, beban komputasi vs KNN, metrik evaluasi sekuensial. |
| `24` | Meyes et al. (2019) Ablation Studies in ANN | 19 | `meyes2019ablation` | Bersih | 16 sampai 26 + 2 | Protokol uji ablasi modular untuk Bab 3.5.5. |

#### Fase 6 — Batch 5: Tier 2 Konteks Playlist, Skip, Survey & PCA (5 PDF | 81 hal.)

| No. | Berkas ringkas | Hal. | Citekey `.bib` | Target hl + note | Fokus bedah utama |
| :---: | :--- | :---: | :--- | :---: | :--- |
| `25` | Bendada et al. (2023) Scalable Continuation | 11 | `bendada2023scalable` | 15 sampai 24 + 2 | *Two-stage* (*candidate retrieval* + *reranking*). |
| `34` | Montecchio et al. (2020) Skipping Behavior | 16 | `montecchio2020skipping` | 16 sampai 26 + 2 | Bukti primer perilaku *skip* terkait struktur/transisi musik. |
| `33` | Liyanarachchi et al. (2025) Survey Multimodal MER | 26 | `liyanarachchi2025survey` | 20 sampai 30 + 2 | Taksonomi SOTA 2025, perbandingan fitur/dataset, tantangan terbuka. |
| `27` | Jolliffe & Cadima (2016) PCA Review | 16 | `jolliffe2016principal` | 14 sampai 22 + 2 | Dasar matematis reduksi 12 dimensi fitur (Bab 3.3.2 & 3.4). |
| `16` | Cardoso & Voigt (2011) MOODetector | 12 | `cardoso2011moodetector` | 12 sampai 20 + 2 | Prototipe awal interpolasi mood & kelemahan transisi diskrit. |

#### Fase 7 — Batch 6: Standar Uji Dengar, Regulasi & Buku Teks Selektif (4 PDF | 369 hal.)

| No. | Berkas ringkas | Hal. | Citekey `.bib` | Target hl + note | Cakupan selektif |
| :---: | :--- | :---: | :--- | :---: | :--- |
| `29` | ITU-R BS.1116-3 (2015) | 32 | `itur2015bs1116` | 18 sampai 28 + 1–2 | *Double-blind*, §8.4 (`L_ref = 78 ± 0,25 dBA` loudspeaker vs headphone loudness match), panelis, ruang uji, statistik. |
| `30` | ITU-R BS.1534-3 (2015) MUSHRA | 36 | *(belum di `.bib`)* | 15 sampai 22 + 1–2 | *Hidden reference/anchor*, perbandingan mengapa Bab III memilih BS.1116-3 / *blind A/B*. |
| `40` | UU RI No. 27 Tahun 2022 PDP | 42 | `uu272022pdp` | 16 sampai 24 + 1–2 | Pasal 1, 4 (data pribadi), 5–15 (hak subjek), 16, 20–22 (*informed consent*), 35, 39, 44 (keamanan & anonimisasi). |
| `44` | Lerch (2012) Audio Content Analysis (Ed. 1) | 259 | *(belum di `.bib`)* | 30 sampai 48 + 2 | **Bab 3, 5, 6, 8 saja** (MFCC/spektral, chroma/key, tempo/beat, genre/similarity/mood). |

#### Fase 8 — Batch 7: Tier 3 Kontekstual MER (8 PDF | 121 hal.)

| No. | Berkas ringkas | Hal. | Citekey `.bib` | Status awal | Target hl + note | Fokus bedah utama |
| :---: | :--- | :---: | :--- | :--- | :---: | :--- |
| `04` | Delbouys et al. (2018) Audio & Lyrics DNN | 6 | `delbouys2018mood` | Bersih | 10 sampai 16 + 2 | Korpus DMDD 18.644 lagu, fusi audio-lirik, V vs A. |
| `10` | Liu et al. (2024) LLM Label Alignment | 12 | `liu2024leveraging` | Bersih | 10 sampai 18 + 2 | Penyelarasan label lintas dataset & *zero-shot*. |
| `11` | Pyrovolakis et al. (2022) Multimodal Mood | 23 | `pyrovolakis2022multimodal` | `AUDIT` (3 hl) | 12 sampai 18 + 2 | 4 kelas diskrit MoodyLyrics (klip 10 s), audit tanpa klaim `15%–35%`. |
| `17` | Defferrard et al. (2017) FMA Dataset | 8 | `defferrard2017fma` | Bersih | 10 sampai 16 + 2 | Struktur korpus FMA sebagai sumber audio DEAM. |
| `18` | Yang et al. (2007) Role of Individuality | 9 | `yang2007music` | Bersih | 10 sampai 16 + 2 | Subjektivitas & individualitas persepsi emosi musik. |
| `19` | Sun (2025) HuBERT Transformer MER | 47 | `sun2025feature` | Bersih | 14 sampai 22 + 2 | Status DOI Nature Sci. Rep., fitur HuBERT vs tradisional; ekstrak 8 hal./call. |
| `20` | Abdalla et al. (2024) Emotion Manipulation | 9 | `abdalla2024emotion` | Bersih | 10 sampai 16 + 2 | Verifikasi penulis `Răzvan Andonie` & arXiv `2406.08623`, antarmuka visual. |
| `28` | Brost et al. (2019) MSSD Spotify | 7 | *(belum di `.bib`)* | Bersih | 8 sampai 14 + 2 | Karakteristik sesi streaming & sinyal *skip*. |

#### Fase 9 — Batch 8: Tier 3 Toolchain Python & Fitur Klasik (8 PDF | 99 hal.) + Penutupan

| No. | Berkas ringkas | Hal. | Citekey `.bib` | Target hl + note | Fokus bedah utama |
| :---: | :--- | :---: | :--- | :---: | :--- |
| `32` | McFee et al. (2015) librosa | 7 | `mcfee2015librosa` | 9 sampai 14 + 1–2 | API ekstraksi fitur audio Python & STFT/MFCC/chroma. |
| `35` | Harris et al. (2020) NumPy | 19 | `harris2020array` | 8 sampai 12 + 1–2 | Model array/vektorisasi numerik fondasi pipeline. |
| `36` | McKinney (2010) pandas | 6 | `mckinney2010data` | 8 sampai 12 + 1–2 | DataFrame & operasi deret waktu 2 Hz. |
| `37` | Paszke et al. (2019) PyTorch | 12 | `paszke2019pytorch` | 8 sampai 12 + 1–2 | Eksekusi tensor, autograd, akselerasi GPU. |
| `38` | Virtanen et al. (2020) SciPy 1.0 | 22 | `virtanen2020scipy` | 9 sampai 14 + 1–2 | Modul statistik (Wilcoxon, Spearman) & pemrosesan sinyal. |
| `39` | Pedregosa et al. (2011) scikit-learn | 6 | `pedregosa2011scikit` | 9 sampai 14 + 1–2 | API KNN, PCA, evaluasi, dan standarisasi fitur. |
| `42` | Logan (2000) MFCC Music Modeling | 13 | *(belum di `.bib`)* | 10 sampai 15 + 1–2 | Justifikasi MFCC timbre musik & batas mel-scale. |
| `43` | Scheirer (1998) Tempo & Beat Analysis | 14 | *(belum di `.bib`)* | 10 sampai 15 + 1–2 | Definisi ekstraksi tempo & *beat tracking*. |

*(Di luar hitung aktif: `21_Divekar2023` 28 hal. mengikuti keputusan Open Question #1.)*

---

### Komponen 5: Sinkronisasi catatan `04-Literatur-Review/Papers/` (setelah tiap batch)

- #### [NEW] 7 catatan review baru untuk PDF `45_` sampai `51_` (memakai `Template-Paper-Review.md` baru):
  - `02-Tier-2-Methodological-Benchmarks/45-Wilkins2025-Controllable-Mood-Retrieval.md`
  - `02-Tier-2-Methodological-Benchmarks/46-Zeng2026-Mood-Aware-Music-Recommendation.md`
  - `02-Tier-2-Methodological-Benchmarks/47-Zhang2025-Personalized-Dynamic-MER.md`
  - `02-Tier-2-Methodological-Benchmarks/48-Dai2026-Predicting-VA-LLM-ICL.md`
  - `02-Tier-2-Methodological-Benchmarks/49-Deldjoo2024-Content-Driven-Music-Rec-Survey.md`
  - `02-Tier-2-Methodological-Benchmarks/50-Tran2025-REACTA-Sequential-Music-Rec.md`
  - `02-Tier-2-Methodological-Benchmarks/51-Delcluze2025-Text2Playlist-Deezer.md`
- #### [MODIFY] Pembaruan status highlight (`highlight_status`, `highlight_pdf`, dan temuan baru terverifikasi) pada catatan `Papers/*.md` untuk seluruh PDF Batch 0 sampai 8 (termasuk mengoreksi `01-Gaur2023`, `11-Daikoku2022`, `16-Pyrovolakis2022`, `20-Abdalla2024`, dan `22-Wang2024` bila masih memuat detail pra-audit).
- **Catatan indeks:** `04-Literatur-Review/Papers/` bertambah dari `46` menjadi **`53` berkas Markdown** (`51` PDF + `00a`/`00b`).

---

## Verification Plan

### Automated Checks
1. **Validator highlight & sinkronisasi 51 PDF (dijalankan setelah setiap batch dan pada penutupan Fase 9):**
   ```powershell
   python scripts/validate_paper_highlights.py --strict --markdown-report
   ```
   Target lulus:
   - `50/50` PDF aktif memiliki `*_BONGKAR.pdf` dan `Ringkasan_*.pdf` di `referensi/highlighted/` (`21_` sesuai keputusan Q1).
   - `0` pelanggaran skema JSON v2 di `referensi/highlighted/_logs/batch_*_summary.json`.
   - `0` kekurangan warna wajib atau *sticky note* wajib menurut tabel Tier `08-SOP`.
   - `0` ketidaksesuaian jumlah antara `referensi/`, `Papers/*.md` (`53` berkas), dan pemetaan `citekey` `references.bib` (`45` PDF aktif).
   - `proposal-penelitian-andryano-123140205/referensi/` terverifikasi **tidak berubah** (cek timestamp / jumlah file tetap).
2. **Audit regresi klaim basi di seluruh Obsidian & guardrail:**
   ```powershell
   Select-String -Path "Catatan-Memori\Catatan-Memori-Logs\04-Literatur-Review\*.md","Catatan-Memori\Catatan-Memori-Logs\12-tutorial-catatan\*.md","Catatan-Memori\Catatan-Memori-Logs\09-todolist\11-Task-Bedah-Paper-Referensi-Riset.md","AGENTS.md","GEMINI.md" -Pattern "highlighted_bongkar|Gaur & Donnelly 2020|0\.42-0\.58|0,42 hingga 0,58|time lag 2|schweiger2025playlist|bontempelli2022flow\b|eerola2026meta\b"
   ```
   Target lulus: **0 kemunculan aktif** (kecuali baris riwayat koreksi yang secara eksplisit dilabeli *"klaim lama yang dihapus"*).
3. **Audit kualitas visual dan *faux redaction* sampel PdfCraft:**
   - `render_preview` minimal **3 halaman per PDF** selama eksekusi tiap batch.
   - Uji sampel `doc_audit_redactions` pada 3 berkas acak (`45_`, `22_`, `44_`) untuk memastikan highlight tidak menutupi teks sebagai redaksi semu.
4. **Cek konsistensi `08-SOP` dan tautan Obsidian:** pastikan seluruh wikilink baru (`[[08-SOP-Peraturan-Workflow-Bedah-Paper-dan-Highlight]]`) valid tanpa *broken link* dan perubahan `Catatan-Memori-Logs` ter-commit bersih lewat Git vault.

### Manual Verification
- Pengguna membuka sampel 3 sampai 5 `*_BONGKAR.pdf` (mis. `46_Zeng2026`, `22_Wang2025`, `40_UU27`, `44_Lerch2012`) di PDF viewer untuk memastikan keterbacaan warna, ketepatan blok di PDF 2 kolom, dan tampilan *sticky note*.
- Pengguna membaca `Ringkasan_*.pdf` minimal untuk paper Tier 1 dan Batch 9 (`45_` sampai `51_`) guna persiapan Bimbingan #2 (**Rabu, 6 Jan 2027**) dan tanya jawab Sempro.
- Pastikan keputusan rasio kebaruan (`70%` Subbab 8.7 vs `50%` Tabel 5.9) tetap dikonfirmasi ke Pak Hafiz melalui **Q4** di `02-Bank-Pertanyaan-Dosen.md`.

---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
