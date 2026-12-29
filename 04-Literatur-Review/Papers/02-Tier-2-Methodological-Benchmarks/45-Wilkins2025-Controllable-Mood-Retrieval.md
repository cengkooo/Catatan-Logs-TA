---
title: "Controllable Embedding Transformation for Mood-Guided Music Retrieval"
author: "Julia Wilkins, Jaehun Kim, Matthew E. P. Davies, Juan Pablo Bello, Matthew C. McCallum"
year: 2025
venue: "arXiv:2510.20759v3 (SiriusXM-Pandora & NYU)"
citekey: "wilkins2025controllable"
tier: "tier-2"
doc_type: "paper"
dataset: "Proprietary large-scale dataset & MTG-Jamendo (4k tracks)"
metode: "Mood-guided MLP embedding transformation (MULE) dengan 3 loss komplementer"
gap_utama: "Embedding masih dirata-ratakan satu vektor statis per lagu dengan label diskrit"
highlight_status: "pass"
highlight_pdf: "referensi/highlighted/45_artikel_2025_Controllable Embedding Transformation for Mood-Guided Music Retrieval_BONGKAR.pdf"
tags:
  - literatur
  - paper-review
---

# Bedah Kritis: Controllable Embedding Transformation for Mood-Guided Music Retrieval

- **Penulis:** Wilkins et al. (2025)
- **Venue / Status:** Preprint `arXiv:2510.20759v3`
- **Citekey LaTeX:** `\cite{wilkins2025controllable}`
- **PDF highlight:** `referensi/highlighted/45_artikel_2025_Controllable Embedding Transformation for Mood-Guided Music Retrieval_BONGKAR.pdf`

## Step 0 sampai Step 8 (ringkas terverifikasi)
- **Masalah:** embedding audio umum tidak memberi kendali untuk mengubah satu dimensi (mood) sambil menjaga genre dan instrumentasi.
- **Metode:** MLP mentransformasi embedding MULE (1.728 dimensi, dirata-ratakan per lagu dari jendela 3 s) memakai proxy target acak top-100 dan split *artist-disjoint* 80/10/10 dengan 3 *loss* (`cosine`, `triplet`, `cosBCE`).
- **Hasil kuantitatif:** korpus besar meraih `Mood P@1 = 0,96` dan `Genre P@1 = 0,32` (3x baseline vektor rata-rata mood). Di MTG-Jamendo, *zero-shot* `0,66` vs model terbaik `0,83`. Ablasi loss gabungan memberi `+70,8 pp` Mood dan `+27,5 pp` Genre (korpus besar) serta `+55,7 pp` / `+26,7 pp` (MTG-Jamendo).
- **Limitasi:** korpus utama tertutup (*proprietary*), label multi-mood dipangkas acak 1 label per trek, dan tanpa evaluasi persepsi manusia.

## Step 9: Sintesis 3 kalimat
1. MLP transformasi MULE dengan 3 loss komplementer meraih Mood P@1 `0,96` (korpus besar) dan `0,83` (MTG-Jamendo) sambil menjaga genre jauh di atas baseline centroid mood.
2. Sistem beroperasi tanpa label target saat inferensi dan memakai split *artist-disjoint* anti-kebocoran.
3. Berguna sebagai rujukan kontrol mood di Bab 2.1.6 dan penguat gap karena representasi masih statis dan diskrit.

## Step 10: Research gap 3 lapis
1. **Klaim penulis:** belum memodelkan interaksi multi-dimensi mood simultan dan panduan teks.
2. **Audit kritis:** rata-rata satu vektor per lagu, pemangkasan acak multi-label, data tertutup, tanpa uji dengar manusia.
3. **Lintas paper:** belum dipadukan dengan *dynamic mood trajectory* 2 Hz dan pengurutan transisi sekuensial playlist.

## Radar red flags
- [x] Evaluasi hanya metrik offline (`P@1`), tanpa uji pendengar manusia.
- [x] Dataset utama tertutup.
