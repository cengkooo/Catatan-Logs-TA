---
title: "Rencana Induk Highlight 44 PDF Referensi dengan MCP PdfCraft dan Framework Bedah Paper 11 Langkah"
type: plan
date: 2026-12-28
time_wib: "18:32"
status: completed
category: referensi-audit
topic: "Highlight 44 PDF Referensi via PdfCraft"
conversation_id: c272900f-0006-463c-8938-abb96569cc6d
source_artifact: "c272900f-0006-463c-8938-abb96569cc6d/plan_highlight_referensi_pdfcraft.md"
daily_log: "[[2026-12-28]]"
prompt_history: "[[Prompt-2026-12-28]]"
related_todolist:
  - "[[11-Task-Bedah-Paper-Referensi-Riset]]"
  - "[[17-PLAN-FIX-REFERENCES]]"
related_folders:
  - "Catatan-Memori/Catatan-Memori-Logs/"
  - "Catatan-Memori/Catatan-Memori-Logs/09-todolist/"
  - "Catatan-Memori/Catatan-Memori-Logs/12-tutorial-catatan/"
  - "Eksperimen/"
  - "referensi/"
  - "referensi/XX_/"
  - "referensi/highlighted/"
  - "referensi/jurnal as md/"
related_files:
  - "Catatan-Memori/Catatan-Memori-Logs/09-todolist/17-PLAN-FIX-REFERENCES.md"
  - "Catatan-Memori/Catatan-Memori-Logs/12-tutorial-catatan/07-Tutorial-Bedah-Paper.md"
  - "Catatan-Memori/Catatan-Memori-Logs/12-tutorial-catatan/08-SOP-Peraturan-Workflow-Bedah-Paper-dan-Highlight.md"
  - "scripts/validate_paper_highlights.py"
tags:
  - todolist
  - plan-artifact
  - referensi-audit
  - status/completed
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-12-28, 18:32 WIB
> - **Topik Sesi:** Highlight 44 PDF Referensi via PdfCraft
> - **Status:** Selesai (`50/50` PDF aktif lulus highlight; `40_` diganti naskah resmi & di-highlight ulang 30 Des 2026; `21_` = `archived_skip`)
> - **Sumber Artefak:** `c272900f-0006-463c-8938-abb96569cc6d/plan_highlight_referensi_pdfcraft.md`
> - **Log Harian:** Daily Log: [[2026-12-28]] | Prompt History: [[Prompt-2026-12-28]]
> - **Catatan 09-todolist Terkait:** [[11-Task-Bedah-Paper-Referensi-Riset]], [[17-PLAN-FIX-REFERENCES]]
> - **Folder Terkait:** `Catatan-Memori/Catatan-Memori-Logs/`, `Catatan-Memori/Catatan-Memori-Logs/09-todolist/`, `Catatan-Memori/Catatan-Memori-Logs/12-tutorial-catatan/`, `Eksperimen/`, `referensi/`, `referensi/XX_/`, `referensi/highlighted/`, `referensi/jurnal as md/`
> - **Berkas Terkait:** `Catatan-Memori/Catatan-Memori-Logs/09-todolist/17-PLAN-FIX-REFERENCES.md`, `Catatan-Memori/Catatan-Memori-Logs/12-tutorial-catatan/07-Tutorial-Bedah-Paper.md`, `Catatan-Memori/Catatan-Memori-Logs/12-tutorial-catatan/08-SOP-Peraturan-Workflow-Bedah-Paper-dan-Highlight.md`, `referensi/highlighted/_ringkasan/Ringkasan_<No>_<PenulisTahun>.pdf`, `scripts/validate_paper_highlights.py`
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Rencana Induk Highlight 44 PDF Referensi dengan MCP PdfCraft dan Framework Bedah Paper 11 Langkah

Rencana ini mengatur penandaan (highlight) dan anotasi terstruktur untuk seluruh **44 berkas PDF (1.015 halaman)** di [referensi](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/referensi) dengan **MCP PdfCraft**. Setiap penandaan mengacu pada dua aturan baku: skema 5 warna yang Anda tetapkan dan protokol audit forensik 11 langkah (Step 0 sampai Step 10) pada [07-Tutorial-Bedah-Paper.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/12-tutorial-catatan/07-Tutorial-Bedah-Paper.md).

---

## 1. Hasil Audit Awal Inventaris PDF

Pemeriksaan langsung pada `referensi/`, `referensi/audit_highlighted/`, `04-Literatur-Review/`, dan engine OCR PdfCraft menemukan enam fakta operasional yang menentukan desain eksekusi:

| Temuan Audit | Data Aktual | Dampak pada Rencana |
| :--- | :--- | :--- |
| **Total korpus** | **44 berkas PDF**, **1.015 halaman** | Dijalankan bertahap dalam **9 batch** berbasis Tier agar kualitas anotasi dan kontrol memori tetap terjaga. |
| **PDF scan tanpa teks** | `03_artikel_1980_A Circumplex Model of Affect.pdf` (**18 hal.**, 0 karakter; file `.md` transkripsi hanya 18 byte) | Wajib jalankan OCR dulu memakai `ocr_recognize` (engine bawaan **`ocrs` bahasa Inggris terkonfirmasi `available: true`** di mesin ini) sebelum memakai `comment_add` berbasis `find`. |
| **Buku teks tebal** | `44_buku_2012_An Introduction to Audio Content Analysis...pdf` (**259 hal.**, edisi 1 tahun 2012, teks aktif di halaman isi) | Highlight selektif hanya pada **4 bab relevan** (Bab 3, 5, 6, 8) sesuai [44-Lerch2012-Audio-Content-Analysis.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/Papers/02-Tier-2-Methodological-Benchmarks/44-Lerch2012-Audio-Content-Analysis.md). |
| **Highlight lama di PDF asli** | `02_artikel_2017_Developing a Benchmark...pdf` sudah berisi **6 highlight kuning**; 43 PDF asli lainnya **0 highlight** | Salin dan simpan seluruh hasil ke folder output terpisah agar PDF asli tetap bersih dan utuh. |
| **Folder `audit_highlighted/`** | 6 berkas (`02`: 8, `11`: 3, `13`: 3, `15`: 5, `22`: 4, `23`: 4; total **27 highlight** dengan `author: "Audit TA"`) | Dijadikan bahan rujukan klaim audit saat membedah keenam paper itu, **bukan ditimpa**. |
| **Arsip / beda penomoran** | `21_artikel_2023_Synthesizrr...pdf` (28 hal.) ditandai **arsip / dihapus dari `references.bib`**; nomor file `referensi/` berbeda dari nomor file di `04-Literatur-Review/Papers/` untuk beberapa paper | `21` masuk opsi lewati/arsip; tabel katalog Bagian 5 memuat padanan 1-ke-1 agar tidak terjadi salah rujuk. |

