---
title: "Draf Naskah Bab 2: Tinjauan Pustaka (Skenario 2 - Dual Evaluation: Objektif & User Study)"
tags:
  - draft
  - skenario-2
  - bab2
  - tinjauan-pustaka
  - state-of-the-art
  - user-study
  - unesco
status: "SYNCED WITH LATEX (42475a8) - MENUNGGU PADAT-3A/3B"
source_tex: "proposal-penelitian-andryano-123140205/chapters/chapter-2.tex"
source_commit: "42475a8"
date: 2027-01-01
---

> [!info] Status Sinkronisasi
> Cerminan baca langsung dari `proposal-penelitian-andryano-123140205/chapters/chapter-2.tex` pada commit **`42475a8`** (`2026-12-31`, **sebelum** eksekusi `Padat-3A` dan `Padat-3B`). Bagian paling bawah memuat daftar titik audit yang perlu dibenahi saat perombakan Bab II.

# Bab II Tinjauan Pustaka

## 2.1 Landasan Teori

### 2.1.1 Model Emosi Musik Sirkumpleks Russell (1980) dan Revalidasi Modern
Kajian komputasi afektif musik bertumpu pada teori psikologi persepsi emosi. Russell (1980) mengusulkan *Circumplex Model of Affect*, yang menyatakan bahwa respons afektif manusia terdistribusi dalam dua dimensi neurofisiologis independen yang kontinu:
1. *Valence* (kesenangan atau kualitas afeksi), mengukur derajat kepositifan suasana hati dari kondisi sangat tidak menyenangkan (seperti sedih dan tertekan) hingga sangat menyenangkan (seperti gembira dan damai).
2. *Arousal* (aktivasi atau intensitas fisiologis), mengukur tingkat ketergugahan energi motorik tubuh dari kondisi pasif (seperti mengantuk dan tenang) hingga kondisi berenergi tinggi (seperti waspada, bersemangat, dan tegang).

Keunggulan model dimensional ini dibandingkan model kategorikal diskrit terletak pada sifatnya yang kontinu dan aljabar. Keadaan afektif dapat diekspresikan sebagai vektor koordinat Cartesian $\mathbf{p} = (v, a) \in [-1{,}0, +1{,}0]^2$, sehingga operasi kalkulus vektor, perhitungan jarak Euclidean, dan interpolasi lintasan dapat diterapkan langsung dalam perancangan kurva *mood arc*.

Meskipun diperkenalkan pada tahun 1980, model ini memiliki validitas komputasional kontemporer yang kuat. Penelitian Belaref et al. (2026) melalui dekode berbasis data terhadap representasi laten jaringan saraf tiruan multimodal (RoBERTa dan wav2vec 2.0) menunjukkan bahwa fusi audio-teks pada dataset wicara berhasil merekonstruksi urutan sirkular delapan emosi primer Russell tanpa ketidaksesuaian siklik (*zero cyclic mismatches*). Pada pengujian lanjutan menggunakan representasi teks RoBERTa-base dan frasa sintetis LLM (*Task 2*), sebanyak 21 dari 28 istilah emosi granular (75%) terpetakan dalam deviasi sudut $\Delta \theta < 30^\circ$ terhadap posisi rujukan manusia Russell. Sementara itu, Kang dan Herremans (2025) mengembangkan kerangka *multitask learning* dan distilasi pengetahuan untuk menyatukan pelatihan model MER lintas dataset berlabel kategorikal (MTG-Jamendo) dan dimensional *Valence-Arousal* (termasuk DEAM, PMEmo, dan EmoMusic) dengan menggabungkan *embedding* MERT serta fitur harmoni akor dan nada dasar.

### 2.1.2 Dinamika Temporal Emosi Musik dan Jeda Waktu Persepsi
Musik merupakan media temporal yang bergantung pada waktu (*time-dependent medium*). Perubahan emosional di dalam musik memiliki asimetri yang khas. Mengacu pada meta-analisis 34 studi empiris (290 model) *Music Emotion Recognition* (MER) oleh Eerola dan Anderson (2026) serta audit peramalan *arousal* dinamis oleh Wen et al. (2026), terdapat dua prinsip utama yang relevan dengan pemodelan trajektori.

