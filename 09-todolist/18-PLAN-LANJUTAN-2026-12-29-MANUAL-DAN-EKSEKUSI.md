---
title: "Rencana Lanjutan 29 Des 2026: Prioritas Manual & Panduan Eksekusi Fase per Fase"
tags:
  - todolist
  - daily-plan
  - manual-first
  - colab
  - baseline
  - gaur
  - referensi
  - sempro
  - tugas-akhir
status: "IN_PROGRESS"
created: "2026-12-29"
last_updated: "2026-12-29"
window: "2026-12-29 (16:15 WIB - selesai)"
target_output: "Repo proposal ter-commit bersih, Fase 3-4 baseline Gaur selesai di Colab Web (CSV + SHA-256 + backup Drive), sinkron angka 18,76% & log eksperimen, serta pelengkapan quick-win referensi & persiapan Padat-3A/3B (30 Des)"
aliases:
  - Plan Lanjutan 29 Des 2026
  - Checklist Manual dan Eksekusi 29 Des 2026
---

# Plan Lanjutan 29 Desember 2026: Prioritas Manual & Eksekusi Fase per Fase

> [!info] Konteks Aktual per Selasa, 29 Desember 2026 (16:12 WIB)
> - Blok kalender terjadwal hari ini (`Padat-2A` 08:30–11:00 & `Padat-2B` 13:30–15:30) **sudah lewat**, sehingga dokumen ini disusun sebagai **rencana kerja lanjutan sisa hari** yang **mendahulukan tindakan manual wajib** sebelum pekerjaan lanjutan bersama agen.
> - **Kabar baik terbaru:** Patch `Eksperimen/src/notebooks/colab_runner.ipynb` (`os.chdir(REPO_DIR)`) **sudah ter-commit dan ter-push** ke `origin/main` (`0c43373 fix: colab_runner.ipynb`, 16:02 WIB).
> - **Kondisi repo proposal (`proposal-penelitian-andryano-123140205`):** base commit sudah bersih di **`b0979c0`** (lalu dilanjutkan commit `Padat-2B` pada 30 Des 2026).
> - **Kondisi aktual `thesis.bbl` (pasca `Padat-2B`, 30 Des 2026):** **55 referensi aktif**, **`0` warning BibTeX**, **`0` missing field**, **`44/55 (80,0%)` ber-DOI**; kebaruan **`2022-2026 = 28/55 (50,9%)` (LULUS Tabel 5.9)**, **`2024-2026 = 18/55 (32,7%)`**, dan **`2025-2026 = 13/55 (23,6%)`**. Agenda konfirmasi `70%` vs `50%` sudah masuk **Q4** di [[02-Bank-Pertanyaan-Dosen]].
> - **Kondisi klaim DEAM:** `chapter-1.tex` & `chapter-2.tex` **sudah memakai `18,76%` (`338 / 1.802` klip)**, namun `Eksperimen/results/tables/deam_intra_song_stats.json` dan beberapa catatan `05-Eksperimen/`/`Eksperimen/docs/` **masih menyimpan angka lama `98,11%` / `KBinsDiscretizer`**.
> - **Deadline keras:** **Bimbingan #2 Rabu, 6 Jan 2027** (kirim paket H-1 **Selasa, 5 Jan 2027**); **Daftar Sempro maks Senin, 25 Jan 2027** (target aman **Jumat, 22 Jan 2027**).
>
> **Dokumen Terkait:** [[2026-12-28]] · [[10-Rencana-Perbaikan-dan-Rerun-Baseline-Gaur]] · [[17-PLAN-FIX-REFERENCES]] · [[Sprint-2-Bab2-Baseline]] · [[Roadmap-Sempro]] · [[00-Index-Todolist]]

---

## 0. Brief Singkat Hasil Kerja Kemarin (Senin, 28 Desember 2026)

