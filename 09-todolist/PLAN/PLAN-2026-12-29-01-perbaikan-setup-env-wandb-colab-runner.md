---
title: "Rencana Perbaikan Setup Environment, W&B, dan `colab_runner.ipynb`"
type: plan
date: 2026-12-29
time_wib: "16:21"
status: implemented
category: riset-baseline
topic: "Setup W&B/Colab, Replikasi Murni Gaur (DMDD) & Bedah Hasil"
conversation_id: 011303c0-e00f-4a4c-aa58-bac2a932adf9
source_artifact: "011303c0-e00f-4a4c-aa58-bac2a932adf9/implementation_plan.md"
daily_log: "[[2026-12-29]]"
prompt_history: "[[Prompt-2026-12-29]]"
paired_artifacts:
  - "[[BRIEF-2026-12-29-01-replikasi-murni-gaur-dmdd-msd224]]"
related_todolist:
  - "[[06-Task-Baseline-KNN-Gaur]]"
  - "[[18-PLAN-LANJUTAN-2026-12-29-MANUAL-DAN-EKSEKUSI]]"
related_folders:
  - "Catatan-Memori/Catatan-Memori-Logs/"
  - "Eksperimen/"
  - "Eksperimen/.pre-commit-config.yaml/"
  - "Eksperimen/ENVIRONMENT.md/"
  - "Eksperimen/code/"
  - "Eksperimen/pyproject.toml/"
  - "Eksperimen/src/"
  - "scripts/"
  - "scripts/backup_sync_gdrive.ps1/"
related_files:
  - "Catatan-Memori/Catatan-Memori-Logs/02-Daily-Logs/2026-12-28.md"
  - "Eksperimen/.pre-commit-config.yaml"
  - "Eksperimen/ENVIRONMENT.md"
  - "Eksperimen/code/analyze_intra_song.py"
  - "Eksperimen/code/run_baseline.py"
  - "Eksperimen/code/run_quadrant_batch.py"
  - "Eksperimen/code/run_trivial_baselines.py"
  - "Eksperimen/code/wandb_test.py"
  - "Eksperimen/pyproject.toml"
  - "Eksperimen/src/data/raw/DEAM.zip"
  - "Eksperimen/src/models/baseline_gaur/deam_extractor.py"
  - "Eksperimen/src/models/baseline_gaur/wandb_utils.py"
  - "Eksperimen/src/models/proposed_trajectory/proposed_generator.py"
  - "Eksperimen/src/notebooks/README.md"
  - "Eksperimen/src/notebooks/colab_runner.ipynb"
  - "scripts/backup_sync_gdrive.ps1"
tags:
  - todolist
  - plan-artifact
  - riset-baseline
  - status/implemented
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-12-29, 16:21 WIB
> - **Topik Sesi:** Setup W&B/Colab, Replikasi Murni Gaur (DMDD) & Bedah Hasil
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `011303c0-e00f-4a4c-aa58-bac2a932adf9/implementation_plan.md`
> - **Log Harian:** Daily Log: [[2026-12-29]] | Prompt History: [[Prompt-2026-12-29]]
> - **Pasangan Brief-Log:** [[BRIEF-2026-12-29-01-replikasi-murni-gaur-dmdd-msd224]]
> - **Catatan 09-todolist Terkait:** [[06-Task-Baseline-KNN-Gaur]], [[18-PLAN-LANJUTAN-2026-12-29-MANUAL-DAN-EKSEKUSI]]
> - **Folder Terkait:** `Catatan-Memori/Catatan-Memori-Logs/`, `Eksperimen/`, `Eksperimen/.pre-commit-config.yaml/`, `Eksperimen/ENVIRONMENT.md/`, `Eksperimen/code/`, `Eksperimen/pyproject.toml/`, `Eksperimen/src/`, `scripts/`, `scripts/backup_sync_gdrive.ps1/`
> - **Berkas Terkait:** `Catatan-Memori/Catatan-Memori-Logs/02-Daily-Logs/2026-12-28.md`, `Eksperimen/.pre-commit-config.yaml`, `Eksperimen/ENVIRONMENT.md`, `Eksperimen/code/analyze_intra_song.py`, `Eksperimen/code/run_baseline.py`, `Eksperimen/code/run_quadrant_batch.py`, `Eksperimen/code/run_trivial_baselines.py`, `Eksperimen/code/wandb_test.py` (+8 lainnya di frontmatter)
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Rencana Perbaikan Setup Environment, W&B, dan `colab_runner.ipynb`

