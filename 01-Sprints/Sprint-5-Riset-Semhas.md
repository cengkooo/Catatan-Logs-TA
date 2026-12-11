---
title: "Sprint S5 / Fase B (T1–T5): Penelitian Penuh, Bab IV–V, Daftar 25 Mei, & Semhas Juni 2027"
status: "TODO"
tags:
  - sprint
  - fase-b
  - semhas
  - eksperimen
  - user-study
  - bab4
  - bab5
window: "2027-03-01 → 2027-06-30"
deadline: 2027-05-25
updated: 2026-12-11
---

# 🚀 Fase B (Sprint T1–T5): Penelitian Penuh, Bab IV–V, & Sidang Akhir (Semhas)

> [!info] Keunggulan Kapasitas Fase B (1 Maret sampai Juni 2027)
> Karena tidak ada mata kuliah lain selain TA 1 dan TA 2, Anda memiliki **12 minggu efektif penuh** (`1 Maret` sampai `25 Mei 2027`) untuk menuntaskan eksperimen komputasional, *Blind A/B Listening Test*, serta penulisan Bab IV dan V.
> - **Hard Deadline Penelitian Selesai & Daftar Semhas:** **Selasa, 25 Mei 2027**.
> - **Target Pelaksanaan Semhas:** **Juni 2027**.
> - **Rencana Induk:** [[Roadmap-Sempro]] · [[Master-Dashboard]]

- **Status:** `TODO`
- **Window:** Senin, 1 Maret sampai Rabu, 30 Juni 2027
- **Kapasitas Kerja:** 4–5 jam/hari kerja (Senin–Jumat)

---

## 🔬 Sprint T1 (1–28 Maret 2027): Eksperimen Komputasional Penuh & Uji Ablasi

- [ ] **T1-01** Integrasi *Song-Level Holdout Split* ke `proposed_trajectory/` *(Minggu 1: 1–7 Mar)*
  - Hubungkan manifest split (`80%` indeks basis = 1.442 lagu, `20%` uji validasi = 360 lagu) dari `EXPERIMENT/Code/baseline_gaur/experiments/splits/` agar tidak ada kebocoran data lintas klip.
  - Lakukan penalaan bobot (`w_audio`, `w_traj`, `w_bjc`) pada himpunan validasi dengan `seed=42`.
- [ ] **T1-02** Eksekusi Benchmark Otomatis **540 *Batch Run*** *(Minggu 2: 8–14 Mar)*
  - Jalankan pengujian pada 4 konfigurasi rute (diagonal Q3->Q1, relaksasi Q1->Q4, peningkatan energi Q4->Q1, katarsis Q2->Q4) dan panjang playlist $M \in \{5, 10, 15\}$.
  - Bandingkan 3 model: **Model Usulan (Trajectory ON)**, **Replikasi Baseline Gaur**, dan **Kontrol Acak**. Simpan seluruh keluaran metrik ($\mathcal{S}$, $\mathcal{E}$, $\mathcal{CBJC}$, PCC) ke CSV terstruktur.
- [ ] **T1-03** Uji Ablasi Terkontrol & Analisis Statistik Wilcoxon *(Minggu 3: 15–21 Mar)*
  - Jalankan perbandingan berpasangan identik antara **Trajectory Filter OFF** (`trajectory_filter=False`) vs **Trajectory Filter ON** (`trajectory_filter=True`).
  - Lakukan analisis batas ambang variabilitas intra-lagu ($\epsilon$-threshold) dan uji signifikansi **Wilcoxon Signed-Rank Test** ($\alpha = 0{,}05$).
  - Bangkitkan seluruh grafik visualisasi hasil eksperimen dengan resolusi minimal **300 dpi** untuk Bab IV.
- [ ] **T1-04** Penguatan Unit Test & Dokumentasi *Code Walkthrough* *(Minggu 4: 22–28 Mar)*
  - Buat direktori `tests/` berisi unit test (`pytest`) untuk ekstraksi trajektori, $\mathcal{BJC}$, $\mathcal{S}$, $\mathcal{E}$, dan generator playlist.
  - Lengkapi docstring dan perbarui [[09-Peta-Kode-Code-Walkthrough]] agar siap menghadapi sesi *Code Walkthrough* (10% bobot Sidang Akhir).
  - Bimbingan progres komputasional kepada Pak Hafiz (Rabu, 24 Mar atau 31 Mar).

