---
title: "Enhancing K-nearest neighbor algorithm: a comprehensive review and performance analysis of modifications"
author: "Rajib Kumar Halder, Mohammed Nasir Uddin, Md. Ashraf Uddin, Sunil Aryal, Ansam Khraisat"
year: 2024
venue: "Journal of Big Data, Vol. 11, Article 113 (SpringerOpen)"
citekey: "halder2024enhancing"
tier: "tier-2"
doc_type: "survey"
dataset: "43 studi terpilih (1967-2022) dari 1.056 kandidat; tanpa eksperimen benchmark ulang mandiri"
metode: "Taksonomi I/O-based, main-memory-based, dan paralel/terdistribusi untuk 31 kNN Search dan 12 kNN Join"
gap_utama: "Kualitas bibliografi lemah (Wikipedia/Medium); kontradiksi klaim exact vs aproksimasi; tanpa benchmark ulang seragam"
highlight_status: "pass"
highlight_pdf: "referensi/highlighted/70_artikel_2024_Enhancing K-nearest neighbor algorithm a comprehensive review and performance analysis of modifications_BONGKAR.pdf"
tags:
  - literatur
  - paper-review
  - knn
  - survey
---

# Bedah Kritis: Enhancing K-nearest neighbor algorithm

- **Penulis:** Halder, Uddin, Uddin, Aryal, & Khraisat (2024), Jagannath University & Deakin University
- **Venue / Status:** *Journal of Big Data*, 2024, 11:113 (peer-reviewed, open access CC BY 4.0, DOI `10.1186/s40537-024-00973-y`)
- **Citekey LaTeX:** `\cite{halder2024enhancing}`
- **PDF highlight:** [70_artikel_2024_Enhancing K-nearest neighbor algorithm a comprehensive review and performance analysis of modifications_BONGKAR.pdf](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/referensi/highlighted/70_artikel_2024_Enhancing%20K-nearest%20neighbor%20algorithm%20a%20comprehensive%20review%20and%20performance%20analysis%20of%20modifications_BONGKAR.pdf)
- **Ringkasan komentar:** [Ringkasan_70_Halder2024.pdf](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/referensi/highlighted/_ringkasan/Ringkasan_70_Halder2024.pdf)

## Step 0 sampai Step 8 (ringkas terverifikasi)
- **Cakupan & Taksonomi:** menyaring `43` artikel (1967–2022) dari `1.056` studi menjadi `31` metode *kNN Search* dan `12` metode *kNN Join*, dikelompokkan dalam paradigma *I/O-based*, *main-memory-based*, serta paralel/terdistribusi, disertai tautan kode GitHub (`github.com/rajib1346/kNN`).
- **Temuan Teknis Berguna:** definisi formal *kNN Search* (Definisi 1) vs *kNN Join* (Definisi 2), kompleksitas *brute-force* Euclidean `O(nd)` per kueri (relevan menegaskan bahwa pencarian eksak memadai pada korpus kecil DEAM `1.802` klip), serta kepekaan KNN terhadap pilihan `k`, metrik jarak, derau, dan pencilan.
- **Audit Forensik & Red Flags Berat:**
  - *Mutu bibliografi:* Tabel 1 (hal. 10) mencantumkan `Wikipedia` dan `ResearchGate` dalam pencarian PRISMA; referensi `[1]` menyitasi Wikipedia, `[73]` menyitasi blog Medium (untuk ENN!), dan `[100]` menyitasi CiteSeerX tanpa tahun.
  - *Kontradiksi klaim exact:* survei mengaku fokus pada *exact kNN*, tetapi Tabel 5 / hal. 43 mengakui *k-d tree* sering menghasilkan aproksimasi, dan *VA+-file* juga memakai aproksimasi.
  - *Ketiadaan benchmark seragam:* Tabel 4 dan Tabel 5 menyalin angka heterogen dari masing-masing studi (termasuk `"Dataset: Unknown"`, `"0 s (After dataset optimization)"`, serta rasio *speed-up* Gorder atas MuX `0,59` yang `< 1`); pernyataan data hal. 49 menulis `"No datasets were generated or analysed"`.
  - *Kontradiksi redaksional:* hal. 11 menulis bahwa artikel *data mining* dan *machine learning* dikecualikan; Tabel 2 menulis `Classical kNN` `O(n)` tanpa faktor `d`.

## Step 9: Sintesis 3 kalimat
1. Survei *Journal of Big Data* 2024 ini mengklasifikasikan `31` metode *kNN Search* dan `12` metode *kNN Join* (`43` studi, 1967–2022) ke dalam paradigma *I/O-based*, *main-memory-based*, dan paralel/terdistribusi beserta tautan repositori GitHub.
2. Naskah tidak menjalankan *benchmark* ulang secara seragam, melainkan mengompilasi deskripsi kualitatif dan angka heterogen yang disalin dari literatur primer.
3. Bagi Tugas Akhir, survei ini hanya layak dikutip selektif pada Bab 2/3.4 untuk taksonomi konseptual, kompleksitas *brute-force* `O(nd)`, dan sensitivitas hyperparameter `k`, dengan tetap merujuk sumber primer klasik (Cover & Hart 1967) dan `pedregosa2011scikit`.

## Step 10: Research gap 3 lapis
1. **Klaim penulis:** mengusulkan *Region-Based Neighbors Searching Classification Algorithm* berbasis radius dan *ensemble learning*, namun belum diimplementasikan maupun dievaluasi empiris.
2. **Audit kritis:** mutu sumber rujukan lemah (Wikipedia, Medium, CiteSeerX tanpa tahun), kontradiksi klaim *exact kNN*, tanpa eksperimen pembanding seragam, dan klaim `"no datasets analysed"` di akhir naskah.
3. **Lintas paper:** untuk landasan implementasi KNN baseline (`gaur2023mooddynamic`), wajib disandingkan dengan pustaka `scikit-learn` (`pedregosa2011scikit`) dan audit pencilan (`lin2025tukey`).

## Radar red flags
- [x] Rujukan sekunder/non-ilmiah (Wikipedia, blog Medium, CiteSeerX tanpa tahun).
- [x] Tidak ada benchmark ulang seragam; klaim `"no datasets analysed"` bertentangan dengan judul.
- [x] Kontradiksi cakupan *exact* vs aproksimasi serta beberapa salah ketik (`xcels`, `Precession`, `ABCD.py`).
