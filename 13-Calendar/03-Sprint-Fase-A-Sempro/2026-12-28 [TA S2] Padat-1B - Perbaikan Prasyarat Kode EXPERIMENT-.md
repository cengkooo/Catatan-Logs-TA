---
id: 6eae43aou5o6ucid6dpe0r9o48
title: "[TA S2] Padat-1B - Perbaikan Prasyarat Kode EXPERIMENT-"
allDay: false
date: 2026-12-28
startTime: "13:30"
endTime: "15:30"
type: single
completed: true
gcal_summary: "[TA S2] Padat-1B: Perbaikan Prasyarat Kode EXPERIMENT/"
---

# [TA S2] Padat-1B: Perbaikan Prasyarat Kode EXPERIMENT/

- **Tanggal:** `2026-12-28` | **Jam:** `13:30 – 15:30 WIB` (estimasi ~120 menit)
- **Tautan Sprint:** [[Sprint-2-Bab2-Baseline]] | [[Kalender-Blok-Semester-8]] | [[Roadmap-Sempro]] | [[09-Peta-Kode-Code-Walkthrough]]
- **Google Event ID:** `6eae43aou5o6ucid6dpe0r9o48`
- **Repo Target:** `D:\Kuliah\Semester 7\Tugas Akhir\Proposal Tugas Akhir\Eksperimen\`

## Catatan / Deliverable
Matikan fallback sintetis di `deam_loader.py` (`allow_synthetic=False`), hapus label hardcoded RTX 3070 Ti di `utils_cuda.py`, rapikan `.env.example` & `.gitattributes`, pasang `ruff`/`pytest`, dan uji `smoke_test.py` di CPU.

> [!info] Status Awal dari Audit (28 Des 2026)
> Beberapa komponen sudah tersedia dari setup `Padat-1A`:
> - `.env.example` dan `.gitattributes` (aturan `eol=lf`) sudah ada.
> - `ruff 0.17.8` dan `pytest 9.2.0` sudah terpasang di venv `C:\dev\venvs\ta-experiment` (Python `3.11.15`).
> - `src/data/processed/deam_extracted_features.csv` **belum tersedia** secara lokal, sehingga `pytest src/tests/test_baseline.py` saat ini lulus menggunakan **fitur acak diam-diam**.
> - `ruff check code src` saat ini melaporkan **139 error** (99 bisa di-auto-fix dengan `--fix`).
> - `git status` masih memiliki perubahan belum ter-commit pada `src/notebooks/README.md`.

---

## Fase 0 — Baseline & Audit Awal *(~5 menit)*

Pastikan terminal memakai interpreter venv TA (`Python 3.11.15`, bukan Python sistem `3.15`) dan periksa kondisi repo sebelum mengedit:

```powershell
# Di root Eksperimen/
C:\dev\venvs\ta-experiment\Scripts\Activate.ps1
python --version
git status -sb
ruff check code src --statistics
```

- [x] Venv aktif menunjuk ke `Python 3.11.15` di `C:\dev\venvs\ta-experiment`.
- [x] Catat baseline `ruff` (**139 error**, 99 auto-fixable) dan status `M src/notebooks/README.md`.
- [x] Konfirmasi seluruh caller `load_or_generate_deam_dataset` yang terdampak:
  - `code/smoke_test.py:40`
  - `code/run_baseline.py:100`
  - `code/run_quadrant_batch.py:54`
  - `src/tests/test_baseline.py:41`
  - `src/models/baseline_gaur/split_utils.py:186`

> [!note] Sinkronisasi Audit (28 Des 2026, ~13:45 WIB)
> Setelah agen lain menyunting working tree `Eksperimen/` (`13:32–13:34 WIB`), kondisi berubah dari baseline awal di atas:
> - `git status -sb`: **13 file** tracked termodifikasi (bukan hanya `M src/notebooks/README.md`).
> - `ruff check code src --statistics`: turun dari **139** menjadi **99 error** (70 auto-fixable, 4 unsafe).
> - `src/models/baseline_gaur/split_utils.py:186` sudah beralih ke `load_deam_static_annotations()`, sehingga caller aktif `load_or_generate_deam_dataset` tersisa 4 file (`code/smoke_test.py:77`, `code/run_baseline.py:115`, `code/run_quadrant_batch.py:71`, `src/tests/test_baseline.py:47`).

---

## Fase 1 — Pengamanan Integritas Data *(~30 menit)*

> [!warning] Guardrail Integritas Akademik
> Mengacu pada `Eksperimen/AGENTS.md` #1 dan `CHANGELOG.md [Unreleased]`: jangan sampai fitur audio sintetis terpakai diam-diam untuk hasil eksperimen.

### 1.1 `src/models/baseline_gaur/deam_loader.py`
- [x] Tambahkan parameter `allow_synthetic: bool = False` pada `load_or_generate_deam_dataset(...)` (baris 80).
- [x] Jika `features_csv_path` tidak ditemukan dan `allow_synthetic is False`, lempar `FileNotFoundError` dengan pesan jelas yang menyebut path yang dicari (`src/data/processed/deam_extracted_features.csv`) dan opsi penyelesaian (ekstrak via `deam_extractor.py`, atau set `allow_synthetic=True` khusus uji alur).
- [x] Jika `allow_synthetic is True`, cetak peringatan tegas `[WARNING: SYNTHETIC FEATURES - BUKAN DATA DEAM ASLI]` (atau `warnings.warn`) agar output uji alur tidak tertukar dengan eksperimen Bab IV.
- [x] Perbarui docstring fungsi dan tambahkan penanda sumber fitur (opsional: `df.attrs["feature_source"] = "deam_extracted"` vs `"synthetic_test"`).

### 1.2 `src/models/baseline_gaur/deam_extractor.py`
- [x] Hapus blok fallback angka acak di dalam `except Exception as e:` pada `extract_features_from_audio(...)` (mulai baris 80); ganti menjadi `raise RuntimeError(f"Failed to extract {file_path}: {e}") from e`.
- [x] Di `process_deam_audio_corpus(...)`, tangkap kegagalan per file secara eksplisit: catat daftar `song_id` + pesan error, sediakan opsi `fail_fast=True`, dan cetak ringkasan `berhasil / gagal` di akhir (bukan menimpa dengan angka acak).
- [x] Tambahkan argumen `--deam-root` (fallback dari env `DEAM_ROOT`) agar siap dipakai di `pc-5060ti` maupun Google Colab.

### Verifikasi Fase 1

```powershell
python -c "from src.models.baseline_gaur.deam_loader import load_or_generate_deam_dataset; load_or_generate_deam_dataset()"
```

- [x] Perintah di atas gagal dengan `FileNotFoundError` (tidak diam-diam mengembalikan 1.802 baris acak).

---

## Fase 2 — Generalisasi Label Hardware Dinamis *(~15 menit)*

Agar log dan docstring rapi lintas mesin (`redmibook-cpu`, `asus-3070ti`, `pc-5060ti`, `colab`).

### 2.1 `src/models/baseline_gaur/utils_cuda.py`
- [x] Ganti penyebutan spesifik `NVIDIA GeForce RTX 3070 Ti` pada docstring modul (baris 2) dan docstring `get_torch_device(...)` (baris 19) menjadi deskripsi generik CUDA GPU aktif.
- [x] Ubah signature `log_vram_usage(prefix: Optional[str] = None)`:
  - Jika `prefix is None` dan CUDA aktif, gunakan `f"[{torch.cuda.get_device_name(0)} VRAM]"`.
  - Jika CPU atau `torch` belum terpasang, gunakan `"[CPU]"` dan cetak bahwa statistik VRAM tidak tersedia.

### 2.2 Audit Label Hardcoded Lainnya
- [x] `code/run_baseline.py:4`: ganti `NVIDIA GeForce RTX 3070 Ti` menjadi deskripsi GPU CUDA dinamis.
- [x] `src/models/baseline_gaur/stage2_selector.py:14, 57`: ganti docstring hardcoded `RTX 3070 Ti` menjadi generik CUDA GPU.
- [x] `src/configs/params_deam.json:20`: biarkan atau beri keterangan karena `"gpu_name": "NVIDIA GeForce RTX 3070 Ti"` kemungkinan merekam log historis run 19 Nov 2026 (tunggu sampai run ulang di mesin baru).

### Verifikasi Fase 2

```powershell
python -c "from src.models.baseline_gaur.utils_cuda import get_torch_device, log_vram_usage; print(get_torch_device()); log_vram_usage()"
```

- [x] Tidak ada teks `RTX 3070 Ti` pada output maupun pada file Python di `src/models/` dan `code/`.

---

## Fase 3 — Penyesuaian Caller CLI & Test Suite *(~25 menit)*

Semua entry point dibuat **fail-closed** secara default, dengan mode uji alur sintetis yang eksplisit.

- [x] `code/smoke_test.py`:
  - Tambahkan `argparse` dengan flag `--allow-synthetic` (default `False`) dan `--deam-root` (default membaca `os.getenv("DEAM_ROOT")`, lalu fallback path relatif repo).
  - Cetak banner tegas saat `--allow-synthetic` aktif: `[MODE: UJI ALUR SINTETIS — BUKAN HASIL EKSPERIMEN DEAM ASLI]`.
  - Teruskan `allow_synthetic=args.allow_synthetic` ke `load_or_generate_deam_dataset(...)`.
- [x] `code/run_baseline.py` & `code/run_quadrant_batch.py`:
  - Tambahkan flag `--allow-synthetic` (default `False`) agar tidak jatuh diam-diam ke fitur sintetis.
  - Di `code/run_baseline.py:102-104`, kunci blok `else: generate_synthetic_dataset(...)` agar hanya berjalan bila `--allow-synthetic` diberikan.
  - Di `code/run_quadrant_batch.py:111-112`, ganti `except Exception as e: pass` menjadi pencatatan error singkat supaya kegagalan run tidak tersembunyi.
- [x] `src/models/baseline_gaur/split_utils.py:186`:
  - Pada blok `if __name__ == "__main__":`, arahkan ke `load_deam_static_annotations()` (splitting V-A tidak membutuhkan fitur audio sintetis) atau teruskan argumen yang sesuai.
- [x] `src/tests/test_baseline.py`:
  - Di `setUpClass` (baris 41), gunakan `allow_synthetic=True` secara eksplisit dengan komentar `# pipeline unit test only; not for experiment results` (atau bangun DataFrame uji khusus).
  - Tambah `test_09_loader_rejects_missing_features_by_default`: pastikan `load_or_generate_deam_dataset(features_csv_path="nonexistent.csv")` melempar `FileNotFoundError`.
  - Tambah `test_10_extractor_does_not_fallback_silently`: pastikan `extract_features_from_audio("nonexistent.mp3")` melempar exception (bukan dict angka acak).