---

## 🎧 Sprint T2 (29 Maret – 25 April 2027): *Blind A/B User Listening Study* ($N \ge 30$)

*(Catatan: Jika saat Sempro penguji menyesuaikan format/jumlah responden uji dengar, sesuaikan target di bawah tanpa mengubah jadwal akhir April.)*

- [ ] **T2-01** Pembuatan 6 Pasang Stimulus Audio Terisolasi 30 Detik *(Minggu 1: 29 Mar – 4 Apr)*
  - Pilih masing-masing 2 pasang sambungan trek dari 3 rute utama (Q3->Q1, Q1->Q4, Q4->Q1) hasil Sprint T1.
  - Potong dan sambungkan menjadi klip 30 detik (`15 detik outro lagu 1 + 15 detik intro lagu 2`) untuk Versi A vs Versi B dengan urutan teracak seimbang (*counterbalanced*).
- [ ] **T2-02** Penyiapan Instrumen, *Informed Consent*, & Pilot Test *(Minggu 2: 5–11 Apr)*
  - Siapkan lembar persetujuan sadar (*informed consent*) dan sistem anonimisasi kode responden (`R01` sampai `R30`) sesuai UU PDP No. 27/2022.
  - Siapkan kuesioner skala Likert 5 poin (3 dimensi: *transition smoothness*, *acoustic & energy continuity*, *emotional naturalness*) dan uji coba (*pilot test*) ke 2–3 rekan.
- [ ] **T2-03** Pengumpulan Data Minimal **$N = 30$ Responden** *(Minggu 3: 12–18 Apr)*
  - Rekrut mahasiswa/dewasa muda (usia 19–25 tahun, pendengar aktif musik $\ge 1$ jam/hari) dan jalankan sesi dengar terkontrol (penyuara telinga tertutup, 65–70 dB SPL, durasi ~15 menit/orang).
- [ ] **T2-04** Analisis Statistik Persepsi Manusia *(Minggu 4: 19–25 Apr)*
  - Hitung reliabilitas instrumen **Cronbach's Alpha** (target $\ge 0{,}70$).
  - Jalankan uji **Wilcoxon Signed-Rank** pada skor MOS (Usulan vs Gaur) dan **korelasi Spearman** antara metrik objektif ($\mathcal{S}$, $\mathcal{BJC}$) dan MOS manusia.
  - Bimbingan hasil uji dengar ke Pak Hafiz.

---

## ✍️ Sprint T3 (26 April – 18 Mei 2027): Penulisan Bab IV, Bab V, & Integrasi Laporan Akhir

- [ ] **T3-01** Penulisan Bab IV (`chapters/chapter-4.tex`: Hasil dan Pembahasan) *(26 Apr – 5 Mei)*
  - Sajikan subbab hasil eksperimen 540 *batch run*, hasil uji ablasi ON vs OFF, hasil *Blind A/B Listening Test* & korelasi Spearman, analisis sensitivitas / kasus batas ambang, serta pembahasan komprehensif menjawab 3 Rumusan Masalah dan keterbatasannya.
- [ ] **T3-02** Penulisan Bab V (`chapters/chapter-5.tex`), Abstrak, & Lampiran *(6–12 Mei)*
  - Tulis kesimpulan tegas (menjawab 3 RM berbasis angka hasil uji) dan saran penelitian lanjutan.
  - Lengkapi `abstract-id.tex`, `abstract-en.tex`, `forewords.tex`, serta `appendix.tex` (peta kode, rincian kuesioner, dan ringkasan data).
- [ ] **T3-03** Bimbingan Intensif Mingguan TA 2 *(Rab 28 Apr, Rab 5 Mei, Rab 12 Mei)*
  - Pastikan revisi dari Pak Hafiz diterapkan bertahap di Git (hindari commit massal menjelang tenggat sesuai aturan Pedoman TA) dan simpan log sesi AI yang relevan untuk arsip bukti integritas.