| Workstream | Capaian Utama | Artefak / Bukti | Status / Sisa |
| :--- | :--- | :--- | :--- |
| **Sprint S2 Hari 1 (`Padat-1A` & `Padat-1B`)** | Setup `redmibook-cpu` & log Bimbingan #1/TASYS `1/4` selesai. Mematikan fallback sintetis diam-diam (`allow_synthetic=False`), label GPU dinamis, `.env.example`, `.gitattributes` (LF), `ruff`, `pytest`, & `smoke_test.py` CPU. | Commit `Eksperimen`: `e82d84e`, `4a55f33`, `2352c90`; kalender `Padat-1A` `completed: true` | Checkbox `Padat-1A` di [[Sprint-2-Bab2-Baseline]] masih `[ ]` (perlu dicentang). |
| **Audit & Patch Baseline Gaur (Fase 1–2)** | Menemukan 3 bug kritis: **K1** `NaN` pada `sample_45000ms` (1.744/1.802 lagu) membuat crossing palsu `98,11%` (valid: **`18,76%` / `338/1.802`**); **K2** *off-by-one* Pers. 5 di `playlist_generator.py`; **K3** hilangnya `deam_extracted_features.csv` & ketidaksesuaian angka Mode B. Mem-patch 6 file inti (`manhattan` → 810 evaluasi + Wilcoxon, hapus `KBinsDiscretizer` mati, simpan `iqr_bounds_`), menambah `test_11`/`test_12`, `run_trivial_baselines.py`, & `colab_runner.ipynb` (Sel `CONFIG`). Upload `deam.zip` ke Drive (`1iRwIFBwCChfRGdBA2fjfxoRGqJXC6l03`). | [[10-Rencana-Perbaikan-dan-Rerun-Baseline-Gaur]]; commit `Eksperimen`: `576fb47`, `87ff2ee`, dan hari ini `0c43373` | **Tertahan:** Fase 3–4 Colab gagal karena `google.colab-0.9.7` di VS Code (`ECONNRESET`), `/content/Eksperimen-TA` belum ter-clone, & `WANDB_API_KEY` belum diset. |
| **Audit Referensi & Sinkron Bab I–III** | Membersihkan 6 entri sampah/tidak relevan dari `references.bib`, mengoreksi metadata (`wen2025leakage`, `belaref2024datadriven`, `kang2025unified`, `daikoku2022agreement`, `schweiger2025impact`, `sun2025feature`), mengunduh PDF `referensi/26`–`44`, menyelaraskan klaim Bab I–III & angka `18,76%`, mengaktifkan `uu272022pdp`, `defferrard2017fma`, `yang2007music`, `liu2024leveraging`, `abdalla2024emotion`, `panda2023audio`, `montecchio2020skipping`, `lee2021crosscultural`, `liyanarachchi2025survey`, referensi statistik/library, & mengompilasi `thesis.pdf` (17:04 WIB, 47 referensi aktif, `0` warning BibTeX). | `proposal-penelitian-andryano-123140205/thesis.pdf`; [[17-PLAN-FIX-REFERENCES]] | **Belum di-commit** di branch `TA-123140205-test` (8 berkas modified + berkas untracked). Masih ada 19 entri tanpa DOI & pertanyaan kebijakan rasio 70%/50%. |
| **Deep Highlighting Literatur** | Menyorot & membuat ringkasan PDF untuk **13 paper** (`batch_0`–`batch_3`): `05_Bontempelli2022`, `02_Aljanaki2017`, `08_Wen2026`, `15_Schweiger2025`, `01_Gaur2023`, `03_Russell1980`, `26_Mariooryad2015`, `41_Soleymani2013`, `06_Eerola2026`, `07_Li2024_MERT`, `09_Kang2025`, `12_Thome2022`, `23_Belaref2026`. | `referensi/highlighted_bongkar/` & `_ringkasan/` (`_logs/batch_0..3_summary.json`) | Bersih (0 error di log batch). |

---

## Peta Alur Eksekusi (Manual Didahulukan)

```mermaid
flowchart TD
    M["BAGIAN A: Aksi MANUAL Wajib (User Only)<br/>M1 Cek GPU Idle -> M2 Cek Repo/Drive -> M3 Secrets W&B<br/>-> M4 Commit Repo Proposal -> M5 Run Colab Web"] --> F2["Fase 2: Sinkron Hasil Re-Run &<br/>Hapus Sisa 98,11% / KBinsDiscretizer"]
    F2 --> F3["Fase 3: Quick-Win Referensi, DOI &<br/>Isu Rasio 70% vs 50%"]
    F3 --> F4["Fase 4: Review Bab I, Log Harian 29 Des &<br/>Disconnect Runtime Colab"]
    F4 --> F5["Fase 5: Handoff ke Besok 30 Des<br/>(Padat-3A & Padat-3B: Bab II)"]
```

---

# BAGIAN A — Prioritas Pertama: Yang WAJIB Kamu Kerjakan Secara Manual

> [!important] Kenapa Didahulukan?
> Langkah-langkah di bawah membutuhkan **akses akun pribadi** (Google Colab, Google Drive, GitHub, W&B), **keputusan kurasi Git**, atau **validasi penerbit/dosen** yang tidak bisa dijalankan langsung oleh agen lokal (`redmibook-cpu`). Selesaikan berurutan dari **M1 sampai M5** agar agen bisa langsung membantu Fase 2–4 setelah output Colab turun.

