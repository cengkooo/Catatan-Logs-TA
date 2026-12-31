---
title: Kamus Notasi & Glosarium Tugas Akhir
tags:
  - glosarium
  - notasi
  - matematika
---

# 📍 Kamus Notasi & Glosarium Tugas Akhir

Daftar istilah dan notasi matematis standar untuk menjaga konsistensi penulisan di draf bab dan LaTeX (`thesis.tex`).

---

## 🔣 Notasi Matematis

| Notasi | Makna / Definisi | Domain |
| :--- | :--- | :--- |
| $V$ | **Valence** (tingkat kesenangan emosi: negatif/sedih $\rightarrow$ positif/senang) | $[-1{,}0, +1{,}0]$ (skala normalisasi) atau $[1, 9]$ (skala statis mentah DEAM) |
| $A$ | **Arousal** (tingkat energi emosi: tenang/pasif $\rightarrow$ intens/berenergi) | $[-1{,}0, +1{,}0]$ (skala normalisasi) atau $[1, 9]$ (skala statis mentah DEAM) |
| $\mathbf{p}_k(t)$ | Titik posisi klip/lagu $k$ di ruang emosi pada waktu $t$: $(V_k(t), A_k(t))$ | $\mathbb{R}^2$ |
| $\vec{\mathbf{t}}_k$ | **Vektor trajektori** dinamis *mood* internal klip/lagu $k$: $\mathbf{p}_{\mathrm{outro}, k} - \mathbf{p}_{\mathrm{intro}, k}$ (selaras dengan Persamaan `eq:traj-vec` di Bab III) | $\mathbb{R}^2$ |
| $\theta_k$ | Sudut arah pergerakan *mood* klip/lagu: $\mathrm{atan2}(\Delta A_k, \Delta V_k)$ | $[-\pi, \pi]$ |
| $\mathcal{S}$ | **Boundary Smoothness** (rata-rata jarak diskontinuitas emosi pada batas *outro-intro* antarlagu berurutan) | $\mathbb{R}^+$ |
| $\mathcal{E}$ | **Evenness Index** (variansi sampel jarak langkah RMSE ternormalisasi antarlagu berurutan; keseragaman distribusi langkah) | $\mathbb{R}^+$ |
| $\mathcal{BJC}$ | **Boundary Jump Cost** (penalti lompatan emosi per pasangan batas *outro-intro* $\lVert \mathbf{p}_{\mathrm{outro}}(L_{j-1}) - \mathbf{p}_{\mathrm{intro}}(L_k) \rVert_2$) | $\mathbb{R}^+$ |
| $\mathcal{CBJC}$ | **Cumulative Boundary Jump Cost** (akumulasi $\mathcal{BJC}$ lintas seluruh transisi pada satu daftar putar sepanjang $M$; $\mathcal{CBJC} = (M-1)\mathcal{S}$ pada $M$ tetap) | $\mathbb{R}^+$ |

---

## 📖 Istilah Kunci Baku (Glosarium Tunggal Bab I sampai Bab V)

> [!important] Aturan Satu Konsep = Satu Istilah Baku
> Gunakan tepat istilah baku pada kolom tengah di seluruh naskah (Bab I sampai Bab V). Istilah asing ditulis *miring* beserta padanan Indonesia hanya pada kemunculan pertama; selanjutnya pakai satu bentuk tetap.

| Kelompok Konsep | Istilah Baku Resmi | Definisi & Aturan Pemakaian |
| :--- | :--- | :--- |
| **Uji dengar manusia** | `uji persepsi pendengar` (*user listening study*) | Istilah payung tunggal (menggantikan *uji psikoakustik manusia*, *uji persepsi subjektif*, *pengujian persepsi manusia*). Sebut `Blind A/B Listening Test` tegas sebagai **desain/metode pelaksanaannya**. |
| **Trajektori internal** | `trajektori dinamis mood` | Menggantikan *trajektori emosi internal*, *dinamika internal*, dan variasi serupa. Gunakan `vektor trajektori` ($\vec{\mathbf{t}}_k$) khusus untuk representasi matematisnya. |
| **Konsep afektif** | `emosi` / `mood` / `afektif` | Pisahkan maknanya: `emosi` untuk keadaan atau kuadran terukur (*Valence-Arousal*), `mood` untuk suasana hati musik/konteks mendengarkan (seperti *mood arc*), dan `afektif` sebagai kata sifat ruang/lintasan. |
| **Masalah & penalti batas** | `The Boundary Jump Problem` / `Boundary Jump Cost` ($\mathcal{BJC}$) / `Cumulative Boundary Jump Cost` ($\mathcal{CBJC}$) | Bedakan tegas masalah dari metrik/penalti. Ketiganya wajib didefinisikan di Subbab 1.1 sebelum muncul di Rumusan Masalah dan Tujuan. |
| **Penelusuran kandidat** | `penelusuran kandidat KNN` (*KNN candidate retrieval*) | Menggantikan variasi *mengambil kandidat lagu* atau penulisan Inggris berulang tanpa konsistensi. |
| **Objek data DEAM** | `klip` (45 detik) sebagai proksi `lagu` | Tegaskan sejak Subbab 1.1 bahwa korpus DEAM berisi **klip** 45 detik (segmen stabil detik ke-15,0 sampai ke-44,5) yang dipakai sebagai proksi **lagu**. |
| **Evaluasi komputasional** | `metrik komputasional objektif` | Menggantikan *metrik komputasional*, *evaluasi komputasional GPU*, dan *metrik objektif*. Rincian perangkat keras GPU dijelaskan di Bab III. |
| **Model pembanding** | `model usulan`, `model acuan` (*static-point matching*), dan `model kontrol` (`Random Retrieval`) | Selalu sebut peran ketiga model secara konsisten (terutama pada perhitungan `540` daftar putar di Tujuan #2 dan Bab III). |
| **Lintasan target** | `mood arc` | Pola lintasan perubahan *mood* yang direncanakan sepanjang daftar putar (mis. dari relaksasi menuju fokus berenergi tinggi). |
| **Pencocokan statis** | `static-point matching` | Pendekatan konvensional yang memilih lagu hanya berdasarkan satu nilai rata-rata $(\bar{V}, \bar{A})$ seluruh durasi lagu. |
| **Penyelarasan arah** | `trajectory alignment` | Penyelarasan arah `vektor trajektori` internal lagu terhadap vektor target transisi daftar putar. |
| **Dataset utama** | `DEAM` (*Database for Emotion Analysis in Music*) | Korpus 1.802 klip musik berdurasi 45 detik dengan anotasi kontinu *Valence-Arousal* berfrekuensi 2 Hz (Aljanaki et al., 2017). |
