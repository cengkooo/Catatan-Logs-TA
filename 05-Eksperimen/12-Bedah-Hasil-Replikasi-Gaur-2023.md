---
title: "12 Bedah Hasil Replikasi Model Acuan Gaur dan Donnelly (2023)"
tags:
  - eksperimen
  - baseline
  - gaur2023
  - dmdd
  - msd
  - wandb
  - evaluasi
date: 2026-12-29
status: "VERIFIED_CLOUD_AND_LOCAL"
---

# 12. Bedah Hasil Replikasi Model Acuan Gaur dan Donnelly (2023)

## 1. Ringkasan Eksekutif

Replikasi mandiri model acuan Gaur dan Donnelly (2023, 2024) pada dataset *Deezer Mood Detection Dataset* (DMDD; Delbouys et al., 2018) serta irisan *Million Song Dataset* (MSD) Subset (Bertin-Mahieux et al., 2011) telah dieksekusi secara penuh pada lingkungan Google Colab (`Tesla T4`, commit `c51c8bb`) dan lingkungan CPU lokal (`redmibook-cpu`). Evaluasi terhadap delapan eksekusi (*run*) aktif Weights & Biases (W&B) *cloud* (setelah satu *run dummy* dihapus), luaran notebook Colab yang diarsipkan, serta berkas CSV dan JSON lokal menghasilkan tiga simpulan utama.

Pertama, distribusi statistik DMDD yang digunakan pada penelitian ini (18.644 lagu dan 2.720 titik *Valence-Arousal* unik) cocok hingga enam angka desimal terhadap Tabel 2 dan Tabel 3 tesis Gaur (2023). Kedua, enam dari tujuh pola perilaku utama yang dilaporkan Gaur (2023) berhasil direplikasi kembali, yaitu penurunan keseragaman (*evenness*) akibat metrik *Cosine* dibandingkan *p-norms*, ketiadaan perbedaan signifikan *Mood Smoothness* antar metrik tahap kedua pada uji peringkat bertanda Wilcoxon (*Wilcoxon Signed-Rank Test*), kelemahan metrik *Jaccard* pada *Audio Smoothness*, keruntuhan mode *mood-only* menjadi `1-NN` efektif, pertukaran (*trade-off*) emosi terhadap audio ketika `K` meningkat, serta keunggulan rute diagonal dibandingkan rute horizontal dan vertikal. Ketiga, replikasi penuh terhadap ruang fitur Spotify (15 fitur) dan segmen audio (52 fitur) tidak dapat dilakukan akibat pembatasan akses antarmuka API Spotify serta keterbatasan kapasitas penyimpanan untuk arsip MSD penuh (~280 GB). Temuan ini memperkuat alasan peralihan eksperimen utama penelitian ke korpus DEAM (*Database for Emotion Analysis in Music*; Aljanaki et al., 2017) beranotasi dinamis 2 Hz.

---

## 2. Audit Validitas Eksekusi W&B *Cloud* dan Lingkungan Komputasi

Proyek W&B `andryanoshevchenkolimbong-itera/TA-123140205-KNN-GAUR-DEAM` semula mencatat sembilan *run* hingga 29 Desember 2026. Setelah *run dummy* `lfbhhn5f` (CIFAR-100) dihapus beserta artefaknya pada 29 Desember 2026, tersisa **delapan *run* aktif** pada proyek tersebut. Tabel 1 memetakan seluruh riwayat *run* beserta status validitasnya agar pelacakan eksperimen dapat dipertanggungjawabkan pada saat bimbingan maupun sidang.

**Tabel 1. Audit Riwayat Sembilan Eksekusi W&B *Cloud* (8 Aktif, 1 *Dummy* Dihapus)**

