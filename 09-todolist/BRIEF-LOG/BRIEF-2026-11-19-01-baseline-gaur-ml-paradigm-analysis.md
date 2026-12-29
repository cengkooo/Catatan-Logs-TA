---
title: "Analisis Paradigma Komputasi Baseline Shaurya Gaur (2020 / 2023)"
type: brief-log
date: 2026-11-19
time_wib: "17:20"
status: analysis
category: riset-baseline
topic: "Analisis Baseline Gaur & Taksonomi TA"
conversation_id: 65c74f6d-fb7e-4835-968d-67954c603f26
source_artifact: "65c74f6d-fb7e-4835-968d-67954c603f26/baseline_gaur_ml_paradigm_analysis.md"
daily_log: "[[2026-11-19]]"
paired_artifacts:
  - "[[PLAN-2026-11-19-01-plan-knn-role-in-gaur]]"
  - "[[PLAN-2026-11-19-02-plan-baseline-gaur-thesis-role]]"
  - "[[PLAN-2026-11-19-03-plan-academic-taxonomy-of-thesis]]"
  - "[[PLAN-2026-11-19-04-plan-obsidian-terminology-audit]]"
related_todolist:
  - "[[06-Task-Baseline-KNN-Gaur]]"
related_folders:
  - "EXPERIMENT/"
  - "EXPERIMENT/Code/"
related_files:
  - "EXPERIMENT/Code/baseline_gaur"
tags:
  - todolist
  - brief-log
  - riset-baseline
  - status/analysis
---

> [!success] Metadata Brief / Walkthrough & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-11-19, 17:20 WIB
> - **Topik Sesi:** Analisis Baseline Gaur & Taksonomi TA
> - **Status:** Analisis / Kajian (analysis)
> - **Sumber Artefak:** `65c74f6d-fb7e-4835-968d-67954c603f26/baseline_gaur_ml_paradigm_analysis.md`
> - **Log Harian:** Daily Log: [[2026-11-19]]
> - **Pasangan Plan:** [[PLAN-2026-11-19-01-plan-knn-role-in-gaur]], [[PLAN-2026-11-19-02-plan-baseline-gaur-thesis-role]], [[PLAN-2026-11-19-03-plan-academic-taxonomy-of-thesis]], [[PLAN-2026-11-19-04-plan-obsidian-terminology-audit]]
> - **Catatan 09-todolist Terkait:** [[06-Task-Baseline-KNN-Gaur]]
> - **Folder Terkait:** `EXPERIMENT/`, `EXPERIMENT/Code/`
> - **Berkas Terkait:** `EXPERIMENT/Code/baseline_gaur`
> - **Navigasi:** [[00-Index-BRIEF-LOG]] | [[00-Index-PLAN]] | [[00-Index-Todolist]]

---

# Analisis Paradigma Komputasi Baseline Shaurya Gaur (2020 / 2023)

Dokumen ini memberikan klarifikasi teknis dan arsitektur formal mengenai kode di `EXPERIMENT/Code/baseline_gaur`, menjawab pertanyaan apakah sistem ini melakukan **Training Machine Learning** atau bukan, serta bagaimana posisi ilmiahnya dalam konteks naskah Tugas Akhir Informatika ITERA.

---

## 🎯 Ringkasan Eksekutif & Jawaban Definitif

> [!IMPORTANT]
> **JAWABAN SINGKAT:** **BUKAN TRAINING MACHINE LEARNING PARAMETRIK.**
> 
> Repositori `baseline_gaur` **TIDAK** melatih model (*no neural network training*), tidak memiliki fungsi *loss*, tidak memiliki *optimizer* (seperti Adam/SGD), tidak melakukan *backpropagation* (`loss.backward()`), dan tidak menghasilkan *weights/checkpoint* (`.pt`, `.pth`, `.h5`).

Secara taksonomi ilmu komputer dan *Music Information Retrieval* (MIR), algoritma Shaurya Gaur (2020 / 2023) adalah:
1. **Algoritma Heuristik Penelusuran Ruang Spasial Berbasis Dua Tahap (*Two-Stage Greedy Spatial Retrieval & Re-ranking*)**.
2. Menggunakan paradigma **Instance-Based / Lazy Learning** (hanya struktur data indeksasi KD-Tree), bukan *Eager Learning*.
3. Akselerasi **PyTorch CUDA (RTX 3070 Ti)** di modul `stage2_selector.py` murni berfungsi sebagai **percepatan aljabar linier tensor** (*batch matrix distance calculation*), bukan untuk pelatihan model pembelajaran mesin.

---

## 🔬 Bedah Arsitektur: Apa yang Sebenarnya Dilakukan Setiap Modul?

Berikut adalah alur eksekusi sebenarnya dari `baseline_gaur`:

```mermaid
flowchart TD
    subgraph DataPrep["1. Unsupervised Feature Transformation"]
        A["Dataset DEAM (1.802 Lagu)"] --> B["Yeo-Johnson & IQR Discretizer"]
        B --> C["PCA 12-Komponen (SVD)"]
        C --> D["MinMaxScaler [-1.0, +1.0]"]
    end

    subgraph SpatialIndex["2. Spatial Indexing (Lazy Learning)"]
        D --> E["Ekstraksi Koordinat V-A Statis Unik"]
        E --> F["Bangun KD-Tree (sklearn.neighbors)"]
    end

    subgraph GreedyTraversal["3. Two-Stage Playlist Traversal (Inference Loop)"]
        G["Lagu Awal (S_0) & Tujuan (S_N)"] --> H["Kalkulasi Target Waypoint S_T (Pers. 5)"]
        H --> I["Tahap 1: Query K=7 Tetangga Terdekat via KD-Tree"]
        I --> J["Tahap 2: Re-ranking Jarak Kosinus 12D Audio (PyTorch CUDA Tensor)"]
        J --> K["Pilih Lagu Kandidat Terbaik (Greedy)"]
        K --> L{"Apakah Playlist mencapai panjang N?"}
        L -- Belum --> H
        L -- Sudah --> M["Playlist Lengkap Terbentuk"]
    end
```

### 1. Modul Preprocessing (`src/preprocessing.py`)
* **Fungsi:** Menjalankan `PowerTransformer(method='yeo-johnson')`, `PCA(n_components=12)`, dan `MinMaxScaler`.
* **Apakah ini Training ML?**
  * Ini adalah **Unsupervised Statistical Feature Projection** (proyeksi aljabar linier via *Singular Value Decomposition* / SVD).
  * Menghitung nilai *eigenvector* dan matriks kovariansi dari 15 fitur akustik untuk mereduksinya menjadi 12 dimensi tanpa label target emosi (*unsupervised*).

### 2. Modul Spatial Indexing (`src/dataset.py` & `src/stage1_knn.py`)
* **Fungsi:** Mengambil koordinat statis $(Valence, Arousal)$ dari setiap lagu, lalu membangun `sklearn.neighbors.NearestNeighbors(algorithm='kd_tree')`.
* **Apakah ini Training ML?**
  * Dalam teori Machine Learning (Tom Mitchell, 1997), KNN dan KD-Tree dikelompokkan sebagai **Lazy Learning** (*Memory-based Learning*).
  * **Tidak ada fase training terpisah**. Algoritma hanya menyusun titik koordinat ke dalam struktur pohon biner spasial (*Binary Search Tree*) agar pencarian tetangga terdekat di ruang 2D dapat dilakukan dalam kompleksitas waktu $\mathcal{O}(\log M)$ alih-alih $\mathcal{O}(M)$.

### 3. Modul Pemilihan Audio & Akselerasi PyTorch CUDA (`src/stage2_selector.py`)
* **Fungsi:** Menghitung jarak akustik antara lagu terakhir di playlist dan $K=7$ kandidat hasil KD-Tree menggunakan metrik Cosine, Euclidean, atau Manhattan.
* **Mengapa ada `import torch` dan CUDA RTX 3070 Ti?**
  ```python
  # Potongan kode aktual di stage2_selector.py:
  cands_tensor = torch.tensor(cand_vectors, dtype=torch.float32, device='cuda:0')
  ref_tensor = torch.tensor(reference_audio_vec, dtype=torch.float32, device='cuda:0').unsqueeze(0)
  sims = F.cosine_similarity(ref_tensor, cands_tensor, dim=-1)
  dists = 1.0 - sims
  best_idx = int(torch.argmin(dists).item())
  ```
  * PyTorch di sini **hanya digunakan sebagai kalkulator aljabar matriks cepat**.
  * Tidak ada parameter $\theta$, tidak ada *forward-backward pass*, tidak ada *loss function*.

---

## ❓ Mengapa Ada Folder `splits/` (`deam_train_manifest.csv`)?

Keberadaan folder `experiments/splits/` dengan nama *train*, *val*, dan *test* sering menimbulkan kesalahpahaman bahwa ada proses *training*. Alasan metodologis keberadaan partisi tersebut adalah:

1. **Prinsip Anti-Data Leakage pada Preprocessing:**
   * Dalam standar eksperimen ilmiah yang ketat, fitting transformer (seperti rata-rata, standar deviasi, dan matriks proyeksi PCA) **hanya boleh dihitung dari subset data (Train 70%)**, lalu ditransformasikan ke subset evaluasi (Val 15%, Test 15%). Hal ini mencegah *data snooping / data leakage*.
