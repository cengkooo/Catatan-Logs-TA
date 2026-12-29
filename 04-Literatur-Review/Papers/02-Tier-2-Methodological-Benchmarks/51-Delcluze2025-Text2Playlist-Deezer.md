---
title: "Text2Playlist: Generating Personalized Playlists from Text on Deezer"
author: "Mathieu Delcluze, Antoine Khoury, Clemence Vast, Valerio Arnaudo, Lea Briand, Walid Bendada, Thomas Bouabca"
year: 2025
venue: "arXiv:2501.05894v1 / ECIR 2025 Industry Talk (Deezer Research)"
citekey: "delcluze2025text2playlist"
tier: "tier-2"
doc_type: "paper"
dataset: "Produksi Deezer (5% -> 20% pengguna premium)"
metode: "Arsitektur 3 tahap: ekstraksi tag LLM (Gemini 1.5 Flash), CF Faiss, refinement LLM"
gap_utama: "Tidak ada uji signifikansi akademik, LLM tertutup, dan tanpa metrik kehalusan transisi"
highlight_status: "pass"
highlight_pdf: "referensi/highlighted/51_artikel_2025_Text2Playlist Generating Personalized Playlists from Text on Deezer_BONGKAR.pdf"
tags:
  - literatur
  - paper-review
---

# Bedah Kritis: Text2Playlist (Deezer)

- **Penulis:** Delcluze et al. (2025)
- **Citekey LaTeX:** `\cite{delcluze2025text2playlist}`

## Ringkasan terverifikasi
- **Konteks industri:** 80% kueri pencarian Deezer bersifat sempit, 20% kueri luas (termasuk mood). Fitur Text2Playlist dirilis ke 5% pengguna premium (Jul 2024) lalu 20% (Okt 2024).
- **Hasil empiris:** **45%** playlist buatan sistem kembali didengarkan pada hari berikutnya dibanding **27%** playlist manual. Tag mood `Chill` dan `Party` mencapai hampir separuh seluruh permintaan mood.
- **Limitasi:** tanpa uji A/B terkendali atau *p-value*, memakai API Gemini 1.5 Flash tertutup, dan tidak mengevaluasi kelancaran transisi antarlagu berbasis *trajectory* kontinu.