---

## 📋 Sprint T4 (19–25 Mei 2027): Turnitin Final, ACC Pembimbing, & Daftar Semhas

- [ ] **T4-01** Uji Turnitin / iThenticate Final & Parafrase Akhir *(Kam–Sen, 13–17 Mei)*
  - Pastikan **Similarity Index $\le 25\%$** (eksklusi daftar pustaka) dan **kutipan langsung $\le 10\%$**.
- [ ] **T4-02** Pembaruan Akhir `chapters/ai-statement.tex` & Kompilasi `thesis.pdf` Lengkap *(Sel, 18 Mei)*
  - Pastikan format UNESCO (`twoside` untuk cetak bolak-balik versi final), nomor tabel/gambar/persamaan, daftar isi, dan seluruh lampiran rapi 0 error.
- [ ] **T4-03** **Bimbingan Final & ACC Semhas** bersama Pak Hafiz *(Rab, 19 Mei, 14.00–15.30 WIB)*
  - Dapatkan ACC Sidang Akhir, tanda tangan lembar pengesahan/persetujuan sidang, dan verifikasi Kartu Kendali bimbingan TA 2.
- [ ] **T4-04** Kelengkapan Berkas `administrasi-ta/forms/02-sidang-akhir/` & Transkrip $\ge 140$ SKS *(Kam–Sen, 20–24 Mei)*
  - Lengkapi `surat_cek_turnitin.tex`, `surat_penyelesaian_ta.tex`, `pernyataan_sidang_yudisium.tex`, dan verifikasi nilai TA 1 sudah lulus.
- [ ] **T4-05** **SUBMIT Pendaftaran Semhas** *(Sel, 25 Mei 2027 — HARD DEADLINE)*
  - Unggah seluruh berkas ke TASYS / Prodi IF dan simpan bukti terdaftar Sidang Akhir.

---

## 🎓 Sprint T5 (26 Mei – Juni 2027): Persiapan *Code Walkthrough*, Semhas, Revisi, & Open Data

- [ ] **T5-01** Penyusunan Slide Sidang Akhir & Demo Sistem *(26 Mei – 2 Jun)*
  - Alokasi waktu Sidang Akhir tertutup (total 85 menit): **15 menit Presentasi + Demo**, **50 menit Tanya Jawab + Code Walkthrough**.
- [ ] **T5-02** Latihan **Code Walkthrough (Bobot 10%)**
  - Kuasai alur eksekusi baris demi baris dari `deam_loader.py` -> `trajectory_extractor.py` -> `stage1_knn.py` -> `trajectory_alignment.py` -> `proposed_generator.py` -> `trajectory_metrics.py`, serta jawab simulasi skenario *"what-if"* (perubahan $K$, bobot $w$, ukuran jendela filter, dan *holdout split*).
- [ ] **T5-03** Pengingat H-3 & H-1 ke Pembimbing dan 2 Dosen Penguji, lalu **Eksekusi Sidang Akhir / Semhas (Juni 2027)**.
- [ ] **T5-04** Penyelesaian Revisi Pasca-Sidang sesuai batas waktu resmi ITERA:
  - **Revisi Minor:** Maksimal **14 hari kerja**.
  - **Revisi Sedang:** Maksimal **30 hari kalender**.
  - **Revisi Mayor:** Maksimal **60 hari kalender** (dengan izin Koordinator TA).
  - Lengkapi `daftar_perbaikan.tex` dan cetak naskah final **wajib bolak-balik (*mirror margins*)** standar UNESCO HVS 75 gsm.
- [ ] **T5-05** **Kewajiban Open Data (BAB 5.9)** *(Maksimal 30 hari pasca-lulus sidang)*
  - Publikasikan seluruh kode sumber, unit test, manifest split, dan artefak data evaluasi (mematuhi lisensi DEAM) secara terbuka di GitHub / Zenodo / Repositori ITERA.
