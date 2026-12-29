---
title: "Rencana Perbaikan Referensi, Audit Klaim Sitasi, dan Penambahan Sumber Primer-Sekunder-Tersier"
tags:
  - todolist
  - referensi
  - sitasi
  - bibtex
  - audit-naskah
  - sempro
  - pedoman-ta
status: "DONE_WITH_ADVISOR_CHECK"
target_output: "references.bib bersih & terverifikasi + Bab I-III akurat sesuai PDF asli + daftar pustaka lengkap (Primer/Sekunder/Tersier)"
last_updated: "2026-12-30"
source_ref: "proposal-penelitian-andryano-123140205/references.bib"
aliases:
  - Plan Fix References
  - Audit dan Perbaikan Sitasi TA
---

# 🛠️ PLAN-FIX-REFERENCES: Perbaikan Metadata, Audit Klaim Sitasi, & Pelengkapan Referensi TA

> **Tujuan Dokumen:** Panduan kerja bertahap (*fase per fase*) untuk membereskan dua agenda kritis sebelum Seminar Proposal (Sempro):
> 1. **Perbaikan Akurasi Sitasi:** Koreksi metadata `references.bib` yang keliru, penghapusan entri tidak relevan, penambahan DOI resmi, serta perbaikan klaim/angka di Bab I–III yang tidak sesuai dengan PDF sumber asli.
> 2. **Pelengkapan Struktur Referensi:** Penambahan dan aktivasi sitasi **Primer** *(bebas tahun)*, **Sekunder** *(minimal 2022)*, dan **Tersier** *(minimal 2022)* tanpa fabrikasi/halusinasi referensi.

> [!WARNING] Guardrail Integritas Akademik (`AGENTS.md` & [[01-kebijakan-ai-dan-integritas.md]])
> - **DILARANG** menyalin sitasi/DOI/judul dari ingatan AI atau *snippet* sekunder tanpa mengunduh dan memverifikasi PDF/laman resmi sumber asli.
> - **Wajib Commit Git Berkala:** Lakukan commit terpisah per fase dengan pesan informatif (hindari *commit* massal di akhir).
> - **Acuan Pedoman:** [[09-pedoman-ta-itera-lengkap.md]] (Subbab 8.7 & Tabel 5.9) serta [[04-format-penulisan-unesco.md]].

---

> [!SUCCESS] Pembaruan Akhir `Padat-2B` (30 Desember 2026)
> Audit & perbaikan `references.bib` sudah selesai dijalankan pada base `b0979c0`: **`55` referensi aktif** (`0` *orphan*, `0` *missing*, `0` warning BibTeX), **`44/55 (80,0%)` ber-DOI**, **`2022-2026 = 28/55 (50,9%)` (LULUS Tabel 5.9)**, **`2024-2026 = 18/55 (32,7%)`**, **`2025-2026 = 13/55 (23,6%)`**, serta 3 *citekey* sudah diseragamkan (`wen2026leakage`, `belaref2026datadriven`, `wang2025remast`). Bug penulis/venue `abdalla2024emotion` (`Răzvan Andonie`, `arXiv:2406.08623`), `month={11}` `spotify2024webapi`, dan TikZ `chapter-3.tex:19` (`55 referensi akademik`) sudah dibereskan. Sisa satu agenda non-teknis: konfirmasi kebijakan **70% (Subbab 8.7) vs 50% (Tabel 5.9)** ke Pak Hafiz lewat **Q4** di [[02-Bank-Pertanyaan-Dosen]].

## 📊 0. Snapshot Baseline Audit (28 Desember 2026 — Historis)

| Metrik Audit | Kondisi Saat Ini | Target / Ketentuan | Status |
| :--- | :--- | :--- | :---: |
| **Total entri `references.bib`** | 35 entri (10 tidak terpakai) | Bersih (hanya entri relevan & aktif) | ⚠️ Perlu bersih-bersih |
| **Sitasi aktif (`thesis.bbl`)** | **25 unik** (0 *broken citation*) | Min. **15 sumber** (Subbab 8.7) | ✅ Terpenuhi |
| **Sebaran sitasi per bab** | Bab I: 13 unik (17 token) · Bab II: 22 unik (37 token) · Bab III: 13 unik (20 token) | Proporsional & tiap klaim bersumber | ⚠️ Perlu pelengkapan Bab I & III |
| **Kebaruan 2024–2026 (3 thn terakhir)** | **9/25 (36,0%)** | Min. **70%** (Subbab 8.7 & Template Word) | ❌ Belum terpenuhi |
| **Kebaruan 2022–2026 (5 thn terakhir)** | **17/25 (68,0%)** | Min. **50%** (Tabel 5.9) | ✅ Terpenuhi |
| **Aturan tahun kustom pengguna** | Primer & buku bebas tahun · Sekunder (`eerola2026metaanalysis` 2026) & Tersier (`ricci2022recommender` 2022) $\ge 2022$ | Tetap $\ge 2022$ untuk sekunder/tersier baru | ✅ Terpenuhi |
| **Kelengkapan DOI** | **9/25** entri terisi DOI | Cantumkan DOI bila tersedia (Template Word) | ⚠️ Perlu dilengkapi |
| **Akurasi klaim vs PDF lokal** | **12 temuan ketidaksesuaian** (7 risiko tinggi) | **0 klaim fiktif/salah atribusi** | ❌ Kritis |
| **Sinkronisasi teks TikZ Bab III** | Tertulis *"kajian 23 paper primer"* (`chapter-3.tex:19`) | Selaras jumlah & jenis di `thesis.bbl` | ⚠️ Tidak sinkron |

