---
title: "Rencana Perbaikan & Re-Run Baseline Gaur (2023) — Fase per Fase"
tags:
  - eksperimen
  - baseline
  - gaur
  - colab
  - rencana
  - code-walkthrough
date: 2026-12-28
status: in_progress
---

# 🛠️ Rencana Perbaikan & Re-Run Baseline Gaur (2023)

> **Status:** Perencanaan (*belum dieksekusi, belum menjalankan ulang eksperimen*).  
> **Keputusan Kunci:**
> 1. Perbaiki bug kritis & metodologis pada kode terlebih dahulu **tanpa menjalankan eksperimen** di mesin lokal.
> 2. Ekstraksi penuh 1.802 MP3 DEAM dan *re-run* baseline dilakukan di **Google Colab** (paket **Google AI Pro**).
> 3. `KBinsDiscretizer` mati di `preprocessing.py` **dihapus** dan didokumentasikan jujur sebagai *IQR Outlier Clipping (5.5× IQR)*.
>
> **Dokumen Terkait:** [[03-Replikasi-Baseline-KNN-Gaur]] · [[05-Panduan-Validasi-dan-Testing-Baseline-Gaur]] · [[06-Log-Training-Baseline-Gaur]] · [[09-Peta-Kode-Code-Walkthrough]]

---

## 1. Diagnosis Jujur: Kenapa Harus Diperbaiki & Di-Run Ulang?

Arsitektur modular `baseline_gaur/` dan pengaman anti-fallback sintetis (`Padat-1B`) sudah rapi, **tetapi hasil lama belum cukup solid untuk dibawa ke Sempro / Bab IV** karena ditemukan **3 temuan kritis** dan **4 temuan metodologis**:

| Kode | Tingkat | Berkas / Lokasi | Temuan | Dampak |
| :--- | :---: | :--- | :--- | :--- |
| **K1** | **KRITIS** | `Eksperimen/code/analyze_intra_song.py` (`L33, L53–L62`) | `range(15000, 45500, 500)` mencakup `sample_45000ms` yang bernilai **`NaN` pada 1.744 / 1.802 lagu**. `get_quadrant()` memetakan `NaN` ke `0`, sehingga `q_start != q_end` menjadi `True`. | Klaim `quadrant_crossing = 98.11%` (`1.768/1.802`) **tidak valid**. Angka valid pada `15000ms–44500ms` (60 frame, 0 NaN): **`338/1.802 (18.76%)`**, `mean_disp = 0.1261`, `max_disp = 0.6004`. |
| **K2** | **KRITIS** | `Eksperimen/src/models/baseline_gaur/playlist_generator.py` (`L63–L75`) | **Off-by-one bug** pada Persamaan 5: loop `current_step = 1 .. N-2` mengirim `current_step` (bukan indeks lagu terakhir `current_step - 1`) ke `calculate_target_waypoint(..., total_steps=N-1)`. | `remaining_steps` kurang 1. Pada langkah `N-2`, `remaining_steps = 1` sehingga `target_va = s_dest_va`, lalu tujuan ditempel lagi. Terbukti di `baseline_cosine_deam_playlist.csv`: step 9 `(0.075, 0.325)` → step 10 `(0.100, 0.325)` → step 11 tujuan `(0.100, 0.350)`. |
| **K3** | **KRITIS** | `Eksperimen/src/data/processed/` & `results/tables/metrics_comparison_deam.csv` | `deam_extracted_features.csv` **tidak ada**. Angka `metrics_comparison_deam.csv` (`Cosine PCC 0.9781`, `Mean Audio Step 0.3506`) berbeda jauh dari klaim Mode B di `docs/PENJELASAN_KODE_DAN_GAP.md` (`0.9950`, `0.2068`). | Hasil lama **tidak reproducible** dan tidak bisa dipastikan berasal dari fitur audio DEAM asli atau fallback sintetis lama. |
| **M1** | Penting | `Eksperimen/src/models/baseline_gaur/preprocessing.py` (`L51–L60, L106`) | `KBinsDiscretizer` dihitung ke variabel `discretized` lalu dibuang (hanya `np.clip` yang dipakai). Selain itu `transform()` menghitung ulang Q1/Q3/IQR pada data val/test sendiri. | Dokumentasi tidak sinkron dengan kode + kebocoran statistik minor di `transform()`. |
| **M2** | Penting | `Eksperimen/code/run_quadrant_batch.py` | Belum ada **baseline trivial** (*random walk*, *direct KNN tanpa audio*, *sorted-by-valence*) dan belum ada uji **Wilcoxon signed-rank** meski desain trial sudah *paired*. | Angka `Smoothness 0.97–0.99` belum punya konteks pembanding yang kuat saat tanya jawab sidang. |
| **M3** | Minor | `Eksperimen/src/models/baseline_gaur/dataset.py` (`L84–L99`) | `get_song_in_quadrant()` memakai batas `±0.1` dan `np.random.seed()` global, sedangkan `split_utils.py` memakai batas `0`. | Inkonsistensi definisi kuadran dan efek samping RNG global. |
| **M4** | Minor | `Eksperimen/code/run_quadrant_batch.py` & `params_deam.json` | Batch hanya menguji `cosine` & `euclidean` (tanpa `manhattan`), sedangkan single run menguji ketiganya. | Risiko klaim keliru di laporan. |

