---
title: "Draf Naskah Bab 3: Metodologi (Skenario 2 - Dual Evaluation: Objektif & User Study)"
tags:
  - draft
  - skenario-2
  - bab3
  - metodologi
  - user-study
  - deam
  - pipeline
  - unesco
status: "SYNCED WITH LATEX (42475a8)"
source_tex: "proposal-penelitian-andryano-123140205/chapters/chapter-3.tex"
source_commit: "42475a8"
date: 2027-01-01
---

> [!info] Status Sinkronisasi
> Cerminan baca langsung dari `proposal-penelitian-andryano-123140205/chapters/chapter-3.tex` pada commit **`42475a8`** (`2026-12-31`). Format sitasi diubah ke `(Penulis, Tahun)` agar nyaman dibaca di Obsidian.

# Bab III Metodologi

## 3.1 Alur Penelitian

Penelitian ini dilaksanakan melalui tujuh tahapan berurutan yang dirancang agar dapat direplikasi secara penuh, sebagaimana digambarkan pada Gambar 3.1.

```mermaid
flowchart TD
    S1["1. Studi Literatur dan Analisis Kesenjangan: kajian 64 referensi akademik (jurnal, prosiding, buku teks, dan standar), model sirkumpleks Russell (1980), model acuan Gaur dan Donnelly, serta teori transisi halus REMAST."] --> S2["2. Prapemrosesan Data DEAM dan Protokol Anti-Kebocoran: pemotongan offset 15 s, normalisasi V-A, penyaringan moving average, dan Song-Level Holdout Split."]
    S2 --> S3["3. Ekstraksi Vektor Trajektori Dinamis Internal Lagu: perhitungan vektor Delta v dan Delta a, magnitudo pergeseran, sudut polar theta, serta titik batas intro-outro."]
    S3 --> S4["4. Implementasi Pipeline Dua Tahap Modular: Tahap 1 penelusuran kandidat KNN dan Tahap 2 perankingan ulang penyelarasan trajektori dengan penalti Boundary Jump Cost."]
    S4 --> S5["5. Eksperimen Benchmark Komparatif: eksekusi 540 batch run (4 rute x 3 panjang x 3 model x 15 ulangan) membandingkan model usulan, model acuan Gaur dan Donnelly, dan seleksi acak pada empat rute resmi."]
    S5 --> S6["6. Evaluasi Metrik Komputasional Objektif: pengukuran Smoothness Index, Evenness Index, Cumulative Boundary Jump Cost, dan uji statistik Wilcoxon (p < 0,05)."]
    S6 --> S7["7. Pengujian Subjektif User Listening Study: Blind A/B Test pada 6 pasang klip transisi 30 detik (N >= 30 responden, skala Likert 5 poin, uji reliabilitas dan Wilcoxon)."]
```

*Gambar 3.1 Diagram Alir Tahapan Penelitian*

Pelaksanaan ketujuh tahapan pada Gambar 3.1 mencakup:
1. Studi literatur dan analisis kesenjangan: mengkaji landasan teoretis model sirkumpleks Russell (1980) beserta revalidasi modern Belaref et al. (2026), prinsip peredaman lonjakan transisi Wang et al. (2025), keterbatasan model acuan Gaur (2023) serta Gaur dan Donnelly (2024), dan korelasi metrik otomatis MIR terhadap persepsi manusia (Daikoku et al., 2022).
2. Prapemrosesan data dan protokol integritas: mengunduh 1.802 rekaman audio korpus DEAM (Aljanaki et al., 2017), memotong 15 detik awal, menerapkan protokol pemisahan data *Song-Level Holdout Split* (Wen et al., 2026), menormalkan koordinat ke rentang $[-1{,}0, +1{,}0]$, serta menerapkan penyaringan perata bergerak.
3. Ekstraksi vektor trajektori dinamis: menghitung pergeseran koordinat internal lagu antara segmen pembuka (*intro*) dan penutup (*outro*), mengekstrak magnitudo perpindahan, serta menentukan sudut arah orientasi emosi $\theta$ di ruang sirkumpleks.
4. Implementasi *pipeline* dua tahap: membangun modul program modular dalam bahasa Python (memanfaatkan `numpy`, `pandas`, dan `scipy` pada CPU untuk modul model usulan, dengan akselerasi opsional PyTorch CUDA pada pembanding model acuan) untuk penelusuran kandidat KNN serta penyaringan ulang terbobot berbasis *Boundary Jump Cost*.
5. Eksperimen benchmark komparatif: mengeksekusi pengujian otomatis 540 daftar putar ($4\text{ rute} \times 3\text{ panjang} \times 3\text{ model} \times 15\text{ ulangan}$) pada empat rute resmi, yaitu diagonal kontinu (Q3 ke Q1), horizontal lintas kuadran (Q1 ke Q2), vertikal relaksasi (Q1 ke Q4), dan vertikal peningkatan energi (Q4 ke Q1), terhadap model acuan dan seleksi acak.
6. Evaluasi metrik komputasional objektif: mengukur capaian *Smoothness Index* ($\mathcal{S}$), *Evenness Index* ($\mathcal{E}$), dan *Boundary Jump Cost* ($\mathcal{BJC}$), lalu menguji keberartian perbedaan performa menggunakan *Wilcoxon Signed-Rank Test*.
7. Pengujian subjektif *user listening study*: melaksanakan uji dengar buta pada skala laboratorium dengan memperdengarkan 6 pasang stimulus sambungan audio 30 detik kepada minimal 30 responden, mengevaluasi respons melalui skala Likert 5 poin, menguji reliabilitas instrumen dengan *Cronbach's Alpha*, dan menguji signifikansi preferensi dengan uji Wilcoxon.

---

## 3.2 Pengumpulan dan Prapemrosesan Data

Data primer penelitian ini menggunakan korpus terbuka DEAM (*Database for Emotion Analysis in Music*) (Aljanaki et al., 2017), yang memperluas korpus pendahulu *1000 Songs for Emotional Analysis of Music* (Soleymani et al., 2013). Dataset tersebut memuat 1.802 klip musik berformat audio MP3 (44,1 kHz) dari arsip Free Music Archive (Defferrard et al., 2017) dan Jamendo. Setiap klip dilengkapi anotasi deret waktu kontinu berfrekuensi 2 Hz (interval 500 ms) pada dimensi *Valence* dan *Arousal* yang dinilai secara urun daya oleh pendengar manusia.

