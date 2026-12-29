---
title: "Alur Uji Coba & Pembangkitan Baseline Gaur & Donnelly (2023/2024)"
tags:
  - literatur
  - baseline
  - gaur2024
  - diagram
  - tugas-akhir
date: 2026-11-26
---

# Alur Uji Coba & Cara Baseline Dihasilkan

Dokumen ini memvisualisasikan alur *end-to-end* bagaimana baseline **Gaur & Donnelly (2023/2024)** dihasilkan dan diuji pada dataset **DEAM** di [`EXPERIMENT/Code/baseline_gaur/`](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/EXPERIMENT/Code/baseline_gaur/README.md).

> [!tip] Versi Node-Graph Interaktif (Obsidian Canvas)
> Buka **[[Alur-Uji-Coba-Baseline-Gaur.canvas]]** di Obsidian untuk tampilan *node-graph* interaktif yang dapat digeser dan diperbesar.

---

## 1. Diagram Alur Utama (Ringkas & Terbaca)

```mermaid
flowchart TD
    subgraph S1["Tahap 1: Persiapan Data & Indeks"]
        A["1. Load Dataset DEAM\n1.802 klip 45s\n[Adaptasi Lokal]"]
        B["2. GaurPreprocessor\nIQR -> Yeo-Johnson -> 12D PCA\n[Gaur Sec. 6.1-6.2, hal. 23-25]"]
        C["3. Stratified Split\nTrain 70% | Val 15% | Test 15%\n[Adaptasi Lokal]"]
        D["4. Spatial Index KD-Tree\nKoordinat unik 2D V-A\n[Gaur Sec. 6.3, hal. 26]"]
        A --> B --> C --> D
    end

    subgraph S2["Tahap 2: Pembangkitan Playlist (Algorithm 1)"]
        E["5. Input Seed & Target\nLagu awal S0, tujuan SN, K=7\n[Gaur Sec. 7 & 8.1, hal. 27, 32]"]
        F["6. Stage 1: Waypoint + KNN\nHitung ST, ambil K kandidat\n[Gaur Sec. 7.1, Eq. 5, hal. 29]"]
        G["7. Stage 2: Audio Re-Ranking\nJarak 12D PCA via PyTorch CUDA\n[Gaur Sec. 7.2, hal. 30]"]
        H{"L < N ?"}
        I["8. Playlist Baseline Selesai\nTwoStagePlaylistGenerator\n[Gaur Alg. 1, hal. 27-28]"]
        D --> E --> F --> G --> H
        H -- "Ya" --> F
        H -- "Tidak" --> I
    end

    subgraph S3["Tahap 3: Uji Coba, Metrik, & Temuan"]
        J1["9A. Single-Run Q3 ke Q1\nN=12, K=7, 3 Metrik\n[Gaur Sec. 9.1, hal. 36-37]"]
        J2["9B. Batch 540 Playlist\n6 Rute Kuadran x K x N\n[Gaur Sec. 9.1-9.4, hal. 36-44]"]
        K["10. Evaluasi Metrik\nSmoothness PCC & Evenness\n[Gaur Sec. 8.2, Eq. 6-7, hal. 33-35]"]
        L["11. Audit Intra-Song DEAM\n18,76% (338/1.802) lintas kuadran\n[Adaptasi Lokal - Gap Sec. 10.2]"]
        I --> J1 --> K
        I --> J2 --> K
        K --> L
    end
```

---

## 2. Rincian Setiap Tahap (Kartu Referensi)

> [!info] Tahap 1 — Persiapan Data & Preprocessing (`deam_loader.py`, `preprocessing.py`, `split_utils.py`, `dataset.py`)
> 1. **Load DEAM (`[Adaptasi Lokal]`):** Memuat **1.802 klip audio** (45s) dengan anotasi statis $(\bar{v}, \bar{a})$ dan dinamis 2 Hz; normalisasi $[1, 9] \to [-1, +1]$ (menggantikan DMDD/Spotify di *Gaur Sec. 5, hal. 13–22*).
> 2. **Preprocessing (`[Gaur 2023, Sec. 6.1–6.2 & §9.4]`):** Dual-mode bebas kebocoran data: `outlier_mode="kbins"` (`KBinsDiscretizer(20)` untuk `> 5.5 × IQR` dari median, dipakai pada MSD-224) atau `outlier_mode="iqr_clip"` (*IQR clipping* kontinu, dipakai pada DEAM) $\to$ `Yeo-Johnson PowerTransformer` $\to$ **12D PCA** $\to$ `MinMaxScaler [-1, 1]`.
> 3. **Stratified Split (`[Adaptasi Lokal]`):** Membagi 70% Train (**1.261**), 15% Val (**270**), 15% Test (**271**) per kuadran Q1–Q4; parameter fit hanya dari Train (anti *data leakage*).
> 4. **KD-Tree Index (`[Gaur 2023, Sec. 6.3, hal. 26]`):** `SongDatasetClass` mengindeks koordinat unik $(V, A)$ 2D.