---

## 2. Rekomendasi Hardware Google Colab (Paket Google AI Pro / Gemini Pro)

Pelanggan **Google AI Pro** umumnya mendapat alokasi **~200 Colab Compute Units (CCU) / bulan** dengan akses ke runtime **CPU High-RAM**, **T4**, **L4**, dan pada kondisi kapasitas tertentu **A100**.

> **Fakta Teknis Penting:** Pipeline **Baseline Gaur** (`librosa`, `ffmpeg`, `scikit-learn` KD-Tree/PCA, jarak 7 vektor 12D) bersifat **99% CPU-bound**. Saat dijalankan di GPU lokal pun VRAM terpakai tercatat `0.00 MB`.

| Tahap Eksperimen | Rekomendasi Runtime | Kenapa? | Hindari |
| :--- | :--- | :--- | :--- |
| **Ekstraksi 1.802 MP3 DEAM** (`deam_extractor.py`) | **CPU High-RAM** (opsi #1 paling hemat CCU) atau **T4 GPU** (opsi #2 murah jika butuh High-RAM/CPU slice stabil) | `librosa.load()`, MFCC, `beat_track`, `chroma_stft` berjalan murni di **CPU**. Gunakan paralelisme multi-core (`ProcessPoolExecutor` / `joblib`) agar 1.802 MP3 selesai jauh lebih cepat daripada 35 menit sekuensial. | **TPU** (tidak kompatibel/tidak terpakai oleh `librosa`), **A100/H100** (buang CCU tanpa percepatan). |
| **Re-run Baseline Gaur** (`run_baseline.py`, `run_quadrant_batch.py`, `run_trivial_baselines.py`) | **CPU Standar** (atau lanjut di sesi yang sama) | KD-Tree & jarak akustik hanya butuh hitungan detik di CPU. | GPU mahal / TPU. |
| **Model Usulan: Ekstraksi Embedding Audio Pra-latih** (MERT / CLAP / wav2vec2) | **L4 GPU** (sweet spot CCU vs kecepatan di AI Pro) atau **T4 GPU** | Forward pass model audio transformer benar-benar memanfaatkan Tensor Cores CUDA. | TPU (kecuali codebase ditulis ulang di JAX/XLA). |
| **Model Usulan: Training Seq2Seq / Trajectory Planner / Ablasi** | **T4 GPU** untuk prototipe → **L4 GPU** untuk sweep/training penuh | Hemat kuota CCU bulanan sehingga cukup untuk beberapa siklus iterasi & ablasi. | Menyalakan A100 terus-menerus untuk dataset kecil (1.802 lagu). |

### Tips Hemat CCU di Colab
1. Ekstrak **1 kali saja** ke `deam_extracted_features.csv` lalu **langsung simpan salinan ke Google Drive** (bukan hanya disk runtime `/content/` yang hilang saat disconnect).
2. Jika ingin tetap di mesin Colab yang sama setelah ekstraksi, **matikan/disconnect runtime GPU** sesegera mungkin setelah notebook selesai (`Runtime → Disconnect and delete runtime`) agar CCU tidak bocor.
3. Simpan log `runtime_metadata` (`device_type`, `cpu_count`, `git_commit_sha`, waktu eksekusi) ke file JSON hasil run untuk transparansi Bab IV.

---

## 3. Peta Pengerjaan Fase per Fase

```mermaid
flowchart LR
    F0["Fase 0: Persiapan & Audit"] --> F1["Fase 1: Patch Bug Kode (Lokal, Tanpa Run)"]
    F1 --> F2["Fase 2: Penguatan Test Suite & Trivial Baselines"]
    F2 --> F3["Fase 3: Ekstraksi 1.802 MP3 DEAM di Colab (CPU/T4)"]
    F3 --> F4["Fase 4: Re-Run Baseline & Uji Statistik di Colab"]
    F4 --> F5["Fase 5: Sinkronisasi Laporan, Log & Guardrail"]
```

---

### Fase 0 — Persiapan & Pengamanan Angka Lama (SEKARANG)
**Target:** Tidak ada angka lama yang tercampur dengan hasil baru dan penempatan dataset rapi lintas lokal + Colab.

- [ ] Simpan backup hasil lama (opsional untuk jejak audit) sebelum nanti tertimpa hasil *re-run* bersih.
- [ ] Tandai di catatan/draf sementara bahwa angka **`98.11%`** (*quadrant crossing*) dan **`0.9950 / 0.9781`** sedang dalam status *pending re-run*.
- [ ] **Penempatan dataset lokal (Laptop + VS Code):**
  - Posisi saat ini (`Eksperimen/src/data/raw/DEAM` via `DEAM_ROOT` di `.env`) sudah aman (di-ignore Git). Alternatif lebih bersih jika nanti folder proposal ikut di-sync: pindahkan ke `D:\dev\datasets\DEAM\` dan cukup ubah nilai `DEAM_ROOT` di `Eksperimen/.env` (tanpa ubah kode).
  - Tambahkan exclude `Eksperimen/src/data/raw/**` di `.vscode/settings.json` (`files.watcherExclude` & `search.exclude`) agar file watcher & pencarian VS Code tidak berat karena 1.802 MP3.
- [x] **Penempatan dataset cloud (Google Drive untuk Colab):**
  - Folder Drive aktif: `https://drive.google.com/drive/folders/1sqUg40GjObdrc692BM6o477m7AQWO0Vt`
  - Arsip **`deam.zip`**: `https://drive.google.com/file/d/1iRwIFBwCChfRGdBA2fjfxoRGqJXC6l03/view?usp=sharing` (File ID: `1iRwIFBwCChfRGdBA2fjfxoRGqJXC6l03`).
  - Di `colab_runner.ipynb`: salin dari Drive mount atau unduh via `gdown --id 1iRwIFBwCChfRGdBA2fjfxoRGqJXC6l03 -O /content/deam.zip`, lalu ekstrak ke `/content/local_data/DEAM/` (hindari membaca 1.802 MP3 langsung dari FUSE Drive mount).

**Kriteria Selesai (Exit Gate):**
- [x] Arsip `deam.zip` (`DEAM_Annotations` + `DEAM_audio/MEMD_audio/*.mp3`, 1.802 file) terverifikasi ada di Google Drive.

---

### Fase 1 — Perbaikan Bug Kode di Lokal (*Tanpa Menjalankan Eksperimen*)
**Target:** Seluruh kode bersih, benar secara matematis, dan bebas leakage sebelum dibawa ke Colab.

- [x] **`Eksperimen/code/analyze_intra_song.py`** *(Fix K1)*
  - Ubah rentang kolom waktu dari `range(15000, 45500, 500)` menjadi `range(15000, 45000, 500)` (60 frame valid: `sample_15000ms` s/d `sample_44500ms`, `0 NaN`).
  - Tambahkan pengecekan eksplisit `assert not np.isnan(v_mat).any()` dan `assert not np.isnan(a_mat).any()` sebelum menghitung `get_quadrant()` dan metrik perpindahan.
- [x] **`Eksperimen/src/models/baseline_gaur/playlist_generator.py`** *(Fix K2)*
  - Perbaiki pemanggilan Persamaan 5 di dalam loop `for current_step in range(1, playlist_length - 1)`:
    ```python
    target_va = calculate_target_waypoint(
        s_last_va=s_last_va,
        s_dest_va=s_dest_va,
        current_step=current_step - 1,      # indeks lagu terakhir (0 .. N-3)
        total_steps=playlist_length - 1,    # indeks lagu tujuan (N-1)
    )
    ```
- [ ] **`Eksperimen/src/models/baseline_gaur/preprocessing.py`** *(Fix M1)*
  - Hapus kode mati `KBinsDiscretizer` yang hasilnya tidak dipakai; ubah komentar/docstring menjadi *IQR Outlier Clipping (5.5× IQR)*.
  - Simpan `self.iqr_bounds_[col] = (lower_bound, upper_bound)` saat `fit_transform()` dan pakai kembali saat `transform()` (tanpa recompute IQR di data val/test).
- [x] **`Eksperimen/src/models/baseline_gaur/dataset.py`** *(Fix M3)*
  - Ganti `np.random.seed(seed)` global menjadi `rng = np.random.default_rng(seed)` lokal di `get_random_song()` dan `get_song_in_quadrant()`.
  - Catat dengan tegas di docstring batas `±0.1` pada pemilihan kuadran seed.
- [x] **`Eksperimen/code/run_quadrant_batch.py`** *(Fix M4)*
  - Tambahkan `'manhattan'` ke `metrics_options` agar konsisten dengan single run (`6 rute × 3 K × 3 N × 3 metrik × 5 trial = 810 evaluasi`).
  - Tambahkan perhitungan `mean ± std` dan **uji Wilcoxon signed-rank** berpasangan antar metrik.
- [ ] **`Eksperimen/src/configs/params_deam.json`**
  - Selaraskan field `"metrics"` di bagian `"batch"` menjadi `["cosine", "euclidean", "manhattan"]` dan `"total_evaluations": 810`.

**Kriteria Selesai (Exit Gate):**
- Diff kode rapi, modular, dan siap *code walkthrough* (bobot 10% sidang).
- Commit lokal bersih di Git sebelum pull/upload ke Colab.

---

### Fase 2 — Penguatan Test Suite & Baseline Trivial (*Tanpa Menjalankan Eksperimen Penuh*)
**Target:** Bug yang sama mustahil muncul kembali dan angka Smoothness punya pembanding yang adil.

- [x] **`Eksperimen/src/tests/test_baseline.py`**
  - Tambah unit test **waypoint off-by-one**: pastikan untuk `N=4`, langkah 1 mendapat `1/3` jarak menuju tujuan dan langkah 2 mendapat `1/2` dari sisa jarak (tidak pernah `remaining_steps == 1` sebelum langkah terakhir `N-1`).
  - Tambah unit test **IQR bounds anti-leakage**: pastikan `preprocessor.transform(df_val)` menggunakan bounds dari `fit_transform(df_train)`.
- [x] **`Eksperimen/code/run_trivial_baselines.py`** *[NEW]*
  - Siapkan 3 baseline pembanding ringan (tanpa *run* dulu):
    1. `random_walk`: urutan acak antara `S_0` dan `S_N`.
    2. `stage1_only`: waypoint KNN tanpa re-ranking akustik Stage 2.
    3. `valence_sorted`: urutan monoton berdasarkan Valence saja.
- [x] **`Eksperimen/src/notebooks/colab_runner.ipynb`** *[NEW]*
  - Siapkan notebook Colab bersih dengan cell berurutan:
    1. Cek runtime (`lscpu`, `ffmpeg -version`, `torch.cuda.is_available()`).
    2. Mount Google Drive + set `DEAM_ROOT` & path backup Drive.
    3. Install dependensi minimal (`uv pip install` atau `pip install`).
    4. Jalankan `pytest Eksperimen/src/tests/test_baseline.py -v`.
    5. Jalankan `analyze_intra_song.py`.
    6. Jalankan `deam_extractor.py` (dengan opsi paralel multi-core CPU opsional) + validasi skema & backup CSV ke Google Drive.
    7. Jalankan `run_baseline.py`, `run_quadrant_batch.py`, `run_trivial_baselines.py`.
    8. Simpan seluruh artefak output (`tables/`, `playlists/`, `figures/`, metadata JSON) ke Google Drive.

**Kriteria Selesai (Exit Gate):**
- Seluruh file siap dipakai di Colab begitu kamu siap menjalankan.

---

### Fase 3 — Ekstraksi Penuh 1.802 MP3 DEAM di Google Colab
**Runtime:** **CPU High-RAM** (atau **T4 GPU** jika perlu). **JANGAN pakai TPU / A100.**

- [ ] Buka `colab_runner.ipynb` di Google Colab.
- [ ] Jalankan cell 1–4 (verifikasi `ffmpeg`, `librosa`, `pytest`).
- [ ] Jalankan ekstraksi penuh 1.802 MP3 ke `deam_extracted_features.csv`.
- [ ] Verifikasi integritas output:
  - Tepat `1.802` baris × `16` kolom (`song_id` + 15 fitur akustik).
  - `0` duplikat `song_id`, `0` nilai `NaN`/`Inf`.
- [ ] **Wajib:** Salin `deam_extracted_features.csv` + checksum SHA-256 ke folder backup Google Drive.

**Kriteria Selesai (Exit Gate):**
- File CSV fitur asli tersimpan aman di **2 tempat** (repo lokal `src/data/processed/` + Google Drive backup).

---

### Fase 4 — Re-Run Bersih Baseline & Uji Statistik di Google Colab
**Runtime:** **CPU Standar** (sesi yang sama).

- [ ] Jalankan `analyze_intra_song.py` → hasilkan `deam_intra_song_stats.json` baru.
  - Pastikan `quadrant_crossing_percentage` berada di **`18.76%` (`338 / 1.802`)** dan `mean_euclidean_displacement` di **`0.1261`**.
- [ ] Jalankan `run_baseline.py --k_neighbors 7 --playlist_length 12` (tanpa `--allow-synthetic`).
- [ ] Jalankan `run_quadrant_batch.py --n-trials 5` (810 evaluasi, 3 metrik).
- [ ] Jalankan `run_trivial_baselines.py` pada pasangan `S_0, S_N` yang sama (*paired*).
- [ ] Unduh / sinkronkan seluruh hasil ke lokal:
  - `results/tables/deam_intra_song_stats.json`
  - `results/tables/metrics_comparison_deam.csv`
  - `results/tables/batch_quadrant_experiments_deam.csv`
  - `results/tables/trivial_baselines_comparison_deam.csv`
  - `results/playlists/baseline_cosine_deam_playlist.csv`
  - `results/figures/baseline_deam_traversal_plot.png`

**Kriteria Selesai (Exit Gate):**
- Pada `baseline_cosine_deam_playlist.csv`, jarak langkah `N-2 → N-1` sudah proporsional (tidak lagi menciut drastis ke `0.025`).
- Semua CSV berasal dari fitur audio DEAM asli (terkonfirmasi metadata `feature_source = "deam_extracted"`).
- Uji Wilcoxon signed-rank tercatat jelas (mana perbedaan yang signifikan `p < 0.05` dan mana yang tidak).

---

### Fase 5 — Sinkronisasi Dokumentasi, Logbook & Persiapan Sempro
**Target:** Nol inkonsistensi antara kode, CSV hasil, catatan memori, dan naskah proposal.

- [ ] Perbarui `Eksperimen/results/EXPERIMENT_LOG.md` dengan entri *re-run* Colab terbaru (sertakan `git_commit_sha`, `SHA-256` CSV fitur, runtime metadata).
- [ ] Perbarui `Eksperimen/docs/PENJELASAN_KODE_DAN_GAP.md` dan `05-Eksperimen/` terkait:
  - Ganti klaim `98.11%` → **`18.76%` (`338 / 1.802` lagu)** pada jendela efektif `15.0s–44.5s`.
  - Ganti klaim `KBinsDiscretizer 20 bins` → *IQR Outlier Clipping (`5.5× IQR`)*.
  - Perbarui seluruh angka tabel single-run, batch 810 evaluasi, dan perbandingan baseline trivial.
- [ ] Pastikan `09-Peta-Kode-Code-Walkthrough.md` selaras dengan baris kode terbaru (`playlist_generator.py`, `preprocessing.py`).
- [ ] Jika nanti lanjut ke **model usulan (Dynamic Trajectory)**, barulah gunakan **L4 / T4 GPU** di Colab untuk ekstraksi embedding audio pra-latih (MERT/CLAP) atau pelatihan model neural.

**Kriteria Selesai (Exit Gate):**
- Setiap angka di proposal/slide dapat ditelusuri langsung ke file CSV + `git_commit_sha` + checksum fitur audio asli.

---

## 4. Checklist Ringkas Status

- [x] Audit kode & data baseline Gaur selesai (28 Des 2026)
- [x] Diagnosis bug `NaN` 98,11% terverifikasi langsung pada CSV DEAM asli
- [x] Diagnosis *off-by-one* `playlist_generator.py` terverifikasi langsung pada playlist output
- [x] **Fase 1:** Patch bug kode di lokal (28 Des 2026, *static check lulus, belum di-run*)
- [x] **Fase 2:** Unit test baru (`test_11`, `test_12`), `run_trivial_baselines.py`, & `colab_runner.ipynb` (28 Des 2026)
- [ ] **Fase 3:** Ekstraksi penuh 1.802 MP3 di Colab (**CPU High-RAM / T4**)
- [ ] **Fase 4:** Re-run baseline + trivial baselines + uji Wilcoxon di Colab
- [ ] **Fase 5:** Sinkronisasi seluruh angka ke `EXPERIMENT_LOG.md`, `PENJELASAN_KODE_DAN_GAP.md`, dan catatan Sempro