Tahapan penyiapan dan prapemrosesan data dijalankan melalui empat prosedur:
1. Pemotongan *offset* pemanasan (*lead-in truncation*): sesuai protokol resmi DEAM, 15 detik pertama dari setiap klip audio diabaikan karena merupakan fase penyesuaian anotator manusia terhadap stimulus lagu. Dari total 45 detik durasi klip, segmen detik ke-15 hingga detik ke-44,5 dipertahankan, menghasilkan tepat 30 detik data representatif (60 *timestamp* telemetri per lagu pada laju 2 Hz).
2. Normalisasi ruang emosi simetris: anotasi statis DEAM (`valence_mean` dan `arousal_mean`, rentang teramati $[1{,}6, 8{,}4]$ dan $[1{,}6, 8{,}1]$ pada skala Likert $[1{,}0, 9{,}0]$) ditransformasikan secara linier ke koordinat Cartesian simetris $[-1{,}0, +1{,}0]$ melalui Persamaan (3.1) (diimplementasikan sebagai $\mathrm{clip}((x - 5{,}0)/4{,}0, -1{,}0, +1{,}0)$):
   $$v_{\mathrm{norm}} = 2 \cdot \left(\frac{v - v_{\min}}{v_{\max} - v_{\min}}\right) - 1, \quad a_{\mathrm{norm}} = 2 \cdot \left(\frac{a - a_{\min}}{a_{\max} - a_{\min}}\right) - 1 \tag{3.1}$$
   dengan $v_{\min} = a_{\min} = 1{,}0$ dan $v_{\max} = a_{\max} = 9{,}0$, sehingga titik netralitas afektif berada tepat pada $(0, 0)$. Sebaliknya, berkas anotasi dinamis 2 Hz (`valence.csv` dan `arousal.csv`) pada rilis resmi DEAM sudah berada dalam skala $[-1{,}0, +1{,}0]$ (rentang teramati pada segmen stabil detik ke-15,0 sampai ke-44,5 adalah $[-0{,}679353, 0{,}716]$ untuk *Valence* dan $[-0{,}772351, 0{,}83]$ untuk *Arousal*; tanpa nilai kosong), sehingga langsung digunakan tanpa penskalaan ulang.
3. Penyaringan derau persepsi (*noise smoothing*): untuk meredam fluktuasi mikro sesaat pada deret waktu anotasi berfrekuensi 2 Hz serta mempertimbangkan jeda waktu reaksi penilai sebesar 1 hingga 3 detik (Mariooryad & Busso, 2015), penelitian ini menerapkan *moving average filter* 1D berukuran jendela 3 *timestamp* (1,5 detik) sebagaimana dirumuskan pada Persamaan (3.2):
   $$\bar{v}_t = \frac{1}{3} \sum_{i=-1}^{1} v_{t+i}, \quad \bar{a}_t = \frac{1}{3} \sum_{i=-1}^{1} a_{t+i} \tag{3.2}$$
   Pada dua titik tepi segmen stabil ($t = 0$ dan $t = 59$), jendela perata bergerak hanya menghitung rata-rata dari dua titik yang tersedia (`min_periods=1`).
4. Protokol integritas data bebas kebocoran (*song-level holdout split*): mengadopsi audit kebocoran data Wen et al. (2026), pemisahan dataset dilakukan berbasis identitas lagu utuh (*song-disjoint*), bukan pemisahan *frame* atau jendela waktu secara acak. Wen et al. (2026) menunjukkan bahwa validasi silang acak tidak sah untuk sampel deret waktu yang saling bergantung dan bahwa pemrosesan audio lagu utuh (*full-song encoding*) membocorkan informasi pasca-*cutoff* (selisih L2 relatif 0,350 hingga 0,445 pada 10 detik sebelum batas potong). Mengacu pada manifest terstratifikasi empat kuadran emosi Russell (`split_summary.json`, `seed=42`, tanpa tumpang tindih antarhimpunan), korpus 1.802 lagu dibagi dengan rasio 70%/15%/15% menjadi himpunan latih sebesar 1.261 lagu (69,98%; untuk *fitting* parameter prapemrosesan IQR [mengacu pada tinjauan kriteria *boxplot* Tukey oleh Lin et al., 2025], Yeo-Johnson [Yeo & Johnson, 2000], PCA [Jolliffe & Cadima, 2016], dan penskalaan *MinMax*), himpunan validasi sebesar 270 lagu (14,98%; untuk penyetelan bobot $(w_{\mathrm{audio}}, w_{\mathrm{traj}}, w_{\mathrm{bjc}})$ dan hiperparameter), serta himpunan uji akhir sebesar 271 lagu (15,04%; evaluasi akhir bebas kebocoran pada tahap Tugas Akhir 2).

---

## 3.3 Perancangan Sistem/Model

Arsitektur model usulan terdiri atas dua tahapan komputasi modular yang bekerja secara berurutan.

### 3.3.1 Tahap 1: Pembangkitan Kandidat Berbasis KNN
Diberikan titik awal suasana hati $\mathbf{p}_{\mathrm{start}} = (v_s, a_s)$ pada posisi ke-0, titik akhir target $\mathbf{p}_{\mathrm{target}} = (v_t, a_t)$ pada posisi ke-$(M-1)$, dan panjang daftar putar $M$, setiap titik acuan perantara (*waypoint*) $\mathbf{w}_j$ dihitung secara adaptif dari koordinat rata-rata lagu terakhir yang terpilih $\bar{\mathbf{p}}_{L_{j-1}}$ menggunakan Persamaan (3.3):
$$\mathbf{w}_j = \bar{\mathbf{p}}_{L_{j-1}} + \frac{\mathbf{p}_{\mathrm{target}} - \bar{\mathbf{p}}_{L_{j-1}}}{M - j}, \quad \forall j \in \{1, 2, \dots, M-2\} \tag{3.3}$$
Karena lagu terakhir terpilih $L_{j-1}$ berada pada indeks $j - 1$ dan lagu tujuan pada indeks $M - 1$, sisa langkah transisi bernilai $(M - 1) - (j - 1) = M - j$ (misalnya pada $j = M - 2$, penyebut bernilai 2 sehingga $\mathbf{w}_{M-2}$ berada tepat di tengah menuju $\mathbf{p}_{\mathrm{target}}$). Untuk setiap titik acuan $\mathbf{w}_j$, algoritma *K-Nearest Neighbors* (KNN; mengacu pada tinjauan komprehensif Halder et al., 2024) menelusuri $K$ lagu kandidat terdekat ($K=20$) di ruang *Valence-Arousal* berdasarkan jarak Euclidean terhadap titik rata-rata global lagu $\bar{\mathbf{p}}_k$ sesuai Persamaan (3.4):
$$d_{\mathrm{target}}(\mathbf{w}_j, \bar{\mathbf{p}}_k) = \|\mathbf{w}_j - \bar{\mathbf{p}}_k\|_2 = \sqrt{(v_{w, j} - \bar{v}_k)^2 + (a_{w, j} - \bar{a}_k)^2} \tag{3.4}$$

