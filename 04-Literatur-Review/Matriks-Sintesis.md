---
title: "Matriks Sintesis Literatur Review & Taksonomi 3 Tier"
tags:
  - literatur
  - matriks
  - dataview
  - tier-1
  - tier-2
  - tier-3
  - tugas-akhir
date: 2026-11-24
last_updated: 2026-12-31
---

# Matriks Sintesis Literatur Review dan Taksonomi 3 Tier

Halaman ini merangkum koleksi **71 berkas PDF** di `referensi/` (**70 PDF aktif** + `21_` arsip `archived_skip`) dan **64 sitasi aktif** di `proposal-penelitian-andryano-123140205/references.bib` (`thesis.bbl` per 31 Desember 2026). Aturan operasional bedah paper, highlight 5 warna di `referensi/highlighted/`, dan validasi QA diatur di [[08-SOP-Peraturan-Workflow-Bedah-Paper-dan-Highlight]].

> [!TIP] Kepatuhan Standar Sitasi (dilaporkan terpisah sesuai Q4, sinkron Tab 3 Google Sheet)
> * **Total PDF lokal (`referensi/`):** 71 berkas (`59` PDF penuh aktif di `.bib` [`55` `pass` + `4` belum highlight: `55, 56, 63, 64`], `6` arsip/pendamping [`21_` arsip + `5` `pass`: `28, 30, 42, 43, 44`], `4` luar `.bib` [`58, 59, 60, 61`], dan `2` parsial/stub [`62_` preview buku `yang2011music`, `65_` erratum `whoitu2022h870`]). Total `referensi/highlighted/`: **60 PDF `pass`**; `10` PDF aktif belum di-highlight (`55, 56, 58` sampai `65`).
> * **Total sitasi aktif (`thesis.bbl` / Tab 3):** **64 sumber** (`59` ber-PDF penuh + `2` parsial/erratum + `3` tanpa PDF lokal: `gaur2024smooth`, `ifpi2025global`, `spotify2024webapi`), `0` *orphan*, `0` *missing*, `0` warning BibTeX, DOI **`55/64 (85,9%)`**.
> * **Kebaruan 5 tahun (Tabel 5.9, min. 50%):** **`38/64 (59,4%)`** rentang 2022 sampai 2026 (**LULUS**).
> * **Kebaruan 3 tahun (Subbab 8.7, min. 70%):** **`28/64 (43,8%)`** rentang 2024 sampai 2026 (**KONFIRMASI Q4** pada [[02-Bank-Pertanyaan-Dosen]]). Rincian tambahan: `2023` sampai `2026` sebanyak `32/64 (50,0%)`; `2025` sampai `2026` sebanyak `21/64 (32,8%)`.

---

## Navigasi 3 Tier Direktori Berkas (`04-Literatur-Review/Papers/`)

```text
04-Literatur-Review/Papers/
│
├── 01-Tier-1-Core-Foundation/              (10 berkas: 8 PDF + 00a/00b)
│   ├── 00a-Gaur2020-Mood-Arc.md  (catatan historis)
│   ├── 00b-DEAM-Dataset.md
│   ├── 01-Gaur2023-Mood-Dynamic.md
│   ├── 02-Aljanaki2017-Developing-Benchmark-DEAM.md
│   ├── 03-Russell1980-Circumplex-Model.md
│   ├── 04-Wen2025-Leakage-Audited-Dynamic-Arousal.md
│   ├── 05-Schweiger2025-Playlist-Coherence.md
│   ├── 06-Bontempelli2022-Flow-Moods-Deezer.md
│   ├── 26-Mariooryad2015-Reaction-Lag-Continuous-Labels.md
│   └── 41-Soleymani2013-1000-Songs-Emotional-Analysis.md
│
├── 02-Tier-2-Methodological-Benchmarks/    (33 berkas: 18 lama + 7 Batch 9 + 8 Batch 10)
│   ├── 07..13, 22..25, 27, 29, 31, 33, 34, 40, 44
│   ├── 45..51 (Batch 9: Wilkins, Zeng, Zhang, Dai, Deldjoo, Tran, Delcluze)
│   └── 52, 53, 66..71 (Batch 10: Aziz, Panda, Lin, Peres, Ferrando, Elmawazini, Halder, Ji)
│
└── 03-Tier-3-Contextual-Auxiliary/         (20 berkas: 18 lama + 2 Batch 10, termasuk 21_ arsip)
    ├── 14..20, 21 (arsip), 28, 30, 32, 35..39, 42, 43
    └── 54, 57 (Batch 10: Kwak, Yeo)
```

