---
title: "SOP dan Peraturan Resmi Workflow Bedah Paper serta Highlight 5 Warna"
tags:
  - sop
  - peraturan
  - literatur
  - bedah-paper
  - highlight-pdf
  - pdfcraft
  - anti-halusinasi
date: 2026-12-30
last_updated: 2026-12-31
status: active
ssot_dir: "referensi/"
output_dir: "referensi/highlighted/"
validator: "scripts/validate_paper_highlights.py"
---

# SOP dan peraturan workflow bedah paper serta highlight 5 warna

Dokumen ini menjadi acuan tunggal (*single source of truth*) untuk setiap proses membaca, membedah, menyorot (highlight), meringkas, dan menyinkronkan berkas PDF referensi Tugas Akhir. Aturan ini melengkapi pedoman resmi kampus pada [[00-index-panduan-ta|07-panduan-ta]] (tidak menggantikannya) dan berjalan berdampingan dengan kerangka analisis [[07-Tutorial-Bedah-Paper]].

---

## 1. Ruang lingkup dan batas direktori resmi

| Direktori / berkas | Peran | Izin ubah |
| :--- | :--- | :--- |
| `referensi/*.pdf` | Korpus sumber PDF asli (**71 berkas**: `01_` sampai `71_`, **70 aktif** + `21_` arsip; bertambah seiring batch baru) | **Baca saja** (dilarang ditimpa) |
| `referensi/highlighted/*_BONGKAR.pdf` | Hasil highlight 5 warna dan *sticky note* (output resmi tunggal) | **Tulis** |
| `referensi/highlighted/_ringkasan/Ringkasan_<No>_<PenulisTahun>.pdf` | Ringkasan komentar per PDF hasil `comments_summarize` | **Tulis** |
| `referensi/highlighted/_logs/batch_<N>_summary.json` | Log progres dan metadata skema JSON v2 per batch | **Tulis** |
| `referensi/audit_highlighted/*_AUDIT.pdf` | Arsip bukti audit sitasi lama (`author: "Audit TA"`, 6 berkas) | **Baca saja** |
| `referensi/jurnal as md/` | Transkripsi bantu pemetaan cepat (`01_` sampai `21_`) | **Baca saja** (wajib cek ulang ke PDF asli) |
| `proposal-penelitian-andryano-123140205/referensi/` | Salinan terpisah di repositori LaTeX | **Di luar cakupan SOP ini** (tidak disinkronkan otomatis oleh workflow highlight) |

> [!IMPORTANT] Perlakuan berkas arsip `21_`
> Berkas `21_artikel_2023_Synthesizrr...pdf` (28 hal.) sudah dihapus dari `references.bib` karena berada di luar topik MER dan *playlist generation*. Statusnya adalah `archived_skip`: dilewati dari `referensi/highlighted/` agar statistik korpus aktif tetap bersih (**70 PDF aktif** per 31 Desember 2026; **60 `pass`** dan **10 belum di-highlight**: `55, 56, 58` sampai `65`).

---

## 2. Konvensi 5 warna highlight dan parameter PdfCraft

Gunakan warna cerah/pastel agar teks hitam tetap tajam terbaca dan tidak terdeteksi sebagai *faux redaction* oleh `doc_audit_redactions`.

| Label | Hex | Nama PdfCraft | Kapan dipakai | Batas kepadatan per halaman inti |
| :--- | :--- | :--- | :--- | :--- |
| Kuning | `#FFE600` | `yellow` | Klaim utama, ide pokok tiap bagian, hasil pokok abstrak, dan kesimpulan. **Uji baca kuning:** membaca bagian kuning saja sudah cukup untuk memahami alur artikel. | Maks. 2 sampai 4 blok pendek |
| Hijau | `#66E07A` | `green` | Angka eksperimen, metrik (`Smoothness`, `Evenness`, `CCC`, `r`, `alpha`, `p-value`), ukuran dataset, CI/SD, peningkatan performa, hasil ablasi, dan korelasi. | Maks. 3 sampai 5 fragmen data |
| Biru | `#5EB8FF` | `blue` | Definisi konsep, nama model/arsitektur, dataset, rumus/variabel kunci, hyperparameter, langkah metodologi, prosedur anotasi, protokol evaluasi, dan metadata Step 0. | Maks. 3 sampai 5 istilah/langkah |
| Merah/pink | `#FF6B81` | `pink` | Limitasi tertulis atau tersembunyi, *research gap*, asumsi lemah, 8 *red flags* (*data leakage*, *single-run*, *strawman baseline*, *overclaim*, dll.), serta ketidaksesuaian dengan naskah TA. | Maks. 2 sampai 4 temuan |
| Ungu | `#B983FF` | `purple` | Target sitasi ke Bab I sampai III, referensi primer baru (*citation trail*), *future work* penulis, dan ide desain/eksperimen TA sendiri. | Maks. 2 sampai 3 penanda |

