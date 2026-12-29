---
title: "Rencana Perbaikan Konsistensi (Revisi v2: Audit Strategi Baseline Gaur vs DEAM & Lingkungan Aktual)"
type: plan
date: 2026-12-29
time_wib: "20:27"
status: implemented
category: naskah-audit
topic: "Perbaikan Konsistensi v2 Replikasi Gaur vs DEAM"
conversation_id: 483f64e0-5f22-48c4-9c8b-9c2040411c63
source_artifact: "483f64e0-5f22-48c4-9c8b-9c2040411c63/implementation_plan.md"
daily_log: "[[2026-12-29]]"
prompt_history: "[[Prompt-2026-12-29]]"
paired_artifacts:
  - "[[BRIEF-2026-12-29-02-perbaikan-konsistensi-gaur-vs-deam-v2]]"
related_todolist:
  - "[[06-Task-Baseline-KNN-Gaur]]"
  - "[[01-Phase-01-Bab-1-Pendahuluan]]"
  - "[[03-Phase-03-Bab-3-Metodologi-Desain]]"
related_folders:
  - "Catatan-Memori/Catatan-Memori-Logs/"
  - "Catatan-Memori/Catatan-Memori-Logs/01-Sprints/"
  - "Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/"
  - "Eksperimen/"
  - "Eksperimen/docs/"
  - "Eksperimen/results/"
  - "GDrive_Sprint_1_Deliverables/"
  - "Slides/"
  - "Slides/02-Progress/"
  - "Slides/Progress/"
  - "google_workspace/"
  - "google_workspace/google_sheets/"
related_files:
  - "Catatan-Memori/Catatan-Memori-Logs/01-Sprints/Sprint-2-Bab2-Baseline.md"
  - "Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/04-Panduan-Pra-Training-DEAM-Baseline-Gaur.md"
  - "Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/05-Panduan-Validasi-dan-Testing-Baseline-Gaur.md"
  - "Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/09-Peta-Kode-Code-Walkthrough.md"
  - "Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/12-Bedah-Hasil-Replikasi-Gaur-2023.md"
  - "Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/Alur-Uji-Coba-Baseline-Gaur.canvas"
  - "Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/Alur-Uji-Coba-Baseline-Gaur.md"
  - "Eksperimen/docs/PENJELASAN_KODE_DAN_GAP.md"
  - "Eksperimen/results/tables/deam_intra_song_stats.json"
  - "Slides/02-Progress/01-Minggu-01-Baseline-DEAM/progres_m01.typ"
  - "Slides/Progress/02"
  - "google_workspace/google_sheets/overhaul_sempro_spreadsheet.py"
  - "proposal-penelitian-andryano-123140205/chapters/chapter-1.tex"
  - "proposal-penelitian-andryano-123140205/chapters/chapter-3.tex"
  - "proposal-penelitian-andryano-123140205/references.bib"
tags:
  - todolist
  - plan-artifact
  - naskah-audit
  - status/implemented
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-12-29, 20:27 WIB
> - **Topik Sesi:** Perbaikan Konsistensi v2 Replikasi Gaur vs DEAM
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `483f64e0-5f22-48c4-9c8b-9c2040411c63/implementation_plan.md`
> - **Log Harian:** Daily Log: [[2026-12-29]] | Prompt History: [[Prompt-2026-12-29]]
> - **Pasangan Brief-Log:** [[BRIEF-2026-12-29-02-perbaikan-konsistensi-gaur-vs-deam-v2]]
> - **Catatan 09-todolist Terkait:** [[06-Task-Baseline-KNN-Gaur]], [[01-Phase-01-Bab-1-Pendahuluan]], [[03-Phase-03-Bab-3-Metodologi-Desain]]
> - **Folder Terkait:** `Catatan-Memori/Catatan-Memori-Logs/`, `Catatan-Memori/Catatan-Memori-Logs/01-Sprints/`, `Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/`, `Eksperimen/`, `Eksperimen/docs/`, `Eksperimen/results/`, `GDrive_Sprint_1_Deliverables/`, `Slides/`, `Slides/02-Progress/`, `Slides/Progress/`, `google_workspace/`, `google_workspace/google_sheets/`
> - **Berkas Terkait:** `Catatan-Memori/Catatan-Memori-Logs/01-Sprints/Sprint-2-Bab2-Baseline.md`, `Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/04-Panduan-Pra-Training-DEAM-Baseline-Gaur.md`, `Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/05-Panduan-Validasi-dan-Testing-Baseline-Gaur.md`, `Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/09-Peta-Kode-Code-Walkthrough.md`, `Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/12-Bedah-Hasil-Replikasi-Gaur-2023.md`, `Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/Alur-Uji-Coba-Baseline-Gaur.canvas`, `Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/Alur-Uji-Coba-Baseline-Gaur.md`, `Eksperimen/docs/PENJELASAN_KODE_DAN_GAP.md` (+7 lainnya di frontmatter)
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Rencana Perbaikan Konsistensi (Revisi v2: Audit Strategi Baseline Gaur vs DEAM & Lingkungan Aktual)

