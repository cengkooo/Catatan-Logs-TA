---
title: "Rencana Final Replikasi Murni 100% Baseline Shaurya Gaur (2023)"
type: plan
date: 2026-12-29
time_wib: "17:32"
status: implemented
category: riset-baseline
topic: "Setup W&B/Colab, Replikasi Murni Gaur (DMDD) & Bedah Hasil"
conversation_id: 011303c0-e00f-4a4c-aa58-bac2a932adf9
source_artifact: "011303c0-e00f-4a4c-aa58-bac2a932adf9/gaur_parity_audit_and_plan.md"
daily_log: "[[2026-12-29]]"
prompt_history: "[[Prompt-2026-12-29]]"
paired_artifacts:
  - "[[BRIEF-2026-12-29-01-replikasi-murni-gaur-dmdd-msd224]]"
related_todolist:
  - "[[06-Task-Baseline-KNN-Gaur]]"
  - "[[18-PLAN-LANJUTAN-2026-12-29-MANUAL-DAN-EKSEKUSI]]"
related_folders:
  - "Catatan-Memori/Catatan-Memori-Logs/"
  - "EXPERIMENT/"
  - "Eksperimen/"
  - "Eksperimen/11-...md/"
  - "Eksperimen/CHANGELOG.md/"
  - "Eksperimen/README.md/"
  - "Eksperimen/code/"
  - "Eksperimen/results/"
  - "Eksperimen/src/"
related_files:
  - "Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/03-Replikasi-Baseline-KNN-Gaur.md"
  - "Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/06-Log-Training-Baseline-Gaur.md"
  - "Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/11-Log-Replikasi-Murni-Gaur-DMDD.md"
  - "Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/README.md"
  - "Eksperimen/11-...md"
  - "Eksperimen/CHANGELOG.md"
  - "Eksperimen/README.md"
  - "Eksperimen/code/analyze_dmdd.py"
  - "Eksperimen/code/run_baseline.py"
  - "Eksperimen/code/run_quadrant_batch.py"
  - "Eksperimen/code/run_trivial_baselines.py"
  - "Eksperimen/results/EXPERIMENT_LOG.md"
  - "Eksperimen/src/models/baseline_gaur/dmdd_loader.py"
  - "Eksperimen/src/models/baseline_gaur/metrics.py"
  - "Eksperimen/src/models/baseline_gaur/msd_extractor.py"
  - "Eksperimen/src/models/baseline_gaur/playlist_generator.py"
  - "Eksperimen/src/models/baseline_gaur/preprocessing.py"
  - "Eksperimen/src/models/baseline_gaur/stage1_knn.py"
tags:
  - todolist
  - plan-artifact
  - riset-baseline
  - status/implemented
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-12-29, 17:32 WIB
> - **Topik Sesi:** Setup W&B/Colab, Replikasi Murni Gaur (DMDD) & Bedah Hasil
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `011303c0-e00f-4a4c-aa58-bac2a932adf9/gaur_parity_audit_and_plan.md`
> - **Log Harian:** Daily Log: [[2026-12-29]] | Prompt History: [[Prompt-2026-12-29]]
> - **Pasangan Brief-Log:** [[BRIEF-2026-12-29-01-replikasi-murni-gaur-dmdd-msd224]]
> - **Catatan 09-todolist Terkait:** [[06-Task-Baseline-KNN-Gaur]], [[18-PLAN-LANJUTAN-2026-12-29-MANUAL-DAN-EKSEKUSI]]
> - **Folder Terkait:** `Catatan-Memori/Catatan-Memori-Logs/`, `EXPERIMENT/`, `Eksperimen/`, `Eksperimen/11-...md/`, `Eksperimen/CHANGELOG.md/`, `Eksperimen/README.md/`, `Eksperimen/code/`, `Eksperimen/results/`, `Eksperimen/src/`
> - **Berkas Terkait:** `Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/03-Replikasi-Baseline-KNN-Gaur.md`, `Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/06-Log-Training-Baseline-Gaur.md`, `Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/11-Log-Replikasi-Murni-Gaur-DMDD.md`, `Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/README.md`, `Eksperimen/11-...md`, `Eksperimen/CHANGELOG.md`, `Eksperimen/README.md`, `Eksperimen/code/analyze_dmdd.py` (+10 lainnya di frontmatter)
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Rencana Final Replikasi Murni 100% Baseline Shaurya Gaur (2023)