## 1. Tujuan dan Konteks

Rencana ini merangkum akar masalah di balik gagalnya `Run All` pada `Eksperimen/src/notebooks/colab_runner.ipynb`, alasan hasil eksperimen belum pernah terkirim ke Weights & Biases (W&B), alasan kamu terus diarahkan ke Google Colab Web, serta daftar perbaikan yang diperlukan pada struktur `Eksperimen/`.

> [!NOTE]
> Di folder `Eksperimen/` tidak ada berkas `.log` terpisah karena `*.log` masuk `.gitignore`. Seluruh jejak error diambil dari catatan sesi `Catatan-Memori/Catatan-Memori-Logs/02-Daily-Logs/2026-12-28.md`, `08-Prompt-History/Prompt-2026-12-28.md`, dan `09-todolist/18-PLAN-LANJUTAN-2026-12-29-MANUAL-DAN-EKSEKUSI.md`, lalu dicocokkan langsung dengan kode di commit `0c43373`, isi arsip `DEAM.zip` lokal vs Google Drive, dan paket pada venv `C:\dev\venvs\ta-experiment`.

---

## 2. Diagnosis Akar Masalah

### A. Mengapa Selalu Direkomendasikan Google Colab Web?

Tiga fakta dari log 28 Desember 2026 dan batasan ekstensi `google.colab-0.9.7` di VS Code:

1. **Koneksi WebSocket putus di VS Code:** Log 28 Des mencatat `Error in websocket [Server sent no subprotocol]`, `read ECONNRESET`, dan `Canceled future` yang memutus sel setelah sekitar 23 detik.
2. **Fitur `google.colab` berbasis browser tidak didukung penuh di VS Code:**
   - `userdata.get("WANDB_API_KEY")` (Sel 6) memang bermasalah di ekstensi `google.colab` VS Code (`googlecolab/colab-vscode` issue #215) karena pengambilannya bergantung pada antarmuka web Colab.
   - `drive.mount("/content/drive")` (Sel 5) rawan macet atau gagal OAuth di VS Code (`colab-vscode` issue #219, #248, #363). Ekstensi menyediakan perintah Command Palette terpisah (`Colab: Mount Google Drive to Server`), bukan hanya pemanggilan Python `drive.mount()`.
3. **Alasan aslinya bukan kebutuhan GPU:** Untuk saat ini, seluruh pipeline baseline Gaur berjalan di **CPU** (`librosa`, `sklearn`, `scipy` `KD-Tree`). `deam_extractor.py` tidak memakai CUDA sama sekali. Colab Web direkomendasikan karena lebih stabil untuk koneksi panjang dan mendukung `userdata.get()` serta `drive.mount()`, bukan karena baseline membutuhkan GPU. Untuk komputasi sesungguhnya, PC lokal `pc-5060ti` atau laptop `asus-3070ti` (dengan ekstraksi paralel `joblib`) justru tidak terkena batas timeout Colab, OAuth Drive, atau `ECONNRESET`.

### B. Bug di `colab_runner.ipynb` dan Skrip yang Bikin `Run All` Tetap Gagal

| Prioritas | Lokasi | Masalah Aktual | Dampak Saat `Run All` |
| :---: | :--- | :--- | :--- |
| **P0** | `code/run_baseline.py`, `run_quadrant_batch.py`, `run_trivial_baselines.py`, `analyze_intra_song.py`, `deam_extractor.py` | **Tidak ada integrasi W&B sama sekali.** Hanya `code/wandb_test.py` yang mengimpor `wandb`, itu pun tidak dipanggil di notebook dan default `--mode offline`. | Meskipun `WANDB_API_KEY` diset di `.env`, `getpass`, atau Colab Secrets, tidak ada metrik, tabel, maupun plot eksperimen yang terkirim ke W&B. |
| **P0** | `colab_runner.ipynb` Sel 1 & Sel 5 | **Path & huruf besar-kecil `deam.zip` salah.** Notebook mencari `.../04_DATASET_DAN_FITUR/DEAM/deam.zip`, padahal lokasi asli di Drive adalah `G:\My Drive\Tugas Akhir\04_DATASET_DAN_FITUR\DEAM.zip` (huruf besar, satu tingkat di atas folder `DEAM/`). | Di Linux (Colab), `drive_zip_candidate.exists()` selalu `False`. Fallback jatuh ke `gdown --id ...`, padahal opsi `--id` sudah **dihapus di `gdown >= 5.0`**. |
| **P0** | `code/analyze_intra_song.py:18-25` | **Path dataset di-hardcode & gagal diam-diam.** Skrip mengabaikan `os.environ["DEAM_ROOT"]` dan CLI `--deam-root`. Jika file tidak ditemukan, skrip hanya `print("[ERROR]...")` lalu `return` dengan **exit code `0`**. | Di Colab (dataset ada di `/content/local_data/DEAM`), Sel 8 gagal diam-diam, lalu `!cat results/tables/deam_intra_song_stats.json` mencetak file lama `98,11%` yang masih ter-commit di Git seolah-olah hasil baru. |
| **P0** | `colab_runner.ipynb` Sel 3, 4, 5, 7, 8, 9, 10, 11 | **Magic `!` menelan exit code error.** Jupyter tidak menghentikan `Run All` saat perintah shell mengembalikan exit code non-nol. | Kegagalan `git clone`, `pip install`, `gdown`, `pytest`, atau `deam_extractor` berlanjut ke sel berikutnya lalu memicu error turunan seperti `FileNotFoundError: '/content/Eksperimen-TA'` atau `FEATURES_CSV.read_bytes()`. |
| **P1** | `colab_runner.ipynb` index 6 & 7 | **Dua sel W&B bertumpuk.** Commit `0c43373` menyisipkan sel `getpass.getpass("WANDB_API_KEY: ")` tepat sebelum Sel 6 (`userdata.get`). | `Run All` berhenti menunggu input manual di index 6 (atau hang di VS Code), lalu ditimpa logika Colab Secrets di sel berikutnya. |
| **P1** | `colab_runner.ipynb` index 8, Sel 5, Sel 11 | **Ketergantungan state implisit antar sel.** Sel 5 memakai `os.environ` tanpa `import os`; Sel 11 memakai `Path` tanpa `from pathlib import Path`; index 8 adalah sel duplikat `os.chdir(REPO_DIR)` sisa tambalan `%cd`. | Gagal `NameError` bila dijalankan parsial setelah restart kernel; alur notebook jadi membingungkan. |
| **P1** | `src/models/baseline_gaur/deam_extractor.py:152-194` | **Ekstraksi sekuensial 1 core & tanpa checkpoint berkala.** Tidak memakai `joblib.Parallel` meskipun `joblib` sudah dipasang. `partial.csv` hanya ditulis saat terjadi error (`if failed_records:`). | Ekstraksi 1.802 MP3 jadi sangat lambat dan rawan hilang semua progres bila runtime Colab putus sebelum file ke-1.802. |
| **P1** | `code/run_baseline.py:213` | `winning_df = playlist_dict["Stage 2: Cosine"]` di-hardcode. | Crash `KeyError` bila `METRICS` di Sel 1 diubah tanpa menyertakan `"cosine"`. |
| **P2** | `colab_runner.ipynb` metadata (`0c43373`) | Colab memakai **Python `3.13.18`**, sedangkan lokal memakai **Python `3.11.15`**. Sel 4 memasang paket tanpa `--upgrade` terkontrol atau batas versi. | Rawan bentrok wheel/API antara `numba`, `llvmlite`, `librosa`, dan `pingouin` di runtime Python 3.13. |
| **P2** | `src/models/proposed_trajectory/proposed_generator.py:114` | Masih memakai `current_step=current_step` (bug *off-by-one* Pers. 5 yang sudah diperbaiki di `baseline_gaur/playlist_generator.py`). | Berpotensi merusak perbandingan saat nanti masuk eksperimen metode usulan. |

### C. Masalah Setup Environment dan Workflow di `Eksperimen/`

1. **Dependensi dan tooling terpecah, tidak berada di root `Eksperimen/`:**
   - `src/pyproject.toml` dan `src/requirements.txt` masih berformat lama (`baseline-gaur-deam`) di dalam `src/`, belum memuat `wandb`, `pyyaml`, `pydantic-settings`, `python-dotenv`, `pyarrow`, `joblib`, `pingouin`, `seaborn`, `rich`, `gdown`, `ruff`, `pytest`, `nbstripout`, dan `pre-commit`, serta belum memisahkan extra `cpu` vs `cuda` (`cu128`).
   - Tidak ada `.pre-commit-config.yaml`, konfigurasi `[tool.ruff]`/`[tool.pytest.ini_options]`, maupun git hook `nbstripout`. Akibatnya commit `0c43373` ikut mengubah metadata `kernelspec`/`language_info` notebook.
   - Di terminal PowerShell default, `ruff`, `pytest`, `nbstripout`, dan `pre-commit` tidak otomatis berada di `PATH` sebelum venv `C:\dev\venvs\ta-experiment` diaktifkan.
2. **Duplikasi dan beda struktur arsip `DEAM.zip` (3 salinan):**
   - `Eksperimen/src/data/raw/DEAM.zip`: `1,38 GB`, `5.412` entri (`DEAM/DEAM_Annotations/...` + `DEAM/DEAM_audio/...`).
   - `dataset/DEAM.zip`: `1,97 GB`, `7.214` entri (tanpa prefix `DEAM/`, ada tambahan `features/features` `1.802` file).
   - `G:\My Drive\Tugas Akhir\04_DATASET_DAN_FITUR\DEAM.zip`: `1,97 GB` (sama ukuran dengan `dataset/DEAM.zip`, plus folder ter-ekstrak `04_DATASET_DAN_FITUR\DEAM\`).
3. **File konfigurasi tidak terhubung:** `src/configs/params_deam.json` tidak dibaca skrip mana pun; default hyperparameter diduplikasi di tiga `argparse` dan Sel 1 notebook.
4. **Output lama masih ter-commit di Git:** `results/tables/deam_intra_song_stats.json` (masih `98,11%`), `metrics_comparison_deam.csv`, dan `batch_quadrant_experiments_deam.csv` (hasil sebelum patch `576fb47`) tetap ikut ter-clone ke Colab. Ketika skrip gagal diam-diam, angka lama tetap terbaca.
5. **Dokumentasi dan skrip backup tertinggal:** `src/notebooks/README.md` masih menulis `colab_runner.ipynb` belum dibuat dan `DEAM.zip` belum di Drive. `scripts/backup_sync_gdrive.ps1` belum menyalin `batch_wilcoxon_metrics_deam.csv`, `trivial_baselines_comparison_deam.csv`, `deam_intra_song_stats.json`, dan file `.sha256`.

---

## 3. Arsitektur Target Workflow

```mermaid
flowchart LR
    A["Single Source Config<br/>(src/configs/params_deam.json + .env)"] --> B["Helper W&B Bersama<br/>(src/utils/wandb_logger.py)"]
    B --> C["CLI Fail-Closed<br/>(subprocess.run check=True)"]
    C --> D["analyze_intra_song.py<br/>(hormati DEAM_ROOT)"]
    C --> E["deam_extractor.py<br/>(joblib paralel + checkpoint)"]
    C --> F["run_baseline / batch / trivial<br/>(log metrik, tabel, PNG ke W&B)"]
    G["Launcher Tipis<br/>(colab_runner.ipynb / lokal)"] --> C
    F --> H["W&B Cloud / Offline"]
    F --> I["Backup Google Drive / lokal"]
```

---

## 4. Perubahan yang Diperlukan (Menunggu Konfirmasi Sebelum Dieksekusi)

### Komponen 1: Helper W&B & Penguatan Fail-Closed di `code/`

#### [NEW] `Eksperimen/src/models/baseline_gaur/wandb_utils.py`
Menyediakan helper ringkas yang dipakai seluruh skrip CLI (dan nanti `proposed_trajectory`):
- `init_wandb_run(job_type, config, tags, mode)` yang membaca `WANDB_API_KEY`, `WANDB_MODE`, `WANDB_ENTITY`, dan `WANDB_PROJECT` dari environment / `.env`.
- Default aman: jika `--wandb-mode auto`, pakai `online` bila `WANDB_API_KEY` valid (bukan placeholder), selain itu fallback ke `offline` dengan peringatan eksplisit (tidak crash, tidak diam-diam mengklaim cloud sync).
- Otomatis menyertakan `get_runtime_metadata()` (`env_name`, `device_type`, `gpu_name`, `torch_version`, `cuda_version`, `python_version`, `git_commit_sha`).
- Menyediakan fungsi log tabel (`pd.DataFrame` → `wandb.Table`), gambar (`wandb.Image`), dan checksum SHA-256 dataset fitur.

#### [MODIFY] `Eksperimen/code/analyze_intra_song.py`
- Terima `--deam-root` dan fallback ke `get_default_deam_path()` (agar membaca env `DEAM_ROOT` di Colab).
- Ubah `print("[ERROR]..."); return` menjadi `raise FileNotFoundError(...)` agar gagal dengan exit code non-nol.
- Terima `--output` dan flag W&B opsional (`--wandb-mode`, `--wandb-run-name`).

#### [MODIFY] `Eksperimen/code/run_baseline.py`
- Hapus hardcode `"Stage 2: Cosine"` di baris 213: pilih `"Stage 2: Cosine"` bila ada, selain itu ambil metrik pertama di `playlist_dict`.
- Tambahkan flag `--wandb-mode` (`auto|online|offline|disabled`) dan `--wandb-group`, log ringkasan `Smoothness`, `Evenness`, tabel `metrics_comparison_deam.csv`, dan plot `baseline_deam_traversal_plot.png` ke W&B.
- Simpan `feature_source` dan `features_csv_sha256` ke `config` W&B agar data sintetis tidak pernah tercampur dengan data DEAM asli.

#### [MODIFY] `Eksperimen/code/run_quadrant_batch.py`
- Tambahkan flag `--wandb-mode` dan `--wandb-group`.
- Log metrik agregat per rute/metrik, `batch_quadrant_experiments_deam.csv`, dan `batch_wilcoxon_metrics_deam.csv` ke W&B.

#### [MODIFY] `Eksperimen/code/run_trivial_baselines.py`
- Tambahkan flag `--wandb-mode` dan `--wandb-group`.
- Log ringkasan `random_walk`, `stage1_only`, dan `valence_sorted` ke W&B.

#### [MODIFY] `Eksperimen/code/wandb_test.py`
- Selaraskan agar memakai `wandb_utils.py` dan tambahkan pengecekan mode `online` dengan pesan yang jelas.

---

### Komponen 2: Percepatan & Ketahanan `deam_extractor.py`

#### [MODIFY] `Eksperimen/src/models/baseline_gaur/deam_extractor.py`
- Tambahkan parameter `--n-jobs` (default `-1` atau `max(1, os.cpu_count() - 1)`) memakai `joblib.Parallel` agar ekstraksi 1.802 MP3 di Colab High-RAM / PC lokal jauh lebih cepat.
- Tambahkan **checkpointing berkala** (`--checkpoint-every 100`, menyimpan `<stem>.partial.csv` dan otomatis *resume* melewati `song_id` yang sudah valid bila sesi Colab sempat terputus).
- Tambahkan flag `--skip-existing` opsional dan pastikan setiap error tetap fail-fast sesuai guardrail anti-data-palsu.

---

### Komponen 3: Perbaikan Total `Eksperimen/src/notebooks/colab_runner.ipynb`

#### [MODIFY] `Eksperimen/src/notebooks/colab_runner.ipynb`
Merapikan menjadi 10 sel bersih yang **idempotent** (aman ditekan `Run All` berkali-kali, baik di Colab Web maupun lokal):
1. **Sel 0 (Markdown):** Catatan mode *thin launcher*, perbandingan Colab Web vs lokal, dan aturan runtime (CPU High-RAM cukup untuk baseline).
2. **Sel 1 (`CONFIG`):** Satu sumber kebenaran termasuk `DRIVE_ZIP_PATH = Path("/content/drive/MyDrive/Tugas Akhir/04_DATASET_DAN_FITUR/DEAM.zip")` (huruf besar, path asli), `DRIVE_BACKUP_DIR`, `WANDB_MODE = "auto"`, `WANDB_PROJECT`, `N_JOBS = -1`, plus helper `run_cmd(cmd)` berbasis `subprocess.run(..., check=True)` yang **melempar error langsung** bila exit code != 0 dan menampilkan stdout/stderr secara langsung.
3. **Sel 2 (Hardware & Python Probe):** Cek `nvidia-smi`, `nproc`, `free -h`, `df -h /content`, serta peringatan eksplisit bila Python >= 3.13 terdeteksi.
4. **Sel 3 (Repo Sync):** Clone (dengan pesan instruksi jelas bila repo *private* / dukungan `GITHUB_TOKEN` env) dan `os.chdir(REPO_DIR)` yang selalu dieksekusi di dalam helper `ensure_repo_cwd()` sebelum setiap perintah CLI.
5. **Sel 4 (Install Paket Ringan):** `apt-get install -y ffmpeg` dan `pip install -q --upgrade "gdown>=5.2" librosa soundfile numba pingouin wandb pyyaml pydantic-settings python-dotenv pyarrow joblib seaborn rich tqdm` (tetap tanpa menyentuh `torch`/`torchaudio` bawaan Colab).
6. **Sel 5 (Dataset DEAM Fail-Fast):**
   - Mendukung deteksi Drive mount yang sudah ada (menghindari hang ulang), salin `DRIVE_ZIP_PATH` (cek `DEAM.zip` lalu fallback `deam.zip`).
   - Fallback download `gdown` **tanpa flag `--id`**: `run_cmd(["gdown", DEAM_ZIP_DRIVE_ID, "-O", str(LOCAL_ZIP)])`.
   - Verifikasi `mp3_count == 1802` dan keberadaan 4 CSV anotasi statis/dinamis; set `os.environ["DEAM_ROOT"]`.
7. **Sel 6 (W&B Auth Terpadu — 1 Sel Saja):**
   - Hapus sel duplikat `getpass` dan sel duplikat `os.chdir`.
   - Urutan prioritas: (1) `os.environ.get("WANDB_API_KEY")` / `.env` → (2) `google.colab.userdata.get("WANDB_API_KEY")` jika berjalan di Colab Web → (3) fallback eksplisit ke `WANDB_MODE="offline"` (bukan hang di `getpass` saat `Run All`).
   - Jalankan `python code/wandb_test.py --mode <resolved>` untuk memastikan konektivitas W&B **sebelum** ekstraksi 1.802 MP3 dimulai.
8. **Sel 7 (Unit Test & Analisis Intra-Lagu):**
   - `run_cmd([sys.executable, "-m", "pytest", "src/tests/test_baseline.py", "-v"])`
   - `run_cmd([sys.executable, "code/analyze_intra_song.py", "--deam-root", str(deam_root), "--wandb-mode", WANDB_MODE])`
   - Verifikasi asersi JSON: `total_songs == 1802`, `quadrant_crossing_percentage` bukan nilai lama `98.11`.
9. **Sel 8 (Ekstraksi Fitur DEAM + Checkpoint + SHA-256):**
   - Cek Drive backup CSV + validasi SHA-256 dulu; jika belum ada, jalankan `deam_extractor` paralel (`--n-jobs {N_JOBS}`, `--checkpoint-every 100`) dan langsung backup `.csv` + `.csv.sha256` ke Google Drive.
10. **Sel 9 (Re-Run Baseline + Batch 810 + Trivial Baselines + W&B Sync + Arsip Drive):**
    - Jalankan ketiga skrip CLI dengan `--wandb-mode` dan `--wandb-group` yang sama agar mudah dibandingkan di dashboard W&B.
    - Preview tabel + plot, lalu arsipkan semua output (termasuk `batch_wilcoxon_metrics_deam.csv`, `trivial_baselines_comparison_deam.csv`, `deam_intra_song_stats.json`) ke Google Drive.
    - Setiap sel mengimpor sendiri dependensi standarnya (`os`, `Path`, `sys`) agar aman dijalankan parsial.

---

### Komponen 4: Perapian Environment & Workflow Root `Eksperimen/`

#### [NEW] `Eksperimen/pyproject.toml` *(menggantikan posisi usang `src/pyproject.toml`)*
- Satukan semua dependensi inti (termasuk `wandb`, `pyyaml`, `pydantic-settings`, `python-dotenv`, `pyarrow`, `joblib`, `pingouin`, `seaborn`, `rich`, `gdown>=5.2`).
- Pisahkan extra/dependency-group `dev` (`ruff`, `pytest`, `nbstripout`, `pre-commit`), `cpu`, dan `cuda` (`cu128` untuk RTX 3070 Ti & RTX 5060 Ti).
- Tambahkan konfigurasi `[tool.ruff]` dan `[tool.pytest.ini_options]`.

#### [NEW] `Eksperimen/.pre-commit-config.yaml`
- Pasang hook `nbstripout` (supaya output/token/metadata berantakan di `.ipynb` tidak masuk Git) dan `ruff`.

#### [MODIFY] `Eksperimen/src/notebooks/README.md` & `Eksperimen/ENVIRONMENT.md`
- Sinkronkan status aktual `colab_runner.ipynb`, path `DEAM.zip`, sintaks `gdown` v5, dan batasan VS Code `google.colab` (`userdata.get`, `drive.mount`).

#### [MODIFY] `scripts/backup_sync_gdrive.ps1`
- Tambahkan penyalinan `batch_wilcoxon_metrics_deam.csv`, `trivial_baselines_comparison_deam.csv`, `deam_intra_song_stats.json`, dan `deam_extracted_features.csv.sha256`.

#### [OPTIONAL / Perlu Konfirmasi] Perbaikan `Eksperimen/src/models/proposed_trajectory/proposed_generator.py:114`
- Ubah `current_step=current_step` menjadi `current_step=current_step - 1` (konsisten dengan `baseline_gaur/playlist_generator.py`).

#### [MANUAL — Bersih-bersih Duplikat `DEAM.zip`]
- Setelah kamu memastikan arsip mana yang dijadikan standar (lokal `1,38 GB` vs `dataset/DEAM.zip` `1,97 GB` / Google Drive `1,97 GB`), hapus duplikat yang tidak terpakai agar hemat ruang dan tidak membingungkan path.

---

## 5. Pertanyaan Terbuka (Wajib Dijawab Sebelum Eksekusi)

> [!IMPORTANT]
> Jawaban kamu atas 4 poin ini menentukan detail implementasi final:

1. **Mesin utama untuk re-run baseline Gaur:** Tetap pakai **Google Colab Web (CPU High-RAM)** untuk saat ini, atau langsung alihkan eksekusi ke **PC `pc-5060ti` / laptop `asus-3070ti`** lokal? *(Catatan: perbaikan `colab_runner.ipynb` tetap dikerjakan supaya jalur cloud cadangan siap pakai.)*
2. **Visibilitas repo `cengkooo/Eksperimen-TA`:** Publik atau *private*? Jika *private*, mau tambah dukungan `GITHUB_TOKEN` di Sel 3?
3. **Isi yang di-log ke W&B:** Cukup metrik + `wandb.Table` (ringkasan CSV) + plot PNG + metadata/SHA-256, atau sekalian unggah `deam_extracted_features.csv` sebagai `wandb.Artifact`?
4. **Cakupan perbaikan tahap ini:** Kerjakan seluruh komponen 1–4 sekaligus (termasuk `pyproject.toml` root + `.pre-commit-config.yaml` + paralelisasi `joblib` + patch `proposed_generator.py`), atau cukup perbaikan minimum di Komponen 1–3 dulu agar `colab_runner.ipynb` dan W&B segera jalan?
5. **Konfirmasi sumber `DEAM.zip` (`1iRwIFBwCChfRGdBA2fjfxoRGqJXC6l03`):** File ID tersebut merujuk ke `G:\My Drive\Tugas Akhir\04_DATASET_DAN_FITUR\DEAM.zip` (`1,97 GB`, tanpa prefix folder `DEAM/`), benar?

---

## 6. Rencana Verifikasi

### Pengujian Otomatis Lokal (setelah approval & implementasi)
```powershell
$py = "C:\dev\venvs\ta-experiment\Scripts\python.exe"
$exp = "D:\Kuliah\Semester 7\Tugas Akhir\Proposal Tugas Akhir\Eksperimen"

# 1. Validasi sintaks & JSON notebook
& $py -m py_compile "$exp\code\analyze_intra_song.py" "$exp\code\run_baseline.py" "$exp\code\run_quadrant_batch.py" "$exp\code\run_trivial_baselines.py" "$exp\code\wandb_test.py" "$exp\src\models\baseline_gaur\deam_extractor.py" "$exp\src\models\baseline_gaur\wandb_utils.py"
& $py -c "import json, pathlib; nb=json.loads(pathlib.Path(r'$exp\src\notebooks\colab_runner.ipynb').read_text(encoding='utf-8')); print('Cells:', len(nb['cells']))"

# 2. Unit test + lint
& $py -m pytest "$exp\src\tests\test_baseline.py" -v
& $py -m ruff check "$exp\code" "$exp\src"

# 3. Uji fail-closed analyze_intra_song.py dengan DEAM_ROOT palsu (wajib exit code != 0)
& $py "$exp\code\analyze_intra_song.py" --deam-root "C:\path_tidak_ada" --wandb-mode disabled

# 4. Uji paralel + checkpoint extractor pada 4 klip DEAM asli ke folder temp
& $py -m src.models.baseline_gaur.deam_extractor --limit 4 --n-jobs 2 --checkpoint-every 2 --output "$env:TEMP\deam_4_check.csv"

# 5. Dry-run W&B mode offline + synthetic pipeline (khusus cek integrasi logging, bukan hasil Bab IV)
& $py "$exp\code\run_baseline.py" --allow-synthetic --metrics euclidean --wandb-mode offline --output_dir "$env:TEMP\baseline_dryrun"
& $py "$exp\code\wandb_test.py" --mode offline
```

### Verifikasi Manual (End-to-End di Colab Web)
1. Buka `colab_runner.ipynb` di **Google Colab Web** (runtime **CPU High-RAM**), set Secret `WANDB_API_KEY` (aktif *Notebook access*).
2. Klik **Runtime → Run all** tanpa menyentuh sel mana pun di tengah proses.
3. Pastikan:
   - Sel 5 menemukan `DEAM.zip` (atau `gdown` tanpa `--id` sukses) dan mencetak `jumlah MP3 = 1802`.
   - Sel 6 lolos `wandb_test.py --mode online` (bila Secret diset).
   - Sel 7 meluluskan `pytest` 12/12 dan `analyze_intra_song.py` menghasilkan `18,76%` (`338 / 1.802`), bukan `98,11%`.
   - Sel 8 menghasilkan `deam_extracted_features.csv` (1.802 baris × 16 kolom) + `.sha256` di lokal Colab dan Google Drive.
   - Sel 9 mengirim run ke `andryanoshevchenkolimbong-itera/TA-123140205-KNN-GAUR-DEAM` di W&B dan menyalin seluruh CSV, JSON, dan PNG ke Drive.
4. Matikan runtime Colab (`Disconnect and delete runtime`) setelah seluruh file terverifikasi di Drive.


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