| Urutan |  Kode  | Tugas Manual                                                                                                                                                                                                                                                                                                                              |            Estimasi            | Mengapa Harus Manual?                                                                                                                           | Status |
| :----: | :----: | :---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | :----------------------------: | :---------------------------------------------------------------------------------------------------------------------------------------------- | :----: |
| **1**  | **M1** | **Cek & matikan runtime T4 GPU idle** di Google Colab Web dan VS Code (`Manage sessions` / `Terminate`).                                                                                                                                                                                                                                  |             2 mnt              | Akses akun Google Colab pribadi; mencegah kebocoran kuota **~200 CCU/bulan** Google AI Pro.                                                     |  [x]   |
| **2**  | **M2** | **Cek visibilitas repo `cengkooo/Eksperimen-TA` & akses `deam.zip` di Google Drive.** Bila repo *private*, siapkan **GitHub Personal Access Token (PAT)** (*classic/fine-grained read repo*) di catatan aman sementara. Pastikan file `deam.zip` (`1iRwIFBwCChfRGdBA2fjfxoRGqJXC6l03`) terbuka di Drive akun yang sama.                   |            2–3 mnt             | Kredensial GitHub & kepemilikan Google Drive pribadi.                                                                                           |  [x]   |
| **3**  | **M3** | **Simpan `WANDB_API_KEY` di Colab Secrets** (di Colab Web: panel kiri ikon kunci 🔑 → nama `WANDB_API_KEY`, aktifkan toggle *Notebook access*). Ambil nilainya dari `Eksperimen/.env` lokal (jangan pernah di-paste ke notebook/Git).                                                                                                     |             2 mnt              | Secret manager browser Colab Web + perlindungan API key.                                                                                        |  [ ]   |
| **4**  | **M4** | **Review & commit manual perubahan repo `proposal-penelitian-andryano-123140205`** pada branch `TA-123140205-test` (hanya 8 berkas tracked yang memang dikerjakan kemarin; *jangan* `git add .` sembarangan). Tentukan juga apakah branch ini mau di-push ke `origin`.                                                                    |            5–10 mnt            | Keputusan kurasi Git & menghindari terikutnya file *untracked* besar/sensitif (`Pedoman.html`, `referensi/`, `Templat_*.docx`, `laporan-ta.*`). |  [ ]   |
| **5**  | **M5** | **Jalankan `colab_runner.ipynb` di Google Colab Web** (`colab.research.google.com`, runtime **CPU High-RAM** atau **T4 GPU** — hindari TPU/A100). Ekstrak 1.802 MP3, jalankan unit test + baseline + Wilcoxon + trivial baselines, lalu pastikan backup CSV & hasil masuk ke Google Drive (dan unduh CSV ke lokal `Eksperimen/results/`). | 45–90 mnt *(mayoritas tunggu)* | Agen lokal tidak punya akses kernel Google Colab Web maupun GUI browser autentikasi Drive.                                                      |  [ ]   |
| **6**  | **M6** | **Cek manual penerbit/DOI lewat browser** untuk referensi yang terhalang *paywall*/verifikasi laman resmi: `wang2024remast` (IEEE Xplore), `gaur2024smooth` (SpringerLink), `cardoso2011moodetector` (INForum 2011), `ifpi2025global` (URL spesifik laporan 2025), serta entri tanpa DOI lainnya di daftar Fase 3.                        |           10–15 mnt            | Akses browser/institusi untuk verifikasi DOI asli agar **0 halusinasi sitasi** sesuai guardrail `AGENTS.md`.                                    |  [ ]   |
| **7**  | **M7** | **Putuskan & catat pertanyaan rasio kebaruan sitasi** untuk **Bimbingan #2 (Rabu, 6 Jan 2027)** dengan Pak Hafiz: aturan `≥70%` 3 tahun terakhir (Subbab 8.7) vs `≥50%` 5 tahun terakhir (Tabel 5.9).                                                                                                                                     |             5 mnt              | Keputusan akademik yang harus dikonfirmasi langsung ke dosen pembimbing.                                                                        |  [ ]   |
| **8**  | **M8** | **Putus runtime Colab di akhir sesi** (`Runtime → Disconnect and delete runtime`) setelah semua CSV, JSON, dan PNG terverifikasi aman di Google Drive & repo lokal.                                                                                                                                                                       |             1 mnt              | Mencegah CCU terpakai saat laptop ditutup.                                                                                                      |  [ ]   |

---

# BAGIAN B — Panduan Komprehensif Fase per Fase

## Fase 0 — Pengamanan Kuota, Kredensial & Hygiene Git *(Manual, ~10–15 Menit)*

**Tujuan:** Tidak ada kebocoran CCU, tidak ada API key bocor, dan kedua repo berada pada titik *checkpoint* bersih sebelum eksperimen ulang dijalankan.

### Langkah Detail
1. **[MANUAL — M1] Hentikan sesi Colab lama:**
   - Buka `https://colab.research.google.com` → menu `Runtime → Manage sessions` → klik ikon tempat sampah pada runtime T4 GPU/CPU lama yang masih aktif sejak 28 Des.
   - Di VS Code, putus kernel Colab (`google.colab-0.9.7`) jika masih tersambung agar tidak terjadi *reconnect loop*.
2. **[MANUAL — M2] Pastikan akses repo & `deam.zip`:**
   - Repo `Eksperimen` (`https://github.com/cengkooo/Eksperimen-TA.git`) sudah sinkron di commit **`0c43373`** (`fix: colab_runner.ipynb`).
   - Cek `deam.zip` di Google Drive:
     - File ID: `1iRwIFBwCChfRGdBA2fjfxoRGqJXC6l03`
     - Path mount yang diharapkan notebook: `/content/drive/MyDrive/Tugas Akhir/04_DATASET_DAN_FITUR/DEAM/deam.zip`
     - *Catatan:* Jika di Drive lokasinya berbeda, notebook otomatis jatuh ke `gdown --id 1iRwIFBwCChfRGdBA2fjfxoRGqJXC6l03`, jadi pastikan file dapat diakses akun tersebut (atau *share* terbatas/copy ke folder `04_DATASET_DAN_FITUR/DEAM/`).
3. **[MANUAL — M3] Siapkan Colab Secrets:**
   - Salin nilai `WANDB_API_KEY` dari `Eksperimen/.env` lokal → tambahkan ke panel **Secrets (🔑)** di Colab Web dengan nama persis `WANDB_API_KEY` dan nyalakan *Notebook access*.
   - *(Opsional bila repo `cengkooo/Eksperimen-TA` private)*: simpan juga `GITHUB_TOKEN` di Colab Secrets atau siap ketik via `getpass` saat clone di Sel 3.
4. **[MANUAL — M4] Commit perubahan `proposal-penelitian-andryano-123140205`:**
   - Cek diff singkat dulu lalu *stage* **hanya 8 berkas tracked yang berubah** (hindari `git add .` karena ada `Pedoman ...html`, `Templat_Laporan_TA...docx`, `laporan-ta.*`, `markdown/`, `referensi/`, serta cek `.gitignore` yang tampak berisi `.md` di baris terakhir tanpa *wildcard*):
     ```powershell
     cd "D:\Kuliah\Semester 7\Tugas Akhir\Proposal Tugas Akhir\proposal-penelitian-andryano-123140205"
     git status -s
     git add chapters/chapter-1.tex chapters/chapter-2.tex chapters/chapter-3.tex config/config.sty config/informations.tex references.bib thesis.tex thesis.pdf
     git commit -m "chore(proposal): sync refs audit, DEAM 18.76%, and compile thesis.pdf (47 refs)"
     # Opsional bila ingin backup ke remote:
     # git push -u origin TA-123140205-test
     ```
   - *Catatan:* Branch `TA-123140205-test` saat ini **belum memiliki upstream** di `origin`, jadi gunakan `-u` jika ingin mem-push ke GitHub.

