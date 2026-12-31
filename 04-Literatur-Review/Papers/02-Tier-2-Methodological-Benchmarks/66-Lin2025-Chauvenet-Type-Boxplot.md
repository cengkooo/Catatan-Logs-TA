---
title: "When Tukey meets Chauvenet: a new boxplot criterion for outlier detection"
author: "Hongmei Lin, Riquan Zhang, Tiejun Tong"
year: 2025
venue: "Journal of Computational and Graphical Statistics (local PDF: arXiv:2506.06491v1)"
citekey: "lin2025tukey"
tier: "tier-2"
doc_type: "paper"
dataset: "Simulasi normal/chi-square/t (n = 50..50.000) & data gaji PNS Hong Kong (n = 18)"
metode: "Chauvenet-type boxplot dengan koefisien pagar adaptif ukuran sampel k_n^Chau dan perluasan non-normal"
gap_utama: "PDF lokal adalah preprint arXiv v1; simulasi hanya 1 seed acak; varian non-normal mengasumsikan keluarga distribusi diketahui"
highlight_status: "pass"
highlight_pdf: "referensi/highlighted/66_artikel_2025_When Tukey meets Chauvenet a new boxplot criterion for outlier detection_BONGKAR.pdf"
tags:
  - literatur
  - paper-review
  - outlier-detection
  - boxplot
---

# Bedah Kritis: When Tukey meets Chauvenet: a new boxplot criterion for outlier detection

- **Penulis:** Lin, Zhang, & Tong (2025), SUIBE Shanghai & Hong Kong Baptist University
- **Venue / Status:** *Journal of Computational and Graphical Statistics* (DOI `10.1080/10618600.2025.2520577`); **berkas lokal** adalah preprint `arXiv:2506.06491v1 [stat.ME]`, 6 Juni 2025
- **Citekey LaTeX:** `\cite{lin2025tukey}`
- **PDF highlight:** [66_artikel_2025_When Tukey meets Chauvenet a new boxplot criterion for outlier detection_BONGKAR.pdf](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/referensi/highlighted/66_artikel_2025_When%20Tukey%20meets%20Chauvenet%20a%20new%20boxplot%20criterion%20for%20outlier%20detection_BONGKAR.pdf)
- **Ringkasan komentar:** [Ringkasan_66_Lin2025.pdf](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/referensi/highlighted/_ringkasan/Ringkasan_66_Lin2025.pdf)

## Step 0 sampai Step 8 (ringkas terverifikasi)
- **Masalah:** boxplot Tukey (`k = 1,5` atau `3`) mengabaikan ukuran sampel (*one-size-fits-all*) sehingga memicu banyak *false positive* saat `n` besar, sedangkan kriteria Chauvenet standar memakai rata-rata dan SD yang rentan terdistorsi pencilan.
- **Metode:** *Chauvenet-type boxplot* mengganti pagar dengan `k_n^Chau = (Phi^-1(1 - 0,25/n) - 0,5) / 1,35` sehingga titik patah (*breakdown point*) mencapai `25%` dan menyamai Tukey `k = 1,5` pada `n = 72` (`k = 3` pada `n = 217.282`). Paket R `ChauBoxplot` tersedia di CRAN dan GitHub (`tiejuntong/ChauBoxplot`). Varian non-normal memakai dua pagar asimetris `k_n'` dan `k_n''` dari kuantil `F^-1` hasil estimasi metode momen.
- **Hasil Kuantitatif:**
  - *Contoh mainan (`n = 9`, dua nilai kontaminasi `100`)*: Chauvenet gagal mendeteksi (`[-62,430, 106,702]`), sedangkan *Chauvenet-type* (`k = 0,918`) menangkap keduanya (`[-3,237, 4,124]`).
  - *Simulasi `N(0,1)` terkontaminasi (`5` dan `6`; `set.seed(1863)`)*: pada `n = 500, 5.000, 50.000`, Tukey melabeli `3, 48, 357` pencilan dibanding `2, 2, 3` pada *Chauvenet-type*.
  - *Simulasi tanpa kontaminasi `chi^2_8` (`n = 50.000`)*: Tukey `1.102`, *Chauvenet-type* `106`, `C.boxplot.NN` `2`.
  - *Data gaji PNS Hong Kong junior (`n = 18`)*: Tukey (`[-0,53%, 7,84%]`) dan Chauvenet (`[-1,07%, 8,09%]`) gagal menangkap 3 pembekuan gaji `0%`, sedangkan *Chauvenet-type* (`k = 1,13`, `[0,25%, 7,07%]`) menangkap ketiganya.
- **Audit Forensik & Limitasi:** salah ketik `"standard derivation"` muncul di hal. 1 dan hal. 3 (`"ploted"` hal. 11, `"Fore more"` hal. 14); simulasi hanya menampilkan satu seed acak (`set.seed(1863)`) tanpa pengulangan Monte Carlo maupun tabel FPR/*power* ber-CI; varian non-normal mengasumsikan keluarga distribusi diketahui sebelumnya; berkas lokal adalah preprint v1.

## Step 9: Sintesis 3 kalimat
1. Studi ini memperkenalkan *Chauvenet-type boxplot* dengan pagar adaptif ukuran sampel `k_n^Chau = (Phi^-1(1 - 0,25/n) - 0,5) / 1,35` yang memiliki *breakdown point* `25%` dan menyamai pagar Tukey `k = 1,5` tepat pada `n = 72`.
2. Pada `chi^2_8` (`n = 50.000`), *false positive* turun dari `1.102` (Tukey) menjadi `106` (*Chauvenet-type*) dan `2` (varian non-normal), sedangkan pada gaji PNS Hong Kong (`n = 18`) metode baru menangkap 3 pembekuan gaji `0%`.
3. Bagi Tugas Akhir, rumus sederhana ini berguna sebagai pemeriksaan sensitivitas pencilan pada data evaluasi sampel kecil (`n < 72`) di Bab 3.6 sebelum uji non-parametrik.

## Step 10: Research gap 3 lapis
1. **Klaim penulis:** varian non-normal masih memerlukan asumsi bentuk distribusi diketahui dan perlu dikembangkan ke estimator non-parametrik yang lebih tahan.
2. **Audit kritis:** PDF lokal adalah preprint arXiv v1 (bukan JCGS final), simulasi hanya satu seed (`1863`) tanpa tabel FPR multi-seed, dan terdapat beberapa salah ketik editorial.
3. **Lintas paper:** relevan dipadukan dengan transformasi *Yeo-Johnson* (`yeo2000new`) serta analisis kemencengan CLT (`aziz2025sample`) sebelum memutuskan perlakuan pencilan pada data uji dengar TA.

## Radar red flags
- [x] Simulasi hanya satu *seed* (`set.seed(1863)`) tanpa SD/CI *false-positive rate*.
- [x] Versi PDF lokal berupa preprint arXiv v1 dengan beberapa salah ketik editorial.