> [!NOTE] Status Transkripsi Markdown Pendamping
> Folder `referensi/jurnal as md/` memuat transkripsi untuk berkas `01` sampai `21` (kecuali `03` yang kosong karena scan). Transkripsi boleh dipakai untuk pemetaan cepat struktur paper, tetapi **setiap kutipan target wajib diverifikasi langsung pada PDF asli** lewat `text_find` sebelum di-highlight.

---

## 2. Aturan 5 Warna Highlight dan Spesifikasi MCP PdfCraft

### 2.1 Standar Warna dan Fungsi

Gunakan kode hex cerah/pastel agar teks hitam tetap tajam terbaca dan tidak terdeteksi sebagai *faux redaction* oleh `doc_audit_redactions` (jangan pakai warna gelap atau opacity tinggi yang menutup teks).

| Label | Kategori | Hex / Nama PdfCraft | Kapan Dipakai | Batas Kepadatan per Halaman Inti |
| :--- | :--- | :--- | :--- | :--- |
| 🟨 **Kuning** | **Inti** | `#FFE600` (`yellow`) | Klaim utama, ide pokok tiap bagian, hasil pokok abstrak, dan kesimpulan. **Uji baca kuning:** jika hanya bagian kuning dibaca, isi artikel tetap utuh dipahami. | Maks. 2 sampai 4 blok kalimat pendek |
| 🟩 **Hijau** | **Bukti** | `#66E07A` (`green`) | Angka eksperimen, metrik (`Smoothness`, `Evenness`, `CCC`, `r`, `α`, `p-value`), ukuran dataset, CI/SD, peningkatan performa, hasil *ablation*, dan angka korelasi. | Maks. 3 sampai 5 fragmen metrik/data |
| 🟦 **Biru** | **Metode dan istilah** | `#5EB8FF` (`blue`) | Definisi konsep, nama model/arsitektur, dataset, rumus/variabel kunci, hyperparameter, langkah metodologi, prosedur anotasi, protokol evaluasi, dan standar teknis. | Maks. 3 sampai 5 istilah/langkah saat pertama muncul |
| 🟥 **Merah/pink** | **Kritis** | `#FF6B81` (`pink`) | Limitasi tertulis maupun tersembunyi, *research gap*, asumsi lemah, *red flags* (data leakage, *single-run*, *strawman baseline*, *overclaim*), dan ketidaksesuaian dengan naskah TA. | Maks. 2 sampai 4 temuan kritis tajam |
| 🟪 **Ungu** | **Tindak lanjut** | `#B983FF` (`purple`) | Kalimat/tabel target sitasi ke Bab I sampai III, referensi primer baru yang perlu dicari (*citation trail*), *future work* penulis yang bisa diambil, dan ide desain/eksperimen TA sendiri. | Maks. 2 sampai 3 penanda tindak lanjut |

> [!TIP] Gunakan `author` dan `opacity` Seragam
> - Set `author: "Bongkar-Paper TA"` pada seluruh anotasi baru agar terpisah jelas dari highlight lama (`null` atau `"Audit TA"`).
> - Jika `comment_add` dipakai untuk `highlight`, biarkan `opacity` default yang transparan (uji dulu di Batch 0 Pilot melalui `render_preview` agar teks asli tetap terbaca bersih).

### 2.2 Format Komentar (`contents`) per Highlight

Setiap highlight wajib membawa catatan singkat di field `contents` agar bisa diekspor dan dicari lewat `comments_summarize` maupun `comment_list`:

```text
[KATEGORI | Step X] Inti catatan singkat (maks. 2 kalimat). -> Kaitan: Bab X.Y / Aksi / Red Flag.
```

Contoh konkret:
- `[INTI | Step 1] Model baseline memakai interpolasi linier 2D VA dan KNN dua tahap untuk transisi playlist. -> Kaitan: Bab 2.2 (baseline replikasi).`
- `[BUKTI | Step 6] Arousal Max mean r = 0,809 (95% CI [0,740; 0,860]) pada 34 studi / 290 model. -> Kaitan: koreksi klaim lama Bab 2.1.2 (144 studi).`
- `[METODE | Step 4] Anotasi dinamis DEAM 2 Hz (interval 0,5 s) membuang 15 detik pertama tiap klip 45 s. -> Kaitan: Bab 3.2.`
- `[KRITIS | Step 5] [RED FLAG: Data Leakage] Random frame split pada deret waktu lagu membocorkan informasi antar-frame. -> Kaitan: Bab 3.1.`
- `[TINDAK LANJUT | Step 8] Rujuk DOI 10.1109/TAFFC.2014.2334294 untuk bukti reaction lag anotator. -> Kaitan: PLAN-FIX-REFERENCES Fase 5.`

### 2.3 Konvensi Penyimpanan Non-Destruktif

- **Folder output resmi tunggal:** `referensi/highlighted/` (terpisah dari `referensi/*.pdf` asli dan `referensi/audit_highlighted/*_AUDIT.pdf`; salinan `proposal-penelitian-andryano-123140205/referensi/` tidak diubah oleh workflow ini).
- **Nama file output:** `<nama_asli_tanpa_ext>_BONGKAR.pdf` (contoh: `01_artikel_2023_Mood-Dynamic Playlist..._BONGKAR.pdf`).
- **Laporan ringkasan per PDF:** gunakan `comments_summarize(sort="page")` ke `referensi/highlighted/_ringkasan/Ringkasan_<No>_<PenulisTahun>.pdf`.
- **Log indeks terstruktur skema v2:** simpan di `referensi/highlighted/_logs/batch_<N>_summary.json` sesuai [[08-SOP-Peraturan-Workflow-Bedah-Paper-dan-Highlight]] dan validasi dengan `scripts/validate_paper_highlights.py`.

