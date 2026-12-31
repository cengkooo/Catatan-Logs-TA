---
title: "Spreadsheet: Studi Literatur (Matriks Sintesis, Glosarium, dan Inventaris 64 Sitasi)"
tags:
  - spreadsheet-mirror
  - studi-literatur
  - matriks-sintesis
  - tugas-akhir
source_sheet_id: "1rLIr500lLbXeltTCZLF58RETTJvEALd6SFic8OUHtUY"
last_updated: 2026-12-31
---

# Mirror Spreadsheet: STUDI LITERATUR

> **ID Spreadsheet Asli:** [1rLIr500lLbXeltTCZLF58RETTJvEALd6SFic8OUHtUY](https://docs.google.com/spreadsheets/d/1rLIr500lLbXeltTCZLF58RETTJvEALd6SFic8OUHtUY)
> **Sinkronisasi Terakhir:** 31 Desember 2026 (selaras dengan `referensi/` 71 PDF, `referensi/highlighted/` 60 `pass`, `references.bib` 64 aktif, dan Google Sheet *live*).
> **Terdiri dari 3 Tab:**
> 1. `📚 Matriks Sintesis SOTA`: 51 baris (`50` aktif: `P-01a` sampai `P-50`, ditambah `1` arsip: `P-21`).
> 2. `📐 Kamus Notasi & Glosarium`: definisi variabel matematis, parameter desain, dan metrik evaluasi (61 baris pada Sheet *live*, pembaruan 30 Desember 2026).
> 3. `📋 Inventaris 64 Sitasi & PDF`: audit lengkap seluruh 64 sitasi aktif `.bib`/`.bbl` beserta status PDF lokal dan kebaruan ganda.

---

## TAB 1: Matriks Sintesis SOTA (50 Aktif + 1 Arsip)

**Ringkasan KPI (`R3` live):** Aktif `=50` | Tabel 2.1 `=20` | `2024-2026` `=26` | `2022-2026` `=35` | Highlight `pass` `=49` | Arsip `=1`.

| ID | Judul Artikel dan Citekey | Penulis | Tahun | Status BibTeX | Tabel 2.1? | PDF / Highlight | Tier dan Klaster |
| :--- | :--- | :--- | :---: | :--- | :---: | :---: | :--- |
| P-01a | Mood-Dynamic Playlist: Interpolating a Path of Emotions Using a KNN Algorithm (gaur2023mooddynamic \| Honors Thesis OSU 2023) | Gaur, S. | 2023 | Aktif (Bab 1-3) | Ya | pass | Tier 1 - Primary Baseline |
| P-01b | Generating Smooth Mood-Dynamic Playlists with Audio Features and KNN (gaur2024smooth \| EvoMUSART 2024, LNCS 14633) | Gaur, S. & Donnelly, P. J. | 2024 | Aktif (Bab 1-3) | Ya | tanpa PDF lokal | Tier 1 - Primary Baseline |
| P-02 | Developing a Benchmark for Emotional Analysis of Music (aljanaki2017developing \| PLOS ONE 2017) | Aljanaki, A., Yang, Y.-H., & Soleymani, M. | 2017 | Aktif (Bab 1-3) | Ya | pass | Tier 1 - Dataset Utama (DEAM) |
| P-03 | A Circumplex Model of Affect (russell1980circumplex \| JPSP 1980) | Russell, J. A. | 1980 | Aktif (Bab 1-3) | Tidak | pass | Tier 1 - Teori Emosi |
| P-04 | Music Mood Detection Based on Audio and Lyrics with Deep Neural Net (delbouys2018mood \| ISMIR 2018) | Delbouys, R., Hennequin, R., Piccoli, F., Royo-Letelier, J., & Moussallam, M. | 2018 | Aktif (Bab 1-3) | Ya | pass | Tier 3 - Asal Korpus DMDD |
| P-05 | Flow Moods: Recommending Music by Moods on Deezer (bontempelli2022flowmoods \| ACM RecSys 2022) | Bontempelli, T., Chapus, B., Rigaud, F., Morlon, M., Lorant, M., & Salha-Galvan, G. | 2022 | Aktif (Bab 1-2) | Ya | pass | Tier 1 - Industri Streaming |
| P-06 | A Meta-Analysis of Music Emotion Recognition Studies (eerola2026metaanalysis \| ACM Computing Surveys 2026) | Eerola, T. & Anderson, C. J. | 2026 | Aktif (Bab 2) | Tidak | pass | Tier 2 - Meta-Analisis MER |
| P-07 | MERT: Acoustic Music Understanding Model with Large-Scale Self-Supervised Training (li2024mert \| ICLR 2024) | Li, Y., Yuan, R., Zhang, G., dkk. (20 penulis) | 2024 | Aktif (Bab 2) | Tidak | pass | Tier 2 - Foundation Audio Model |
| P-08 | Known Music, Unknown Response: Leakage-Audited Dynamic Arousal Forecasting With Scheduled Future Music (wen2026leakage \| arXiv:2610.23063v1) | Wen, B., Zhang, D.-Q., & Tan, T.-P. | 2026 | Aktif (Bab 2-3) | Ya | pass | Tier 1 - Audit Kebocoran Data |
| P-09 | Towards Unified Music Emotion Recognition across Dimensional and Categorical Models (kang2025unified \| arXiv:2502.03979v3) | Kang, J. & Herremans, D. | 2025 | Aktif (Bab 2) | Tidak | pass | Tier 2 - Unified MER |
| P-10 | Leveraging LLM Embeddings for Cross Dataset Label Alignment and Zero Shot Music Emotion Prediction (liu2024leveraging \| arXiv:2410.11522) | Liu, R., Roy, A., & Herremans, D. | 2024 | Aktif (Bab 2) | Tidak | pass | Tier 3 - Cross-Dataset LLM |
| P-11 | Multi-Modal Song Mood Detection with Deep Learning (pyrovolakis2022multimodal \| Sensors 2022, 22(3):1065) | Pyrovolakis, K., Tzouveli, P., & Stamou, G. | 2022 | Aktif (Bab 1) | Tidak | pass | Tier 3 - Multimodal Mood |
| P-12 | Musical Audio Similarity with Self-supervised Convolutional Neural Networks (thome2022musical \| arXiv:2202.02112) | Thomé, C., Piwell, S., & Utterbäck, O. | 2022 | Aktif (Bab 2) | Ya | pass | Tier 2 - Kemiripan Audio |
| P-13 | Agreement Among Human and Automated Estimates of Similarity in a Global Music Sample (daikoku2022agreement \| FMA 2022) | Daikoku, H., Ding, S., Benetos, E., Wood, A. L. C., Shimizono, T., Sanne, U. S., Fujii, S., & Savage, P. E. | 2022 | Aktif (Bab 1-3) | Ya | pass | Tier 2 - Persepsi Manusia vs MIR |
| P-14 | Automatic Music Playlist Generation via Simulation-based Reinforcement Learning (tomasi2023automatic \| ACM KDD 2023) | Tomasi, F., Cauteruccio, J., Kanoria, S., Ciosek, K., Rinaldi, M., & Dai, Z. | 2023 | Aktif (Bab 1-2) | Ya | pass | Tier 2 - RL Playlist |
| P-15 | The Impact of Playlist Characteristics on Coherence in User-Curated Music Playlists (schweiger2025impact \| EPJ Data Science 2025) | Schweiger, H., Parada-Cabaleiro, E., & Schedl, M. | 2025 | Aktif (Bab 1-3) | Ya | pass | Tier 1 - Koherensi Playlist |
| P-16 | MOODetector: A Prototype Software Tool for Mood-based Playlist Generation (cardoso2011moodetector \| INForum 2011) | Cardoso, L., Panda, R., & Paiva, R. P. | 2011 | Aktif (Bab 1-2) | Ya | pass | Tier 2 - Perintis Mood Playlist |
| P-17 | FMA: A Dataset for Music Analysis (defferrard2017fma \| ISMIR 2017) | Defferrard, M., Benzi, K., Vandergheynst, P., & Bresson, X. | 2017 | Aktif (Bab 3) | Tidak | pass | Tier 3 - Korpus Terbuka FMA |
| P-18 | Music Emotion Recognition: The Role of Individuality (yang2007music \| ACM MM HCM '07) | Yang, Y.-H., Su, Y.-F., Lin, Y.-C., & Chen, H. H. | 2007 | Aktif (Bab 2-3) | Tidak | pass | Tier 3 - Subjektivitas MER |
| P-19 | Feature Centric Based Deep Learning Approach for Music Mood Recognition with HuBERT Transformer Model (sun2025feature \| Sci. Rep. 2025, Article in Press) | Sun, Y. | 2025 | Aktif (Bab 2) | Tidak | pass | Tier 3 - HuBERT Mood |
| P-20 | Emotion Manipulation Through Music - A Deep Learning Interactive Visual Approach (abdalla2024emotion \| arXiv:2406.08623) | Abdalla, A. N., Osborne, J., & Andonie, R. | 2024 | Aktif (Bab 2) | Tidak | pass | Tier 3 - Manipulasi Emosi Visual |
| P-22 | REMAST: Real-Time Emotion-Based Music Arrangement With Soft Transition (wang2025remast \| IEEE TAC 2025, Vol. 16 No. 2) | Wang, Z., Ma, L., Zhang, C., dkk. (11 penulis) | 2025 | Aktif (Bab 1-3) | Ya | pass | Tier 2 - Transisi Halus (BJC) |
| P-23 | Data-Driven Decoding of Russell's Circumplex Model of Affect (belaref2026datadriven \| arXiv:2606.16843v1) | Belaref, A., Sadok, S., Noumir, Z., & Séguier, R. | 2026 | Aktif (Bab 1-3) | Ya | pass | Tier 2 - Revalidasi Russell |
| P-24 | Ablation Studies in Artificial Neural Networks (meyes2019ablation \| arXiv:1901.08644) | Meyes, R., Lu, M., Waubert de Puiseau, C., & Meisen, T. | 2019 | Aktif (Bab 3) | Tidak | pass | Tier 2 - Metodologi Ablasi |
| P-25 | A Scalable Framework for Automatic Playlist Continuation on Music Streaming Services (bendada2023scalable \| ACM SIGIR 2023) | Bendada, W., Salha-Galvan, G., Bouabça, T., & Cazenave, T. | 2023 | Aktif (Bab 3) | Tidak | pass | Tier 2 - Two-Stage APC |
| P-26 | Correcting Time-Continuous Emotional Labels by Modeling the Reaction Lag of Evaluators (mariooryad2015correcting \| IEEE TAC 2015) | Mariooryad, S. & Busso, C. | 2015 | Aktif (Bab 2-3) | Tidak | pass | Tier 1 - Reaction Lag |
| P-27 | 1000 Songs for Emotional Analysis of Music (soleymani20131000songs \| ACM CrowdMM '13) | Soleymani, M., Caro, M. N., Schmidt, E. M., Sha, C.-Y., & Yang, Y.-H. | 2013 | Aktif (Bab 3) | Tidak | pass | Tier 1 - Dataset Pendahulu |
| P-28 | Controllable Embedding Transformation for Mood-Guided Music Retrieval (wilkins2025controllable \| arXiv:2510.20759v3) | Wilkins, J., Kim, J., Davies, M. E. P., Bello, J. P., & McCallum, M. C. | 2025 | Aktif (Bab 1-2) | Ya | pass | Tier 2 - Mood-Guided Retrieval |
| P-29 | Mood-Aware Music Recommendation: Integrating User Affective Signals into Ranking Systems (zeng2026moodaware \| arXiv:2606.13858v1) | Zeng, T. & Umrawal, A. K. | 2026 | Aktif (Bab 1-2) | Ya | pass | Tier 2 - Affective Ranking |
| P-30 | Personalized Dynamic Music Emotion Recognition with Dual-Scale Attention-Based Meta-Learning (zhang2025personalized \| AAAI-25) | Zhang, D., You, W., Liu, Z., Sun, L., & Chen, P. | 2025 | Aktif (Bab 2) | Ya | pass | Tier 2 - Personalized Dynamic MER |
| P-31 | Predicting Music Valence and Arousal via Textual and Multimodal In-Context Learning in Large Language Models (dai2026predicting \| arXiv:2610.31202v1) | Dai, C.-E., Tan, C.-P., & Yang, Y.-H. | 2026 | Aktif (Bab 2) | Ya | pass | Tier 2 - LLM ICL V-A |
| P-32 | Content-driven Music Recommendation: Evolution, State of the Art, and Challenges (deldjoo2024content \| Computer Science Review 2024, 51:100618) | Deldjoo, Y., Schedl, M., & Knees, P. | 2024 | Aktif (Bab 1-2) | Ya | pass | Tier 2 - Survei Content-Driven |
| P-33 | "Beyond the past": Leveraging Audio and Human Memory for Sequential Music Recommendation (tran2025beyond \| ACM RecSys '25) | Tran, V.-A., Sguerra, B., Meseguer-Brocal, G., Briand, L., & Moussallam, M. | 2025 | Aktif (Bab 2) | Ya | pass | Tier 2 - Sequential Audio Rec |
| P-34 | Text2Playlist: Generating Personalized Playlists from Text on Deezer (delcluze2025text2playlist \| arXiv:2501.05894v1) | Delcluze, M., Khoury, A., Vast, C., dkk. (7 penulis) | 2025 | Aktif (Bab 1-2) | Ya | pass | Tier 2 - Industri Playlist |
| P-35 | Sample Size Requirements for the Central Limit Theorem for Skewed Distributions: A simulation study (aziz2025sample \| JOSMA 2025, 7(2):16-31) | Aziz, S., Nayem, H. M., & Kibria, B. M. G. | 2025 | Aktif (Bab 3) | Tidak | pass | Tier 2 - Statistik Non-Parametrik |
| P-36 | A Survey on Multimodal Music Emotion Recognition (liyanarachchi2025survey \| arXiv:2504.18799v1) | Liyanarachchi, R., Joshi, A., & Meijering, E. | 2025 | Aktif (Bab 2) | Tidak | pass | Tier 2 - Survei Multimodal MER |
| P-37 | Cross-Cultural Mood Perception in Pop Songs and Its Alignment with Mood Detection Algorithms (lee2021crosscultural \| ISMIR 2021) | Lee, H., Höger, F., Schönwiesner, M., Park, M., & Jacoby, N. | 2021 | Aktif (Bab 1) | Tidak | pass | Tier 2 - Persepsi Lintas Budaya |
| P-38 | The Skipping Behavior of Users of Music Streaming Services and Its Relation to Musical Structure (montecchio2020skipping \| PLOS ONE 2020) | Montecchio, N., Roy, P., & Pachet, F. | 2020 | Aktif (Bab 1) | Tidak | pass | Tier 2 - Perilaku Skip |
| P-39 | Principal Component Analysis: A Review and Recent Developments (jolliffe2016principal \| Phil. Trans. R. Soc. A 2016) | Jolliffe, I. T. & Cadima, J. | 2016 | Aktif (Bab 3) | Tidak | pass | Tier 2 - Metodologi PCA |
| P-40 | Recommendation ITU-R BS.1116-3: Methods for the Subjective Assessment of Small Impairments in Audio Systems (itur2015bs1116 \| ITU-R 2015) | International Telecommunication Union (ITU-R) | 2015 | Aktif (Bab 3) | Tidak | pass | Tier 2 - Standar Uji Dengar |
| P-41 | Undang-Undang Republik Indonesia Nomor 27 Tahun 2022 tentang Pelindungan Data Pribadi (uu272022pdp \| LN RI 2022 No. 196) | Republik Indonesia | 2022 | Aktif (Bab 1, 3) | Tidak | pass | Tier 2 - Regulasi Etika PDP |
| P-21 | [DIHAPUS / ARSIP] SynthesizRR: Generating Diverse Datasets with Retrieval Augmentation (divekar2023synthesizrr \| NeurIPS 2023) | Divekar, A. & Durrett, G. | 2023 | Arsip (dihapus .bib) | Tidak | archived_skip | Tier 3 - Arsip Audit (di luar domain) |
| P-42 | Conducting a Spearman Correlation in R: A Step-by-Step Guide (elmawazini2026spearman \| TQMP 2026, 22(3):119-127) | Elmawazini, N., Marty, C., Hu, R., & Gilbert, M. | 2026 | Aktif (Bab 3) | Tidak | pass | Tier 2 - Uji Korelasi Non-Parametrik |
| P-43 | Assumption-Free Bounds for Cronbach's Alpha Under Arbitrary Missingness (ji2026assumption \| arXiv:2612.26744v1) | Ji, F., Chen, Y., Lai, M. H. C., & Zhou, B. | 2026 | Aktif (Bab 2-3) | Tidak | pass | Tier 2 - Reliabilitas Instrumen |
| P-44 | Effect sizes for nonparametric tests (peres2026effect \| Biochemia Medica 2026, 36(1):010101) | Peres, F. F. | 2026 | Aktif (Bab 1, 3) | Tidak | pass | Tier 2 - Ukuran Efek Non-Parametrik |
| P-45 | Likert Scales: A Practical Guide to Design, Construction and Use (ferrando2025likert \| Psicothema 2025, 37(4):1-15) | Ferrando, P. J., Morales-Vives, F., Casas, J. M., & Muñiz, J. | 2025 | Aktif (Bab 3) | Tidak | pass | Tier 2 - Psikometri & Skala Kuesioner |
| P-46 | When Tukey meets Chauvenet: a new boxplot criterion for outlier detection (lin2025tukey \| JCGS 2025 / arXiv:2506.06491v1) | Lin, H., Zhang, R., & Tong, T. | 2025 | Aktif (Bab 3) | Tidak | pass | Tier 2 - Prapemrosesan & Deteksi Pencilan |
| P-47 | Enhancing K-nearest neighbor algorithm: a comprehensive review and performance analysis of modifications (halder2024enhancing \| J. Big Data 2024, 11:113) | Halder, R. K., Uddin, M. N., Uddin, M. A., Aryal, S., & Khraisat, A. | 2024 | Aktif (Bab 3) | Tidak | pass | Tier 2 - Survei Algoritma KNN |
| P-48 | Audio Features for Music Emotion Recognition: A Survey (panda2023audio \| IEEE TAC 2023, 14(1):68-88; PDF lokal: Early Access 2020) | Panda, R., Malheiro, R., & Paiva, R. P. | 2023 | Aktif (Bab 2) | Tidak | pass | Tier 2 - Survei Fitur Audio MER |
| P-49 | Central limit theorem: the cornerstone of modern statistics (kwak2017central \| KJA 2017, 70(2):144-156) | Kwak, S. G., & Kim, J. H. | 2017 | Aktif (Bab 3) | Tidak | pass | Tier 3 - Statistik Klasik (CLT) |
| P-50 | A new family of power transformations to improve normality or symmetry (yeo2000new \| Biometrika 2000, 87(4):954-959) | Yeo, I.-K., & Johnson, R. A. | 2000 | Aktif (Bab 3) | Tidak | pass | Tier 3 - Statistik Klasik (Transformasi Daya) |

### Detail Telaah Kritis per Baris (`P-01a` sampai `P-50` dan `P-21`)

#### [P-01a] Mood-Dynamic Playlist: Interpolating a Path of Emotions Using a KNN Algorithm (gaur2023mooddynamic \| Honors Thesis OSU 2023)
- **Penulis & Tahun:** Gaur, S. (2023) | **Status:** `Aktif (Bab 1-3)` | **Tabel 2.1:** `Ya` | **PDF/Highlight:** `pass` | **Tier:** `Tier 1 - Primary Baseline`
- **Dataset / Fitur / Metode / Metrik:** DMDD (18.644 lagu, 2.720 titik V-A unik) dan irisan MSD (17.751 lagu di tesis asli) | Fitur audio Spotify API (15 fitur) dan 52 fitur segmen audio | Pipeline dua tahap: (1) KNN pada titik acuan interpolasi linier ruang V-A, (2) penyaringan fitur audio | Linearity Smoothness (\|PCC\|), Evenness (variansi langkah RMSE ternormalisasi)
- **1. Masalah & Tujuan:** Daftar putar di layanan streaming umumnya homogen pada satu mood. Penelitian ini merancang penyusunan daftar putar yang mengikuti lintasan emosi bertahap dari titik awal ke tujuan.
- **2. Metodologi:** Menginterpolasi titik acuan (waypoint) di bidang 2D Valence-Arousal, mengambil K kandidat titik terdekat (mode unique_coords), lalu memilih kandidat berdasarkan jarak fitur audio.
- **3. Hasil Terverifikasi:** Tabel 15 acuan tesis melaporkan rerata PCC Deezer 0,933566 (variansi 0,000311) dan MSD 0,873421 (variansi 0,001037). Tabel 18 menunjukkan rute diagonal paling lurus (0,9534 sampai 0,9743) dibandingkan horizontal I-II (0,7946 sampai 0,7961). Replikasi mandiri (DMDD 4.500 run) mengonfirmasi pola diagonal 0,9979 vs vertikal Q3-Q2 0,8828.
- **4. Kekuatan:** Dokumentasi eksperimen dan kode sumber sangat lengkap sehingga dapat direplikasi akurat; mengenalkan kerangka dua tahap yang transparan untuk perbandingan setara.
- **5. Kelemahan & Keterbatasan:** Mengandalkan pencocokan titik statis pada DMDD (satu pasangan nilai V-A rata-rata per lagu), mengabaikan pergeseran mood internal lagu, dan tidak melakukan uji dengar manusia.
- **6. Relevansi TA:** Baseline metodologis utama TA. Celah statis diatasi dengan korpus DEAM beranotasi 2 Hz, vektor trajektori intro-outro, penalti Boundary Jump Cost, dan uji dengar buta A/B.

#### [P-01b] Generating Smooth Mood-Dynamic Playlists with Audio Features and KNN (gaur2024smooth \| EvoMUSART 2024, LNCS 14633)
- **Penulis & Tahun:** Gaur, S. & Donnelly, P. J. (2024) | **Status:** `Aktif (Bab 1-3)` | **Tabel 2.1:** `Ya` | **PDF/Highlight:** `tanpa PDF lokal` | **Tier:** `Tier 1 - Primary Baseline`
- **Dataset / Fitur / Metode / Metrik:** DMDD (18.644 lagu) dan MSD (subset berfitur audio) | Fitur audio Spotify dan segmen akustik | Two-stage KNN mood interpolation + seleksi kemiripan akustik | Smoothness Index (S) berbasis korelasi Pearson dan Evenness Index (E)
- **1. Masalah & Tujuan:** Memformalkan publikasi prosiding dari tesis Gaur (2023) untuk menghasilkan daftar putar mood-dynamic yang terukur secara objektif.
- **2. Metodologi:** Menyajikan formulasi matematis metrik Smoothness dan Evenness serta membandingkan metrik jarak tahap kedua (Euclidean, Manhattan, Cosine, Jaccard).
- **3. Hasil Terverifikasi:** Menyediakan acuan terstandarisasi berbasis prosiding peer-reviewed Springer untuk evaluasi kelurusan lintasan dan keseragaman langkah daftar putar berbasis koordinat emosi.
- **4. Kekuatan:** Diakui secara luas pada komunitas EvoMUSART/MIR sebagai acuan evaluasi mood-dynamic playlist yang jelas dan mudah direplikasi.
- **5. Kelemahan & Keterbatasan:** Tetap bertumpu pada koordinat rata-rata statis DMDD; skor \|PCC\| tinggi pada rute diagonal bersifat artefak lintasan lurus dan tidak mengukur lompatan outro-intro.
- **6. Relevansi TA:** Rujukan utama definisi metrik pembanding pada Bab II Tabel 2.1 dan Bab III Subbab 3.5.1 (diadaptasi menjadi Boundary Smoothness pada sambungan outro-intro).

#### [P-02] Developing a Benchmark for Emotional Analysis of Music (aljanaki2017developing \| PLOS ONE 2017)
- **Penulis & Tahun:** Aljanaki, A., Yang, Y.-H., & Soleymani, M. (2017) | **Status:** `Aktif (Bab 1-3)` | **Tabel 2.1:** `Ya` | **PDF/Highlight:** `pass` | **Tier:** `Tier 1 - Dataset Utama (DEAM)`
- **Dataset / Fitur / Metode / Metrik:** DEAM (1.802 klip Creative Commons: 1.744 excerpt 45 s + 58 lagu penuh) | Fitur akustik openSMILE dan anotasi dinamis manusia | Anotasi urun daya (MTurk dan lab) berfrekuensi 2 Hz serta regresi emosi dinamis benchmark MediaEval | RMSE, Pearson r, dan kesepakatan antarpenilai
- **1. Masalah & Tujuan:** Riset MER terkendala kelangkaan dataset publik berlisensi terbuka dengan anotasi emosi kontinu terhadap waktu dan standar evaluasi yang seragam.
- **2. Metodologi:** Mengumpulkan 1.802 trek berlisensi Creative Commons dari FMA dan Jamendo, lalu menganotasi Valence dan Arousal secara kontinu setiap 0,5 detik (2 Hz) setelah masa adaptasi 15 detik awal.
- **3. Hasil Terverifikasi:** Menghasilkan standar emas korpus MER terbuka dengan anotasi deret waktu 2 Hz. Analisis mandiri pada jendela stabil 15,0 sampai 44,5 s (60 timestamp, 0 NaN) menemukan 338/1.802 klip (18,76%) berpindah kuadran (rerata delta = 0,1261; maks = 0,6004; rentang Arousal maks = 0,5950).
- **4. Kekuatan:** Berlisensi terbuka Creative Commons, memiliki data audio mentah dan label kontinu manusia langsung per 500 ms sehingga mendukung reproduksibilitas penuh.
- **5. Kelemahan & Keterbatasan:** Mayoritas sampel (1.744/1.802) hanya berupa potongan 45 detik pertama dan hanya menyediakan korpus/benchmark regresi, tanpa algoritma penyusunan daftar putar.
- **6. Relevansi TA:** Dataset primer TA. Segmen stabil 30 detik (60 timestamp 2 Hz) dipakai untuk mengekstrak titik intro, outro, dan vektor trajektori internal tiap lagu.

#### [P-03] A Circumplex Model of Affect (russell1980circumplex \| JPSP 1980)
- **Penulis & Tahun:** Russell, J. A. (1980) | **Status:** `Aktif (Bab 1-3)` | **Tabel 2.1:** `Tidak` | **PDF/Highlight:** `pass` | **Tier:** `Tier 1 - Teori Emosi`
- **Dataset / Fitur / Metode / Metrik:** Data penilaian psikologis terhadap 28 istilah afektif manusia | Penskalaan multidimensi (MDS) dan analisis sirkular | Model sirkumpleks 2D ortogonal: sumbu Valence (menyenangkan-tidak menyenangkan) dan Arousal (aktif-pasif) | Pemetaan spasial 2D dan korespondensi urutan sirkular
- **1. Masalah & Tujuan:** Model kategori diskrit emosi mengabaikan hubungan kedekatan dan gradasi kontinu antar-keadaan afektif manusia.
- **2. Metodologi:** Menguji persepsi kemiripan 28 konsep emosi manusia lalu memproyeksikannya ke dalam ruang dua dimensi melingkar.
- **3. Hasil Terverifikasi:** Menunjukkan bahwa variasi utama afeksi manusia membentuk pola lingkaran kontinu pada sumbu bipolar Valence dan Arousal, dengan empat kuadran emosi utama.
- **4. Kekuatan:** Fondasi psikologi emosi paling mapan yang memungkinkan operasi aljabar vektor, jarak Euclidean, dan interpolasi kurva lintasan secara langsung.
- **5. Kelemahan & Keterbatasan:** Bersifat konseptual statis; tidak memodelkan perubahan afek terhadap waktu pada stimulus dinamis seperti rekaman musik.
- **6. Relevansi TA:** Kerangka koordinat utama pada seluruh TA (domain normalisasi [-1, 1] x [-1, 1], definisi empat kuadran Q1-Q4, waypoint, dan rute uji).

#### [P-04] Music Mood Detection Based on Audio and Lyrics with Deep Neural Net (delbouys2018mood \| ISMIR 2018)
- **Penulis & Tahun:** Delbouys, R., Hennequin, R., Piccoli, F., Royo-Letelier, J., & Moussallam, M. (2018) | **Status:** `Aktif (Bab 1-3)` | **Tabel 2.1:** `Ya` | **PDF/Highlight:** `pass` | **Tier:** `Tier 3 - Asal Korpus DMDD`
- **Dataset / Fitur / Metode / Metrik:** Basis data Deezer >18.000 trek berpasangan audio dan lirik (rilis DMDD: 18.644 lagu) | Mel-spectrogram (audio) dan embedding kata lirik (tujuh segmen 50 kata) | Perbandingan model klasik (CA), ConvNet audio, LSTM/GRU/CNN lirik, serta fusi bimodal simultan (middleDL) dan late fusion | Koefisien determinasi (R²) untuk Valence dan Arousal
- **1. Masalah & Tujuan:** Membandingkan pendekatan rekayasa fitur klasik dengan deep learning multimodal untuk memprediksi nilai Valence dan Arousal lagu.
- **2. Metodologi:** Mengevaluasi model unimodal audio dan lirik serta fusi multimodal secara simultan maupun a posteriori pada lebih dari 18.000 trek Deezer.
- **3. Hasil Terverifikasi:** Berdasarkan Tabel 2 PDF: audio ConvNet meraih R² V=0,179 dan A=0,235 (mengungguli CA V=0,118; A=0,197). Lirik lebih membantu Valence (CA V=0,140; A=0,032). Fusi bimodal menaikkan Valence ke R²=0,219 (CA bimodal dan middleDL) serta Arousal ke 0,235 (LateDL).
- **4. Kekuatan:** Validasi skala besar pada katalog komersial nyata dan bukti kuantitatif bahwa fusi audio-lirik menaikkan prediksi Valence dibandingkan unimodal.
- **5. Kelemahan & Keterbatasan:** Dataset DMDD yang dihasilkan hanya menyimpan satu nilai V-A statis per lagu tanpa resolusi deret waktu intra-lagu.
- **6. Relevansi TA:** Menjelaskan akar kelemahan struktural model acuan Gaur & Donnelly: keterbatasan statis berasal dari struktur label DMDD.

#### [P-05] Flow Moods: Recommending Music by Moods on Deezer (bontempelli2022flowmoods \| ACM RecSys 2022)
- **Penulis & Tahun:** Bontempelli, T., Chapus, B., Rigaud, F., Morlon, M., Lorant, M., & Salha-Galvan, G. (2022) | **Status:** `Aktif (Bab 1-2)` | **Tabel 2.1:** `Ya` | **PDF/Highlight:** `pass` | **Tier:** `Tier 1 - Industri Streaming`
- **Dataset / Fitur / Metode / Metrik:** Katalog produksi Deezer (90 juta trek, 16 juta pengguna aktif, 180 negara) | Collaborative filtering embeddings, analisis konten audio, dan anotasi kurator profesional | Sistem produksi Flow Moods (Scala, Kubernetes, Cassandra, Faiss ANN) dengan ambang skor mood dan fallback | Penerapan produksi harian berskala jutaan pengguna (diluncurkan seluler Okt 2021, desktop Mar 2022)
- **1. Masalah & Tujuan:** Fitur radio personal Deezer Flow sebelumnya mengabaikan suasana hati sesaat pengguna saat menyusun rekomendasi.
- **2. Metodologi:** Mengelompokkan katalog ke dalam enam mood (Chill, Focus, Melancholy, Motivation, Party, You & Me), menyaring trek di atas ambang skor mood, lalu mengurutkan ulang dengan heuristik internal.
- **3. Hasil Terverifikasi:** Berhasil melayani rekomendasi berbasis mood kepada jutaan pengguna setiap hari sejak 2021. Paper ini tidak melaporkan angka persentase kenaikan waktu dengar 8,5% atau penurunan skip 12% sebagaimana tertulis di draf lama.
- **4. Kekuatan:** Bukti adopsi industri nyata berskala besar bahwa rekomendasi sadar-suasana hati dibutuhkan pengguna layanan streaming.
- **5. Kelemahan & Keterbatasan:** Mengunci sesi pada satu kategori mood diskrit tunggal; belum mendukung transisi lintasan emosi kontinu (mood arc).
- **6. Relevansi TA:** Justifikasi urgensi industri di Bab I dan pembanding posisi pada Tabel 2.1 Bab II.

#### [P-06] A Meta-Analysis of Music Emotion Recognition Studies (eerola2026metaanalysis \| ACM Computing Surveys 2026)
- **Penulis & Tahun:** Eerola, T. & Anderson, C. J. (2026) | **Status:** `Aktif (Bab 2)` | **Tabel 2.1:** `Tidak` | **PDF/Highlight:** `pass` | **Tier:** `Tier 2 - Meta-Analisis MER`
- **Dataset / Fitur / Metode / Metrik:** Meta-analisis 34 studi empiris final (553 teridentifikasi -> 96 teks penuh -> 34 studi, 290 model: 86 klasifikasi, 204 regresi) | Lintas fitur akustik, model linier/tree, SVM, dan jaringan saraf pada literatur 2014 sampai 2024 | Meta-analisis sistematis kinerja model terbaik per studi pada tugas regresi V-A dan klasifikasi kategori | Korelasi gabungan regresi (r) dan Matthews Correlation Coefficient (MCC)
- **1. Masalah & Tujuan:** Literatur MER 2014 sampai 2024 menunjukkan variasi metodologi dan pelaporan performa yang tidak seragam sehingga sulit dibandingkan.
- **2. Metodologi:** Menyaring 553 publikasi hingga 34 studi final (290 model) dan merangkum performa prediksi Valence, Arousal, serta kategori emosi beserta rekomendasi pelaporan.
- **3. Hasil Terverifikasi:** Model terbaik per studi mencapai korelasi Arousal r=0,809 (95% CI [0,740; 0,860]; seluruh 102 model r=0,791) dan Valence r=0,669 (tanpa outlier r=0,686, 95% CI [0,635; 0,731]). Klasifikasi mencapai MCC=0,87. Catatan: jeda reaksi penilai 1-3 detik berasal dari Mariooryad & Busso (2015), bukan studi ini.
- **4. Kekuatan:** Sintesis mutakhir ACM Computing Surveys (2026) yang mengoreksi bias pelaporan dan mengonfirmasi asimetri kesulitan Arousal vs Valence.
- **5. Kelemahan & Keterbatasan:** Kajian sekunder; tidak merancang algoritma pengurutan daftar putar ataupun menganalisis metrik transisi antarlagu.
- **6. Relevansi TA:** Landasan Bab II Subbab 2.1.2 mengenai asimetri prediktabilitas Arousal dan Valence pada ruang afektif musik.

#### [P-07] MERT: Acoustic Music Understanding Model with Large-Scale Self-Supervised Training (li2024mert \| ICLR 2024)
- **Penulis & Tahun:** Li, Y., Yuan, R., Zhang, G., dkk. (20 penulis) (2024) | **Status:** `Aktif (Bab 2)` | **Tabel 2.1:** `Tidak` | **PDF/Highlight:** `pass` | **Tier:** `Tier 2 - Foundation Audio Model`
- **Dataset / Fitur / Metode / Metrik:** 160.000 jam audio musik (330M) / 1.000 jam (95M), diuji pada 14 downstream task termasuk EmoMusic | Audio waveform mentah; guru akustik RVQ-VAE (EnCodec) dan guru musikal CQT | Pre-training masked language modeling (MLM) multi-tugas skala 95M dan 330M parameter dengan Pre-LN dan attention relaxation | ROC, AP, Akurasi, F1 beat, dan R² Valence/Arousal (EmoMusic)
- **1. Masalah & Tujuan:** Model SSL wicara gagal menangkap sifat tonal dan nada khusus musik; model audio autoregresif seperti Jukebox terlalu berat untuk inferensi MIR.
- **2. Metodologi:** Melatih encoder Transformer dengan dua pseudo-label paralel (guru akustik RVQ-VAE/K-means dan guru musikal CQT) serta mengevaluasinya pada 14 tugas pemahaman musik.
- **3. Hasil Terverifikasi:** Tabel 1 PDF menunjukkan pada tugas EMO (EmoMusic), MERT-95M RVQ-VAE meraih R² V=60,0% dan A=76,4%, sedangkan MERT-330M RVQ-VAE meraih R² V=61,2% dan A=74,7% (dibanding MULE 57,7% / 70,0% dan Jukebox-5B 61,7% / 72,1%).
- **4. Kekuatan:** Representasi musik pra-latih serbaguna yang jauh lebih ringan daripada Jukebox-5B dan tersedia terbuka untuk komunitas riset.
- **5. Kelemahan & Keterbatasan:** Beban komputasi embedding tetap tinggi dibanding fitur akustik Librosa; tidak dievaluasi langsung untuk pengurutan transisi playlist.
- **6. Relevansi TA:** Pembanding teoretis ekstraksi fitur audio modern vs fitur Librosa berlatensi rendah dan terjelaskan pada Bab II Subbab 2.1.3.

#### [P-08] Known Music, Unknown Response: Leakage-Audited Dynamic Arousal Forecasting With Scheduled Future Music (wen2026leakage \| arXiv:2610.23063v1)
- **Penulis & Tahun:** Wen, B., Zhang, D.-Q., & Tan, T.-P. (2026) | **Status:** `Aktif (Bab 2-3)` | **Tabel 2.1:** `Ya` | **PDF/Highlight:** `pass` | **Tier:** `Tier 1 - Audit Kebocoran Data`
- **Dataset / Fitur / Metode / Metrik:** PMEmo dan pool evaluasi 1.494 lagu DEAM yang diisolasi dari tahap rekayasa | Encoding independen potongan audio 4 detik berbasis representasi MuQ masa lalu/masa depan | Peramalan inovasi arousal dengan pemisahan song-disjoint penuh dan audit kebocoran encoder | Concordance Correlation Coefficient (CCC) dan selisih L2 relatif
- **1. Masalah & Tujuan:** Pemrosesan audio lagu utuh (full-song encoding) dan pemisahan acak berpotensi membocorkan konteks masa depan pada prediksi emosi dinamis.
- **2. Metodologi:** Menahan seluruh identitas lagu di set uji (song-disjoint), mengenkode potongan 4 detik secara independen, dan membandingkan prediksi masa depan benar vs segmen bergeser dari lagu sama.
- **3. Hasil Terverifikasi:** Representasi past/future MuQ menaikkan CCC sebesar 0,389 sampai 0,507 atas afek terbaru dan tetap 0,268 sampai 0,382 di atas model keadaan nonlinier terkalibrasi. Full-song encoding terbukti membocorkan informasi pasca-cutoff (selisih L2 relatif 0,350 sampai 0,445 pada 10 detik sebelum batas potong). Klaim lama inflasi R² 28-45% telah dihapus.
- **4. Kekuatan:** Protokol audit integritas eksperimen sangat ketat dan spesifik pada korpus DEAM.
- **5. Kelemahan & Keterbatasan:** Berfokus pada peramalan inovasi arousal jangka pendek, belum menyentuh dimensi Valence maupun penyusunan daftar putar.
- **6. Relevansi TA:** Dasar protokol anti-kebocoran song-level holdout split 70%/15%/15% (1.261/270/271 lagu, seed=42) pada Bab III Subbab 3.2.

#### [P-09] Towards Unified Music Emotion Recognition across Dimensional and Categorical Models (kang2025unified \| arXiv:2502.03979v3)
- **Penulis & Tahun:** Kang, J. & Herremans, D. (2025) | **Status:** `Aktif (Bab 2)` | **Tabel 2.1:** `Tidak` | **PDF/Highlight:** `pass` | **Tier:** `Tier 2 - Unified MER`
- **Dataset / Fitur / Metode / Metrik:** MTG-Jamendo (56 label kategorikal), DEAM (1.261/271/270), PMEmo (536/116/115), dan EmoMusic (495/124/125) | Embedding MERT + fitur musikal (key dan akor via Transformer) | Kerangka multitask learning terpadu dengan knowledge distillation dari model guru ke model siswa | PR-AUC, ROC-AUC (MTG-Jamendo), serta R² Valence dan Arousal (DEAM, EmoMusic, PMEmo)
- **1. Masalah & Tujuan:** Heterogenitas label antar dataset MER (kategorikal vs dimensional V-A) menyulitkan pelatihan model tunggal lintas korpus.
- **2. Metodologi:** Menggabungkan representasi MERT dengan Transformer fitur akor/nada dasar, lalu mentransfer soft logits model guru tiap dataset melalui KL divergence loss ke satu model siswa.
- **3. Hasil Terverifikasi:** Tabel II PDF menunjukkan MERT + Chord/Key Transformer + FNN melampaui MERT saja di seluruh korpus: MTG-Jamendo PR-AUC naik 0,1297 ke 0,1521 (ROC-AUC 0,7590 ke 0,7806), DEAM R² V=0,5131 dan A=0,6025 (dari 0,4972 dan 0,5951). Catatan: klaim lama proyeksi polar atan2 telah dihapus.
- **4. Kekuatan:** Menggunakan split DEAM 1.261/271/270 yang sejalan dengan rasio 70/15/15 dan menguji empat korpus sekaligus.
- **5. Kelemahan & Keterbatasan:** Berfokus pada tugas prediksi MER lintas dataset, tidak merancang algoritma sekuensing daftar putar.
- **6. Relevansi TA:** Penguat kajian representasi ruang V-A modern dan keselarasan lintas paradigma di Bab II Subbab 2.1.1.

#### [P-10] Leveraging LLM Embeddings for Cross Dataset Label Alignment and Zero Shot Music Emotion Prediction (liu2024leveraging \| arXiv:2410.11522)
- **Penulis & Tahun:** Liu, R., Roy, A., & Herremans, D. (2024) | **Status:** `Aktif (Bab 2)` | **Tabel 2.1:** `Tidak` | **PDF/Highlight:** `pass` | **Tier:** `Tier 3 - Cross-Dataset LLM`
- **Dataset / Fitur / Metode / Metrik:** MTG-Jamendo (56 label), CAL500 (17 label), dan Emotify (9 label) | MERT-v1-95M (segmen audio 10 detik) dan Sentence Transformer all-MiniLM-L6-v2 (embedding label LLM) | Non-parametric clustering label emosi di ruang LLM + pemetaan fitur MERT dengan alignment regularization (triplet cosine loss) | Macro-F1 pada evaluasi in-domain dan zero-shot lintas dataset
- **1. Masalah & Tujuan:** Perbedaan taksonomi label emosi antar-dataset MER mencegah generalisasi model ke kategori emosi yang belum pernah dilihat.
- **2. Metodologi:** Mengelompokkan embedding teks label dari beberapa dataset secara non-parametrik menjadi pusat klaster, lalu memetakan embedding audio MERT ke ruang semantik label tersebut dengan regularisasi triplet loss.
- **3. Hasil Terverifikasi:** Baseline satu dataset meraih macro-F1 in-domain 0,078 (MTG-Jamendo), 0,380 (CAL500), dan 0,448 (Emotify); pengelompokan label LLM dan regularisasi penyelarasan mendukung inferensi zero-shot pada label baru tanpa pelatihan ulang.
- **4. Kekuatan:** Pendekatan inovatif untuk menjembatani taksonomi emosi diskrit antar-dataset tanpa anotasi manual ulang.
- **5. Kelemahan & Keterbatasan:** Berfokus pada label emosi kategorikal diskrit dengan segmen 10 detik; tidak menyediakan anotasi trajektori kontinu sub-detik.
- **6. Relevansi TA:** Referensi pembanding dalam Bab II Subbab 2.1.6 mengenai arah riset pemanfaatan LLM untuk pemodelan emosi musik.

#### [P-11] Multi-Modal Song Mood Detection with Deep Learning (pyrovolakis2022multimodal \| Sensors 2022, 22(3):1065)
- **Penulis & Tahun:** Pyrovolakis, K., Tzouveli, P., & Stamou, G. (2022) | **Status:** `Aktif (Bab 1)` | **Tabel 2.1:** `Tidak` | **PDF/Highlight:** `pass` | **Tier:** `Tier 3 - Multimodal Mood`
- **Dataset / Fitur / Metode / Metrik:** MoodyLyrics (18.115 pasang lirik empat baris) dan data audio segmen 10 detik (4 kelas mood diskrit) | Fitur audio (mel-spectrogram/CNN model A1) dan embedding teks BERT (model T2) | Arsitektur multimodal BERT + CNN (M1) dengan agregasi arithmetic mean prediksi segmen audio 10 detik | Accuracy (%) dan Loss cross-entropy
- **1. Masalah & Tujuan:** Klasifikasi mood musik unimodal sering kurang akurat ketika sinyal audio dan makna lirik tidak selaras.
- **2. Metodologi:** Memotong audio menjadi segmen 10 detik, melatih model teks (T'1, T2), model audio (A1), dan fusi multimodal (M1) pada rasio latih-uji 80/20, lalu merata-ratakan prediksi segmen lagu.
- **3. Hasil Terverifikasi:** Tabel 6 PDF mencatat akurasi T'1=67,98%, T2=69,11%, A1=70,51%, dan M1 (BERT + CNN)=94,58% (loss 0,156). Catatan audit: klaim lama variansi 15-35% dan klaim bobot atensi intro-outro telah dihapus karena tidak ada di PDF.
- **4. Kekuatan:** Akurasi klasifikasi 4 kelas multimodal tinggi dan terdokumentasi rapi beserta waktu komputasi.
- **5. Kelemahan & Keterbatasan:** Mengagregasi prediksi segmen 10 detik menjadi satu label rata-rata statis per lagu sehingga variasi emosi internal tidak terekam.
- **6. Relevansi TA:** Contoh konkret di Bab I mengenai praktik agregasi statis dalam riset MER yang mengabaikan dinamika intra-lagu.

#### [P-12] Musical Audio Similarity with Self-supervised Convolutional Neural Networks (thome2022musical \| arXiv:2202.02112)
- **Penulis & Tahun:** Thomé, C., Piwell, S., & Utterbäck, O. (2022) | **Status:** `Aktif (Bab 2)` | **Tabel 2.1:** `Ya` | **PDF/Highlight:** `pass` | **Tier:** `Tier 2 - Kemiripan Audio`
- **Dataset / Fitur / Metode / Metrik:** 40.000 trek katalog Epidemic Sound (pencarian segmen audio) | Representasi audio mentah dengan transformasi musikal | Self-supervised CNN berbasis triplet loss untuk pencarian kemiripan audio | mAP (genre, mood, trek) dan skor opini subjektif (MOS) dari wawancara lima produser video
- **1. Masalah & Tujuan:** Produser video membutuhkan mesin pencari kemiripan musik berbasis contoh audio alih-alih tag teks metadata.
- **2. Metodologi:** Melatih CNN swa-supervisi menggunakan triplet loss dan augmentasi transformasi musikal, lalu mengevaluasi retrieval serta persepsi lima pengguna profesional.
- **3. Hasil Terverifikasi:** Mencapai mAP genre 0,7095, mood 0,5087, dan trek 0,8490, serta rerata skor kemiripan perseptual 7,8/10 pada uji pengguna. Klaim lama Barlow Twins/SimCLR dan +34% atas MFCC telah dihapus.
- **4. Kekuatan:** Menghubungkan evaluasi mAP otomatis dengan wawancara pengguna profesional di skenario industri nyata.
- **5. Kelemahan & Keterbatasan:** Tidak memiliki pemodelan emosi kontinu dan tidak menyusun urutan daftar putar berbasis kurva mood arc.
- **6. Relevansi TA:** Bukti di Bab II bahwa evaluasi kemiripan musik otomatis tetap memerlukan validasi manusia (Tabel 2.1).

#### [P-13] Agreement Among Human and Automated Estimates of Similarity in a Global Music Sample (daikoku2022agreement \| FMA 2022)
- **Penulis & Tahun:** Daikoku, H., Ding, S., Benetos, E., Wood, A. L. C., Shimizono, T., Sanne, U. S., Fujii, S., & Savage, P. E. (2022) | **Status:** `Aktif (Bab 1-3)` | **Tabel 2.1:** `Ya` | **PDF/Highlight:** `pass` | **Tier:** `Tier 2 - Persepsi Manusia vs MIR`
- **Dataset / Fitur / Metode / Metrik:** 30 lagu tradisional global dinilai oleh 62 partisipan Jepang | Fitur MIR otomatis dibandingkan anotasi ahli Cantometrics dan penilaian perseptual manusia | Analisis korelasi antara estimasi kemiripan otomatis MIR, pakar, dan pendengar manusia | Korelasi (r) dan kesepakatan antarpenilai Cohen's Kappa
- **1. Masalah & Tujuan:** Belum jelas apakah algoritma kemiripan audio otomatis MIR yang dikembangkan pada musik Barat selaras dengan persepsi manusia lintas budaya.
- **2. Metodologi:** Mengumpulkan penilaian kemiripan dari 62 partisipan pada 30 lagu tradisional lalu membandingkannya terhadap anotasi ahli dan algoritma MIR otomatis.
- **3. Hasil Terverifikasi:** Korelasi antara metode otomatis MIR dan penilaian manusia selalu lemah (r < 0,2), meskipun kesepakatan antarpenilai manusia berada di atas peluang acak (rerata Cohen's Kappa = 0,29; kategori cukup, batas moderat 0,41 sampai 0,60). Catatan: r=0,49 sampai 0,63 berasal dari Lee et al. (2021).
- **4. Kekuatan:** Bukti empiris langsung adanya jurang semantik antara metrik komputasional otomatis dan persepsi dengar manusia.
- **5. Kelemahan & Keterbatasan:** Sampel lagu kecil (30 lagu tradisional) dan tidak menguji pengurutan daftar putar komersial.
- **6. Relevansi TA:** Justifikasi utama di Bab I, II, dan III untuk memadukan evaluasi komputasional GPU dengan Blind A/B Listening Test manusia (N >= 30).

#### [P-14] Automatic Music Playlist Generation via Simulation-based Reinforcement Learning (tomasi2023automatic \| ACM KDD 2023)
- **Penulis & Tahun:** Tomasi, F., Cauteruccio, J., Kanoria, S., Ciosek, K., Rinaldi, M., & Dai, Z. (2023) | **Status:** `Aktif (Bab 1-2)` | **Tabel 2.1:** `Ya` | **PDF/Highlight:** `pass` | **Tier:** `Tier 2 - RL Playlist`
- **Dataset / Fitur / Metode / Metrik:** Dataset publik dan log sesi dengar produksi Spotify (pool 1.000 kandidat per slate) | Representasi sesi dan embedding item dalam simulator lingkungan pengguna (CWM/SWM) | Action-Head Deep Q-Network (AH-DQN) dilatih pada simulator sesi dengar pengguna | Rata-rata completion reward simulasi (SWM) dan evaluasi reward online
- **1. Masalah & Tujuan:** Penyaringan kolaboratif konvensional memicu ketidakselarasan antara metrik offline dan kepuasan pendengar online pada penyusunan daftar putar sekuensial.
- **2. Metodologi:** Membangun simulator dinamika pengguna dari log sesi dengar, lalu melatih agen AH-DQN untuk menangani ruang aksi kombinatorial besar tanpa mengasumsikan pengguna hanya memilih satu item.
- **3. Hasil Terverifikasi:** Kebijakan RL mampu melampaui pengacakan (random shuffle) dan menangkap informasi pengurutan trek berdasarkan reward penyelesaian sesi. Klaim lama +18% retensi dibanding KNN tidak berasal dari teks PDF terverifikasi dan telah dihapus.
- **4. Kekuatan:** Divalidasi dalam simulasi maupun pengujian online pada skala industri Spotify.
- **5. Kelemahan & Keterbatasan:** Membutuhkan log interaksi raksasa dan simulator mahal; bersifat black-box dan tidak mengikuti lintasan koordinat emosi eksplisit.
- **6. Relevansi TA:** Pembanding paradigma RL skala industri terhadap pipeline geometris KNN + penyelarasan trajektori yang transparan dan ringan (Tabel 2.1).

#### [P-15] The Impact of Playlist Characteristics on Coherence in User-Curated Music Playlists (schweiger2025impact \| EPJ Data Science 2025)
- **Penulis & Tahun:** Schweiger, H., Parada-Cabaleiro, E., & Schedl, M. (2025) | **Status:** `Aktif (Bab 1-3)` | **Tabel 2.1:** `Ya` | **PDF/Highlight:** `pass` | **Tier:** `Tier 1 - Koherensi Playlist`
- **Dataset / Fitur / Metode / Metrik:** Spotify Million Playlist Dataset (MPD, 1 juta playlist kurasi pengguna) | 10 fitur audio (termasuk valence dan energy) + 1 fitur metadata artis | Formulasi metrik sequential transition coherence dan analisis korelasi/inferensi kausal | Sequential Transition Coherence lintas atribut kurasi
- **1. Masalah & Tujuan:** Konsep koherensi playlist selama ini didefinisikan secara kabur dan belum memiliki formulasi terstandarisasi berbasis urutan lagu.
- **2. Metodologi:** Memformalkan koherensi transisi sekuensial pada 1 juta playlist MPD dan menguji pengaruh panjang daftar putar, jumlah suntingan, dan popularitas trek.
- **3. Hasil Terverifikasi:** Playlist yang lebih panjang cenderung lebih koheren, sedangkan jumlah suntingan dan popularitas trek menurunkan koherensi. Koreksi audit: penulis berjumlah 3 orang (tanpa Eva Zangerle) dan studi ini tidak melaporkan angka skip rate 37%.
- **4. Kekuatan:** Skala validasi sangat besar (1 juta playlist nyata kurasi manusia) di jurnal Q1 EPJ Data Science.
- **5. Kelemahan & Keterbatasan:** Memakai fitur agregat statis Spotify API tanpa akses ke audio mentah atau anotasi emosi kontinu 2 Hz.
- **6. Relevansi TA:** Landasan teoritis konsep koherensi transisi sekuensial di Bab I, II (Tabel 2.1), dan formulasi BJC di Bab III.

#### [P-16] MOODetector: A Prototype Software Tool for Mood-based Playlist Generation (cardoso2011moodetector \| INForum 2011)
- **Penulis & Tahun:** Cardoso, L., Panda, R., & Paiva, R. P. (2011) | **Status:** `Aktif (Bab 1-2)` | **Tabel 2.1:** `Ya` | **PDF/Highlight:** `pass` | **Tier:** `Tier 2 - Perintis Mood Playlist`
- **Dataset / Fitur / Metode / Metrik:** Koleksi 194 klip musik berdurasi 25 detik berlabel ruang Thayer | Ekstraksi fitur audio untuk regresi dan klasifikasi kuadran di bidang Thayer (jendela segmen 1,5 s untuk pelacakan mood) | Purwarupa pemutar musik dengan gambar lintasan mood interaktif pengguna dan pencocokan jarak ke titik seed | R² regresi Arousal dan Valence serta akurasi klasifikasi kuadran
- **1. Masalah & Tujuan:** Memungkinkan pengguna membuat playlist berdasarkan satu lagu acuan atau menggambar jalur transisi emosi pada antarmuka 2D.
- **2. Metodologi:** Mengestimasi nilai V-A di bidang Thayer dan melacak perubahan mood pada segmen 1,5 detik; memilih lagu berdasarkan kedekatan jarak ke lintasan gambar pengguna.
- **3. Hasil Terverifikasi:** Mencapai akurasi regresi R² Arousal = 63% dan Valence = 35,6% pada tahap eksperimen awal, serta membuktikan kelayakan visualisasi lintasan emosi.
- **4. Kekuatan:** Karya rintisan awal yang mempopulerkan konsep pembuatan daftar putar berbasis lintasan emosi di bidang 2D.
- **5. Kelemahan & Keterbatasan:** Korpus kecil (194 klip 25 s), tanpa metrik formal kehalusan transisi antarlagu, dan tanpa uji persepsi transisi sekuensial.
- **6. Relevansi TA:** Titik awal kronologis evolusi riset mood-arc pada Bab I dan Tabel 2.1 Bab II.

#### [P-17] FMA: A Dataset for Music Analysis (defferrard2017fma \| ISMIR 2017)
- **Penulis & Tahun:** Defferrard, M., Benzi, K., Vandergheynst, P., & Bresson, X. (2017) | **Status:** `Aktif (Bab 3)` | **Tabel 2.1:** `Tidak` | **PDF/Highlight:** `pass` | **Tier:** `Tier 3 - Korpus Terbuka FMA`
- **Dataset / Fitur / Metode / Metrik:** Free Music Archive (106.574 trek, 16.341 artis, 14.854 album, 161 genre, 917 GiB) | Gelombang audio penuh, metadata lengkap, dan fitur audio terkomputasi awal | Pembuatan korpus benchmark terbuka dengan pembagian train/val/test dan subset (small, medium, large, full) | Baseline klasifikasi genre pada dataset terbuka
- **1. Masalah & Tujuan:** Penelitian MIR terhambat keterbatasan akses legal terhadap audio mentah berkualitas tinggi akibat hak cipta.
- **2. Metodologi:** Menghimpun 106.574 trek berlisensi Creative Commons (343 hari audio) beserta taksonomi genre hierarkis dan kode ekstraksi fitur.
- **3. Hasil Terverifikasi:** Menjadi sumber korpus audio terbuka standar dunia yang mendukung reproduksibilitas penuh dan menjadi sumber trek audio mentah bagi korpus DEAM.
- **4. Kekuatan:** Lisensi Creative Commons mendukung prinsip Open Data pasca-sidang dan penyertaan skrip reproduksi.
- **5. Kelemahan & Keterbatasan:** Tidak menyertakan anotasi emosi afektif kontinu 2 Hz.
- **6. Relevansi TA:** Rujukan asal-usul legalitas audio mentah DEAM pada Bab III Subbab 3.2.

#### [P-18] Music Emotion Recognition: The Role of Individuality (yang2007music \| ACM MM HCM '07)
- **Penulis & Tahun:** Yang, Y.-H., Su, Y.-F., Lin, Y.-C., & Chen, H. H. (2007) | **Status:** `Aktif (Bab 2-3)` | **Tabel 2.1:** `Tidak` | **PDF/Highlight:** `pass` | **Tier:** `Tier 3 - Subjektivitas MER`
- **Dataset / Fitur / Metode / Metrik:** 195 klip musik beranotasi multi-evaluator manusia | Fitur akustik kontinu yang dipetakan ke nilai Arousal-Valence | Group-wise MER (GWMER) dan Personalized MER (PMER) berbasis Support Vector Regression (SVR) | Mean Absolute Error (MAE), MSE, dan R² per tingkat error
- **1. Masalah & Tujuan:** Perbedaan individual (gender, kepribadian, pengalaman musik) memengaruhi persepsi emosi lagu namun belum dimodelkan secara eksplisit pada sistem MER.
- **2. Metodologi:** Membandingkan regresi per kelompok faktor individu (GWMER) dan regresi terpersonalisasi per pengguna (PMER) terhadap model umum konsensus.
- **3. Hasil Terverifikasi:** Menunjukkan bahwa nilai Valence cenderung menumpuk di sekitar netral akibat perata-rataan perbedaan antar-penilai (setengah menilai positif, setengah negatif), sementara Arousal terklaster lebih jelas; personalisasi memperbaiki akurasi prediksi.
- **4. Kekuatan:** Studi klasik pionir yang menegaskan peran subjektivitas manusia dalam evaluasi emosi musik.
- **5. Kelemahan & Keterbatasan:** Ukuran sampel kecil (195 klip) dan anotasi masih statis per klip.
- **6. Relevansi TA:** Landasan keterbatasan eksternal validitas anotasi urun daya DEAM dan urgensi uji perseptual berpasangan pada Bab II dan III.

#### [P-19] Feature Centric Based Deep Learning Approach for Music Mood Recognition with HuBERT Transformer Model (sun2025feature \| Sci. Rep. 2025, Article in Press)
- **Penulis & Tahun:** Sun, Y. (2025) | **Status:** `Aktif (Bab 2)` | **Tabel 2.1:** `Tidak` | **PDF/Highlight:** `pass` | **Tier:** `Tier 3 - HuBERT Mood`
- **Dataset / Fitur / Metode / Metrik:** Dataset publik 5 kelas mood (Aggressive, Happy, Dramatic, Sad, Romantic; 500 audio/kelas = 2.500 file) | Lima fitur audio termasuk STFT dan MFCC serta representasi HuBERT | Perbandingan HuBERT, ConvFormer, LSTM, dan YAMNet untuk klasifikasi mood diskrit | Accuracy, Precision, Recall, dan F1-Score per kelas
- **1. Masalah & Tujuan:** Mengevaluasi efektivitas arsitektur transformer (HuBERT) dibandingkan model deep learning dan pre-trained audio lain pada klasifikasi mood.
- **2. Metodologi:** Melatih dan membandingkan HuBERT, ConvFormer, LSTM, dan YAMNet pada korpus 5 label mood statis (masing-masing 500 file).
- **3. Hasil Terverifikasi:** Model usulan mencatat akurasi 95% per kelas pada tabel hasil (F1 0,93 sampai 0,96). Catatan audit penting: naskah berupa Article in Press belum disunting final, dataset bukan DEAM, dan perbedaan antar model perlu kehati-hatian statistik.
- **4. Kekuatan:** Menambah referensi mutakhir 2025 mengenai adaptasi model transformer audio untuk pengenalan mood.
- **5. Kelemahan & Keterbatasan:** Naskah unedited Article in Press pada label statis diskrit 5 kelas; tidak menguji deret waktu kontinu DEAM maupun playlist.
- **6. Relevansi TA:** Rujukan pembanding paradigma fitur audio transformer pada Bab II Subbab 2.1.3 dengan catatan kehati-hatian audit.

#### [P-20] Emotion Manipulation Through Music - A Deep Learning Interactive Visual Approach (abdalla2024emotion \| arXiv:2406.08623)
- **Penulis & Tahun:** Abdalla, A. N., Osborne, J., & Andonie, R. (2024) | **Status:** `Aktif (Bab 2)` | **Tabel 2.1:** `Tidak` | **PDF/Highlight:** `pass` | **Tier:** `Tier 3 - Manipulasi Emosi Visual`
- **Dataset / Fitur / Metode / Metrik:** 4Q Audio Emotion Dataset (uji utama) dan DEAM (uji pemetaan kuadran; naskah asli salah ketik 1.902) | Transformasi kunci nada, instrumentasi SoundFont, dan fitur musikal pada ruang Russell | Pipeline interaktif Semantic Manipulation of Music (SMM) + klasifier kuadran deep learning | Akurasi klasifikasi kuadran pada dataset 4Q dan visualisasi pergeseran di bidang Russell
- **1. Masalah & Tujuan:** Riset MER umumnya hanya mengidentifikasi emosi tanpa menyediakan cara interaktif untuk mengubah emosi lagu sambil mempertahankan melodi.
- **2. Metodologi:** Memodifikasi atribut kunci dan instrumentasi sebuah lagu untuk menggesernya ke kuadran berlawanan pada model Russell, lalu memverifikasi hasilnya dengan klasifier deep learning.
- **3. Hasil Terverifikasi:** Tabel 1 PDF melaporkan akurasi klasifier penulis sebesar 70% pada dataset 4Q (dibanding MLP 63%, L3-Net 72%, SVM 73,5%, Chaudhary 88,47%). Koreksi audit: penulis ke-3 Răzvan Andonie (bukan Marinescu), venue arXiv (bukan ICASSP), dan tanpa klaim kepuasan 35%.
- **4. Kekuatan:** Memperkenalkan konsep manipulatif visual berbasis ruang Russell dengan kode terbuka.
- **5. Kelemahan & Keterbatasan:** Akurasi klasifier moderat dan tidak menyusun urutan daftar putar rekaman asli tanpa modifikasi audio.
- **6. Relevansi TA:** Rujukan arah riset manipulasi afektif visual berbasis ruang sirkumpleks Russell pada Bab II Subbab 2.1.6.

#### [P-22] REMAST: Real-Time Emotion-Based Music Arrangement With Soft Transition (wang2025remast \| IEEE TAC 2025, Vol. 16 No. 2)
- **Penulis & Tahun:** Wang, Z., Ma, L., Zhang, C., dkk. (11 penulis) (2025) | **Status:** `Aktif (Bab 1-3)` | **Tabel 2.1:** `Ya` | **PDF/Highlight:** `pass` | **Tier:** `Tier 2 - Transisi Halus (BJC)`
- **Dataset / Fitur / Metode / Metrik:** VGMIDI (3.099 MIDI), DEAM (1.680 klip), PMEmo, E-GComp, Pop1K7 | Empat fitur teori musik dan arah trajektori emosi | Fused emotion conditioning (Median Emotion, Emotion Concat, Features Concat) + melody downsampling + koreksi arah trajektori | Chord Entropy Coherence (CEC), coherence, similarity, real-time fit, dan skor softness subjektif
- **1. Masalah & Tujuan:** Penataan musik afektif konvensional hanya mengejar kecocokan emosi seketika namun menghasilkan sentakan kasar saat transisi antarsegmen.
- **2. Metodologi:** Menggabungkan emosi langkah waktu sebelumnya (t-1) dengan target saat ini (t) untuk mengkondisikan transisi musik yang lebih halus secara real-time.
- **3. Hasil Terverifikasi:** Mereduksi CEC sebesar 50,6% dibandingkan TG-Muhamed (7,51 +/- 0,66 menjadi 3,71 +/- 0,31) dan meraih skor softness subjektif 3,79/5,00 (p < 0,03). Early access 2024; isu jurnal resmi April-Juni 2025.
- **4. Kekuatan:** Validasi Q1 IEEE TAC dengan bukti kuantitatif objektif maupun subjektif tentang pentingnya pengendalian inersia emosi di batas segmen.
- **5. Kelemahan & Keterbatasan:** Diterapkan pada aransemen musik simbolik MIDI generatif, bukan kurasi trek rekaman audio utuh.
- **6. Relevansi TA:** Rujukan otoritatif utama perumusan penalti Boundary Jump Cost (BJC) di Bab II Subbab 2.1.4, Tabel 2.1, dan Bab III Subbab 3.3.2.

#### [P-23] Data-Driven Decoding of Russell's Circumplex Model of Affect (belaref2026datadriven \| arXiv:2606.16843v1)
- **Penulis & Tahun:** Belaref, A., Sadok, S., Noumir, Z., & Séguier, R. (2026) | **Status:** `Aktif (Bab 1-3)` | **Tabel 2.1:** `Ya` | **PDF/Highlight:** `pass` | **Tier:** `Tier 2 - Revalidasi Russell`
- **Dataset / Fitur / Metode / Metrik:** CoLiTec, TESS (2.800 audio), MSP-Podcast (9.673 turns), dan frasa sintetis LLM (1.400 frasa) | Embedding audio wicara wav2vec 2.0 dan teks RoBERTa | Analisis geometri ruang laten Transformer multimodal dan dekode statistik sirkular zero-shot | Kesesuaian urutan siklik (cyclic mismatches) dan deviasi sudut terhadap rujukan Russell
- **1. Masalah & Tujuan:** Memeriksa apakah ruang representasi laten model Transformer modern secara alami membentuk topologi sirkumpleks Russell tanpa label paksaan.
- **2. Metodologi:** Mengevaluasi Task 1 (fusi audio-teks wicara pada 8 emosi primer) dan Task 2 (RoBERTa-base pada 28 istilah emosi beserta frasa sintetis LLM).
- **3. Hasil Terverifikasi:** Task 1 merekonstruksi urutan sirkular delapan emosi primer tanpa ketidaksesuaian siklik (zero cyclic mismatches). Task 2 memetakan 21/28 istilah emosi (75%) dalam deviasi sudut < 30 derajat terhadap rujukan Russell.
- **4. Kekuatan:** Memberikan bukti komputasional mutakhir bahwa geometri sirkumpleks 1980 tetap valid secara struktural pada model modern.
- **5. Kelemahan & Keterbatasan:** Evaluasi terbatas pada wicara dan frasa teks sintetis LLM; belum diuji pada rekaman musik polifonik penuh.
- **6. Relevansi TA:** Perisai ilmiah utama Bab I dan Bab II dalam mempertahankan ruang 2D Valence-Arousal Russell.

#### [P-24] Ablation Studies in Artificial Neural Networks (meyes2019ablation \| arXiv:1901.08644)
- **Penulis & Tahun:** Meyes, R., Lu, M., Waubert de Puiseau, C., & Meisen, T. (2019) | **Status:** `Aktif (Bab 3)` | **Tabel 2.1:** `Tidak` | **PDF/Highlight:** `pass` | **Tier:** `Tier 2 - Metodologi Ablasi`
- **Dataset / Fitur / Metode / Metrik:** Eksperimen klasifikasi dan representasi jaringan saraf tiruan | Aktivasi unit/lapisan model teruji | Protokol ablasi komponen terkontrol (mematikan satu komponen sementara lainnya identik) | Perubahan performa relatif dan atribusi kontribusi komponen
- **1. Masalah & Tujuan:** Sistem multi-komponen sering tidak dapat membuktikan modul mana yang benar-benar menyebabkan peningkatan performa.
- **2. Metodologi:** Merumuskan protokol eksperimen terkontrol dengan mencabut modul tunggal secara terisolasi untuk menguji efek kausalnya.
- **3. Hasil Terverifikasi:** Membuktikan bahwa pengujian ablasi sistematis mengidentifikasi peran nyata maupun redundansi tiap bagian sistem.
- **4. Kekuatan:** Standar metodologi ablasi yang jelas, ringan diterapkan, dan diterima luas pada literatur komputasi.
- **5. Kelemahan & Keterbatasan:** Studi asal berfokus pada unit jaringan saraf, perlu diadaptasi ke komponen algoritma sekuensing.
- **6. Relevansi TA:** Landasan desain uji ablasi Bab III Subbab 3.5.5 (Trajectory Filter OFF [gaur_vector] vs ON pada 540 batch run).

#### [P-25] A Scalable Framework for Automatic Playlist Continuation on Music Streaming Services (bendada2023scalable \| ACM SIGIR 2023)
- **Penulis & Tahun:** Bendada, W., Salha-Galvan, G., Bouabça, T., & Cazenave, T. (2023) | **Status:** `Aktif (Bab 3)` | **Tabel 2.1:** `Tidak` | **PDF/Highlight:** `pass` | **Tier:** `Tier 2 - Two-Stage APC`
- **Dataset / Fitur / Metode / Metrik:** Spotify Million Playlist Dataset (MPD) dan katalog Deezer | Metadata trek dan embedding audio/interaksi pengguna | Arsitektur modular two-stage represent-then-aggregate untuk kelanjutan daftar putar | R-Precision, NDCG, Clicks, dan delta evaluasi ablasi
- **1. Masalah & Tujuan:** Layanan streaming memerlukan kerangka kelanjutan daftar putar yang cepat diskalakan sekaligus terukur kontribusi tiap modulnya.
- **2. Metodologi:** Memisahkan modul representasi dan agregasi lalu membandingkan kontribusi masing-masing varian secara terisolasi.
- **3. Hasil Terverifikasi:** Menunjukkan bahwa pemisahan modul dan evaluasi ablasi sistematis meningkatkan efisiensi dan ketepatan rekomendasi kelanjutan daftar putar.
- **4. Kekuatan:** Standar konferensi Core A* (SIGIR 2023) untuk validasi modular pipeline playlist.
- **5. Kelemahan & Keterbatasan:** Berfokus pada histori interaksi playlist, bukan interpolasi kurva mood-arc berbasis trajektori emosi audio.
- **6. Relevansi TA:** Memperkuat arsitektur modular dua tahap dan uji ablasi pada Bab III Subbab 3.5.5.

#### [P-26] Correcting Time-Continuous Emotional Labels by Modeling the Reaction Lag of Evaluators (mariooryad2015correcting \| IEEE TAC 2015)
- **Penulis & Tahun:** Mariooryad, S. & Busso, C. (2015) | **Status:** `Aktif (Bab 2-3)` | **Tabel 2.1:** `Tidak` | **PDF/Highlight:** `pass` | **Tier:** `Tier 1 - Reaction Lag`
- **Dataset / Fitur / Metode / Metrik:** Korpus anotasi emosi kontinu (activation/valence) | Deret waktu label emosi kontinu multi-anotator | Pemodelan dan koreksi jeda waktu reaksi penilai (evaluator reaction lag) | Peningkatan keselarasan/korelasi label terhadap fitur ekspresi
- **1. Masalah & Tujuan:** Penilai manusia memerlukan waktu observasi, evaluasi, dan respons motorik sehingga label kontinu selalu terlambat terhadap stimulus.
- **2. Metodologi:** Mengestimasi jeda reaksi penilai secara adaptif dan membandingkannya dengan pergeseran tetap.
- **3. Hasil Terverifikasi:** Jeda reaksi penilai berkisar 1 sampai 6 detik bergantung pada anotator dan dimensi emosi; koreksi tetap 1 sampai 3 detik sudah meningkatkan akurasi.
- **4. Kekuatan:** Rujukan primer otoritatif IEEE TAC yang mencegah salah atribusi fenomena reaction lag ke studi lain.
- **5. Kelemahan & Keterbatasan:** Berfokus pada ekspresi afektif umum, bukan spesifik kurasi playlist musik.
- **6. Relevansi TA:** Justifikasi desain moving average filter 3 timestamp (1,5 detik) pada Bab II Subbab 2.1.2 dan Bab III Subbab 3.2.

#### [P-27] 1000 Songs for Emotional Analysis of Music (soleymani20131000songs \| ACM CrowdMM '13)
- **Penulis & Tahun:** Soleymani, M., Caro, M. N., Schmidt, E. M., Sha, C.-Y., & Yang, Y.-H. (2013) | **Status:** `Aktif (Bab 3)` | **Tabel 2.1:** `Tidak` | **PDF/Highlight:** `pass` | **Tier:** `Tier 1 - Dataset Pendahulu`
- **Dataset / Fitur / Metode / Metrik:** 1.000 klip musik (45 detik) dari Free Music Archive | Fitur audio akustik dan anotasi dinamis urun daya | Protokol pengumpulan label emosi kontinu Valence-Arousal berbasis web (MediaEval 2013) | Reliabilitas anotasi antar-penilai
- **1. Masalah & Tujuan:** Menyediakan korpus publik pertama berskala menengah dengan anotasi emosi dinamis berbasis urun daya.
- **2. Metodologi:** Merancang protokol penilaian dinamis 2 Hz dan memotong 15 detik pertama sebagai periode adaptasi penilai.
- **3. Hasil Terverifikasi:** Melahirkan korpus EmoMusic/1000 Songs yang kemudian diperluas oleh Aljanaki et al. (2017) menjadi korpus DEAM (1.802 klip).
- **4. Kekuatan:** Dokumentasi lengkap asal-usul protokol anotasi dinamis yang diwarisi langsung oleh DEAM.
- **5. Kelemahan & Keterbatasan:** Jumlah lagu lebih kecil dibanding DEAM (1.000 vs 1.802 klip).
- **6. Relevansi TA:** Penjelas historis protokol pemotongan offset 15 detik dan sumber dataset DEAM di Bab III Subbab 3.2.

#### [P-28] Controllable Embedding Transformation for Mood-Guided Music Retrieval (wilkins2025controllable \| arXiv:2510.20759v3)
- **Penulis & Tahun:** Wilkins, J., Kim, J., Davies, M. E. P., Bello, J. P., & McCallum, M. C. (2025) | **Status:** `Aktif (Bab 1-2)` | **Tabel 2.1:** `Ya` | **PDF/Highlight:** `pass` | **Tier:** `Tier 2 - Mood-Guided Retrieval`
- **Dataset / Fitur / Metode / Metrik:** Korpus tertutup skala besar dan MTG-Jamendo (4.000 trek) | Embedding MULE 1.728 dimensi (dirata-ratakan dari jendela 3 s) | MLP transformasi embedding dengan pencuplikan target proksi dan tiga fungsi loss (cosine, triplet, cosBCE); split artist-disjoint 80/10/10 | Mood P@1, Genre P@1, dan Instrumentation J@1
- **1. Masalah & Tujuan:** Embedding audio umum tidak memberi kontrol untuk menggeser satu atribut mood sembari mempertahankan genre dan instrumentasi.
- **2. Metodologi:** Melatih transformasi MLP dengan proxy target acak top-100 tanpa label target saat inferensi; diuji pada MTG-Jamendo dan korpus besar.
- **3. Hasil Terverifikasi:** Meraih Mood P@1 = 0,83, Genre P@1 = 0,29, Inst. J@1 = 0,45 pada MTG-Jamendo serta Mood P@1 = 0,96 dan Genre P@1 = 0,32 pada korpus besar. Revisi v3 pada Oktober 2026.
- **4. Kekuatan:** Menerapkan split artist-disjoint anti-kebocoran dan kontrol mood yang terukur secara kuantitatif.
- **5. Kelemahan & Keterbatasan:** Embedding dirata-ratakan menjadi satu vektor statis per lagu, terbatas pada empat mood diskrit, data utama tertutup, dan tanpa uji dengar manusia.
- **6. Relevansi TA:** Pembanding SOTA mood-guided retrieval 2025-2026 di Bab I, II Subbab 2.1.6, dan Tabel 2.1.

#### [P-29] Mood-Aware Music Recommendation: Integrating User Affective Signals into Ranking Systems (zeng2026moodaware \| arXiv:2606.13858v1)
- **Penulis & Tahun:** Zeng, T. & Umrawal, A. K. (2026) | **Status:** `Aktif (Bab 1-2)` | **Tabel 2.1:** `Ya` | **PDF/Highlight:** `pass` | **Tier:** `Tier 2 - Affective Ranking`
- **Dataset / Fitur / Metode / Metrik:** Spotify OAuth + Last.fm + ReccoBeats API (27 pasangan penilaian dari 6 partisipan) | Koordinat statis energi dan valensi per lagu via ReccoBeats API | Pengambilan kandidat kemiripan dan penyaringan softmax/Boltzmann exp(-D/k) di bidang energy-valence vs baseline KNN deterministik | Skor studi pengguna single-blind Likert 1 sampai 5 dan uji Mann-Whitney
- **1. Masalah & Tujuan:** Collaborative filtering sangat jarang (sparsitas > 99,9%) dan mengabaikan kondisi suasana hati pengguna saat ini.
- **2. Metodologi:** Memperingkat ulang kandidat lagu berdasarkan jarak kuadrat di ruang energy-valence dengan pembobotan softmax, lalu mengujinya pada studi buta 27 pasangan.
- **3. Hasil Terverifikasi:** Rerata skor naik dari 2,67 (SD 1,28) menjadi 3,59 (SD 1,19) pada skala 1 sampai 5 (Mann-Whitney z = -2,56, p ≈ 0,01). Tidak ada kenaikan pada mood Stimulated dan Distressed.
- **4. Kekuatan:** Menggabungkan konteks afektif ringan dengan evaluasi studi pengguna buta secara langsung.
- **5. Kelemahan & Keterbatasan:** Kohort sangat kecil (6 partisipan unik berisiko pseudo-replication), memakai uji tidak berpasangan, dan berbasis skor statis per lagu.
- **6. Relevansi TA:** Memperkuat urgensi uji pengguna buta yang lebih kuat di TA (N >= 30, Wilcoxon berpasangan) pada Bab I dan Tabel 2.1.

#### [P-30] Personalized Dynamic Music Emotion Recognition with Dual-Scale Attention-Based Meta-Learning (zhang2025personalized \| AAAI-25)
- **Penulis & Tahun:** Zhang, D., You, W., Liu, Z., Sun, L., & Chen, P. (2025) | **Status:** `Aktif (Bab 2)` | **Tabel 2.1:** `Ya` | **PDF/Highlight:** `pass` | **Tier:** `Tier 2 - Personalized Dynamic MER`
- **Dataset / Fitur / Metode / Metrik:** DEAM (1.000 latih ber-ID, 58 lagu penuh uji) dan PMEmo | Encoder global ImageBind beku + adapter lokal ringan | DSAML: Dual-Scale Attention Transformer + diagonal attention map loss + meta-pembelajaran MAML per ID anotator | PCC, CCC, dan RMSE untuk prediksi kurva Valence-Arousal dinamis
- **1. Masalah & Tujuan:** Persepsi emosi dinamis berbeda antar-individu sehingga model konsensus rata-rata kehilangan informasi personalisasi.
- **2. Metodologi:** Memisahkan tugas meta-pembelajaran per ID anotator pada data dinamis DEAM dan PMEmo, dilengkapi uji subjektif 22 partisipan.
- **3. Hasil Terverifikasi:** DEAM tradisional meraih Arousal PCC=0,675 (CCC=0,390; RMSE=0,202) dan Valence PCC=0,221 (CCC=0,104; RMSE=0,260). Pada PDMER 1-shot: Arousal CCC=0,377 dan Valence CCC=0,092.
- **4. Kekuatan:** Publikasi AAAI-25 yang secara tegas mengonfirmasi besarnya subjektivitas individu dan kesulitan dimensi Valence pada DEAM.
- **5. Kelemahan & Keterbatasan:** 744 klip 45 s DEAM tidak memiliki ID anotator; tidak menyusun urutan daftar putar mood-arc.
- **6. Relevansi TA:** Memperkuat argumen subjektivitas individu Bab II Subbab 2.1.5 dan posisi penelitian pada Tabel 2.1.

#### [P-31] Predicting Music Valence and Arousal via Textual and Multimodal In-Context Learning in Large Language Models (dai2026predicting \| arXiv:2610.31202v1)
- **Penulis & Tahun:** Dai, C.-E., Tan, C.-P., & Yang, Y.-H. (2026) | **Status:** `Aktif (Bab 2)` | **Tabel 2.1:** `Ya` | **PDF/Highlight:** `pass` | **Tier:** `Tier 2 - LLM ICL V-A`
- **Dataset / Fitur / Metode / Metrik:** DEAM, CH818 (auxiliary), dan MER60 (held-out test 60 lagu) | Model dasar audio BEATs (91M) serta konteks demonstrasi tekstual GPT-5 dan multimodal Qwen3-Omni 30B | Two-stage: regresi dasar audio lalu kalibrasi residual via in-context learning (ICL/MICL) tanpa fine-tuning | Koefisien determinasi (R² Valence dan R² Arousal, rerata 5 run)
- **1. Masalah & Tujuan:** Model regresi V-A yang dilatih pada DEAM mengalami penurunan tajam ketika digeneralisasi ke korpus lain.
- **2. Metodologi:** Mengevaluasi transfer DEAM ke MER60 dan menguji perbaikan melalui demonstrasi tekstual (0 sampai 80 shot) dan multimodal (MICL).
- **3. Hasil Terverifikasi:** Model dasar DEAM meraih R² V=0,542 dan A=0,529 di dalam korpus, tetapi jatuh ke R² V=-0,127 (A=0,660) di MER60. Setelah ICL/MICL: R² V naik ke 0,354 sampai 0,427 dan A ke 0,870 sampai 0,874.
- **4. Kekuatan:** Menunjukkan kerentanan generalisasi Valence lintas korpus dan potensi kalibrasi residual tanpa pelatihan ulang.
- **5. Kelemahan & Keterbatasan:** Evaluasi offline skala kecil (MER60), prediksi masih berupa skor statis klip 30 s, dan bergantung API tertutup GPT-5.
- **6. Relevansi TA:** Bukti mutakhir 2026 atas tantangan generalisasi Valence di Bab II Subbab 2.1.2 dan Tabel 2.1.

#### [P-32] Content-driven Music Recommendation: Evolution, State of the Art, and Challenges (deldjoo2024content \| Computer Science Review 2024, 51:100618)
- **Penulis & Tahun:** Deldjoo, Y., Schedl, M., & Knees, P. (2024) | **Status:** `Aktif (Bab 1-2)` | **Tabel 2.1:** `Ya` | **PDF/Highlight:** `pass` | **Tier:** `Tier 2 - Survei Content-Driven`
- **Dataset / Fitur / Metode / Metrik:** Survei sistematis 55 artikel content-driven music recommender systems | Taksonomi onion model lima lapis (sinyal, metadata tersemat, pakar, pengguna, fitur turunan) | Tinjauan evolusi metode, dataset, dan pemetaan enam tantangan utama industri MRS | Sintesis kualitatif dan komparasi efisiensi (waktu latih, waktu prediksi, memori)
- **1. Masalah & Tujuan:** Memetakan perkembangan dan tantangan terbuka sistem rekomendasi musik berbasis konten dari sinyal mentah hingga konteks.
- **2. Metodologi:** Mengklasifikasikan 55 studi dengan onion model lima lapis dan mengidentifikasi enam tantangan: diversitas, transparansi, kesadaran konteks, rekomendasi sekuensial, efisiensi, dan cold start.
- **3. Hasil Terverifikasi:** Menegaskan bahwa item-based KNN mampu mengungguli BPR untuk preferensi jangka pendek pada tugas APG, dan merekomendasikan tiga metrik efisiensi.
- **4. Kekuatan:** Publikasi jurnal survei Q1 berwibawa yang menguatkan pilihan arsitektur KNN ringan dan terjelaskan.
- **5. Kelemahan & Keterbatasan:** Cakupan studi primer mayoritas pra-2022 sehingga perlu didampingi survei 2025.
- **6. Relevansi TA:** Penutup celah survei rekomendasi sekuensial dan justifikasi efisiensi KNN di Bab I dan Tabel 2.1 Bab II.

#### [P-33] "Beyond the past": Leveraging Audio and Human Memory for Sequential Music Recommendation (tran2025beyond \| ACM RecSys '25)
- **Penulis & Tahun:** Tran, V.-A., Sguerra, B., Meseguer-Brocal, G., Briand, L., & Moussallam, M. (2025) | **Status:** `Aktif (Bab 2)` | **Tabel 2.1:** `Ya` | **PDF/Highlight:** `pass` | **Tier:** `Tier 2 - Sequential Audio Rec`
- **Dataset / Fitur / Metode / Metrik:** Data tertutup Deezer (~900 juta event, >4 juta pengguna, 50.000 trek katalog 2023) | Embedding audio dan riwayat pemutaran organik pengguna | Model REACTA: memprediksi aktivasi memori kognitif ACT-R untuk lagu baru melalui kemiripan audio | NDCG, NDCG_Exp (trek belum didengar), RepRatio-GT, dan RepBias
- **1. Masalah & Tujuan:** Model rekomendasi sekuensial cenderung bias pada pengulangan lagu lama dan kesulitan mengeksplorasi trek baru yang selaras.
- **2. Metodologi:** Mengestimasi tingkat aktivasi memori kognitif untuk trek yang belum pernah didengar berbasis kemiripan konten audio.
- **3. Hasil Terverifikasi:** RepRatio-GT = 83,79%; varian REACTA-P meraih NDCG 9,35% +/- 0,14, NDCG_Exp 3,30% +/- 0,08, dan menekan RepBias hingga 0,09% +/- 0,08.
- **4. Kekuatan:** Publikasi terbaru ACM RecSys '25 yang memadukan sains kognitif manusia dengan konten audio skala besar.
- **5. Kelemahan & Keterbatasan:** Sesi dimodelkan sebagai himpunan tak berurutan tanpa representasi emosi V-A ataupun evaluasi kehalusan transisi.
- **6. Relevansi TA:** Pembanding rekomendasi sekuensial berbasis audio terkini pada Bab II Subbab 2.1.6 dan Tabel 2.1.

#### [P-34] Text2Playlist: Generating Personalized Playlists from Text on Deezer (delcluze2025text2playlist \| arXiv:2501.05894v1)
- **Penulis & Tahun:** Delcluze, M., Khoury, A., Vast, C., dkk. (7 penulis) (2025) | **Status:** `Aktif (Bab 1-2)` | **Tabel 2.1:** `Ya` | **PDF/Highlight:** `pass` | **Tier:** `Tier 2 - Industri Playlist`
- **Dataset / Fitur / Metode / Metrik:** Produksi Deezer (5% pengguna premium Jul 2024, diperluas ke 20% Okt 2024) | Kueri teks pengguna (ekstraksi tag via LLM Gemini 1.5 Flash) dan embedding kolaboratif Faiss | Arsitektur tiga tahap: ekstraksi tag LLM, retrieval CF via Faiss, dan penyempurnaan urutan LLM | Proporsi daftar putar yang kembali didengarkan pada hari-hari berikutnya
- **1. Masalah & Tujuan:** Sekitar 20% kueri pencarian pengguna Deezer bersifat luas (termasuk suasana hati) dan tidak terlayani pencarian judul/artis sempit.
- **2. Metodologi:** Menerjemahkan permintaan teks menjadi daftar putar terpersonalisasi lalu membandingkan retensi penggunaannya terhadap daftar putar manual.
- **3. Hasil Terverifikasi:** Sebanyak 45% daftar putar hasil pembangkitan kembali didengarkan pada hari berikutnya dibandingkan 27% daftar putar manual; mood Chill dan Party mendominasi hampir separuh permintaan mood.
- **4. Kekuatan:** Bukti terbaru (2025) dampak retensi nyata fitur pembangkitan daftar putar otomatis berbasis mood di industri.
- **5. Kelemahan & Keterbatasan:** Tanpa uji signifikansi akademik terkendali, bergantung LLM API tertutup, dan belum mengendalikan transisi batas outro-intro kontinu.
- **6. Relevansi TA:** Penguat urgensi industri mutakhir di Bab I dan Tabel 2.1 Bab II.

#### [P-35] Sample Size Requirements for the Central Limit Theorem for Skewed Distributions: A simulation study (aziz2025sample \| JOSMA 2025, 7(2):16-31)
- **Penulis & Tahun:** Aziz, S., Nayem, H. M., & Kibria, B. M. G. (2025) | **Status:** `Aktif (Bab 3)` | **Tabel 2.1:** `Tidak` | **PDF/Highlight:** `pass` | **Tier:** `Tier 2 - Statistik Non-Parametrik`
- **Dataset / Fitur / Metode / Metrik:** Simulasi Monte Carlo (Gamma, Poisson, Binomial, Beta) dan Kaggle Healthcare Insurance (N = 1.338, skewness = 1,51) | Variasi ukuran sampel n = 5 sampai 200 (langkah 5) dan tingkat kemencengan distribusi | Simulasi Monte Carlo R (3.000 replikasi) dengan kriteria ganda Shapiro-Wilk dan Kolmogorov-Smirnov (alpha = 0,05); bootstrap 1.000 kali | Ukuran sampel minimum lolos kedua uji normalitas secara serentak
- **1. Masalah & Tujuan:** Aturan praktis klasik n >= 30 sering diterapkan tanpa memeriksa kemencengan distribusi data nyata karena CLT hanya menjamin konvergensi asimtotik.
- **2. Metodologi:** Menguji kecukupan n untuk aproksimasi normal rata-rata sampel pada empat keluarga distribusi menceng dan memvalidasinya pada data biaya medis nyata.
- **3. Hasil Terverifikasi:** Kemencengan ringan (\|skewness\| < 0,5) kerap cukup di n = 10 sampai 20; Poisson lambda = 0,5 (skewness = 1,4142) butuh n = 85; Beta \|skewness\| sekitar 3,13 butuh n = 105 sampai 110 (maks. 150); data biaya medis nyata (skewness = 1,51) lolos mulai n = 60.
- **4. Kekuatan:** Bukti simulasi mutakhir 2025 yang dilengkapi validasi data nyata untuk mengkritisi aturan seragam n >= 30.
- **5. Kelemahan & Keterbatasan:** Pengantar Bagian 2 menyebut Exponential tetapi tidak dianalisis; aturan berhenti di n pertama lolos memicu anomali non-monoton pada Tabel 3.2 (lambda = 0,8 -> 50 vs lambda = 1,0 -> 85); salah sitasi jurnal Kwak & Kim (2017) sebagai Journal of Rheumatic Diseases.
- **6. Relevansi TA:** Mendampingi kwak2017central di Bab III Subbab 3.6.3 untuk membenarkan pemeriksaan kemencengan dan penggunaan uji Wilcoxon Signed-Rank Test.

#### [P-36] A Survey on Multimodal Music Emotion Recognition (liyanarachchi2025survey \| arXiv:2504.18799v1)
- **Penulis & Tahun:** Liyanarachchi, R., Joshi, A., & Meijering, E. (2025) | **Status:** `Aktif (Bab 2)` | **Tabel 2.1:** `Tidak` | **PDF/Highlight:** `pass` | **Tier:** `Tier 2 - Survei Multimodal MER`
- **Dataset / Fitur / Metode / Metrik:** Survei literatur Multimodal Music Emotion Recognition (26 halaman) | Audio, lirik, visual, dan sinyal fisiologis | Taksonomi fitur, dataset, teknik fusi, dan tantangan terbuka MER multimodal | Pemetaan literatur dan perbandingan benchmark
- **1. Masalah & Tujuan:** Merangkum perkembangan terbaru MER multimodal di tengah ledakan model fondasi audio dan bahasa.
- **2. Metodologi:** Mengkategorikan dataset, arsitektur representasi, dan metode fusi lintas modalitas pada riset MER modern.
- **3. Hasil Terverifikasi:** Menyediakan peta komprehensif posisi fitur akustik konvensional terhadap model representasi dalam (SSL/LLM) dan tantangan subjektivitas anotasi.
- **4. Kekuatan:** Survei mutakhir 2025 yang melengkapi survei Deldjoo et al. (2024) yang dominan pra-2022.
- **5. Kelemahan & Keterbatasan:** Kajian sekunder; tidak menyajikan eksperimen pengurutan playlist baru.
- **6. Relevansi TA:** Penguat tinjauan representasi fitur audio mutakhir di Bab II Subbab 2.1.3.

#### [P-37] Cross-Cultural Mood Perception in Pop Songs and Its Alignment with Mood Detection Algorithms (lee2021crosscultural \| ISMIR 2021)
- **Penulis & Tahun:** Lee, H., Höger, F., Schönwiesner, M., Park, M., & Jacoby, N. (2021) | **Status:** `Aktif (Bab 1)` | **Tabel 2.1:** `Tidak` | **PDF/Highlight:** `pass` | **Tier:** `Tier 2 - Persepsi Lintas Budaya`
- **Dataset / Fitur / Metode / Metrik:** Lagu pop yang dinilai lintas budaya di tiga negara | Atribut afektif dan musikal (energy, danceable, sad, electronic) | Perbandingan korelasi estimasi algoritma deteksi mood otomatis vs persepsi manusia lintas negara | Korelasi Pearson (r) dan kesepakatan antarpenilai (p < 0,001)
- **1. Masalah & Tujuan:** Menguji apakah algoritma pendeteksi mood komersial selaras dengan persepsi pendengar manusia dari latar budaya berbeda.
- **2. Metodologi:** Mengumpulkan rating empat atribut afektif pada lagu pop dari responden tiga negara lalu mengorelasikannya dengan keluaran algoritma.
- **3. Hasil Terverifikasi:** Korelasi antara estimasi otomatis MIR dan penilaian manusia hanya berkisar r = 0,49 sampai 0,63 (p < 0,001), jauh di bawah kesepakatan antarpenilai manusia.
- **4. Kekuatan:** Sumber primer tepat untuk korelasi lintas budaya mood pop (memperbaiki salah atribusi lama ke Daikoku 2022).
- **5. Kelemahan & Keterbatasan:** Terbatas pada lagu pop dan empat atribut; tidak mengevaluasi transisi antarlagu.
- **6. Relevansi TA:** Bukti pendukung gap validasi manusia di Bab I Subbab 1.1.

#### [P-38] The Skipping Behavior of Users of Music Streaming Services and Its Relation to Musical Structure (montecchio2020skipping \| PLOS ONE 2020)
- **Penulis & Tahun:** Montecchio, N., Roy, P., & Pachet, F. (2020) | **Status:** `Aktif (Bab 1)` | **Tabel 2.1:** `Tidak` | **PDF/Highlight:** `pass` | **Tier:** `Tier 2 - Perilaku Skip`
- **Dataset / Fitur / Metode / Metrik:** Data sesi dengar layanan streaming musik | Segmentasi struktur musik temporal dan waktu skip pengguna | Analisis statistik hubungan titik batas struktur musik terhadap keputusan melewati trek | Probabilitas dan distribusi waktu skip relatif terhadap batas segmen musik
- **1. Masalah & Tujuan:** Menjelaskan kapan dan mengapa pendengar melewati lagu pada layanan streaming digital.
- **2. Metodologi:** Mengaitkan kejadian skip pada log streaming dengan perubahan struktural di sepanjang durasi lagu.
- **3. Hasil Terverifikasi:** Keputusan skip berkaitan erat dengan struktur temporal dan dinamika segmen di dalam musik (tanpa mengklaim angka 37% dari catatan lama).
- **4. Kekuatan:** Terbitan PLOS ONE dengan analisis empiris berskala besar dari konteks streaming nyata.
- **5. Kelemahan & Keterbatasan:** Fokus pada struktur intra-lagu, bukan evaluasi transisi batas antara dua lagu berbeda.
- **6. Relevansi TA:** Penguat argumen di Bab I bahwa dinamika temporal memengaruhi keputusan mendengar pengguna.

#### [P-39] Principal Component Analysis: A Review and Recent Developments (jolliffe2016principal \| Phil. Trans. R. Soc. A 2016)
- **Penulis & Tahun:** Jolliffe, I. T. & Cadima, J. (2016) | **Status:** `Aktif (Bab 3)` | **Tabel 2.1:** `Tidak` | **PDF/Highlight:** `pass` | **Tier:** `Tier 2 - Metodologi PCA`
- **Dataset / Fitur / Metode / Metrik:** Tinjauan teoretis dan metodologis (16 halaman) | Matriks kovarians/korelasi data multivariat | Analisis Komponen Utama (PCA) dan perkembangannya (robust, sparse, fungsional) | Proporsi variansi yang dijelaskan (explained variance)
- **1. Masalah & Tujuan:** Meninjau prinsip matematis dan praktik terbaik penerapan PCA dalam reduksi dimensi.
- **2. Metodologi:** Menyajikan dasar matematis dekomposisi nilai eigen/SVD serta pemilihan jumlah komponen utama dan standardisasi fitur.
- **3. Hasil Terverifikasi:** Rujukan standar reduksi dimensi linier yang efisien dan dapat diinterpretasikan pada data fitur numerik.
- **4. Kekuatan:** Tinjauan otoritatif oleh pencetus buku klasik PCA dengan kejelasan asumsi standardisasi.
- **5. Kelemahan & Keterbatasan:** Terbatas pada proyeksi linier global.
- **6. Relevansi TA:** Landasan reduksi 12 dimensi fitur akustik sebelum perhitungan Sim_audio pada Tahap 2 (Bab III Subbab 3.2 & 3.3.2).

#### [P-40] Recommendation ITU-R BS.1116-3: Methods for the Subjective Assessment of Small Impairments in Audio Systems (itur2015bs1116 \| ITU-R 2015)
- **Penulis & Tahun:** International Telecommunication Union (ITU-R) (2015) | **Status:** `Aktif (Bab 3)` | **Tabel 2.1:** `Tidak` | **PDF/Highlight:** `pass` | **Tier:** `Tier 2 - Standar Uji Dengar`
- **Dataset / Fitur / Metode / Metrik:** Standar internasional uji dengar terkontrol | Stimulus audio berpasangan dan pengkondisian lingkungan dengar | Protokol uji buta ganda (double-blind) dan penyetaraan kekerasan suara (loudness) | Skor persepsi perbedaan audio subjektif terkontrol
- **1. Masalah & Tujuan:** Menetapkan tata cara penilaian subjektif audio yang bebas bias ekspektasi dan konsisten antar-laboratorium.
- **2. Metodologi:** Mengatur pengacakan urutan presentasi, ruang tenang, level acuan 78 +/- 0,25 dBA loudspeaker (§8.4), serta prinsip penyetaraan loudness headphone.
- **3. Hasil Terverifikasi:** Standar rujukan baku dunia untuk perancangan uji dengar laboratorium yang dapat dipertanggungjawabkan secara metodologis.
- **4. Kekuatan:** Mengurangi bias urutan, bias konfirmasi, dan perbedaan kekerasan antar-klip audio.
- **5. Kelemahan & Keterbatasan:** Dirancang awal untuk gangguan teknis kecil audio; diadaptasi ke uji A/B transisi emosi musik.
- **6. Relevansi TA:** Acuan protokol Blind A/B Listening Test 6 pasang klip 30 detik (N >= 30) di Bab III Subbab 3.6.1 dan 3.6.3.

#### [P-41] Undang-Undang Republik Indonesia Nomor 27 Tahun 2022 tentang Pelindungan Data Pribadi (uu272022pdp \| LN RI 2022 No. 196)
- **Penulis & Tahun:** Republik Indonesia (2022) | **Status:** `Aktif (Bab 1, 3)` | **Tabel 2.1:** `Tidak` | **PDF/Highlight:** `pass` | **Tier:** `Tier 2 - Regulasi Etika PDP`
- **Dataset / Fitur / Metode / Metrik:** Naskah resmi UU RI No. 27/2022 (50 halaman, disahkan 17 Okt 2022) | Ketentuan pasal pemrosesan, persetujuan, dan keamanan data pribadi | Kerangka hukum pelindungan data pribadi (Pasal 1, 4, 5, 8, 9, 15, 16, 20-22, 34-36, 39, 44) | Kepatuhan informed consent, pembatasan tujuan, dan anonimisasi
- **1. Masalah & Tujuan:** Menjamin hak subjek data dan kewajiban pengendali data dalam pengumpulan informasi pribadi.
- **2. Metodologi:** Mengatur dasar hukum pemrosesan (termasuk persetujuan eksplisit), kerahasiaan, keamanan, dan pengecualian tujuan penelitian ilmiah.
- **3. Hasil Terverifikasi:** PDF lokal telah diganti dengan naskah resmi 50 halaman (sebelumnya keliru file Bakamla) dan sudah di-highlight ulang 24 anotasi (status pass per 30 Des 2026).
- **4. Kekuatan:** Payung hukum nasional resmi untuk pelaksanaan etika penelitian yang melibatkan responden manusia.
- **5. Kelemahan & Keterbatasan:** Dokumen regulasi hukum, bukan artikel eksperimen komputasional.
- **6. Relevansi TA:** Dasar prosedur informed consent dan anonimisasi kode responden R01-R30 pada Bab I Subbab 1.4 dan Bab III Subbab 3.6.6.

#### [P-21] [DIHAPUS / ARSIP] SynthesizRR: Generating Diverse Datasets with Retrieval Augmentation (divekar2023synthesizrr \| NeurIPS 2023)
- **Penulis & Tahun:** Divekar, A. & Durrett, G. (2023) | **Status:** `Arsip (dihapus .bib)` | **Tabel 2.1:** `Tidak` | **PDF/Highlight:** `archived_skip` | **Tier:** `Tier 3 - Arsip Audit (di luar domain)`
- **Dataset / Fitur / Metode / Metrik:** Korpus teks dan benchmark RAG / dense retrieval | Dense retrieval embeddings dan density-aware sampling | Retrieval-Augmented Generation (RAG) untuk sintesis dataset teks | Diversity gain dan reduksi redundansi data teks
- **1. Masalah & Tujuan:** Disimpan hanya sebagai jejak audit mengapa entri ini dikeluarkan dari daftar pustaka aktif.
- **2. Metodologi:** Tidak masuk naskah proposal maupun references.bib aktif.
- **3. Hasil Terverifikasi:** Dihapus dari references.bib pada audit 30 Des 2026 karena berada di luar domain MER dan penyusunan daftar putar musik; dilewati dari proses highlight PDF.
- **4. Kekuatan:** Jejak transparansi audit literatur.
- **5. Kelemahan & Keterbatasan:** Di luar lingkup audio, emosi musik, dan rekomendasi playlist.
- **6. Relevansi TA:** Tidak digunakan lagi pada proposal TA; pertahankan hanya untuk riwayat penelusuran P-xx.

#### [P-42] Conducting a Spearman Correlation in R: A Step-by-Step Guide (elmawazini2026spearman \| TQMP 2026, 22(3):119-127)
- **Penulis & Tahun:** Elmawazini, N., Marty, C., Hu, R., & Gilbert, M. (2026) | **Status:** `Aktif (Bab 3)` | **Tabel 2.1:** `Tidak` | **PDF/Highlight:** `pass` | **Tier:** `Tier 2 - Uji Korelasi Non-Parametrik`
- **Dataset / Fitur / Metode / Metrik:** Dataset sintetik simulasi (n = 80, set.seed(123)) | Variabel ordinal stres (Likert 1 sampai 5) dan variabel kontinu durasi tidur (80 nilai unik) | Protokol 6 langkah korelasi peringkat Spearman di R (cor.test) dan bootstrap persentil 95% CI (R = 2.000) | Spearman rho, p-value, Shapiro-Wilk W, skewness/kurtosis, dan 95% bootstrap CI
- **1. Masalah & Tujuan:** Uji korelasi Pearson tidak valid saat asumsi normalitas dilanggar atau salah satu variabel berskala ordinal seperti kuesioner Likert.
- **2. Metodologi:** Memaparkan alur berurutan mulai dari impor data, cek tipe variabel, uji asumsi visual/Shapiro-Wilk, cek monotonisitas LOWESS, cek ties, hingga Spearman + bootstrap CI.
- **3. Hasil Terverifikasi:** Variabel stres menyimpang dari normal (W = 0,91; p < 0,001) sedangkan durasi tidur tidak (W = 0,99; p = 0,60). Korelasi tercatat rho = -0,73 (p < 0,001), dengan keluaran konsol boot.ci 95% CI [-0,8356, -0,5982].
- **4. Kekuatan:** Panduan prosedural ringkas dan transparan untuk pelaporan uji korelasi peringkat non-parametrik beserta interval kepercayaan bootstrap.
- **5. Kelemahan & Keterbatasan:** Hanya satu dataset simulasi n = 80 tanpa kasus ties ekstrem; ditemukan placeholder PutKeywordsHere (hal. 1), inkonsistensi CI -0,84 (Methods) vs -0,83 (Results), dan kode lampiran hal. 9 terpotong (y<-d).
- **6. Relevansi TA:** Acuan prosedural Bab III Subbab 3.6.3 untuk korelasi monotonik rating Likert dengan metrik Smoothness/Evenness (direplikasi di Python scipy.stats).

#### [P-43] Assumption-Free Bounds for Cronbach's Alpha Under Arbitrary Missingness (ji2026assumption \| arXiv:2612.26744v1)
- **Penulis & Tahun:** Ji, F., Chen, Y., Lai, M. H. C., & Zhou, B. (2026) | **Status:** `Aktif (Bab 2-3)` | **Tabel 2.1:** `Tidak` | **PDF/Highlight:** `pass` | **Tier:** `Tier 2 - Reliabilitas Instrumen`
- **Dataset / Fitur / Metode / Metrik:** Simulasi faktorial penuh (9.600 dataset; 960 kondisi x 10 replikasi) dan BFI neurotisisme (N = 2.800, K = 5) | Skor butir kuesioner diskret dengan nilai hilang pada batas skor sah [l_j, u_j] | Batas identifikasi parsial Manski untuk Cronbach's alpha melalui struktur kuadratik dan QP-bisection multistart | Batas bawah/atas identified set alpha dan proporsi kondisi dengan batas bawah >= 0,80
- **1. Masalah & Tujuan:** Metode penanganan data hilang konvensional hanya memberi satu titik estimasi alpha berbasis asumsi MCAR/MAR/MNAR yang tidak dapat diuji langsung dari data.
- **2. Metodologi:** Membatasi nilai hilang pada rentang skor sah tanpa asumsi mekanisme hilang, lalu menguji kelayakan nilai alpha memakai QP-bisection konservatif dengan relaksasi kontinu.
- **3. Hasil Terverifikasi:** Sebanyak 518/960 kondisi simulasi (54,0%) meraih batas bawah >= 0,80; dari 7.271 kasus lengkap >= 0,80, sebanyak 2.020 (27,8%) turun di bawah 0,80. Pada BFI (0,85% hilang), estimasi konvensional 0,812 sampai 0,816 dibanding batas [0,795, 0,818].
- **4. Kekuatan:** Menawarkan pendekatan diagnostik bebas asumsi mekanisme hilang lengkap dengan aplikasi web alpha.feng-ji.org.
- **5. Kelemahan & Keterbatasan:** Masih berstatus preprint arXiv belum peer-reviewed, tidak dipraregistrasi, kode belum dirilis pada v1, hanya 10 replikasi/kondisi, dan optimisasi nonkonveks tidak menjamin optimum global.
- **6. Relevansi TA:** Penguat standar pelaporan reliabilitas dan kelengkapan respons kuesioner uji dengar pada Bab II dan Bab III Subbab 3.6.3.

#### [P-44] Effect sizes for nonparametric tests (peres2026effect \| Biochemia Medica 2026, 36(1):010101)
- **Penulis & Tahun:** Peres, F. F. (2026) | **Status:** `Aktif (Bab 1, 3)` | **Tabel 2.1:** `Tidak` | **PDF/Highlight:** `pass` | **Tier:** `Tier 2 - Ukuran Efek Non-Parametrik`
- **Dataset / Fitur / Metode / Metrik:** Ilustrasi numerik glukosa puasa (tanpa pengumpulan data empiris baru) | Skor uji peringkat berpasangan dan independen serta analisis daya G*Power | Sintesis rumus, contoh hitung, ambang heuristik, dan fungsi R untuk 4 uji non-parametrik (Mann-Whitney, Wilcoxon, Kruskal-Wallis, Friedman) | r = z/sqrt(N), matched-pairs rank-biserial rc, PSdep, VDA, Cliff's delta, eta^2_H, epsilon^2_R, dan Kendall's W
- **1. Masalah & Tujuan:** Pelaporan p-value tunggal sangat sensitif terhadap ukuran sampel sehingga tidak mencerminkan besaran efek praktis dari suatu perlakuan.
- **2. Metodologi:** Mendemonstrasikan contoh angka berpasangan/independen dan merangkum pilihan metrik ukuran efek beserta opsi penanganan ties pada PSdep.
- **3. Hasil Terverifikasi:** Contoh efek sama (Cohen's d = 0,50) berubah dari p = 0,278 (n = 10/grup) menjadi p = 0,014 (n = 50/grup). Ilustrasi Wilcoxon T = 21,0 (N = 10) menghasilkan z = -0,66, r = -0,209, rc = 0,236, dan PSdep = 60%.
- **4. Kekuatan:** Panduan praktis terbuka (CC BY 4.0) yang langsung dapat diterapkan untuk pelaporan ukuran efek uji non-parametrik beserta fungsi R.
- **5. Kelemahan & Keterbatasan:** Tidak menyajikan simulasi atau estimasi CI bootstrap; terdapat tiga salah ketik editorial (Tabel 2 Friedman tertulis 0,5, Tabel 3 judul mg/dL vs mmol/L, dan catatan kaki nilai terkecil 2 bukan 0,1).
- **6. Relevansi TA:** Acuan utama pelaporan ukuran efek pendamping Wilcoxon Signed-Rank Test pada Bab III Subbab 3.6.3.

#### [P-45] Likert Scales: A Practical Guide to Design, Construction and Use (ferrando2025likert \| Psicothema 2025, 37(4):1-15)
- **Penulis & Tahun:** Ferrando, P. J., Morales-Vives, F., Casas, J. M., & Muñiz, J. (2025) | **Status:** `Aktif (Bab 3)` | **Tabel 2.1:** `Tidak` | **PDF/Highlight:** `pass` | **Tier:** `Tier 2 - Psikometri & Skala Kuesioner`
- **Dataset / Fitur / Metode / Metrik:** Tinjauan literatur dan pedoman pakar (tanpa dataset empiris baru) | Konstruk psikologis (bandwidth dan polaritas unipolar/bipolar) serta respons skala ordinal | 15 rekomendasi praktis (10 pengembangan baru, 5 pemakaian ulang) berbasis Underlying-Variables-Approach (UVA) dan analisis faktor | Jumlah kategori optimal, rentang loading faktor/slope IRT, konsistensi internal, dan validitas kriteria
- **1. Masalah & Tujuan:** Lebih dari satu juta studi memakai skala Likert sejak 1932 namun masih sering keliru membedakan butir tunggal dari skor komposit maupun merancang label respons.
- **2. Metodologi:** Menyusun panduan sistematis penulisan pernyataan (< 20 kata), pemilihan kategori dan jangkar simetris, pengujian struktur faktor, penskoran, serta pilot test.
- **3. Hasil Terverifikasi:** Konsensus 5 sampai 7 kategori optimal (diminishing returns di atas 7), label verbal penuh disarankan hingga 5 sampai 6 titik, mood diklasifikasikan bipolar, dan loading butir ideal 0,3 sampai 0,7.
- **4. Kekuatan:** Panduan psikometri komprehensif mutakhir yang mudah diturunkan ke daftar periksa desain kuesioner.
- **5. Kelemahan & Keterbatasan:** Abstrak mengklaim systematic literature review tetapi tanpa diagram PRISMA, kueri basis data, maupun jumlah studi tersaring; melompati huruf (c) di hal. 5.
- **6. Relevansi TA:** Landasan desain kuesioner Likert uji dengar buta pada Bab III Subbab 3.6 (label verbal penuh dan pemisahan butir tunggal vs skor komposit).

#### [P-46] When Tukey meets Chauvenet: a new boxplot criterion for outlier detection (lin2025tukey \| JCGS 2025 / arXiv:2506.06491v1)
- **Penulis & Tahun:** Lin, H., Zhang, R., & Tong, T. (2025) | **Status:** `Aktif (Bab 3)` | **Tabel 2.1:** `Tidak` | **PDF/Highlight:** `pass` | **Tier:** `Tier 2 - Prapemrosesan & Deteksi Pencilan`
- **Dataset / Fitur / Metode / Metrik:** Simulasi distribusi normal, chi-square, dan t (n = 50 sampai 50.000) serta data gaji PNS Hong Kong (n = 18) | Kuartil sampel (Q1, Q3, IQR) dan fungsi distribusi kumulatif invers | Chauvenet-type boxplot dengan koefisien pagar adaptif k_n^Chau = (Phi^-1(1 - 0,25/n) - 0,5) / 1,35 dan varian non-normal asimetris | Jumlah pencilan terdeteksi, false positive, dan breakdown point (25%)
- **1. Masalah & Tujuan:** Aturan Tukey konstan (k = 1,5 atau 3) memicu banyak false positive pada sampel besar, sedangkan kriteria Chauvenet klasik rentan terhadap masking akibat rata-rata dan SD.
- **2. Metodologi:** Menurunkan koefisien pagar berbasis ukuran sampel n yang tahan pencilan (paket R ChauBoxplot) serta perluasan non-normal memakai metode momen.
- **3. Hasil Terverifikasi:** Menyamai Tukey k = 1,5 tepat di n = 72; pada chi^2_8 (n = 50.000) false positive turun dari 1.102 (Tukey) menjadi 106 (Chauvenet-type) dan 2 (non-normal). Pada gaji HK (n = 18) menangkap 3 pembekuan gaji 0%.
- **4. Kekuatan:** Rumus sederhana dengan breakdown point 25% yang fleksibel untuk sampel kecil maupun besar.
- **5. Kelemahan & Keterbatasan:** Berkas lokal berupa preprint arXiv v1 (bukan JCGS final); simulasi hanya memakai satu seed acak (set.seed(1863)) tanpa SD/CI FPR; varian non-normal mengasumsikan keluarga distribusi diketahui.
- **6. Relevansi TA:** Pemeriksaan sensitivitas pencilan adaptif sampel kecil (n < 72) sebelum uji non-parametrik pada Bab III Subbab 3.6.

#### [P-47] Enhancing K-nearest neighbor algorithm: a comprehensive review and performance analysis of modifications (halder2024enhancing \| J. Big Data 2024, 11:113)
- **Penulis & Tahun:** Halder, R. K., Uddin, M. N., Uddin, M. A., Aryal, S., & Khraisat, A. (2024) | **Status:** `Aktif (Bab 3)` | **Tabel 2.1:** `Tidak` | **PDF/Highlight:** `pass` | **Tier:** `Tier 2 - Survei Algoritma KNN`
- **Dataset / Fitur / Metode / Metrik:** 43 studi terpilih (1967 sampai 2022) dari 1.056 kandidat; tanpa eksperimen benchmark ulang mandiri | Taksonomi I/O-based, main-memory-based, serta paralel/terdistribusi | Klasifikasi 31 metode kNN Search dan 12 metode kNN Join beserta definisi formal dan analisis kompleksitas | Kompleksitas komputasi asimtotik (misal brute-force O(nd)) dan rangkuman metrik sekunder
- **1. Masalah & Tujuan:** Modifikasi KNN berkembang sangat beragam sehingga diperlukan taksonomi terstruktur untuk memilih pendekatan pencarian tetangga terdekat.
- **2. Metodologi:** Menyaring literatur ke dalam kategori pencarian dan join KNN, dilengkapi definisi formal serta repositori kode GitHub (rajib1346/kNN).
- **3. Hasil Terverifikasi:** Menegaskan kompleksitas brute-force Euclidean O(nd) per kueri (memadai untuk korpus kecil seperti DEAM 1.802 klip) serta kepekaan KNN terhadap pilihan k, metrik jarak, derau, dan pencilan.
- **4. Kekuatan:** Peta taksonomi konseptual luas yang memisahkan definisi kNN Search dan kNN Join.
- **5. Kelemahan & Keterbatasan:** Audit kritis berat: PRISMA dan daftar pustaka memuat Wikipedia [1], Medium [73], dan CiteSeerX n.d. [100]; kontradiksi klaim exact kNN vs aproksimasi k-d tree/VA+-file; tanpa benchmark ulang seragam ('no datasets analysed' hal. 49).
- **6. Relevansi TA:** Hanya dikutip selektif pada Bab II/III.4 untuk taksonomi konseptual dan kompleksitas O(nd), dengan tetap merujuk sumber primer scikit-learn.

#### [P-48] Audio Features for Music Emotion Recognition: A Survey (panda2023audio \| IEEE TAC 2023, 14(1):68-88; PDF lokal: Early Access 2020)
- **Penulis & Tahun:** Panda, R., Malheiro, R., & Paiva, R. P. (2023) | **Status:** `Aktif (Bab 2)` | **Tabel 2.1:** `Tidak` | **PDF/Highlight:** `pass` | **Tier:** `Tier 2 - Survei Fitur Audio MER`
- **Dataset / Fitur / Metode / Metrik:** Survei 85 deskriptor audio dari 4 framework (Marsyas, MIR Toolbox, PsySound3, Essentia) | Fitur akustik lintas 8 dimensi musik (melody, harmony, rhythm, dynamics, tone color, expressivity, texture, form) | Pemetaan psikologi musik ke deskriptor komputasional dan katalogisasi ketersediaan framework | Distribusi jumlah deskriptor per dimensi musik, akurasi MIREX 5 kelas, dan kenaikan F1
- **1. Masalah & Tujuan:** Performa MIREX Audio Mood Classification 2007 sampai 2019 stagnan di angka 69,8% (glass ceiling) akibat keterbatasan fitur musikal spesifik emosi.
- **2. Metodologi:** Menginventarisasi 85 deskriptor audio relevan emosi dari empat framework terbuka dan mengevaluasi ketimpangan cakupannya terhadap teori psikologi musik.
- **3. Hasil Terverifikasi:** Distribusi deskriptor didominasi Tone Color 25 (29,4%), diikuti Rhythm 16 (18,8%), Dynamics 12 (14,1%), Harmony 10 (11,8%), Melody 9 (10,6%), Expressivity 6 (7,1%), Form 4 (4,7%), dan Texture 3 (3,5%). Penambahan texture/expressivity menaikkan F1 sebesar 9%.
- **4. Kekuatan:** Rujukan survei IEEE TAC berwibawa yang menjelaskan ketimpangan representasi fitur audio MER serta kesulitan pemisahan Q3 vs Q4.
- **5. Kelemahan & Keterbatasan:** Berkas PDF lokal berupa naskah Early Access 2020 belum disunting akhir; sengaja mengecualikan deep learning, lirik, dan librosa; ekstraktor emosi MIR Toolbox hanya terkalibrasi pada v1.3.
- **6. Relevansi TA:** Landasan teoretis fitur audio MER pada Bab II Subbab 2.1 dan konteks kesulitan pemisahan kuadran Q3 vs Q4 pada ruang Russell.

#### [P-49] Central limit theorem: the cornerstone of modern statistics (kwak2017central \| KJA 2017, 70(2):144-156)
- **Penulis & Tahun:** Kwak, S. G., & Kim, J. H. (2017) | **Status:** `Aktif (Bab 3)` | **Tabel 2.1:** `Tidak` | **PDF/Highlight:** `pass` | **Tier:** `Tier 3 - Statistik Klasik (CLT)`
- **Dataset / Fitur / Metode / Metrik:** Ilustrasi populasi diskret {3, 6, 9, 30} dan lempar dadu binomial | Distribusi rata-rata sampel dan moment-generating function (MGF) | Tinjauan edukatif CLT, kaitannya dengan Student's t-test, dan pembuktian formal berbasis MGF/deret Taylor | Varians rata-rata sampel dan bentuk konvergensi distribusi sampling
- **1. Masalah & Tujuan:** Pemahaman intuitif dan matematis CLT diperlukan sebagai dasar penerapan uji statistik parametrik maupun pemilihan uji non-parametrik.
- **2. Metodologi:** Memvisualisasikan distribusi rata-rata sampel pada n kecil vs n = 30 dan menyajikan pembuktian CLT di lampiran.
- **3. Hasil Terverifikasi:** Pada populasi {3, 6, 9, 30} (mu = 12, sigma^2 = 112,5), varians rata-rata turun dari 37,5 (n = 3) menjadi 18,75 (n = 6). Juga mengonfirmasi jurnal asli untuk mengoreksi salah sitasi di aziz2025sample.
- **4. Kekuatan:** Penjelasan pedagogis jernih mengenai CLT dan pengingat memakai uji non-parametrik pada sampel kecil tak normal.
- **5. Kelemahan & Keterbatasan:** Overclaim di hal. 5 bahwa pada n > 30 asumsi distribusi populasi tidak relevan (dibantah aziz2025sample); hanya 1 referensi; salah tanda aljabar mu - sigma^2*t di lampiran hal. 8 (seharusnya mu + sigma^2*t).
- **6. Relevansi TA:** Rujukan definisi CLT pada Bab III Subbab 3.6.3 yang wajib disandingkan dengan aziz2025sample.

#### [P-50] A new family of power transformations to improve normality or symmetry (yeo2000new \| Biometrika 2000, 87(4):954-959)
- **Penulis & Tahun:** Yeo, I.-K., & Johnson, R. A. (2000) | **Status:** `Aktif (Bab 3)` | **Tabel 2.1:** `Tidak` | **PDF/Highlight:** `pass` | **Tier:** `Tier 3 - Statistik Klasik (Transformasi Daya)`
- **Dataset / Fitur / Metode / Metrik:** Densitas campuran analitik 0,3*N(0,1) + 0,7*Gamma dan data pasangan bibit Darwin (n = 15) | Nilai pengamatan kontinu pada seluruh garis bilangan real (negatif, nol, positif) | Keluarga transformasi daya Yeo-Johnson psi(lambda, x) dengan lambda_+ + lambda_- = 2 dan estimasi MLE | Kemencengan (skewness), Shapiro-Wilk W, LRT chi^2, dan stabilitas varians
- **1. Masalah & Tujuan:** Transformasi Box-Cox (1964) hanya valid untuk x > 0, sementara transformasi signed power dan modulus memunculkan titik cusp atau bimodalitas.
- **2. Metodologi:** Mendefinisikan transformasi kontinu dua turunan di x = 0 yang mencakup seluruh bilangan real lalu mengestimasi lambda melalui profile log-likelihood.
- **3. Hasil Terverifikasi:** Pada data Darwin (n = 15), MLE lambda_hat = 1,305 (LRT chi^2_1 = 3,873; p = 0,0499) menurunkan kemencengan dari 4,713 menjadi 0,093 dan menaikkan Shapiro-Wilk ke W = 0,975 (p = 0,887).
- **4. Kekuatan:** Solusi matematis klasik teruji untuk menormalisasi atau menstabilkan varians selisih pasangan bertanda negatif/nol/positif.
- **5. Kelemahan & Keterbatasan:** Salah ketik 'contect' hal. 1; bukti Lemma 1 dirujuk ke technical report eksternal; validasi empiris terbatas satu dataset kecil (n = 15) tanpa simulasi cakupan CI/power.
- **6. Relevansi TA:** Opsi analisis sensitivitas pada Bab III Subbab 3.6.3 untuk selisih skor berpasangan sebagai pendamping jalur non-parametrik Wilcoxon.

---

## TAB 2: Kamus Notasi & Glosarium Matematis

### 1. Formulasi Ruang Emosi & Interpolasi (Gaur & Donnelly Baseline)
* **Titik Awal & Target ($\mathbf{p}_{\text{start}}, \mathbf{p}_{\text{target}}$):** Koordinat 2D pada bidang afektif Russell $(V, A) \in [-1, 1] \times [-1, 1]$.
* **Waypoint Interpolasi Linier:**
  $$\mathbf{w}_j = \mathbf{p}_{\text{start}} + \frac{j-1}{M-1} \cdot (\mathbf{p}_{\text{target}} - \mathbf{p}_{\text{start}}), \quad \forall j \in \{1, 2, \dots, M\}$$
  dengan $M \in \{5, 10, 15\}$ menyatakan panjang playlist (jumlah lagu).
* **Jarak Euclidean Antara Dua Titik Emosi:**
  $$d_{\text{Euc}}(\mathbf{w}_j, \bar{\mathbf{p}}_k) = \|\mathbf{w}_j - \bar{\mathbf{p}}_k\|_2 = \sqrt{(v_{w,j} - \bar{v}_k)^2 + (a_{w,j} - \bar{a}_k)^2}$$

### 2. Metrik Kehalusan Transisi Playlist
* **Metrik Smoothness ($\mathcal{S}$):** Mengukur rata-rata jarak diskontinuitas emosi pada titik perbatasan antardua trek berturutan:
  $$\mathcal{S} = \frac{1}{M-1} \sum_{i=1}^{M-1} \|\mathbf{p}_{\text{intro}, i+1} - \mathbf{p}_{\text{outro}, i}\|_2$$
  *Nilai $\mathcal{S}$ yang semakin kecil merepresentasikan transisi playlist yang semakin mulus.*
* **Metrik Evenness ($\mathcal{E}$):** Mengukur standar deviasi dari jarak antarlagu untuk mendeteksi keteraturan langkah transisi:
  $$\mathcal{E} = \sqrt{\frac{1}{M-2} \sum_{i=1}^{M-1} (d_i - \bar{d})^2}$$
* **Boundary Jump Cost ($\mathcal{BJC}$):** Biaya penalti diskontinuitas perbatasan antara *outro* lagu $i-1$ dan *intro* lagu $i$ pada tahap *reranking*.

### 3. Inovasi TA: Dynamic Trajectory Alignment Score
* **Vektor Sinyal Kontinu DEAM (Segmen Stabil):** Deret waktu $V(t)$ dan $A(t)$ berfrekuensi 2 Hz setelah pemotongan *offset* pemanasan 15 detik awal ($t \in [15, 45\text{s}]$, 30 detik data representatif), disaring dengan *moving average filter* 3 *timestamp* (1,5 detik).
* **Vektor Trajektori Internal Lagu ($\vec{\mathbf{t}}_k$):** Selisih antara rata-rata 6 *timestamp* *outro* (detik 42 sampai 45) dan 6 *timestamp* *intro* (detik 15 sampai 18):
  $$\vec{\mathbf{t}}_k = (\Delta v_k, \Delta a_k) = (v_{\text{outro}, k} - v_{\text{intro}, k},\; a_{\text{outro}, k} - a_{\text{intro}, k})$$
  dengan sudut orientasi polar $\theta_k = \operatorname{atan2}(\Delta a_k, \Delta v_k)$.
* **Cosine Alignment Score ($\cos \theta_{\text{traj}}$):**
  $$\cos \theta_{\text{traj}} = \frac{\vec{\mathbf{u}}_j \cdot \vec{\mathbf{t}}_k}{\|\vec{\mathbf{u}}_j\| \|\vec{\mathbf{t}}_k\|}$$
  *Memastikan arah perubahan emosi internal lagu searah dengan arah vektor target mood-arc ($\vec{\mathbf{u}}_j = \mathbf{w}_j - \mathbf{w}_{j-1}$).*

> *Ringkasan persamaan utama di atas bersumber dari Bab II sampai III; tabel lengkap 61 baris (simbol, parameter desain, dan status replikasi baseline) berada pada tab `📐 Kamus Notasi & Glosarium` Google Sheet live.*

---

## TAB 3: Inventaris 64 Sitasi Aktif & PDF Lokal

> Sumber: references.bib (64 entri, 0 orphan, 0 warning BibTeX), thesis.bbl, referensi/ (71 PDF: 59 aktif di tabel + 6 arsip/pendamping + 4 luar tabel + 2 parsial/stub), dan referensi/highlighted/ (60 pass total) \| Sinkronisasi: 31 Desember 2026

| Indikator Audit | Jumlah | Total Basis | Persentase | Ambang Pedoman | Status |
| :--- | :---: | :---: | :---: | :--- | :---: |
| Sitasi Aktif (.bib / .bbl) | 64 | - | - | Min. 15 sumber | LULUS |
| Kebaruan 2022-2026 (Tabel 5.9, 5 thn) | 38 | 64 | 59.4% | Min. 50% | LULUS |
| Kebaruan 2024-2026 (Subbab 8.7, 3 thn) | 28 | 64 | 43.8% | Min. 70% (Q4) | KONFIRMASI Q4 |

- **Catatan Cakupan:** Tabel ini hanya memuat 64 sitasi aktif .bib (59 ber-PDF: 55 pass + 4 belum highlight; 5 belum PDF penuh). 6 PDF arsip/pendamping (21,28,30,42,43,44) tetap tersimpan di referensi/ & highlighted/.
- **Catatan Kebijakan (Q4):** 2024-2026 di bawah 70% karena 36 rujukan <2024 berisi fondasi teori, dataset, standar, UU PDP, buku, & library Python. (6 klasik diganti 2024-2026; buku Müller Ed.1 2015 & Ricci Ed.1 2011 diselaraskan dengan PDF penuh lokal.)
- **Rincian Tambahan:** 2023-2026: 32/64 (50.0%) \| 2025-2026: 21/64 (32.8%) \| DOI: 55/64 (85.9%) \| PDF: 59 (Pass: 55)

| No | Citekey | Status BibTeX | Berkas PDF Lokal | Highlight | Tahun | Jenis | Judul | Penulis | Venue / Jurnal / Penerbit | DOI / URL | Bab Disitasi | Tier / Peran | 2024-2026? | 2022-2026? | Ada DOI? | Ada PDF? |
| :---: | :--- | :--- | :--- | :--- | :---: | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :---: | :---: | :---: | :---: |
| 1 | belaref2026datadriven | Aktif | 23_artikel_2024_Data-Driven Decoding of Russells Circumplex Model of Affect.pdf | pass | 2026 | article | Data-Driven Decoding of Russell's Circumplex Model of Affect | Amdjed Belaref; Samir Sadok; dkk. (4 penulis) | arXiv preprint arXiv:2606.16843v1 | 10.48550/arXiv.2606.16843 | Bab 1, Bab 2, Bab 3 | Tier 2 - Revalidasi Russell | Ya | Ya | Ya | TRUE |
| 2 | dai2026predicting | Aktif | 48_artikel_2026_Predicting Music Valence and Arousal via Textual and Multimodal In-Context Learning in Large Language Models.pdf | pass | 2026 | article | Predicting Music Valence and Arousal via Textual and Multimodal In-Context Learning in Large Language Models | Dai, Chi-En; Tan, Chih-Pin; Yang, Yi-Hsuan | arXiv preprint arXiv:2610.31202v1 | 10.48550/arXiv.2610.31202 | Bab 2 | Tier 2 - LLM ICL V-A | Ya | Ya | Ya | TRUE |
| 3 | eerola2026metaanalysis | Aktif | 06_artikel_2025_A Meta-Analysis of Music Emotion Recognition Studies.pdf | pass | 2026 | article | A Meta-Analysis of Music Emotion Recognition Studies | Eerola, T.; Anderson, C. J. | ACM Computing Surveys 58(10) | 10.1145/3796518 | Bab 2 | Tier 2 - Meta-Analisis MER | Ya | Ya | Ya | TRUE |
| 4 | elmawazini2026spearman | Aktif | 69_artikel_2026_Conducting a Spearman Correlation in R A Step-by-Step Guide.pdf | pass | 2026 | article | Conducting a Spearman Correlation in R: A Step-by-Step Guide | Elmawazini, Noura; Marty, Clara; Hu, Rui; Gilbert, Maxime | The Quantitative Methods for Psychology (TQMP) 22(3):119-127 | 10.20982/tqmp.22.3.p119 | Bab 3 | Tier 2 - Uji Korelasi | Ya | Ya | Ya | TRUE |
| 5 | ji2026assumption | Aktif | 71_artikel_2026_Assumption-Free Bounds for Cronbachs Alpha Under Arbitrary Missingness.pdf | pass | 2026 | article | Assumption-Free Bounds for Cronbach's Alpha Under Arbitrary Missingness | Ji, Feng; Chen, Yunxin; Lai, Mark H. C.; Zhou, Biying | arXiv preprint arXiv:2612.26744v1 | 10.48550/arXiv.2612.26744 | Bab 2, Bab 3 | Tier 2 - Reliabilitas Instrumen | Ya | Ya | Ya | TRUE |
| 6 | peres2026effect | Aktif | 67_artikel_2026_Effect sizes for nonparametric tests.pdf | pass | 2026 | article | Effect sizes for nonparametric tests | Peres, Fernanda Fiel | Biochemia Medica (Zagreb) 36(1):010101 | 10.11613/BM.2026.010101 | Bab 1, Bab 3 | Tier 2 - Uji Statistik | Ya | Ya | Ya | TRUE |
| 7 | wen2026leakage | Aktif | 08_artikel_2025_Leakage-Audited Dynamic Arousal Forecasting With Scheduled Future Music.pdf | pass | 2026 | article | Known Music, Unknown Response: Leakage-Audited Dynamic Arousal Forecasting With Scheduled Future Music | Bin Wen; Dai-Qiao Zhang; Tien-Ping Tan | arXiv preprint arXiv:2610.23063v1 | 10.48550/arXiv.2610.23063 | Bab 2, Bab 3 | Tier 1 - Audit Kebocoran Data | Ya | Ya | Ya | TRUE |
| 8 | zeng2026moodaware | Aktif | 46_artikel_2026_Mood-Aware Music Recommendation Integrating User Affective Signals into Ranking Systems.pdf | pass | 2026 | article | Mood-Aware Music Recommendation: Integrating User Affective Signals into Ranking Systems | Zeng, Terence; Umrawal, Abhishek K. | arXiv preprint arXiv:2606.13858v1 | 10.48550/arXiv.2606.13858 | Bab 1, Bab 2 | Tier 2 - Affective Ranking | Ya | Ya | Ya | TRUE |
| 9 | aziz2025sample | Aktif | 52_artikel_2025_Sample Size Requirements for the Central Limit Theorem for Skewed Distributions A simulation study.pdf | pass | 2025 | article | Sample Size Requirements for the Central Limit Theorem for Skewed Distributions: A simulation study | Aziz, Sinha; Nayem, H. M.; Kibria, B. M. Golam | Journal of Statistical Modeling and Analytics (JOSMA) 7(2) | 10.22452/josma.vol7no2.2 | Bab 3 | Tier 2 - Statistik Non-Parametrik | Ya | Ya | Ya | TRUE |
| 10 | delcluze2025text2playlist | Aktif | 51_artikel_2025_Text2Playlist Generating Personalized Playlists from Text on Deezer.pdf | pass | 2025 | article | Text2Playlist: Generating Personalized Playlists from Text on Deezer | Delcluze, Mathieu; Khoury, Antoine; dkk. (7 penulis) | arXiv preprint arXiv:2501.05894v1 | 10.48550/arXiv.2501.05894 | Bab 1, Bab 2 | Tier 2 - Industri Playlist | Ya | Ya | Ya | TRUE |
| 11 | ferrando2025likert | Aktif | 68_artikel_2025_Likert Scales A Practical Guide to Design Construction and Use.pdf | pass | 2025 | article | Likert Scales: A Practical Guide to Design, Construction and Use | Ferrando, Pere J.; Morales-Vives, Fabia; Casas, José M.; Muñiz, José | Psicothema 37(4):1-15 | 10.70478/psicothema.2025.37.24 | Bab 3 | Tier 2 - Skala Kuesioner | Ya | Ya | Ya | TRUE |
| 12 | ifpi2025global | Aktif | Tidak ada | tanpa PDF | 2025 | misc | Global Music Report 2025: State of the Industry | International Federation of the Phonographic Industry (IFPI) |  | https://www.ifpi.org/our-industry/global-music-report/ | Bab 1 | Tier 2 - Laporan Industri Musik | Ya | Ya | Tidak | FALSE |
| 13 | kang2025unified | Aktif | 09_artikel_2025_Towards Unified Music Emotion Recognition across Dimensional and Categorical Models.pdf | pass | 2025 | article | Towards Unified Music Emotion Recognition across Dimensional and Categorical Models | Jaeyong Kang; Dorien Herremans | arXiv preprint arXiv:2502.03979 | 10.48550/arXiv.2502.03979 | Bab 2 | Tier 2 - Unified MER | Ya | Ya | Ya | TRUE |
| 14 | lin2025tukey | Aktif | 66_artikel_2025_When Tukey meets Chauvenet a new boxplot criterion for outlier detection.pdf | pass | 2025 | article | When Tukey meets Chauvenet: a new boxplot criterion for outlier detection | Lin, Hongmei; Zhang, Riquan; Tong, Tiejun | Journal of Computational and Graphical Statistics / arXiv:2506.06491v1 | 10.1080/10618600.2025.2520577 | Bab 3 | Tier 2 - Prapemrosesan (IQR) | Ya | Ya | Ya | TRUE |
| 15 | liyanarachchi2025survey | Aktif | 33_artikel_2025_A Survey on Multimodal Music Emotion Recognition.pdf | pass | 2025 | article | A Survey on Multimodal Music Emotion Recognition | Liyanarachchi, Rashini; Joshi, Aditya; Meijering, Erik | arXiv preprint arXiv:2504.18799v1 | 10.48550/arXiv.2504.18799 | Bab 2 | Tier 2 - Survei Multimodal MER | Ya | Ya | Ya | TRUE |
| 16 | schweiger2025impact | Aktif | 15_artikel_2025_The Impact of Playlist Characteristics on Coherence in User-Curated Music Playlists.pdf | pass | 2025 | article | The impact of playlist characteristics on coherence in user-curated music playlists | Harald Schweiger; Emilia Parada-Cabaleiro; Markus Schedl | EPJ Data Science 14(1) | 10.1140/epjds/s13688-025-00531-3 | Bab 1, Bab 2, Bab 3 | Tier 1 - Koherensi Playlist | Ya | Ya | Ya | TRUE |
| 17 | sun2025feature | Aktif | 19_artikel_2025_Feature Centric Based Deep Learning Approach for Music Mood Recognition with HuBERT Transformer Model.pdf | pass | 2025 | article | Feature centric based deep learning approach for music mood recognition with HuBERT transformer model | Yaoyu Sun | Scientific Reports 15 | 10.1038/s41598-025-29200-1 | Bab 2 | Tier 3 - HuBERT Mood | Ya | Ya | Ya | TRUE |
| 18 | tran2025beyond | Aktif | 50_artikel_2025_Beyond the past Leveraging Audio and Human Memory for Sequential Music Recommendation.pdf | pass | 2025 | inproceedings | "Beyond the past": Leveraging Audio and Human Memory for Sequential Music Recommendation | Tran, Viet-Anh; Sguerra, Bruno; dkk. (5 penulis) | Proceedings of the 19th ACM Conference on Recommender Systems (RecSys '25) | 10.1145/3705328.3748018 | Bab 2 | Tier 2 - Sequential Audio Rec | Ya | Ya | Ya | TRUE |
| 19 | wang2025remast | Aktif | 22_artikel_2024_REMAST Real-Time Emotion-Based Music Arrangement With Soft Transition.pdf | pass | 2025 | article | REMAST: Real-Time Emotion-Based Music Arrangement With Soft Transition | Zihao Wang; Le Ma; dkk. (11 penulis) | IEEE Transactions on Affective Computing 16(2) | 10.1109/TAFFC.2024.3486224 | Bab 1, Bab 2, Bab 3 | Tier 2 - Transisi Halus (BJC) | Ya | Ya | Ya | TRUE |
| 20 | wilkins2025controllable | Aktif | 45_artikel_2025_Controllable Embedding Transformation for Mood-Guided Music Retrieval.pdf | pass | 2025 | article | Controllable Embedding Transformation for Mood-Guided Music Retrieval | Wilkins, Julia; Kim, Jaehun; dkk. (5 penulis) | arXiv preprint arXiv:2510.20759v3 | 10.48550/arXiv.2510.20759 | Bab 1, Bab 2 | Tier 2 - Mood-Guided Retrieval | Ya | Ya | Ya | TRUE |
| 21 | zhang2025personalized | Aktif | 47_artikel_2024_Personalized Dynamic Music Emotion Recognition with Dual-Scale Attention-Based Meta-Learning.pdf | pass | 2025 | inproceedings | Personalized Dynamic Music Emotion Recognition with Dual-Scale Attention-Based Meta-Learning | Zhang, Dengming; You, Weitao; dkk. (5 penulis) | Proceedings of the AAAI Conference on Artificial Intelligence (AAAI-25) 39(2) | 10.1609/aaai.v39i2.32155 | Bab 2 | Tier 2 - Personalized Dynamic MER | Ya | Ya | Ya | TRUE |
| 22 | abdalla2024emotion | Aktif | 20_artikel_2024_Emotion Manipulation Through Music A Deep Learning Interactive Visual Approach.pdf | pass | 2024 | article | Emotion Manipulation Through Music - A Deep Learning Interactive Visual Approach | Adel N. Abdalla; Jared Osborne; Răzvan Andonie | arXiv preprint arXiv:2406.08623 | 10.48550/arXiv.2406.08623 | Bab 2 | Tier 3 - Manipulasi Emosi Visual | Ya | Ya | Ya | TRUE |
| 23 | deldjoo2024content | Aktif | 49_artikel_2024_Content-driven Music Recommendation Evolution State of the Art and Challenges.pdf | pass | 2024 | article | Content-driven Music Recommendation: Evolution, State of the Art, and Challenges | Deldjoo, Yashar; Schedl, Markus; Knees, Peter | Computer Science Review 51 | 10.1016/j.cosrev.2024.100618 | Bab 1, Bab 2 | Tier 2 - Survei Content-Driven | Ya | Ya | Ya | TRUE |
| 24 | gaur2024smooth | Aktif | Tidak ada | tanpa PDF | 2024 | inproceedings | Generating Smooth Mood-Dynamic Playlists with Audio Features and KNN | Gaur, S.; Donnelly, P. J. | 13th International Conference on Evolutionary and Biologically Inspired Music, Sound, Art and Design (EvoMUSART) 14633 | 10.1007/978-3-031-56992-0_11 | Bab 1, Bab 2, Bab 3 | Tier 1 - Baseline Primer | Ya | Ya | Ya | FALSE |
| 25 | halder2024enhancing | Aktif | 70_artikel_2024_Enhancing K-nearest neighbor algorithm a comprehensive review and performance analysis of modifications.pdf | pass | 2024 | article | Enhancing K-nearest neighbor algorithm: a comprehensive review and performance analysis of modifications | Halder, Rajib Kumar; Uddin, Mohammed Nasir; Uddin, Md. Ashraf; Aryal, Sunil; Khraisat, Ansam | Journal of Big Data 11:113 | 10.1186/s40537-024-00973-y | Bab 3 | Tier 2 - Dasar Algoritma KNN | Ya | Ya | Ya | TRUE |
| 26 | li2024mert | Aktif | 07_artikel_2024_MERT Acoustic Music Understanding Model with Large-Scale Self-Supervised Training.pdf | pass | 2024 | inproceedings | MERT: Acoustic Music Understanding Model with Large-Scale Self-Supervised Training | Li, Y.; Yuan, R.; dkk. (20 penulis) | The Twelfth International Conference on Learning Representations (ICLR) | 10.48550/arXiv.2306.00107 | Bab 2 | Tier 2 - Foundation Audio Model | Ya | Ya | Ya | TRUE |
| 27 | liu2024leveraging | Aktif | 10_artikel_2024_Leveraging LLM Embeddings for Cross Dataset Label Alignment and Zero Shot Music Emotion Prediction.pdf | pass | 2024 | article | Leveraging LLM Embeddings for Cross Dataset Label Alignment and Zero-Shot Music Emotion Prediction | Liu, R.; Roy, A.; Herremans, D. | arXiv preprint arXiv:2410.11522 | 10.48550/arXiv.2410.11522 | Bab 2 | Tier 3 - Cross-Dataset LLM | Ya | Ya | Ya | TRUE |
| 28 | spotify2024webapi | Aktif | Tidak ada | tanpa PDF | 2024 | misc | Introducing Some Changes to Our Web API | Spotify for Developers | Diumumkan 27 November 2024; membatasi akses titik akhir /v1/audio-features dan /v1/audio-analysis bagi aplikasi baru serta mode pengembangan | https://developer.spotify.com/blog/2024-11-27-changes-to-the-web-api | Bab 3 | Tier 2 - Dokumentasi API | Ya | Ya | Tidak | FALSE |
| 29 | bendada2023scalable | Aktif | 25_artikel_2023_A Scalable Framework for Automatic Playlist Continuation on Music Streaming Services.pdf | pass | 2023 | inproceedings | A Scalable Framework for Automatic Playlist Continuation on Music Streaming Services | Bendada, Walid; Salha-Galvan, Guillaume; dkk. (4 penulis) | Proceedings of the 46th International ACM SIGIR Conference on Research and Development in Information Retrieval (SIGIR) | 10.1145/3539618.3591628 | Bab 3 | Tier 2 - Two-Stage APC | Tidak | Ya | Ya | TRUE |
| 30 | gaur2023mooddynamic | Aktif | 01_artikel_2023_Mood-Dynamic Playlist Interpolating a Path of Emotions Using a KNN Algorithm.pdf | pass | 2023 | thesis | Mood-Dynamic Playlist: Interpolating a Path of Emotions Using a KNN Algorithm | Gaur, S. | Oregon State University |  | Bab 1, Bab 2, Bab 3 | Tier 1 - Baseline Primer | Tidak | Ya | Tidak | TRUE |
| 31 | panda2023audio | Aktif | 53_artikel_2023_Audio Features for Music Emotion Recognition A Survey.pdf | pass | 2023 | article | Audio Features for Music Emotion Recognition: A Survey | Panda, Renato; Malheiro, Ricardo; Paiva, Rui Pedro | IEEE Transactions on Affective Computing 14(1) | 10.1109/TAFFC.2020.3032373 | Bab 2 | Tier 2 - Survei Fitur Audio MER | Tidak | Ya | Ya | TRUE |
| 32 | tomasi2023automatic | Aktif | 14_artikel_2023_Automatic Music Playlist Generation via Simulation-based Reinforcement Learning.pdf | pass | 2023 | inproceedings | Automatic Music Playlist Generation via Simulation-Based Reinforcement Learning | Tomasi, F.; Cauteruccio, J.; dkk. (6 penulis) | 29th ACM SIGKDD Conference on Knowledge Discovery and Data Mining (KDD) | 10.1145/3580305.3599777 | Bab 1, Bab 2 | Tier 2 - RL Playlist | Tidak | Ya | Ya | TRUE |
| 33 | bontempelli2022flowmoods | Aktif | 05_artikel_2022_Flow Moods Recommending Music by Moods on Deezer.pdf | pass | 2022 | inproceedings | Flow Moods: Recommending Music by Moods on Deezer | Bontempelli, T.; Chapus, B.; dkk. (6 penulis) | 16th ACM Conference on Recommender Systems (RecSys) | 10.1145/3523227.3547378 | Bab 1, Bab 2 | Tier 1 - Industri Streaming | Tidak | Ya | Ya | TRUE |
| 34 | daikoku2022agreement | Aktif | 13_artikel_2022_Agreement Among Human and Automated Estimates of Similarity in a Global Music Sample.pdf | pass | 2022 | inproceedings | Agreement Among Human and Automated Estimates of Similarity in a Global Music Sample | Daikoku, Hideo; Ding, Shenghao; dkk. (8 penulis) | Proceedings of the 10th International Workshop on Folk Music Analysis (FMA 2022) | 10.31234/osf.io/76fmq | Bab 1, Bab 2, Bab 3 | Tier 2 - Persepsi Manusia vs MIR | Tidak | Ya | Ya | TRUE |
| 35 | pyrovolakis2022multimodal | Aktif | 11_artikel_2022_Multi Modal Song Mood Detection with Deep Learning.pdf | pass | 2022 | article | Multi-Modal Song Mood Detection with Deep Learning | Pyrovolakis, Konstantinos; Tzouveli, Paraskevi; Stamou, Giorgos | Sensors 22(3) | 10.3390/s22031065 | Bab 1 | Tier 3 - Multimodal Mood | Tidak | Ya | Ya | TRUE |
| 36 | thome2022musical | Aktif | 12_artikel_2022_Musical Audio Similarity with Self-supervised Convolutional Neural Networks.pdf | pass | 2022 | article | Musical Audio Similarity with Self-supervised Convolutional Neural Networks | Thomé, Carl; Piwell, Sebastian; Utterbäck, Oscar | arXiv preprint arXiv:2202.02112 | 10.48550/arXiv.2202.02112 | Bab 2 | Tier 2 - Kemiripan Audio | Tidak | Ya | Ya | TRUE |
| 37 | uu272022pdp | Aktif | 40_regulasi_2022_Undang-Undang Republik Indonesia Nomor 27 Tahun 2022 tentang Pelindungan Data Pribadi.pdf | pass | 2022 | misc | Undang-Undang Republik Indonesia Nomor 27 Tahun 2022 tentang Pelindungan Data Pribadi | Republik Indonesia | Lembaran Negara RI Tahun 2022 Nomor 196, Tambahan Lembaran Negara RI Nomor 6820 | https://peraturan.bpk.go.id/Home/Details/228832/uu-nomor-27-tahun-2022 | Bab 1, Bab 3 | Tier 2 - Regulasi Etika PDP | Tidak | Ya | Tidak | TRUE |
| 38 | whoitu2022h870 | Aktif | Tidak ada | erratum saja (2018) | 2022 | misc | Recommendation ITU-T H.870: Guidelines for safe listening devices/systems | World Health Organization and International Telecommunication Union | Version 2 | https://www.itu.int/rec/T-REC-H.870 | Bab 3 | Tier 2 - Standar Aman Dengar | Tidak | Ya | Tidak | FALSE |
| 39 | lee2021crosscultural | Aktif | 31_artikel_2021_Cross-Cultural Mood Perception in Pop Songs and Its Alignment with Mood Detection Algorithms.pdf | pass | 2021 | inproceedings | Cross-Cultural Mood Perception in Pop Songs and Its Alignment with Mood Detection Algorithms | Lee, Harin; Höger, Frank; dkk. (5 penulis) | Proceedings of the 22nd International Society for Music Information Retrieval Conference (ISMIR) | 10.48550/arXiv.2108.00768 | Bab 1 | Tier 2 - Persepsi Lintas Budaya | Tidak | Tidak | Ya | TRUE |
| 40 | harris2020array | Aktif | 35_artikel_2020_Array Programming with NumPy.pdf | pass | 2020 | article | Array Programming with NumPy | Harris, Charles R.; Millman, K. Jarrod; dkk. (26 penulis) | Nature 585 | 10.1038/s41586-020-2649-2 | Bab 3 | Tier 3 - Toolchain (NumPy) | Tidak | Tidak | Ya | TRUE |
| 41 | montecchio2020skipping | Aktif | 34_artikel_2020_The Skipping Behavior of Users of Music Streaming Services and Its Relation to Musical Structure.pdf | pass | 2020 | article | The Skipping Behavior of Users of Music Streaming Services and Its Relation to Musical Structure | Montecchio, Nicola; Roy, Pierre; Pachet, François | PLOS ONE 15(9) | 10.1371/journal.pone.0239418 | Bab 1 | Tier 2 - Perilaku Skip | Tidak | Tidak | Ya | TRUE |
| 42 | virtanen2020scipy | Aktif | 38_artikel_2020_SciPy 1.0 Fundamental Algorithms for Scientific Computing in Python.pdf | pass | 2020 | article | SciPy 1.0: Fundamental Algorithms for Scientific Computing in Python | Virtanen, Pauli; Gommers, Ralf; dkk. (35 penulis) | Nature Methods 17 | 10.1038/s41592-019-0686-2 | Bab 3 | Tier 3 - Toolchain (SciPy) | Tidak | Tidak | Ya | TRUE |
| 43 | meyes2019ablation | Aktif | 24_artikel_2019_Ablation Studies in Artificial Neural Networks.pdf | pass | 2019 | article | Ablation Studies in Artificial Neural Networks | Meyes, Richard; Lu, Melanie; dkk. (4 penulis) | arXiv preprint arXiv:1901.08644 | 10.48550/arXiv.1901.08644 | Bab 3 | Tier 2 - Metodologi Ablasi | Tidak | Tidak | Ya | TRUE |
| 44 | paszke2019pytorch | Aktif | 37_artikel_2019_PyTorch An Imperative Style High-Performance Deep Learning Library.pdf | pass | 2019 | inproceedings | PyTorch: An Imperative Style, High-Performance Deep Learning Library | Paszke, Adam; Gross, Sam; dkk. (21 penulis) | Advances in Neural Information Processing Systems (NeurIPS) 32 | 10.48550/arXiv.1912.01703 | Bab 3 | Tier 3 - Toolchain (PyTorch) | Tidak | Tidak | Ya | TRUE |
| 45 | delbouys2018mood | Aktif | 04_artikel_2018_Music Mood Detection Based on Audio and Lyrics with Deep Neural Net.pdf | pass | 2018 | inproceedings | Music Mood Detection Based on Audio and Lyrics with Deep Neural Net | Delbouys, R.; Hennequin, R.; dkk. (5 penulis) | 19th International Society for Music Information Retrieval Conference (ISMIR) | 10.48550/arXiv.1809.07276 | Bab 1, Bab 2, Bab 3 | Tier 3 - Asal Korpus DMDD | Tidak | Tidak | Ya | TRUE |
| 46 | aljanaki2017developing | Aktif | 02_artikel_2017_Developing a Benchmark for Emotional Analysis of Music.pdf | pass | 2017 | article | Developing a Benchmark for Emotional Analysis of Music | Aljanaki, A.; Yang, Y.-H.; Soleymani, M. | PLOS ONE 12(3) | 10.1371/journal.pone.0173392 | Bab 1, Bab 2, Bab 3 | Tier 1 - Dataset Utama (DEAM) | Tidak | Tidak | Ya | TRUE |
| 47 | defferrard2017fma | Aktif | 17_artikel_2017_FMA A Dataset for Music Analysis.pdf | pass | 2017 | inproceedings | FMA: A Dataset for Music Analysis | Micha\"el Defferrard; Kirell Benzi; dkk. (4 penulis) | 18th International Society for Music Information Retrieval Conference (ISMIR) | 10.48550/arXiv.1612.01840 | Bab 3 | Tier 3 - Korpus Terbuka FMA | Tidak | Tidak | Ya | TRUE |
| 48 | kwak2017central | Aktif | 54_artikel_2017_Central limit theorem the cornerstone of modern statistics.pdf | pass | 2017 | article | Central limit theorem: the cornerstone of modern statistics | Kwak, Sang Gyu; Kim, Jong Hae | Korean Journal of Anesthesiology 70(2) | 10.4097/kjae.2017.70.2.144 | Bab 3 | Tier 2 - Metodologi Statistik (CLT) | Tidak | Tidak | Ya | TRUE |
| 49 | jolliffe2016principal | Aktif | 27_artikel_2016_Principal Component Analysis A Review and Recent Developments.pdf | pass | 2016 | article | Principal Component Analysis: A Review and Recent Developments | Jolliffe, Ian T.; Cadima, Jorge | Philosophical Transactions of the Royal Society A: Mathematical, Physical and Engineering Sciences 374(2065) | 10.1098/rsta.2015.0202 | Bab 3 | Tier 2 - Metodologi PCA | Tidak | Tidak | Ya | TRUE |
| 50 | knees2016music | Aktif | 55_buku_2016_Music Similarity and Retrieval An Introduction to Audio- and Web-based Strategies.pdf | belum | 2016 | book | Music Similarity and Retrieval: An Introduction to Audio- and Web-based Strategies | Knees, Peter; Schedl, Markus | Springer |  | Bab 2 | Tier 3 - Buku Kemiripan Musik | Tidak | Tidak | Tidak | TRUE |
| 51 | itur2015bs1116 | Aktif | 29_standar_2015_Recommendation ITU-R BS.1116-3 Methods for the Subjective Assessment of Small Impairments in Audio Systems.pdf | pass | 2015 | misc | Recommendation ITU-R BS.1116-3: Methods for the Subjective Assessment of Small Impairments in Audio Systems | International Telecommunication Union (ITU-R) |  | https://www.itu.int/rec/R-REC-BS.1116-3-201502-I | Bab 3 | Tier 2 - Standar Uji Dengar | Tidak | Tidak | Tidak | TRUE |
| 52 | mariooryad2015correcting | Aktif | 26_artikel_2015_Correcting Time-Continuous Emotional Labels by Modeling the Reaction Lag of Evaluators.pdf | pass | 2015 | article | Correcting Time-Continuous Emotional Labels by Modeling the Reaction Lag of Evaluators | Mariooryad, Soroosh; Busso, Carlos | IEEE Transactions on Affective Computing 6(2) | 10.1109/TAFFC.2014.2334294 | Bab 2, Bab 3 | Tier 1 - Reaction Lag | Tidak | Tidak | Ya | TRUE |
| 53 | mcfee2015librosa | Aktif | 32_artikel_2015_librosa Audio and Music Signal Analysis in Python.pdf | pass | 2015 | inproceedings | librosa: Audio and Music Signal Analysis in Python | McFee, Brian; Raffel, Colin; dkk. (7 penulis) | Proceedings of the 14th Python in Science Conference (SciPy 2015) | 10.25080/Majora-7b98e3ed-003 | Bab 3 | Tier 3 - Toolchain (librosa) | Tidak | Tidak | Ya | TRUE |
| 54 | muller2015fundamentals | Aktif | 64_buku_2015_Fundamentals of Music Processing Audio Analysis Algorithms Applications.pdf | belum | 2015 | book | Fundamentals of Music Processing: Audio, Analysis, Algorithms, Applications (Ed. 1) | Müller, Meinard | Springer (ISBN 978-3-319-21944-8) | 10.1007/978-3-319-21945-5 | Bab 2 | Tier 3 - Buku Pemrosesan Musik | Tidak | Tidak | Ya | TRUE |
| 55 | soleymani20131000songs | Aktif | 41_artikel_2013_1000 Songs for Emotional Analysis of Music.pdf | pass | 2013 | inproceedings | 1000 Songs for Emotional Analysis of Music | Soleymani, Mohammad; Caro, Michael N.; dkk. (5 penulis) | Proceedings of the 2nd ACM International Workshop on Crowdsourcing for Multimedia (CrowdMM '13) | 10.1145/2506364.2506365 | Bab 3 | Tier 1 - Dataset Pendahulu | Tidak | Tidak | Ya | TRUE |
| 56 | bertinmahieux2011msd | Aktif | 56_artikel_2011_The Million Song Dataset.pdf | belum | 2011 | inproceedings | The Million Song Dataset | Bertin-Mahieux, Thierry; Ellis, Daniel P. W.; dkk. (4 penulis) | Proceedings of the 12th International Society for Music Information Retrieval Conference (ISMIR) | 10.7916/D8NZ8J07 | Bab 1, Bab 3 | Tier 3 - Korpus MSD | Tidak | Tidak | Ya | TRUE |
| 57 | cardoso2011moodetector | Aktif | 16_artikel_2011_MOODetector A Prototype Software Tool for Mood-based Playlist Generation.pdf | pass | 2011 | inproceedings | MOODetector: A Prototype Software Tool for Mood-based Playlist Generation | Cardoso, L.; Panda, R.; Paiva, R. P. | Simpósio de Informática (INForum) |  | Bab 1, Bab 2 | Tier 2 - Perintis Mood Playlist | Tidak | Tidak | Tidak | TRUE |
| 58 | pedregosa2011scikit | Aktif | 39_artikel_2011_Scikit-learn Machine Learning in Python.pdf | pass | 2011 | article | Scikit-learn: Machine Learning in Python | Pedregosa, Fabian; Varoquaux, Ga\"el; dkk. (16 penulis) | Journal of Machine Learning Research 12 | 10.48550/arXiv.1201.0490 | Bab 3 | Tier 3 - Toolchain (scikit-learn) | Tidak | Tidak | Ya | TRUE |
| 59 | ricci2011recommender | Aktif | 63_buku_2011_Recommender Systems Handbook.pdf | belum | 2011 | book | Recommender Systems Handbook (Ed. 1) | Ricci, Francesco; Rokach, Lior; Shapira, Bracha; Kantor, Paul B. (Eds.) | Springer (ISBN 978-0-387-85819-7) | 10.1007/978-0-387-85820-3 | Bab 2 | Tier 3 - Buku Sistem Rekomendasi | Tidak | Tidak | Ya | TRUE |
| 60 | yang2011music | Aktif | Tidak ada | parsial (preview) | 2011 | book | Music Emotion Recognition | Yang, Yi-Hsuan; Chen, Homer H. | CRC Press |  | Bab 2 | Tier 3 - Buku Teks MER | Tidak | Tidak | Tidak | FALSE |
| 61 | mckinney2010data | Aktif | 36_artikel_2010_Data Structures for Statistical Computing in Python.pdf | pass | 2010 | inproceedings | Data Structures for Statistical Computing in Python | McKinney, Wes | Proceedings of the 9th Python in Science Conference (SciPy 2010) | 10.25080/Majora-92bf1922-00a | Bab 3 | Tier 3 - Toolchain (pandas) | Tidak | Tidak | Ya | TRUE |
| 62 | yang2007music | Aktif | 18_artikel_2007_Music Emotion Recognition The Role of Individuality.pdf | pass | 2007 | inproceedings | Music emotion recognition: the role of individuality | Yi-Hsuan Yang; Ya-Fan Su; dkk. (4 penulis) | Proceedings of the International Workshop on Human-Centered Multimedia (HCM '07, co-located with ACM MM '07) | 10.1145/1290128.1290132 | Bab 2, Bab 3 | Tier 3 - Subjektivitas MER | Tidak | Tidak | Ya | TRUE |
| 63 | yeo2000new | Aktif | 57_artikel_2000_A new family of power transformations to improve normality or symmetry.pdf | pass | 2000 | article | A new family of power transformations to improve normality or symmetry | Yeo, In-Kwon; Johnson, Richard A. | Biometrika 87(4) | 10.1093/biomet/87.4.954 | Bab 3 | Tier 2 - Prapemrosesan Data | Tidak | Tidak | Ya | TRUE |
| 64 | russell1980circumplex | Aktif | 03_artikel_1980_A Circumplex Model of Affect.pdf | pass | 1980 | article | A Circumplex Model of Affect | Russell, J. A. | Journal of Personality and Social Psychology 39(6) | 10.1037/h0077714 | Bab 1, Bab 2, Bab 3 | Tier 1 - Teori Emosi | Tidak | Tidak | Ya | TRUE |
