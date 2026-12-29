---
title: "Walkthrough: Replikasi Murni Baseline Shaurya Gaur (2023) pada DMDD & MSD Subset"
type: brief-log
date: 2026-12-29
time_wib: "17:53"
status: implemented
category: riset-baseline
topic: "Setup W&B/Colab, Replikasi Murni Gaur (DMDD) & Bedah Hasil"
conversation_id: 011303c0-e00f-4a4c-aa58-bac2a932adf9
source_artifact: "011303c0-e00f-4a4c-aa58-bac2a932adf9/walkthrough.md"
daily_log: "[[2026-12-29]]"
prompt_history: "[[Prompt-2026-12-29]]"
paired_artifacts:
  - "[[PLAN-2026-12-29-01-perbaikan-setup-env-wandb-colab-runner]]"
  - "[[PLAN-2026-12-29-02-gaur-parity-audit-and-plan]]"
  - "[[PLAN-2026-12-29-03-gaur-results-breakdown-plan]]"
related_todolist:
  - "[[06-Task-Baseline-KNN-Gaur]]"
  - "[[18-PLAN-LANJUTAN-2026-12-29-MANUAL-DAN-EKSEKUSI]]"
related_folders:
  - "Catatan-Memori/Catatan-Memori-Logs/"
  - "EXPERIMENT/"
  - "Eksperimen/"
  - "Eksperimen/CHANGELOG.md/"
  - "Eksperimen/README.md/"
  - "Eksperimen/code/"
  - "Eksperimen/pyproject.toml/"
  - "Eksperimen/results/"
  - "Eksperimen/src/"
related_files:
  - "Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/03-Replikasi-Baseline-KNN-Gaur.md"
  - "Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/06-Log-Training-Baseline-Gaur.md"
  - "Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/11-Log-Replikasi-Murni-Gaur-DMDD.md"
  - "Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/README.md"
  - "Eksperimen/CHANGELOG.md"
  - "Eksperimen/README.md"
  - "Eksperimen/code/analyze_dmdd.py"
  - "Eksperimen/code/run_baseline.py"
  - "Eksperimen/code/run_quadrant_batch.py"
  - "Eksperimen/code/run_trivial_baselines.py"
  - "Eksperimen/pyproject.toml"
  - "Eksperimen/results/EXPERIMENT_LOG.md"
  - "Eksperimen/src/configs/params_deam.json"
  - "Eksperimen/src/models/baseline_gaur/dmdd_loader.py"
  - "Eksperimen/src/models/baseline_gaur/metrics.py"
  - "Eksperimen/src/models/baseline_gaur/msd_extractor.py"
  - "Eksperimen/src/models/baseline_gaur/playlist_generator.py"
  - "Eksperimen/src/models/baseline_gaur/preprocessing.py"
tags:
  - todolist
  - brief-log
  - riset-baseline
  - status/implemented
---

> [!success] Metadata Brief / Walkthrough & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-12-29, 17:53 WIB
> - **Topik Sesi:** Setup W&B/Colab, Replikasi Murni Gaur (DMDD) & Bedah Hasil
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `011303c0-e00f-4a4c-aa58-bac2a932adf9/walkthrough.md`
> - **Log Harian:** Daily Log: [[2026-12-29]] | Prompt History: [[Prompt-2026-12-29]]
> - **Pasangan Plan:** [[PLAN-2026-12-29-01-perbaikan-setup-env-wandb-colab-runner]], [[PLAN-2026-12-29-02-gaur-parity-audit-and-plan]], [[PLAN-2026-12-29-03-gaur-results-breakdown-plan]]
> - **Catatan 09-todolist Terkait:** [[06-Task-Baseline-KNN-Gaur]], [[18-PLAN-LANJUTAN-2026-12-29-MANUAL-DAN-EKSEKUSI]]
> - **Folder Terkait:** `Catatan-Memori/Catatan-Memori-Logs/`, `EXPERIMENT/`, `Eksperimen/`, `Eksperimen/CHANGELOG.md/`, `Eksperimen/README.md/`, `Eksperimen/code/`, `Eksperimen/pyproject.toml/`, `Eksperimen/results/`, `Eksperimen/src/`
> - **Berkas Terkait:** `Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/03-Replikasi-Baseline-KNN-Gaur.md`, `Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/06-Log-Training-Baseline-Gaur.md`, `Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/11-Log-Replikasi-Murni-Gaur-DMDD.md`, `Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/README.md`, `Eksperimen/CHANGELOG.md`, `Eksperimen/README.md`, `Eksperimen/code/analyze_dmdd.py`, `Eksperimen/code/run_baseline.py` (+10 lainnya di frontmatter)
> - **Navigasi:** [[00-Index-BRIEF-LOG]] | [[00-Index-PLAN]] | [[00-Index-Todolist]]

---

# Walkthrough: Replikasi Murni Baseline Shaurya Gaur (2023) pada DMDD & MSD Subset

Seluruh perubahan kode, pengujian unit, eksperimen lokal DMDD mood-only + irisan MSD Subset (`224 × 78` fitur), notebook standalone `gaur_dmdd_replication.ipynb`, serta pencatatan ke `CHANGELOG.md`, `EXPERIMENT_LOG.md`, dan Obsidian `05-Eksperimen/` sudah selesai dijalankan.

---

## 1. Berkas yang Dibuat & Diubah