---

## Fase 4 — Rapikan `.env.example`, `.gitattributes`, Line Endings & Lint `ruff` *(~20 menit)*

Karena `.env.example` dan `.gitattributes` sudah ada, fokus fase ini adalah verifikasi, normalisasi CRLF/LF, dan lint terarah.

- [x] Audit `.env.example`: pastikan bebas secret asli, kunci cocok dengan `.env` (`ENV_NAME`, `DEAM_ROOT`, `WANDB_API_KEY`), dan `git check-ignore -v .env` tetap aktif (`.gitignore:10:.env`).
- [x] Audit `.gitattributes`: tambahkan bila perlu aturan `*.ps1 text eol=crlf` dan `*.ipynb text eol=lf`.
- [x] Normalisasi file yang masih CRLF (`src/models/baseline_gaur/deam_loader.py` dan `code/wandb_test.py`):

```powershell
git add --renormalize src/models/baseline_gaur/deam_loader.py code/wandb_test.py
```

- [x] Jalankan `ruff` hanya pada file yang disentuh `Padat-1B` agar diff tetap kecil dan aman (hindari `--unsafe-fixes` global):

```powershell
ruff check src/models/baseline_gaur/deam_loader.py src/models/baseline_gaur/deam_extractor.py src/models/baseline_gaur/utils_cuda.py code/smoke_test.py code/run_baseline.py code/run_quadrant_batch.py src/tests/test_baseline.py
ruff check --fix src/models/baseline_gaur/deam_loader.py src/models/baseline_gaur/deam_extractor.py src/models/baseline_gaur/utils_cuda.py code/smoke_test.py code/run_baseline.py code/run_quadrant_batch.py src/tests/test_baseline.py
```