## 1. Tujuan & Batas Cakupan

Menyelesaikan **replikasi murni 100% algoritma Shaurya Gaur (2023)** pada dataset aslinya **terlebih dahulu** di notebook terpisah ([gaur_dmdd_replication.ipynb](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/src/notebooks/gaur_dmdd_replication.ipynb)), **tanpa mencampurnya** dengan eksperimen perbandingan DEAM vs metode usulan (yang nanti ditaruh di notebook baru terpisah). Seluruh perubahan kode dan hasil tiap eksperimen akan dicatat ke `Eksperimen/CHANGELOG.md`, `Eksperimen/results/EXPERIMENT_LOG.md`, dan folder Obsidian `Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/`.

> [!CAUTION]
> **Temuan Link Google Drive:** ID `1iRwIFBwCChfRGdBA2fjfxoRGqJXC6l03` yang kamu kirim adalah ID milik **`DEAM.zip`**, bukan `deezer.zip`. Meski begitu, berkas **`deezer.zip`** (`812.207` byte) **sudah ada dan identik** di `G:\My Drive\Tugas Akhir\04_DATASET_DAN_FITUR\deezer.zip` maupun `dataset\deezer.zip`, berisi:
> - `deezer_mood_detection_dataset-master/train.csv` (`11.267` baris)
> - `deezer_mood_detection_dataset-master/validation.csv` (`3.863` baris)
> - `deezer_mood_detection_dataset-master/test.csv` (`3.514` baris)
> - **Total: `18.644` baris** (header: `dzr_sng_id,MSD_sng_id,MSD_track_id,valence,arousal,artist_name,track_name`).
>
> Selain itu, `dataset\millionsongsubset.zip` (`1.981.914.968` byte) sudah ada di lokal, tetapi gagal dibaca oleh .NET `ZipFile` (`Split or spanned archives are not supported`), jadi format arsipnya perlu diperiksa dengan `7z`/`tar`/`zipfile` Python saat eksekusi.

---

## 2. Keputusan Desain yang Sudah Dikunci

| # | Komponen | Keputusan |
| :---: | :--- | :--- |
| **1** | **Weighted Jaccard (Pers. 3)** | Geser kedua vektor langkah ke non-negatif (`shift = min(0.0, a.min(), b.min())`; bila `sum(max(a', b')) == 0`, return `0.0`). Dicatat eksplisit di docstring `stage2_selector.py`. |
| **2** | **Urutan `PCA(12)` vs preprocessing** | Default `pca_order="after"` (`PowerTransformer('yeo-johnson') -> KBinsDiscretizer(20) [kolom > 5.5× IQR dari median] -> MinMaxScaler([-1, 1]) -> PCA(12) -> MinMaxScaler([-1, 1])`), dengan flag **`--pca-order before|after`** dan **`--outlier-mode kbins|iqr_clip`**. |
| **3** | **Evaluasi rute & grid** | Default cepat: **12 rute dua arah**, `K=[3,7,11,15,19]`, `N=[5,12,19]`, `5` trial, `metrics=["euclidean","manhattan","cosine","jaccard","random"]`. Preset **`--preset gaur-full`**: `K=[3,7,11,15,19,23,27,31]`, `N=[3,5,7,11,13,15,17,19]`, `--sampling-mode gaur_100pts`. |
| **4** | **Valence-Arousal** | **`transform_va=False`** (tidak dilakukan PowerTransform/KBins pada V-A; tetap linear di `[-1, 1]`, selaras Fig. 8 & §9.4 Gaur). |
| **5** | **Pemisahan Notebook** | Replikasi murni Gaur berada di notebook baru **`gaur_dmdd_replication.ipynb`**. Perbandingan DEAM vs metode usulan dibuat di notebook terpisah nanti. |
| **6** | **Pencatatan Wajib** | Setiap perubahan kode dicatat di `Eksperimen/CHANGELOG.md`; setiap run eksperimen dicatat di `Eksperimen/results/EXPERIMENT_LOG.md` dan `Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/11-Log-Replikasi-Murni-Gaur-DMDD.md`. |
| **7** | **Sumber `deezer.zip`** | Ambil dari **Drive mount** (`MyDrive/Tugas Akhir/04_DATASET_DAN_FITUR/deezer.zip`), fallback otomatis ke raw GitHub Deezer (`train.csv`, `validation.csv`, `test.csv`, `< 2 MB`) bila Drive belum ter-mount. |
| **8** | **Ekstraksi `millionsongsubset.zip`** | **Diaktifkan:** buat modul `msd_extractor.py` untuk menguji ekstraksi `78` fitur MSD Gaur pada irisan `millionsongsubset` ∩ `DMDD` (paket `h5py` divalidasi terlebih dahulu sebelum dipasang/diimpor), di samping replikasi penuh baris `Deezer` mood-only (Tabel 15). |

