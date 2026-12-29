---
title: "Walkthrough setup environment `redmibook-cpu`"
type: brief-log
date: 2026-12-27
time_wib: "23:05"
status: implemented
category: eksperimen-env
topic: "Reschedule TA, Setup Env redmibook-cpu & Struktur Eksperimen"
conversation_id: 3e3191c8-3187-44ae-a91d-b575e4690996
source_artifact: "3e3191c8-3187-44ae-a91d-b575e4690996/walkthrough.md"
daily_log: "[[2026-12-27]]"
prompt_history: "[[Prompt-2026-12-27]]"
paired_artifacts:
  - "[[PLAN-2026-12-27-01-reschedule-plan-2026-12-28]]"
  - "[[PLAN-2026-12-27-02-implementation-plan-env]]"
  - "[[PLAN-2026-12-27-03-implementation-plan-env-doc]]"
  - "[[PLAN-2026-12-27-04-implementation-plan-experiment-tree]]"
  - "[[PLAN-2026-12-27-05-implementation-plan-prep-tomorrow]]"
  - "[[PLAN-2026-12-27-06-implementation-plan-notebooks-readme]]"
related_todolist:
  - "[[04-Phase-04-Coding-Eksperimen-DEAM]]"
related_folders:
  - "EXPERIMENT/"
  - "EXPERIMENT/.env.example/"
  - "EXPERIMENT/.env/"
  - "EXPERIMENT/.gitattributes/"
  - "EXPERIMENT/.gitignore/"
  - "EXPERIMENT/AGENTS.md/"
  - "EXPERIMENT/CHANGELOG.md/"
  - "EXPERIMENT/ENVIRONMENT.md/"
  - "EXPERIMENT/LOGBOOK.md/"
  - "EXPERIMENT/PLAN-ENVIRONMENT.md/"
  - "EXPERIMENT/README.md/"
  - "EXPERIMENT/results/"
related_files:
  - "EXPERIMENT/.env"
  - "EXPERIMENT/.env.example"
  - "EXPERIMENT/.gitattributes"
  - "EXPERIMENT/.gitignore"
  - "EXPERIMENT/AGENTS.md"
  - "EXPERIMENT/CHANGELOG.md"
  - "EXPERIMENT/ENVIRONMENT.md"
  - "EXPERIMENT/LOGBOOK.md"
  - "EXPERIMENT/PLAN-ENVIRONMENT.md"
  - "EXPERIMENT/README.md"
  - "EXPERIMENT/results/EXPERIMENT_LOG.md"
  - "Eksperimen/src/notebooks/README.md"
  - "Slides/scripts/sync_experiment_assets.ps1"
  - "proposal-penelitian-andryano-123140205/chapters/chapter-3.tex"
  - "scripts/backup_sync_gdrive.ps1"
tags:
  - todolist
  - brief-log
  - eksperimen-env
  - status/implemented
---