> [!abstract] Tahap 2 — Pipeline Two-Stage KNN (`stage1_knn.py`, `stage2_selector.py`, `playlist_generator.py`)
> 5. **Input Seed & Target (`[Gaur 2023, Sec. 7 & 8.1, hal. 27, 32]`):** Tentukan lagu awal $S_0$, lagu tujuan $S_N$, panjang $N$, dan kandidat $K$ (default $K=7$).
> 6. **Stage 1 — Linear Waypoint + KNN (`[Gaur 2023, Sec. 7.1, Eq. 5, hal. 29]`):** Hitung target $S_T = S_L + \frac{S_N - S_L}{N - L}$, lalu query KD-Tree untuk mengambil $K$ kandidat terdekat.
> 7. **Stage 2 — Audio Re-Ranking CUDA (`[Gaur 2023, Sec. 7.2, hal. 30]`):** Hitung jarak fitur audio 12D PCA via PyTorch CUDA (`cosine`, `euclidean`, `manhattan`); pilih 1 lagu terdekat ke $S_L$.
> 8. **Iterasi (`[Gaur 2023, Algorithm 1, hal. 27–28]`):** Ulangi Stage 1 $\to$ Stage 2 sampai $N$ lagu tersusun.

> [!warning] Tahap 3 — Protokol Uji Coba, Metrik, & Temuan Kritis (`run_experiment.py`, `run_quadrant_experiments.py`, `metrics.py`, `analyze_intra_song_dynamics.py`)
> - **9A. Uji Single-Run (`[Gaur 2023, Sec. 8.1 & 9.1, hal. 32, 36–37]`):** Rute Q3 $\to$ Q1 ($N=12, K=7$), membandingkan Cosine vs Euclidean vs Manhattan. Output: [`metrics_comparison_deam.csv`](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/EXPERIMENT/Code/baseline_gaur/experiments/results/metrics_comparison_deam.csv).
> - **9B. Uji Batch 540 Playlist (`[Gaur 2023, Sec. 9.1–9.4, hal. 36–44]`):** 6 rute kuadran $\times$ $K \in \{5,7,15\}$ $\times$ $N \in \{5,12,19\}$ $\times$ 2 metrik $\times$ 5 trial = **540 evaluasi**. Output: [`batch_quadrant_experiments_deam.csv`](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/EXPERIMENT/Code/baseline_gaur/experiments/results/batch_quadrant_experiments_deam.csv).
> - **10. Evaluasi Metrik (`[Gaur 2023, Sec. 8.2.1–8.2.2, Eq. 6–7, hal. 33–35]`):** Smoothness PCC $\rho$ & Evenness $\text{Var}(\text{RMSE})$. *(Catatan: angka DEAM awal pra-patch Cosine `0.9781` / Euclidean `0.9876` / Manhattan `0.9762` ditahan menunggu re-run TA 2; replikasi bersih DMDD `4.500` playlist mencatat Euclidean `0.9593`, Manhattan `0.9551`, Cosine `0.9613`, Jaccard `0.9429`, Random `0.8918` — lihat [[12-Bedah-Hasil-Replikasi-Gaur-2023]].)*
> - **11. Temuan Gap (`[Adaptasi Lokal — mengisi gap Sec. 10.2, hal. 50]`):** **18,76%** (`338/1.802`) klip DEAM berpindah kuadran pada jendela valid `15,0s–44,5s` ($\Delta = 0{,}1261$, maks. `0,6004`), membuktikan baseline titik statis buta terhadap transisi *outro-intro*.

---

## 3. Tabel Pemetaan Sumber (Gaur 2023 vs Adaptasi Lokal)

