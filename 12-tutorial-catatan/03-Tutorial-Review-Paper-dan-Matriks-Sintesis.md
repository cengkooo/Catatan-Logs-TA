---
title: "Tutorial 03: Review Paper & Matriks Sintesis Literatur Otomatis"
tags:
  - tutorial
  - literatur
  - dataview
  - zotero
  - matriks-sintesis
date: 2026-11-24
---

# 📚 Tutorial 03: Review Paper & Matriks Sintesis Literatur Otomatis

Pedoman Tugas Akhir ITERA memuat dua rujukan kebaruan: **Subbab 8.7** (min. **70% dalam 3 tahun terakhir**) dan **Tabel 5.9** (min. **50% dalam 5 tahun terakhir**). Laporkan keduanya secara terpisah (status konfirmasi ada di Q4 pada [[02-Bank-Pertanyaan-Dosen]]). Aturan teknis highlight 5 warna, path `referensi/highlighted/`, dan QA otomatis diatur di [[08-SOP-Peraturan-Workflow-Bedah-Paper-dan-Highlight]].

Di vault ini, tabel perbandingan disusun otomatis memakai **Dataview** dari frontmatter setiap catatan paper.

---

## 📝 1. Cara Menulis Review Paper Baru

Setiap kali Anda selesai membaca satu jurnal/artikel dari folder `referensi/`:

1. Buka folder: `04-Literatur-Review/Papers/`.
2. Buat file baru dengan format penamaan standar: `PenulisTahun-TopikSingkat.md`  
   *(Contoh: `Schweiger2025-Playlist-Coherence.md` atau `Wen2025-Dynamic-Arousal.md`)*.
3. Sisipkan cetakan baku review:
   * Tekan **`Ctrl + P`** di keyboard.
   * Ketik **`Insert template`** lalu tekan `Enter`.
   * Pilih **`Template-Paper-Review`**.

---

## 🏷️ 2. Mengisi Frontmatter YAML (Kunci Otomatisasi Dataview)

Di bagian paling atas catatan paper, terdapat blok metadata di antara tanda `---`:

```yaml
---
title: "The Impact of Playlist Characteristics on Coherence"
author: "Schweiger et al."
year: 2025
venue: "EPJ Data Science"
citekey: "schweiger2025impact"
tier: "tier-1"
doc_type: "paper"
dataset: "Spotify Million Playlist Dataset (MPD)"
metode: "Sequential Transition Coherence Analysis"
gap_utama: "Belum menguji koherensi lintasan intra-lagu dinamis 2 Hz"
highlight_status: "pass"
highlight_pdf: "referensi/highlighted/15_artikel_2025_..._BONGKAR.pdf"
tags:
  - literatur
  - paper-review
---
```

> [!IMPORTANT]
> **Aturan wajib:** isi `author`, `year`, `venue`, `citekey`, `tier`, `dataset`, `metode`, `gap_utama`, `highlight_status`, serta tag `paper-review` agar tabel Dataview di [[Matriks-Sintesis]] dan validator `scripts/validate_paper_highlights.py` terbaca lengkap.

---

## 🔬 3. Struktur Isi Review Paper (Anti-Lupa Saat Sidang)

Template ini menyediakan 4 bagian krusial yang paling sering ditanyakan dosen penguji saat Seminar Proposal:

1. **Gagasan Utama & Masalah yang Diselesaikan:** Apa yang diteliti penulis paper tersebut?
2. **Dataset & Fitur yang Digunakan:** Apa nama datasetnya, berapa ukuran audionya, dan fitur apa yang diekstrak?
3. **Hasil Temuan Kunci (*Key Findings*):** Angka keberhasilan apa yang mereka capai?
4. **Kelemahan & Keterbatasan (*Research Gap*):** Apa kekurangan paper ini yang bisa diserang dan diperbaiki oleh Tugas Akhir Anda?

---

## 📊 4. Melihat Matriks Sintesis yang Ter-update Otomatis

Setelah Anda menyimpan catatan paper baru:
1. Buka berkas: **`04-Literatur-Review/Matriks-Sintesis.md`**.
2. Anda akan melihat tabel komparasi otomatis yang disusun oleh Dataview:

```dataview
TABLE author AS "Penulis", year AS "Tahun", dataset AS "Dataset", metode AS "Metode", highlight_status AS "Highlight"
FROM "04-Literatur-Review/Papers/02-Tier-2-Methodological-Benchmarks"
SORT file.name ASC
```

3. Tanpa perlu mengetik satu baris tabel pun, paper baru Anda langsung muncul di posisi teratas (terurut dari tahun terbaru), lengkap dengan link yang bisa diklik menuju catatan lengkapnya!

---

## 📑 5. Menghubungkan ke `references.bib` di LaTeX

Jika paper tersebut dikutip dalam draf naskah Bab 1 atau Bab 2:
1. Pastikan entri BibTeX paper tersebut ada di file `proposal-penelitian-andryano-123140205/references.bib`.
2. Gunakan *citekey* yang konsisten saat menulis draf, misalnya `\cite{Schweiger2025}` atau `\cite{Gaur2020}`.