### Parameter wajib setiap anotasi

1. **`author`:** selalu isi `"Bongkar-Paper TA"` agar terpisah jelas dari highlight lama (`null` pada `02_` asli atau `"Audit TA"` pada `audit_highlighted/`).
2. **`opacity`:** biarkan default transparan agar teks asli tetap terbaca bersih.
3. **Format `contents`:** wajib mengikuti pola satu baris di bawah ini:
   ```text
   [KATEGORI | Step X] Inti catatan singkat (maks. 2 kalimat). -> Kaitan: Bab X.Y / Aksi / Red Flag.
   ```
   Kategori baku: `INTI`, `BUKTI`, `METODE`, `KRITIS`, `TINDAK LANJUT`.
4. **Dua *sticky note* wajib (`type: "note"`):**
   - **Note Step 9 (halaman 1):** Sintesis 3 kalimat (fakta terbukti, lompatan SOTA, utilitas bagi TA).
   - **Note Step 10 (halaman kesimpulan/terakhir relevan):** *Research gap* 3 lapis (klaim penulis, temuan audit kritis, sintesis lintas paper).

---

## 3. Ambang kepadatan dan syarat warna minimum per Tier

Aturan ini mencegah penurunan kualitas antar batch (seperti yang terjadi dari Batch 0 ke Batch 3).

| Tipe / Tier | Min. anotasi baru | Rentang ideal | Warna wajib | Sticky note wajib |
| :--- | :---: | :---: | :---: | :---: |
| **Tier 1** (Core Foundation / Tesis) | `18` | `20 sampai 45` | **5/5** (min. 1 Ungu) | `2` (Step 9 & Step 10) |
| **Tier 2** (Methodological / Survey / 2024 sampai 2026) | `12` | `15 sampai 32` | **5/5** (min. 1 Ungu) | `2` (Step 9 & Step 10) |
| **Tier 3** (Contextual MER) | `8` | `10 sampai 20` | **5/5** bila aktif di `.bib`; min. **4/5** bila belum di `.bib` | `2` (Step 9 & Step 10) |
| **Toolchain Python & Klasik** (`32`, `35` sampai `39`, `42`, `43`) | `8` | `8 sampai 15` | Min. **4/5** (Ungu disarankan untuk Bab 3.4) | `1 sampai 2` |
| **Standar / Regulasi** (`29`, `30`, `40`) | `15` | `18 sampai 30` | Min. **4/5** (Ungu wajib untuk pasal/bagian Bab 3.6) | `1 sampai 2` |
| **Buku teks tebal** (`44` Lerch 2012, Bab 3, 5, 6, 8) | `28` | `30 sampai 50` | **5/5** | `2` (awal + akhir Bab 8) |

*(Catatan: untuk Batch 0 sampai 3 yang sudah selesai lebih dulu, diterapkan tambalan QA minimum berupa pemenuhan 5 warna dan 2 sticky note tanpa membongkar ulang blok yang sudah rapi.)*

---

## 4. Peraturan anti-halusinasi dan verifikasi primer

1. **Verifikasi langsung di PDF asli:** `jurnal as md/` atau ingatan AI tidak boleh dipakai sebagai dasar kutipan. Setiap angka, metrik, rumus, daftar penulis, tahun, venue, dan DOI wajib dicocokkan langsung dengan PDF asli lewat `text_extract` dan `text_find`.
2. **Audit konteks angka (warna Hijau):** catat selalu **satuan**, **basis pembanding** (contoh: reduksi `50,6%` REMAST terhadap `TG-Muhamed`), **domain model** (contoh: Belaref pada teks dan wicara, bukan musik polifonik), serta **status publikasi** (preprint arXiv vs prosiding/jurnal).
3. **PDF hasil pindai (0 teks):** wajib jalankan `ocr_recognize` (`ocrs`) terlebih dahulu dan tinjau kata berkeyakinan rendah (`band: low`, `< 70`) lewat `ocr_words` sebelum mengutip angka.
4. **Klaim *Red Flag*:** setiap kali menemukan salah satu dari 8 *red flags* di [[07-Tutorial-Bedah-Paper]] (*single-run* tanpa SD/CI, *strawman baseline*, tanpa ablasi, 1 dataset kecil, *random split* pada deret waktu/lagu sama, kode/data tertutup, *overclaim*, atau metrik tidak terhubung ke persepsi manusia), wajib beri sorotan Merah/pink bertag `[RED FLAG]`.