> [!success] Metadata Brief / Walkthrough & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-12-27, 23:05 WIB
> - **Topik Sesi:** Reschedule TA, Setup Env redmibook-cpu & Struktur Eksperimen
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `3e3191c8-3187-44ae-a91d-b575e4690996/walkthrough.md`
> - **Log Harian:** Daily Log: [[2026-12-27]] | Prompt History: [[Prompt-2026-12-27]]
> - **Pasangan Plan:** [[PLAN-2026-12-27-01-reschedule-plan-2026-12-28]], [[PLAN-2026-12-27-02-implementation-plan-env]], [[PLAN-2026-12-27-03-implementation-plan-env-doc]], [[PLAN-2026-12-27-04-implementation-plan-experiment-tree]], [[PLAN-2026-12-27-05-implementation-plan-prep-tomorrow]], [[PLAN-2026-12-27-06-implementation-plan-notebooks-readme]]
> - **Catatan 09-todolist Terkait:** [[04-Phase-04-Coding-Eksperimen-DEAM]]
> - **Folder Terkait:** `EXPERIMENT/`, `EXPERIMENT/.env.example/`, `EXPERIMENT/.env/`, `EXPERIMENT/.gitattributes/`, `EXPERIMENT/.gitignore/`, `EXPERIMENT/AGENTS.md/`, `EXPERIMENT/CHANGELOG.md/`, `EXPERIMENT/ENVIRONMENT.md/`, `EXPERIMENT/LOGBOOK.md/`, `EXPERIMENT/PLAN-ENVIRONMENT.md/`, `EXPERIMENT/README.md/`, `EXPERIMENT/results/`
> - **Berkas Terkait:** `EXPERIMENT/.env`, `EXPERIMENT/.env.example`, `EXPERIMENT/.gitattributes`, `EXPERIMENT/.gitignore`, `EXPERIMENT/AGENTS.md`, `EXPERIMENT/CHANGELOG.md`, `EXPERIMENT/ENVIRONMENT.md`, `EXPERIMENT/LOGBOOK.md` (+7 lainnya di frontmatter)
> - **Navigasi:** [[00-Index-BRIEF-LOG]] | [[00-Index-PLAN]] | [[00-Index-Todolist]]

---

# Walkthrough setup environment `redmibook-cpu`

Setup environment murni sesuai [[PLAN-2026-12-27-02-implementation-plan-env|implementation_plan_env.md]] selesai dijalankan. **Tidak ada file kode eksperimen yang diubah dan tidak ada eksperimen yang dijalankan.**

## Perubahan yang dilakukan

1. **User `PATH` & variabel environment:**
   - Menambahkan `C:\Users\kadarisman\.local\bin` ke User `PATH` (`uv 0.12.12`).
   - Menyetel `UV_PROJECT_ENVIRONMENT` (User) ke `C:\dev\venvs\ta-experiment`.
2. **`ffmpeg` portabel (tanpa hak admin):**
   - `choco` membutuhkan elevated shell sehingga dibatalkan, lalu diganti unduhan resmi `ffmpeg-release-essentials.zip` (113,93 MB) via `curl.exe` ke `C:\Users\kadarisman\AppData\Local\Programs\ffmpeg\ffmpeg-9.1-essentials_build\bin` dan ditambahkan ke User `PATH`.
3. **Virtualenv lokal Python 3.11.15:**
   - Membuat venv terpisah di luar Google Drive/Git: `C:\dev\venvs\ta-experiment`.
   - Memasang 99 paket (termasuk `numpy`, `pandas`, `scipy`, `scikit-learn`, `matplotlib`, `tqdm`, `librosa`, `soundfile`, `wandb`, `PyYAML`, `pydantic-settings`, `python-dotenv`, `ruff`, `pytest`, `nbstripout`, `pre-commit`, `pyarrow`, `joblib`, `pingouin`, `seaborn`, dan `rich`).
4. **File konfigurasi di `EXPERIMENT/`:**
   - Menambahkan [.env.example](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/EXPERIMENT/.env.example) dan [.env](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/EXPERIMENT/.env) (`ENV_NAME=redmibook-cpu`, `DEAM_ROOT` lokal).
   - Menambahkan [.gitattributes](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/EXPERIMENT/.gitattributes) (aturan `eol=lf`).
   - Memperbarui [.gitignore](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/EXPERIMENT/.gitignore) agar mengabaikan `.env`, `.venv/`, dan `wandb/`.

## Yang diverifikasi & hasilnya

