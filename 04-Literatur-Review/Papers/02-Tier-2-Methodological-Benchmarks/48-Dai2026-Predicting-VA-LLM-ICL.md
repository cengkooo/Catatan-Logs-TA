---
title: "Predicting Music Valence and Arousal via Textual and Multimodal In-Context Learning in Large Language Models"
author: "Chi-En Dai, Chih-Pin Tan, Yi-Hsuan Yang"
year: 2026
venue: "arXiv:2610.31202v1 (NTU Taiwan)"
citekey: "dai2026predicting"
tier: "tier-2"
doc_type: "paper"
dataset: "DEAM, CH818 (auxiliary), MER60 (held-out test)"
metode: "Two-stage base model (BEATs) + residual ICL GPT-5 / MICL Qwen3-Omni 30B"
gap_utama: "Model latih DEAM anjlok lintas korpus dan ICL hanya memprediksi skor statis klip 30 s"
highlight_status: "pass"
highlight_pdf: "referensi/highlighted/48_artikel_2026_Predicting Music Valence and Arousal via Textual and Multimodal In-Context Learning in Large Language Models_BONGKAR.pdf"
tags:
  - literatur
  - paper-review
---

# Bedah Kritis: Predicting Music V-A via LLM/MLLM ICL

- **Penulis:** Dai, Tan, & Yang (2026)
- **Citekey LaTeX:** `\cite{dai2026predicting}`

## Ringkasan terverifikasi
- **Hasil baseline lintas korpus (Tabel 1):** model dasar 91M (BEATs) latih DEAM meraih `R²_V = 0,542 / R²_A = 0,529` di DEAM, tetapi jatuh di MER60 menjadi `R²_V = -0,127 / R²_A = 0,660`.
- **Hasil ICL di MER60 (rata-rata 5 run):** *zero-shot* GPT-5 gagal di Valence (`-0,801`), lalu 80-shot *text-based ICL* meningkat ke `R²_V = 0,427 ± 0,054` dan `R²_A = 0,874 ± 0,010`. MICL Qwen3-Omni 30B mencapai puncak pada 10-shot (`R²_V = 0,346 ± 0,046`).
- **Limitasi:** biaya dan akses API GPT-5 tertutup, set uji MER60 kecil (60 lagu), dan prediksi masih nilai statis per klip 30 s.

## Step 9 & Step 10
- **Sintesis:** membuktikan rapuhnya generalisasi lintas dataset dari label *crowdsourcing* DEAM dan efektivitas kalibrasi *residual offset* ICL tanpa *fine-tuning*.
- **Gap 3 lapis:** (1) MER60 kecil & degradasi konteks audio panjang; (2) ketergantungan API tertutup & output statis; (3) belum menyentuh prediksi deret waktu 2 Hz untuk transisi playlist.
