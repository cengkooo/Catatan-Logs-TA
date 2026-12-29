---
title: "Rencana setup environment murni (`redmibook-cpu`)"
type: plan
date: 2026-12-27
time_wib: "22:08"
status: implemented
category: eksperimen-env
topic: "Reschedule TA, Setup Env redmibook-cpu & Struktur Eksperimen"
conversation_id: 3e3191c8-3187-44ae-a91d-b575e4690996
source_artifact: "3e3191c8-3187-44ae-a91d-b575e4690996/implementation_plan_env.md"
daily_log: "[[2026-12-27]]"
prompt_history: "[[Prompt-2026-12-27]]"
paired_artifacts:
  - "[[BRIEF-2026-12-27-01-setup-env-redmibook-cpu-dan-eksperimen]]"
related_todolist:
  - "[[04-Phase-04-Coding-Eksperimen-DEAM]]"
related_folders:
  - "EXPERIMENT/"
  - "EXPERIMENT/.env.example/"
  - "EXPERIMENT/.env/"
  - "EXPERIMENT/.gitattributes/"
  - "EXPERIMENT/ENVIRONMENT.md/"
related_files:
  - "EXPERIMENT/.env"
  - "EXPERIMENT/.env.example"
  - "EXPERIMENT/.gitattributes"
  - "EXPERIMENT/ENVIRONMENT.md"
tags:
  - todolist
  - plan-artifact
  - eksperimen-env
  - status/implemented
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-12-27, 22:08 WIB
> - **Topik Sesi:** Reschedule TA, Setup Env redmibook-cpu & Struktur Eksperimen
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `3e3191c8-3187-44ae-a91d-b575e4690996/implementation_plan_env.md`
> - **Log Harian:** Daily Log: [[2026-12-27]] | Prompt History: [[Prompt-2026-12-27]]
> - **Pasangan Brief-Log:** [[BRIEF-2026-12-27-01-setup-env-redmibook-cpu-dan-eksperimen]]
> - **Catatan 09-todolist Terkait:** [[04-Phase-04-Coding-Eksperimen-DEAM]]
> - **Folder Terkait:** `EXPERIMENT/`, `EXPERIMENT/.env.example/`, `EXPERIMENT/.env/`, `EXPERIMENT/.gitattributes/`, `EXPERIMENT/ENVIRONMENT.md/`
> - **Berkas Terkait:** `EXPERIMENT/.env`, `EXPERIMENT/.env.example`, `EXPERIMENT/.gitattributes`, `EXPERIMENT/ENVIRONMENT.md`
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Rencana setup environment murni (`redmibook-cpu`)

## Goal Description
Menyiapkan environment laptop ini (`LAPTOP-7PGINF7R` / profil `redmibook-cpu`) sesuai [ENVIRONMENT.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/EXPERIMENT/ENVIRONMENT.md) **tanpa mengubah kode dan tanpa menjalankan eksperimen apa pun**.