| Pemeriksaan | Hasil |
| :--- | :--- |
| `uv --version` | `uv 0.12.12 (c4be69153 2026-09-09 x86_64-pc-windows-msvc)` |
| `ffmpeg -version` | `ffmpeg version 9.1-essentials_build-www.gyan.dev` |
| `C:\dev\venvs\ta-experiment\Scripts\python.exe --version` | `Python 3.11.15` |
| `ruff --version` / `pytest --version` | `ruff 0.17.8` / `pytest 9.2.0` |
| Uji import 20 paket inti (tanpa menjalankan eksperimen) | `ENV OK` |
| `UV_PROJECT_ENVIRONMENT` (User) | `C:\dev\venvs\ta-experiment` |
| User `PATH` memuat `.local\bin` & `ffmpeg\...\bin` | `True` |
| File `.env`, `.env.example`, `.gitattributes`, `.gitignore` | Lengkap di `EXPERIMENT\` |

## Langkah manual singkat (bila perlu nanti)
- Buka terminal baru (atau Warp) agar User `PATH` terbaru terbaca, lalu cek `uv --version` dan `ffmpeg -version`.
- Di VS Code pada folder `EXPERIMENT/`, pilih interpreter Python `C:\dev\venvs\ta-experiment\Scripts\python.exe`.
- Isi `WANDB_API_KEY` asli di [EXPERIMENT/.env](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/EXPERIMENT/.env) saat sudah siap logging ke W&B.
- `torch`/`torchaudio` CPU dan PowerShell 7 sengaja tidak dipasang sesuai permintaan ringkas; keduanya bisa ditambahkan kapan saja dengan satu perintah.

---

## Dokumentasi `EXPERIMENT/ENVIRONMENT.md` (follow-up)

Setelah [PLAN-ENVIRONMENT.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/EXPERIMENT/PLAN-ENVIRONMENT.md) dipisahkan sebagai dokumen perencanaan, [ENVIRONMENT.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/EXPERIMENT/ENVIRONMENT.md) dibuat sebagai dokumentasi aktual environment dan tech stack eksperimen (247 baris, 17.991 byte):

- Profil 4 environment (`redmibook-cpu` terverifikasi lengkap; `asus-3070ti`, `pc-5060ti`, dan `colab` ditandai terencana/belum diverifikasi di mesin ini) plus diagram alur `mermaid`.
- Tabel alat sistem dan **27 paket inti/penunjang** (terkelompok per lapisan dari 99 paket terpasang) dengan versi aktual dan fungsinya di eksperimen TA.
- Struktur direktori aktual `EXPERIMENT/`, pemisahan penyimpanan (SSD lokal, GitHub, Google Drive), cheat sheet harian, catatan reproduksibilitas, dan paragraf **siap-rujuk Bab III** (*Perangkat Keras dan Perangkat Lunak Penelitian*).
- Checklist jujur item yang belum dikonfigurasi (`torch`/`torchaudio`, `WANDB_API_KEY` asli, `asus-3070ti`/`pc-5060ti`, `colab_runner.ipynb`, `deam_extracted_features.csv`, serta perbaikan prasyarat kode).

### Validasi `ENVIRONMENT.md`

| Pemeriksaan | Hasil |
| :--- | :--- |
| Cross-check versi 27 paket Python terhadap `uv pip list` | `27/27 cocok (Mismatches: [])` |
| Tidak ada em dash (`—`) | `False` (bersih) |
| Tidak ada kebocoran token/API key asli | `False` (bersih) |
| `PLAN-ENVIRONMENT.md` tetap utuh | `True` (`19.616` byte, tidak diubah) |

---

## Reorganisasi struktur `EXPERIMENT/` (follow-up, gaya `mctosima/ta_if_mct`)

Seluruh isi `EXPERIMENT/` sudah ditata ulang mengikuti konvensi [mctosima/ta_if_mct](https://github.com/mctosima/ta_if_mct.git) **tanpa `thesis/` dan `references/`**, dan tanpa folder `reviews/` (ditautkan langsung ke Obsidian `03-Bimbingan/`).

### Perubahan utama
- **Backup aman (Opsi A):** `Code/baseline_gaur/.git` dan `Code/baseline_gaur/wandb/` dipindahkan ke `arsip/baseline_gaur_git_backup_20261227/` dan `arsip/baseline_gaur_wandb_backup_20261227/`.
- **Struktur baru:** `code/` (5 entry point), `src/` (`configs/`, `data/{raw,processed,splits}/`, `models/{baseline_gaur,proposed_trajectory}/`, `notebooks/`, `scripts/`, `tests/`, `pyproject.toml`, `requirements.txt`), `results/` (`EXPERIMENT_LOG.md`, `figures/`, `tables/`, `playlists/`), dan `docs/` (`archive/` berisi catatan lama `todolist.md`, `traine1.md`, `fix_gdrive.md`, `Experiment-Baseline-KNN-Gaur-Todolist.md`).
- **Dokumen baru:** [README.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/EXPERIMENT/README.md), [AGENTS.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/EXPERIMENT/AGENTS.md), [CHANGELOG.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/EXPERIMENT/CHANGELOG.md), [LOGBOOK.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/EXPERIMENT/LOGBOOK.md), [EXPERIMENT_LOG.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/EXPERIMENT/results/EXPERIMENT_LOG.md), serta `README.md` ringkas di tiap subfolder.
- **Pembaruan path internal & konfigurasi:** `.gitignore`, `.env`, `.env.example`, `ENVIRONMENT.md`, `deam_loader.py`, `deam_extractor.py`, `proposed_generator.py`, `code/*.py`, dan `src/tests/test_baseline.py` (hanya penyesuaian path/import, tanpa mengubah logika algoritma).
- **Pembaruan 3 referensi eksternal:** [backup_sync_gdrive.ps1](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/scripts/backup_sync_gdrive.ps1), [sync_experiment_assets.ps1](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Slides/scripts/sync_experiment_assets.ps1), dan [chapter-3.tex](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/chapters/chapter-3.tex).
- Catatan: file `listdataset.md` sudah tidak ditemukan saat pemindahan berlangsung.

### Hasil verifikasi

| Pemeriksaan | Hasil |
| :--- | :--- |
| Nested `.git` di dalam `EXPERIMENT/` | `0` (bersih) |
| Jumlah MP3 DEAM di `src/data/raw/DEAM/DEAM_audio/MEMD_audio/` | `1802` (utuh) |
| `python -m py_compile` pada seluruh `.py` | Exit `0` (`24` file) |
| `ruff check --select E9,F63,F7,F82 code src` | `All checks passed!` (exit `0`) |
| `get_default_deam_path()` | `...\EXPERIMENT\src\data\raw\DEAM` |
| Seluruh sumber path di skrip backup & slides | `True` (6/6 ditemukan) |
| Em dash pada file Markdown baru & kebocoran secret | `0` em dash baru, `0` secret (`4` file docs lama dipindah apa adanya) |

---

## Kontrak runtime & notebook (`Eksperimen/src/notebooks/README.md`)

[README.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/src/notebooks/README.md) sudah diperbarui (`156` baris, `7.966` byte) menjadi panduan lengkap untuk manusia dan agen AI:

- Dimulai dari **kontrak hardware & probe runtime wajib** (`nvidia-smi`, `nproc`, `free -h`, `df -h /content`, Python/PyTorch/CUDA) + template pencatatan runtime Colab untuk disalin ke `ENVIRONMENT.md`.
- Urutan **Sel 0 sampai Sel 6** standar untuk `colab_runner.ipynb` (termasuk catatan faktual bahwa `DEAM.zip` belum ada di Google Drive `04_DATASET_DAN_FITUR\DEAM\`, aturan tidak menimpa PyTorch bawaan Colab, `WANDB_API_KEY` via Colab Secrets, dan eksekusi lewat `!python ...`).
- Checklist sebelum `Run All`, aturan `nbstripout`/fallback browser `drive.mount`, dan **prompt ringkas siap-copy untuk agen AI**.

### Validasi `src/notebooks/README.md`

| Pemeriksaan | Hasil |
| :--- | :--- |
| Tautan relatif | `4/4` valid (`Broken: []`) |
| Em dash (`—`) & kebocoran secret | `False` / `False` |


---

Navigasi: [[00-Index-BRIEF-LOG]] | [[00-Index-PLAN]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