---

## 3. Pemetaan Framework Bedah Paper 11 Langkah ke 5 Warna

Pemetaan berikut menyatukan [07-Tutorial-Bedah-Paper.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/12-tutorial-catatan/07-Tutorial-Bedah-Paper.md) dengan aturan 5 warna agar setiap langkah bedah menghasilkan jejak visual yang konsisten di dalam PDF:

| Step | Bagian PDF Target | Warna Utama | Warna Pendukung | Apa yang Di-highlight |
| :--- | :--- | :--- | :--- | :--- |
| **Step 0: Metadata & Konteks** | Header hal. 1, footnote, DOI, status preprint/jurnal | 🟦 Biru | 🟥 Merah/pink (jika masih preprint / venue lemah) | Judul, penulis, afiliasi, tahun, venue, DOI/arXiv ID. (Juga penangkal salah sitasi seperti kasus `wen2026`, `belaref2026`, `schweiger2025`.) |
| **Step 1: Abstrak (5 Komponen)** | Abstract hal. 1 | 🟨 Kuning | 🟩 Hijau (angka hasil), 🟥 Merah/pink (bila tanpa angka / *Red Flag*) | 1 konteks/urgensi, 2 gap klaim, 3 metode usulan, 4 metrik numerik konkret, 5 implikasi praktis. |
| **Step 2: Pendahuluan** | Introduction | 🟨 Kuning | 🟥 Merah/pink (*gap statement* meragukan), 🟪 Ungu (calon sitasi Bab I) | Rumusan masalah riil, motivasi streaming, klaim gap penulis, dan daftar kontribusi utama. |
| **Step 3: Related Work** | Literature Review / Background | 🟦 Biru | 🟥 Merah/pink (*citation gap*), 🟪 Ungu (paper seminal yang perlu diburu) | Taksonomi pendekatan terdahulu, posisi paper pembanding, dan paper kunci yang dilewati penulis. |
| **Step 4: Metodologi** | Method / Approach / Formulation | 🟦 Biru | 🟨 Kuning (intuisi inti metode), 🟥 Merah/pink (asumsi rapuh / tanpa kompleksitas) | Input-output, persamaan/fungsi objektif, arsitektur, dataset, hyperparameter, pembeda komponen baru vs pinjaman, Big-O/latensi. |
| **Step 5: Setup Eksperimen** | Experiments / Evaluation Setup | 🟦 Biru | 🟩 Hijau (ukuran/distribusi data), 🟥 Merah/pink (*leakage* / *strawman* / *single-run*) | Sumber data, durasi, aturan split (*song-disjoint* vs *random*), baseline pembanding, metrik, multi-seed/CI. |
| **Step 6: Hasil & Ablation** | Results / Tables / Analysis | 🟩 Hijau | 🟨 Kuning (temuan utama), 🟥 Merah/pink (*cherry-pick* / tanpa ablasi / *failure case*) | Tabel performa utama, *effect size*, *ablation study*, *error analysis*, dan uji generalisasi lintas dataset. |
| **Step 7: Diskusi & Limitasi** | Discussion / Limitations | 🟥 Merah/pink | 🟨 Kuning (implikasi), 🟪 Ungu (celah yang ditambal TA kita) | Limitasi tertulis vs limitasi tersembunyi, *threats to validity* (internal, eksternal, konstruks). |
| **Step 8: Kesimpulan & Future Work** | Conclusion / Future Work | 🟨 Kuning | 🟪 Ungu (*future work*), 🟥 Merah/pink (*overclaim*) | Kesimpulan yang terbukti data (audit *overclaim*) dan saran *future work* yang bisa jadi celah riset. |
| **Step 9: Sintesis 3 Kalimat** | Note di hal. 1 atau hal. akhir (`type: "note"`) | 🟨 Kuning (note ringkas) | 🟩 Hijau (bila perlu 1 angka bukti) | 1 *note* sticky di halaman pertama berisi: (1) fakta terbukti, (2) lompatan SOTA, (3) nilai praktis bagi TA. |
| **Step 10: Research Gap 3 Lapis** | Note di hal. kesimpulan (`type: "note"`) | 🟥 Merah/pink atau 🟪 Ungu (note) | — | 1 *note* sticky berisi: Lapis 1 (klaim penulis), Lapis 2 (temuan audit kritis), Lapis 3 (sintesis lintas paper matriks). |

### Radar 8 Red Flags (Otomatis 🟥 Merah/Pink + tag `[RED FLAG]`)
Setiap kali menemukan salah satu kondisi di bawah ini, wajib beri highlight Merah/pink (atau *sticky note* jika berupa **ketiadaan** informasi):
1. Hasil hanya 1 angka terbaik tanpa SD / multi-seed / CI.
2. Baseline lemah atau tidak di-tuning (*strawman*).
3. Tidak ada *ablation study* untuk menguji kontribusi komponen.
4. Evaluasi hanya pada 1 dataset kecil tanpa uji generalisasi.
5. *Random split* pada data beruntun (*time-series* / klip dari lagu atau artis sama).
6. Kode sumber atau dataset tertutup / tidak bisa direproduksi.
7. Kesimpulan melebihi bukti numerik (*overclaim*).
8. Metrik evaluasi tidak terhubung ke persepsi pendengar manusia riil.

---

## 4. Adaptasi Strategi untuk Dokumen Non-Paper

Tidak semua dari 44 berkas berbentuk artikel eksperimen ML. Gunakan adaptasi berikut agar highlight tetap tajam dan relevan:

| Jenis Dokumen | Berkas | Strategi Highlight yang Diadaptasi |
| :--- | :--- | :--- |
| **Skripsi / Tesis Panjang** | `01` (65 hal.) | Fokus bab Inti (Abstract, Bab I Problem, Bab III Metodologi Two-Stage KNN & Smoothness/Evenness, Bab IV Results/Tables, Bab V Limitations & Future Work). Lewati lampiran kode mentah kecuali bagian parameter/metrik. |
| **PDF Scan (Tanpa Teks)** | `03` (18 hal.) | Jalankan `ocr_recognize` (`ocrs`, Inggris) -> simpan versi OCR -> cek kualitas kata penting via `ocr_words` (flag kata *confidence* < 70) -> highlight teks OCR dengan `find` / `quads` untuk definisi model circumplex, 28 istilah afek, sumbu V-A, dan limitasi validitas. |
| **Standar Teknis Uji Dengar** | `29` (32 hal.), `30` (36 hal.) | Fokus pada bagian: ruang lingkup & definisi uji (*double-blind*, *triple-stimulus*), kriteria panelis/pendengar, peralatan headphone & kalibrasi level dB SPL, skala penilaian, analisis statistik, dan syarat kualitas lingkungan uji. |
| **Regulasi Hukum** | `40` UU 27/2022 PDP (42 hal.) | Tandai pasal relevan untuk *User Listening Study*: definisi data pribadi (Pasal 1, 4), prinsip pemrosesan & dasar hukum / *informed consent* (Pasal 16, 20 sampai 22), hak subjek data (Pasal 5 sampai 15), keamanan & anonimisasi/penghapusan data (Pasal 35, 39, 44). Lewati pasal kelembagaan/sanksi yang tak terkait riset. |
| **Buku Teks Tebal** | `44` Lerch 2012 (259 hal.) | Selektif 4 bab saja: **Bab 3** (*Instantaneous Features*: MFCC, spektral), **Bab 5** (*Tonal Analysis*: chroma, key), **Bab 6** (*Temporal Analysis*: tempo, beat), **Bab 8** (*Genre, Similarity, and Mood*). Tandai definisi (Biru), rumus/properti sinyal (Biru/Hijau), ide pokok (Kuning), batasan fitur (Merah/pink), calon kutipan Bab II/III (Ungu). |
| **Paper Toolchain / Pustaka Python** | `32`, `35` sampai `39` | Mode ringkas (8 sampai 15 highlight/paper): fokus ide pokok pustaka (Kuning), kapabilitas/modul utama yang dipakai TA (Biru), angka benchmark/skala adopsi (Hijau), batasan teknis (Merah/pink), dan referensi kutipan wajib di Bab 3.4 (Ungu). |
| **Dokumen Arsip** | `21` Synthesizrr (28 hal.) | Rekomendasi: **lewati (tidak di-highlight)** karena sudah dihapus dari `references.bib` pada [17-PLAN-FIX-REFERENCES.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/09-todolist/17-PLAN-FIX-REFERENCES.md). Jika Anda tetap ingin ditandai, beri 1 *stamp* `void`/`information only` atau 1 *note* arsip di hal. 1. |

---

## 5. Katalog Lengkap & Pembagian Batch (44 PDF / 1.015 Halaman)

### Ringkasan Gelombang Eksekusi (9 Batch)

```mermaid
flowchart LR
    B0["Batch 0: Pilot Kalibrasi (2 PDF | 27 hal.)"] --> B1["Batch 1: Tier 1 Inti A (3 PDF | 125 hal.)"]
    B1 --> B2["Batch 2: Tier 1 Inti B + OCR (3 PDF | 37 hal.)"]
    B2 --> B3["Batch 3: Tier 2 Audio & MER (5 PDF | 69 hal.)"]
    B3 --> B4["Batch 4: Tier 2 Transisi & Evaluasi (5 PDF | 69 hal.)"]
    B4 --> B5["Batch 5: Tier 2 Konteks & Metodologi (5 PDF | 77 hal.)"]
    B5 --> B6["Batch 6: Standar, Regulasi & Buku (4 PDF | 369 hal. selektif)"]
    B6 --> B7["Batch 7: Tier 3 Pendamping MER (8 PDF | 126 hal.)"]
    B7 --> B8["Batch 8: Tier 3 Toolchain & Fitur Klasik (8 PDF | 99 hal.)"]
```

*(Catatan: `21_Synthesizrr` 28 hal. dipisahkan sebagai arsip; 43 PDF aktif = 987 hal. total, dengan eksekusi selektif pada `44_Lerch 2012`.)*

---

### Batch 0: Pilot Kalibrasi Warna, Opacity & Workflow (2 PDF | 27 hal.)

Tujuan: memastikan tampilan 5 warna terbaca jelas lewat `render_preview`, memastikan *format* komentar rapi, dan menguji kecepatan eksekusi `command_batch` sebelum jalan penuh.

| No. PDF | Berkas / Ringkas | Hal. / Ukuran | Catatan `.md` Padanan | Status Awal | Kedalaman & Est. Highlight | Fokus Utama |
| :---: | :--- | :---: | :--- | :--- | :--- | :--- |
| `05` | Bontempelli et al. (2022) Flow Moods Deezer | 5 hal. / 627 KB | `Tier-1/06-Bontempelli2022...` | Bersih | Penuh 11 step (18 sampai 28) | Industri streaming, kategorikal vs dimensional, metrik retensi. |
| `02` | Aljanaki et al. (2017) DEAM Benchmark | 22 hal. / 4,0 MB | `Tier-1/02-Aljanaki2017...` | Asli punya 6 hl; `AUDIT` punya 8 hl | Penuh 11 step (35 sampai 55) | 1.802 klip, 2 Hz, offset 15 s, Cronbach α, beda EDA lokal vs data paper. |

---

### Batch 1: Tier 1 Inti A (3 PDF | 125 hal.)

| No. PDF | Berkas / Ringkas | Hal. / Ukuran | Catatan `.md` Padanan | Status Awal | Kedalaman & Est. Highlight | Fokus Utama |
| :---: | :--- | :---: | :--- | :--- | :--- | :--- |
| `01` | Gaur & Donnelly (2023) Mood-Dynamic KNN | 65 hal. / 1,1 MB | `Tier-1/01-Gaur2023...` | Bersih | Penuh 11 step (45 sampai 70) | Afiliasi Oregon State Univ., Two-Stage KNN, DMDD, Smoothness/Evenness, *boundary jump*. |
| `15` | Schweiger et al. (2025) Playlist Coherence | 43 hal. / 3,1 MB | `Tier-1/05-Schweiger2025...` | `AUDIT` punya 5 hl | Penuh 11 step (40 sampai 60) | 3 penulis (tanpa Eva Zangerle), DOI, 1 jt Spotify MPD, hapus klaim `skip rate 37%`. |
| `08` | Wen et al. (2026/file 2025) Leakage-Audited Arousal | 17 hal. / 475 KB | `Tier-1/04-Wen2025...` | Bersih | Penuh 11 step (30 sampai 45) | `arXiv:2610.23063v1`, metrik CCC, *song-disjoint split*, *response gap* 2 s. |