### 3.3.2 Tahap 2: Dynamic Trajectory Alignment Reranker dan Penalti Boundary Jump
Pada tahap perankingan ulang, sistem mengevaluasi dinamika trajektori internal serta kontinuitas perbatasan fisik antartrek melalui empat langkah formulasi matematis.

Pertama, ekstraksi vektor trajektori internal lagu: setelah penyaringan derau *moving average*, segmen pembuka (*intro*) didefinisikan sebagai rata-rata 6 *timestamp* awal (detik ke-15,0 hingga ke-17,5) $\mathbf{p}_{\mathrm{intro}, k} = (v_{\mathrm{intro}, k}, a_{\mathrm{intro}, k})$, sedangkan segmen penutup (*outro*) didefinisikan sebagai rata-rata 6 *timestamp* akhir (detik ke-42,0 hingga ke-44,5) $\mathbf{p}_{\mathrm{outro}, k} = (v_{\mathrm{outro}, k}, a_{\mathrm{outro}, k})$. Vektor trajektori dinamis lagu $\vec{\mathbf{t}}_k$ dihitung melalui Persamaan (3.5):
$$\vec{\mathbf{t}}_k = (\Delta v_k, \Delta a_k) = (v_{\mathrm{outro}, k} - v_{\mathrm{intro}, k}, \; a_{\mathrm{outro}, k} - a_{\mathrm{intro}, k}) \tag{3.5}$$
beserta magnitudo pergeseran $\|\vec{\mathbf{t}}_k\|_2 = \sqrt{\Delta v_k^2 + \Delta a_k^2}$ dan sudut orientasi afektif polar standar $\theta_k = \mathrm{atan2}(\Delta a_k, \Delta v_k)$.

Kedua, formulasi vektor target lintasan daftar putar: vektor arah perubahan emosi yang diharapkan dari posisi lagu terakhir yang terpilih menuju target akhir daftar putar dirumuskan pada Persamaan (3.6):
$$\vec{\mathbf{u}}_j = \mathbf{p}_{\mathrm{target}} - \bar{\mathbf{p}}_{L_{j-1}} \tag{3.6}$$
Derajat keselarasan arah antara trajektori internal lagu kandidat dan arah lintasan daftar putar dihitung menggunakan kesamaan kosinus pada Persamaan (3.7):
$$\mathrm{Sim}_{\mathrm{traj}}(\vec{\mathbf{t}}_k, \vec{\mathbf{u}}_j) = \frac{\vec{\mathbf{t}}_k \cdot \vec{\mathbf{u}}_j}{\|\vec{\mathbf{t}}_k\|_2 \|\vec{\mathbf{u}}_j\|_2} \in [-1{,}0, +1{,}0] \tag{3.7}$$

Ketiga, formulasi penalti lompatan batas (*Boundary Jump Cost*): terinspirasi oleh prinsip transisi halus REMAST (Wang et al., 2025) dan penekanan pentingnya koherensi sekuensial antartrek berturutan oleh Schweiger et al. (2025), lonjakan emosi di perbatasan antara bagian penutup lagu sebelumnya $L_{j-1}$ dan bagian pembuka lagu kandidat $L_k$ dikuantifikasi melalui Persamaan (3.8):
$$\mathcal{BJC}(L_{j-1}, L_k) = \|\mathbf{p}_{\mathrm{outro}}(L_{j-1}) - \mathbf{p}_{\mathrm{intro}}(L_k)\|_2 \tag{3.8}$$

Keempat, fungsi skor komposit seleksi kandidat: skor akhir pemilihan kandidat lagu $L_k$ untuk mengisi posisi ke-$j$ dihitung melalui kombinasi linier terbobot pada Persamaan (3.9):
$$\mathrm{Score}(L_k \mid L_{j-1}) = w_{\mathrm{audio}} \, \mathrm{Sim}_{\mathrm{audio}}(L_{j-1}, L_k) + w_{\mathrm{traj}} \, \mathrm{Sim}_{\mathrm{traj}}(\vec{\mathbf{t}}_k, \vec{\mathbf{u}}_j) - w_{\mathrm{bjc}} \, \mathcal{BJC}(L_{j-1}, L_k) \tag{3.9}$$
dengan $\mathrm{Sim}_{\mathrm{audio}}(L_{j-1}, L_k) \in [-1{,}0, +1{,}0]$ menyatakan kesamaan kosinus vektor fitur akustik hasil reduksi PCA (Jolliffe & Cadima, 2016) 12 dimensi antara lagu sebelumnya dan kandidat, serta bobot kepentingan $w_{\mathrm{audio}}, w_{\mathrm{traj}}, w_{\mathrm{bjc}} \ge 0$ yang memenuhi kendala $w_{\mathrm{audio}} + w_{\mathrm{traj}} + w_{\mathrm{bjc}} = 1{,}0$ (konfigurasi dasar $w_{\mathrm{audio}} = 0{,}4$, $w_{\mathrm{traj}} = 0{,}3$, dan $w_{\mathrm{bjc}} = 0{,}3$). Kandidat dengan skor tertinggi dipilih sebagai pengisi daftar putar, sehingga lagu terpilih tetap menjaga kemiripan akustik tahap kedua model acuan, bergerak searah dengan alur lintasan, dan tersambung halus tanpa sentakan lompatan batas.

---

## 3.4 Lingkungan Eksperimen