**Exit Gate Fase 0:**
- [x] Tidak ada sesi Colab idle aktif.
- [ ] `WANDB_API_KEY` siap di Colab Secrets & `deam.zip` terverifikasi di Google Drive.
- [ ] `git status` kedua repo (`Eksperimen` & `proposal-penelitian-andryano-123140205`) bersih dari perubahan tracked yang belum ter-commit.

---

## Fase 1 — Eksekusi Baseline Gaur Bersih di Google Colab Web *(Manual — M5, 45–90 Menit)*

> [!warning] Kenapa Tidak Pakai VS Code Colab?
> Kemarin (28 Des) ekstensi `google.colab-0.9.7` di VS Code mengalami `Error in websocket [Server sent no subprotocol]` + `read ECONNRESET` yang memutus sel setelah ~23 detik. Jalankan langsung di **Google Colab Web** (`https://colab.research.google.com`) agar koneksi stabil selama ekstraksi 1.802 MP3.

**Rekomendasi Hardware (Google AI Pro):**
- Pilih **CPU High-RAM** (paling hemat CCU) atau **T4 GPU** (jika butuh alokasi stabil). *Pipeline* `librosa` + `KD-Tree` bersifat **CPU-bound**. **Jangan pakai TPU atau A100.**

### Cara Buka Notebook
1. Buka `https://colab.research.google.com` → tab **GitHub** → pilih repo `cengkooo/Eksperimen-TA` (branch `main`) → buka `src/notebooks/colab_runner.ipynb`.
   *(Bila repo tidak muncul karena private, centang opsi "Include private repos" di Colab atau unggah file lokal `Eksperimen/src/notebooks/colab_runner.ipynb`.)*
2. Set runtime: `Runtime → Change runtime type → CPU High-RAM` (atau `T4 GPU`).

### Panduan Menjalankan Sel Secara Berurutan (Kondisi Aktual 14 Sel di `colab_runner.ipynb`)

| Index | Label di Notebook | Yang Dijalankan / Cek Penting | Catatan / Waspada |
| :---: | :--- | :--- | :--- |
| `0` | Markdown header | Informasi arsitektur *thin launcher*. | Baca singkat. |
| `1` | **Sel 1: `CONFIG & HYPERPARAMETERS`** | Set `REPO_URL`, `REPO_DIR`, `DEAM_ZIP_DRIVE_ID`, `N_PCA_COMPONENTS=12`, `IQR_MULTIPLIER=5.5`, `K=7`, `N=12`, batch `K=[5,7,15]`, `N=[5,12,19]`, `METRICS=[cosine,euclidean,manhattan]`, `N_TRIALS=5`. | Pastikan mencetak `[CONFIG]` tanpa error. |
| `2` | **Sel 2: Hardware & Environment Probe** | Cek `nvidia-smi` / `nproc` / `free -h` / `df -h /content` / versi Python & PyTorch. | Catat jumlah CPU core & RAM untuk metadata Bab IV. |
| `3` | **Sel 3: Sinkronisasi Kode via GitHub** | `git clone` → **`os.chdir(REPO_DIR)`** → `git pull --ff-only` → `git rev-parse --short HEAD`. | **Harus mencetak `0c43373`** (atau lebih baru). Bila repo *private* dan gagal clone, buat sel sementara di atasnya dengan `getpass` GitHub PAT lalu hapus sebelum commit. |
| `4` | **Sel 4: Instalasi Paket Ringan** | `apt-get install ffmpeg` + `pip install librosa soundfile gdown wandb ...` | Tidak menimpa PyTorch bawaan Colab. |
| `5` | **Sel 5: Siapkan Dataset DEAM** | Mount Drive → copy `deam.zip` (atau `gdown`) → unzip ke `/content/local_data/` → assert `mp3_count == 1802`. | **Wajib lolos:** `[+] DEAM_ROOT = ... | jumlah MP3 = 1802`. |
| `6` | *(Sel duplikat `getpass`)* | `os.environ["WANDB_API_KEY"] = getpass.getpass(...)` | **⚠️ HATI-HATI:** Ada sel ekstra dari sesi kemarin tepat sebelum Sel 6! **LEWATI atau hapus sel ini** bila sudah memakai Colab Secrets di index `7`. |
| `7` | **Sel 6: Secret W&B via Colab Secrets** | Memuat `userdata.get("WANDB_API_KEY")` ke `os.environ`. | Bila tidak pakai W&B cloud sync, tidak masalah jika mencetak `[INFO] ... lanjut tanpa W&B`. |
| `8` | *(Sel bantu `os.chdir(REPO_DIR)`)* | Memastikan `CWD` berada di `/content/Eksperimen-TA`. | Aman dijalankan (mencegah `rootdir: /content` saat `pytest`). |
| `9` | **Sel 7: Unit Test Baseline** | `!pytest src/tests/test_baseline.py -v` | **Exit Gate:** harus **12/12 PASSED** (termasuk `test_11` anti *off-by-one* dan `test_12` IQR bounds anti-leakage). |
| `10` | **Sel 8: Analisis Intra-Lagu 2 Hz** | `!python code/analyze_intra_song.py` + `cat deam_intra_song_stats.json` | **Exit Gate:** `quadrant_crossing_percentage` **≈ `18.76%` (`338 / 1.802`)**, `mean_euclidean_displacement` **≈ `0.1261`**, `0` NaN. *(Jika masih `98.11%`, STOP — berarti repo belum ter-pull ke `576fb47`/`0c43373`!)* |
| `11` | **Sel 9: Ekstraksi Penuh 1.802 MP3** | Ekstrak ke `deam_extracted_features.csv` (cek Drive backup dulu agar tidak ekstrak dua kali) + hitung **SHA-256** + copy backup ke Drive. | Langkah terlama. Verifikasi akhir: **1.802 baris × 16 kolom**, `0` duplikat `song_id`, `0` NaN/Inf. |
| `12` | **Sel 10: Re-Run Bersih** | Menjalankan `run_baseline.py`, `run_quadrant_batch.py` (`810` evaluasi + Wilcoxon), & `run_trivial_baselines.py` (`random_walk`, `stage1_only`, `valence_sorted`). | Pastikan semua berjalan dari `deam_extracted_features.csv` (tanpa `--allow-synthetic`). |
| `13` | **Sel 11: Preview & Arsip ke Drive** | Menampilkan tabel hasil single run, Wilcoxon, trivial baselines, plot traversal, lalu `cp -r results/tables results/playlists results/figures` ke `DRIVE_RESULTS_DIR`. | Periksa `baseline_deam_traversal_plot.png` & pastikan pesan `[+] Seluruh artefak hasil diarsipkan ke: ...` muncul. |