### Algoritma & Loader (`Eksperimen/src/models/baseline_gaur/`)
- [stage1_knn.py](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/src/models/baseline_gaur/stage1_knn.py): default `mode="unique_coords"` (`K` titik koordinat V-A unik, filter `visited_coords` + seluruh titik tujuan, kembalikan semua lagu pada `K` titik tersebut); tetap mendukung `mode="tracks"`.
- [stage2_selector.py](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/src/models/baseline_gaur/stage2_selector.py): default `stage2_mode="gaur_vector"` (`cand - ref` vs `(dest - ref) / remaining_steps` sesuai Gaur §7.2 Fig. 13), default `euclidean`, tambah `jaccard` (Weighted Jaccard Pers. 3 dengan pergeseran non-negatif) & `random`, hapus label keliru `Cosine -> Baseline Winner`.
- [playlist_generator.py](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/src/models/baseline_gaur/playlist_generator.py): meneruskan `stage1_mode`, `stage2_mode`, `visited_coords`, `target_audio_step`, dan `random_state`.
- [preprocessing.py](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/src/models/baseline_gaur/preprocessing.py): `outlier_mode="kbins"|"iqr_clip"` (`KBinsDiscretizer(20)` khusus kolom `> 5.5× IQR` dari median, bebas data leakage), `pca_order="after"|"before"`, `use_pca`; V-A tetap linear di `[-1, 1]`.
- [metrics.py](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/src/models/baseline_gaur/metrics.py): tambah `calculate_audio_smoothness_pcc()` (§8.2.1) dan catatan typo cetak Pers. (7) (`sqrt(N)` vs `sqrt(D)`).
- **[NEW]** [dmdd_loader.py](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/src/models/baseline_gaur/dmdd_loader.py): loader `deezer.zip` / folder / GitHub raw dengan validasi skema ketat, statistik Tabel 2 & 3 Gaur, serta dukungan `mood_only` dan `--features-csv` eksternal.
- **[NEW]** [msd_extractor.py](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/src/models/baseline_gaur/msd_extractor.py): ekstraktor `78` fitur MSD Gaur (§5.2.2) dari `.tar.gz` (termasuk `millionsongsubset.zip`), `.zip`, maupun folder `.h5`.

### Skrip CLI, Config, & Notebook Standalone
- **[NEW]** [analyze_dmdd.py](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/code/analyze_dmdd.py)
- [run_baseline.py](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/code/run_baseline.py), [run_quadrant_batch.py](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/code/run_quadrant_batch.py) (termasuk perbaikan penamaan file Wilcoxon agar output kustom tidak menimpa `batch_wilcoxon_metrics_dmdd.csv`), [run_trivial_baselines.py](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/code/run_trivial_baselines.py), [params_deam.json](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/src/configs/params_deam.json), [pyproject.toml](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/pyproject.toml) (extra `msd = ["h5py>=3.10.0"]`).
- **[NEW]** [gaur_dmdd_replication.ipynb](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/src/notebooks/gaur_dmdd_replication.ipynb) (9 sel idempotent, mengambil `deezer.zip` dari Google Drive mount dengan fallback raw GitHub, terpisah dari notebook perbandingan DEAM).
- [test_baseline.py](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/src/tests/test_baseline.py) (`test_15` sampai `test_19`).

### Pencatatan & Obsidian
- [CHANGELOG.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/CHANGELOG.md) (`[0.3.0]` & `[0.4.0]`).
- [EXPERIMENT_LOG.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/results/EXPERIMENT_LOG.md).
- **[NEW]** [11-Log-Replikasi-Murni-Gaur-DMDD.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/11-Log-Replikasi-Murni-Gaur-DMDD.md).
- Diperbarui: [03-Replikasi-Baseline-KNN-Gaur.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/03-Replikasi-Baseline-KNN-Gaur.md), [06-Log-Training-Baseline-Gaur.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/06-Log-Training-Baseline-Gaur.md) (`Patrick J. Donnelly / Oregon State University`), dan [05-Eksperimen/README.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/README.md).

---

## 2. Ringkasan Hasil Uji & Eksperimen Nyata

| Pemeriksaan / Eksperimen | Hasil Utama |
| :--- | :--- |
| `h5py` & `millionsongsubset.zip` | Format sebenarnya `.tar.gz`, `10.000` berkas `.h5`, **`224` lagu beririsan DMDD** (`h5py==3.16.0` terpasang) |
| `ruff check` & `gaur_dmdd_replication.ipynb` JSON/AST | **Lulus (`exit 0`, 9 sel valid)** |
| `pytest src/tests/test_baseline.py` | **19/19 lulus (`exit 0`)** |
| `analyze_dmdd.py` (`dataset/deezer.zip`) | **`18.644` lagu, `2.720` titik unik, freq max `1.732`, kuadran `6001/3638/5444/3561` & `502/832/1047/339` (cocok 6 desimal Tabel 2 & 3 Gaur)** |
| Batch DMDD Mood-Only (`4.500` playlist, 12 rute) | `Euclidean` PCC `0.9593` (`Var=0.000121`) vs `Cosine` PCC `0.9613` (`Var=0.000832`, ~7× kurang rata); `Random` `0.8918` (`0.000580`) |
| `MSD-224 × 78` fitur (`1.800` playlist, `kbins`, `pca_order=after`) | **Euclidean** Audio PCC **`0.3533`** / Var **`0.006825`**; Manhattan `0.3503` / `0.007327`; Cosine `0.3462` / **`0.012844`**; Jaccard **`0.3281`** / `0.010499`; Mood PCC Wilcoxon semua `p > 0.22` (tidak signifikan) |

*Catatan: file `src/data/processed/dmdd_msd_subset_78features.csv` (SHA-256 `280a8414e6e0b82ca381649144f9f8a250cef6c4d1909ead97ad0d3e5f887db6`) tersimpan lokal dan di-ignore Git.*


---

Navigasi: [[00-Index-BRIEF-LOG]] | [[00-Index-PLAN]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
