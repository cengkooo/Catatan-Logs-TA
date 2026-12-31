---
title: "Assumption-Free Bounds for Cronbach's Alpha Under Arbitrary Missingness"
author: "Feng Ji, Yunxin Chen, Mark H. C. Lai, Biying Zhou"
year: 2026
venue: "arXiv:2612.26744v1 [stat.ME] (University of Toronto & University of Macau)"
citekey: "ji2026assumption"
tier: "tier-2"
doc_type: "paper"
dataset: "Simulasi faktorial penuh (9.600 dataset) & BFI neuroticism (N = 2.800, K = 5)"
metode: "Batas identifikasi parsial Manski untuk Cronbach's alpha via struktur kuadratik dan QP-bisection"
gap_utama: "Preprint belum peer-reviewed; optimisasi nonkonveks tanpa bukti optimum global; simulasi hanya 1 faktor berloading setara"
highlight_status: "pass"
highlight_pdf: "referensi/highlighted/71_artikel_2026_Assumption-Free Bounds for Cronbachs Alpha Under Arbitrary Missingness_BONGKAR.pdf"
tags:
  - literatur
  - paper-review
  - reliabilitas
  - cronbach-alpha
  - missing-data
---

# Bedah Kritis: Assumption-Free Bounds for Cronbach's Alpha Under Arbitrary Missingness

- **Penulis:** Ji, Chen, Lai, & Zhou (2026), University of Toronto & University of Macau
- **Venue / Status:** Preprint `arXiv:2612.26744v1 [stat.ME]`, 16 Desember 2026 (belum *peer-reviewed*; DOI `10.48550/arXiv.2612.26744`)
- **Citekey LaTeX:** `\cite{ji2026assumption}`
- **PDF highlight:** [71_artikel_2026_Assumption-Free Bounds for Cronbachs Alpha Under Arbitrary Missingness_BONGKAR.pdf](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/referensi/highlighted/71_artikel_2026_Assumption-Free%20Bounds%20for%20Cronbachs%20Alpha%20Under%20Arbitrary%20Missingness_BONGKAR.pdf)
- **Ringkasan komentar:** [Ringkasan_71_Ji2026.pdf](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/referensi/highlighted/_ringkasan/Ringkasan_71_Ji2026.pdf)

## Step 0 sampai Step 8 (ringkas terverifikasi)
- **Masalah:** ketika ada respons butir kuesioner yang hilang, metode konvensional (*listwise*, *pairwise*, imputasi, ML, MI) hanya menghasilkan satu titik *alpha* berbasis asumsi MCAR/MAR/MNAR yang tidak dapat diuji langsung dari data teramati.
- **Metode:** pendekatan identifikasi parsial Manski yang hanya membatasi setiap nilai hilang dalam rentang skor sah `[l_j, u_j]`. Kedua komponen varians *alpha* berbentuk kuadratik terhadap nilai hilang sehingga masalah diubah menjadi uji kelayakan *quadratic programming* (*QP-bisection*) dengan relaksasi kontinu konservatif dan *multistart* (3 titik jangkar + 30 titik acak). Tersedia aplikasi web di `https://alpha.feng-ji.org/`.
- **Hasil Simulasi (`960` kondisi × `10` replikasi = `9.600` dataset):** `518/960` kondisi (`54,0%`) meraih rerata batas bawah `>= 0,80`; tidak ada kondisi pada target `alpha_true = 0,80` yang lolos (karena *alpha* data diskret lengkap sudah `< 0,80` pada `2.018/2.400` dataset). Dari `7.271` dataset ber-*alpha* lengkap `>= 0,80`, sebanyak `2.020` (`27,8%`) jatuh di bawah `0,80` pada batas bawah setelah penghapusan data.
- **Hasil Empiris (`bfi` neurotisisme, `N = 2.800`, `K = 5`, skala 6 titik, `119/14.000 = 0,85%` sel hilang pada `106` responden):** enumerasi eksak `6^119` mustahil. Metode konvensional menghasilkan `alpha = 0,812` (*item-mean*) sampai `0,816` (*person-mean*; *listwise* `0,813`; PMM MI `0,814`), sedangkan batas tanpa asumsi berada di `[0,795, 0,818]` (di bawah `0,80`).
- **Limitasi & Audit:** interval adalah *identified set* (bukan *confidence interval* sampling; gabungan analitik Bonett 95% memberi `[0,783, 0,828]`). Belum dipraregistrasi, kode belum dirilis saat preprint terbit, hanya 10 replikasi/kondisi, optimisasi nonkonveks tidak menjamin optimum global, dan simulasi tidak menyertakan skala `< 5` kategori maupun pembandingan bias metode imputasi konvensional.

## Step 9: Sintesis 3 kalimat
1. Studi ini merumuskan batas identifikasi parsial tipe Manski untuk *Cronbach's alpha* tanpa asumsi MCAR/MAR/MNAR melalui struktur kuadratik dan *QP-bisection*; pada simulasi `9.600` dataset, batas bawah `>= 0,80` tercapai pada `54,0%` kondisi dan `27,8%` kasus lengkap `>= 0,80` turun di bawah ambang setelah data hilang.
2. Pada data BFI neurotisisme (`N = 2.800`, `0,85%` hilang), estimasi konvensional memberi `alpha = 0,812–0,816` sedangkan batas tanpa asumsi turun menjadi `[0,795, 0,818]`.
3. Bagi Tugas Akhir, artikel ini memperkuat standar pelaporan reliabilitas kuesioner uji dengar di Bab 3.6.3 (melaporkan jumlah/persen sel hilang dan memastikan kelengkapan respons responden).

## Step 10: Research gap 3 lapis
1. **Klaim penulis:** kerangka belum memadukan ketidakpastian sampling, batasan desain/substantif (misalnya *skip logic* atau ordering longitudinal), maupun perluasan ke *McDonald's omega*, koefisien H, dan *alpha* polikorik.
2. **Audit kritis:** masih berstatus preprint arXiv tanpa *peer review*, tidak dipraregistrasi, kode belum dipublikasikan pada saat v1, hanya 10 replikasi per kondisi, model simulasi terbatas 1 faktor berloading setara, dan optimisasi nonkonveks belum memberi jaminan optimum global.
3. **Lintas paper:** relevan digabungkan dengan panduan skala Likert (`ferrando2025likert`) untuk menekankan pencegahan data hilang dan validasi reliabilitas yang tepat sejak perancangan kuesioner uji dengar TA.

## Radar red flags
- [x] Preprint arXiv belum *peer-reviewed*; repositori kode belum dirilis saat v1.
- [x] Jumlah replikasi simulasi kecil (`10` replikasi/kondisi) dan model data terbatas satu faktor berloading setara.
- [x] Optimisasi nonkonveks tanpa bukti optimum global.