**Komposisi 25 sumber aktif saat ini:** 6 jurnal primer · 4 *preprint* arXiv · 9 prosiding konferensi *(catatan: `kang2025unified` perlu dicek apakah prosiding atau preprint)* · 1 tesis sarjana (`gaur2023mooddynamic`) · 3 buku teks · 1 *handbook* (`ricci2022recommender`) · 1 *meta-analysis* (`eerola2026metaanalysis`).

> [!NOTE] Entri yang Sudah Terverifikasi Cocok dengan PDF Lokal
> `russell1980circumplex`, `aljanaki2017developing`, `bontempelli2022flowmoods`, dan `gaur2023mooddynamic` telah terverifikasi sesuai dengan PDF lokalnya. Entri lain yang tidak punya PDF lokal (`gaur2024smooth`) atau belum dicek isinya baris demi baris tetap dijadwalkan *spot-check* di Fase 1/7.

---

## 🗺️ Peta Alur Eksekusi

```mermaid
flowchart TD
    F1["Fase 1: Bersih-bersih & Koreksi Metadata references.bib"] --> F2["Fase 2: Perbaikan Klaim Naskah Bab I-III & Statistik DEAM"]
    F2 --> F3["Fase 3: Sinkronisasi Obsidian, Eksperimen/docs & TikZ"]
    F3 --> F4["Fase 4: Aktivasi Sumber Primer yang Sudah Ada di Repo"]
    F4 --> F5["Fase 5: Cari, Verifikasi & Tambah Sumber Primer Baru"]
    F5 --> F6["Fase 6: Tambah Sumber Sekunder & Tersier (Min. 2022)"]
    F6 --> F7["Fase 7: Kompilasi LaTeX, Audit Otomatis & Evaluasi Rasio 70%"]
```

---

# BAGIAN 1: Perbaikan Metadata `references.bib` & Audit Klaim Naskah

## Fase 1 — Pembersihan & Koreksi Metadata `proposal-penelitian-andryano-123140205/references.bib`

**Target:** 0 entri sampah, 0 salah nomor arXiv/tahun/penulis, dan seluruh DOI yang tersedia di PDF lokal / laman penerbit terisi lengkap.

### 1.1 Hapus / Arsipkan Entri Tidak Terpakai & Tidak Relevan
- [ ] Backup dulu `proposal-penelitian-andryano-123140205/references.bib` (atau pastikan repositori git bersih).
- [x] Hapus **5 entri sisa template** yang tidak disitasi:
  - [x] `knuth2001art` (`@book`)
  - [x] `Vogels2006Am` (`@INPROCEEDINGS`)
  - [x] `Ivanny2014Banding` (`@article`)
  - [x] `Suryanto2019MAE` (`@article`)
  - [x] `cort2005maermse` (`@article`)
- [x] Hapus **1 entri tidak relevan** (tidak terkait topik playlist/MER):
  - [x] `divekar2023synthesizrr` (`@article`, *SynthesizRR*)
- [x] *(Pertahankan dulu)* **4 entri kandidat lokal** untuk Fase 4: `defferrard2017fma`, `yang2007music`, `liu2024leveraging`, `abdalla2024emotion`.

### 1.2 Koreksi Metadata Keliru Berdasarkan PDF Lokal

| Citekey | Masalah di `references.bib` Saat Ini | Data Aktual di PDF Lokal | Tindakan Spesifik |
| :--- | :--- | :--- | :--- |
| `wen2025leakage` | `arXiv:2510.12345`, `year={2025}` | **`arXiv:2610.23063v1 [cs.SD]`**, 16 Okt 2026 (`referensi/08_...pdf`) | [x] Ubah `journal`/`eprint` ke `arXiv:2610.23063` dan `year={2026}`. *(Opsional: ubah key jadi `wen2026leakage` dengan find-replace serentak di semua `.tex` atau biarkan key lama demi stabilitas)* |
| `belaref2024datadriven` | `arXiv:2406.16843`, `year={2024}` | **`arXiv:2606.16843v1 [cs.CL]`**, 15 Jun 2026 (`.../referensi/23_...pdf`, *submitted to IEEE*) | [x] Ubah `arXiv:2406.16843` → `arXiv:2606.16843` dan `year={2026}`. *(Opsional: rename key ke `belaref2026datadriven` serentak di semua `.tex`)* |
| `kang2025unified` | Tertulis `@inproceedings` `ISMIR 2025` | PDF lokal adalah preprint **`arXiv:2502.03979v3 [cs.SD]`**, 2 Okt 2026 (`referensi/09_...pdf`) | [x] Cek manual laman resmi/DBLP ISMIR 2025. Bila terbit resmi, lengkapi halaman & DOI ISMIR; bila belum/hanya preprint, ubah ke `@article`/`@misc` `arXiv:2502.03979` (`year={2026}` untuk v3) |
| `daikoku2022agreement` | Penulis ke-5 tertulis `Taiki Shimozono` & urutan penulis berbeda | Header PDF (`referensi/13_...pdf`): `Hideo Daikoku, Shenghao Ding, Emmanouil Benetos, Anna Lomax Chairetakis Wood, Taiki Shimizono, Ujwal Sriharsha Sanne, Shinya Fujii, Patrick E. Savage` | [x] Koreksi ejaan menjadi `Shimizono, Taiki` dan selaraskan urutan lengkap seluruh 8 penulis sesuai PDF |
| `schweiger2025impact` | Tanpa DOI & penulis ke-4 tertulis `Eva Zangerle` | PDF (`referensi/15_...pdf`): **DOI `10.1140/epjds/s13688-025-00531-3`**, header hanya memuat 3 penulis: **Harald Schweiger, Emilia Parada-Cabaleiro, Markus Schedl** *(Zangerle hanya muncul di ref [44])* | [x] Tambahkan `doi={10.1140/epjds/s13688-025-00531-3}` dan hapus `Eva Zangerle` dari field `author` (verifikasi halaman akhir / PDF asli) |
| `sun2025feature` | Tanpa DOI; tertulis `vol. 15, p. 29200` | PDF (`referensi/19_...pdf`): status *Article in Press* (diterima 14 Nov 2025), **DOI `10.1038/s41598-025-29200-1`** | [x] Tambahkan `doi={10.1038/s41598-025-29200-1}`; cek laman Nature/Scientific Reports untuk volume, tahun terbit final, dan nomor artikel |