## Tujuan

Memperbarui rencana perbaikan berdasarkan empat tanggapan pengguna:
1. Audit pemikiran menggunakan angka replikasi baseline Gaur (DMDD/MSD-224) dan menahan *batch* DEAM sampai tahap TA 2 terhadap tujuan akhir Tugas Akhir.
2. Penjelasan gamblang mengenai berkas aktif tambahan (Tier 2) di luar daftar awal pengguna.
3. Rekomendasi final sinkronisasi `Slides/assets/experiments/`.
4. Pembaruan spesifikasi lingkungan eksperimen di `chapter-3.tex` dan `progres_m01.typ` ke lingkungan aktual replikasi baseline Gaur.

Tidak ada berkas repositori yang diubah pada tahap perencanaan ini.

---

## 1. Audit Pemikiran #1: "Pakai Angka Baseline Gaur, DEAM Hold Dulu karena Novelty TA"

### Bagian yang Tepat dan Kuat
- **Pemisahan yang bersih:** Memisahkan validasi murni model acuan Gaur (2023) pada dataset aslinya (`DMDD` dan irisan `MSD-224`) dari eksperimen komparatif utama (`DEAM`) adalah praktik penelitian yang rapi.
- **Menghindari angka DEAM pra-patch:** Menahan angka *batch* DEAM lama (`0,9894`, `0,9916`, `0,6720`, `0,7011`, `0,9781`, dst.) melindungi integritas proposal karena `deam_extracted_features.csv` belum ada dan keluaran lama masih terkena bug *off-by-one* (`K2`) di `playlist_generator.py`.
- **Kesesuaian cakupan Sempro (TA 1):** Cakupan Sempro adalah Bab I sampai III (proposal dan bukti kelayakan awal). Replikasi mandiri DMDD (`4.500` daftar putar) dan MSD-224 (`1.800` daftar putar) sudah cukup kuat sebagai *preliminary baseline verification* di Subbab 3.5.4.

### Tiga Risiko / Titik Buta terhadap Tujuan Akhir (TA 2 & Sidang Akhir)
1. **DEAM bukan *novelty* utama, melainkan korpus uji yang memungkinkan *novelty*.** *Novelty* TA Anda berada pada **metode** (*Dynamic Mood Trajectory Alignment* + penalti *Boundary Jump Cost* $\mathcal{BJC}$ berbasis deret waktu 2 Hz), **evaluasi lintas kuadran**, **uji ablasi**, dan **validasi dengar manusia (*Blind A/B*)**. Akibatnya:
   - Pada TA 2 nanti, **model baseline Gaur tetap wajib dieksekusi ulang di korpus DEAM** agar perbandingan melawan model usulan bersifat *apple-to-apple*. Angka DMDD/MSD-224 tidak bisa dibandingkan langsung dengan angka DEAM karena korpus, ukuran sampel, dan metriknya berbeda (DMDD hanya punya satu titik statis per lagu, tidak bisa menghitung $\mathcal{S}$ maupun $\mathcal{CBJC}$).
   - **Data motivasi DEAM 2 Hz (`18,76%` = `338 / 1.802` klip berpindah kuadran, $\Delta = 0{,}1261$, maks. `0,6004`) tetap wajib ada di Bab I dan II** karena data itu **sudah valid** (tidak butuh ekstraksi MP3) dan menjadi alasan ilmiah mengapa DMDD statis tidak memadai.