### Temuan penting: hampir semuanya sudah terpasang
| Komponen | Status aktual | Lokasi |
| :--- | :--- | :--- |
| **`uv`** | **Sudah ada** (belum di `PATH`) | `C:\Users\kadarisman\.local\bin\uv.exe` |
| **Python 3.11.15** | **Sudah ada** | `%APPDATA%\uv\python\cpython-3.11.15-windows-x86_64-none` |
| **Warp** | **Sudah ada** | `%LOCALAPPDATA%\Programs\Warp\warp.exe` |
| **VS Code + 5 extension** (`Python`, `Pylance`, `Jupyter`, `Google Colab`, `Ruff`) | **Sudah ada** | `D:\Microsoft VS Code\bin\code.cmd` |
| **Git** | **Sudah ada** | `D:\Git\cmd\git.exe` |
| **Chocolatey** | **Sudah ada** | `C:\ProgramData\chocolatey\bin\choco.exe` |
| **Google Drive (`Tugas Akhir`)** | **Sudah ada** | `G:\My Drive\Tugas Akhir\` |
| **`ffmpeg`** | **Belum terpasang** | Pasang lewat `choco install ffmpeg -y` |
| **PowerShell 7 (`pwsh`)** | **Belum terpasang** | Opsional (`choco install powershell-core -y`) |
| **Venv `C:\dev\venvs\ta-experiment`** | **Belum dibuat** | Dibuat dengan `uv` + Python 3.11 |
| **`.env.example`, `.env`, `.gitattributes`** | **Belum dibuat** | Di folder `EXPERIMENT/` |

Total waktu eksekusi: sekitar **5 sampai 10 menit** (tergantung kecepatan unduhan `ffmpeg` dan paket Python).

---

## User Review Required

> [!IMPORTANT]
> Rencana ini **murni setup environment**: tidak menyentuh `deam_loader.py`, `deam_extractor.py`, `utils_cuda.py`, maupun menjalankan skrip eksperimen.

---

## Open Questions

> [!IMPORTANT]
> Konfirmasi singkat sebelum dijalankan:
> 1. **PowerShell 7 (`pwsh`):** mau ikut dipasang via `choco` atau pakai PowerShell 5.1 bawaan saja?
> 2. **Paket `torch`/`torchaudio` versi CPU di venv `redmibook-cpu`:** mau ikut dipasang sekarang (biar environment lengkap) atau dilewati dulu?

---

## Proposed Changes

### 1. PATH & Tool Sistem
- Tambahkan `C:\Users\kadarisman\.local\bin` ke User `PATH` agar perintah `uv` terbaca langsung di terminal mana pun.
- Jalankan `choco install ffmpeg -y` untuk memasang `ffmpeg` (dan `choco install powershell-core -y` bila dipilih pada Pertanyaan 1).

---

### 2. Virtualenv Lokal `C:\dev\venvs\ta-experiment`
- Buat venv terpisah di luar Google Drive dan Git memakai Python 3.11.15 yang sudah ada:
  ```powershell
  $env:UV_PROJECT_ENVIRONMENT = "C:\dev\venvs\ta-experiment"
  C:\Users\kadarisman\.local\bin\uv.exe venv --python 3.11.15 "C:\dev\venvs\ta-experiment"
  ```
- Pasang paket inti sesuai `ENVIRONMENT.md` ke venv tersebut memakai `uv pip install --python "C:\dev\venvs\ta-experiment\Scripts\python.exe"`:
  `numpy pandas scipy scikit-learn matplotlib tqdm librosa soundfile wandb PyYAML pydantic-settings python-dotenv ruff pytest nbstripout pre-commit pyarrow joblib pingouin seaborn rich`
  *(Ditambah `torch torchaudio` indeks CPU jika dipilih pada Pertanyaan 2.)*
- Setel variabel user `UV_PROJECT_ENVIRONMENT = C:\dev\venvs\ta-experiment` (opsional, biar otomatis konsisten setiap buka terminal).

---

### 3. File Konfigurasi Environment (di `EXPERIMENT/`)

#### [NEW] `EXPERIMENT/.env.example`
```dotenv
ENV_NAME=redmibook-cpu                   # redmibook-cpu | asus-3070ti | pc-5060ti | colab
DEAM_ROOT=D:\Kuliah\Semester 7\Tugas Akhir\Proposal Tugas Akhir\EXPERIMENT\Dataset\DEAM
WANDB_API_KEY=your_wandb_api_key_here
```

#### [NEW] `EXPERIMENT/.env`
Salinan lokal dari `.env.example` dengan `ENV_NAME=redmibook-cpu` dan `DEAM_ROOT` lokal.

#### [NEW] `EXPERIMENT/.gitattributes`
```gitattributes
* text=auto eol=lf
*.py text eol=lf
*.yaml text eol=lf
*.yml text eol=lf
*.json text eol=lf
*.md text eol=lf
```

---

## Verification Plan

### Automated Tests
1. Cek CLI aktif:
   `uv --version; ffmpeg -version; "C:\dev\venvs\ta-experiment\Scripts\python.exe" --version`
2. Cek import paket utama di venv (tanpa menjalankan eksperimen):
   `"C:\dev\venvs\ta-experiment\Scripts\python.exe" -c "import numpy, pandas, scipy, sklearn, librosa, soundfile, wandb, yaml, dotenv, pytest; print('ENV OK')"`
3. Cek `ruff --version` dan `pytest --version` di dalam venv.
4. Pastikan file `.env.example`, `.env`, dan `.gitattributes` ada di `EXPERIMENT/`.

### Manual Verification
1. Buka VS Code di folder `EXPERIMENT/` dan pilih interpreter Python: `C:\dev\venvs\ta-experiment\Scripts\python.exe`.
2. Buka terminal baru (atau Warp) dan pastikan perintah `uv --version` serta `ffmpeg -version` langsung jalan.


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