Pertama, dimensi *Arousal* cenderung lebih konsisten diprediksi dari fitur akustik dibandingkan dimensi *Valence*: pada 22 studi regresi yang dianalisis Eerola dan Anderson (2026), korelasi gabungan model terbaik mencapai $r = 0{,}809$ (95% CI: 0,740 hingga 0,860; seluruh 102 model $r = 0{,}791$) untuk *Arousal*, lebih tinggi dibandingkan rata-rata $r = 0{,}669$ untuk *Valence* (tanpa studi *outlier*: $r = 0{,}686$, 95% CI: 0,635 hingga 0,731). Tantangan generalisasi dimensi *Valence* tersebut juga ditegaskan oleh Dai et al. (2026) pada eksperimen *in-context learning* lintas korpus berbasis LLM: model dasar berkapasitas 91 juta parameter yang dilatih pada DEAM memperoleh $R^2_V = 0{,}542$ dan $R^2_A = 0{,}529$ di dalam korpus, tetapi turun menjadi $R^2_V = -0{,}127$ ($R^2_A = 0{,}660$) pada MER60 sebelum ditingkatkan melalui konteks demonstrasi tekstual dan multimodal ($R^2_V = 0{,}354$ hingga $0{,}427$; $R^2_A = 0{,}870$ hingga $0{,}874$). Kedua, sinyal anotasi telemetri kontinu berfrekuensi 2 Hz (interval 500 ms) dipengaruhi oleh jeda waktu reaksi penilai (*evaluator reaction lag*) berkisar antara 1 hingga 3 detik sebagaimana diidentifikasi oleh Mariooryad dan Busso (2015) akibat proses observasi, penilaian, dan respons motorik terhadap stimulus yang berubah cepat. Oleh karena itu, penelitian ini menetapkan penyaringan perata bergerak (*moving average smoothing filter*) dengan jendela 3 *timestamp* (1,5 detik) sebagai pilihan desain prapemrosesan guna meredam derau sesaat tanpa mengaburkan trajektori makro lagu.

### 2.1.3 Representasi Fitur Akustik Audio Tradisional dan Kontemporer
Sistem temu kembali musik mengandalkan ekstraksi deskriptor akustik untuk menilai kemiripan konten audio antarlagu (Müller, 2015; Knees & Schedl, 2016; Panda et al., 2023). Fitur akustik konvensional yang diekstraksi melalui pustaka pemrosesan sinyal seperti Librosa mencakup tiga kelompok:
1. Fitur timbral dan tekstur spektral, meliputi *Mel-Frequency Cepstral Coefficients* (MFCC), *Spectral Centroid*, *Spectral Rolloff*, dan *Spectral Contrast* yang mengukur kecerahan serta warna suara instrumen.
2. Fitur ritmik dan energi, meliputi tempo (BPM), kekuatan ketukan (*beat strength*), dan energi *Root Mean Square* (RMS) yang berbanding lurus dengan dimensi *Arousal*.
3. Fitur harmoni dan nada, meliputi *Chroma Feature* dan *Tonnetz* yang merefleksikan progresi tonalitas serta kunci lagu.

Perkembangan mutakhir sistem temu kembali audio melahirkan model fondasi berbasis pembelajaran swa-supervisi (*self-supervised learning*) berskala besar, seperti MERT (Li et al., 2024) dan adaptasi HuBERT musik (Sun, 2025), sebagaimana turut dirangkum dalam survei pengenalan emosi musik multimodal oleh Liyanarachchi et al. (2025). Model tersebut mampu menangkap ketergantungan harmoni jangka panjang. Pada sistem perekomendasi daftar putar berlatensi rendah, kombinasi fitur akustik Librosa terstandarisasi tetap unggul karena efisiensi komputasi serta keterjelasannya (*explainable features*).