### Troubleshooting Cepat Bila Error di Colab Web
- **`FileNotFoundError: '/content/Eksperimen-TA'`:** Sel 3 belum berhasil `git clone`. Cek apakah repo *private* atau ada typo URL.
- **`gdown` kena limit kuota Google Drive:** Gunakan *Drive mount* di Sel 5 dan pastikan `deam.zip` ada di `MyDrive/Tugas Akhir/04_DATASET_DAN_FITUR/DEAM/deam.zip` (bisa pakai shortcut Drive).
- **Sesi putus di tengah ekstraksi Sel 9:** Pastikan backup Drive aktif; bila CSV belum selesai, jalankan ulang hanya Sel 1 → 3 → 5 → 8 → 9 (tidak perlu mengulang unit test bila kode tidak berubah).

### Transfer Hasil ke Lokal (Manual)
Unduh dari Google Drive (`Tugas Akhir/03_EKSPERIMEN_DAN_METRIK/baseline_gaur_rerun/` & `04_DATASET_DAN_FITUR/DEAM/`) ke:
- `Eksperimen/src/data/processed/deam_extracted_features.csv` + `.csv.sha256`
- `Eksperimen/results/tables/deam_intra_song_stats.json`
- `Eksperimen/results/tables/metrics_comparison_deam.csv`
- `Eksperimen/results/tables/batch_quadrant_experiments_deam.csv`
- `Eksperimen/results/tables/batch_wilcoxon_metrics_deam.csv` *(jika dihasilkan)*
- `Eksperimen/results/tables/trivial_baselines_comparison_deam.csv`
- `Eksperimen/results/playlists/baseline_cosine_deam_playlist.csv`
- `Eksperimen/results/figures/baseline_deam_traversal_plot.png`

**Exit Gate Fase 1:**
- [ ] `pytest` **12/12 lulus**.
- [ ] `deam_intra_song_stats.json` baru = **`18,76%` (`338 / 1.802`)**.
- [ ] `deam_extracted_features.csv` + `.sha256` tersimpan di **2 tempat** (Google Drive backup + lokal).
- [ ] Pada `baseline_cosine_deam_playlist.csv`, jarak langkah `N-2 → N-1` sudah proporsional (bug *off-by-one* terkonfirmasi hilang).
- [ ] `feature_source = "deam_extracted"` terkonfirmasi pada artefak hasil.

---

## Fase 2 — Sinkronisasi Hasil Re-Run & Bersih-Bersih Angka Lama *(Kolaboratif: Agen Bantu Setelah File Masuk Lokal, ~20–30 Menit)*

Begitu artefak Fase 1 selesai disalin ke `Eksperimen/results/`, kamu cukup memberi tahu agen untuk mengeksekusi pembaruan massal & audit konsistensi:

### Daftar File yang Harus Disinkronkan (Temuan Audit Langsung `rg`)
- [ ] **`Eksperimen/results/EXPERIMENT_LOG.md`** — tambahkan entri *re-run* Colab terbaru lengkap dengan `git_commit_sha`, `SHA-256` CSV fitur, spesifikasi CPU/RAM runtime Colab, hasil single run, batch **810 evaluasi**, hasil **Wilcoxon signed-rank** (`p < 0.05` vs tidak signifikan), dan perbandingan 3 *trivial baselines*.
- [ ] **`Eksperimen/docs/PENJELASAN_KODE_DAN_GAP.md`** — perbaiki baris yang masih menyebut **`KBinsDiscretizer 20 bins`** (baris 245, 247, 429) menjadi *IQR Outlier Clipping (`5.5× IQR`)* serta selaraskan angka Mode A vs Mode B dengan CSV re-run bersih.
- [ ] **`Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/04-Panduan-Pra-Training-DEAM-Baseline-Gaur.md`** — ganti klaim `KBinsDiscretizer` (baris 113).
- [ ] **`Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/09-Peta-Kode-Code-Walkthrough.md`** — ganti `98,11%` (baris 63) → `18,76%` dan selaraskan peta baris kode terbaru (`playlist_generator.py`, `preprocessing.py`).
- [ ] **`Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/Alur-Uji-Coba-Baseline-Gaur.md` & `.canvas`** — perbarui node `98,11%` & `Δ = 0.1937` → **`18,76%` & `Δ = 0.1261`**.
- [ ] **`Catatan-Memori/Catatan-Memori-Logs/01-Sprints/Sprint-2-Bab2-Baseline.md`** — centang **`[x] P1-A`** (karena di kalender sudah `completed: true`) & perbarui catatan `98,11%` → `18,76%` pada `P2-A`.
- [ ] **`Catatan-Memori/Catatan-Memori-Logs/13-Calendar/03-Sprint-Fase-A-Sempro/2026-12-29 [TA S2] Padat-2A - Rombak Bab I (chapter-1.tex).md`** — selaraskan catatan deliverable `98,11%` → `18,76%`.
- [x] **Rapikan `colab_runner.ipynb` (opsional):** hapus sel duplikat index `6` (`getpass` mentah) dan beri nomor/komentar rapi untuk kesiapan *code walkthrough* (10% nilai sidang).
- [ ] **Centang Fase 3–5 di [[10-Rencana-Perbaikan-dan-Rerun-Baseline-Gaur]].**