2. **Jangan hanya mengutip angka absolut Gaur sendirian.** Di Bab I (`chapter-1.tex:17`) dan Subbab 3.5.4 (`chapter-3.tex`), sajikan **angka replikasi mandiri kita berdampingan dengan angka Tabel 15 dan Tabel 18 tesis Gaur (2023)**. Cantumkan pula batas faktualnya secara jujur (pembatasan Spotify API 27 Nov 2024, arsip MSD penuh ~280 GB vs subset 224 lagu, dan pergeseran titik asal akibat *min-max scaling*).
3. **Catatan konsistensi kecil di naskah:** Mengganti Tabel 3.1 dan 3.2 lama (`M ∈ {5, 12, 19}`, *batch* 540 DEAM 6 rute) dengan hasil replikasi DMDD & MSD-224 otomatis menghilangkan bentrok panjang daftar putar terhadap rencana TA 2 di Subbab 3.5.2 (`M ∈ {5, 10, 15}`, 4 rute resmi). Namun di Subbab 3.5.2 wajib ditegaskan bahwa *re-run* baseline Gaur pada DEAM akan dijalankan di TA 2 pada *song-level holdout split* dan `deam_extracted_features.csv` yang sama dengan model usulan.

> [!TIP]
> **Formula Aman untuk Keputusan #1 (Opsi Sintesis yang Direkomendasikan):**
> - **Bab I & II:** Pertahankan fakta empiris DEAM 2 Hz (`18,76%`, $\Delta = 0{,}1261$) sebagai motivasi pindah korpus.
> - **Bab I baris 17:** Ganti klaim *batch 540 DEAM pra-patch* menjadi temuan **replikasi mandiri DMDD (`4.500` daftar putar) & irisan MSD-224 (`1.800` daftar putar) + rujukan Tabel 18 tesis Gaur (2023)**.
> - **Bab III Subbab 3.5.4:** Ganti Tabel 3.1 & 3.2 DEAM pra-patch menjadi **Tabel 3.1 (DMDD *mood-only* vs Tabel 15 *Deezer* Gaur)** dan **Tabel 3.2 (DMDD ∩ MSD-224 vs Tabel 15 MSD Gaur)** + paragraf pembanding arah lintasan terhadap Tabel 18 Gaur.
> - **Bab III Subbab 3.5.2 (rencana TA 2):** Tegaskan bahwa baseline Gaur akan dijalankan ulang di korpus DEAM bersama model usulan untuk perbandingan setara.

---

## 2. Penjelasan Jelas tentang Tier 2 (Berkas Aktif Tambahan)

Saat memindai seluruh isi workspace, saya menemukan berkas lain **di luar daftar yang Anda sebut** yang juga masih menyimpan klaim lama (`98,11%`, `Δ = 0,1937`, `0,9781`, `0,9950`, `0,6628–0,7189`, atau deskripsi lama `KBinsDiscretizer` kode mati). Untuk menghindari salah ubah, seluruh berkas dibagi tiga kelompok:

- **Tier 1 (Wajib, sesuai daftar Anda):** `12-Bedah`, `references.bib`, `deam_intra_song_stats.json` (×2), `progres_m01.typ`, `05-Eksperimen/{04,05,09,Alur-Uji-Coba-Baseline-Gaur.md,.canvas}`, `Sprint-2-Bab2-Baseline.md`, `06-Naskah-Draft/` (6 berkas), `chapter-1.tex`, dan `chapter-3.tex`.
- **Tier 2 (Berkas aktif tambahan — tidak Anda sebut, tapi masih dipakai kerja/sidang):**