---

## 3. Status Persetujuan

> [!NOTE]
> Seluruh keputusan desain sudah terkunci (0 pertanyaan terbuka). Menunggu kamu selesai membaca rencana ini dan memberi aba-aba eksekusi.

---

## 4. Arsitektur Standalone Replikasi Murni Gaur (2023)

```mermaid
flowchart LR
    A["DMDD (deezer.zip / GitHub)<br/>18.644 lagu, 2.720 titik unik"] --> B["dmdd_loader.py"]
    M["MSD Subset (opsional)<br/>78 fitur global + segmen"] --> N["msd_extractor.py (opsional)"]
    N --> B
    B --> C["analyze_dmdd.py<br/>(Reproduksi Tabel 2 & 3 Gaur)"]
    B --> D["GaurPreprocessor<br/>(KBins 20 bins / IQR clip, PCA before/after, VA untouched)"]
    D --> E["Stage 1: unique_coords<br/>(K titik unik, filter visited & dest_coord)"]
    E --> F["Stage 2: gaur_vector<br/>(cand-ref vs (dest-ref)/(N-L))<br/>euclidean|manhattan|cosine|jaccard|random"]
    F --> G["Evaluasi: Mood PCC, Audio PCC,<br/>Evenness VA & Audio (Var RMSE/sqrt(D))"]
    G --> H["W&B + Artifacts + Drive"]
    G --> I["CHANGELOG.md + EXPERIMENT_LOG.md +<br/>Obsidian 05-Eksperimen/11-...md"]
```

---

## 5. Proposed Changes

### Komponen 1: Inti Algoritma `Eksperimen/src/models/baseline_gaur/`

#### [MODIFY] [stage1_knn.py](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/src/models/baseline_gaur/stage1_knn.py)
- Tambah `mode: str = "unique_coords"` (default mengikuti Gaur §7.1–7.2) dan pertahankan `mode="tracks"`.
- Filter **titik koordinat V-A unik** (`visited_coords` + seluruh titik `dest_coord`), ekspansi query KD-Tree dari `max(current_step * k_neighbors, k_neighbors * 3)` hingga seluruh titik unik bila perlu, lalu kembalikan **seluruh `track_id`** pada `K` titik unik terpilih.

#### [MODIFY] [stage2_selector.py](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/src/models/baseline_gaur/stage2_selector.py)
- Hapus klaim keliru `Cosine -> Baseline Winner`; dokumentasikan temuan tesis §9.1 (`Euclidean`/`Manhattan` p-Norms sebagai metrik terkuat; default `euclidean`).
- Tambah `metric="jaccard"` (dengan pergeseran non-negatif `shift = min(0.0, a.min(), b.min())`) dan `metric="random"` (acak dari kandidat Stage 1 memakai RNG lokal).
- Tambah `stage2_mode: str = "gaur_vector"` dan `target_audio_step: np.ndarray | None = None`:
  - `"gaur_vector"`: jarak antara **`cand_audio - ref_audio`** dan **`target_audio_step = (dest_audio - ref_audio) / remaining_steps`** (Gaur §7.2 Fig. 13).
  - `"static_last"`: perbandingan lama untuk audit mundur.

#### [MODIFY] [playlist_generator.py](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/src/models/baseline_gaur/playlist_generator.py)
- Tambah argumen `stage1_mode="unique_coords"`, `stage2_mode="gaur_vector"`, `random_state: int | None = None`.
- Hitung `remaining_steps = (playlist_length - 1) - (current_step - 1)` dan teruskan `target_audio_step = (dest_audio - last_audio) / float(remaining_steps)` ke Stage 2.

