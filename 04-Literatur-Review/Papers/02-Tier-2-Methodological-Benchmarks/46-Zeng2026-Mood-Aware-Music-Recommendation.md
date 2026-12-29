---
title: "Mood-Aware Music Recommendation: Integrating User Affective Signals into Ranking Systems"
author: "Terence Zeng, Abhishek K. Umrawal"
year: 2026
venue: "arXiv:2606.13858v1 (UIUC)"
citekey: "zeng2026moodaware"
tier: "tier-2"
doc_type: "paper"
dataset: "Spotify OAuth + Last.fm + ReccoBeats API (27 pasangan dari 6 partisipan)"
metode: "Softmax / Boltzmann mood-conditioned ranking di ruang energy-valence"
gap_utama: "Studi hanya 6 partisipan dengan fitur V-E statis tanpa transisi antarlagu"
highlight_status: "pass"
highlight_pdf: "referensi/highlighted/46_artikel_2026_Mood-Aware Music Recommendation Integrating User Affective Signals into Ranking Systems_BONGKAR.pdf"
tags:
  - literatur
  - paper-review
---

# Bedah Kritis: Mood-Aware Music Recommendation

- **Penulis:** Zeng & Umrawal (2026)
- **Venue / Status:** Preprint `arXiv:2606.13858v1`
- **Citekey LaTeX:** `\cite{zeng2026moodaware}`

## Ringkasan terverifikasi
- **Masalah:** sparsitas CF musik > 99,9% dan asumsi preferensi statis pada pendekatan konten biasa.
- **Metode:** *Softmax/Boltzmann sampling* `exp(-D[i]/k)` di atas jarak Euclidean kuadrat `(V, E)` dibandingkan baseline KNN deterministik; fitur diambil via ReccoBeats API.
- **Hasil:** studi *single-blind* skala 5 poin (`n = 27` pasangan, 6 partisipan) menaikkan rerata `2,67 (SD=1,28) -> 3,59 (SD=1,19)` (63% vs 26% skor 4 atau 5; Mann-Whitney `z = -2,56`, `p ≈ 0,01`). Tidak ada kenaikan pada mood `Stimulated` (`4,67`) dan `Distressed` (`2,67`).
- **Limitasi:** kohort sangat kecil (6 partisipan unik), uji Mann-Whitney independen kurang tepat dibanding uji berpasangan (Wilcoxon), dan masih memakai skor statis per lagu.

## Step 9: Sintesis 3 kalimat
1. Pembobotan Boltzmann di ruang energy-valence meningkatkan kualitas rekomendasi perseptual dari `2,67` ke `3,59` (`p ≈ 0,01`).
2. Memberikan sinyal konteks mood jangka pendek tanpa melatih CF berat.
3. Mendukung urgensi evaluasi manusia di Bab 1.1 dan 2.1.6 serta memperkuat pilihan desain TA (`N >= 30`, Wilcoxon berpasangan).

## Step 10: Research gap 3 lapis
1. **Klaim penulis:** sampel uji kecil, bias *self-report*, dan pemetaan Spotify-Last.fm belum lengkap.
2. **Audit kritis:** 6 partisipan untuk 27 pasangan berisiko *pseudo-replication*; uji statistik tidak berpasangan; bergantung pada API ReccoBeats statis.
3. **Lintas paper:** belum mengoptimalkan urutan *mood-arc* berbasis *trajectory* 2 Hz.