---

## TIER 1: Core Foundation dan Baseline Acuan

*Fokus: landasan teori utama, model baseline acuan yang direplikasi, korpus primer, audit kebocoran temporal, dan reaction lag anotator.*

```dataview
TABLE
  author AS "Penulis",
  year AS "Tahun",
  dataset AS "Dataset",
  metode AS "Metode Utama",
  highlight_status AS "Highlight",
  gap_utama AS "Research Gap & Temuan Kritis"
FROM "04-Literatur-Review/Papers/01-Tier-1-Core-Foundation"
WHERE file.name != "00a-Gaur2020-Mood-Arc" AND file.name != "00b-DEAM-Dataset"
SORT file.name ASC
```

| No. PDF | Paper dan citekey | Peran terverifikasi sesuai PDF asli |
| :---: | :--- | :--- |
| **01** | **Gaur & Donnelly (2023)** (`gaur2023mooddynamic`) | Tesis S1 Oregon State University (2023); baseline primer Two-Stage KNN pada DMDD (18.644 lagu statis) dengan metrik *Smoothness* dan *Evenness*. |
| **01b** | **Gaur & Donnelly (2024)** (`gaur2024smooth`, EvoMUSART 2024 LNCS 14633) | Publikasi prosiding peer-reviewed Springer atas tesis `gaur2023mooddynamic` (`tanpa PDF lokal`, aktif di Bab 1 sampai 3 dan Tabel 2.1). |
| **02** | **Aljanaki et al. (2017)** (`aljanaki2017developing`) | Korpus utama DEAM (1.802 klip, 45 s, anotasi dinamis 2 Hz setelah offset 15 s). |
| **03** | **Russell (1980)** (`russell1980circumplex`) | Ruang koordinat 2D *Valence-Arousal* ortogonal (OCR `ocrs` selesai di Batch 2). |
| **08** | **Wen et al. (2026)** (`wen2026leakage`, `arXiv:2610.23063v1`) | Audit kebocoran *encoder* dan pemisahan *song-disjoint* pada *arousal innovation* memakai metrik **CCC** (*response gap* 2 s; klaim lama inflasi R² 28% sampai 45% telah dihapus). |
| **15** | **Schweiger et al. (2025)** (`schweiger2025impact`, 3 penulis) | Formulasi koherensi sekuensial pada **1 juta playlist kurasi pengguna Spotify (MPD)** (klaim lama *skip rate 37%* dan *Eva Zangerle* telah dihapus). |
| **05** | **Bontempelli et al. (2022)** (`bontempelli2022flowmoods`) | Studi industri *Deezer Flow Moods* sebagai bukti relevansi rekomendasi berbasis suasana hati. |
| **26** | **Mariooryad & Busso (2015)** (`mariooryad2015correcting`) | Bukti primer *annotation reaction lag* (1 sampai 3 s) pada label emosi kontinu (pengganti salah atribusi ke `eerola2026metaanalysis`). |
| **41** | **Soleymani et al. (2013)** (`soleymani20131000songs`) | Korpus pendahulu *1000 Songs / EmoMusic* sebagai dasar protokol anotasi dinamis DEAM. |

---

## TIER 2: Methodological Benchmarks, Standards, dan Paper 2024 sampai 2026

*Fokus: justifikasi fitur akustik, transisi halus, uji ablasi, evaluasi manusia, standar uji dengar, regulasi, dan perkembangan SOTA 2024 sampai 2026.*

```dataview
TABLE
  author AS "Penulis",
  year AS "Tahun",
  dataset AS "Dataset",
  metode AS "Metode Utama",
  highlight_status AS "Highlight",
  gap_utama AS "Research Gap & Kontribusi"
FROM "04-Literatur-Review/Papers/02-Tier-2-Methodological-Benchmarks"
SORT file.name ASC
```