| No | Kelompok Berkas | Isi Klaim Lama yang Tersisa | Kenapa Penting Dipertimbangkan |
| :-: | :--- | :--- | :--- |
| 1 | **Kalender sprint aktif** (`13-Calendar/.../Padat-2A.md`, 1 baris) | Instruksi: pastikan angka DEAM `98,11%` konsisten | Masih muncul di kalender tugas harian Bab I (`completed: false`). |
| 2 | **Rencana penguatan latar belakang** (`04-Literatur-Review/Rencana-Penguatan-Latar-Belakang-Bukti-Asumsi-Hipotesis.md`, 7 baris) | `98.11%`, `0.1937`, `0.9950`, `0.6628–0.7189` | Sering dipakai sebagai rujukan argumen Bab I; berisiko ikut tersalin kembali. |
| 3 | **Dokumen staging slide** (`10-Slides/Progress/02` & `03`, 4 baris) | `98,11%`, `0,1937`, `0,9781` | Jadi bahan mentah ketika menyusun `sempro_slides.typ` v1. |
| 4 | **Catatan belajar & tanya jawab sidang** (`11-Catatan-Belajar/Model-Emosi-Sirkumpleks-Russell-1980.md`, `QA-Algoritma-Rekomendasi-Platform-Streaming.md`, 2 baris) | `98,11%`, `0,1937` | Bahan latihan Q&A; jangan sampai Anda menyebut `98,11%` saat diuji dosen. |
| 5 | **Checklist/todolist lama yang masih bercampur aktif** (`09-todolist/{00,01,06,10,12,13,14,16}*.md`, 14 baris) | `98,11%`, `0,1937`, `0,9781`, `KBinsDiscretizer` | Khususnya `14-Task-Generate-Slides-Typst-dari-Naskah.md` masih menyuruh mengecek konsistensi `98,11%` saat membuat slide. |
| 6 | **Dokumentasi teknis kode eksperimen** (`Eksperimen/docs/PENJELASAN_KODE_DAN_GAP.md` & `PANDUAN_VALIDASI_DAN_TESTING.md`, 4 baris) | Menulis `KBinsDiscretizer` kode mati & angka Mode A/B `0.978100 / 0.995043` | Rujukan persiapan *code walkthrough* (bobot 10% sidang); harus akurat terhadap `preprocessing.py` terbaru (dual-mode `iqr_clip` & `kbins`). |
| 7 | **Skrip pembuat Google Sheets** (`google_workspace/google_sheets/overhaul_sempro_spreadsheet.py`, 1 baris) | Deskripsi `F-01`: `98,11%` | Kalau dijalankan ulang, skrip akan menuliskan angka lama ke spreadsheet roadmap. |

- **Tier 3 (Arsip historis — sengaja tidak diubah):** log harian (`02-Daily-Logs`), riwayat prompt (`08-Prompt-History`), berkas rapat 12 Des (`03-Bimbingan`), `Sprint-1`, catatan audit/changelog yang memang mencatat bug `98,11% → 18,76%`, folder `archive/` dan `GDrive_Sprint_1_Deliverables/`, serta kode aktif yang sudah benar (`preprocessing.py`, `test_baseline.py`, `run_baseline.py`, `colab_runner.ipynb`).

---

## 3. Rekomendasi Final #3 (`Slides/assets/experiments/`)

**Rekomendasi: Jalankan penuh `Slides\scripts\sync_experiment_assets.ps1`.**

Alasannya:
1. Saat ini `Slides/assets/experiments/` hanya berisi 8 berkas DEAM/sintetis lama dari November 2026 (termasuk `deam_intra_song_stats.json` berangka `98,11%`).
2. `sync_experiment_assets.ps1` memang dirancang sebagai *single source of truth* dari `Eksperimen/results/{figures,tables,playlists}/` ke `Slides/assets/experiments/`.
3. Menjalankannya penuh sekaligus menyalin **5 grafik + 2 CSV + JSON terbaru replikasi DMDD & MSD-224** (`gaur_dmdd_quadrant_skew.png`, `gaur_evenness_cosine_vs_pnorms.png`, `gaur_msd224_k_tradeoff.png`, `gaur_12routes_heatmap.png`, `gaur_dmdd_traversal_plot_v2.png`, dll.) agar siap dipakai di `sempro_slides.typ` dan `progres_m01.typ`, tanpa menghapus berkas DEAM lama yang masih dirujuk `progres_m01.typ`.

