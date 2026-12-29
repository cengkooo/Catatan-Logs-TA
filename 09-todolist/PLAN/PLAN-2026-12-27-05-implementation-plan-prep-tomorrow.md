---
title: "Rencana persiapan akhir agar kerja besok langsung jalan"
type: plan
date: 2026-12-27
time_wib: "23:00"
status: implemented
category: eksperimen-env
topic: "Reschedule TA, Setup Env redmibook-cpu & Struktur Eksperimen"
conversation_id: 3e3191c8-3187-44ae-a91d-b575e4690996
source_artifact: "3e3191c8-3187-44ae-a91d-b575e4690996/implementation_plan_prep_tomorrow.md"
daily_log: "[[2026-12-27]]"
prompt_history: "[[Prompt-2026-12-27]]"
paired_artifacts:
  - "[[BRIEF-2026-12-27-01-setup-env-redmibook-cpu-dan-eksperimen]]"
related_todolist:
  - "[[04-Phase-04-Coding-Eksperimen-DEAM]]"
related_folders:
  - "Catatan-Memori/Catatan-Memori-Logs/"
  - "EXPERIMENT/"
  - "Eksperimen/"
  - "Eksperimen/.env/"
  - "Eksperimen/.vscode/"
  - "Eksperimen/AGENTS.md/"
  - "Eksperimen/CHANGELOG.md/"
  - "Eksperimen/ENVIRONMENT.md/"
  - "Eksperimen/README.md/"
  - "Eksperimen/src/"
  - "Slides/"
  - "Slides/scripts/"
related_files:
  - "Catatan-Memori/Catatan-Memori-Logs/01-Sprints/Sprint-2-Bab2-Baseline.md"
  - "Eksperimen/.env"
  - "Eksperimen/.vscode/settings.json"
  - "Eksperimen/AGENTS.md"
  - "Eksperimen/CHANGELOG.md"
  - "Eksperimen/ENVIRONMENT.md"
  - "Eksperimen/README.md"
  - "Eksperimen/src/data/raw/README.md"
  - "Slides/scripts/sync_experiment_assets.ps1"
tags:
  - todolist
  - plan-artifact
  - eksperimen-env
  - status/implemented
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-12-27, 23:00 WIB
> - **Topik Sesi:** Reschedule TA, Setup Env redmibook-cpu & Struktur Eksperimen
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `3e3191c8-3187-44ae-a91d-b575e4690996/implementation_plan_prep_tomorrow.md`
> - **Log Harian:** Daily Log: [[2026-12-27]] | Prompt History: [[Prompt-2026-12-27]]
> - **Pasangan Brief-Log:** [[BRIEF-2026-12-27-01-setup-env-redmibook-cpu-dan-eksperimen]]
> - **Catatan 09-todolist Terkait:** [[04-Phase-04-Coding-Eksperimen-DEAM]]
> - **Folder Terkait:** `Catatan-Memori/Catatan-Memori-Logs/`, `EXPERIMENT/`, `Eksperimen/`, `Eksperimen/.env/`, `Eksperimen/.vscode/`, `Eksperimen/AGENTS.md/`, `Eksperimen/CHANGELOG.md/`, `Eksperimen/ENVIRONMENT.md/`, `Eksperimen/README.md/`, `Eksperimen/src/`, `Slides/`, `Slides/scripts/`
> - **Berkas Terkait:** `Catatan-Memori/Catatan-Memori-Logs/01-Sprints/Sprint-2-Bab2-Baseline.md`, `Eksperimen/.env`, `Eksperimen/.vscode/settings.json`, `Eksperimen/AGENTS.md`, `Eksperimen/CHANGELOG.md`, `Eksperimen/ENVIRONMENT.md`, `Eksperimen/README.md`, `Eksperimen/src/data/raw/README.md` (+1 lainnya di frontmatter)
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Rencana persiapan akhir agar kerja besok langsung jalan