| No. PDF | Paper dan citekey | Relevansi terverifikasi sesuai PDF asli |
| :---: | :--- | :--- |
| **06** | **Eerola & Anderson (2026)** (`eerola2026metaanalysis`) | Meta-analisis 34 studi final / 290 model (Valence Max `r = 0,669`, Arousal Max `r = 0,809`). Catatan koreksi: *reaction lag* berasal dari `mariooryad2015correcting`, bukan paper ini. |
| **07** | **Li et al. (2024)** (`li2024mert`) | *Foundation model* audio MERT (SSL); tolok ukur perbandingan terhadap fitur akustik Librosa berlatensi rendah. |
| **09** | **Kang & Herremans (2025)** (`kang2025unified`, `arXiv:2502.03979v3`) | Unifikasi *multitask learning* dan *knowledge distillation* lintas dataset kategorikal (MTG-Jamendo) dan dimensional (DEAM, PMEmo, EmoMusic). Catatan koreksi: sitasi rumus polar `atan2` telah dihapus. |
| **12** | **Thomé et al. (2022)** (`thome2022musical`) | Kemiripan audio *self-supervised CNN* dengan *triplet loss* (tanpa label emosi); dasar bahwa metrik jarak berbasis aturan sulit menyamai persepsi. |
| **13** | **Daikoku et al. (2022)** (`daikoku2022agreement`) | 8 penulis (ejaan `Taiki Shimizono`); korelasi otomatis vs manusia **lemah (`r < 0,2`)** pada 30 lagu tradisional (62 partisipan). Catatan koreksi: angka `r = 0,49 sampai 0,63` berasal dari **Lee et al. (2021)**. |
| **14** | **Tomasi et al. (2023)** (`tomasi2023automatic`) | Pembuatan playlist otomatis berbasis simulasi *reinforcement learning*; pembanding kompleksitas terhadap KNN. |
| **16** | **Cardoso & Voigt (2011)** (`cardoso2011moodetector`) | Prototipe awal *MOODetector* untuk playlist berbasis lintasan mood diskrit. |
| **22** | **Wang et al. (2025)** (`wang2025remast`, IEEE TAC 16(2)) | Model REMAST (early access 2024); mereduksi CEC **50,6% dibanding `TG-Muhamed`** (`7,51 -> 3,71`) dan skor *softness* `3,79/5,00`. |
| **23** | **Belaref et al. (2026)** (`belaref2026datadriven`, `arXiv:2606.16843v1`) | Task 1 (audio+teks wicara) tanpa ketidaksesuaian siklik; Task 2 (teks RoBERTa) 21/28 istilah emosi (75%) dalam deviasi `< 30°`, `P_Russell ≈ 0,82`. Domain bukan musik polifonik. |
| **24** | **Meyes et al. (2019)** (`meyes2019ablation`) | Dasar metodologi uji ablasi modular pada Bab 3.5.5. |
| **25** | **Bendada et al. (2023)** (`bendada2023scalable`) | Arsitektur *two-stage playlist continuation* (*candidate retrieval* + *reranking*). |
| **27** | **Jolliffe & Cadima (2016)** (`jolliffe2016principal`) | Tinjauan matematis PCA untuk reduksi 12 dimensi fitur. |
| **29** | **ITU-R BS.1116-3 (2015)** (`itur2015bs1116`) | Protokol uji dengar *double-blind* (§8.4: `L_ref = 78 ± 0,25 dBA` loudspeaker dan penyetaraan *loudness* headphone; batas aman `65 sampai 70 dB SPL` disandingkan dengan WHO-ITU H.870). |
| **31** | **Lee et al. (2021)** (`lee2021crosscultural`) | Sumber primer korelasi lintas budaya persepsi mood pop manusia vs otomatis (`r = 0,49 sampai 0,63`). |
| **33** | **Liyanarachchi et al. (2025)** (`liyanarachchi2025survey`) | Survei *multimodal MER* 2025 (taksonomi fitur, dataset, tantangan terbuka). |
| **34** | **Montecchio et al. (2020)** (`montecchio2020skipping`) | Bukti primer hubungan perilaku *skip* dengan struktur musik pada layanan streaming. |
| **40** | **UU RI No. 27 Tahun 2022** (`uu272022pdp`) | Sumber resmi 50 halaman UU Pelindungan Data Pribadi (highlight ulang **`pass`**, 30 Des 2026; menggantikan berkas salah sebelumnya). |
| **44** | **Lerch (2012)** *(belum di `.bib`)* | Buku teks *Audio Content Analysis* edisi 1 (highlight selektif Bab 3, 5, 6, 8). |
| **45** | **Wilkins et al. (2025)** (`wilkins2025controllable`, `arXiv:2510.20759v3`) | Transformasi *embedding* terkendali untuk *mood-guided retrieval* (`P@1 = 0,83` MTG-Jamendo, `0,96` korpus besar). |
| **46** | **Zeng et al. (2026)** (`zeng2026moodaware`, `arXiv:2606.13858v1`) | Rekomendasi musik sadar-mood; studi buta menaikkan rerata skor `2,67 -> 3,59` (`27` pasangan, `p ≈ 0,01`). |
| **47** | **Zhang et al. (2025)** (`zhang2025personalized`, AAAI-25) | *Personalized Dynamic MER* dengan *dual-scale attention meta-learning* (DEAM Arousal PCC `0,675`, Valence PCC `0,221`). |
| **48** | **Dai et al. (2026)** (`dai2026predicting`, `arXiv:2610.31202v1`) | Prediksi V-A via LLM ICL; DEAM base `R²_V = 0,542 / R²_A = 0,529`, generalisasi MER60 `-0,127 -> 0,354 sampai 0,427`. |
| **49** | **Deldjoo et al. (2024)** (`deldjoo2024content`, CSR vol. 51) | Survei rekomendasi musik berbasis konten (55 artikel, *onion model* 5 lapis, tantangan *sequence recommendation*). |
| **50** | **Tran et al. (2025)** (`tran2025beyond`, ACM RecSys '25) | Model REACTA (audio + memori manusia) pada 50.000 trek (`NDCG_Exp = 3,30%`). |
| **51** | **Delcluze et al. (2025)** (`delcluze2025text2playlist`, `arXiv:2501.05894v1`) | Fitur produksi *Deezer Text2Playlist* (`5% -> 20%` trafik; retensi playlist sistem `45%` vs manual `27%`). |
| **52** | **Aziz et al. (2025)** (`aziz2025sample`, JOSMA 7(2):16-31) | Simulasi Monte Carlo CLT pada Gamma/Poisson/Binomial/Beta + data biaya medis (`skewness = 1,51`, lolos mulai `n = 60`); membantah aturan `n >= 30` untuk data menceng berat. Catatan audit: anomali non-monoton Tabel 3.2 dan salah jurnal Kwak & Kim (2017). |
| **53** | **Panda et al. (2023)** (`panda2023audio`, IEEE TAC 14(1):68-88) | Survei 85 deskriptor audio pada 8 dimensi musik (Tone Color `29,4%`, Texture `3,5%`, Form `4,7%`, Expressivity `7,1%`); MIREX 2007-2019 stagnan `69,8%`. Berkas lokal berupa *Early Access* 2020 (mengecualikan *deep learning* dan *librosa*). |
| **66** | **Lin et al. (2025)** (`lin2025tukey`, `arXiv:2506.06491v1` / JCGS 2025) | *Chauvenet-type boxplot* (`k_n^Chau = (Phi^-1(1 - 0,25/n) - 0,5)/1,35`, *breakdown point* `25%`, menyamai Tukey `1,5` di `n = 72`); mengurangi *false positive* di `chi^2_8` (`1.102 -> 106`). Simulasi masih satu seed (`1863`). |
| **67** | **Peres (2026)** (`peres2026effect`, *Biochemia Medica* 36(1):010101) | Panduan ukuran efek 4 uji non-parametrik (`r, rc, PSdep, VDA, Cliff's delta, eta^2_H, epsilon^2_R, Kendall's W`) pendamping Wilcoxon Bab 3.6.3. Catatan audit: 3 salah ketik editorial kecil pada Tabel 2 dan 3. |
| **68** | **Ferrando et al. (2025)** (`ferrando2025likert`, *Psicothema* 37(4):1-15) | 15 rekomendasi desain/pakai ulang skala Likert berbasis UVA (optimal `5-7` kategori, label penuh hingga `5-6`, mood bipolar). Klaim *systematic review* tanpa protokol PRISMA. |
| **69** | **Elmawazini et al. (2026)** (`elmawazini2026spearman`, TQMP 22(3):119-127) | Tutorial 6 langkah korelasi Spearman + bootstrap 95% CI (`R = 2.000`, `n = 80` sintetik, `rho = -0,73`). Catatan audit: `PutKeywordsHere`, CI `-0,84` vs `-0,83` (asli `-0,8356`), kode hal. 9 terpotong. |
| **70** | **Halder et al. (2024)** (`halder2024enhancing`, *J. Big Data* 11:113) | Taksonomi 31 *kNN Search* dan 12 *kNN Join* (43 studi, 1967-2022) + `O(nd)` *brute-force*. Audit keras: PRISMA/ref memakai Wikipedia/Medium, tanpa benchmark ulang seragam, kontradiksi *exact* vs aproksimasi. |
| **71** | **Ji et al. (2026)** (`ji2026assumption`, `arXiv:2612.26744v1`) | Batas identifikasi parsial Manski untuk *Cronbach's alpha* saat data hilang via *QP-bisection* (BFI `0,85%` hilang: konvensional `0,812-0,816` vs batas `[0,795, 0,818]`). Preprint belum *peer-reviewed*, 10 replikasi/kondisi. |

---

## TIER 3: Contextual, Auxiliary, dan Toolchain

```dataview
TABLE
  author AS "Penulis",
  year AS "Tahun",
  dataset AS "Dataset",
  metode AS "Metode",
  highlight_status AS "Highlight"
FROM "04-Literatur-Review/Papers/03-Tier-3-Contextual-Auxiliary"
SORT file.name ASC
```

* **[[14-Delbouys2018-Music-Mood-Audio-Lyrics]]** (`delbouys2018mood`) — Asal korpus DMDD (18.644 trek) fusi audio-lirik Deezer.
* **[[15-Liu2024-LLM-Embeddings-Cross-Dataset]]** (`liu2024leveraging`) — *Zero-shot label alignment* lintas korpus memakai *LLM text embeddings*.
* **[[16-Pyrovolakis2022-Multimodal-Song-Mood]]** (`pyrovolakis2022multimodal`) — Klasifikasi 4 kelas diskrit *MoodyLyrics* (klip 10 s dengan *arithmetic mean*; klaim lama variansi 15% sampai 35% dan klaim atensi intro-outro telah dihapus).
* **[[17-Defferrard2017-FMA-Dataset]]** (`defferrard2017fma`) — Korpus terbuka FMA (sumber audio mentah DEAM).
* **[[18-Yang2007-MER-Role-of-Individuality]]** (`yang2007music`) — Subjektivitas dan individualitas persepsi emosi musik antar pendengar.
* **[[19-Sun2025-HuBERT-Music-Mood]]** (`sun2025feature`, DOI `10.1038/s41598-025-29200-1`) — Benchmark MER dengan fitur HuBERT transformer (catatan audit: naskah *unedited Article in Press*, dataset 5 kelas statis Kaggle, p-value perbandingan antar model `> 0,05`).
* **[[20-Abdalla2024-Emotion-Manipulation-Music]]** (`abdalla2024emotion`, `arXiv:2406.08623`, penulis ke-3 `Răzvan Andonie`) — Visualisasi interaktif manipulasi emosi melalui musik.
* **Arsip (dilewati dari highlight aktif):** `21` Divekar & Durrett (2023) (`SynthesizRR`, **dihapus dari `references.bib`** karena di luar domain MER/playlist; lihat [[21-Divekar2023-Synthesizrr-Diverse-Datasets]]).
* **Pendamping belum disitasi di `.bib`:** `28` Brost et al. (2019, MSSD), `30` ITU-R BS.1534-3 (MUSHRA), `42` Logan (2000, MFCC; `ocr_used: true`), `43` Scheirer (1998, tempo/beat).
* **Paper primer *toolchain* Python (aktif di Bab 3.4):** `32` `mcfee2015librosa`, `35` `harris2020array`, `36` `mckinney2010data`, `37` `paszke2019pytorch`, `38` `virtanen2020scipy`, `39` `pedregosa2011scikit`.
* **Landasan statistik klasik (Batch 10, aktif di `.bib`):**
  * **[[54-Kwak2017-Central-Limit-Theorem]]** (`kwak2017central`, KJA 70(2):144-156) — Pengantar CLT & bukti MGF (audit: *overclaim* `n > 30`, 1 referensi, salah tanda hal. 8; wajib disandingkan dengan `aziz2025sample`).
  * **[[57-Yeo2000-Yeo-Johnson-Power-Transform]]** (`yeo2000new`, *Biometrika* 87(4):954-959) — Transformasi daya *Yeo-Johnson* pada seluruh garis bilangan real (`lambda_+ + lambda_- = 2`, data Darwin `n = 15`).
* **Sumber aktif `.bib` tambahan (buku, korpus, standar, dan sumber web):**
  * `bertinmahieux2011msd` (`56_`, PDF penuh belum highlight), `knees2016music` (`55_`, buku penuh belum highlight), `ricci2011recommender` (`63_`, buku Ed. 1 penuh belum highlight), `muller2015fundamentals` (`64_`, buku Ed. 1 penuh 52,9 MB belum highlight).
  * `yang2011music` (`62_`, hanya pratinjau Bab 1 dan daftar pustaka), `whoitu2022h870` (`65_`, hanya Erratum 1 2018, bukan standar penuh 2022).
  * `ifpi2025global` dan `spotify2024webapi` (sumber industri/web tanpa PDF lokal).
* **Berkas lokal di luar `.bib` (belum highlight):** `58_` Cover & Hart (1967), `59_` Cronbach (1951), `60_` Yang & Chen (2012), dan `61_` Kambaiahgari & Uma Rao (2021).
