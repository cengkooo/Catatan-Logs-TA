---
title: "Central limit theorem: the cornerstone of modern statistics"
author: "Sang Gyu Kwak, Jong Hae Kim"
year: 2017
venue: "Korean Journal of Anesthesiology, Vol. 70, No. 2, pp. 144-156"
citekey: "kwak2017central"
tier: "tier-3"
doc_type: "classic"
dataset: "Ilustrasi populasi diskret {3, 6, 9, 30} dan lempar dadu binomial"
metode: "Tinjauan edukatif CLT dan bukti formal berbasis moment-generating function (MGF)"
gap_utama: "Overclaim n>30 tanpa syarat kemencengan; hanya 1 referensi; salah tanda aljabar di lampiran hal. 8"
highlight_status: "pass"
highlight_pdf: "referensi/highlighted/54_artikel_2017_Central limit theorem the cornerstone of modern statistics_BONGKAR.pdf"
tags:
  - literatur
  - paper-review
  - clt
  - statistik-klasik
---

# Bedah Kritis: Central limit theorem: the cornerstone of modern statistics

- **Penulis:** Kwak & Kim (2017), Catholic University of Daegu
- **Venue / Status:** *Korean Journal of Anesthesiology*, April 2017, Vol. 70, No. 2, hal. 144–156 (open access CC BY-NC 4.0, DOI `10.4097/kjae.2017.70.2.144`). *Catatan verifikasi silang:* PDF ini membuktikan sitasi `aziz2025sample` keliru menulis *Journal of Rheumatic Diseases*.
- **Citekey LaTeX:** `\cite{kwak2017central}`
- **PDF highlight:** [54_artikel_2017_Central limit theorem the cornerstone of modern statistics_BONGKAR.pdf](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/referensi/highlighted/54_artikel_2017_Central%20limit%20theorem%20the%20cornerstone%20of%20modern%20statistics_BONGKAR.pdf)
- **Ringkasan komentar:** [Ringkasan_54_Kwak2017.pdf](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/referensi/highlighted/_ringkasan/Ringkasan_54_Kwak2017.pdf)

## Step 0 sampai Step 8 (ringkas terverifikasi)
- **Tujuan:** menyajikan konsep dasar Teorema Limit Pusat (CLT), ilustrasinya pada populasi menceng kecil `{3, 6, 9, 30}` dan distribusi binomial, perannya dalam *Student's t-test*, serta pembuktian berbasis *moment-generating function* (MGF) dan deret Taylor di lampiran.
- **Bukti Ilustratif:** pada populasi `{3, 6, 9, 30}` (`mu = 12, sigma^2 = 112,5`), 64 sampel `n = 3` menghasilkan varians rata-rata `37,5` (masih menceng), sedangkan `4.096` sampel `n = 6` menurunkan varians ke `18,75` dengan kemencengan lebih kecil. Untuk sampel kecil yang tak normal, penulis menegaskan penggunaan uji non-parametrik.
- **Audit Forensik & Limitasi:**
  - *Overclaim* di hal. 5: menyatakan bahwa pada `n = 30` / `n > 30` *"assumptions about the population distribution are meaningless"*, bertentangan langsung dengan simulasi `aziz2025sample` untuk data menceng berat (`n = 85` sampai `110+`).
  - *Referensi sangat minim:* seluruh artikel 13 halaman hanya menyitasi `1` pustaka (Kim, 2015).
  - *Bukti MGF ketat:* mengasumsikan eksistensi MGF pada `(-h, h)`, lebih kuat daripada syarat varians hingga CLT Lindeberg-Lévy.
  - *Salah tanda aljabar di lampiran hal. 8:* baris akhir integral normal tertulis `mean mu - sigma^2*t` (dan kuadrat `(x - (mu - sigma^2*t))^2`), seharusnya `mu + sigma^2*t` (kesalahan tanda sebelumnya saling meniadakan sehingga MGF akhir `exp(mu*t + sigma^2*t^2/2)` kebetulan tetap benar).

## Step 9: Sintesis 3 kalimat
1. Artikel *Statistical Round* KJA 2017 ini menjelaskan konsep dasar CLT, ilustrasi populasi menceng `{3, 6, 9, 30}` dan distribusi binomial, serta bukti formal berbasis MGF di lampiran.
2. Naskah mengaitkan CLT dengan aturan praktis `n = 30` pada *Student's t-test* sekaligus menegaskan perlunya uji non-parametrik untuk sampel kecil yang tidak normal.
3. Bagi Tugas Akhir, artikel ini berguna sebagai rujukan definisi CLT di Bab 3.6.3, tetapi klaim `n > 30` wajib diimbangi temuan `aziz2025sample`.

## Step 10: Research gap 3 lapis
1. **Klaim penulis:** artikel pedagogis ini tidak membahas laju konvergensi, efek kemencengan ekstrem, maupun data tak independen.
2. **Audit kritis:** *overclaim* `n > 30` di hal. 5, hanya `1` referensi, asumsi MGF lebih ketat dari CLT standar, dan salah tanda `mu - sigma^2*t` di lampiran hal. 8.
3. **Lintas paper:** wajib disandingkan dengan `aziz2025sample` dan `peres2026effect` untuk justifikasi kuat penggunaan *Wilcoxon Signed-Rank Test* pada TA.

## Radar red flags
- [x] *Overclaim* bahwa asumsi distribusi tidak relevan pada `n > 30`.
- [x] Hanya 1 referensi dan terdapat salah tanda aljabar pada derivasi MGF hal. 8.