---

### Batch 2: Tier 1 Inti B + OCR Scan (3 PDF | 37 hal.)

| No. PDF | Berkas / Ringkas | Hal. / Ukuran | Catatan `.md` Padanan | Status Awal | Kedalaman & Est. Highlight | Fokus Utama |
| :---: | :--- | :---: | :--- | :--- | :--- | :--- |
| `03` | Russell (1980) Circumplex Model of Affect | 18 hal. / 3,4 MB | `Tier-1/03-Russell1980...` | **SCAN (0 teks)** | **OCR dulu** + Penuh 11 step (25 sampai 40) | Sumbu orthogonal V-A, 28 kata emosi, justifikasi ruang kontinu 2D. |
| `26` | Mariooryad & Busso (2015) Reaction Lag | 13 hal. / 3,6 MB | `Tier-1/26-Mariooryad2015...` | Bersih | Penuh 11 step (25 sampai 40) | Bukti primer *annotation reaction lag* (pengganti salah sitasi ke `eerola2026`). |
| `41` | Soleymani et al. (2013) 1000 Songs (EmoMusic) | 6 hal. / 180 KB | `Tier-1/41-Soleymani2013...` | Bersih | Penuh 11 step (18 sampai 28) | Fondasi korpus pendahulu DEAM, protokol anotasi dinamis. |

---

### Batch 3: Tier 2 Audio, Representasi & Meta-Analisis MER (5 PDF | 69 hal.)

Fokus 11 langkah difokuskan ke **Step 0, 4, 5, 6, 7, 10** (+ abstrak/kesimpulan Kuning).

| No. PDF | Berkas / Ringkas | Hal. / Ukuran | Catatan `.md` Padanan | Status Awal | Est. Highlight | Fokus Utama |
| :---: | :--- | :---: | :--- | :--- | :--- | :--- |
| `06` | Eerola & Anderson (2026) Meta-Analysis MER | 22 hal. / 1,3 MB | `Tier-2/07-Eerola2026...` | Bersih | 30 sampai 45 | 553 -> 96 -> 34 studi (290 model); r Valence Max `0,669`, Arousal Max `0,809`. |
| `07` | Li et al. (2024) MERT Foundation Model | 23 hal. / 945 KB | `Tier-2/08-Li2024...` | Bersih | 25 sampai 40 | Arsitektur SSL audio, komparasi vs fitur akustik tradisional, biaya komputasi. |
| `09` | Kang & Herremans (2025) Unified MER | 9 hal. / 445 KB | `Tier-2/09-Kang2025...` | Bersih | 20 sampai 32 | Multitask + distillation lintas dataset (MTG-Jamendo, DEAM, PMEmo, EmoMusic). |
| `12` | Thomé et al. (2022) Audio Similarity SSL-CNN | 3 hal. / 229 KB | `Tier-2/10-Thome2022...` | Bersih | 12 sampai 18 | *Triplet loss*, cakupan kemiripan akustik tanpa label emosi. |
| `23` | Belaref et al. (2026/file 2024) Decoding Russell | 12 hal. / 3,2 MB | `Tier-2/23-Belaref2024...` | `AUDIT` punya 4 hl | 22 sampai 35 | `arXiv:2606.16843v1`, $P_{\text{Russell}} \approx 0,82$, 21/28 good match, domain teks/wicara. |

---

### Batch 4: Tier 2 Transisi, Playlist & Evaluasi Manusia (5 PDF | 59 hal.)

