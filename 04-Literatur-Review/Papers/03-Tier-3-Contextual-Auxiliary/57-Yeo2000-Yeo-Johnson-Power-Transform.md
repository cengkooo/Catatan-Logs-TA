---
title: "A new family of power transformations to improve normality or symmetry"
author: "In-Kwon Yeo, Richard A. Johnson"
year: 2000
venue: "Biometrika, Vol. 87, No. 4, pp. 954-959"
citekey: "yeo2000new"
tier: "tier-3"
doc_type: "classic"
dataset: "Densitas campuran analitik 0,3*N + 0,7*Gamma & data pasangan bibit Darwin (n = 15)"
metode: "Keluarga transformasi daya Yeo-Johnson pada seluruh garis real dengan estimasi MLE"
gap_utama: "Bukti Lemma 1 dirujuk ke technical report eksternal; hanya 1 dataset kecil n=15 tanpa studi simulasi cakupan CI/power"
highlight_status: "pass"
highlight_pdf: "referensi/highlighted/57_artikel_2000_A new family of power transformations to improve normality or symmetry_BONGKAR.pdf"
tags:
  - literatur
  - paper-review
  - transformasi-daya
  - statistik-klasik
---

# Bedah Kritis: A new family of power transformations to improve normality or symmetry

- **Penulis:** Yeo & Johnson (2000), Kangwon National University & University of Wisconsin-Madison
- **Venue / Status:** *Biometrika*, Vol. 87, No. 4, hal. 954–959, rubrik *Miscellanea* (peer-reviewed klasik, DOI `10.1093/biomet/87.4.954`)
- **Citekey LaTeX:** `\cite{yeo2000new}`
- **PDF highlight:** [57_artikel_2000_A new family of power transformations to improve normality or symmetry_BONGKAR.pdf](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/referensi/highlighted/57_artikel_2000_A%20new%20family%20of%20power%20transformations%20to%20improve%20normality%20or%20symmetry_BONGKAR.pdf)
- **Ringkasan komentar:** [Ringkasan_57_Yeo2000.pdf](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/referensi/highlighted/_ringkasan/Ringkasan_57_Yeo2000.pdf)

## Step 0 sampai Step 8 (ringkas terverifikasi)
- **Masalah:** transformasi *Box-Cox* (1964) hanya valid untuk `x > 0`, sedangkan transformasi *signed power* (`y_SP`) dan *modulus* menghasilkan titik *cusp* serta densitas bimodal pada data miring yang mencakup nilai negatif dan positif.
- **Metode:** keluarga transformasi daya *Yeo-Johnson* `psi(lambda, x)` terdefinisi di seluruh garis bilangan real `R`, mempertahankan tanda asli, menjadi identitas saat `lambda = 1`, dan memaksa kekontinuan turunan kedua di `x = 0` (`lambda_+ + lambda_- = 2`). Parameter `lambda` diestimasi melalui *Maximum Likelihood* (*profile log-likelihood*) yang meminimalkan divergensi Kullback-Leibler terhadap distribusi normal. Juga bersifat penstabil varians.
- **Hasil Kuantitatif:**
  - *Densitas campuran `0,3*N(0,1) + 0,7*Gamma`*: integrasi numerik menghasilkan `lambda = 0,555` (cekung) yang mereduksi kemencengan kanan.
  - *Data bibit Darwin (`n = 15` pasang selisih tinggi)*: `paired t = 2,142 (p = 0,025)` dengan kemencengan awal mencolok (tertulis `sqrt(b1) = 4,713`, menceng kiri). Sesudah transformasi (`lambda_hat = 1,305`; LRT `chi^2_1 = 3,873; p = 0,0499`), kemencengan turun menjadi `0,093`, Shapiro-Wilk menjadi `W = 0,975 (p = 0,887)`, dan kuantil ke-`0,01` transformasi balik bernilai `0,790` (`> 0`).
- **Audit Forensik & Limitasi:** salah ketik `"contect"` di ringkasan hal. 1; bukti Lemma 1 dan syarat regularitas tidak dimuat di artikel (dirujuk ke *technical report* terpisah); hanya memakai satu contoh data empiris kecil (`n = 15`) tanpa simulasi cakupan CI/*power*.

## Step 9: Sintesis 3 kalimat
1. Paper *Biometrika* 2000 ini memperkenalkan keluarga transformasi daya *Yeo-Johnson* yang terdefinisi pada seluruh garis bilangan real, mulus di `x = 0` (`lambda_+ + lambda_- = 2`), dan menghindari bimodalitas transformasi *signed power*.
2. Pada data pasangan Darwin (`n = 15`), estimasi MLE `lambda_hat = 1,305` menurunkan kemencengan dari `4,713` menjadi `0,093` dan menaikkan `p`-value Shapiro-Wilk menjadi `0,887` (`W = 0,975`).
3. Bagi Tugas Akhir, *Yeo-Johnson* relevan di Bab 3.6.3 untuk analisis sensitivitas ketika perlu menormalisasi selisih pasangan bernilai negatif/nol/positif sebagai pendamping uji non-parametrik *Wilcoxon*.

## Step 10: Research gap 3 lapis
1. **Klaim penulis:** kajian dibatasi pada sampel tunggal *i.i.d.* tanpa perluasan ke model regresi multivariat atau data berkorelasi.
2. **Audit kritis:** bukti Lemma 1 dan syarat regularitas dirujuk ke *technical report* eksternal, evaluasi empiris hanya `n = 15`, dan belum menguji cakupan kuantil bootstrap atau data berpencilan ekstrem.
3. **Lintas paper:** tepat digabungkan dengan deteksi pencilan (`lin2025tukey`) dan jalur non-parametrik (`peres2026effect`; `aziz2025sample`) karena transformasi saja tidak mengatasi sifat diskrit skala Likert.

## Radar red flags
- [x] Bukti teoretis utama dirujuk ke *technical report* di luar naskah.
- [x] Evaluasi empiris terbatas satu dataset kecil (`n = 15`) tanpa simulasi *power*/cakupan.