---

## 4. Lingkungan Aktual #4 (Terverifikasi dari Notebook Colab & Venv Lokal)

Data berikut diambil langsung dari `arsip/colab_outputs_20261229/gaur_dmdd_replication_executed_5f271af.ipynb` dan pengecekan venv `C:\dev\venvs\ta-experiment`:

| Komponen | Lingkungan *Cloud* (Google Colab) | Lingkungan Lokal (`redmibook-cpu`) |
| :--- | :--- | :--- |
| **Peran Eksperimen** | Replikasi DMDD (`4.500` playlist), *trivial baselines* (`360`), & EDA DEAM 2 Hz (commit `c51c8bb`) | Replikasi DMDD & irisan DMDD ∩ MSD-224 (`1.800` playlist, `224 × 78` fitur) |
| **Perangkat Keras** | GPU `NVIDIA Tesla T4` (`15.360 MiB` VRAM, Driver `580.82.07`, CUDA `13.0`) | `Intel Core i3-1115G4` (3,00 GHz), RAM `8 GB` (`7,8 GB` terbaca OS) |
| **Sistem Operasi** | Linux (runtime Google Colab) | Windows 10 (`10.0.19045`) |
| **Python & Test** | Python `3.13.18`, `pytest 9.2.0` | Python `3.11.15` |
| **Pustaka Terverifikasi** | `wandb 0.32.0` (versi lain mengikuti runtime Colab; tidak dicatat tetap agar tidak mengarang) | `librosa 0.11.0`, `scipy 1.17.1`, `scikit-learn 1.9.1`, `numpy 2.4.6`, `pandas 3.1.2`, `h5py 3.16.0`, `wandb 0.32.0` |
| **Catatan `torch`** | Tidak dipakai pada replikasi DMDD; GPU `Tesla T4` disiapkan untuk tahap model usulan (TA 2) | `torch` belum terpasang pada venv `ta-experiment` lokal |

---

## Konfirmasi Terakhir Sebelum Eksekusi

> [!IMPORTANT]
> Cukup balas dua konfirmasi singkat ini untuk mulai eksekusi:
> 1. **Setuju dengan Opsi Sintesis #1** (pakai replikasi mandiri DMDD/MSD-224 + acuan Tabel 15 & 18 Gaur di Bab I:17 dan Bab III §3.5.4; tetap pertahankan motivasi DEAM 2 Hz `18,76%` di Bab I–II; tahan *batch* DEAM ke TA 2 dengan catatan eksplisit *apple-to-apple* di §3.5.2)?
> 2. **Tier 2:** Ikut perbarui **semua 7 kelompok Tier 2** sekarang, atau cukup **Tier 1 + `Eksperimen/docs/` + `Padat-2A`** dulu?

*(Catatan rasio referensi `AGENTS.md`: menambahkan `bertinmahieux2011msd` (2011) dan `spotify2024webapi` (2024) ke `references.bib` menambah 1 rujukan lama dan 1 rujukan baru. Saat `chapter-1.tex` dan `chapter-3.tex` menyitasinya, komposisi kebaruan sitasi akan ikut diverifikasi pasca-kompilasi `thesis.pdf`.)*

---

## Rincian Perubahan yang Diusulkan

### A. `12-Bedah-Hasil-Replikasi-Gaur-2023.md` & `references.bib`