---

## 5. SOP operasional 7 langkah per PDF

1. **Pre-flight check:** periksa ukuran berkas, jumlah halaman, status teks/OCR, keberadaan berkas di `audit_highlighted/`, `citekey` di `references.bib`, dan catatan `.md` padanan di `04-Literatur-Review/Papers/`.
2. **Buka dan pindai struktur:** jalankan `doc_open`, `doc_info`, lalu `text_extract`. Untuk PDF di atas 25 halaman atau di atas 10 MB (`19_`, `22_`, `29_`, `30_`, `40_`, `44_`), ekstrak bertahap 5 sampai 8 halaman per panggilan.
3. **Susun daftar kutipan terverifikasi:** petakan target menurut Step 0 sampai Step 10 dan uji fragmen menggunakan `text_find`. Pada layout 2 kolom atau teks terpotong baris, pecah frasa pencarian menjadi 4 sampai 10 kata unik (atau pakai `quads` dari hasil `text_find`).
4. **Terapkan anotasi:** jalankan `comment_add` / `command_batch` dengan 5 warna, `author: "Bongkar-Paper TA"`, format komentar Bagian 2, dan *sticky note* Step 9 dan Step 10.
5. **Spot-check visual:** panggil `render_preview` minimal pada 3 halaman sampel (hal. 1 abstrak, 1 halaman hasil/angka hijau, 1 halaman limitasi/kesimpulan merah/ungu). Perbaiki segera blok meleset memakai `edit_undo` atau `comment_delete`.
6. **Simpan non-destruktif dan ekspor ringkasan:** panggil `doc_save` ke `referensi/highlighted/<nama>_BONGKAR.pdf`, verifikasi lewat `comment_list`, ekspor `comments_summarize(sort="page")` ke `referensi/highlighted/_ringkasan/Ringkasan_<No>_<PenulisTahun>.pdf`, lalu tutup sesi dengan `doc_close`.
7. **Catat log dan jalankan validator:** perbarui `referensi/highlighted/_logs/batch_<N>_summary.json` memakai skema v2, lalu jalankan `python scripts/validate_paper_highlights.py --batch batch_<N> --strict`.

### Adaptasi untuk berkas non-paper

- **Skripsi / tesis panjang (`01_`):** fokus pada Abstrak, Bab I, Bab III, Bab IV, Bab V; lewati lampiran kode mentah.
- **Standar teknis uji dengar (`29_`, `30_`):** fokus pada ruang lingkup, prosedur *double-blind* / *hidden reference*, kriteria panelis, level dB SPL/dBA, perangkat headphone, dan statistik.
- **Regulasi hukum (`40_` UU 27/2022 PDP):** fokus pada Pasal 1, 4, 5 sampai 15, 16, 20 sampai 22, 35, 39, dan 44 (*informed consent*, hak subjek, keamanan, anonimisasi).
- **Buku teks tebal (`44_` Lerch 2012):** hanya Bab 3 (*Instantaneous Features*), Bab 5 (*Tonal Analysis*), Bab 6 (*Temporal Analysis*), dan Bab 8 (*Genre, Similarity, and Mood*).
- **Paper *toolchain* Python (`32_`, `35_` sampai `39_`):** mode ringkas berfokus pada API/modul yang dipakai eksperimen TA, angka benchmark/adopsi, keterbatasan, dan target sitasi Bab 3.4.

---

## 6. Standar skema log JSON v2

Seluruh berkas `referensi/highlighted/_logs/batch_<N>_summary.json` wajib memakai kunci kanonis berikut (tanpa tambahan teks seperti `"(kritis)"` pada nama warna):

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
      "size_bytes": 450000,
      "old_annotations": 0,
      "new_annotations": 16,
      "total_annotations": 16,
      "types": {
        "Highlight": 14,
        "Text": 2
      },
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

Nilai `doc_type` yang diakui validator: `paper`, `thesis`, `survey`, `standard`, `regulation`, `book`, `toolchain`, `classic`, `archive`.

---

## 7. Protokol sinkronisasi 4 titik pasca-batch

Setelah satu batch lolos validator, perbarui berurutan agar tidak timbul *drift*:

