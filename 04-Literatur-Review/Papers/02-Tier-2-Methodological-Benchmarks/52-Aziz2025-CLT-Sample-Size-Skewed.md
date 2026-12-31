---
title: "Sample Size Requirements for the Central Limit Theorem for Skewed Distributions: A simulation study"
author: "Sinha Aziz, HM Nayem, B. M. Golam Kibria"
year: 2025
venue: "Journal of Statistical Modeling and Analytics (JOSMA), Vol. 7(2), pp. 16-31"
citekey: "aziz2025sample"
tier: "tier-2"
doc_type: "paper"
dataset: "Simulasi Monte Carlo (Gamma, Poisson, Binomial, Beta) & Kaggle Healthcare Insurance (N = 1.338)"
metode: "Simulasi Monte Carlo R (n = 5..200, 3.000 replikasi) dengan kriteria ganda Shapiro-Wilk dan K-S"
gap_utama: "Anomali non-monoton akibat berhenti pada n pertama lolos; Exponential disebut tapi tak diuji; salah jurnal Kwak & Kim 2017"
highlight_status: "pass"
highlight_pdf: "referensi/highlighted/52_artikel_2025_Sample Size Requirements for the Central Limit Theorem for Skewed Distributions A simulation study_BONGKAR.pdf"
tags:
  - literatur
  - paper-review
  - clt
  - skewness
  - statistik-nonparametrik
---

# Bedah Kritis: Sample Size Requirements for the Central Limit Theorem for Skewed Distributions

- **Penulis:** Aziz, Nayem, & Kibria (2025), Florida International University
- **Venue / Status:** *Journal of Statistical Modeling and Analytics (JOSMA)*, Vol. 7(2), hal. 16–31, terbit 26 Desember 2025 (DOI `10.22452/josma.vol7no2.2`)
- **Citekey LaTeX:** `\cite{aziz2025sample}`
- **PDF highlight:** [52_artikel_2025_Sample Size Requirements for the Central Limit Theorem for Skewed Distributions A simulation study_BONGKAR.pdf](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/referensi/highlighted/52_artikel_2025_Sample%20Size%20Requirements%20for%20the%20Central%20Limit%20Theorem%20for%20Skewed%20Distributions%20A%20simulation%20study_BONGKAR.pdf)
- **Ringkasan komentar:** [Ringkasan_52_Aziz2025.pdf](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/referensi/highlighted/_ringkasan/Ringkasan_52_Aziz2025.pdf)

## Step 0 sampai Step 8 (ringkas terverifikasi)
- **Masalah:** CLT hanya menjamin konvergensi asimtotik tanpa menetapkan laju konvergensi praktis; aturan praktis `n >= 30` tidak memadai pada distribusi sangat menceng (*skewed*).
- **Metode:** simulasi Monte Carlo di R untuk `n = 5, 10, ..., 200` (langkah 5), `3.000` replikasi per nilai `n`, menguji empat keluarga distribusi (Gamma, Poisson, Binomial, Beta). Kriteria lolos mengharuskan uji Shapiro-Wilk dan Kolmogorov-Smirnov sama-sama gagal menolak H0 (`alpha = 0,05`). Validasi empiris memakai bootstrap `1.000` kali (`n = 10, 20, ..., 300`) pada biaya medis *Healthcare Insurance* (`N = 1.338`, *skewness* `= 1,51`).
- **Hasil Kuantitatif:**
  - *Abstrak:* `|skewness| < 0,5` sering cukup di `n = 20`; `|skewness| >= 2,5` dapat menuntut `n > 100`.
  - *Gamma*: `skewness <= 0,7` cukup `n = 15–20`; `1,0–1,5` butuh `n = 30–60` (Tabel 3.1 hingga `65` pada `k = 1,8`); `>= 2,0` butuh `n = 75–85`.
  - *Poisson*: `lambda >= 5` (`skewness 0,32–0,45`) cukup `n = 10–15`; `lambda = 0,5` (`skewness = 1,4142`) butuh `n = 85`; `lambda = 0,6–0,7` butuh `n = 90–105` (Tabel 3.2).
  - *Binomial*: `|skewness| <= 0,3` cukup `n = 10–15`; `|skewness| >= 0,7` butuh `n = 65–75` (Tabel 3.3).
  - *Beta*: `|skewness| <= 0,4` cukup `n = 5–10`; `|skewness| sekitar 3,13` butuh `n = 105–110` (Tabel 3.4; maksimum `150` pada `alpha = 0,3, beta = 5,0`).
  - *Empiris (Healthcare Insurance, skewness = 1,51)*: lolos kedua uji mulai `n = 60`.
- **Audit Forensik & Limitasi:** pengantar Bagian 2 (hal. 3) menyebut *Exponential* tetapi tidak dianalisis di Bagian 2.1 maupun Bagian 3; aturan berhenti di `n` pertama yang lolos memicu hasil non-monoton pada Tabel 3.2 (misalnya `lambda = 0,8 -> n = 50`, padahal `lambda = 1,0 -> n = 85`; `lambda = 0,7 -> n = 105`, sedangkan `lambda = 0,5 -> n = 85`); uji K-S terhadap normal standar berisiko tidak dikoreksi Lilliefors; daftar pustaka salah menulis jurnal Kwak & Kim (2017) sebagai *Journal of Rheumatic Diseases* (seharusnya *Korean Journal of Anesthesiology* 70(2):144–156, terverifikasi di PDF `54_`). Catatan `.bib`: nomor halaman `16--31` belum tercantum di `references.bib`.

## Step 9: Sintesis 3 kalimat
1. Studi simulasi Monte Carlo JOSMA 2025 ini menguji ukuran sampel minimum aproksimasi normal CLT pada Gamma, Poisson, Binomial, dan Beta (`n = 5` sampai `200`; `3.000` replikasi) memakai kriteria ganda Shapiro-Wilk dan Kolmogorov-Smirnov (`alpha = 0,05`).
2. Hasilnya membantah aturan seragam `n >= 30`: kemencengan ringan kerap cukup di `n = 10–20`, sedangkan data sangat menceng menuntut `n = 85` (Poisson `lambda = 0,5`), `n = 105–110+` (Beta `|skewness| sekitar 3,13`), dan `n = 60` pada data biaya medis nyata (`skewness = 1,51`).
3. Bagi Tugas Akhir, artikel ini mendampingi `kwak2017central` di Bab 3.6.3 untuk membenarkan pemeriksaan kemencengan dan penggunaan uji non-parametrik *Wilcoxon Signed-Rank Test*.

## Step 10: Research gap 3 lapis
1. **Klaim penulis:** perlu kajian lanjutan untuk data tak independen (*non-iid*), pencilan, heteroskedastisitas, estimator median/*trimmed mean*, serta transformasi seperti Box-Cox.
2. **Audit kritis:** anomali non-monoton akibat *single-pass stopping rule*, ketiadaan *Exponential* walau disebut di Bagian 2, dan salah sitasi nama jurnal Kwak & Kim (2017) di daftar pustaka.
3. **Lintas paper:** relevan dihubungkan dengan transformasi *Yeo-Johnson* (`yeo2000new`), deteksi pencilan *Chauvenet-type boxplot* (`lin2025tukey`), dan ukuran efek non-parametrik (`peres2026effect`).

## Radar red flags
- [x] Anomali non-monoton pada Tabel 3.1/3.2 akibat aturan berhenti satu kali lolos tanpa pengulangan seed.
- [x] Ketidaksesuaian cakupan teks (menyebut *Exponential*) dan salah sitasi jurnal Kwak & Kim (2017).