### 1.3 Verifikasi Eksternal & Pelengkapan DOI yang Belum Ada
- [ ] **`wang2024remast`:** PDF lokal (`.../referensi/22_...pdf`) adalah `arXiv:2305.08029v3 [cs.SD]` (27 Jul 2024) dan tidak memuat DOI/vol/halaman IEEE TAC. Cek langsung di IEEE Xplore untuk memastikan `doi={10.1109/TAFFC.2024.3486224}`, `volume={16}`, `number={2}`, `pages={1016--1030}`, dan **tahun publikasi resmi** (2024 vs 2025).
- [ ] **`gaur2024smooth`:** Tidak ada PDF lokal di folder `referensi/`. Cek langsung di SpringerLink (`https://doi.org/10.1007/978-3-031-56992-0_11`) untuk memastikan judul, daftar penulis, volume `LNCS 14633`, dan halaman `162--178`.
- [ ] **Lengkapi DOI / `eprint` arXiv** untuk entri aktif lainnya dari laman resmi (ACM DL, Springer, ICLR/OpenReview, arXiv):
  - [x] `delbouys2018mood` (PDF lokal mencatat `arXiv:1809.07276v1`, 19 Sep 2018; cek DOI ISMIR 2018 jika ada)
  - [x] `meyes2019ablation` (PDF lokal mencatat `arXiv:1901.08644v2`, 18 Feb 2019; tambah `doi={10.48550/arXiv.1901.08644}` jika berlaku)
  - [x] `bendada2023scalable` (PDF lokal mencatat `arXiv:2304.09061v1`, 12 Apr 2023; cek DOI ACM SIGIR '23)
  - [x] `tomasi2023automatic` (PDF lokal mencatat `arXiv:2310.09123v1`, 13 Okt 2023; cek DOI ACM KDD '23)
  - [x] `li2024mert` (PDF lokal mencatat `arXiv:2306.00107v5`, ICLR 2024; cek URL/OpenReview/DOI resmi)
  - [ ] `cardoso2011moodetector` (cek URL/prosiding INForum 2011 resmi)
  - [ ] Buku teks & *handbook* (`yang2011music`, `knees2016music`, `muller2021fundamentals`, `ricci2022recommender`): lengkapi ISBN / DOI buku bila tersedia.
- [ ] **Checkpoint Git Fase 1:** `git commit -m "chore(bib): clean template entries and fix arXiv/author/DOI metadata"`.

---

## Fase 2 — Koreksi Klaim Naskah (Bab I, II, III) agar 100% Sesuai PDF Asli

**Target:** Menghilangkan seluruh angka tanpa bukti, salah atribusi, dan pencampuran domain pada `chapters/chapter-1.tex`, `chapters/chapter-2.tex`, dan `chapters/chapter-3.tex`.

### 2.1 Daftar Perbaikan Prioritas Tinggi (Risiko Sidang/Sempro Besar)

| # | Citekey | File & Bagian Terdampak | Klaim Lama (Bermasalah) | Revisi yang Harus Dilakukan (Sesuai PDF) |
| :-: | :--- | :--- | :--- | :--- |
| 1 | `wen2025leakage` | `chapter-2.tex` (2.1.2, Tabel 2.1)<br>`chapter-3.tex` (3.1 poin 2, 3.2 poin 4) | *Random frame split* bikin inflasi $R^2$ **28%–45%**; dicampur juga untuk klaim jeda persepsi **1,5–3,0 s** | [x] Hapus angka `28%–45%` & $R^2$. Ubah menjadi temuan aktual: studi *leakage-audited arousal forecasting* memakai **CCC** (*Lin's Concordance Correlation Coefficient*) pada *arousal innovation*, memisahkan *song-disjoint splits* (1.494 lagu holdout DEAM + PMEmo; 305 lagu dieksklusi), dan mengaudit kebocoran *encoder* (batas *response gap* yang dipakai paper adalah **2 s**, bukan 1,5–3,0 s). |
| 2 | `belaref2024datadriven` | `chapter-1.tex` (par. 3)<br>`chapter-2.tex` (2.1.1, Tabel 2.1, Gambar 2.1)<br>`chapter-3.tex` (3.1 poin 1) | Korelasi angular **$r > 0{,}82$**; seolah validasi *Transformer* **musik** | [x] Hapus klaim `$r > 0{,}82$`. Angka `0,82` di PDF adalah **$P_{\text{Russell}} \approx 0{,}82$** (presisi konsensus istilah *Contentment*). Pertahankan fakta **21/28 istilah (75%)** jatuh pada kategori *"good match"* ($\Delta\theta < 30^\circ$). Jelaskan tegas domainnya adalah *encoder* **teks (`RoBERTa`) dan wicara (`wav2vec 2.0`)**, bukan musik polifonik. |
| 3 | `kang2025unified` | `chapter-2.tex` (2.1.1)<br>`chapter-3.tex` (3.3.2, rumus $\theta_k$) | Disitasi untuk rumus sudut polar $\theta = \mathrm{atan2}(\Delta a, \Delta v)$ | [x] Hapus `\cite{kang2025unified}` dari rumus `atan2` (rumus konversi kartesian–polar adalah matematika standar). Jika tetap memakai `kang2025unified`, sitasikan sesuai isi aslinya: unifikasi *multitask learning* + *knowledge distillation* lintas dataset kategorikal (MTG-Jamendo) dan dimensional (DEAM, PMEmo, EmoMusic) dengan MERT, *chord*, dan *key*. |
| 4 | `schweiger2025impact` | `chapter-1.tex` (par. 1–2)<br>`chapter-2.tex` (2.1.5, Tabel 2.1, Gambar 2.1)<br>`chapter-3.tex` (3.3.2, Pers. BJC) | Katalog Spotify **dan Deezer**; $\Delta > 0{,}25$ menaikkan ***skip rate* hingga 37%** | [x] Hapus klaim `skip rate 37%`, ambang `Δ > 0,25`, dan "jutaan playlist Deezer". Ganti ke temuan asli PDF: analisis formal *playlist coherence* pada **1 juta playlist kurasi pengguna Spotify (MPD)** serta dampak panjang playlist, popularitas trek, jumlah edit, dan kurasi kolaboratif. *(Klaim `skip rate` pindah ke sumber primer baru di Fase 5 — atau hapus angka spesifik jika sumber belum tersedia).* |
| 5 | `pyrovolakis2022multimodal` | `chapter-1.tex` (par. 5) | Reduksi lagu ke titik statis menghilangkan **15%–35% variansi** afektif | [x] Hapus klaim `15%–35%` dari `pyrovolakis2022multimodal` (PDF membahas klasifikasi 4 kelas diskrit di *MoodyLyrics*, klip 10 s, tanpa analisis statis vs dinamis). Sandarkan argumen hilangnya dinamika internal pada hasil EDA DEAM sendiri (`deam_intra_song_stats.json`) atau rujukan primer khusus (Fase 5). Bila tetap disitasi, arahkan ke konteks ekstraksi fitur audio `librosa` untuk deteksi *mood* multimodal. |
| 6 | `eerola2026metaanalysis` | `chapter-2.tex` (2.1.2)<br>`chapter-3.tex` (3.2 poin 3) | **144 studi**; Arousal $r = 0{,}68 \pm 0{,}08$; Valence $r = 0{,}42 \pm 0{,}12$; jeda persepsi **1,5–3,0 s** | [x] Perbarui sesuai PDF: dari 553 studi teridentifikasi → 96 dinilai *full-text* → **34 studi final (290 model: 86 klasifikasi, 204 regresi)**. Korelasi regresi: **Valence Max $\bar{r} = 0{,}669$** (95% CI `[0,560; 0,755]`; *All* `n=102`: $\bar{r} = 0{,}583$), **Arousal Max $\bar{r} = 0{,}809$** (95% CI `[0,740; 0,860]`; *All* `n=102`: $\bar{r} = 0{,}791$). Hapus klaim *reaction lag* 1,5–3,0 s dari `eerola2026metaanalysis` dan pindahkan ke sumber primer *reaction lag* (Fase 5). |
| 7 | `daikoku2022agreement` | `chapter-1.tex` (par. 7)<br>`chapter-2.tex` (2.1.5, Tabel 2.1, Gambar 2.1, 2.2.1)<br>`chapter-3.tex` (3.1 poin 1) | Keselarasan otomatis MIR vs manusia **moderat ($r = 0{,}42\text{–}0{,}58$)** | [x] Ubah klaim temuan asli PDF menjadi **lemah ($r < 0{,}2$)** pada uji kemiripan 30 lagu tradisional (62 partisipan Jepang). Jika tetap ingin mengutip angka **`r = 0,49–0,63`** untuk estimasi *mood* lintas budaya, unduh dan sitasi langsung paper primer **Lee et al. (2021)** (Fase 5), bukan mengatribusikannya ke Daikoku et al. |

### 2.2 Daftar Perbaikan Prioritas Sedang & Rendah

| # | Citekey / Bagian | File & Bagian Terdampak | Masalah | Revisi Spesifik |
| :-: | :--- | :--- | :--- | :--- |
| 8 | `thome2022musical` | `chapter-2.tex` (2.1.5, Tabel 2.1) | Klaim jarak emosi vs jarak akustik tidak berbanding lurus | [x] Sesuaikan dengan isi PDF (pencarian kemiripan audio *self-supervised CNN* / *triplet loss*; tidak membahas emosi/valence/arousal). Alternatif: gunakan hanya untuk argumen bahwa desain metrik jarak audio berbasis aturan tetap sulit menggeneralisasi kemiripan perseptual. |
| 9 | `wang2024remast` | `chapter-2.tex` (2.1.4, Pers. 2.1)<br>`chapter-1.tex` & `chapter-2.tex` (klaim `50,6%`) | Pers. (2.1) ditulis rata-rata sederhana seolah rumus langsung PDF; `50,6%` tanpa sebut baseline | [x] Ubah keterangan Pers. (2.1) sebagai **formulasi inspirasi/adaptasi konseptual** *(PDF asli memakai 3 opsi: Median Emotion, Emotion Concat, dan Features Concat — Setting #1 terbaik)*. Tulis eksplisit bahwa reduksi **50,6%** (CEC `7,51 ± 0,66` → `3,71 ± 0,31`) adalah perbandingan terhadap baseline `TG-Muhamed`. *(Cek apakah angka `3,79` benar skor softness pada Tabel PDF saat verifikasi final).* |
| 10 | `bendada2023scalable` | `chapter-3.tex` (3.5.5) | Disitasi sebagai praktik **uji ablasi** (kata `ablation` = 0 hit di PDF) | [x] Persempit sitasi ke arsitektur ***two-stage playlist continuation*** (*candidate retrieval* + *reranking*). Untuk protokol uji ablasi, sandarkan pada `meyes2019ablation`. |
| 11 | Statistik DEAM (`deam_intra_song_stats.json`) | `chapter-1.tex` (par. 5)<br>`chapter-2.tex` (Tabel 2.1, Gambar 2.1, 2.2.1) | `98,11%` ditulis umum "bergeser emosi internal"; `0,5950` ditulis rentang intra-lagu umum | [x] Perjelas definisi metrik sesuai JSON hasil EDA lokal (2026): **`98,11%` (1.768/1.802 lagu)** adalah **`quadrant_crossing_percentage`** (melintasi batas kuadran V–A); **`0,5950`** adalah **`max_intra_song_a_range`** (rentang *Arousal* maks.; bandingkan *Valence* maks. `0,507` dan `max_euclidean_displacement` `0,4823`). Bedakan jelas data asli korpus (`aljanaki2017developing`) vs hasil EDA lokal peneliti. |
| 12 | `chapter-3.tex` baris 19 (TikZ `s1`) | `chapter-3.tex` (Gambar 3.1) | Tertulis *"kajian 23 paper primer"* | [x] Perbarui setelah Fase 4–6 selesai agar cocok dengan jumlah & jenis aktual pada `thesis.bbl` (mis. *"kajian N referensi akademik (jurnal, prosiding, buku teks, dan standar)"*). |
| 13 | *(Catatan silang)* Mode A vs Mode B | `chapter-1.tex` (`0,9950`, `0,6628–0,7189`) vs `chapter-3.tex` Tabel 3.1 (`0,9781` / `0,9876` / `0,9762`) | Dua angka replikasi baseline dari mode fitur berbeda tanpa penjelasan eksplisit | [x] Tambahkan keterangan singkat mana hasil Mode A (sebelum fitur Librosa penuh) dan mana hasil Mode B (`deam_extracted_features.csv`) agar tidak dianggap kontradiksi oleh penguji. |

- [x] **Cek konsistensi seluruh angka di Gambar 2.1 (TikZ Kerangka Pemikiran) & Tabel 2.1** setelah poin 1–11 direvisi agar tidak ada angka lama tertinggal di node diagram.
- [ ] **Checkpoint Git Fase 2:** `git commit -m "fix(chapters): align cited claims and DEAM stats with local primary PDFs"`.

---

## Fase 3 — Sinkronisasi Catatan Obsidian & Dokumentasi Pendukung

Agar seluruh vault `Catatan-Memori-Logs` dan slide/dokumen Sempro konsisten dengan naskah LaTeX:
- [x] Perbarui `Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/Spreadsheet-Studi-Literatur.md`:
  - [x] `[P-08]` (`wen2025leakage`): ubah `arXiv:2510.12345` → `arXiv:2610.23063v1` (Okt 2026) dan koreksi ringkasan metrik (CCC).
  - [x] `[P-23]` (`belaref2024datadriven`): ubah `arXiv:2406.16843` → `arXiv:2606.16843v1` (Jun 2026) dan koreksi catatan $P_{\text{Russell}}$.
  - [ ] Cek entri `schweiger2025impact`, `pyrovolakis2022multimodal`, `eerola2026metaanalysis`, `daikoku2022agreement`, `kang2025unified`, `thome2022musical`, `wang2024remast`, `bendada2023scalable`.
- [x] Perbarui `Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/Papers/02-Tier-2-Methodological-Benchmarks/23-Belaref2024-Data-Driven-Russell-Circumplex.md` dan referensi silang di `03-Russell1980-Circumplex-Model.md`.
- [ ] Sinkronkan draf Markdown (`06-Naskah-Draft/02-Skenario-Dual-Evaluation-User-Study/` & `proposal-penelitian-andryano-123140205/markdown/draftCHAPTER1.md`) bila masih dijadikan rujukan penulisan.
- [x] **Koreksi institusi tesis Gaur (2023)** pada dokumen `Eksperimen/docs/` (`PENJELASAN_KODE_DAN_GAP.md`, `PANDUAN_VALIDASI_DAN_TESTING.md`, `baseline_gaur_README.md`, `code/run_baseline.py`):
  - Ubah **`University of Victoria`** → **`Oregon State University`** (*Honors Baccalaureate Thesis*, presented 22 Mei 2023) sesuai PDF asli (`referensi/01_...pdf`).
- [ ] **Checkpoint Git Fase 3:** `git commit -m "docs: sync literature review notes and Gaur thesis affiliation with PDFs"`.

---

# BAGIAN 2: Pelengkapan Sitasi Primer, Sekunder, dan Tersier

> **Aturan Tahun:**
> - **Primer & Buku:** bebas tahun *(tetap prioritaskan rujukan terkini untuk latar belakang sesuai Subbab 7.1.1)*.
> - **Sekunder & Tersier:** **minimal tahun 2022**.
> - **Kejujuran Sitasi:** Setiap slot `[PERLU DICARI]` wajib diunduh, dibaca bagian relevan, diverifikasi DOI/metadata-nya, dan dimasukkan ke `references.bib` sebelum ditulis `\cite{...}`.

## Fase 4 — Aktivasi Sumber Primer yang Sudah Ada di Repo / PDF Lokal *(Tanpa Download Baru)*

- [x] **UU RI Nomor 27 Tahun 2022 tentang Pelindungan Data Pribadi** *(Primer — regulasi resmi)*
  - [x] Buat entri `@misc{uu272022pdp, ...}` resmi (nomor, judul, tanggal pengesahan, Lembaran Negara / situs resmi JDIH pemerintah) dan tambahkan `\cite{uu272022pdp}`.
  - [x] Target: `chapter-1.tex` (Subbab 1.4 poin 5) dan `chapter-3.tex` (Subbab 3.6.6).
- [x] **`defferrard2017fma`** *(Primer — dataset, ISMIR 2017; sudah di `.bib` & `referensi/17_...pdf`)*
  - [x] Cek isi PDF untuk metadata halaman/DOI ISMIR 2017.
  - [x] Sitasi di `chapter-3.tex` (Subbab 3.2) saat menyebut sumber audio *Free Music Archive* (FMA) pada korpus DEAM.
- [x] **`yang2007music`** *(Primer — konferensi, ACM MM 2007; sudah di `.bib` & `referensi/18_...pdf`)*
  - [x] Cek metadata/DOI ACM MM 2007 di PDF lokal.
  - [x] Sitasi di `chapter-2.tex` (Subbab 2.1.5) & `chapter-3.tex` (Subbab 3.7) untuk mendukung argumen subjektivitas & individualitas persepsi emosi musik (*bias anotator*).
- [x] **Opsional — penguatan Tabel 2.1 & rasio 2024–2026** *(sudah di `.bib` & `referensi/`)*:
  - [x] `liu2024leveraging` (`arXiv:2410.11522v2`, 17 Okt 2024) — penyelarasan label emosi lintas dataset via *LLM embeddings* (relevan untuk konteks keterbatasan label DEAM vs dataset lain di Tabel 2.1).
  - [x] `abdalla2024emotion` (`arXiv:2406.08623v1`, 12 Jun 2024) — manipulasi emosi melalui musik dengan pendekatan visual interaktif (relevan bila dibahas di Bab 2.2).
- [ ] **Checkpoint Git Fase 4:** `git commit -m "feat(refs): activate existing local primary references and UU 27/2022"`.

---

## Fase 5 — Pencarian, Unduh, Verifikasi Baca, & Sitasi Sumber Primer Baru *(Bebas Tahun)*

### 5.1 Prioritas P0 — Pengganti Klaim Salah di Fase 2
- [ ] **Jeda waktu reaksi anotator (*annotation reaction lag*, 1,5–3,0 s)** → pengganti salah sitasi ke `eerola2026metaanalysis` & `wen2025leakage`.
  - *Kandidat tercantum di daftar pustaka `wen2025leakage` lokal:* artikel **IEEE Trans. Affect. Comput. 6(2):97–108 (2015)**, DOI **`10.1109/TAFFC.2014.2334294`**.
  - [ ] Unduh & baca PDF asli, verifikasi rentang detik *reaction lag* yang tertulis di dalamnya (jangan asumsikan 1,5–3,0 s bila angka aslinya beda).
  - [ ] Masukkan ke `references.bib` & sitasi di `chapter-2.tex` (2.1.2) dan `chapter-3.tex` (3.2 poin 3, justifikasi *moving average* 3 *timestamp*).
- [ ] **Hubungan diskontinuitas transisi lagu dengan *skip rate* / retensi pendengar** → pengganti salah sitasi ke `schweiger2025impact`.
  - *Status:* `[PERLU DICARI & DIVERIFIKASI]` — cari paper primer *sequential music listening / skip prediction* di RecSys, SIGIR, ISMIR, atau KDD.
  - [ ] Unduh, catat metrik & ambang asli (bila ada), masukkan ke `references.bib` & sitasi di `chapter-1.tex` (1.1) dan `chapter-2.tex` (2.1.5).
- [ ] **Korelasi *mood* manusia vs otomatis lintas budaya (`r = 0,49–0,63`)** *(hanya jika ingin mempertahankan angka tersebut)*
  - *Kandidat disebutkan sebagai kutipan sekunder di PDF `daikoku2022agreement`:* **Lee et al. (2021)** (USA, Brazil, Korea — *danceability*, *sadness*).
  - [ ] Cari & baca paper aslinya (verifikasi judul, venue, DOI, dan angka `r`); kalau tidak perlu, cukup hapus angka itu dari naskah.
- [ ] **Reduksi titik statis vs anotasi dinamis** *(opsional bila EDA DEAM lokal dirasa belum cukup)*
  - *Status:* `[PERLU DICARI & DIVERIFIKASI]` — cari paper MER dinamis yang benar-benar membandingkan variansi statis vs dinamis (bukan `pyrovolakis2022multimodal`).

### 5.2 Prioritas P1 — Uji Statistik, Metodologi, & Protokol Uji Dengar
- [x] **Uji *Wilcoxon Signed-Rank Test*** → paper primer asli untuk `chapter-1.tex` (1.3), `chapter-3.tex` (3.5.3, 3.5.5, 3.6.5).
- [x] **Koefisien *Cronbach's Alpha* & ambang reliabilitas $\alpha \ge 0{,}70$** → paper primer/metodologi psikometri asli untuk Pers. (3.12) di `chapter-3.tex` (3.6.5) & `chapter-2.tex` (2.1.5).
- [x] **Korelasi Peringkat Spearman ($r_s$)** → rujukan primer untuk Pers. (3.13) di `chapter-3.tex` (3.6.5).
- [x] **Skala Likert 5 poin & Teorema Limit Pusat ($N \ge 30$)** → rujukan metodologi/statistika primer untuk `chapter-3.tex` (3.6.3–3.6.4).
- [x] **PCA (*Principal Component Analysis*)** → rujukan primer untuk reduksi fitur 12 dimensi di `chapter-3.tex` (3.3.2 & 3.4).
- [x] **Standar protokol uji dengar audio / psikoakustik (*blind A/B*, 65–70 dB SPL, headphone tertutup)** → standar resmi **ITU-R / AES** atau paper protokol evaluasi perseptual audio untuk `chapter-3.tex` (3.6.1–3.6.3).

### 5.3 Prioritas P2 — Paper Primer Perangkat Lunak Komputasi (`chapter-2.tex` 2.1.3 & `chapter-3.tex` 3.4)
- [x] `librosa` (paper rilis resmi prosiding SciPy — unduh/verifikasi metadata & versi).
- [x] `PyTorch` (paper rilis resmi NeurIPS — unduh/verifikasi metadata).
- [x] `scikit-learn` (paper rilis resmi JMLR — unduh/verifikasi metadata).
- [x] `SciPy` & `NumPy` (paper rilis resmi Nature/Nature Methods — unduh/verifikasi metadata).
- [x] `pandas` (paper rilis resmi prosiding SciPy — unduh/verifikasi metadata).
- [ ] **Checkpoint Git Fase 5:** `git commit -m "feat(refs): add verified primary references for lag, stats, listening test, and tools"`.

---

## Fase 6 — Penguatan Sumber Sekunder & Tersier *(Wajib Minimal Tahun 2022)*

### 6.1 Sumber Sekunder (≥ 2022): Survei, *Review*, & Meta-Analisis
- [ ] **Survei Fitur Audio untuk MER** *(pendamping buku teks di `chapter-2.tex` Subbab 2.1.3)*
  - *Kandidat tercantum di daftar pustaka PDF lokal `eerola2026metaanalysis`:* **Panda, R., Malheiro, R., & Paiva, R. P. (2023)**, *"Audio Features for Music Emotion Recognition: A Survey"*, *IEEE Trans. Affect. Comput.* 14(1):68–88, DOI **`10.1109/TAFFC.2020.3032373`**.
  - [ ] Unduh & baca PDF asli, verifikasi DOI/halaman/tahun, tambahkan ke `references.bib`.
- [ ] **Survei / *Systematic Review* tentang *Automatic Playlist Generation* / *Sequential Music Recommendation* (≥ 2022)**
  - *Status:* `[PERLU DICARI & DIVERIFIKASI]` (target venue: ACM CSUR / IEEE / Springer).
  - [ ] Target sitasi: `chapter-2.tex` (Subbab 2.1.6 & 2.2).
- [ ] **Tinjauan / Meta-analisis Evaluasi Perseptual & *User Listening Study* pada MIR (≥ 2022)**
  - *Status:* `[PERLU DICARI & DIVERIFIKASI]`.
  - [ ] Target sitasi: memperkuat desain *Blind A/B Test* di `chapter-2.tex` (2.1.5) & `chapter-3.tex` (3.6).

### 6.2 Sumber Tersier (≥ 2022): Dokumentasi Resmi, Laporan Industri, & *Handbook*
- [ ] **Dokumentasi resmi *toolchain* rilis ≥ 2022** (`chapter-3.tex` Subbab 3.4; catat nomor versi, URL resmi, & tanggal akses):
  - [ ] `librosa` `0.10.1` (rilis ≥ 2022)
  - [ ] `PyTorch` `2.2+` (rilis ≥ 2022)
  - [ ] `scikit-learn` `1.3+` (rilis ≥ 2022)
  - [ ] `uv` package manager (rilis ≥ 2022)
- [ ] **Laporan statistik resmi industri *music streaming* & dominasi konsumsi playlist (≥ 2022)**
  - *Status:* `[PERLU DICARI & DIVERIFIKASI]` — mis. laporan tahunan pasar musik global resmi untuk menguatkan urgensi di paragraf pembuka `chapter-1.tex` (1.1).
- [ ] **Opsional — *Handbook* statistika non-parametrik / metodologi riset HCI (≥ 2022)**
  - Catatan: `ricci2022recommender` (2022) sudah aktif. Tambahan *handbook* opsional hanya jika ingin melengkapi rujukan tersier pada `chapter-3.tex` (3.5.3 & 3.6).
- [ ] **Checkpoint Git Fase 6:** `git commit -m "feat(refs): add verified secondary surveys and tertiary docs (>=2022)"`.

---

## Fase 7 — Verifikasi Kompilasi, Rasio Kebaruan 70%, & Checklist Final (DoD)

### 7.1 Uji Kompilasi & Audit Otomatis
- [x] Jalankan siklus kompilasi penuh pada `proposal-penelitian-andryano-123140205/`:
  1. `xelatex thesis.tex`
  2. `bibtex thesis`
  3. `xelatex thesis.tex`
  4. `xelatex thesis.tex`
- [x] Pastikan **0 *undefined citation***, **0 *duplicate key***, dan **0 *missing field*** pada log BibTeX (`thesis.blg`).
- [x] Jalankan skrip pengecekan cepat untuk memastikan:
  - Setiap entri di `references.bib` benar-benar disitasi di badan naskah (0 entri *orphan*).
  - Urutan daftar pustaka sesuai kemunculan (`sorting=none`, gaya IEEE) dan DOI tampil konsisten.
  - Jumlah total di TikZ `chapter-3.tex:19` cocok dengan jumlah entri di `thesis.bbl`.

### 7.2 Evaluasi Realistis Rasio Kebaruan 70% (Pedoman TA Subbab 8.7)
> [!IMPORTANT] Catatan Matematis Penting untuk Diskusi Bimbingan
> Koreksi tahun pada `wen2025leakage`, `belaref2024datadriven`, dan `kang2025unified` (2024/2025 → 2026) **tidak menambah** rasio 3 tahun terakhir karena ketiganya sudah dihitung dalam rentang **2024–2026**. Saat ini rasio 2024–2026 adalah **9/25 (36,0%)**, dengan **16 sumber** terbit sebelum 2024.
> - Jika menambah sumber klasik/primer di luar 2024–2026 (mis. UU 2022, FMA 2017, Yang 2007, *reaction lag* 2015, paper uji statistik/library), penyebut ikut membesar sehingga persentase 2024–2026 bisa **turun** di bawah 36%.
> - **Secara matematis:** agar `x / (16 + x) >= 0,70`, dibutuhkan minimal **`x = 38` sumber terbitan 2024–2026** (total **54 sumber**: `38/54 = 70,37%`). *(Angka ini belum termasuk tambahan sumber `< 2024` baru dari Fase 4–5.)*

**Opsi tindakan sebelum Sempro:**
- [ ] **Konfirmasi ke Dosen Pembimbing (Hafiz Budi Firmansyah, S.Kom., M.Sc.):** apakah aturan **≥70% dari 3 tahun terakhir** (Subbab 8.7) berlaku ketat termasuk buku teks, regulasi, dataset klasik, dan paper fondasi (Russell 1980, Wilcoxon, Cronbach), atau cukup merujuk standar **rubrik Tabel 5.9 (≥50% dari 5 tahun terakhir)** yang saat ini sudah terpenuhi (**68,0%**).
- [ ] Catat keputusan pembimbing di kartu kendali / log bimbingan `03-Bimbingan/`.

### 7.3 Definition of Done (DoD)
- [ ] **Fase 1 selesai:** `references.bib` bersih dari 6 entri sampah; seluruh arXiv ID, penulis, tahun, dan DOI terverifikasi dari sumber asli.
- [ ] **Fase 2 selesai:** 0 klaim/angka di Bab I–III yang bertentangan dengan PDF sumber asli; statistik DEAM sesuai `deam_intra_song_stats.json`.
- [ ] **Fase 3 selesai:** Catatan Obsidian (`04-Literatur-Review/`), TikZ `chapter-3.tex:19`, dan afiliasi Gaur di `Eksperimen/docs/` sudah sinkron.
- [ ] **Fase 4–6 selesai:** Minimal sumber **P0** (UU 27/2022, FMA, Yang 2007, *reaction lag*, pengganti *skip rate*, Panda 2023) dan dokumentasi resmi *toolchain* ≥2022 sudah diunduh/diverifikasi & terintegrasi.
- [ ] **Fase 7 selesai:** `thesis.pdf` terkompilasi bersih (0 *warning* sitasi), rasio kebaruan sudah dihitung ulang & didiskusikan dengan pembimbing, serta perubahan tercatat rapi di riwayat Git + [[00-Index-Todolist.md]].

---

## 📋 Lampiran Ringkas: Tabel Master Prioritas Tambahan Referensi

| Prioritas | Kategori | Aturan Tahun | Topik / Kebutuhan | Kandidat / Status | Target Bagian |
| :---: | :--- | :--- | :--- | :--- | :--- |
| **P0** | Primer | Bebas | Perlindungan data pribadi responden | **UU RI No. 27 Tahun 2022** (entri `@misc` resmi) | Bab 1.4, 3.6.6 |
| **P0** | Primer | Bebas | Sumber audio FMA pada DEAM | `defferrard2017fma` *(ada di repo)* | Bab 3.2 |
| **P0** | Primer | Bebas | Subjektivitas & individualitas persepsi emosi | `yang2007music` *(ada di repo)* | Bab 2.1.5, 3.7 |
| **P0** | Primer | Bebas | *Annotation reaction lag* (1,5–3,0 s) | Cek DOI `10.1109/TAFFC.2014.2334294` *(dari dafpus `wen2025leakage`)* | Bab 2.1.2, 3.2 |
| **P0** | Primer | Bebas | Diskontinuitas transisi vs *skip rate* / retensi | `[PERLU DICARI & DIVERIFIKASI]` | Bab 1.1, 2.1.5 |
| **P0** | Sekunder | **≥ 2022** | Survei fitur audio MER | **Panda et al. (2023)** DOI `10.1109/TAFFC.2020.3032373` *(dari dafpus `eerola2026metaanalysis`)* | Bab 2.1.3 |
| **P1** | Primer | Bebas | Uji Wilcoxon, Cronbach $\alpha$, Spearman $r_s$, CLT, Likert, PCA | `[PERLU DICARI & DIVERIFIKASI]` (paper asli tiap metode) | Bab 1.3, 2.1.5, 3.3–3.6 |
| **P1** | Primer | Bebas | Standar protokol uji dengar (*blind A/B*, 65–70 dB SPL) | `[PERLU DICARI & DIVERIFIKASI]` (ITU-R / AES) | Bab 3.6.1–3.6.3 |
| **P1** | Primer | Bebas | *Mood agreement* lintas budaya (`r = 0,49–0,63`) | **Lee et al. (2021)** *(jika angka dipertahankan)* | Bab 1.1, 2.1.5 |
| **P1** | Primer | Bebas | Penyelarasan label lintas dataset / manipulasi emosi | `liu2024leveraging` & `abdalla2024emotion` *(ada di repo, 2024)* | Bab 2.2 (Tabel 2.1) |
| **P1** | Sekunder | **≥ 2022** | Survei APG / *sequential music recommendation* | `[PERLU DICARI & DIVERIFIKASI]` | Bab 2.1.6, 2.2 |
| **P1** | Sekunder | **≥ 2022** | Review evaluasi perseptual / *user study* MIR | `[PERLU DICARI & DIVERIFIKASI]` | Bab 2.1.5, 3.6 |
| **P2** | Tersier | **≥ 2022** | Dokumentasi resmi `librosa 0.10.1`, `PyTorch 2.2+`, `scikit-learn 1.3+`, `uv` | `[PERLU DICARI & DIVERIFIKASI]` (URL + tgl akses) | Bab 3.4 |
| **P2** | Primer | Bebas | Paper primer `librosa`, `PyTorch`, `scikit-learn`, `SciPy`, `NumPy`, `pandas` | `[PERLU DICARI & DIVERIFIKASI]` | Bab 2.1.3, 3.4 |
| **P2** | Tersier | **≥ 2022** | Laporan statistik pasar *music streaming* & playlist | `[PERLU DICARI & DIVERIFIKASI]` | Bab 1.1 |
| **P2** | Tersier | **≥ 2022** | *Handbook* statistik non-parametrik / HCI | `ricci2022recommender` *(aktif)* + opsional tambahan | Bab 3.5.3, 3.6 |