#### [MODIFY] [preprocessing.py](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/src/models/baseline_gaur/preprocessing.py)
- Tambah parameter `outlier_mode="kbins"` (`"kbins"` | `"iqr_clip"`), `pca_order="after"` (`"after"` | `"before"`), dan `use_pca=True`.
- **Tidak menyentuh kolom V-A** (`valence`, `arousal` tetap skala linear `[-1, 1]`).
- Pada `"kbins"`, simpan masker kolom outlier `> iqr_multiplier * IQR` dari median dan `KBinsDiscretizer(n_bins=20, encode="ordinal", strategy="uniform")` per kolom di `self.kbins_transformers_` agar `transform()` bebas data leakage.
- `pca_order="after"`: `PowerTransformer -> outlier -> MinMax[-1,1] -> PCA(12) -> MinMax[-1,1]`.
- `pca_order="before"`: `PCA(12) -> PowerTransformer -> outlier -> MinMax[-1,1]`.

#### [MODIFY] [metrics.py](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/src/models/baseline_gaur/metrics.py)
- Tambah `calculate_audio_smoothness_pcc(playlist_df, audio_feature_cols)` (rata-rata `|PCC|` seluruh pasangan unik fitur audio, Gaur §8.2.1).
- Tambahkan key `'smoothness_audio_pcc'` ke `evaluate_playlist(...)` dan catatan typo Pers. (7) Gaur (`sqrt(N)` vs maksud teks `sqrt(D)`).

#### [NEW] `Eksperimen/src/models/baseline_gaur/dmdd_loader.py`
- Memuat `train.csv`, `validation.csv`, dan `test.csv` dari folder ekstrak maupun langsung dari `deezer.zip` (`deezer_mood_detection_dataset-master/*.csv`).
- Memvalidasi kolom wajib (`dzr_sng_id`, `MSD_sng_id`, `MSD_track_id`, `valence`, `arousal`, `artist_name`, `track_name`), mengembalikan statistik persis **Tabel 2 & Tabel 3** tesis Gaur (all songs, unique points, frekuensi maks per titik, dan sebaran 4 kuadran).
- Mendukung `mood_only=True` (baris `Deezer` Tabel 15) serta `features_csv_path` eksternal (join `MSD_track_id` / `MSD_sng_id` / `dzr_sng_id`).

#### [NEW] `Eksperimen/src/models/baseline_gaur/msd_extractor.py`
- Memeriksa format aktual `dataset/millionsongsubset.zip` (`zipfile`/`tarfile`/`7z`) dan mengekstrak 78 fitur MSD Gaur (8 fitur global + statistik `avg/var/min/max/med` atas `loudness_max`, `loudness_max_time`, dan 12 MFCC `segments_timbre`) untuk lagu yang beririsan dengan DMDD. Fail-closed bila arsip tidak terbaca atau paket `h5py` belum tersedia (divalidasi terlebih dahulu sebelum dipasang/diimpor).

---

### Komponen 2: Skrip CLI & Notebook Khusus Replikasi Murni Gaur

#### [NEW] `Eksperimen/code/analyze_dmdd.py`
- Memuat `DMDD` (dari `--dmdd-path` atau unduh otomatis `raw.githubusercontent.com` dengan `--download-if-missing`), mencetak perbandingan langsung terhadap **Tabel 2 & Tabel 3** tesis Gaur, menyimpan `results/tables/dmdd_distribution_stats.json`, dan opsional log ke W&B + Artifact.

#### [MODIFY] [run_baseline.py](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/code/run_baseline.py), [run_quadrant_batch.py](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/code/run_quadrant_batch.py), [run_trivial_baselines.py](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/code/run_trivial_baselines.py)
- Tambah flag `--dataset {deam,dmdd}`, `--dmdd-path`, `--dmdd-mood-only`, `--stage1-mode`, `--stage2-mode`, `--outlier-mode`, `--pca-order`, `--no-pca`.
- Default metrik playlist detail di `run_baseline.py`: **`euclidean`** (Gaur §9).
- Di `run_quadrant_batch.py`: tambah `--bidirectional` (**12 rute dua arah**, default aktif), `--preset {standard,gaur-full}`, `--sampling-mode {random,gaur_100pts}`, `Audio_Smoothness_PCC`, dan Wilcoxon untuk semua pasangan metrik.
- Di `run_trivial_baselines.py`: tambah `random_stage1_neighbor` (sesuai baseline resmi Gaur §9.1).

