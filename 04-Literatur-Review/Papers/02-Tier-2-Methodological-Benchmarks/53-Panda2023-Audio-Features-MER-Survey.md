---
title: "Audio Features for Music Emotion Recognition: A Survey"
author: "Renato Panda, Ricardo Malheiro, Rui Pedro Paiva"
year: 2023
venue: "IEEE Transactions on Affective Computing, Vol. 14, No. 1, pp. 68-88 (local PDF: accepted unedited 2020)"
citekey: "panda2023audio"
tier: "tier-2"
doc_type: "survey"
dataset: "Survei 85 deskriptor audio dari 4 framework (Marsyas, MIR Toolbox, PsySound3, Essentia)"
metode: "Pemetaan psikologi musik dan fitur audio komputasional ke 8 dimensi musik"
gap_utama: "PDF lokal adalah naskah Early Access 2020; mengecualikan deep learning, lirik, dan librosa; fitur texture/form/expressivity minim"
highlight_status: "pass"
highlight_pdf: "referensi/highlighted/53_artikel_2023_Audio Features for Music Emotion Recognition A Survey_BONGKAR.pdf"
tags:
  - literatur
  - paper-review
  - mer
  - audio-features
  - survey
---

# Bedah Kritis: Audio Features for Music Emotion Recognition: A Survey

- **Penulis:** Panda, Malheiro, & Paiva, University of Coimbra (Portugal)
- **Venue / Status:** *IEEE Transactions on Affective Computing*, Vol. 14, No. 1, hal. 68–88, 2023 (DOI `10.1109/TAFFC.2020.3032373`); **berkas lokal** berupa naskah *accepted unedited Early Access* tahun 2020 (20 hal.)
- **Citekey LaTeX:** `\cite{panda2023audio}`
- **PDF highlight:** [53_artikel_2023_Audio Features for Music Emotion Recognition A Survey_BONGKAR.pdf](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/referensi/highlighted/53_artikel_2023_Audio%20Features%20for%20Music%20Emotion%20Recognition%20A%20Survey_BONGKAR.pdf)
- **Ringkasan komentar:** [Ringkasan_53_Panda2023.pdf](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/referensi/highlighted/_ringkasan/Ringkasan_53_Panda2023.pdf)

## Step 0 sampai Step 8 (ringkas terverifikasi)
- **Masalah:** stagnasi akurasi *MIREX Audio Mood Classification* 2007–2019 pada `69,8%` untuk 5 kelas emosi (*glass ceiling*), sementara penambahan fitur akustik *expressivity* dan *texture* pada studi Panda et al. [5] pernah menaikkan *F1-score* sebesar `9%`.
- **Cakupan:** memetakan hubungan psikologi musik dengan emosi ke dalam 8 dimensi musik (*melody, harmony, rhythm, dynamics, tone color, expressivity, texture, form*) dan mengatalogkan deskriptor audio dari empat *framework* terbuka: *Marsyas*, *MIR Toolbox*, *PsySound3*, dan *Essentia* (*librosa* tidak dicakup).
- **Distribusi 85 Deskriptor (Tabel 19, hal. 16):** *Tone Color* `25 (29,4%)`, *Rhythm* `16 (18,8%)`, *Dynamics* `12 (14,1%)`, *Harmony* `10 (11,8%)`, *Melody* `9 (10,6%)`, *Expressivity* `6 (7,1%)`, *Form* `4 (4,7%)`, dan *Texture* `3 (3,5%)`.
- **Temuan Penting untuk MER:** 5 koefisien MFCC pertama dinilai memadai untuk musik (mengutip Tzanetakis), fitur *texture* baru mengukur jumlah lapisan `F0` simultan per *frame*, dan pemisahan kuadran Q3 (*depresi/sedih*) vs Q4 (*tenang/puas*) pada ruang Russell masih sulit karena kemiripan tempo, lapisan, dan energi rendah.
- **Audit Forensik & Limitasi:** PDF lokal adalah naskah *Early Access* belum disunting akhir (salah ketik `"Novel Audio Futures"`, `"still and open problem"`); sengaja mengecualikan *deep learning*, lirik, dan fitur simbolik penuh; ekstraktor emosi *MIR Toolbox* hanya terkalibrasi di `v1.3` (versi lebih baru memberi keluaran terdistorsi); validasi fitur *texture/expressivity* di [5] hanya tidak langsung via akurasi klasifikasi emosi tanpa *ground truth* langsung.

## Step 9: Sintesis 3 kalimat
1. Survei *IEEE TAFFC* ini mengatalogkan `85` deskriptor audio relevan emosi dari empat *framework* (*Marsyas, MIR Toolbox, PsySound3, Essentia*) ke dalam `8` dimensi musik dan mengungkap ketimpangan tajam antara *tone color* (`25` fitur; `29,4%`) vs *texture* (`3`; `3,5%`), *form* (`4`; `4,7%`), dan *expressivity* (`6`; `7,1%`).
2. Naskah mengaitkan stagnasi MIREX 2007–2019 (`69,8%` akurasi 5 kelas) dengan keterbatasan fitur musikal spesifik, sementara penambahan fitur ekspresivitas dan tekstur pernah mendorong kenaikan *F1-score* `9%`.
3. Bagi Tugas Akhir, survei ini memperkuat landasan fitur audio MER di Bab 2.1 serta konteks kesulitan pemisahan kuadran Q3 vs Q4 di ruang Russell.

## Step 10: Research gap 3 lapis
1. **Klaim penulis:** diperlukan fitur komputasional baru untuk *form, texture,* dan *expressivity* beserta *ground truth* persepsi langsung guna memvalidasinya secara terpisah.
2. **Audit kritis:** PDF lokal adalah naskah *Early Access* 2020 (sebelum edisi final 2023 Vol. 14 hal. 68–88), mengecualikan *deep learning*, lirik, dan *librosa*, serta mencatat masalah reproduktibilitas ekstraktor emosi *MIR Toolbox* di luar v1.3.
3. **Lintas paper:** relevan dihubungkan dengan anotasi dinamis 2 Hz DEAM (`aljanaki2017developing`) dan *self-supervised representation* modern (`li2024mert`; `sun2025feature`) untuk menjembatani fitur statis menuju playlist *mood-arc*.

## Radar red flags
- [x] Berkas lokal adalah naskah *unedited Early Access* (2020), bukan versi terbitan akhir 2023.
- [x] Cakupan sengaja mengecualikan *deep learning*, *librosa*, dan modalitas lirik.