> [!note] Pembersihan `ruff` Global
> Mayoritas dari 139 error di seluruh `code src` adalah modernisasi anotasi/import (`UP006` 43, `UP035` 26, `I001` 23, `F401` 16, `UP045` 9). Pisahkan pembersihan global ke commit terpisah bila diperlukan.

---

## Fase 5 — Verifikasi Eksekusi di CPU *(~15 menit)*

```powershell
# 1. Unit test (target: 8 lama + 2 baru lulus)
pytest src/tests/test_baseline.py -v

# 2. Pastikan smoke_test default FAIL-CLOSED (wajib exit error FileNotFoundError)
python code/smoke_test.py

# 3. Uji alur end-to-end CPU dengan flag eksplisit sintetis
python code/smoke_test.py --allow-synthetic

# 4. Uji cepat ffmpeg 9.1 + librosa pada 3 file MP3 DEAM asli (opsional, ~10-20 detik)
python src/models/baseline_gaur/deam_extractor.py --limit 3 --output "$env:TEMP\deam_3_check.csv"
```

- [x] `pytest src/tests/test_baseline.py -v` lulus seluruh test (10/10).
- [x] `python code/smoke_test.py` (tanpa flag) berhenti dengan `FileNotFoundError`.
- [x] `python code/smoke_test.py --allow-synthetic` selesai tanpa error, mencetak banner peringatan sintetis dan tabel perbandingan 3 model (Baseline vs Ablation OFF vs Proposed ON).
- [x] Uji `--limit 3` memastikan `librosa` + `ffmpeg 9.1` berhasil membaca MP3 DEAM asli di `redmibook-cpu` tanpa error codec (hapus file sementara di `$env:TEMP` setelah selesai).
- [x] Pastikan tidak ada metrik dari run `--allow-synthetic` yang dicatat sebagai hasil eksperimen Bab IV.