#### [NEW] `Eksperimen/src/notebooks/gaur_dmdd_replication.ipynb`
Notebook **thin launcher** 9 sel idempotent (pakai helper `run_cmd` fail-fast, terpisah dari notebook DEAM/perbandingan):
1. Header Markdown (tujuan: replikasi murni Gaur 2023 pada DMDD, terpisah dari perbandingan DEAM).
2. Sel `CONFIG` (default `STAGE1_MODE="unique_coords"`, `STAGE2_MODE="gaur_vector"`, `OUTLIER_MODE="kbins"`, `PCA_ORDER="after"`, `BIDIRECTIONAL=True`, `K_VALUES=[3,7,11,15,19]`, `METRICS=["euclidean","manhattan","cosine","jaccard","random"]`, `WANDB_MODE="auto"`, `UPLOAD_ARTIFACTS=True`).
3. Sel Hardware & Python Probe (`nvidia-smi`, `nproc`, `free -h`, `df -h /content`).
4. Sel GitHub Sync (`cengkooo/Eksperimen-TA`, `os.chdir(REPO_DIR)`).
5. Sel Instalasi Paket Ringan (`gdown>=5.2`, `wandb`, `scipy`, `scikit-learn`, `pandas`, `matplotlib`, `seaborn`, `pingouin`, `rich`, `tqdm`, `pytest`, tanpa menimpa PyTorch).
6. Sel Siapkan `DMDD` (dari Drive mount `MyDrive/Tugas Akhir/04_DATASET_DAN_FITUR/deezer.zip`, atau fallback unduh langsung `train.csv`/`validation.csv`/`test.csv` dari GitHub Deezer; opsional ekstrak MSD subset bila tersedia).
7. Sel W&B Auth + `wandb_test.py` (1 sel terpadu tanpa `getpass` hang).
8. Sel Unit Test (`pytest src/tests/test_baseline.py`) + `analyze_dmdd.py` (verifikasi `18.644` lagu & `~2.720` titik unik vs Tabel 2 & 3 Gaur).
9. Sel Replikasi Baris `Deezer` Tabel 15 Gaur (single run + batch 12 rute dua arah + preview tabel/plot + arsip ke Google Drive `03_EKSPERIMEN_DAN_METRIK/gaur_dmdd_replication/` + W&B Artifacts).

*(Catatan: `colab_runner.ipynb` tetap utuh dan tidak dicampur dengan replikasi DMDD; nanti perbandingan DEAM vs metode usulan dibuat di notebook baru terpisah.)*

---

### Komponen 3: Unit Test

#### [MODIFY] [test_baseline.py](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/src/tests/test_baseline.py)
- Tambah tes:
  - `stage1_knn(mode="unique_coords")` (tepat `K` titik unik, semua lagu di titik itu dikembalikan, seluruh titik tujuan dikecualikan).
  - `stage2_selector(stage2_mode="gaur_vector")` (`cand - ref` vs `target_audio_step`), `jaccard` pada vektor negatif (shift non-negatif), dan `random` deterministik.
  - `preprocessing(outlier_mode="kbins")` + `pca_order="after"|"before"` (`transform()` bebas leakage, V-A tidak berubah).
  - `calculate_audio_smoothness_pcc()` di rentang `[0, 1]`.
  - `dmdd_loader.py` pada `dataset/deezer.zip` (atau fixture temp): validasi `18.644` baris, header asli, mode `mood_only`, dan fail-closed pada CSV rusak.

---

### Komponen 4: Dokumentasi & Pencatatan Wajib (Git + Obsidian)

#### [MODIFY] [CHANGELOG.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/CHANGELOG.md)
- Catat **`[0.3.0] - 2026-12-29`**: perbaikan `wandb_utils.py`, paralelisasi `deam_extractor.py`, perombakan `colab_runner.ipynb`, `pyproject.toml` root, `.pre-commit-config.yaml`, dan patch `proposed_generator.py`.
- Catat **`[0.4.0] - 2026-12-29`**: replikasi ketat 100% algoritma Gaur (2023), `dmdd_loader.py`, `analyze_dmdd.py`, dan `gaur_dmdd_replication.ipynb` (plus `msd_extractor.py` bila dipilih).