#### [MODIFY] [12-Bedah-Hasil-Replikasi-Gaur-2023.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/12-Bedah-Hasil-Replikasi-Gaur-2023.md)
- Baris 19: ubah `sembilan eksekusi (*run*)` -> `delapan eksekusi (*run*) aktif (setelah satu *run dummy* dihapus)`. Pertahankan judul Tabel 1 (baris 29) karena menampilkan riwayat 9 baris.
- Baris 160 (§4.4): tambahkan satu paragraf pendek pembanding rute terendah vs Tabel 18 tesis Gaur (`Vertical_Q3_to_Q2` & `Vertical_Q2_to_Q3` paling rendah di replikasi kita vs `II <-> III` dengan `1.770` titik unik dan skor non-diagonal tertinggi `0,8888`–`0,8897`, serta `Horizontal I <-> II` terendah `0,7946`–`0,7961` di Tabel 18 Gaur), lengkap dengan akar penyebab pergeseran titik asal akibat *min-max scaling* di `dmdd_loader.py` (`Q2` `832 -> 497`, `Q4` `339 -> 622`) dan jumlah *trial* (`5` vs `1.080.000` daftar putar).
- Baris 208 & 211 (§6): ganti kedua `[RUJUKAN DIPERLUKAN...]` dengan `(Spotify for Developers, 2024)` dan perjelas cakupan pembatasan (aplikasi baru dan *development mode* tanpa persetujuan *extended quota* sebelum 27 Nov 2024).
- Baris 227–229 (§7): perbarui nomor baris usang (`chapter-1.tex:17`, `chapter-3.tex:127–130, 174–208`) dan status penambahan `references.bib`.
- Daftar Referensi Terverifikasi: tambah entri #7 pengumuman Spotify for Developers (27 Nov 2024).

#### [MODIFY] [references.bib](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/references.bib)
Tambahkan dua entri terverifikasi:
```bibtex
@inproceedings{bertinmahieux2011msd,
	author={Bertin-Mahieux, Thierry and Ellis, Daniel P. W. and Whitman, Brian and Lamere, Paul},
	title={The {Million Song Dataset}},
	booktitle={Proceedings of the 12th International Society for Music Information Retrieval Conference (ISMIR)},
	pages={591--596},
	year={2011},
	doi={10.7916/D8NZ8J07}
}

@misc{spotify2024webapi,
	author={{Spotify for Developers}},
	title={Introducing Some Changes to Our {Web API}},
	year={2024},
	month={nov},
	note={Diumumkan 27 November 2024; membatasi akses /v1/audio-features dan /v1/audio-analysis bagi aplikasi baru serta mode pengembangan},
	url={https://developer.spotify.com/blog/2024-11-27-changes-to-the-web-api},
	urldate={2026-12-29}
}
```

---

### B. Regenerasi JSON DEAM & Sinkronisasi Penuh Aset Slide

#### [MODIFY] [deam_intra_song_stats.json](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/results/tables/deam_intra_song_stats.json)
Jalankan `python Eksperimen\code\analyze_intra_song.py` (data valid `15.0s–44.5s`, `60` *frame*, `0 NaN`, `338 / 1.802 = 18,7569%`, `mean_disp = 0,126060`, `max_disp = 0,600427`).

#### [MODIFY] `Slides/assets/experiments/`
Jalankan `powershell -ExecutionPolicy Bypass -File Slides\scripts\sync_experiment_assets.ps1` untuk menyinkronkan `deam_intra_song_stats.json` sekaligus seluruh aset replikasi DMDD & MSD-224 terbaru.

---

### C. Naskah LaTeX (`chapter-1.tex` & `chapter-3.tex`, cabang `TA-123140205-Latex`)

#### [MODIFY] [chapter-1.tex](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/chapters/chapter-1.tex)
- **Baris 15:** Tetap utuh (sudah `18,76%`, `338 / 1.802`, `Δ = 0,1261`, maks. `0,6004`).
- **Baris 17:** Ganti kalimat *batch 540* DEAM pra-patch (`0,9894`, `0,9916`, `0,6720`, `0,7011`, `0,6930`, `0,7082`) menjadi sintesis hasil replikasi mandiri model Gaur dan Donnelly pada DMDD (`4.500` daftar putar, *mood-only*) serta irisan MSD-224 (`1.800` daftar putar, `78` fitur MSD)~\cite{delbouys2018mood, bertinmahieux2011msd, gaur2023mooddynamic}: skor kelurusan tinggi pada rute diagonal (`0,9979` di DMDD; `0,8892` di MSD-224) merosot pada rute non-diagonal (terendah `Vertical Q3–Q2` `0,8828` di DMDD dan `0,4078–0,4481` di MSD-224, serta rerata kategori horizontal `0,5033` di MSD-224), sejalan dengan tren Tabel 18 rujukan asli (`0,9534–0,9743` diagonal vs `0,7946–0,7961` horizontal `I–II`). Tambahkan satu kalimat alasan penahanan eksperimen komparatif DEAM ke tahap implementasi TA 2.