Untuk menjamin keterulangan eksperimen (*reproducibility*), lingkungan komputasi dan perangkat lunak ditetapkan secara spesifik sebagai berikut:
1. Perangkat keras dan lingkungan *cloud* (replikasi DMDD, pembanding naif, serta EDA dinamika DEAM 2 Hz pada commit `c51c8bb`): runtime Google Colab berbasis Linux dengan GPU NVIDIA Tesla T4 (15.360 MiB VRAM, Driver 580.82.07, CUDA 13.0) sebagai lingkungan replikasi dan opsi akselerasi komputasi jarak *batch*.
2. Perangkat keras dan lingkungan lokal (`redmibook-cpu`, replikasi DMDD serta irisan DMDD dan MSD-224): prosesor Intel Core i3-1115G4 (3,00 GHz), memori utama 8 GB RAM (7,8 GB terbaca sistem), dan sistem operasi Microsoft Windows 10 (build 10.0.19045).
3. Bahasa pemrograman dan manajemen dependensi: Python 3.13.18 (`pytest` 9.2.0) pada Google Colab serta Python 3.11.15 pada lingkungan virtual lokal `ta-experiment`, dengan manajer paket `uv` untuk reproduksibilitas dependensi.
4. Pustaka komputasi terverifikasi: pada lingkungan lokal mencakup `librosa` (0.11.0; McFee et al., 2015), `scipy` (1.17.1; Virtanen et al., 2020), `scikit-learn` (1.9.1; Pedregosa et al., 2011), `numpy` (2.4.6; Harris et al., 2020), `pandas` (3.1.2; McKinney, 2010), `h5py` (3.16.0), dan `wandb` (0.32.0); pada Google Colab mencakup `wandb` (0.32.0) dengan pustaka dasar runtime Colab. Modul model usulan (`src/models/proposed_trajectory/`) diimplementasikan murni menggunakan `numpy`, `pandas`, dan `scipy` di CPU karena ukuran korpus DEAM (1.802 klip) tidak memerlukan pelatihan jaringan saraf; kerangka kerja `torch` (Paszke et al., 2019) hanya dipakai sebagai akselerasi opsional komputasi jarak *batch* pada modul pembanding (`src/models/baseline_gaur/stage2_selector.py`) di runtime GPU Google Colab (belum dipasang pada lingkungan CPU lokal).
5. Penguncian benih acak: seluruh proses stokastik dikunci menggunakan `seed=42`.
6. Struktur repositori kode sumber: modul dibangun secara terpisah pada direktori `Eksperimen/` meliputi `src/models/baseline_gaur/` (pemuat data DMDD/DEAM, ekstraktor MSD, prapemrosesan PCA/*outlier*, penelusuran KNN tahap pertama, dan selektor akustik tahap kedua model acuan), `src/models/proposed_trajectory/` (ekstraksi trajektori 2 Hz, penyelarasan trajektori, penalti $\mathcal{BJC}$, serta pembangkit daftar putar usulan), `code/` (skrip pengujian komparatif dan ablasi), `src/tests/` (uji unit sebelum sesi *code walkthrough* sidang), serta `results/` (grafik, tabel metrik, daftar putar, dan log eksperimen).

---

## 3.5 Metode Pengujian dan Evaluasi Komputasional Objektif

### 3.5.1 Metrik Evaluasi Kuantitatif Terstandarisasi
Kinerja daftar putar dievaluasi menggunakan tiga metrik kuantitatif objektif. Pertama, *Boundary Smoothness* ($\mathcal{S}$) sebagai adaptasi penelitian ini terhadap metrik kehalusan Gaur dan Donnelly (2024) (yang semula menggunakan korelasi Pearson lintas titik rata-rata lagu), untuk mengukur rata-rata jarak diskontinuitas emosi pada titik perbatasan *outro-intro* antardua trek berturutan sebagaimana dirumuskan pada Persamaan (3.10):
$$\mathcal{S} = \frac{1}{M-1} \sum_{j=1}^{M-1} \|\mathbf{p}_{\mathrm{outro}}(L_j) - \mathbf{p}_{\mathrm{intro}}(L_{j+1})\|_2 \tag{3.10}$$
Nilai $\mathcal{S}$ yang semakin kecil menunjukkan transisi antartrek yang semakin halus. Kedua, *Evenness Index* ($\mathcal{E}$) yang mengukur variansi sampel (`ddof=1`) atas jarak langkah RMSE ternormalisasi antarlagu terpilih berurutan $L_j$ dan $L_{j+1}$ (dengan $M \ge 3$; bernilai 0 untuk $M \le 2$) pada Persamaan (3.11):
$$\mathcal{E} = \frac{1}{M-2} \sum_{j=1}^{M-1} (d_j - \bar{d})^2, \quad d_j = \frac{\|\mathbf{x}_{L_{j+1}} - \mathbf{x}_{L_j}\|_2}{\sqrt{D}} \tag{3.11}$$
dengan $\bar{d} = \frac{1}{M-1}\sum_{j=1}^{M-1} d_j$, serta $\mathbf{x}_{L_j} \in \mathbb{R}^{D}$ menyatakan vektor koordinat *Valence-Arousal* $\bar{\mathbf{p}}_{L_j}$ ($D = 2$) untuk *Evenness V-A* atau vektor fitur akustik hasil reduksi PCA ($D = 12$) untuk *Evenness Audio*. Pembagian dengan $\sqrt{D}$ mengikuti maksud teks Gaur (2023) untuk menormalkan jarak langkah terhadap jumlah dimensi fitur (alih-alih salah cetak $\sqrt{N}$ pada dokumen aslinya). Pada Subbab 3.5.1, indeks lagu menggunakan penomoran berbasis satu ($L_1, \dots, L_M$, berkorespondensi dengan indeks array berbasis nol $0, \dots, M-1$ pada kode). Nilai $\mathcal{E}$ yang mendekati nol menandakan kecepatan progresi antartrek yang seragam. Ketiga, *Cumulative Boundary Jump Cost* ($\mathcal{CBJC}$) yang mengakumulasikan total penalti lompatan perbatasan di sepanjang daftar putar melalui Persamaan (3.12):
$$\mathcal{CBJC} = \sum_{j=1}^{M-1} \mathcal{BJC}(L_j, L_{j+1}) \tag{3.12}$$
Pada panjang daftar putar $M$ yang sama, $\mathcal{CBJC} = (M-1)\mathcal{S}$ merupakan kelipatan linier dari $\mathcal{S}$. Oleh karena itu, uji signifikansi statistik Wilcoxon difokuskan pada $\mathcal{S}$, sedangkan $\mathcal{CBJC}$ dilaporkan sebagai beban lonjakan kumulatif untuk membandingkan dampak lintas panjang $M$.

### 3.5.2 Skenario Pengujian Komparatif Skala Masif
Pengujian benchmark dijalankan secara otomatis pada tahap implementasi dengan membangkitkan 540 daftar putar ($4\text{ rute} \times 3\text{ panjang } M \times 3\text{ model} \times 15\text{ ulangan/seed}$) pada empat konfigurasi rute: rute diagonal kontinu (Q3 ke Q1) yang mereplikasi skenario acuan Gaur (2023), rute horizontal lintas kuadran (Q1 ke Q2) yang secara spesifik menguji rute terlemah Tabel 18 tesis Gaur (kuadran I sampai II) serta rute horizontal terendah replikasi DMDD, rute vertikal relaksasi (Q1 ke Q4), dan rute vertikal peningkatan energi (Q4 ke Q1). Setiap konfigurasi diuji pada panjang daftar putar $M \in \{5, 10, 15\}$ trek (mewakili daftar putar pendek, menengah, dan panjang; berbeda dari replikasi DMDD pada $M \in \{5, 12, 19\}$ yang mengikuti rentang tesis Gaur) dengan 15 ulangan berbenih acak tetap guna menekan variasi pasangan awal-akhir dalam korpus DEAM. Ketiga model yang dibandingkan meliputi Model Usulan (*Two-Stage KNN + Dynamic Trajectory Alignment Reranker*), Model Acuan Gaur (*Two-Stage KNN + Static-Point Matching*), dan Model Kontrol (*Random Retrieval*). Untuk menjamin perbandingan yang setara (*apple-to-apple*), Model Acuan Gaur akan dieksekusi ulang pada korpus DEAM menggunakan berkas ekstraksi fitur audio dan pemisahan *song-level holdout split* yang sama dengan Model Usulan.

### 3.5.3 Analisis Signifikansi Statistik Komputasional
Untuk membuktikan bahwa penurunan nilai *Boundary Smoothness* ($\mathcal{S}$) bukan merupakan variasi acak, dilakukan uji beda non-parametrik berpasangan *Wilcoxon Signed-Rank Test* (mengacu pada ulasan uji non-parametrik Peres, 2026) dengan taraf signifikansi $\alpha = 0{,}05$. Karena uji peringkat bertanda Wilcoxon menguji pergeseran lokasi atau median selisih berpasangan (bukan rata-rata parametrik), hipotesis nol ($H_0$) menyatakan median selisih $\mathcal{S}$ antara Model Usulan dan Model Acuan bernilai nol ($\mathrm{Med}_{\mathcal{S}, \mathrm{Usulan} - \mathrm{Gaur}} = 0$), sedangkan hipotesis alternatif ($H_1$) menyatakan Model Usulan menghasilkan nilai $\mathcal{S}$ yang lebih rendah ($\mathrm{Med}_{\mathcal{S}, \mathrm{Usulan} - \mathrm{Gaur}} < 0$). Penolakan $H_0$ ditetapkan pada $p < 0{,}05$ dan wajib disertai pelaporan ukuran efek non-parametrik ($r = z/\sqrt{N}$, *matched-pairs rank-biserial correlation* $r_c$, dan *probability of superiority* $\mathrm{PS}_{\mathrm{dep}}$ beserta aturan penanganan nilai seri sesuai Peres, 2026). Target operasional awal reduksi $\mathcal{S}$ minimal 15% dilaporkan berdampingan dengan ukuran efek tersebut. Pada uji ablasi, kriteria keberhasilan kuantitatif ialah penurunan $\mathcal{S}$ signifikan ($p < 0{,}05$) tanpa menaikkan variansi $\mathcal{E}$ secara signifikan; apabila tidak tercapai, hasil negatif tetap dilaporkan sebagai batas efektivitas metode (Subbab 3.7).

### 3.5.4 Verifikasi Replikasi Model Acuan pada DMDD dan MSD Subset
Sebagai pembuktian kelayakan teknis sebelum eksperimen komparatif utama pada korpus DEAM di tahap implementasi, algoritma dua tahap Gaur (2023) serta Gaur dan Donnelly (2024) telah direplikasi secara mandiri pada dataset aslinya, yaitu DMDD (Delbouys et al., 2018) (18.644 lagu, 2.720 titik *Valence-Arousal* unik yang cocok hingga enam angka desimal terhadap Tabel 2 dan Tabel 3 tesis Gaur, 2023) serta irisan DMDD dengan *Million Song Dataset* (MSD) Subset (Bertin-Mahieux et al., 2011) (224 lagu dan 78 fitur audio). Ringkasan hasil replikasi DMDD mode *mood-only* (4.500 daftar putar, 12 rute dua arah, $K \in \{3, 7, 11, 15, 19\}$, $M \in \{5, 12, 19\}$, 5 ulangan) disajikan berdampingan dengan acuan Tabel 15 baris *Deezer* tesis Gaur (2023) pada Tabel 3.1.

<div align="center">

Tabel 3.1 Hasil Replikasi Model Acuan pada DMDD Mood-Only ($n = 4.500$)

| Metrik Tahap 2 | Rerata PCC | Std PCC | Median PCC | Variansi V-A |
| :--- | :---: | :---: | :---: | :---: |
| Euclidean | 0,959330 | 0,129667 | 0,994810 | 0,000121 |
| Manhattan | 0,955119 | 0,138006 | 0,995031 | 0,000126 |
| Jaccard | 0,942946 | 0,166420 | 0,994699 | 0,000186 |
| Cosine | 0,961285 | 0,128072 | 0,998317 | 0,000832 |
| Random | 0,891755 | 0,204168 | 0,980047 | 0,000580 |
| Acuan Gaur (2023) ($n = 120.000$) | 0,933566 | 0,159031 | 0,990886 | 0,000311 |

<small><i>Sumber: Berkas `batch_quadrant_experiments_dmdd.csv` replikasi lokal CPU (2026) dan Tabel 15 baris Deezer tesis Gaur (2023). Pada eksekusi GPU Colab, metrik Cosine mencatat rerata 0,961119 dan variansi 0,000836 akibat selisih presisi floating-point saat pemutusan seri.</i></small>

</div>

Tabel 3.1 memperlihatkan dua perilaku utama rujukan asli: metrik *Cosine* menghasilkan variansi ukuran langkah hampir tujuh kali lipat lebih besar dibandingkan *Euclidean* (0,000832 terhadap 0,000121) karena mengabaikan magnitudo langkah, sedangkan seluruh tingkat nilai $K$ (3 hingga 19) pada *Euclidean* menghasilkan nilai identik (0,959330) akibat keruntuhan mode *mood-only* menjadi 1-NN efektif. Selanjutnya, 15 fitur Spotify dan 52 fitur segmen audio tidak dapat diambil ulang karena Spotify membatasi titik akhir `/v1/audio-features` dan `/v1/audio-analysis` sejak 27 November 2024 bagi aplikasi baru serta mode pengembangan tanpa persetujuan kuota diperpanjang sebelumnya (Spotify for Developers, 2024). Pengujian dengan fitur audio terpisah karena itu dilakukan menggunakan irisan 224 lagu DMDD dan MSD Subset (78 fitur; 1.800 daftar putar, $K \in \{3, 7, 11\}$, $M \in \{5, 12\}$, 5 ulangan), sebagaimana dirangkum pada Tabel 3.2.

<div align="center">

Tabel 3.2 Hasil Replikasi pada Irisan DMDD dan MSD-224 ($n = 1.800$)

| Metrik Tahap 2 | Mood PCC | Audio PCC | Variansi V-A | Variansi Audio |
| :--- | :---: | :---: | :---: | :---: |
| Euclidean | 0,664590 | 0,353303 | 0,006515 | 0,006825 |
| Manhattan | 0,663765 | 0,350254 | 0,006707 | 0,007327 |
| Cosine | 0,663601 | 0,346215 | 0,006554 | 0,012844 |
| Jaccard | 0,661043 | 0,328128 | 0,006945 | 0,010499 |
| Random | 0,672509 | 0,334166 | 0,006382 | 0,011154 |
| Acuan Gaur (2023) MSD ($n = 120.000$) | 0,873421 | -- | 0,001037 | -- |

<small><i>Sumber: Berkas `batch_quadrant_experiments_dmdd_msd224.csv` replikasi lokal CPU (2026) dan Tabel 15 baris MSD tesis Gaur (2023).</i></small>

</div>

Pada Tabel 3.2, uji peringkat bertanda Wilcoxon berpasangan ($N = 360$) mengonfirmasi ketiadaan perbedaan signifikan *Mood PCC* antar seluruh sepuluh pasangan metrik ($p > 0{,}22$), sedangkan *Jaccard* mencatat *Audio PCC* terendah (0,328128) dan *Cosine* mencatat variansi langkah audio tertinggi (0,012844). Perbedaan angka absolut *Mood PCC* terhadap Tabel 15 Gaur (0,6646 dibandingkan 0,8734) wajar terjadi akibat ukuran irisan MSD Subset yang jauh lebih kecil (224 dibandingkan 17.751 lagu dari arsip penuh $\sim$280 GB) serta 5 ulangan acak per konfigurasi dibandingkan 120.000 daftar putar. Analisis arah lintasan 12 rute (metrik *Euclidean*) turut mengonfirmasi hierarki Tabel 18 tesis Gaur (2023) bahwa rute diagonal menghasilkan kelurusan paling tinggi (0,9979 pada DMDD; 0,8892 pada MSD-224) dibandingkan kategori vertikal (0,9351; 0,6013) dan horizontal (0,9450; 0,5033). Sebagai catatan transparansi, rute tunggal terendah pada replikasi ini adalah *Vertical* Q3 ke Q2 dan Q2 ke Q3 (DMDD 0,8828; MSD-224 0,4078 sampai 0,4481), berbeda dari Tabel 18 tesis Gaur yang menempatkan pasangan II sampai III sebagai non-diagonal tertinggi (0,8888 sampai 0,8897; 1.770 titik unik) dan *Horizontal* I sampai II sebagai terendah (0,7946 sampai 0,7961); perbedaan ini dipicu pergeseran titik asal $(0,0)$ akibat *min-max scaling* koordinat DMDD ke $[-1, +1]$ (titik unik Q2 menyusut dari 832 menjadi 497, sedangkan Q4 naik dari 339 menjadi 622) serta jumlah ulangan acak yang terbatas. Seluruh keterbatasan DMDD/MSD tersebut serta absennya anotasi emosi dinamis internal lagu melandasi pelaksanaan pengujian komparatif utama model acuan melawan model usulan secara setara pada korpus DEAM di tahap implementasi Tugas Akhir 2.

### 3.5.5 Desain Uji Ablasi (*Trajectory Filter ON vs OFF*)
Untuk membuktikan bahwa perbaikan kelancaran transisi ($\mathcal{S}$) dan penurunan akumulasi penalti ($\mathcal{CBJC}$) berasal secara kausal dari komponen penyelarasan trajektori dinamis, penelitian ini menerapkan uji ablasi terkontrol (*ablation study*) sebagaimana diformalkan oleh Meyes et al. (2019) dan dipraktikkan pada arsitektur *playlist continuation* dua tahap oleh Bendada et al. (2023). Pengujian ablasi membandingkan dua konfigurasi identik pada 180 pasangan konfigurasi (360 total eksekusi: $4\text{ rute} \times 3\text{ panjang } M \times 15\text{ ulangan} \times 2\text{ konfigurasi}$) dengan *seed*, korpus DEAM, dan himpunan kandidat Tahap 1 yang sama ($K = 20$):
1. **Konfigurasi *Trajectory Filter OFF* (`trajectory_filter=False`, mode `gaur_vector`):** Tahap kedua menggunakan selektor vektor langkah model acuan Gaur dan Donnelly (Gaur, 2023) (`stage2_mode="gaur_vector"`, metrik *cosine*) yang membandingkan vektor perubahan akustik kandidat $(\mathbf{a}_{\mathrm{cand}} - \mathbf{a}_{\mathrm{last}})$ terhadap vektor langkah target $(\mathbf{a}_{\mathrm{dest}} - \mathbf{a}_{\mathrm{last}}) / (M - j)$, tanpa penyelarasan arah trajektori $\mathrm{Sim}_{\mathrm{traj}}$ dan tanpa penalti $\mathcal{BJC}$. Konfigurasi ini berbeda dari sekadar menyetel $w_{\mathrm{traj}} = w_{\mathrm{bjc}} = 0$ dan $w_{\mathrm{audio}} = 1{,}0$ pada Persamaan (3.9), karena Persamaan (3.9) menghitung kesamaan kosinus langsung terhadap $\mathbf{a}_{\mathrm{last}}$ (mode `static_last`). Sebagai catatan perbandingan, metrik *cosine* dipertahankan agar sepadan dengan suku akustik model usulan; default metrik *baseline* murni pada `TwoStagePlaylistGenerator` adalah *euclidean*.
2. **Konfigurasi *Trajectory Filter ON* (`trajectory_filter=True`, $w_{\mathrm{traj}} > 0$ atau $w_{\mathrm{bjc}} > 0$):** *Pipeline* lengkap berbasis Persamaan (3.9) dengan penyelarasan vektor *outro-intro* serta penalti $\mathcal{BJC}$.

Selisih skor $\mathcal{S}$, $\mathcal{E}$, dan $\mathcal{CBJC}$ antara kedua konfigurasi diuji signifikansinya menggunakan *Wilcoxon Signed-Rank Test* ($\alpha = 0{,}05$) guna mengisolasi kontribusi riil modul trajektori terhadap kinerja keseluruhan sistem.

---

## 3.6 Desain Protokol Pengujian Subjektif (*User Listening Study*)

Untuk memvalidasi keselarasan metrik komputasional dengan persepsi pendengar manusia, penelitian ini merancang protokol pengujian persepsi subjektif pada tahap proposal dan mengeksekusinya pada tahap implementasi.

### 3.6.1 Desain Eksperimen Blind A/B Listening Test
Pengujian menggunakan metode *blind A/B test* yang mengadaptasi prinsip penilaian audio subjektif terkontrol ITU-R BS.1116-3 (ITU-R, 2015). Partisipan diperdengarkan dua versi sambungan audio untuk pasangan lagu yang sama tanpa mengetahui algoritma penghasilnya: Versi A (Model Usulan berbasis *Dynamic Trajectory Alignment*) dan Versi B (Model Acuan berbasis *Static-Point Matching*). Untuk mencegah bias konfirmasi dan efek urutan, urutan pemutaran Versi A dan Versi B diacak secara seimbang (*counterbalanced randomized presentation*).

### 3.6.2 Desain Stimulus Audio Terisolasi
Mendengarkan daftar putar penuh berdurasi puluhan menit rentan memicu kelelahan pendengar dan bias selera genre atau lirik. Stimulus uji difokuskan tepat pada titik pergantian lagu berdurasi total 30 detik sesuai Persamaan (3.13):
$$\text{Stimulus} = [\text{Audio } L_j\text{ (15 s outro)}] + [\text{Audio } L_{j+1}\text{ (15 s intro)}] \tag{3.13}$$
Sebanyak 6 pasang stimulus terisolasi dipilih untuk mewakili tiga skenario rute perpindahan emosi: pasangan 1 dan 2 pada rute diagonal kontinu (Q3 ke Q1), pasangan 3 dan 4 pada rute vertikal relaksasi (Q1 ke Q4), serta pasangan 5 dan 6 pada rute vertikal peningkatan energi (Q4 ke Q1). Rute horizontal (Q1 ke Q2) dievaluasi secara penuh pada pengujian komputasional dan belum dimasukkan ke stimulus uji dengar agar durasi sesi tetap berada dalam batas 15 hingga 20 menit guna mencegah kelelahan pendengar.

### 3.6.3 Partisipan dan Kriteria Sampling
Pengujian melibatkan minimal $N = 30$ responden sebagai ambang praktis awal Teorema Limit Pusat (Kwak & Kim, 2017); karena ukuran sampel tersebut belum selalu menjamin normalitas pada data ordinal yang miring (Aziz et al., 2025), analisis inferensial tetap menggunakan uji non-parametrik Wilcoxon (Subbab 3.6.5). Sebagai analisis sensitivitas kekuatan statistik awal ($\alpha = 0{,}05$, *power* 0,80, efisiensi asimtotik relatif Wilcoxon $\mathrm{ARE} = 3/\pi \approx 0{,}955$), jumlah $N = 30$ dapat mendeteksi ukuran efek minimal sekitar $d_z \approx 0{,}465$ (satu arah; sekitar $N = 26$ untuk $d_z = 0{,}50$) atau $d_z \approx 0{,}523$ (dua arah; sekitar $N = 33$ untuk $d_z = 0{,}50$), serta korelasi peringkat Spearman $|r_s| \approx 0{,}445$ (satu arah) atau $|r_s| \approx 0{,}492$ (dua arah); perhitungan ini akan diverifikasi ulang menggunakan G*Power sebelum pengambilan data responden pada tahap Tugas Akhir 2 sesuai anjuran Peres (2026). Adapun 6 pasang stimulus berdurasi 30 detik menghasilkan total audio murni sekitar 6 menit ($6 \times 2 \times 30$ detik), sehingga keseluruhan sesi beserta pembacaan instruksi dan pengisian kuesioner berlangsung sekitar 15 sampai 20 menit guna mencegah kelelahan pendengar. Pemilihan sampel menggunakan teknik *purposive sampling* dengan kriteria inklusi: mahasiswa atau dewasa muda berusia 19 hingga 25 tahun, memiliki fungsi pendengaran normal tanpa gangguan psikoakustik, serta merupakan pendengar aktif layanan penyiaran musik digital minimal 1 jam per hari. Pengujian dilaksanakan di ruang laboratorium tenang menggunakan penyuara telinga tertutup terstandarisasi pada tingkat kekerasan suara nyaman 65 hingga 70 dB SPL (di bawah batas paparan dengar aman 75 sampai 80 dBA per 40 jam/minggu menurut WHO-ITU H.870 [WHO & ITU, 2022] dan disetarakan *loudness*-nya mengikuti prinsip *headphone reproduction* ITU-R BS.1116-3 [ITU-R, 2015]).

### 3.6.4 Instrumen Kuesioner Skala Likert 5 Poin
Setelah mendengarkan setiap pasangan klip (Versi A dan Versi B), partisipan mengisi kuesioner skala Likert 5 poin (mengacu pada panduan praktis Ferrando et al., 2025) yang menilai tiga parameter persepsi:
1. Kehalusan transisi (*transition smoothness*): mengukur seberapa halus pergantian dari lagu pertama ke lagu kedua terdengar (1 = sangat kasar/tersentak, 5 = sangat halus dan mengalir).
2. Kontinuitas energi dan akustik (*acoustic and energy continuity*): mengukur kesinambungan energi ritme dan tempo saat musik berpindah antartrek (1 = melompat drastis, 5 = menyatu tanpa sentakan).
3. Kealamian emosi (*emotional naturalness*): mengukur kewajaran pergeseran suasana hati dari lagu pertama ke lagu kedua (1 = sangat janggal, 5 = sangat alami dan harmonis).

### 3.6.5 Uji Reliabilitas dan Analisis Inferensial Statistik
Data ordinal kuesioner dianalisis pada dua tingkat, yaitu terpisah untuk masing-masing dari tiga dimensi persepsi serta sebagai skor komposit rata-rata *Mean Opinion Score* (MOS) per pasangan kondisi dan responden, melalui tiga tahapan statistik. Pertama, uji reliabilitas instrumen menggunakan koefisien *Cronbach's Alpha* pada Persamaan (3.14), dengan ambang operasional eksploratif $\alpha \ge 0{,}70$; jumlah dan persentase sel respons yang hilang wajib dilaporkan serta diaudit batas identifikasinya mengacu pada Ji et al. (2026) (dengan pencegahan data kosong sejak perancangan formulir):
$$\alpha = \frac{K}{K-1} \left(1 - \frac{\sum \sigma_i^2}{\sigma_t^2}\right) \ge 0{,}70 \tag{3.14}$$
Kedua, uji beda perseptual menggunakan *Wilcoxon Signed-Rank Test* berpasangan ($\alpha = 0{,}05$) dengan hipotesis nol $H_0: \mathrm{Med}_{\mathrm{MOS}, \mathrm{Usulan} - \mathrm{Gaur}} = 0$ dan hipotesis alternatif satu arah $H_1: \mathrm{Med}_{\mathrm{MOS}, \mathrm{Usulan} - \mathrm{Gaur}} > 0$ (model usulan dinilai lebih nyaman daripada model acuan), disertai pelaporan ukuran efek non-parametrik menurut Peres (2026). Ketiga, analisis korelasi metrik dengan persepsi menggunakan koefisien korelasi peringkat Spearman ($r_s$; mengacu pada protokol enam langkah dan interval kepercayaan bootstrap 95% Elmawazini et al., 2026) pada Persamaan (3.15) untuk menguji keselarasan antara $\mathcal{S}$ serta $\mathcal{BJC}$ dengan nilai MOS manusia ($H_0: \rho_s = 0$ melawan $H_1: \rho_s < 0$, karena nilai $\mathcal{S}$ dan $\mathcal{BJC}$ yang lebih kecil menandakan transisi lebih halus):
$$r_s = 1 - \frac{6 \sum d_i^2}{n(n^2 - 1)} \tag{3.15}$$
Untuk memudahkan pelaporan arah dan kekuatan hubungan $|r_s|$ sebagaimana dirujuk pada Bab I, digunakan kategori heuristik berikut: sangat lemah ($|r_s| < 0{,}20$), lemah ($0{,}20 \le |r_s| < 0{,}40$), sedang ($0{,}40 \le |r_s| < 0{,}60$), kuat ($0{,}60 \le |r_s| < 0{,}80$), dan sangat kuat ($|r_s| \ge 0{,}80$). Mengingat peringatan Peres (2026) bahwa batas label besaran efek bersifat heuristik, penafsiran utama bertumpu pada nilai $r_s$, $p$-value, dan interval kepercayaan bootstrap 95%.

### 3.6.6 Kepatuhan Etika Penelitian dan Kerahasiaan Data
Pelaksanaan pengujian pengguna mematuhi dua prinsip etika penelitian. Pertama, setiap responden menerima penjelasan tertulis mengenai tujuan, durasi pengujian (15 hingga 20 menit), dan ketiadaan risiko fisiologis sebelum menandatangani lembar persetujuan sadar (*informed consent*) secara sukarela. Kedua, seluruh data demografi dan penilaian responden dianonimkan menggunakan kode unik (misal R01 hingga R30) tanpa mempublikasikan informasi identitas pribadi sesuai amanat Undang-Undang Republik Indonesia Nomor 27 Tahun 2022 tentang Pelindungan Data Pribadi (Republik Indonesia, 2022).

---

## 3.7 Validitas Penelitian dan Keterbatasan Data

Untuk menjaga akurasi interpretasi hasil eksperimen, ancaman terhadap validitas penelitian (*threats to validity*) diidentifikasi ke dalam tiga kategori:
1. **Validitas Internal (*Internal Validity*):** Kinerja *pipeline* dipengaruhi oleh pemilihan *hyperparameter* seperti jumlah tetangga $k$, bobot komposit $(w_{\mathrm{audio}}, w_{\mathrm{traj}}, w_{\mathrm{bjc}})$, dan ukuran jendela *smoothing* pada deret waktu 2 Hz. Risiko kebocoran evaluasi dikendalikan melalui pemisahan *song-level holdout split*, penguncian *random seed*, serta uji ablasi (*Trajectory Filter ON vs OFF*).
2. **Validitas Eksternal (*External Validity*):** Korpus DEAM memiliki jumlah lagu terbatas (1.802 klip) dengan durasi potongan pendek 45 detik (30 detik segmen stabil) serta label yang berasal dari anotasi *crowd* sehingga berpotensi mengandung bias subjektivitas dan individualitas anotator (Yang et al., 2007) maupun ketidakseimbangan genre. Dengan demikian, generalisasi hasil penelitian dibatasi pada segmen audio berdurasi 30 detik dalam korpus DEAM dan belum mencakup lagu utuh berdurasi penuh pada katalog layanan komersial.
3. **Manajemen Risiko dan Rencana Cadangan (*Fallback Plan*):** Apabila penyelarasan trajektori tidak menghasilkan peningkatan yang signifikan secara statistik pada seluruh konfigurasi rute secara merata, fokus analisis dialihkan pada evaluasi diagnostik per kuadran emosi serta pembuktian empiris kegagalan artefak korelasi titik statis (*Linearity Smoothness* PCC) pada rute lintas kuadran.

---

## Catatan Telaah Cepat (Bab III)
- **Status:** `chapter-3.tex` sudah memuat seluruh sinkronisasi lintas bab `42475a8` (pembagian `70/15/15`, CPU vs PyTorch opsional CUDA, `Tabel 3.1` DMDD & `Tabel 3.2` MSD-224, `180 pasangan / 360 eksekusi` ablasi, sensitivitas *power* `N = 30`, 2 tingkat Likert, `batch_10`, dan *Fallback Plan*).
- **Satu detail kecil untuk dicek saat `Padat-4`:** di kalimat pengantar Subbab 3.7 masih tertulis *"ke dalam dua kategori:"* padahal daftarnya kini berisi **3 butir** (Internal, Eksternal, Manajemen Risiko/*Fallback Plan*) — di Markdown di atas sudah ditulis *"tiga kategori:"* supaya rapi saat ditelaah.