### 2.1.4 Teori Transisi Halus dan Inersia Afektif
Dalam penyusunan urutan stimulus musikal berkesinambungan, transisi mendadak antarsegmen yang kontras memicu disonansi perseptual. Studi Wang et al. (2025) pada sistem penataan musik REMAST membuktikan bahwa pengoptimalan kecocokan emosi seketika tanpa mengendalikan laju perubahan antarsegmen selalu menghasilkan sentakan struktural (*jarring boundary transition*). Secara konseptual, prinsip fusi inersia emosi REMAST (yang dalam naskah aslinya menguji tiga variasi pengkondisian: *Median Emotion*, *Emotion Concat*, dan *Features Concat*) dapat diilustrasikan melalui formulasi adaptasi sederhana pada Persamaan (2.1):
$$\mathbf{e}_{\mathrm{fused}, t} = \frac{\mathbf{e}_{\mathrm{music}, t-1} + \mathbf{e}_{\mathrm{target}, t}}{2} \tag{2.1}$$
Penerapan sistem REMAST beserta mekanisme fusi inersia tersebut mereduksi ketidakselarasan entropi akor (*Chord Entropy Coherence* / CEC) sebesar 50,6% dibandingkan metode acuan TG-Muhamed, yaitu dari $7{,}51 \pm 0{,}66$ menjadi $3{,}71 \pm 0{,}31$, serta meraih skor kehalusan transisi subjektif (*softness*) sebesar 3,79 dari 5,00 ($p < 0{,}03$). Prinsip inersia afektif ini mendasari aturan bahwa perpindahan antara dua trek rekaman berturutan wajib mengendalikan jarak perbatasan *outro* ke *intro*.