## Goal Description
Menghilangkan seluruh hambatan teknis kecil yang masih tersisa setelah audit malam ini (27 Des 2026), sehingga besok (**Senin, 28 Des 2026, `08.30 WIB`**) kamu tinggal buka VS Code / Warp dan langsung fokus ke substansi (**input Bimbingan #1 di TASYS, perbaikan kode `Padat-1B`, dan rombak Bab I + audit sitasi**).

### Kabar bagus dari audit repo barusan
- **`Eksperimen`** sudah bersih di Git: `remote = https://github.com/cengkooo/Eksperimen-TA.git`, `dirty = 0`, **`67` file tracked**, **`0` file `DEAM_Annotations`**!
- Setup **`redmibook-cpu`** (`uv 0.12.12`, `ffmpeg 9.1`, venv Python `3.11.15`, 99 paket, `.env`, `.gitattributes`, `.gitignore`, `ENVIRONMENT.md`) **sudah selesai malam ini**. Jadi besok pagi kamu hemat hampir 1 blok penuh (`Padat-1A` tinggal urus input Bimbingan #1 di TASYS).

### Hambatan nyata yang ditemukan malam ini
1. **`Eksperimen/.vscode/settings.json` belum ada:** saat membuka folder `Eksperimen/`, VS Code bisa otomatis memilih Python `3.15` sistem (salah) alih-alih `C:\dev\venvs\ta-experiment\Scripts\python.exe`, belum mengaktifkan format LF (`"\n"`), Ruff, maupun folder `pytest` (`src/tests`).
2. **Root `.vscode/settings.json` belum punya default interpreter Python TA.**
3. **Sisa referensi path lama `EXPERIMENT/`** masih tersebar di `Eksperimen/{README,AGENTS,CHANGELOG,ENVIRONMENT}.md`, komentar `Slides/scripts/sync_experiment_assets.ps1`, dan `Catatan-Memori-Logs/01-Sprints/Sprint-{1,2,5,6}.md`.
4. **Checklist `Sprint-2-Bab2-Baseline.md` masih menandai `P1-A` (setup `redmibook-cpu`) belum selesai**, padahal sudah tuntas malam ini.
5. **4 repo lain punya perubahan belum ter-commit** (`proposal-penelitian-andryano-123140205`: `21`, `Catatan-Memori-Logs`: `48`, `administrasi-ta`: `11`, `Slides`: `5`).

---

## User Review Required

> [!IMPORTANT]
> **Yang tetap butuh tanganmu sendiri (tidak bisa diotomatisasi):**
> 1. Isi `WANDB_API_KEY` asli di [Eksperimen/.env](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/.env) (jangan kirim API key di chat).
> 2. Login **TASYS ITERA** besok untuk mencatat & mengajukan verifikasi **Bimbingan #1** (Rabu, 16 Des 2026).
> 3. Commit/push perubahan lokal di 4 repo lain (terutama `Catatan-Memori-Logs` dan `proposal-penelitian-andryano-123140205`) jika ingin aman disinkronkan ke PC/Asus nanti.

---

## Open Questions

> [!IMPORTANT]
> Konfirmasi singkat sebelum dijalankan:
> 1. **Commit/push 4 repo lain (`Catatan-Memori-Logs`, `proposal`, `administrasi-ta`, `Slides`):** mau dibiarkan dulu untuk kamu tinjau sendiri, atau mau gua bantu cek `git diff --stat` terlebih dahulu?
> 2. **Pengaturan `Eksperimen/.vscode/settings.json` + pembaruan path basi + centang `P1-A` di `Sprint-2`:** langsung dieksekusi semua sesuai rencana di bawah?

---

## Proposed Changes

### 1. Pengaturan VS Code siap pakai (buka langsung jalan)

#### [NEW] `Eksperimen/.vscode/settings.json`
```json
{
  "python.defaultInterpreterPath": "C:\\dev\\venvs\\ta-experiment\\Scripts\\python.exe",
  "python.terminal.activateEnvironment": true,
  "python.testing.pytestEnabled": true,
  "python.testing.pytestArgs": ["src/tests"],
  "files.eol": "\n",
  "files.trimTrailingWhitespace": true,
  "files.insertFinalNewline": true,
  "[python]": {
    "editor.defaultFormatter": "charliermarsh.ruff",
    "editor.formatOnSave": true,
    "editor.codeActionsOnSave": {
      "source.fixAll.ruff": "explicit",
      "source.organizeImports.ruff": "explicit"
    }
  },
  "ruff.path": ["C:\\dev\\venvs\\ta-experiment\\Scripts\\ruff.exe"],
  "search.exclude": {
    "**/src/data/raw/**": true,
    "**/__pycache__/**": true,
    "**/.ruff_cache/**": true,
    "**/.pytest_cache/**": true
  }
}
```
Manfaat langsung: Pylance/Ruff tidak mengindeks 1.802 MP3 dan ribuan CSV anotasi (VS Code jauh lebih ringan di RedmiBook 15 RAM 7,8 GB), interpreter otomatis Python `3.11.15`, dan LF aktif otomatis.

#### [MODIFY] `.vscode/settings.json` (root)
Tambahkan `"python.defaultInterpreterPath": "C:\\dev\\venvs\\ta-experiment\\Scripts\\python.exe"` dan `"search.exclude"` untuk `Eksperimen/src/data/raw/**` tanpa mengubah resep MiKTeX / Typst yang sudah ada.

---

### 2. Rapikan referensi path lama `EXPERIMENT/` -> `Eksperimen/`

#### [MODIFY] Dokumen aktif di `Eksperimen/` & `Slides/`
- Perbarui penyebutan `EXPERIMENT/` menjadi `Eksperimen/` di `Eksperimen/README.md`, `Eksperimen/AGENTS.md`, `Eksperimen/CHANGELOG.md`, `Eksperimen/ENVIRONMENT.md`, dan komentar baris 3 di `Slides/scripts/sync_experiment_assets.ps1`.
- Tambahkan panduan singkat cara menaruh ulang dataset DEAM di `Eksperimen/src/data/raw/README.md` (penting saat nanti `git clone` di `pc-5060ti` / `asus-3070ti`).

---

### 3. Sinkronkan checklist Obsidian untuk besok pagi

#### [MODIFY] `Catatan-Memori/Catatan-Memori-Logs/01-Sprints/Sprint-2-Bab2-Baseline.md`
- Tandai selesai bagian teknis `P1-A` yang sudah tuntas malam ini (`uv`, `ffmpeg`, Python `3.11.15`, venv, `.env`, struktur folder, `ENVIRONMENT.md`, notulensi Bimbingan #1), menyisakan **input TASYS `1/4`** untuk besok pagi.
- Perbarui path `EXPERIMENT/` -> `Eksperimen/` pada `Sprint-2-Bab2-Baseline.md`, `Sprint-5-Riset-Semhas.md`, dan `Sprint-6-Sidang-Semhas.md`.

---

## Verification Plan

### Automated Tests
1. Validasi sintaks JSON pada `Eksperimen/.vscode/settings.json` dan `.vscode/settings.json` menggunakan `python -m json.tool`.
2. Cek `git -C Eksperimen status --short` (pastikan `.vscode/settings.json` bersih dan tidak ada file sensitif atau dataset ikut masuk).
3. Verifikasi tidak ada lagi referensi `EXPERIMENT/` yang tertinggal di file aktif yang sudah dirapikan (`Select-String`).

### Manual Verification
1. Buka folder `Eksperimen/` di VS Code, cek status bar pojok kanan bawah otomatis menampilkan **`Python 3.11.15 ('ta-experiment')`**.
2. Buka terminal baru di VS Code / Warp, pastikan `uv --version` dan `ffmpeg -version` langsung jalan.
3. Besok pagi (`08.30 WIB`), fokus pertama langsung ke **TASYS (input Bimbingan #1)** dan **perbaikan kode `Padat-1B`** (atau cicil `chapter-1.tex` lebih cepat!).


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