#### [MODIFY] [chapter-3.tex](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/chapters/chapter-3.tex)
- **Baris 127–131 (Subbab 3.4 Lingkungan Eksperimen):** Ganti spesifikasi rencana `RTX 3070 Ti` / `Windows 11 Pro` / `Python 3.10.x` / `torch 2.2+` menjadi **spesifikasi lingkungan aktual dua tahap** dari tabel §4 di atas (Google Colab `Tesla T4` CUDA `13.0` Python `3.13.18` dan lokal `redmibook-cpu` `i3-1115G4` RAM `8 GB` Windows 10 Python `3.11.15` beserta versi pustaka terverifikasi; catatan `torch` disiapkan untuk tahap TA 2 GPU).
- **Baris 144–152 (Subbab 3.5.2):** Tambahkan satu kalimat tegas bahwa pada TA 2, model acuan Gaur dan Donnelly akan dieksekusi ulang secara setara pada korpus DEAM (`deam_extracted_features.csv` dan *song-level holdout split* yang sama dengan model usulan).
- **Baris 157–208 (Subbab 3.5.4):** Ganti Tabel 3.1 & Tabel 3.2 DEAM pra-patch menjadi:
  - **Tabel 3.1:** *Hasil Replikasi Model Acuan Gaur (2023) pada DMDD Mood-Only (`n = 4.500` Daftar Putar)* — 5 metrik (*Euclidean*, *Manhattan*, *Jaccard*, *Cosine*, *Random*) + baris pembanding acuan Tabel 15 *Deezer* Gaur (`0,933566`, `0,990886`, variansi `0,000311`).
  - **Tabel 3.2:** *Hasil Replikasi Model Acuan Gaur (2023) pada Irisan DMDD dan MSD-224 (`n = 1.800` Daftar Putar, 78 Fitur)* — 5 metrik (*Mood PCC*, *Audio PCC*, variansi V-A, variansi audio) + baris pembanding Tabel 15 MSD Gaur (`0,873421`, `0,963398`, variansi `0,001037`).
  - **Narasi penutup:** Bahas keruntuhan `1-NN` *mood-only*, perbedaan variansi `Cosine` `6,9×` *Euclidean*, uji Wilcoxon MSD-224 (`p > 0,22`), pertukaran *trade-off* `K`, perbandingan arah rute vs Tabel 18 Gaur (dengan catatan pergeseran titik asal *min-max*), serta keterbatasan Spotify Web API~\cite{spotify2024webapi} dan skala MSD-224 (`224` vs `17.751` lagu) sebagai dasar pelaksanaan eksperimen utama pada korpus DEAM di TA 2.

---

### D. Slide & Catatan Tier 1