### 2.1.5 Psikoakustik, Persepsi Transisi Musik, dan Evaluasi Pengguna
Sistem rekomendasi musik pada akhirnya bermuara pada kepuasan pendengar (Ricci et al., 2011; Yang & Chen, 2011), di mana faktor individualitas dan subjektivitas persepsi emosi manusia turut memengaruhi tingkat kesepakatan antarpenilai (Yang et al., 2007), sebagaimana turut dimodelkan dalam skema *Personalized Dynamic Music Emotion Recognition* oleh Zhang et al. (2025) melalui meta-pembelajaran berbasis atensi dua skala (DSAML) yang memisahkan tugas per anotator pada korpus DEAM dan PMEmo. Pendengaran manusia memiliki kepekaan psikoakustik tinggi terhadap diskontinuitas mendadak pada parameter energi, ritme, dan tekstur frekuensi di titik pergantian lagu. Studi empiris Daikoku et al. (2022) pada sampel musik global menunjukkan bahwa korelasi antara metrik kemiripan audio otomatis MIR dan estimasi persepsi *ground-truth* manusia justru lemah ($r < 0{,}2$), meskipun kesepakatan antarpenilai manusia pada dataset tersebut masih wajar (rerata *Cohen's Kappa* $= 0{,}29$, dengan rentang 0,41 hingga 0,60 sebagai kategori moderat).

Dua aspek utama mendasari perlunya pengujian persepsi pada transisi daftar putar. Pertama, keterbatasan metrik komputasional tunggal: Thomé et al. (2022) mengembangkan model kemiripan audio CNN swa-supervisi pada 40.000 trek (mAP genre 0,7095, *mood* 0,5087, dan trek 0,8490) serta menekankan bahwa evaluasi kemiripan musik tetap sulit dilakukan tanpa validasi manusia (meraih skor opini rata-rata 7,8/10 dari wawancara lima produser video). Sejalan dengan itu, analisis empiris Schweiger et al. (2025) pada Spotify *Million Playlist Dataset* (MPD) memformalkan koherensi sekuensial antartrek berturutan dan membuktikan bahwa atribut kurasi seperti panjang daftar putar, jumlah suntingan, dan popularitas lagu memengaruhi kelancaran urutan trek secara kausal. Kedua, metodologi pengujian dengar buta (*blind A/B listening test*): untuk mengukur persepsi transisi secara objektif dan bebas dari bias genre atau artis, stimulus difokuskan pada klip sambungan terisolasi berdurasi 30 detik (15 detik penutup lagu $i$ disambung 15 detik pembuka lagu $i+1$). Instrumen kuesioner psikometri skala Likert 5 poin yang menilai kelancaran, kontinuitas energi, dan kealamian emosi diuji konsistensi internalnya melalui *Cronbach's Alpha* dengan ambang operasional eksploratif $\alpha \ge 0{,}70$ (audit kelengkapan respons serta batas identifikasi akibat data hilang mengacu pada Ji et al., 2026).

### 2.1.6 Pembangkitan Daftar Putar Berbasis Lintasan Emosi dan The Boundary Jump Problem
Pembangkitan daftar putar berbasis suasana hati menyusun barisan trek musik $P = [s_1, s_2, \dots, s_M]$ yang mengarahkan pendengar dari kondisi awal $P_{\mathrm{start}}$ menuju kondisi akhir $P_{\mathrm{target}}$ melalui serangkaian titik acuan perantara (*waypoints*) $W = [\mathbf{w}_1, \dots, \mathbf{w}_M]$ pada ruang koordinat *Valence-Arousal*.

Model acuan Gaur dan Donnelly (2023, 2024) menggunakan pendekatan dua tahap: mengambil $K$ kandidat terdekat di sekitar titik acuan menggunakan KNN, lalu menyaring kandidat berdasarkan jarak fitur akustik pada dataset DMDD (Delbouys et al., 2018). Karena DMDD hanya menyediakan label rata-rata skalar statis ($\bar{v}, \bar{a}$), model tersebut mengabaikan dinamika internal lagu. Ketika lagu pertama yang berkarakter tenang di bagian akhir bersambung dengan lagu kedua yang berkarakter enerjik di bagian awal, muncul fenomena *The Boundary Jump Problem*. Ketiadaan validasi dengar manusia pada penelitian terdahulu semakin memperlebar jarak antara skor matematis dan kenyamanan dengar nyata. Upaya terkini untuk menjembatani kesenjangan label lintas dataset melalui *embedding* LLM (Liu et al., 2024) maupun kendali manipulasi emosi musik secara visual interaktif (Abdalla et al., 2024) turut menunjukkan arah riset menuju pemodelan afektif yang lebih ekspresif dan berpusat pada pengguna. Pada arah penelusuran dan rekomendasi daftar putar mutakhir, Wilkins et al. (2025) mengusulkan transformasi *embedding* MULE terkendali dengan pencuplikan target proksi untuk menggeser atribut *mood* sambil menjaga genre dan instrumentasi (mencapai *Mood* P@1 sebesar 0,83 pada MTG-Jamendo dan 0,96 pada korpus skala besar), sementara Zeng dan Umrawal (2026) memadukan pengambilan kandidat kemiripan dengan penyaringan emosi berbobot *softmax* pada bidang *energy-valence* yang meningkatkan rerata penilaian studi pengguna buta dari 2,67 menjadi 3,59 pada skala Likert 5 poin ($p \approx 0{,}01$). Meski demikian, kedua pendekatan tersebut belum memodelkan vektor trajektori internal 2 Hz maupun kontinuitas batas *outro-intro* antarlagu dalam sebuah kurva *mood arc*.

Dari perspektif tinjauan makro, Deldjoo et al. (2024) menelaah 55 studi rekomendasi musik berbasis konten melalui *onion model* lima lapis (sinyal audio, metadata tersemat, konten pakar, konten pengguna, dan fitur turunan) serta menegaskan enam tantangan utama industri, termasuk kesadaran konteks (*context-awareness*) dan rekomendasi urutan lagu (*sequence recommendation*). Pada tataran implementasi terbaru, Tran et al. (2025) mengusulkan model REACTA yang memadukan kemiripan audio dengan model memori kognitif ACT-R untuk memperkirakan aktivasi trek baru yang belum pernah didengar pengguna pada katalog 50.000 lagu (mencapai $\mathrm{NDCG}_{\mathrm{Exp}}$ sebesar 3,30% pada varian REACTA-P). Sementara itu, Delcluze et al. (2025) menerapkan *Text2Playlist* pada platform produksi Deezer (diluncurkan ke 5% pengguna premium pada Juli 2024 dan diperluas menjadi 20% pada Oktober 2024) yang mencatat 45% daftar putar hasil pembangkitan kembali didengarkan pada hari-hari berikutnya dibandingkan 27% daftar putar manual. Ketiga karya tersebut mempertegas pentingnya pemanfaatan konten audio dan konteks *mood*, tetapi belum menyelesaikan persoalan kesinambungan transisi emosi kontinu antarbatas *outro-intro*.

---

## 2.2 Penelitian Terdahulu (*State of the Art*)

Perkembangan penelitian mengenai pembangkitan daftar putar dan analisis afektif musik dirangkum pada Tabel 2.1. Pengurutan disusun secara kronologis dan tematik untuk memperlihatkan evolusi metode dari pemetaan statis menuju optimasi trajektori dinamis dan evaluasi perseptual.

<div align="center">

Tabel 2.1 Perbandingan Penelitian Terdahulu

| Peneliti (Tahun) | Metode dan Dataset | Hasil Utama | Keterbatasan |
| :--- | :--- | :--- | :--- |
| Cardoso et al. (2011) | Prototipe MOODetector berbasis antarmuka ruang Thayer 2D; dataset 194 klip musik (25 s). | Penarikan garis lintasan *mood* secara interaktif untuk mengambil lagu sesuai kurva. | Tidak memiliki metrik evaluasi kehalusan formal; dataset kecil dan mengabaikan transisi sekuensial. |
| Aljanaki et al. (2017) | Anotasi kontinu frekuensi 2 Hz pada 1.802 klip musik (45 s); dataset DEAM. | Menghasilkan standar emas korpus MIR dengan anotasi deret waktu *Valence-Arousal*. | Hanya menyediakan korpus dan model regresi ekstraksi; tidak merancang algoritma daftar putar. |
| Delbouys et al. (2018) | Fusi multimodal *deep learning* audio dan lirik pada dataset DMDD (18.644 lagu). | Peningkatan akurasi estimasi *Valence-Arousal* global melalui fitur multimodal. | Anotasi hanya berupa satu nilai rata-rata statis per lagu tanpa informasi pergeseran internal. |
| Gaur & Donnelly (2023) | *Two-Stage Pipeline*: interpolasi titik acuan KNN dan penyaringan akustik pada DMDD. | Algoritma pembangkitan daftar putar *mood-arc* terarah dengan metrik *Smoothness* dan *Evenness*. | Pencocokan titik statis mengabaikan dinamika intra-lagu dan tidak menyertakan uji dengar manusia. |
| Gaur & Donnelly (2024) | Formalisasi metrik matematis *Smoothness Index* ($\mathcal{S}$) dan *Evenness Index* ($\mathcal{E}$). | Menyediakan landasan metrik terstandarisasi untuk mengukur kehalusan transisi antartrek. | Pengujian berbasis representasi statis; skor tinggi pada rute diagonal merupakan artefak rute buatan. |
| Bontempelli et al. (2022) | Sistem rekomendasi industri *Flow Moods* pada platform Deezer berbasis radio afektif. | Pengelompokan katalog jutaan lagu ke dalam kuadran emosi berskala komersial. | Daftar putar terkunci pada satu kategori suasana hati tunggal; belum mendukung lintasan dinamis kontinu. |
| Tomasi et al. (2023) | Pembelajaran penguatan (RL) untuk kelanjutan daftar putar sekuensial pada katalog Spotify. | Agen RL mampu mengoptimalkan urutan trek sekuensial berdasarkan koherensi urutan. | Biaya pelatihan komputasi tinggi dan sulit diinterpretasikan; tidak mengikuti kurva koordinat emosi eksplisit. |
| Thomé et al. (2022) | CNN swa-supervisi berbasis *triplet loss* pada 40.000 trek audio untuk pencarian kemiripan. | Mencapai mAP genre 0,7095, *mood* 0,5087, trek 0,8490, dan skor MOS 7,8/10 dari lima produser video. | Berfokus pada pencarian segmen mirip bagi produksi video; tidak merancang urutan daftar putar *mood-arc*. |
| Daikoku et al. (2022) | Analisis keselarasan metrik kemiripan otomatis MIR terhadap penilaian perseptual 62 partisipan. | Korelasi metrik otomatis MIR terhadap *ground-truth* manusia lemah ($r < 0{,}2$); kesepakatan antarmanusia cukup/*fair* (rerata Kappa = 0,29). | Tidak merancang algoritma optimasi rute daftar putar; sebatas kajian korelasi komparatif pada sampel musik tradisional global. |
| Belaref et al. (2026) | Dekode berbasis data model sirkumpleks Russell (*Task 1*: RoBERTa + wav2vec 2.0; *Task 2*: RoBERTa-base + frasa LLM). | Urutan sirkular primer tanpa ketidaksesuaian siklik (*Task 1*) dan 75% (21/28) istilah emosi dalam $\Delta\theta < 30^\circ$ (*Task 2*). | Evaluasi terbatas pada wicara dan frasa teks sintetis LLM; belum diuji pada musik polifonik penuh. |
| Wang et al. (2025) | Model REMAST: fusi inersia emosi dan koreksi trajektori pada musik simbolik. | Mereduksi CEC 50,6% dibanding baseline TG-Muhamed ($7{,}51 \to 3{,}71$) dan meraih skor *softness* 3,79/5,00 ($p < 0{,}03$). | Diterapkan pada sintesis musik simbolik MIDI generatif; tidak langsung berlaku pada trek rekaman audio utuh. |
| Wen et al. (2026) | Audit kebocoran data pada peramalan *arousal* dinamis (PMEmo dan 1.494 lagu DEAM). | Membuktikan *full-song encoding* membocorkan konteks masa depan (selisih L2 relatif 0,350 sampai 0,445); menerapkan *song-disjoint split*. | Berfokus pada peramalan inovasi *arousal* jangka pendek; tidak merancang sistem rekomendasi daftar putar. |
| Schweiger et al. (2025) | Analisis korelasi dan inferensi kausal pada Spotify *Million Playlist Dataset* (MPD). | Memformalkan koherensi sekuensial 11 fitur; panjang daftar putar menaikkan koherensi, sedangkan suntingan dan popularitas menurunkannya. | Kajian analitis retrospektif tanpa algoritma optimasi lintasan emosi eksplisit dan tanpa data *skip rate*. |
| Zhang et al. (2025) | DSAML: atensi dua skala dan meta-pembelajaran per anotator (DEAM, PMEmo). | PDMER satu sampel; DEAM *Arousal* PCC 0,675 (CCC 0,390) dan *Valence* PCC 0,221 (CCC 0,104). | Berfokus pada prediksi kurva emosi per individu; tidak menyusun urutan daftar putar *mood arc*. |
| Wilkins et al. (2025) | Transformasi *embedding* MULE terkendali dengan pencuplikan target proksi (MTG-Jamendo). | Mencapai *Mood* P@1 0,83, *Genre* P@1 0,29, dan *Inst.* J@1 0,45 (*Mood* P@1 0,96 di korpus besar). | Terbatas pada empat kategori *mood* diskrit; belum memodelkan trajektori V-A kontinu atau batas transisi. |
| Zeng & Umrawal (2026) | Pengambilan kandidat kemiripan dan penyaringan *softmax* bidang *energy-valence* (studi buta). | Rerata skor pengguna naik dari 2,67 menjadi 3,59 pada skala 1 sampai 5 (27 pasangan, $p \approx 0{,}01$). | Sampel terbatas (6 partisipan) dan hanya memilih berdasarkan kondisi emosi sesaat, bukan lintasan kurva. |
| Dai et al. (2026) | *In-context learning* (ICL) tekstual dan multimodal LLM untuk V-A kontinu (DEAM, CH818, MER60). | Memperbaiki generalisasi lintas korpus MER60 ($R^2_V$: $-0{,}127 \to 0{,}354\text{--}0{,}427$; $R^2_A$: $0{,}660 \to 0{,}870\text{--}0{,}874$). | Evaluasi *offline* skala kecil (MER60); tidak merancang sistem pengurutan daftar putar. |
| Deldjoo et al. (2024) | Survei 55 studi rekomendasi musik berbasis konten; *onion model* 5 lapis konten musik. | Memetakan evolusi dan 6 tantangan utama termasuk *context-awareness* dan *sequence recommendation*. | Tinjauan literatur sekunder tanpa algoritma optimasi transisi emosi kontinu. |
| Tran et al. (2025) | REACTA: model memori ACT-R dan kemiripan audio untuk rekomendasi sekuensial (50.000 lagu). | Meningkatkan rekomendasi trek baru yang belum didengar ($\mathrm{NDCG}_{\mathrm{Exp}} = 3{,}30\%$ pada REACTA-P). | Berfokus pada aktivasi memori dan eksplorasi trek baru, bukan lintasan kurva V-A. |
| Delcluze et al. (2025) | *Text2Playlist*: LLM dan sistem rekomendasi produksi Deezer (5% hingga 20% pengguna premium). | Proporsi daftar putar yang kembali didengarkan mencapai 45% dibanding 27% daftar putar manual. | Diarahkan kueri teks dan tag diskrit; belum mengendalikan batas transisi emosi *outro-intro*. |
| Penelitian Ini (2026) | *Pipeline* 2 tahap (KNN dan penyelarasan trajektori) pada DEAM dengan evaluasi ganda. | Target operasional awal reduksi $\mathcal{S} \ge 15\%$ dan evaluasi uji persepsi pendengar ($p < 0{,}05$; tahap proposal, belum dieksekusi). | Uji persepsi pendengar terbatas pada klip transisi skala laboratorium ($N \ge 30$) berdurasi 30 detik. |

<small><i>Sumber: Sintesis tinjauan pustaka penelitian terdahulu (2026).</i></small>

</div>

### 2.2.1 Sintesis Kesenjangan Riset
Berdasarkan pemetaan pada Tabel 2.1, kesenjangan penelitian dirumuskan ke dalam tiga lapis. Pada lapis pertama (celah teoretis dan desain model acuan), model Gaur dan Donnelly (2023, 2024) bertumpu pada dataset DMDD yang hanya menyediakan label statis tunggal per lagu, sehingga mengabaikan trajektori dinamis *mood* pada korpus DEAM (Aljanaki et al., 2017) (analisis eksploratori mandiri pada segmen stabil detik ke-15,0 sampai ke-44,5 yang telah diperhalus menunjukkan 317 dari 1.802 klip atau 17,59% berpindah kuadran, dengan 53 klip atau 2,94% berada di luar ambang $\pm 0{,}05$ dari kedua sumbu pada awal dan akhir segmen; rerata pergeseran Euclidean lurus $\Delta = 0{,}1155$ pada seluruh 1.802 klip dan rentang dinamis *Arousal* hingga 0,5950).

Pada lapis kedua (celah metodologis dan evaluasi), penelitian REMAST (Wang et al., 2025) telah membuktikan efektivitas peredaman lonjakan transisi menggunakan inersia emosi pada komposisi simbolik MIDI generatif, namun belum pernah diadaptasi untuk kurasi rekaman audio utuh. Di samping itu, temuan Daikoku et al. (2022) ($r < 0{,}2$) menunjukkan bahwa evaluasi komputasional murni belum memadai untuk mewakili persepsi pendengar.

Pada lapis ketiga (posisi kebaruan), penelitian ini mengisi celah tersebut dengan mengintegrasikan prinsip transisi halus ke dalam representasi trajektori dinamis 2 Hz korpus DEAM melalui formulasi penalti *Boundary Jump Cost*, lalu mengujinya melalui kerangka evaluasi ganda berupa evaluasi metrik komputasional objektif dan uji persepsi pendengar.

---

## 2.3 Kerangka Pemikiran

Alur logika yang menjembatani kesenjangan literatur dengan perancangan metodologi penelitian disajikan pada Gambar 2.1. Diagram tersebut memetakan keterkaitan antara keterbatasan model acuan, bukti empiris terkini, landasan teori, arsitektur solusi dua tahap, dan evaluasi ganda yang mengonfirmasi kualitas transisi secara algoritmik maupun perseptual.

```mermaid
flowchart TD
    Masalah["Kelemahan Struktural Model Acuan (Gaur & Donnelly): pencocokan titik statis mengabaikan dinamika internal lagu (The Boundary Jump Problem) dan evaluasi murni matematis tanpa validasi dengar manusia."] --> Bukti["Bukti Empiris SOTA: 17,59% klip DEAM berpindah kuadran setelah perataan 6 frame (Delta = 0,1155 pada seluruh 1.802 klip; rentang Arousal maks. 0,5950); korelasi metrik MIR dan persepsi manusia lemah (r < 0,2); koherensi urutan krusial pada MPD Spotify; REMAST menekan CEC 50,6% dibanding TG-Muhamed."]

    Bukti --> Teori["Landasan Teoretis: ruang 2D Valence-Arousal Russell terekonstruksi pada representasi Transformer (75% istilah dalam Delta theta < 30° pada Task 2); asimetri prediksi Arousal-Valence (r = 0,809 vs 0,669); inersia afektif dan peredaman derau 2 Hz."]

    Teori --> Solusi["Solusi Usulan: Pipeline Dua Tahap Berbasis Dynamic Mood Trajectory Alignment pada Korpus DEAM (Tahap 1: KNN Waypoint Retrieval; Tahap 2: Trajectory Alignment Reranker dengan penalti Boundary Jump Cost)."]

    Solusi --> Eval["Kerangka Evaluasi Ganda: (1) Evaluasi Metrik Komputasional Objektif 540 batch run benchmark dan 180 pasangan ablasi (Smoothness, Evenness, CBJC, uji Wilcoxon); (2) Uji Persepsi Pendengar (Blind A/B Listening Test 6 pasang klip 30 detik, N >= 30, Likert 5 poin, uji Wilcoxon dan Spearman)."]

    Eval --> Luaran["Target Luaran: Sistem pembangkitan daftar putar mood-arc yang halus secara algoritmik dan tervalidasi koheren oleh pendengaran manusia."]
```

*Gambar 2.1 Kerangka Pemikiran Penelitian*

---

## Catatan Telaah & Titik Audit Aktif (Bahan `Padat-3A` & `Padat-3B`)

Daftar masalah nyata yang masih ada di naskah `chapter-2.tex` (`42475a8`) di atas:
- **`2.1.1`:** `sifatnya` (ambigu `-nya`), label `Task 2` tanpa konteks `Task 1` dan batas non-musik `belaref2026datadriven`.
- **`2.1.2`:** tambahkan substansi `wen2026leakage` (`0,350-0,445`, *song-disjoint*, CCC *response gap* `2 s`) dan `soleymani20131000songs` (`15 s` awal DEAM).
- **`2.1.3`:** `panda2023audio` sudah disitasi tapi belum ada angkanya (`85` deskriptor, *tone color* `29,4%`, MIREX `69,8%`, Q3 vs Q4); perlu tabel **Librosa vs MERT vs HuBERT**; pisahkan *Spectral Contrast/beat strength/Tonnetz* dari **15 fitur Librosa + PCA 12D** yang dikunci di Bab I Batasan #4; tambah `mcfee2015librosa`.
- **`2.1.4`:** hapus `"selalu"` dan periksa `aslinya`; tambah dukungan `schweiger2025impact` dan `montecchio2020skipping` (`MAP = 0,939` vs `0,017`).
- **`2.1.5`:** hapus `di mana`; ubah `"masih wajar (rerata Cohen's Kappa = 0,29, ... moderat)"` menjadi kategori **`cukup/fair (0,21–0,40)`**; ganti `"Sejalan dengan itu,"`; selaraskan sitasi `batch_10` (`ferrando2025likert`, `kwak2017central`, `aziz2025sample`, `peres2026effect`, `elmawazini2026spearman`, `itur2015bs1116`), status *pilot* `N = 30` + MDES, rute `Q1 ke Q2`, analisis 2 tingkat Likert, dan pembeda `MOS` komposit vs skor `7,8/10` Thomé.
- **`2.1.6`:** tambah alasan & batas KNN (`halder2024enhancing` selektif + `pedregosa2011scikit`) serta nama model ke-3 **`Random Retrieval`**; tegaskan representasi **vektor linier `outro - intro`** (bukan kurva 2 Hz penuh/DTW); pertegas cakupan `deldjoo2024content` (`<=2021`) dan `wilkins2025controllable` (*audio-only seed-to-target*); seragamkan `mood-arc` vs `mood arc`; tambah ilustrasi hipotetis *The Boundary Jump Problem*.
- **`2.2` & `Tabel 2.1`:** kelompokkan 20 studi ke **Klaster A / B / C** dengan sub-header; ganti `"MOS"` (Thomé) dan `"menurunkannya"` (Schweiger); bedakan `Linearity Smoothness` vs `Boundary Smoothness`; `2.2.1` baru menyintesis `5/20` studi (`~190 kata`) dan masih memuat `"belum pernah diadaptasi"` serta `"2 Hz"`; tambah matriks *gap* `3 x 4`.
- **`2.3` & `Gambar 2.1`:** ganti `"mengonfirmasi"`, hapus `"krusial"`, perbaiki bug **`"setelah perataan 6 frame"`** (moving average = **3 *timestamp*/1,5 s**, sedangkan **6 *timestamp*** = jendela *intro/outro*), hapus label mentah `Task 2`, dan ganti `"tervalidasi"` dengan nada proposal.