2. **Skenario Evaluasi Retrieval (Catalog vs Unseen Seeds):**
   * Di `src/split_utils.py` (Langkah 101–115), split digunakan untuk memisahkan **Search Catalog Pool (80%)** dari **Unseen Query Seeds (20%)**.
   * Tujuannya adalah menguji apakah saat lagu awal ($S_0$) dan lagu akhir ($S_N$) diambil dari luar katalog uji, sistem interpolasi tetap mampu menemukan rute transisi yang mulus (*generalization test*).

---

## 📊 Matriks Perbandingan: Training ML vs Baseline Gaur

| Dimensi Evaluasi | Pembelajaran Mesin Sebenarnya (Supervised/Deep Learning) | Baseline Shaurya Gaur (2020 / 2023) |
| :--- | :--- | :--- |
| **Model / Arsitektur** | Neural Network (MLP, LSTM, Transformer, CNN) atau Regressor parametrik | Pohon Pencarian Spasial (KD-Tree) + Heuristik Jarak Kosinus |
| **Fase Training** | Iteratif per epoch, menghitung gradient $\nabla L$, update bobot $W \leftarrow W - \alpha \nabla L$ | **TIDAK ADA**. Hanya indeksasi pohon spasial $\mathcal{O}(M \log M)$ |
| **Loss Function** | MSE, Cross-Entropy, Contrastive Loss, Triplet Loss, dll. | **TIDAK ADA** |
| **Bobot yang Disimpan** | Model weights / checkpoint (`.pt`, `.bin`, `.safetensors`, `.h5`) | Hanya daftar manifest data dan struktur KD-Tree di memori RAM |
| **Peran PyTorch CUDA** | Menghitung graf komputasi diferensiasi otomatis (*autograd*) | Menghitung jarak matriks kosinus $1 - \frac{u \cdot v}{\|u\|_2 \|v\|_2}$ |
| **Penentuan Playlist** | Model memprediksi token/lagu berikutnya berdasarkan probabilitas | Penelusuran garis lurus matematis $S_T = S_L + \frac{S_N - S_L}{N - L}$ |

---

## 🎓 Implikasi Sangat Krusial untuk Naskah & Sidang Tugas Akhir ITERA

Pemahaman ini memberikan keuntungan argumentasi akademik yang sangat kuat di hadapan dosen pembimbing dan penguji:

### 1. Posisi Baseline di Bab II & Bab III
* Di Bab II (Tinjauan Pustaka) dan Bab III (Metodologi), **JANGAN** sebut baseline Gaur sebagai *"model pembelajaran mesin yang dilatih"*.
* Sebutlah secara presisi:
  > *"Metode acuan Gaur & Donnelly (2020) menggunakan pendekatan retrieval heuristik dua tahap berbasis pencarian tetangga terdekat (KD-Tree) dan interpolasi garis lurus pada model emosi statis Russell."*

### 2. Poin Serangan Utama (Research Gap) Terhadap Gaur (2020)
* Anda memiliki dasar kritik yang sangat kuat dan objektif:
  1. **Asumsi Garis Lurus Statis:** Gaur mengasumsikan transisi emosi yang ideal selalu bergerak lurus kaku ($S_T$) pada ruang 2D, tanpa memedulikan dinamika fluktuasi internal lagu.
  2. **Keterbatasan Titik Statis:** Gaur hanya merepresentasikan satu lagu dengan satu koordinat statis rata-rata. Padahal lagu aslinya berfluktuasi dari awal hingga akhir.
  3. **Greedy Myopic Decision:** Pemilihan lagu di Tahap 2 hanya melihat kemiripan akustik dengan lagu sebelumnya (*one-step greedy*), bukan merencanakan keutuhan kurva mood (*mood-arc*) secara global.

---

## 🛠️ Rekomendasi Langkah Selanjutnya

1. **Dokumentasi Konsisten:** Pastikan seluruh istilah di `README.md`, laporan kemajuan, dan draf bab naskah UNESCO tidak menggunakan kata *"training model Gaur"*, melainkan *"pembentukan indeks spasial dan eksekusi traversal baseline"*.
2. **Kesiapan Code Walkthrough Sidang (Bobot 10%):** Saat penguji bertanya: *"Apakah Anda melatih model di baseline ini?"*, Anda dapat menjawab lugas dan tegas:
   > *"Tidak, Pak/Bu. Algoritma acuan Gaur (2020) adalah algoritma instance-based retrieval dua tahap non-parametrik. Yang dilakukan pada baseline ini adalah indeksasi spasial koordinat emosi statis menggunakan KD-Tree dan re-ranking jarak akustik tensor via PyTorch. Justru kelemahan ketiadaan pembelajaran trajektori inilah yang kami atasi melalui model usulan berbasis dinamika emosi time-series."*


---

Navigasi: [[00-Index-BRIEF-LOG]] | [[00-Index-PLAN]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