**Exit Gate Fase 2:**
- [ ] Pencarian `rg "98,11|98\.11|KBinsDiscretizer"` hanya menyisakan log audit historis/changelog yang secara eksplisit melabelinya sebagai *bug lama yang telah diperbaiki*.
- [ ] Setiap angka eksperimen dapat ditelusuri ke CSV lokal + `git_commit_sha` + checksum `.sha256`.

---

## Fase 3 — Finalisasi `Padat-2B` & Audit Referensi [[17-PLAN-FIX-REFERENCES]] *(Hybrid: Manual M6–M7 + Agen Edit `.bib`/`.tex`, ~30–45 Menit)*

### 3.1 Snapshot Aktual `thesis.bbl` (Diverifikasi 29 Des 2026)

| Metrik | Snapshot Lama (`17-PLAN-FIX-REFERENCES`) | Kondisi Aktual `thesis.bbl` | Target Pedoman | Status |
| :--- | :---: | :---: | :---: | :---: |
| Total referensi aktif | 25 | **47** (`0` warning, `0` missing) | ≥ 15 sumber primer | ✅ Terpenuhi |
| Kebaruan **3 tahun (2024–2026)** | 9/25 (36,0%) | **13/47 (27,7%)** | ≥ 70% (Subbab 8.7) | ❌ Perlu klarifikasi dosen |
| Kebaruan **5 tahun (2022–2026)** | 17/25 (68,0%) | **23/47 (48,9%)** | ≥ 50% (Tabel 5.9) | ⚠️ **Kurang 1 sumber** (`24/48 = 50,0%`) |
| Distribusi tahun | — | `1904:1, 1932:1, 1945:1, 1951:1, 1980:1, 2007:1, 2010:1, 2011:3, 2015:2, 2016:2, 2017:2, 2018:1, 2019:2, 2020:3, 2021:2, 2022:6, 2023:4, 2024:5, 2025:5, 2026:3` | Prioritaskan mutakhir | — |
| Sinkron TikZ `chapter-3.tex:19` | "23 paper primer" | **"47 referensi akademik..."** | Cocok `thesis.bbl` | ✅ Sinkron |
| Entri tanpa DOI | 16/25 | **19/47** | Cantumkan bila tersedia | ⚠️ Perlu cek kategori |

> [!note] Kenyataan Matematis Rasio 70% (Subbab 8.7)
> Dengan **34 sumber** bertahun `< 2024` (buku teks, paper fondasi Russell 1980, Wilcoxon 1945, Cronbach 1951, Spearman 1904, Likert 1932, library SciPy/NumPy/PyTorch/sklearn/librosa, dataset DEAM/FMA, standar ITU-R, UU 27/2022), untuk mencapai `x / (34 + x) ≥ 0,70` secara matematis dibutuhkan **`≥ 80` sumber terbitan 2024–2026** (total `114` referensi!). Hal ini **wajib dikonfirmasi ke Pak Hafiz (M7)** agar jelas apakah paper fondasi/metodologi/regulasi/library dikecualikan dari hitungan 70% atau cukup mengacu **Tabel 5.9 (≥ 50% dalam 5 tahun terakhir)**.

### 3.2 Checklist Eksekusi Quick-Win Referensi
- [ ] **[MANUAL — M6]** Verifikasi lewat browser/laman resmi penerbit untuk entri prioritas tanpa/belum yakin DOI:
  - *Cek ulang metadata penerbit:* `wang2024remast` (IEEE Xplore: pastikan tahun 2024 vs 2025, vol. 16 no. 2, hal. 1016–1030, DOI `10.1109/TAFFC.2024.3486224`), `gaur2024smooth` (SpringerLink: `10.1007/978-3-031-56992-0_11`).
  - *19 entri aktual tanpa DOI di `thesis.bbl` — pilah:*
    - **Wajar tanpa DOI (cukup pastikan URL/ISBN resmi):** `uu272022pdp` (2022), `itur2015bs1116` (2015), `ifpi2025global` (2025 — cek tautan langsung laporan 2025, bukan halaman umum `/resources/`), `gaur2023mooddynamic` (2023, tesis S1 OSU), `muller2021fundamentals` (2021, buku), `knees2016music` (2016, buku), `ricci2022recommender` (2022, handbook), `yang2011music` (2011, buku), `wen2025leakage` (2026, arXiv), `belaref2024datadriven` (2026, arXiv).
    - **Cek DOI/URL resmi:** `cardoso2011moodetector` (2011), `lee2021crosscultural` (2021), `liyanarachchi2025survey` (2025), `abdalla2024emotion` (2024), `defferrard2017fma` (2017), `paszke2019pytorch` (2019), `pedregosa2011scikit` (2011), `yang2007music` (2007), `likert1932technique` (1932).