1. **`04-Literatur-Review/Papers/<Tier>/<No>-<PenulisTahun>-<Topik>.md`:** isi atau perbarui metadata `highlight_status`, `highlight_pdf`, dan temuan baru terverifikasi menggunakan [[Template-Paper-Review]].
2. **`04-Literatur-Review/Matriks-Sintesis.md`:** tambahkan atau koreksi baris sintesis bila ada perubahan klaim/metrik/citekey.
3. **`04-Literatur-Review/Spreadsheet-Studi-Literatur.md`:** samakan ringkasan angka dan status referensi.
4. **`proposal-penelitian-andryano-123140205/references.bib`:** hanya diperbarui bila audit PDF menemukan metadata keliru (seperti penulis, tahun, arXiv ID, atau DOI).

---

## 8. Aturan kebaruan sitasi ganda (hindari salah klaim)

Pedoman TA IF ITERA memuat dua rujukan angka kebaruan yang berbeda:

- **Subbab 8.7 (Template/Penulisan):** minimal **70% dari 3 tahun terakhir** (`2024 sampai 2026`).
- **Tabel 5.9 (Rubrik Penilaian):** minimal **50% dari 5 tahun terakhir** (`2022 sampai 2026`).

Setiap laporan status literatur di Obsidian **wajib menyebutkan keduanya secara terpisah** (jangan mengklaim `"70% terpenuhi"` untuk keseluruhan `.bib` bila hanya berlaku pada subset SOTA). Status keputusan pembimbing dicatat pada **Q4** di [[02-Bank-Pertanyaan-Dosen]].

---

## 9. Kepatuhan lisensi Open Data dan etika AI

1. **Larangan distribusi ulang PDF komersial:** saat memenuhi kewajiban *Open Data* maksimal 30 hari pasca-sidang (lihat [[06-kebijakan-open-data]]), **dilarang** mengunggah berkas PDF berhak cipta di `referensi/` dan `referensi/highlighted/` ke repositori publik GitHub/Zenodo. Yang boleh dirilis terbuka hanya daftar metadata/DOI, skrip `validate_paper_highlights.py`, dan catatan sintesis pribadi.
2. **Etika AI Tingkat 2 dan 3:** proses highlight berbantuan PdfCraft dan AI bertindak sebagai alat bantu navigasi baca (lihat [[01-kebijakan-ai-dan-integritas]]). Mahasiswa tetap wajib membaca langsung `Ringkasan_*.pdf` dan `*_BONGKAR.pdf` untuk seluruh paper inti menjelang Bimbingan dan Sempro, serta mencantumkan penggunaan alat tersebut pada Lampiran 2 naskah TA.

---

## 10. Checklist Definition of Done (DoD)

- [ ] `python scripts/validate_paper_highlights.py --strict --markdown-report` menghasilkan `0` galat untuk seluruh PDF aktif yang sudah masuk batch (`60` `pass` per 31 Desember 2026; `21_` tercatat `archived_skip`; `10` PDF `55, 56, 58` sampai `65` menunggu batch berikutnya).
- [ ] Seluruh `*_BONGKAR.pdf` dan `Ringkasan_*.pdf` berada di `referensi/highlighted/` (PDF asli di `referensi/` tidak berubah).
- [ ] Seluruh batch JSON memakai `schema_version: 2` dengan kunci warna kanonis.
- [ ] *Spot-check* `render_preview` minimal 3 halaman per PDF lulus tanpa blok meleset atau teks tertutup.
- [ ] Uji sampel `doc_audit_redactions` tidak melaporkan *faux redaction* akibat highlight baru.
- [ ] Seluruh PDF aktif yang berstatus `pass` (`60` per 31 Desember 2026) terhubung ke catatan `04-Literatur-Review/Papers/` tanpa klaim lama bertentangan dengan PDF asli.

---

## Tautan terkait

- [[07-Tutorial-Bedah-Paper]] | [[03-Tutorial-Review-Paper-dan-Matriks-Sintesis]] | [[00-Index-Tutorial]]
- [[Matriks-Sintesis]] | [[Spreadsheet-Studi-Literatur]] | [[Template-Paper-Review]]
- [[PLAN-2026-12-28-02-plan-highlight-referensi-pdfcraft]] | [[11-Task-Bedah-Paper-Referensi-Riset]]
- [[01-kebijakan-ai-dan-integritas]] | [[06-kebijakan-open-data]] | [[02-Bank-Pertanyaan-Dosen]]
