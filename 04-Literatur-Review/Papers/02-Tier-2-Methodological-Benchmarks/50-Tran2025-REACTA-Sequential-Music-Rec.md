---
title: "Beyond the past: Leveraging Audio and Human Memory for Sequential Music Recommendation"
author: "Viet-Anh Tran, Bruno Sguerra, Gabriel Meseguer-Brocal, Lea Briand, Manuel Moussallam"
year: 2025
venue: "ACM RecSys '25 (arXiv:2507.17356v2)"
citekey: "tran2025beyond"
tier: "tier-2"
doc_type: "paper"
dataset: "Proprietary Deezer (~900 juta event dengar, >4 juta pengguna, 50.000 trek katalog)"
metode: "REACTA (prediksi aktivasi memori ACT-R berbasis embedding audio)"
gap_utama: "Sesi diperlakukan sebagai himpunan tak berurutan tanpa pemodelan emosi V-A"
highlight_status: "pass"
highlight_pdf: "referensi/highlighted/50_artikel_2025_Beyond the past Leveraging Audio and Human Memory for Sequential Music Recommendation_BONGKAR.pdf"
tags:
  - literatur
  - paper-review
---

# Bedah Kritis: Beyond the past (REACTA)

- **Penulis:** Tran et al. (Deezer Research, ACM RecSys '25)
- **Citekey LaTeX:** `\cite{tran2025beyond}`

## Ringkasan terverifikasi
- **Metode:** memprediksi aktivasi memori kognitif ACT-R untuk lagu yang belum pernah didengar pengguna memakai kemiripan audio dari interaksi organik pilihan pengguna.
- **Hasil:** `RepRatio-GT = 83,79%`. `REACTA-P` meraih `NDCG = 9,35% ± 0,14`, `NDCG_Exp = 3,30% ± 0,08` (tertinggi di eksplorasi lagu baru), dan menekan `RepBias` menjadi `0,09% ± 0,08`.
- **Limitasi:** sesi dimodelkan sebagai himpunan tanpa urutan intra-sesi (*unordered set*), tanpa representasi emosi V-A, dan tanpa evaluasi kehalusan transisi.