- **[MODIFY] [progres_m01.typ](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Slides/02-Progress/01-Minggu-01-Baseline-DEAM/progres_m01.typ):**
  - `L221, 847, 938`: `98,11% (1.768/1.802)` / `Δ = 0,1937` -> `18,76% (338/1.802)` / `Δ = 0,1261` (maks. `0,6004`).
  - `L529–531, 1035–1037`: ganti tabel pra-patch DEAM menjadi ringkasan replikasi DMDD (`4.500` playlist) atau beri label pra-patch DEAM + catatan *replikasi DMDD/MSD-224 terverifikasi* (agar serasi dengan tanggal pertemuan #01).
  - `L662, 664`: perbarui `RTX 3070 Ti` / `Python 3.10.x` ke lingkungan aktual (`Tesla T4` Colab Python `3.13.18` & `redmibook-cpu` `i3-1115G4` RAM `8 GB` Python `3.11.15`).
  - `L860, 966`: ganti `0,9950 / 0,6628–0,7189` menjadi angka terverifikasi DMDD (`0,9979` diagonal vs `0,8828` `Vertical Q3↔Q2`) dan MSD-224 (`0,8892` diagonal vs `0,5033` horizontal / `0,4078–0,4481` `Vertical Q3↔Q2`).
- **[MODIFY] [04-Panduan-Pra-Training-DEAM-Baseline-Gaur.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/04-Panduan-Pra-Training-DEAM-Baseline-Gaur.md) (`L113`):** dokumentasikan dua mode aktual `preprocessing.py` (`iqr_clip` §9.4 vs `kbins` `KBinsDiscretizer(20)` bebas kebocoran data §6.2).
- **[MODIFY] [05-Panduan-Validasi-dan-Testing-Baseline-Gaur.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/05-Panduan-Validasi-dan-Testing-Baseline-Gaur.md) (`L112`):** tandai angka `0.978100` sebagai hasil awal DEAM pra-patch (merujuk `12-Bedah` untuk replikasi bersih DMDD/MSD-224).
- **[MODIFY] [09-Peta-Kode-Code-Walkthrough.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/09-Peta-Kode-Code-Walkthrough.md) (`L63` + path):** perbarui `98,11%` -> `18,76% (338/1.802)` dan nama berkas `analyze_intra_song.py` (`Eksperimen/`).
- **[MODIFY] [Alur-Uji-Coba-Baseline-Gaur.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/Alur-Uji-Coba-Baseline-Gaur.md) (`L48, 74, 75, 90`) & [.canvas](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/Alur-Uji-Coba-Baseline-Gaur.canvas) (`n11, n12`):** perbarui `98,11%` / `Δ = 0.1937` -> `18,76% (338/1.802)` / `Δ = 0,1261` dan tandai `0.9781` pra-patch.
- **[MODIFY] [Sprint-2-Bab2-Baseline.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/01-Sprints/Sprint-2-Bab2-Baseline.md) (`L46`):** ganti `98,11%` -> `18,76% (338/1.802)`.
- **[MODIFY] `06-Naskah-Draft/` (6 berkas Bab 1–3 kedua skenario):** ganti `98,11%` / `Δ = 0,1937` -> `18,76% (338/1.802 klip)` / `Δ = 0,1261` (maks. `0,6004`), dan perbarui baris `Cosine 0,9781` di kedua `Bab-3-Metodologi.md` (selaraskan dengan label pra-patch atau tautkan ke replikasi DMDD/MSD-224).

### E. Tier 2 (Menunggu Konfirmasi #2)
Ke-7 kelompok berkas yang dijelaskan pada §2 di atas.

---

## Rencana Verifikasi

### Pengujian Otomatis
1. `python Eksperimen\code\analyze_intra_song.py` -> verifikasi JSON menghasilkan `338 / 18.7569%`, `mean_disp = 0.126060`, `max_disp = 0.600427`.
2. `powershell -ExecutionPolicy Bypass -File Slides\scripts\sync_experiment_assets.ps1` -> bandingkan kedua `deam_intra_song_stats.json` dengan `Compare-Object` (wajib nol perbedaan).
3. Validasi JSON Canvas (`python -c "import json; json.load(...)"`).
4. Pemindaian sisa klaim lama di seluruh berkas aktif (`98,11` / `98.11`, `0,1937` / `0.1937`, `RUJUKAN DIPERLUKAN`, `sembilan eksekusi`, `RTX 3070`, `3.10.x`).
5. Kompilasi `typst compile Slides\02-Progress\01-Minggu-01-Baseline-DEAM\progres_m01.typ` dan `pdflatex` + `bibtex` + `pdflatex` (×2) pada `proposal-penelitian-andryano-123140205\thesis.tex` (pastikan `0` error, `0` `[?]`, cek ulang rasio kebaruan sitasi).

### Verifikasi Manual
- Periksa halaman yang berubah pada PDF hasil kompilasi `thesis.pdf` (Bab I hal. terkait, Bab III Tabel 3.1, Tabel 3.2, Subbab 3.4) dan `progres_m01.typ` agar tidak ada tabel/teks meluber keluar batas UNESCO `15,5 × 23 cm` atau *card-box* slide.


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