#### [MODIFY] [EXPERIMENT_LOG.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/results/EXPERIMENT_LOG.md)
- Tambah baris setiap eksekusi aktual (verifikasi distribusi DMDD `18.644` lagu vs Tabel 2–3 Gaur, hasil replikasi lokal/Colab baris `Deezer` Tabel 15, dan catatan jujur keterbatasan Spotify Web API 2024 serta arsip `millionsongsubset.zip`).

#### [NEW] `Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/11-Log-Replikasi-Murni-Gaur-DMDD.md`
- Catatan eksperimen kronologis terpisah untuk replikasi murni Gaur: daftar perubahan, perintah reproduksi, `git_commit_sha`, `W&B run_id` & Artifact, tabel perbandingan angka kita vs angka tesis Gaur (Tabel 2, 3, 15), serta daftar kendala data (Spotify `403`, MSD `280 GB`).

#### [MODIFY] [03-Replikasi-Baseline-KNN-Gaur.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/03-Replikasi-Baseline-KNN-Gaur.md), [06-Log-Training-Baseline-Gaur.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/06-Log-Training-Baseline-Gaur.md), [05-Eksperimen/README.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/README.md)
- Perbaiki kesalahan faktual yang ditemukan: `2020/2023/2024` -> `2023/2024`, `Peter Donnelly / University of Victoria` -> **`Patrick J. Donnelly / Oregon State University`**, dan perbarui tautan ke `11-Log-Replikasi-Murni-Gaur-DMDD.md`.

---

## 6. Verification Plan

### Automated Tests (Lokal)
```powershell
$py = "C:\dev\venvs\ta-experiment\Scripts\python.exe"
$exp = "D:\Kuliah\Semester 7\Tugas Akhir\Proposal Tugas Akhir\Eksperimen"
Set-Location $exp

# 1. Validasi statistik DMDD asli dari dataset\deezer.zip (harus 18.644 lagu)
& $py code/analyze_dmdd.py --dmdd-path "..\dataset\deezer.zip" --wandb-mode disabled

# 2. Unit test + lint
& $py -m pytest src/tests/test_baseline.py -v
& $py -m ruff check code src/models/baseline_gaur src/tests/test_baseline.py

# 3. Smoke run DMDD mood-only dengan algoritma ketat Gaur (12 rute dua arah, quick trials)
& $py code/run_baseline.py --dataset dmdd --dmdd-path "..\dataset\deezer.zip" --dmdd-mood-only --stage1-mode unique_coords --stage2-mode gaur_vector --outlier-mode kbins --pca-order after --no-pca --metrics euclidean manhattan cosine jaccard random --wandb-mode offline --output_dir "$env:TEMP\gaur_dmdd_single"
& $py code/run_quadrant_batch.py --dataset dmdd --dmdd-path "..\dataset\deezer.zip" --dmdd-mood-only --bidirectional --n-trials 2 --k-values 3 7 11 --n-values 5 12 --metrics euclidean manhattan cosine jaccard random --wandb-mode offline --output "$env:TEMP\gaur_dmdd_batch.csv"

# 4. Validasi JSON + AST seluruh sel gaur_dmdd_replication.ipynb
& $py -c "import ast, json, pathlib; nb=json.loads(pathlib.Path('src/notebooks/gaur_dmdd_replication.ipynb').read_text(encoding='utf-8')); [ast.parse(''.join(c['source']), filename=c['id']) for c in nb['cells'] if c['cell_type']=='code']; print('OK:', len(nb['cells']), 'cells')"
```

### Manual Verification
1. Cocokkan output `dmdd_distribution_stats.json` (total `18.644`, titik unik `~2.720`, frekuensi maks `~1.732`, sebaran 4 kuadran) dengan **Tabel 2 & Tabel 3** tesis Gaur (2023).
2. Setelah kode di-commit & di-push ke `origin/main`, buka **`gaur_dmdd_replication.ipynb`** di Google Colab Web (T4 GPU High-RAM) dan tekan `Run All` untuk merekam run penuh ke W&B + Drive.


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