| Node | Komponen di Canvas / Kode | Sumber Asli di Tesis Gaur (2023) | Keterangan |
| :--- | :--- | :--- | :--- |
| **1** | Load Dataset DEAM (`deam_loader.py`) | **Adaptasi Lokal** *(Gaur pakai DMDD/Spotify/MSD di Sec. 5, hal. 13–22)* | Mengganti DMDD dengan **DEAM** (1.802 klip, anotasi statis & 2 Hz) |
| **2** | Preprocessing: PCA 12D, Yeo-Johnson, `5.5 × IQR`, `MinMaxScaler` (`preprocessing.py`) | **Sec. 6.1–6.2, hal. 23–25** | Identik dengan pipeline Gaur (Tabel 10 hal. 23–24, `5.5 × IQR` & Yeo-Johnson hal. 24–25) |
| **3** | Stratified 4-Quadrant Split (`split_utils.py`) | **Adaptasi Lokal** *(tidak ada di Gaur 2023)* | Penguatan anti-*data leakage* (70/15/15) agar kelas kuadran Q1–Q4 seimbang |
| **4** | Spatial Index KD-Tree (`dataset.py` / `SongDatasetClass`) | **Sec. 6.3, hal. 26** | Nama kelas `SongDatasetClass` diambil langsung dari Sec. 6.3 hal. 26 |
| **5–8** | `TwoStagePlaylistGenerator`: Algorithm 1, Eq. 5 Waypoint + Stage 1 KNN + Stage 2 Audio Distance | **Sec. 7 (Algorithm 1), Sec. 7.1–7.2, hal. 27–30** | Eq. 5 Waypoint & $K=7$ di Sec. 7.1 (hal. 29); Stage 2 distance di Sec. 7.2 (hal. 30) |
| **9A–9B** | Uji Single-Run & Batch 6 Rute Kuadran (`run_experiment.py`, `run_quadrant_experiments.py`) | **Sec. 8.1 (hal. 32–33) & Sec. 9.1–9.4 (hal. 36–44)** | Variasi metrik jarak (Sec. 9.1 hal. 36), nilai $K$ (Sec. 9.3 hal. 42), panjang $N$ (Sec. 9.4 hal. 43) |
| **10** | Metrik Evaluasi: Smoothness PCC (Eq. 6) & Evenness $\text{Var}(\text{RMSE})$ (Eq. 7) | **Sec. 8.2.1–8.2.2, hal. 33–35** | Rumus Eq. 6 (hal. 33–34) & Eq. 7 (hal. 34–35) |
| **11** | Audit Dinamika Intra-Lagu 18,76% (`Eksperimen/code/analyze_intra_song.py`) | **Adaptasi Lokal** *(mengisi gap Sec. 10.2 Limitations, hal. 50)* | Bukti empiris lokal di DEAM (`338/1.802`, `15,0s–44,5s`, `0` NaN) untuk menguji limitasi titik statis Gaur |


---

## 4. Kamus Istilah Teknis & Arti Rumus (Bahasa Sederhana)

> [!note] Panduan Membaca Istilah Teknis
> - **Static-Point Matching:** Menganggap satu lagu hanya punya **satu titik mood rata-rata** $(\bar{v}, \bar{a})$, padahal di dunia nyata mood lagu bisa berubah dari awal ke akhir.
> - **IQR Discretizer (`5.5 × IQR`):** Penyaring angka fitur audio yang terlalu ekstrem (*outlier*) supaya tidak merusak perhitungan jarak.
> - **Yeo-Johnson PowerTransformer:** Pengubah skala data yang distribusinya miring (*skewed*) agar lebih rapi dan seimbang.
> - **12D PCA (*Principal Component Analysis*):** Meringkas puluhan fitur suara menjadi **12 angka inti** saja agar komputasi lebih ringan dan tidak ada fitur yang saling tumpang tindih.
> - **MinMaxScaler $[-1, 1]$:** Menyamakan rentang seluruh fitur ke skala $-1$ sampai $+1$ agar adil saat dihitung jaraknya.
> - **Stratified 4-Quadrant Split (Anti-Data Leakage):** Membagi data Latih/Validasi/Uji secara seimbang di tiap kuadran emosi (Q1–Q4), dan memastikan aturan penskalaan hanya belajar dari data Latih agar model tidak "nyontek" data Uji.
> - **KD-Tree:** Struktur indeks spasial (seperti daftar isi peta) supaya pencarian lagu terdekat jauh lebih cepat daripada mengecek satu per satu.
> - **Cosine vs Euclidean vs Manhattan:** Tiga cara mengukur kemiripan fitur suara antarlagu (berdasar arah sudut, garis lurus, atau selisih langkah per sumbu).

> [!tip] Arti Rumus Matematika
> - **Interpolasi Waypoint ($S_T = S_L + \frac{S_N - S_L}{N - L}$):** Menentukan titik mood target berikutnya dengan membagi sisa jarak dari lagu terakhir ($S_L$) ke lagu tujuan ($S_N$) secara rata sesuai sisa panjang playlist ($N - L$).
> - **Smoothness (PCC $\rho$):** Mengukur seberapa lurus deretan titik rata-rata lagu mengikuti garis lurus (mendekati $1{,}0$ = sangat lurus). *Catatan:* skor tinggi di baseline ini bersifat semu karena tidak melihat pergeseran mood di dalam lagu.
> - **Evenness ($\text{Var}(\text{RMSE})$):** Mengukur apakah jarak langkah antarlagu seragam (semakin kecil / mendekati $0$, langkahnya semakin rata).