| Run ID | Nama *Run* | Tanggal (UTC) | Commit / Perangkat | Tipe Pekerjaan dan Status Validitas |
| :--- | :--- | :---: | :--- | :--- |
| `lfbhhn5f` | `legendary-shadow-1` | 19 Nov 2026 | `e7112c1` / CPython 3.11.18 (tanpa GPU) | **Dihapus (*dummy*).** Sisa templat uji CIFAR-100 (`acc = 0,796302`; `loss = 0,150908`). Dihapus permanen beserta artefaknya via API W&B pada 29 Des 2026. |
| [`ogwewjyr`](https://forge.coreweave.com/wandb/andryanoshevchenkolimbong-itera/TA-123140205-KNN-GAUR-DEAM/runs/ogwewjyr) | `rose-violet-2` | 29 Des 2026 | `7c3dcdd` / `Tesla T4`, Python 3.13.18 | Pemeriksaan lingkungan (`env-check`) dari `colab_runner.ipynb`. Bukan data evaluasi. |
| [`0ispu2jl`](https://forge.coreweave.com/wandb/andryanoshevchenkolimbong-itera/TA-123140205-KNN-GAUR-DEAM/runs/0ispu2jl) | `comfy-puddle-3` | 29 Des 2026 | `7c3dcdd` / `Tesla T4`, Python 3.13.18 | **Sah.** Analisis dinamika intra-lagu korpus DEAM (`338/1.802 = 18,76%`, Artifact `deam-intra-song-stats:v0`). |
| [`vljfq95r`](https://forge.coreweave.com/wandb/andryanoshevchenkolimbong-itera/TA-123140205-KNN-GAUR-DEAM/runs/vljfq95r) | `hardy-tree-4` | 29 Des 2026 | `6c6fd3f` / `Tesla T4`, Python 3.13.18 | Pemeriksaan lingkungan (`env-check`) sebelum perbaikan `test_baseline.py`. |
| [`b8kw65za`](https://forge.coreweave.com/wandb/andryanoshevchenkolimbong-itera/TA-123140205-KNN-GAUR-DEAM/runs/b8kw65za) | `stellar-microwave-5` | 29 Des 2026 | `c51c8bb` / `Tesla T4`, Python 3.13.18 | Pemeriksaan lingkungan (`env-check`) final pada `gaur_dmdd_replication.ipynb`. |
| [`qe1ub2bn`](https://forge.coreweave.com/wandb/andryanoshevchenkolimbong-itera/TA-123140205-KNN-GAUR-DEAM/runs/qe1ub2bn) | `proud-bee-6` | 29 Des 2026 | `c51c8bb` / `Tesla T4`, Python 3.13.18 | **Sah.** `dmdd-eda`: 18.644 lagu, 2.720 titik unik, `freq_max = 1.732` (Artifact `dmdd-distribution-stats:v0`). |
| [`t74l7g2t`](https://forge.coreweave.com/wandb/andryanoshevchenkolimbong-itera/TA-123140205-KNN-GAUR-DEAM/runs/t74l7g2t) | `frosty-meadow-7` | 29 Des 2026 | `c51c8bb` / `Tesla T4`, Python 3.13.18 | **Sah.** `baseline-dmdd-single` (rute Q3 ke Q1, `N = 12`, `K = 7`, mode *mood-only*, Artifact `baseline-dmdd-single-results:v0`). |
| [`k1824nxd`](https://forge.coreweave.com/wandb/andryanoshevchenkolimbong-itera/TA-123140205-KNN-GAUR-DEAM/runs/k1824nxd) | `lucky-spaceship-8` | 29 Des 2026 | `c51c8bb` / `Tesla T4`, Python 3.13.18 | **Sah.** `baseline-dmdd-batch` (4.500 daftar putar DMDD *mood-only*, Artifact `baseline-dmdd-batch-results:v0`). |
| [`2k68s0wx`](https://forge.coreweave.com/wandb/andryanoshevchenkolimbong-itera/TA-123140205-KNN-GAUR-DEAM/runs/2k68s0wx) | `chocolate-resonance-9` | 29 Des 2026 | `c51c8bb` / `Tesla T4`, Python 3.13.18 | **Sah.** `trivial-baselines-dmdd` (360 daftar putar pembanding naif, Artifact `trivial-baselines-dmdd-results:v0`). |

*Sumber: Metadata API W&B dan keluaran sel notebook Colab yang diarsipkan pada `arsip/colab_outputs_20261229/gaur_dmdd_replication_executed_5f271af.ipynb`.*

Terdapat tiga catatan keterbukaan mengenai integritas data lintas perangkat. Pertama, perbandingan hasil antara eksekusi GPU Colab (`Tesla T4`, CUDA 13.0, Python 3.13.18, commit `c51c8bb`) dan berkas CSV CPU lokal (`redmibook-cpu`) menunjukkan selisih numerik tipis khusus pada metrik *Cosine*. Pada *run* `k1824nxd` (GPU), *Cosine* menghasilkan rata-rata *Linearity Smoothness* `0,961119` (simpangan baku `0,128777`; median `0,998342`; variansi langkah `0,000836`). Pada CSV CPU lokal, *Cosine* mencatat `0,961285` (simpangan baku `0,128072`; median `0,998317`; variansi langkah `0,000832`). Selisih tersebut memicu perbedaan nilai-$p$ uji Wilcoxon pada pasangan yang melibatkan *Cosine* (misalnya `cosine` terhadap `euclidean`: `7,803781e-36` di GPU dibandingkan `6,863188e-36` di CPU), tanpa mengubah arah signifikansi. Empat metrik lainnya (*Euclidean*, *Manhattan*, *Jaccard*, dan *Random*) identik hingga enam angka desimal. Perbedaan kecil ini berasal dari perbedaan presisi operasi bilangan pecahan (*floating-point*) saat pemutusan seri (*tie-breaking*) jarak antar koordinat identik.

Kedua, cabang eksperimen irisan DMDD dengan MSD Subset (`224` lagu dan `78` fitur) belum tercatat di W&B *cloud*. Notebook Colab melewati cabang tersebut karena berkas `millionsongsubset.zip` belum tersedia di direktori Google Drive yang terpasang (*mount*). Seluruh angka MSD-224 dalam dokumen ini bersumber dari eksekusi CPU lokal dengan berkas hasil ekstraksi `Eksperimen/src/data/processed/dmdd_msd_subset_78features.csv` (nilai hash SHA-256 `280a8414e6e0b82ca381649144f9f8a250cef6c4d1909ead97ad0d3e5f887db6`).

Ketiga, log notebook Colab melaporkan bahwa arsip hasil tersimpan pada `/content/drive/MyDrive/Tugas Akhir/03_EKSPERIMEN_DAN_METRIK/gaur_dmdd_replication`. Pengecekan awal pada `G:\My Drive\Tugas Akhir\03_EKSPERIMEN_DAN_METRIK\` maupun peramban Google Drive pengguna memastikan folder tersebut belum terbentuk dari eksekusi Colab (kemungkinan besar Colab terpasang ke akun Google berbeda atau ke direktori `/content/drive/MyDrive` lain karena Sel 5 juga gagal menemukan `deezer.zip`). Sebagai tindak lanjut pada 29 Desember 2026, seluruh keluaran lokal `Eksperimen/results/{tables,playlists,figures}` (25 berkas, 3.103.117 byte) telah disalin secara manual ke `G:\My Drive\Tugas Akhir\03_EKSPERIMEN_DAN_METRIK\gaur_dmdd_replication`. Pengujian otomatis unit (`pytest src/tests/test_baseline.py`) pada Colab mencatat `7 passed, 12 skipped, 2 warnings` dalam 2,94 detik karena korpus DEAM tidak dipasang pada runtime DMDD-only.

---

## 3. Metode dan Konfigurasi Replikasi

Replikasi dirancang untuk mengikuti alur algoritma dua tahap Gaur (2023) secara ketat tanpa mencampurkannya dengan metode trajektori dinamis usulan. Konfigurasi kode sumber yang diterapkan mencakup enam komponen berikut.

1. **Tahap 1 (`stage1_knn.py`, mode `unique_coords`).** Algoritma menelusuri `K` titik koordinat *Valence-Arousal* unik terdekat terhadap *waypoint* linear adaptif di ruang sirkumpleks Russell (1980), mengecualikan koordinat yang telah dikunjungi beserta koordinat lagu tujuan, lalu mengembalikan seluruh identitas lagu yang menempati `K` titik tersebut.
2. **Tahap 2 (`stage2_selector.py`, mode `gaur_vector`).** Vektor selisih kandidat (`cand_audio - ref_audio`) dibandingkan terhadap vektor langkah audio target `(dest_audio - ref_audio) / remaining_steps` menggunakan lima metrik, yaitu *Euclidean*, *Manhattan*, *Cosine*, *Weighted Jaccard* (dengan pergeseran non-negatif untuk domain `[-1, +1]`), dan *Random* (pemilihan acak kandidat tahap pertama).
3. **Prapemrosesan (`preprocessing.py`).** Dimensi *Valence* dan *Arousal* diskalakan secara linear ke rentang `[-1,0; +1,0]` tanpa transformasi daya (*PowerTransform*) atau diskretisasi. Fitur audio MSD diproses menggunakan diskretisasi 20 bin (`KBinsDiscretizer`) khusus pada fitur dengan simpangan pencilan melebihi 5,5 kali rentang antarkuartil (IQR) dari median, lalu direduksi menggunakan *Principal Component Analysis* (PCA) setelah pemisahan outlier (`outlier_mode = kbins`, `pca_order = after`).
4. **Matriks pengujian DMDD *mood-only*.** Pengujian meliputi 12 rute dua arah (4 diagonal, 4 horizontal, 4 vertikal), `K` dalam `{3, 7, 11, 15, 19}`, panjang daftar putar `N` dalam `{5, 12, 19}`, 5 metrik tahap kedua, dan 5 percobaan per konfigurasi, menghasilkan 4.500 daftar putar (`batch_quadrant_experiments_dmdd.csv`). Pembanding naif dieksekusi pada 360 daftar putar (`trivial_baselines_comparison_dmdd.csv`).
5. **Matriks pengujian irisan DMDD dan MSD-224.** Pengujian menggunakan 224 lagu beririsan antara DMDD dan `millionsongsubset.zip` (arsip berformat `.tar.gz` berisi 10.000 berkas HDF5) dengan 78 fitur MSD (8 fitur global, 10 agregasi *loudness* segmen, dan 60 agregasi *timbre* 12 koefisien MFCC segmen). Evaluasi meliputi 12 rute dua arah, `K` dalam `{3, 7, 11}`, `N` dalam `{5, 12}`, 5 metrik, dan 5 percobaan, menghasilkan 1.800 daftar putar (`batch_quadrant_experiments_dmdd_msd224.csv`).
6. **Metrik evaluasi.** Kelurusan diukur menggunakan rata-rata mutlak korelasi Pearson (`|PCC|`) baik pada ruang emosi (*Linearity Smoothness*) maupun ruang fitur audio (*Audio Smoothness*). Keseragaman diukur menggunakan variansi ukuran langkah Euclidean antarlagu berturutan (*Evenness Index*), dengan nilai lebih kecil menandakan jarak langkah yang lebih merata. Uji signifikansi antar metrik menggunakan uji peringkat bertanda Wilcoxon dua sisi berpasangan pada taraf nyata `0,05`.

Seluruh keluaran notebook Colab yang telah dijalankan disimpan sebagai arsip pada `arsip/colab_outputs_20261229/gaur_dmdd_replication_executed_5f271af.ipynb` (559.014 byte), sedangkan notebook aktif di `Eksperimen/src/notebooks/gaur_dmdd_replication.ipynb` telah dibersihkan menggunakan `nbstripout`.

---

## 4. Hasil Kuantitatif dan Perbandingan terhadap Tesis Gaur (2023)

### 4.1 Distribusi Dataset DMDD

Hasil analisis statistik pada berkas `Eksperimen/results/tables/dmdd_distribution_stats.json` (sejalan dengan *run* `qe1ub2bn`) membuktikan kesesuaian eksak terhadap Tabel 2 dan Tabel 3 tesis Gaur (2023), sebagaimana dirangkum pada Tabel 2.

**Tabel 2. Perbandingan Statistik Distribusi DMDD terhadap Tesis Gaur (2023)**

| Parameter Distribusi | Tesis Gaur (2023) | Replikasi Penelitian Ini | Status |
| :--- | :---: | :---: | :---: |
| Total lagu | 18.644 | 18.644 | Identik |
| Titik *Valence-Arousal* unik | 2.720 | 2.720 | Identik |
| *Valence* seluruh lagu (rerata / std / min / med / maks) | `-0,067258 / 1,057872 / -2,148097 / 0,032224 / 1,546714` | `-0,067258 / 1,057872 / -2,148097 / 0,032224 / 1,546714` | Identik (6 desimal) |
| *Arousal* seluruh lagu (rerata / std / min / med / maks) | `0,195720 / 0,960662 / -2,333604 / 0,040198 / 2,755091` | `0,195720 / 0,960662 / -2,333604 / 0,040198 / 2,755091` | Identik (6 desimal) |
| *Valence* titik unik (rerata / std / min / med / maks) | `-0,370665 / 0,798128 / -2,148097 / -0,464615 / 1,546714` | `-0,370665 / 0,798128 / -2,148097 / -0,464615 / 1,546714` | Identik (6 desimal) |
| *Arousal* titik unik (rerata / std / min / med / maks) | `0,059615 / 0,722372 / -2,333604 / -0,014126 / 2,755091` | `0,059615 / 0,722372 / -2,333604 / -0,014126 / 2,755091` | Identik (6 desimal) |
| Frekuensi lagu per titik (rerata / std / min / med / maks) | `6,854412 / 59,394308 / 1 / 1 / 1.732` | `6,854412 / 59,394308 / 1 / 1 / 1.732` | Identik (6 desimal) |
| Jumlah lagu per kuadran (Q1 / Q2 / Q3 / Q4) | `6.001 / 3.638 / 5.444 / 3.561` | `6.001 / 3.638 / 5.444 / 3.561` | Identik |
| Jumlah titik unik per kuadran (Q1 / Q2 / Q3 / Q4) | `502 / 832 / 1.047 / 339` | `502 / 832 / 1.047 / 339` | Identik |

*Sumber: Tabel 2 dan 3 tesis Gaur (2023) serta `dmdd_distribution_stats.json`.*

Distribusi tersebut memperlihatkan ketimpangan struktural pada ruang *Valence-Arousal* DMDD. Sebanyak 18.644 lagu hanya menempati 2.720 titik unik (rata-rata 6,85 lagu per titik), dengan penumpukan maksimum 1.732 lagu pada satu titik tunggal. Rasio lagu per titik unik di kuadran Q1 (`12,0x`) dan Q4 (`10,5x`) jauh lebih tinggi dibandingkan kuadran Q2 (`4,4x`) dan Q3 (`5,2x`). Kepadatan yang tidak merata tersebut menyebabkan ruang pencarian lagu di Q4 sangat jarang sehingga menyulitkan transisi halus ketika lintasan melewati kuadran tenang. Visualisasi ketimpangan ini ditampilkan pada Gambar 1 (sumber: [gaur_dmdd_quadrant_skew.png](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/results/figures/gaur_dmdd_quadrant_skew.png)).

![[assets/gaur_dmdd_quadrant_skew.png]]
*Gambar 1. Perbandingan jumlah lagu terhadap jumlah titik koordinat Valence-Arousal unik per kuadran DMDD.*

### 4.2 Performa Lima Metrik pada DMDD *Mood-Only* dan Bukti Keruntuhan `1-NN`

Tabel 3 menyajikan hasil gabungan 4.500 daftar putar pada DMDD *mood-only* (berkas CPU lokal `batch_quadrant_experiments_dmdd.csv`) beserta irisan khusus `K = 7, N = 12` yang sejajar dengan skema acuan Tabel 15 baris *Deezer* pada tesis Gaur (2023).

**Tabel 3. Ringkasan Kinerja Lima Metrik Tahap Kedua pada DMDD *Mood-Only* (`n = 4.500` Daftar Putar)**

| Metrik Tahap 2 | Rerata *Mood PCC* (Semua) | Simpangan Baku | Median *Mood PCC* | Variansi Langkah V-A | Rerata *Mood PCC* (`K=7, N=12`) | Variansi V-A (`K=7, N=12`) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| *Euclidean* | `0,959330` | `0,129667` | `0,994810` | **`0,000121`** | `0,949748` | **`0,000134`** |
| *Manhattan* | `0,955119` | `0,138006` | `0,995031` | `0,000126` | `0,943086` | `0,000142` |
| *Jaccard* | `0,942946` | `0,166420` | `0,994699` | `0,000186` | `0,933569` | `0,000167` |
| *Cosine* | `0,961285`\* | `0,128072` | `0,998317` | **`0,000832`**\* | `0,963987` | `0,000592` |
| *Random* | `0,891755` | `0,204168` | `0,980047` | `0,000580` | `0,920515` | `0,000373` |
| Acuan Gaur (2023), Tabel 15 *Deezer* (`n = 120.000`) | `0,933566` | `0,159031` | `0,990886` | `0,000311` | n/a | n/a |

*\*Pada eksekusi GPU Colab (`k1824nxd`), metrik `Cosine` mencatat rerata `0,961119`, simpangan baku `0,128777`, median `0,998342`, dan variansi `0,000836`. Sumber: `batch_quadrant_experiments_dmdd.csv` dan Tabel 15 tesis Gaur (2023).*

Angka pada Tabel 3 memperlihatkan bahwa *Cosine* meraih rerata korelasi sedikit lebih tinggi daripada *Euclidean* (`0,961285` terhadap `0,959330`), tetapi menghasilkan variansi ukuran langkah **6,9 kali lebih besar** (`0,000832` terhadap `0,000121`). Penyebabnya bersifat geometris: *Cosine* hanya mengukur kemiripan sudut vektor dan mengabaikan besar magnitudo langkah, sehingga dua lagu pada arah sudut yang hampir sama dapat dipilih walaupun jarak perpindahan koordinatnya melompat jauh. Temuan ini mengonfirmasi hasil §9.1 tesis Gaur (2023) bahwa metrik berbasis *p-norms* (*Euclidean* dan *Manhattan*) memberikan transisi lebih merata dibandingkan *Cosine*. Perbandingan visual variansi ketidakrataan disajikan pada Gambar 2 (sumber: [gaur_evenness_cosine_vs_pnorms.png](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/results/figures/gaur_evenness_cosine_vs_pnorms.png)).

![[assets/gaur_evenness_cosine_vs_pnorms.png]]
*Gambar 2. Perbandingan ketidakrataan langkah (Evenness Variance) lima metrik tahap kedua pada DMDD mood-only dan irisan DMDD dengan MSD-224.*

Uji peringkat bertanda Wilcoxon pada `batch_wilcoxon_metrics_dmdd.csv` (`N_Pairs = 900`) menunjukkan seluruh pasangan metrik memiliki perbedaan *Mood PCC* signifikan (`p < 1e-8`), kecuali pasangan `euclidean` terhadap `manhattan` (`p = 0,287747`, tidak signifikan). Pada pengujian pembanding naif (`trivial_baselines_comparison_dmdd.csv`, `n = 360`), strategi `stage1_only` memperoleh rerata *Mood PCC* `0,962787` (variansi `0,000111`), `random_stage1_neighbor` memperoleh `0,923153` (variansi `0,000424`), `valence_sorted` memperoleh `0,454981` (variansi `0,024029`), dan `random_walk` memperoleh `0,352018` (variansi `0,127138`).

Pengelompokan hasil *Euclidean* berdasarkan nilai `K` (`3, 7, 11, 15, 19`) menghasilkan nilai identik persis pada kelima tingkat `K`, yakni *Mood PCC* `0,959330` dan variansi langkah `0,000121`. Fakta ini membuktikan pernyataan Gaur (2023) pada §9.2 bahwa ketika tahap kedua hanya memanfaatkan kembali ruang fitur emosi *Deezer* tanpa fitur audio terpisah, algoritma dua tahap secara matematis runtuh menjadi `1-NN` yang selalu memilih lagu terdekat terhadap *waypoint*. Sementara itu, penambahan panjang daftar putar `N` menurunkan kelurusan secara konsisten (`N = 5`: `0,986653`; `N = 12`: `0,949748`; `N = 19`: `0,941590`).

### 4.3 Hasil Irisan DMDD dan MSD-224 (78 Fitur Audio)

Saat ruang fitur audio terpisah ditambahkan melalui irisan 224 lagu MSD Subset, perilaku algoritma bergeser dari `1-NN` menjadi kompromi antara kedekatan emosi dan kelancaran audio. Ringkasan performa 1.800 daftar putar ditampilkan pada Tabel 4.

**Tabel 4. Ringkasan Kinerja Lima Metrik Tahap Kedua pada Irisan DMDD dan MSD-224 (`n = 1.800` Daftar Putar)**

| Metrik Tahap 2 | Rerata *Mood PCC* | Median *Mood PCC* | Rerata *Audio PCC* | Variansi V-A | Variansi Audio | *Mood PCC* (`K=7, N=12`) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| *Euclidean* | `0,664590` | `0,781012` | **`0,353303`** | `0,006515` | **`0,006825`** | `0,575183` |
| *Manhattan* | `0,663765` | `0,794372` | `0,350254` | `0,006707` | `0,007327` | `0,540355` |
| *Cosine* | `0,663601` | `0,775771` | `0,346215` | `0,006554` | **`0,012844`** | `0,591087` |
| *Jaccard* | `0,661043` | `0,754746` | **`0,328128`** | `0,006945` | `0,010499` | `0,576975` |
| *Random* | `0,672509` | `0,765021` | `0,334166` | `0,006382` | `0,011154` | `0,631126` |
| Acuan Gaur (2023), Tabel 15 MSD (`n = 120.000`) | `0,873421` | `0,963398` | n/a | `0,001037` | n/a | n/a |

*Sumber: `batch_quadrant_experiments_dmdd_msd224.csv` dan Tabel 15 tesis Gaur (2023).*

Tiga pola penting muncul dari Tabel 4. Pertama, uji Wilcoxon berpasangan pada `batch_quadrant_experiments_dmdd_msd224_wilcoxon.csv` (`N_Pairs = 360`) menunjukkan seluruh 10 pasangan metrik tidak berbeda secara signifikan pada *Mood PCC* (seluruh nilai `p > 0,22`; nilai terkecil `0,223448` pada `jaccard` terhadap `random`). Meskipun rerata *Mood PCC* metrik *Random* (`0,672509`) tampak lebih tinggi daripada *Euclidean* (`0,664590`), perbedaan tersebut tidak signifikan (`p = 0,715005`) dan mencerminkan derau akibat ukuran himpunan lagu yang kecil (224 lagu) serta jumlah percobaan terbatas (5 *trial*). Temuan ini konsisten dengan Tabel 13 tesis Gaur (2023), yang menyimpulkan bahwa pemilihan metrik tahap kedua tidak mengubah kelurusan emosi secara berarti karena tahap pertama sudah membatasi kandidat di sekitar *waypoint*.

Kedua, pada ruang audio, *Euclidean* (`0,353303`; variansi `0,006825`) dan *Manhattan* (`0,350254`; variansi `0,007327`) unggul baik dari sisi kelurusan maupun keseragaman. Metrik *Cosine* kembali mencatat variansi langkah audio tertinggi (`0,012844`), sedangkan *Jaccard* menjadi metrik terlemah pada *Audio PCC* (`0,328128`). Dalam Tabel 14 tesis Gaur (2023), di antara empat metrik jarak non-acak, *Jaccard* juga menempati urutan terendah baik pada gabungan Spotify dan MSD (`0,454744`) maupun Spotify saja (`0,449793`). Perbedaan peringkat *Euclidean* dan *Manhattan* di atas *Cosine* pada data MSD-224 (dibandingkan *Cosine* yang unggul tipis di gabungan fitur pada Tabel 14 Gaur) wajar dilaporkan karena data irisan hanya mencakup ruang 78 fitur MSD pada 224 lagu.

Ketiga, efek kenaikan `K` dan `N` mengikuti arah yang persis sama dengan §9.3 dan §9.4 tesis Gaur (2023). Untuk metrik *Euclidean*, peningkatan `K` dari 3 ke 7 hingga 11 menurunkan *Mood PCC* (`0,730154 -> 0,665221 -> 0,598396`) dan memperbesar variansi V-A (`0,003628 -> 0,006941 -> 0,008977`), sembari menaikkan *Audio PCC* (`0,339918 -> 0,354389 -> 0,365603`) dan menurunkan variansi audio (`0,007719 -> 0,006387 -> 0,006369`). Penambahan panjang daftar putar dari `N = 5` ke `N = 12` menurunkan *Mood PCC* dari `0,749881` ke `0,579299` serta *Audio PCC* dari `0,439569` ke `0,267037`. Visualisasi pertukaran ini tersaji pada Gambar 3 (sumber: [gaur_msd224_k_tradeoff.png](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/results/figures/gaur_msd224_k_tradeoff.png)).

![[assets/gaur_msd224_k_tradeoff.png]]
*Gambar 3. Pertukaran (trade-off) Mood Smoothness terhadap Audio Smoothness saat K meningkat pada irisan DMDD dan MSD-224 (metrik Euclidean).*

### 4.4 Analisis Arah Lintasan pada 12 Rute Dua Arah

Perbedaan arah lintasan di ruang sirkumpleks memengaruhi skor *Linearity Smoothness* secara drastis, sebagaimana dipetakan pada Gambar 4 (sumber: [gaur_12routes_heatmap.png](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/results/figures/gaur_12routes_heatmap.png)). Pada DMDD *mood-only* (metrik *Euclidean*), rute diagonal mencapai rerata `0,997889` (variansi `0,000082`), mengungguli rute horizontal (`0,944989`; variansi `0,000170`) dan rute vertikal (`0,935114`; variansi `0,000112`). Dua rute tersulit adalah `Vertical_Q3_to_Q2` (`0,882835`) dan `Vertical_Q2_to_Q3` (`0,882860`).

![[assets/gaur_12routes_heatmap.png]]
*Gambar 4. Peta panas Mood Smoothness pada 12 rute dua arah (metrik Euclidean) untuk DMDD mood-only dan irisan DMDD dengan MSD-224.*

Pada irisan MSD-224 (metrik *Euclidean*), jurang perbedaan melebar: rute diagonal masih tinggi (`0,889167`), sedangkan rute vertikal turun ke `0,601290` dan rute horizontal jatuh ke `0,503313`. Rute terendah tetap `Vertical_Q3_to_Q2` (`0,407810`) dan `Vertical_Q2_to_Q3` (`0,448148`), sementara rute tertinggi adalah `Diagonal_Q3_to_Q1` (`0,917244`). Pola ini mengonfirmasi hasil Tabel 18 tesis Gaur (2023) pada tingkat kategori arah bahwa pengujian yang hanya mengandalkan rute diagonal buatan menghasilkan estimasi kelurusan yang terlalu optimistis dibandingkan transisi lintas kuadran non-diagonal. Namun, rute tunggal terendah berbeda: pada replikasi ini `Vertical_Q3_to_Q2` dan `Vertical_Q2_to_Q3` paling rendah (DMDD `0,8828`; MSD-224 `0,4078` sampai `0,4481`), sedangkan pada Tabel 18 tesis Gaur (`N = 1.080.000` daftar putar) pasangan `II <-> III` memiliki titik unik terbanyak (`1.770`) dan skor non-diagonal tertinggi (`0,8888` sampai `0,8897`), sementara `Horizontal I <-> II` yang terendah (`0,7946` sampai `0,7961`). Perbedaan peringkat rute tunggal ini berasal dari pergeseran titik asal `(0, 0)` akibat *min-max scaling* koordinat *Valence-Arousal* DMDD ke `[-1, +1]` pada `dmdd_loader.py` (menyusutkan jumlah titik unik `Q2` dari `832` pada tanda mentah menjadi `497`, sekaligus menaikkan `Q4` dari `339` menjadi `622`), ditambah jumlah sampel yang lebih kecil (`5` pasangan acak per konfigurasi).

---

## 5. Inspeksi Kualitatif Daftar Putar Tunggal (`Q3 -> Q1`)

Untuk memahami keluaran nyata algoritma pada skala satu daftar putar, Tabel 5 memuat seluruh 12 lagu hasil eksekusi tunggal `baseline-dmdd-single` (*run* `t74l7g2t`, metrik *Euclidean*, `K = 7`, mode *mood-only*). Versi perbaikan visual sebaran lintasan tanpa pemotongan judul dan tanpa tumpang tindih legenda tersedia pada Gambar 5 (sumber: [gaur_dmdd_traversal_plot_v2.png](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/results/figures/gaur_dmdd_traversal_plot_v2.png)). Berkas gambar asli [baseline_dmdd_traversal_plot.png](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/results/figures/baseline_dmdd_traversal_plot.png) tetap disimpan utuh sebagai artefak awal (Gambar 6).

![[assets/gaur_dmdd_traversal_plot_v2.png]]
*Gambar 5. Lintasan daftar putar tunggal baseline Gaur (2023) pada DMDD mood-only (rute Q3 ke Q1, N = 12, K = 7, versi perbaikan visual).*

![[assets/baseline_dmdd_traversal_plot.png]]
*Gambar 6. Arsip gambar asli keluaran awal (baseline_dmdd_traversal_plot.png) yang dipertahankan tanpa perubahan.*

**Tabel 5. Susunan Lagu Daftar Putar Tunggal DMDD *Mood-Only* Rute Q3 ke Q1 (`Euclidean`, `K = 7`, `N = 12`)**

| Langkah | ID Deezer | Judul Lagu | Artis | *Valence* (Skala `[-1, +1]`) | *Arousal* (Skala `[-1, +1]`) |
| :---: | :--- | :--- | :--- | :---: | :---: |
| 0 | `DZR_4311595` | *Best Of You* | Foo Fighters | `-0,6425` | `-0,2246` |
| 1 | `DZR_63849286` | *Wealthy Man* | Cat Power | `-0,5047` | `-0,1848` |
| 2 | `DZR_7898507` | *Black & Blue* | Chris Garneau | `-0,3796` | `-0,1428` |
| 3 | `DZR_2598309` | *Break Myself* | Something Corporate | `-0,2575` | `-0,1008` |
| 4 | `DZR_3310002` | *A New Life* | Pet Shop Boys | `-0,1285` | `-0,0568` |
| 5 | `DZR_13130990` | *Innocence* | Avril Lavigne | `+0,0036` | `-0,0160` |
| 6 | `DZR_7674866` | *All At Once* | The Fray | `+0,1167` | `+0,0297` |
| 7 | `DZR_3128093` | *Shiver* | Coldplay | `+0,2358` | `+0,0725` |
| 8 | `DZR_70009187` | *Misty* | Johnny Mathis | `+0,3619` | `+0,1304` |
| 9 | `DZR_1044840` | *Smell The Flowers* | Jerry Reed | `+0,5022` | `+0,1739` |
| 10 | `DZR_1987654` | *Let It Go* | The Ataris | `+0,6248` | `+0,1884` |
| 11 | `DZR_2282493` | *Mary's Song (Oh My My My)* | Taylor Swift | `+0,7430` | `+0,2500` |

*Sumber: `Eksperimen/results/playlists/baseline_euclidean_dmdd_playlist.csv` (`PCC = 0,998551`; variansi langkah `3,20e-5`; rerata panjang langkah `0,094498`).*

Daftar putar tersebut memperlihatkan secara jelas kekuatan sekaligus kelemahan struktural model acuan. Di bidang koordinat rata-rata statis, lintasan bergerak hampir membentuk garis lurus dari `(-0,6425; -0,2246)` menuju `(+0,7430; +0,2500)`. Pada kenyataan musikal, daftar putar tanpa penyaring fitur audio ini menyusun urutan lintas katalog yang kontras secara berurutan, yaitu *Shiver* (Coldplay), *Misty* (Johnny Mathis), *Smell The Flowers* (Jerry Reed), dan *Let It Go* (The Ataris), semata-mata karena jarak titik rata-ratanya berdekatan terhadap *waypoint*. Ketiadaan anotasi emosi deret waktu internal juga menghalangi pengukuran apakah segmen penutup (*outro*) lagu sebelumnya benar-benar menyambung secara emosional ke segmen pembuka (*intro*) lagu berikutnya (*The Boundary Jump Problem*).

---

## 6. Pembahasan, Keterbatasan Replikasi, dan Implikasi Penelitian

Tabel 6 merangkum tingkat keberhasilan replikasi setiap klaim utama tesis Gaur (2023) secara jujur.

**Tabel 6. Matriks Status Replikasi terhadap Klaim Tesis Gaur (2023)**

| Klaim pada Tesis Gaur (2023) | Bukti Pengujian | Status |
| :--- | :--- | :--- |
| Tabel 2 dan 3 distribusi DMDD | 18.644 lagu, 2.720 titik unik, `freq_max = 1.732`, kuadran cocok hingga 6 desimal | Tereplikasi penuh |
| §9.1 Fig. 17: *Cosine* menurunkan keseragaman | DMDD *mood-only*: variansi `Cosine` 6,9 kali lipat *Euclidean*; MSD-224: `0,012844` dibandingkan `0,006825` | Terkonfirmasi |
| §9.1 Tabel 13: metrik tahap 2 tidak mengubah *Mood PCC* | MSD-224 Wilcoxon: seluruh 10 pasangan `p > 0,22` | Terkonfirmasi |
| §9.1 Tabel 14: *Jaccard* terlemah di antara metrik non-acak pada audio | MSD-224: *Jaccard* `0,328128` dibandingkan *Euclidean* `0,353303` | Terkonfirmasi |
| §9.2 Tabel 15 baris *Deezer*: keruntuhan `1-NN` | `K = 3, 7, 11, 15, 19` identik (`0,959330`; variansi `0,000121`) | Terkonfirmasi |
| §9.3 Fig. 20 sampai 21: *trade-off* saat `K` naik | MSD-224 `K = 3 -> 7 -> 11`: *Mood* turun, *Audio* naik | Terkonfirmasi |
| §9.4 Fig. 22: penurunan kelurusan saat `N` naik | DMDD `N = 5 -> 12 -> 19` dan MSD-224 `N = 5 -> 12` turun konsisten | Terkonfirmasi |
| §9.6 Tabel 18: rute diagonal mengungguli lintas kuadran | Diagonal `0,9979` (DMDD) dan `0,8892` (MSD-224) tertinggi | Terkonfirmasi |
| Angka absolut Tabel 15 (`0,9336` *Deezer*; `0,8734` MSD) | Replikasi `K=7, N=12`: `0,9497` (DMDD) dan `0,5752` (MSD-224) | Berbeda karena faktor skala sampel |
| Fitur Spotify (15 fitur) dan segmen audio (52 fitur, §9.5) | Akses API dibatasi sejak 27 November 2024 (Spotify for Developers, 2024) | Tidak dapat direplikasi |

Empat keterbatasan faktual melatarbelakangi perbedaan angka absolut pada Tabel 6:
1. **Pembatasan akses Spotify Web API.** Titik akhir `/v1/audio-features` dan `/v1/audio-analysis` dibatasi sejak 27 November 2024 bagi aplikasi baru serta aplikasi dalam *development mode* tanpa persetujuan *extended quota* sebelumnya sehingga mengembalikan galat `403 Forbidden` dan 15 fitur Spotify beserta 52 fitur segmen tidak dapat diambil ulang (Spotify for Developers, 2024).
2. **Skala penyimpanan MSD.** Tesis Gaur (2023) mengekstraksi fitur dari arsip MSD penuh (~280 GB) yang menghasilkan 17.751 lagu irisan. Penelitian ini hanya dapat mengakses `millionsongsubset.zip` (1% MSD, 10.000 berkas HDF5) yang beririsan dengan 224 lagu DMDD. Ukuran sampel kecil tersebut menekan nilai absolut *Mood PCC* MSD-224 sekaligus memicu derau statistik (`random` tampak sedikit di atas `euclidean`, `p = 0,715`).
3. **Ketiadaan daftar 893 lagu yang dibuang.** Gaur (2023) membuang 893 lagu DMDD yang tidak memiliki pasangan URI Spotify sehingga mempertahankan 17.751 dari 18.644 lagu. Karena daftar identitas 893 lagu tersebut tidak dipublikasikan, pengujian DMDD *mood-only* pada penelitian ini mencakup seluruh 18.644 lagu.
4. **Perbedaan jumlah percobaan dan ambiguitas detail PDF.** Evaluasi tesis Gaur (2023) menjalankan 120.000 daftar putar per dataset, sedangkan replikasi ini menjalankan 4.500 daftar putar (DMDD) dan 1.800 daftar putar (MSD-224). Beberapa detail teknis yang kurang eksplisit pada naskah tesis (urutan PCA terhadap diskretisasi outlier, pergeseran non-negatif *Weighted Jaccard*, serta salah cetak penyebut `sqrt(N)` pada Persamaan 7 yang seharusnya `sqrt(D)`) ditangani melalui parameter eksplisit dan terdokumentasi di kode sumber.

Implikasi terpenting dari replikasi ini mengarah pada validitas desain penelitian utama. Pertama, dataset DMDD hanya menyimpan satu pasangan koordinat statis per lagu sehingga tidak memungkinkan evaluasi *Boundary Smoothness* maupun deteksi *The Boundary Jump Problem*. Kedua, analisis empiris pada korpus DEAM (*run* W&B `0ispu2jl`) membuktikan bahwa pada segmen stabil detik ke-15,0 sampai 44,5 (anotasi 2 Hz tanpa nilai kosong), sebanyak 338 dari 1.802 klip (18,76%) berpindah kuadran emosi internal dengan jarak pergeseran Euclidean rata-rata `0,126060` (maksimum `0,600427`). Dengan demikian, perbandingan eksperimen utama pada tahap berikutnya tepat difokuskan pada korpus DEAM menggunakan metrik lintas batas *outro-intro* serta validasi persepsi pendengar manusia (*Blind A/B Listening Test*).

---

## 7. Draf Rujukan Siap Adaptasi dan Daftar Tindak Lanjut Naskah

Paragraf berikut dapat diadaptasi langsung ke subbab verifikasi model acuan pada Bab III atau Bab IV naskah tugas akhir (`IEEE style`):

> Replikasi mandiri model acuan Gaur dan Donnelly pada dataset DMDD menghasilkan kesesuaian distribusi eksak hingga enam angka desimal terhadap Tabel 2 dan Tabel 3 rujukan asli (18.644 lagu dan 2.720 titik *Valence-Arousal* unik, dengan kepadatan maksimum 1.732 lagu pada satu titik). Pada pengujian 4.500 daftar putar mode *mood-only* (12 rute dua arah), metrik *Euclidean* (`PCC = 0,9593`; variansi langkah `0,000121`) dan *Manhattan* (`PCC = 0,9551`; variansi `0,000126`) menghasilkan transisi lebih merata dibandingkan *Cosine* (`PCC = 0,9613`; variansi `0,000832`, 6,9 kali lipat lebih tinggi), sementara kinerja *Euclidean* bersifat identik pada seluruh nilai `K` (`3` sampai `19`) sebagai konsekuensi keruntuhan ke `1-NN`. Pengujian lanjutan pada 224 lagu irisan DMDD dan MSD Subset (78 fitur audio; 1.800 daftar putar) mengonfirmasi tiga tren utama rujukan asli: ketiadaan perbedaan signifikan *Mood PCC* antar metrik tahap kedua (uji Wilcoxon, seluruh pasangan `p > 0,22`), pertukaran antara *Mood PCC* dan *Audio PCC* saat `K` meningkat dari 3 ke 11, serta dominasi kelurusan rute diagonal (`0,8892`) dibandingkan rute vertikal (`0,6013`) dan horizontal (`0,5033`). Keterbatasan akses API Spotify, ukuran arsip MSD penuh (~280 GB), dan absennya anotasi emosi internal lagu pada DMDD melandasi penggunaan korpus DEAM beranotasi dinamis 2 Hz pada eksperimen komparatif utama penelitian ini.

Daftar tindak lanjut yang dicatat untuk sinkronisasi naskah (sebagian dieksekusi pada sesi 29 Des 2026):
1. **Sinkronisasi `chapter-1.tex` (baris 17):** mengganti angka replikasi awal pra-perbaikan DEAM (`0,9894`, `0,9916`, `0,6720`, `0,7011`, `0,6930`, `0,7082`) dengan hasil replikasi mandiri DMDD/MSD-224 dan acuan Tabel 18 Gaur (2023); *re-run* penuh DEAM di `colab_runner.ipynb` dijadwalkan pada tahap implementasi TA 2 agar komparasi terhadap model usulan tetap setara (*apple-to-apple*).
2. **Sinkronisasi `chapter-3.tex` (baris 127 sampai 130 serta Tabel 3.1 dan 3.2 di baris 174 sampai 208):** memperbarui lingkungan eksperimen ke lingkungan aktual (`Tesla T4` Google Colab Python 3.13.18 dan CPU lokal `redmibook-cpu` Python 3.11.15) serta mengganti Tabel 3.1 dan 3.2 DEAM pra-patch menjadi hasil replikasi DMDD dan irisan MSD-224.
3. **Penambahan `references.bib`:** memasukkan entri `bertinmahieux2011msd` (Bertin-Mahieux et al., ISMIR 2011, DOI `10.7916/D8NZ8J07`) serta `spotify2024webapi` (pengumuman resmi pembatasan Web API Spotify, 27 Nov 2024).
4. **Pembersihan dan sinkronisasi selesai:** *run dummy* `lfbhhn5f` (`legendary-shadow-1`) telah dihapus dari W&B *cloud* (tersisa 8 *run* aktif), commit `7b458b4` telah didorong ke `origin/main` repositori `Eksperimen-TA`, dan seluruh 25 berkas keluaran `Eksperimen/results/{tables,playlists,figures}` telah disalin ke `G:\My Drive\Tugas Akhir\03_EKSPERIMEN_DAN_METRIK\gaur_dmdd_replication`.

---

## Daftar Referensi Terverifikasi

1. S. Gaur, *Mood-Dynamic Playlist: Interpolating a Path of Emotions Using a KNN Algorithm*, Honors Baccalaureate Thesis, Oregon State University, 2023.
2. S. Gaur dan P. J. Donnelly, "Generating Smooth Mood-Dynamic Playlists with Audio Features and KNN," dalam *13th International Conference on Evolutionary and Biologically Inspired Music, Sound, Art and Design (EvoMUSART)*, *LNCS*, vol. 14633, Springer, 2024, hlm. 162 sampai 178, doi: `10.1007/978-3-031-56992-0_11`.
3. R. Delbouys, R. Hennequin, F. Piccoli, J. Royo-Letelier, dan M. Moussallam, "Music Mood Detection Based on Audio and Lyrics with Deep Neural Net," dalam *19th International Society for Music Information Retrieval Conference (ISMIR)*, 2018, hlm. 370 sampai 375, doi: `10.48550/arXiv.1809.07276`.
4. A. Aljanaki, Y.-H. Yang, dan M. Soleymani, "Developing a Benchmark for Emotional Analysis of Music," *PLOS ONE*, vol. 12, no. 3, e0173392, 2017, doi: `10.1371/journal.pone.0173392`.
5. J. A. Russell, "A Circumplex Model of Affect," *Journal of Personality and Social Psychology*, vol. 39, no. 6, hlm. 1161 sampai 1178, 1980, doi: `10.1037/h0077714`.
6. T. Bertin-Mahieux, D. P. W. Ellis, B. Whitman, dan P. Lamere, "The Million Song Dataset," dalam *Proceedings of the 12th International Society for Music Information Retrieval Conference (ISMIR)*, 2011, hlm. 591 sampai 596, doi: `10.7916/D8NZ8J07`.
7. Spotify for Developers, "Introducing Some Changes to Our Web API," blog resmi Spotify for Developers, 27 November 2024, `https://developer.spotify.com/blog/2024-11-27-changes-to-the-web-api` (diakses 29 Desember 2026).
