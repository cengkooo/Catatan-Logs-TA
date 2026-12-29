---
title: "Personalized Dynamic Music Emotion Recognition with Dual-Scale Attention-Based Meta-Learning"
author: "Dengming Zhang, Weitao You, Ziheng Liu, Lingyun Sun, Pei Chen"
year: 2025
venue: "AAAI-25 (vol. 39 no. 2, hal. 1629-1637) / arXiv:2412.19200v1"
citekey: "zhang2025personalized"
tier: "tier-2"
doc_type: "paper"
dataset: "DEAM (1.000 train ber-ID, 58 lagu penuh test) & PMEmo"
metode: "DSAML (ImageBind beku + adapter + Dual-Scale Attention Transformer + MAML)"
gap_utama: "Belum dipakai untuk pengurutan transisi playlist mood-arc dan 744 klip DEAM tanpa ID anotator"
highlight_status: "pass"
highlight_pdf: "referensi/highlighted/47_artikel_2024_Personalized Dynamic Music Emotion Recognition with Dual-Scale Attention-Based Meta-Learning_BONGKAR.pdf"
tags:
  - literatur
  - paper-review
---

# Bedah Kritis: Personalized Dynamic MER (DSAML)

- **Penulis:** Zhang et al. (AAAI-25)
- **Citekey LaTeX:** `\cite{zhang2025personalized}`

## Ringkasan terverifikasi
- **Metode:** membekukan *global encoder* ImageBind, menambah adapter lokal ringan, *diagonal attention map loss*, dan MAML dengan pemisahan *task* per ID anotator.
- **Hasil DEAM tradisional (Tabel 1):** Arousal `PCC = 0,675`, `CCC = 0,390`, `RMSE = 0,202`; Valence `PCC = 0,221`, `CCC = 0,104`, `RMSE = 0,260`. PDMER (Tabel 2): Arousal `CCC = 0,377`, `PCC = 0,541`; Valence `CCC = 0,092`, `PCC = 0,154`.
- **Ablasi dan uji subjektif:** pencabutan *attention loss* dan *adapter* menurunkan performa paling besar (`CCC` Arousal `0,402 -> 0,329`). Uji subjektif pada 22 partisipan memakai 10 lagu uji DEAM.
- **Limitasi:** 744 klip 45 s DEAM tidak memiliki ID anotator; uji subjektif memakai *paired t-test* untuk data peringkat ordinal.

## Step 9 & Step 10
- **Sintesis:** DSAML unggul pada DMER dan PDMER 1-shot sekaligus menegaskan bahwa Valence jauh lebih sulit diprediksi dari audio saja dibanding Arousal.
- **Gap 3 lapis:** (1) Valence sulit & PMEmo tanpa ID anotator; (2) test set hanya 58 lagu penuh & statistik peringkat kurang ideal; (3) belum dipakai sebagai representasi *reranking* playlist mood-arc.