---

## Fase 6 — Dokumentasi Log, Obsidian & Commit Git *(~10 menit)*

### 6.1 Pembaruan Dokumen `Eksperimen/`
- [x] `results/EXPERIMENT_LOG.md`: catat penutupan bug silent synthetic fallback dan tegaskan bahwa `smoke_test.py --allow-synthetic` hanya uji alur CPU.
- [x] `CHANGELOG.md`: pindahkan poin `allow_synthetic=False` dan penghapusan fallback `deam_extractor.py` dari `[Unreleased]` ke catatan perubahan terbaru.
- [x] `LOGBOOK.md`: tambahkan entri ringkas `2026-12-28` (`Padat-1B`).

### 6.2 Pembaruan Obsidian Vault
- [x] Ubah `completed: true` pada frontmatter note ini.
- [x] Centang `P1-B` di [[Sprint-2-Bab2-Baseline]] (serta `P1-A` jika verifikasi TASYS `1/4` sudah beres).

### 6.3 Commit Git Terpisah & Bersih
- [x] Pastikan `.env`, `src/data/raw/`, dan `src/data/processed/` tidak ikut ter-stage.
- [ ] Commit terpisah `src/notebooks/README.md`: `docs(notebooks): add Colab GPU thin-launcher guide`. *(Sudah ikut ter-commit di `860e05d` sebelum Fase 6; riwayat Git tidak ditulis ulang.)*
- [x] Review `git diff --staged`, lalu commit perubahan `Padat-1B`: `fix(data,cuda): disable silent synthetic fallbacks and make GPU label dynamic`. *(Perubahan kode sudah di-commit di `860e05d`, `e82d84e`, `4a55f33`; log dokumentasi di-commit terpisah di `2352c90`, belum di-push.)*

---

## Di Luar Cakupan `Padat-1B` (Tunda)

- Ekstraksi penuh 1.802 MP3 DEAM ke `src/data/processed/deam_extracted_features.csv` (jalankan di `pc-5060ti` / Colab GPU, bukan di CPU i3-1115G4 2-core).
- Penambahan unit test `pytest` untuk `src/models/proposed_trajectory/`.
- Pembuatan `src/notebooks/colab_runner.ipynb` dan unggah `DEAM.zip` (~1,3 GB) ke Google Drive.
- Pembersihan global 139 temuan `ruff` di luar file `Padat-1B`.