- [ ] **[KOLABORATIF / AGEN]** Integrasikan **`26_artikel_2015_Correcting Time-Continuous Emotional Labels by Modeling the Reaction Lag of Evaluators.pdf`** (Mariooryad & Busso, IEEE TAC 2015, *sudah ada di `referensi/` & `highlighted_bongkar/`*, belum masuk `references.bib`) untuk mendukung justifikasi *reaction lag* / *lead-in* & *moving average* di `chapter-2.tex` & `chapter-3.tex`.
  - *Ingat:* jika menambahkan 1 sumber tahun 2015, rasio 5 tahun turun sementara menjadi `23/48 (47,9%)` — maka imbangi dengan **≥ 2 sumber 2022–2026 terverifikasi** (mis. dokumentasi resmi *toolchain* `librosa 0.10.1` / `PyTorch 2.2+` / `scikit-learn 1.3+` / `uv` rilis ≥ 2022 atau 1–2 paper primer/sekunder APG/MER 2024–2026) agar rasio **2022–2026 ≥ 50%**.
- [ ] **[AGEN]** Sinkronkan entri yang belum dicek di `Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/Spreadsheet-Studi-Literatur.md`: `[P-06]` (`eerola2026metaanalysis`), `[P-09]` (`kang2025unified` — masih tertulis `ISMIR 2025`), `[P-11]` (`pyrovolakis2022multimodal`), `[P-12]` (`thome2022musical`), `[P-13]` (`daikoku2022agreement`), `[P-15]` (`schweiger2025impact`), `[P-22]` (`wang2024remast`), dan `[P-25]` (`bendada2023scalable`).
- [ ] **[MANUAL — M7 + AGEN]** Catat pertanyaan kebijakan rasio kebaruan (70% 3 tahun vs 50% 5 tahun) ke `Catatan-Memori/Catatan-Memori-Logs/03-Bimbingan/02-Bank-Pertanyaan-Dosen.md`.
- [ ] **[AGEN]** Kompilasi ulang siklus penuh (`xelatex → bibtex → xelatex × 2`) di `proposal-penelitian-andryano-123140205/`, pastikan `0` warning, `0` missing, dan angka TikZ `chapter-3.tex:19` cocok dengan jumlah entri `thesis.bbl`.

**Exit Gate Fase 3:**
- [ ] `thesis.pdf` terkompilasi bersih (`0` undefined citation, `0` BibTeX warning).
- [ ] Rasio **2022–2026 ≥ 50%** kembali terpenuhi & isu **70% (2024–2026)** tercatat rapi untuk Bimbingan #2.
- [ ] `Spreadsheet-Studi-Literatur.md` selaras dengan klaim aktual di `chapter-1/2/3.tex`.

---

## Fase 4 — Finalisasi `Padat-2A` (Bab I), Commit & Penutupan Hari Ini *(Manual Review + Agen, ~15–20 Menit)*

- [ ] **[MANUAL + AGEN]** Review akhir `proposal-penelitian-andryano-123140205/chapters/chapter-1.tex`:
  - Pastikan alur argumentasi sesuai `AGENTS.md`: urgensi industri (`IFPI 2025`, `bontempelli2022flowmoods`, `schweiger2025impact`) → kelemahan struktural DMDD (*static-point matching*) → 1 kalimat *gap riset* → 3 rumusan masalah, tujuan, & batasan.
  - **Penting pasca Fase 1:** Perbarui angka replikasi baseline di `chapter-1.tex:17` (dan `chapter-3.tex:208` / Tabel 3.1–3.2) bila hasil *re-run* bersih pasca perbaikan *off-by-one* K2 berbeda dari `0,9894–0,9916` / `0,6720–0,7011`, serta jelaskan tegas sumber dataset/fiturnya (`deam_extracted_features.csv`).
- [ ] **[MANUAL]** Commit perubahan bersih pada repo `Eksperimen` & `proposal-penelitian-andryano-123140205` pasca sinkronisasi Fase 2–4.
- [ ] **[AGEN]** Buat `Catatan-Memori/Catatan-Memori-Logs/02-Daily-Logs/2026-12-29.md` dan `08-Prompt-History/Prompt-2026-12-29.md` saat menutup sesi.
- [ ] **[MANUAL — M8]** `Runtime → Disconnect and delete runtime` di Google Colab Web.

**Exit Gate Fase 4:**
- [ ] Bab I & Bab III sinkron dengan angka *re-run* DEAM asli terbaru.
- [ ] Daily log 29 Des 2026 tersimpan & runtime Colab sudah dimatikan.

---

## Fase 5 — Persiapan Besok (Rabu, 30 Desember 2026: `Padat-3A` & `Padat-3B` — Bab II)

> [!note] Catatan Jadwal
> Rabu, **30 Desember 2026** adalah **libur bimbingan akhir tahun** (kerja mandiri). Bimbingan #2 dijadwalkan **Rabu, 6 Januari 2027** (kirim paket H-1 **Selasa, 5 Januari 2027**).

- [ ] **`Padat-3A` (08:30–11:00 WIB):** Rombak & perdalam `chapter-2.tex` Subbab `2.1 Landasan Teori` (Russell + validasi modern, inersia temporal & *reaction lag* Mariooryad 2015, fitur Librosa vs MERT/HuBERT, adaptasi REMAST, dan dasar psikoakustik *Blind A/B Test*).
- [ ] **`Padat-3B` (13:30–15:30 WIB):** Perkuat sintesis kritis `Tabel 2.1` per klaster masalah menuju 3 lapis *gap riset* + pastikan diagram TikZ `fig:kerangka-pemikiran` rapi pada margin UNESCO `15,5 × 23 cm`.
- [ ] Pastikan seluruh angka baru dari **Fase 1** (`18,76%`, `Δ = 0,1261`, hasil 810-eval batch & Wilcoxon) sudah mengalir ke Bab II tanpa sisa angka lama.

