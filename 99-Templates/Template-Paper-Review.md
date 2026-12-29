---
title: "Judul Paper"
author: "Penulis Utama"
year: 2026
venue: "Nama Jurnal / Konferensi / arXiv"
citekey: "author2026"
tier: "tier-2"
doc_type: "paper"
dataset: "Nama Dataset"
metode: "Metode / Algoritma"
gap_utama: "Ringkasan satu kalimat gap utama"
highlight_status: "pending"
highlight_pdf: "referensi/highlighted/<nama>_BONGKAR.pdf"
tags:
  - literatur
  - paper-review
status: "read"
---

# Bedah Kritis: {{title}}

- **Penulis:** `{{author}}` ({{year}})
- **Venue / Status:** `{{venue}}`
- **Citekey LaTeX:** `\cite{{{citekey}}}`
- **Tier / Jenis:** `{{tier}}` / `{{doc_type}}`
- **Dataset:** `{{dataset}}`
- **Metode utama:** `{{metode}}`
- **PDF highlight:** `{{highlight_pdf}}` (status: `{{highlight_status}}`)

---

## Step 0: Metadata dan konteks
- Venue, tahun terbit, status peer-review vs preprint, DOI/arXiv ID, dan tujuan membaca.

## Step 1: Abstrak (5 komponen)
- Konteks, gap klaim, metode usulan, angka konkret hasil, implikasi praktis.

## Step 2: Pendahuluan (problem framing)
- Spesifisitas masalah, motivasi riil, audit klaim gap, daftar kontribusi.

## Step 3: Related work dan taksonomi
- Posisi pembanding dan *citation gap*.

## Step 4: Metodologi dan asumsi (Biru)
- Formulasi matematis, representasi emosi/fitur, asumsi teoretis, komponen baru vs pinjaman, kompleksitas komputasi.

## Step 5: Setup eksperimen dan audit kebocoran (Biru / Hijau / Merah)
- Dataset, aturan split (*song-disjoint* vs *random*), kekuatan baseline, metrik, multi-seed / SD / CI.

## Step 6: Hasil dan temuan kuantitatif (Hijau)
- Tabel utama, *effect size*, *ablation study*, *error analysis*, generalisasi lintas dataset.

## Step 7: Diskusi dan limitasi (Merah/pink)
- Limitasi tertulis vs limitasi tersembunyi, *threats to validity* (internal, eksternal, konstruks).

## Step 8: Kesimpulan dan future work (Kuning / Ungu)
- Audit *overclaim* dan arah lanjutan yang relevan untuk TA.

## Step 9: Sintesis 3 kalimat (sticky note hal. 1)
1. **Fakta terbukti:**
2. **Lompatan SOTA:**
3. **Utilitas praktis untuk TA:**

## Step 10: Research gap 3 lapis (sticky note kesimpulan)
1. **Lapis 1 (klaim penulis):**
2. **Lapis 2 (temuan audit kritis):**
3. **Lapis 3 (sintesis lintas paper):**

---

## Radar 8 red flags
- [ ] Hasil hanya 1 angka terbaik tanpa SD / multi-seed / CI.
- [ ] Baseline lemah atau tidak dioptimasi (*strawman*).
- [ ] Tidak ada *ablation study*.
- [ ] Evaluasi hanya pada 1 dataset kecil tanpa uji generalisasi.
- [ ] *Random split* pada data beruntun / lagu sama.
- [ ] Kode sumber atau dataset tertutup.
- [ ] Kesimpulan melebihi bukti numerik (*overclaim*).
- [ ] Metrik evaluasi tidak terhubung ke persepsi pendengar manusia.

## Ringkasan penanda 5 warna PdfCraft
- **Kuning (Inti):**
- **Hijau (Bukti):**
- **Biru (Metode):**
- **Merah/pink (Kritis):**
- **Ungu (Tindak lanjut):**

## Referensi silang
- [[Matriks-Sintesis]] | [[Spreadsheet-Studi-Literatur]] | [[08-SOP-Peraturan-Workflow-Bedah-Paper-dan-Highlight]]