| No. PDF | Berkas / Ringkas | Hal. / Ukuran | Catatan `.md` Padanan | Status Awal | Est. Highlight | Fokus Utama |
| :---: | :--- | :---: | :--- | :--- | :--- | :--- |
| `22` | Wang et al. (2024) REMAST Soft Transition | 15 hal. / 15,1 MB | `Tier-2/22-Wang2024...` | `AUDIT` punya 4 hl | 28 sampai 42 | 3 opsi transisi (Setting #1 terbaik), CEC `7,51 -> 3,71` (`50,6%` vs `TG-Muhamed`). |
| `13` | Daikoku et al. (2022) Human vs Auto Similarity | 7 hal. / 893 KB | `Tier-2/11-Daikoku2022...` | `AUDIT` punya 3 hl | 18 sampai 28 | Ejaan `Taiki Shimizono`, korelasi lemah `r < 0,2` (30 lagu tradisional, 62 partisipan). |
| `31` | Lee et al. (2021) Cross-Cultural Mood | 8 hal. / 1,7 MB | `Tier-2/31-Lee2021...` | Bersih | 18 sampai 28 | Verifikasi primer korelasi lintas budaya manusia vs otomatis (`r = 0,49 sampai 0,63`). |
| `14` | Tomasi et al. (2023) Playlist via RL | 10 hal. / 672 KB | `Tier-2/12-Tomasi2023...` | Bersih | 20 sampai 30 | Simulasi RL, beban komputasi/latensi dibanding KNN, metrik evaluasi. |
| `24` | Meyes et al. (2019) Ablation Studies in ANN | 19 hal. / 5,7 MB | `Tier-2/24-Meyes2019...` | Bersih | 22 sampai 32 | Protokol uji ablasi (justifikasi eksperimen modular Bab 3.5.5). |

---

### Batch 5: Tier 2 Konteks Playlist, Skip, PCA & Survei (5 PDF | 81 hal.)

| No. PDF | Berkas / Ringkas | Hal. / Ukuran | Catatan `.md` Padanan | Status Awal | Est. Highlight | Fokus Utama |
| :---: | :--- | :---: | :--- | :--- | :--- | :--- |
| `25` | Bendada et al. (2023) Scalable Continuation | 11 hal. / 1,1 MB | `Tier-2/25-Bendada2023...` | Bersih | 20 sampai 30 | Arsitektur *two-stage* (*candidate retrieval* + *reranking*). |
| `34` | Montecchio et al. (2020) Skipping Behavior | 16 hal. / 692 KB | `Tier-2/34-Montecchio2020...` | Bersih | 22 sampai 35 | Bukti primer perilaku *skip* terkait struktur/transisi musik. |
| `33` | Liyanarachchi et al. (2025) Survey Multimodal MER | 26 hal. / 2,1 MB | `Tier-2/33-Liyanarachchi2025...` | Bersih | 28 sampai 42 | Taksonomi SOTA 2025, perbandingan fitur/dataset, tantangan terbuka. |
| `27` | Jolliffe & Cadima (2016) PCA Review | 16 hal. / 794 KB | `Tier-2/27-Jolliffe2016...` | Bersih | 18 sampai 28 | Dasar reduksi dimensi PCA (untuk 12 dimensi fitur di Bab 3.3.2 & 3.4). |
| `16` | Cardoso & Voigt (2011) MOODetector | 12 hal. / 745 KB | `Tier-2/13-Cardoso2011...` | Bersih | 15 sampai 22 | Prototipe awal playlist mood dan keterbatasan transisi diskrit. |

*(Catatan: hitung akurat hal. Batch 5 = 11+16+26+16+12 = 81 hal.)*

---

### Batch 6: Standar Uji Dengar, Regulasi & Buku Teks (4 PDF | 369 hal., seleksi bab)

| No. PDF | Berkas / Ringkas | Hal. / Ukuran | Catatan `.md` Padanan | Status Awal | Est. Highlight | Cakupan Selektif |
| :---: | :--- | :---: | :--- | :--- | :--- | :--- |
| `29` | ITU-R BS.1116-3 (2015) | 32 hal. / 721 KB | `Tier-2/29-ITU-R-BS1116-3...` | Bersih | 20 sampai 32 | Setup *double-blind*, level audio, skrining panelis, ruang uji, statistik. |
| `30` | ITU-R BS.1534-3 (2015) MUSHRA | 36 hal. / 995 KB | `Tier-3/30-ITU-R-BS1534-3...` | Bersih | 18 sampai 28 | *Hidden reference/anchor*, skala kualitas, perbandingan protokol uji dengar. |
| `40` | UU RI No. 27 Tahun 2022 PDP | 42 hal. / 2,2 MB | `Tier-2/40-UU-27-2022...` | Bersih | 18 sampai 28 | Pasal data pribadi, *informed consent*, hak responden, anonimisasi/keamanan. |
| `44` | Lerch (2012) Audio Content Analysis (Ed. 1) | 259 hal. / 4,5 MB | `Tier-2/44-Lerch2012...` | Bersih | 35 sampai 55 | **Hanya Bab 3, 5, 6, 8** (MFCC/spektral, chroma/key, tempo/beat, mood/similarity). |

---

### Batch 7: Tier 3 Kontekstual & Pendamping MER (8 PDF | 121 hal.; `21` arsip dilewati)

Fokus ringkas: **Step 0, 1, 6 (angka utama), 7 (1 limitasi), 9, 10**.

| No. PDF | Berkas / Ringkas | Hal. / Ukuran | Catatan `.md` Padanan | Status Awal | Est. Highlight | Fokus Utama |
| :---: | :--- | :---: | :--- | :--- | :--- | :--- |
| `04` | Delbouys et al. (2018) Audio & Lyrics DNN | 6 hal. / 202 KB | `Tier-3/14-Delbouys2018...` | Bersih | 10 sampai 16 | Fusi multimodal audio-lirik, perbandingan performa per dimensi V-A. |
| `10` | Liu et al. (2024) LLM Label Alignment | 12 hal. / 1,3 MB | `Tier-3/15-Liu2024...` | Bersih | 14 sampai 20 | Penyelarasan label lintas dataset & *zero-shot* emosi. |
| `11` | Pyrovolakis et al. (2022) Multimodal Mood | 23 hal. / 952 KB | `Tier-3/16-Pyrovolakis2022...` | `AUDIT` punya 3 hl | 14 sampai 20 | 4 kelas diskrit MoodyLyrics (klip 10 s), hapus salah klaim variansi `15% sampai 35%`. |
| `17` | Defferrard et al. (2017) FMA Dataset | 8 hal. / 371 KB | `Tier-3/17-Defferrard2017...` | Bersih | 12 sampai 18 | Struktur korpus FMA sebagai sumber audio DEAM. |
| `18` | Yang et al. (2007) Role of Individuality | 9 hal. / 283 KB | `Tier-3/18-Yang2007...` | Bersih | 12 sampai 18 | Bukti variansi & subjektivitas persepsi emosi antar pendengar. |
| `19` | Sun (2025) HuBERT Transformer MER | 47 hal. / 5,4 MB | `Tier-3/19-Sun2025...` | Bersih | 20 sampai 30 | Status publikasi/DOI Nature Scientific Reports, fitur HuBERT vs tradisional. |
| `20` | Abdalla et al. (2024) Emotion Manipulation | 9 hal. / 1,0 MB | `Tier-3/20-Abdalla2024...` | Bersih | 12 sampai 18 | Antarmuka interaktif manipulasi emosi berbasis musik. |
| `28` | Brost et al. (2019) MSSD Spotify | 7 hal. / 543 KB | `Tier-3/28-Brost2019...` | Bersih | 12 sampai 18 | Karakteristik sesi streaming & sinyal *skip*. |
| *(`21`)* | *Divekar & Durrett (2023) Synthesizrr* | *28 hal. / 2,1 MB* | *`Tier-3/21-Divekar2023...`* | *Arsip* | *Lewati (opsi badge arsip)* | *Sudah dihapus dari `references.bib`.* |

*(Catatan: hitung akurat hal. aktif Batch 7 = 6+12+23+8+9+47+9+7 = 121 hal.)*

---

### Batch 8: Tier 3 Toolchain Python & Fitur Audio Klasik (8 PDF | 99 hal.)

Mode ringkas (8 sampai 15 highlight/paper):

| No. PDF | Berkas / Ringkas | Hal. / Ukuran | Catatan `.md` Padanan | Est. Highlight | Fokus Utama |
| :---: | :--- | :---: | :--- | :--- | :--- |
| `32` | McFee et al. (2015) librosa | 7 hal. / 938 KB | `Tier-3/32-McFee2015...` | 10 sampai 15 | Desain API ekstraksi fitur audio Python & STFT/MFCC/chroma. |
| `35` | Harris et al. (2020) NumPy | 19 hal. / 1,3 MB | `Tier-3/35-Harris2020...` | 8 sampai 12 | Model array/vektorisasi numerik yang jadi fondasi pipeline. |
| `36` | McKinney (2010) pandas | 6 hal. / 122 KB | `Tier-3/36-McKinney2010...` | 8 sampai 12 | Struktur DataFrame & operasi deret waktu 2 Hz. |
| `37` | Paszke et al. (2019) PyTorch | 12 hal. / 372 KB | `Tier-3/37-Paszke2019...` | 8 sampai 12 | Eksekusi tensor, autograd, akselerasi GPU. |
| `38` | Virtanen et al. (2020) SciPy 1.0 | 22 hal. / 1,3 MB | `Tier-3/38-Virtanen2020...` | 10 sampai 14 | Modul statistik (Wilcoxon, Spearman) & pemrosesan sinyal. |
| `39` | Pedregosa et al. (2011) scikit-learn | 6 hal. / 99 KB | `Tier-3/39-Pedregosa2011...` | 10 sampai 14 | API KNN, PCA, evaluasi, dan standarisasi fitur. |
| `42` | Logan (2000) MFCC Music Modeling | 13 hal. / 167 KB | `Tier-3/42-Logan2000...` | 12 sampai 18 | Justifikasi MFCC untuk timbre musik dan batas asumsi mel-scale. |
| `43` | Scheirer (1998) Tempo & Beat Analysis | 14 hal. / 208 KB | `Tier-3/43-Scheirer1998...` | 12 sampai 18 | Definisi ekstraksi tempo & *beat tracking* pada sinyal akustik. |

---

### Batch 9: Tambahan `2024 sampai 2026` (7 PDF | 74 hal., ditambahkan 30 Des 2026)

| No. PDF | Berkas / Ringkas | Hal. | Citekey `.bib` | Status Awal | Fokus Utama |
| :---: | :--- | :---: | :--- | :--- | :--- |
| `45` | Wilkins et al. (2025) Controllable Embedding | 5 | `wilkins2025controllable` | Bersih | Transformasi embedding mood-guided, P@1 `0,83` / `0,96`. |
| `46` | Zeng et al. (2026) Mood-Aware Music Rec | 13 | `zeng2026moodaware` | Bersih | Studi buta `2,67 -> 3,59` (`27` pasang, `p ≈ 0,01`). |
| `47` | Zhang et al. (2025) Personalized Dynamic MER | 9 | `zhang2025personalized` | Bersih | AAAI-25, DEAM Arousal PCC `0,675`, Valence `0,221`. |
| `48` | Dai et al. (2026) Predicting V-A via LLM ICL | 5 | `dai2026predicting` | Bersih | DEAM base & generalisasi lintas korpus MER60. |
| `49` | Deldjoo et al. (2024) Content-driven Rec Survey | 29 | `deldjoo2024content` | Bersih | 55 artikel, *onion model* 5 lapis, tantangan *sequence rec*. |
| `50` | Tran et al. (2025) Beyond the Past (REACTA) | 6 | `tran2025beyond` | Bersih | ACM RecSys '25, 50.000 trek, `NDCG_Exp = 3,30%`. |
| `51` | Delcluze et al. (2025) Text2Playlist Deezer | 7 | `delcluze2025text2playlist` | Bersih | Retensi playlist sistem `45%` vs manual `27%`. |

> [!INFO] Pembaruan status aturan (30 Desember 2026)
> Aturan operasional terbaru, ambang kepadatan per Tier, skema JSON v2, dan validator otomatis kini dipusatkan di **[[08-SOP-Peraturan-Workflow-Bedah-Paper-dan-Highlight]]**. Total korpus saat ini adalah **51 PDF (1.089 halaman)**: **50 PDF aktif (1.061 halaman)** + `21_` arsip (28 halaman, `archived_skip`).

---

## 6. SOP Operasional Per PDF dengan MCP PdfCraft

Jalankan urutan 7 langkah berikut untuk setiap berkas di dalam batch:

1. **Pre-flight Check:**
   - Periksa ukuran, apakah butuh OCR (`03`), apakah punya highlight lama di `audit_highlighted/` (`02, 11, 13, 15, 22, 23`), dan buka catatan `.md` padanan di `04-Literatur-Review/Papers/`.
2. **Buka & Pindai Struktur:**
   - `doc_open(path=...)` -> simpan `doc` ID.
   - `doc_info(doc=...)` untuk verifikasi jumlah halaman dan metadata.
   - Khusus `03`: panggil `ocr_recognize` -> verifikasi kata kunci lewat `ocr_words`.
   - Ekstrak teks dengan `text_extract` (bertahap per rentang halaman untuk PDF > 25 halaman).
3. **Rancang Daftar Highlight Terverifikasi (sebelum menulis anotasi):**
   - Kelompokkan target kutipan menurut Step 0 sampai Step 10.
   - Uji setiap fragmen teks dengan `text_find` agar tidak gagal akibat pemotongan baris (*line wrap*), tanda hubung (*hyphenation*), atau simbol matematika. Jika `find` tidak cocok pada satu string panjang, pecah menjadi 2 fragmen pendek unik atau gunakan koordinat `quads` dari hasil `text_find`.
4. **Terapkan Anotasi Bertahap:**
   - Jalankan `comment_add` (atau `command_batch` per halaman/seksi) dengan parameter `type: "highlight"`, `color`, `author: "Bongkar-Paper TA"`, dan `contents` sesuai format Bagian 2.2.
   - Tambahkan tepat 2 *sticky note* (`type: "note"`): **Note Step 9** (Sintesis 3 Kalimat) di hal. 1 dan **Note Step 10** (Research Gap 3 Lapis) di hal. kesimpulan.
5. **Visual Spot-Check:**
   - Panggil `render_preview` minimal pada 3 halaman sampel (hal. 1 abstrak, 1 halaman tabel/hasil hijau, 1 halaman limitasi/kesimpulan merah/ungu).
   - Pastikan tidak ada highlight meleset ke kolom sebelah (pada PDF 2 kolom), tidak ada teks tertutup warna pekat, dan tidak ada tumpang tindih tak sengaja. Bila salah, pakai `edit_undo` atau `comment_delete` lalu perbaiki.
6. **Simpan Non-Destruktif & Ekspor Ringkasan:**
   - `doc_save(doc=..., path=".../referensi/highlighted/<nama>_BONGKAR.pdf")`.
   - Verifikasi jumlah anotasi dengan `comment_list(doc=...)`.
   - `doc_close(doc=...)` agar RAM/sesi PdfCraft tetap ringan.
   - Ekspor ringkasan per PDF dengan `comments_summarize(sort="page")` ke `referensi/highlighted/_ringkasan/Ringkasan_<No>_<PenulisTahun>.pdf`.
7. **Sinkronisasi Catatan & Audit Silang:**
   - Perbarui catatan `.md` di `04-Literatur-Review/Papers/` hanya jika ditemukan fakta baru, angka terkoreksi, *red flag* baru, atau calon sitasi baru.
   - Tandai temuan yang berhubungan dengan [17-PLAN-FIX-REFERENCES.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/09-todolist/17-PLAN-FIX-REFERENCES.md) (mis. `26_Mariooryad` untuk *reaction lag*, `34_Montecchio` untuk *skip*, `31_Lee` untuk lintas budaya).

---

## 7. Checklist Quality Assurance (QA) & Definition of Done

### Kriteria Lolos Per PDF
- [ ] File output tersimpan di `referensi/highlighted/*_BONGKAR.pdf` (PDF asli tidak berubah).
- [ ] Seluruh 5 kategori warna terpakai secara proporsional (pengecualian wajar untuk standar/regulasi/toolchain bila tidak ada *future work* akademik).
- [ ] *Yellow-Only Acid Test* lolos: membaca highlight 🟨 Kuning saja sudah menjelaskan masalah, metode, hasil inti, dan kesimpulan dokumen.
- [ ] Setiap angka 🟩 Hijau sudah diverifikasi langsung di PDF asli (tanpa pembulatan/interpretasi salah).
- [ ] Minimal 1 *sticky note* Step 9 (Sintesis 3 Kalimat) dan 1 *sticky note* Step 10 (Gap 3 Lapis) terpasang pada paper Tier 1 dan Tier 2.
- [ ] Spot-check visual lewat `render_preview` lolos (teks terbaca tajam, posisi akurat di PDF 2 kolom).
- [ ] Seluruh field `contents` memakai format `[KATEGORI | Step X] ... -> Kaitan: ...`.

### Kriteria Lolos Keseluruhan
- [x] **50/50 PDF aktif** lulus highlight (`40_` sudah diganti naskah resmi UU 27/2022 & di-highlight ulang `pass`, 30 Des 2026; `21_Synthesizrr` tercatat `archived_skip`).
- [x] `03_Russell1980` dan `42_Logan2000` berhasil di-OCR dengan `ocrs` sehingga teks pentingnya *searchable* dan ter-highlight.
- [x] Seluruh **50 file `Ringkasan_<No>_<PenulisTahun>.pdf`** tersedia di `referensi/highlighted/_ringkasan/`.
- [ ] Tidak ada peringatan *faux redaction* yang muncul akibat highlight baru saat dicek dengan `doc_audit_redactions` (sample check).
- [ ] Indeks progres (tabel status 44 berkas) selesai terisi 100% dan temuan baru tersinkron ke `04-Literatur-Review/Papers/`.

---

## 8. Risiko Teknis & Mitigasi

| Risiko | Probabilitas | Mitigasi |
| :--- | :---: | :--- |
| Pemenggalan kata / layout 2 kolom membuat `find` gagal atau blok menyebrang kolom | Tinggi | Pecah frasa jadi segmen 4 sampai 10 kata per baris; cek koordinat lewat `text_find` dan selalu pakai `quads` bila perlu; verifikasi lewat `render_preview`. |
| PDF `22_REMAST` (15,1 MB) atau `19_HuBERT` (47 hal.) lambat diproses | Sedang | Ekstrak teks bertahap per 8 sampai 10 halaman dan tutup dokumen segera setelah `doc_save`. |
| Hasil OCR `03_Russell1980` ada salah baca simbol/angka | Tinggi | Periksa `ocr_words` untuk band `low` (< 70) dan baca gambar halaman via `page_render`/`render_preview` sebelum mengutip angka ke catatan `.md`. |
| Highlight terlalu ramai (*rainbow clutter*) sehingga susah dibaca | Sedang | Terapkan batas kepadatan Bagian 2.1 dan evaluasi ketat hasil visual di **Batch 0 Pilot** sebelum lanjut ke Batch 1 sampai 8. |
| Salah rujuk antar nomor `referensi/XX_` dan `Papers/YY-` | Tinggi | Selalu pakai kolom padanan eksplisit pada Bagian 5 sebagai satu-satunya acuan pemetaan. |

---

## 9. Keputusan Sebelum Memulai Batch 0 (Pilot)

Sebelum saya mengeksekusi **Batch 0 (`05_Bontempelli2022` dan `02_Aljanaki2017`)**, mohon konfirmasi 4 poin singkat berikut (jika cocok dengan default saya, cukup balas "lanjut default" atau sebut perubahannya):

1. **Lokasi & penamaan output (terkunci):** simpan ke `referensi/highlighted/<nama>_BONGKAR.pdf` (non-destruktif; PDF asli dan folder `audit_highlighted/` tetap utuh).
2. **Arsip `21_Synthesizrr`:** default dilewati (tidak di-highlight), atau mau diberi 1 tanda `void`/`note` arsip saja?
3. **Buku `44_Lerch 2012` (259 hal.):** default hanya **Bab 3, 5, 6, dan 8** (bukan seluruh buku). Setuju?
4. **Target langkah awal:** langsung eksekusi **Batch 0 (Pilot 2 PDF)** lalu saya tampilkan hasil ringkasan + preview visualnya untuk Anda cek sebelum lanjut ke Batch 1 sampai 8?

Review detail lengkapnya di file artifact rencana ini (atau gunakan `/artifact`). Balas keputusan Anda untuk memulai eksekusi Batch 0.


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