---

# Ringkasan Master To-Do List Hari Ini (Selasa, 29 Des 2026)

| Done | Prioritas | Pelaku | Fase / Kode | Tugas | Exit Check / Deliverable |
| :---: | :---: | :---: | :---: | :--- | :--- |
| [x] | **P0** | **MANUAL** | F0 / **M1** | Matikan runtime **T4 GPU** idle di Colab Web / VS Code. | Tidak ada sesi Colab aktif menganggur (CCU aman). |
| [ ] | **P0** | **MANUAL** | F0 / **M2–M3** | Cek akses `deam.zip` & visibilitas repo `Eksperimen-TA`; simpan `WANDB_API_KEY` di **Colab Secrets**. | PAT siap bila private; Secret aktif di Colab Web. |
| [ ] | **P0** | **MANUAL** | F0 / **M4** | Commit 8 berkas tracked `proposal-penelitian-andryano-123140205/` pada branch `TA-123140205-test`. | `git status` bersih dari perubahan tracked (tanpa file *untracked* ikut ter-stage). |
| [ ] | **P0** | **MANUAL** | F1 / **M5** | Eksekusi `colab_runner.ipynb` di **Colab Web** (**CPU High-RAM / T4**); **lewati sel index 6 (`getpass` duplikat)** bila pakai Secrets. | `pytest` **12/12 pass**, `18,76%`, `deam_extracted_features.csv` + `.sha256` di Drive & lokal, CSV 810-eval + Wilcoxon + trivial baselines lengkap. |
| [ ] | **P1** | **KOLABORATIF** | F2 | Salin output Colab ke lokal → sinkronkan `EXPERIMENT_LOG.md`, `PENJELASAN_KODE_DAN_GAP.md`, & 5 catatan Obsidian (`05-Eksperimen/`, `Sprint-2`, `Padat-2A`). | Nol sisa klaim aktif `98,11%` / `KBinsDiscretizer`; `Padat-1A` tercentang `[x]`. |
| [ ] | **P1** | **MANUAL** | F3 / **M6** | Verifikasi DOI/URL resmi di browser (`wang2024remast`, `gaur2024smooth`, `ifpi2025global`, 9 entri tanpa DOI). | Daftar koreksi DOI/metadata terverifikasi tanpa halusinasi. |
| [x] | **P1** | **AGEN** | F3 | Integrasikan `mariooryad2015correcting`, `soleymani20131000songs`, tambah 4 paper `2024-2026` terverifikasi (PDF `45_`-`48_`), rename 3 *citekey*, sinkron `Spreadsheet-Studi-Literatur.md` & `Q4`, compile ulang `thesis.pdf`. | `thesis.pdf` bersih (`0` warning BibTeX, `55` aktif, `80,0%` DOI); **`2022-2026 = 50,9%`**. |
| [ ] | **P2** | **MANUAL + AGEN** | F4 / **M7** | Review `chapter-1.tex` (alur + angka *re-run* baru) & catat pertanyaan **70% (3 thn) vs 50% (5 thn)** ke `02-Bank-Pertanyaan-Dosen.md`. | Bab I selaras CSV baru; agenda Bimbingan #2 (**6 Jan 2027**) siap. |
| [ ] | **P2** | **MANUAL + AGEN** | F4 / **M8** | *Disconnect & delete runtime* Colab + buat `02-Daily-Logs/2026-12-29.md` & `08-Prompt-History/Prompt-2026-12-29.md`. | Kuota CCU aman; siap lanjut `Padat-3A`/`3B` besok (**30 Des**). |

---

## Lampiran: Draf Poin Pertanyaan untuk Bimbingan #2 (Rabu, 6 Januari 2027)

1. **Kebijakan Rasio Kebaruan Pustaka:** Saat ini `thesis.bbl` memiliki **47 referensi aktif** dengan rasio **2024–2026 = 27,7% (13/47)** dan **2022–2026 = 48,9% (23/47)**. Karena paper fondasi (Russell 1980, Wilcoxon 1945, Cronbach 1951, Spearman 1904, Likert 1932), dataset klasik (DEAM/FMA), regulasi (UU 27/2022), standar ITU-R, buku teks, dan library ilmiah menyumbang 34 entri `< 2024`, apakah aturan **≥ 70% dari 3 tahun terakhir (Subbab 8.7)** hanya dihitung atas literatur *state-of-the-art*, atau cukup mengacu **Tabel 5.9 (≥ 50% dari 5 tahun terakhir)**?
2. **Koreksi Empiris EDA DEAM (`98,11%` → `18,76%`):** Melaporkan transparansi audit bug `NaN` pada `sample_45000ms` (1.744/1.802 lagu DEAM), sehingga angka valid *quadrant crossing* pada jendela `15,0s–44,5s` (60 frame, 0 NaN) adalah **`338 / 1.802 (18,76%)`** dengan `mean_disp = 0,1261` dan `max_disp = 0,6004`.
3. **Hasil Re-Run Bersih Baseline Gaur:** Menunjukkan perbandingan sebelum dan sesudah perbaikan *off-by-one* Pers. 5, uji **Wilcoxon signed-rank** pada **810 evaluasi**, serta konteks terhadap 3 *trivial baselines*.
