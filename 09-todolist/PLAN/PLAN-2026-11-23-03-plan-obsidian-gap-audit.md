---
title: "Rencana Implementasi: Audit Celah & Peningkatan Mutu Obsidian Vault Tugas Akhir"
type: plan
date: 2026-11-23
time_wib: "14:14"
status: implemented
category: obsidian
topic: "Arsitektur 11-Catatan-Belajar & Audit Celah Vault"
conversation_id: fd0d3198-3357-42fe-86ff-13188d5b68de
source_artifact: "fd0d3198-3357-42fe-86ff-13188d5b68de/plan_obsidian_gap_audit.md"
daily_log: "[[2026-11-23]]"
prompt_history: "[[Prompt-2026-11-23]]"
paired_artifacts:
  - "[[BRIEF-2026-11-23-01-penguatan-vault-dan-catatan-belajar]]"
related_folders:
  - "Catatan-Memori/Catatan-Memori-Logs/"
  - "Catatan-Memori/Catatan-Memori-Logs/00-Dashboard/"
  - "EXPERIMENT/"
  - "Eksperimen/"
  - "proposal-penelitian-andryano-123140205/"
related_files:
  - "Catatan-Memori/Catatan-Memori-Logs"
  - "Catatan-Memori/Catatan-Memori-Logs/00-Dashboard/Master-Dashboard.md"
  - "Eksperimen/Peta-Kode-Code-Walkthrough.md"
tags:
  - todolist
  - plan-artifact
  - obsidian
  - status/implemented
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-11-23, 14:14 WIB
> - **Topik Sesi:** Arsitektur 11-Catatan-Belajar & Audit Celah Vault
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `fd0d3198-3357-42fe-86ff-13188d5b68de/plan_obsidian_gap_audit.md`
> - **Log Harian:** Daily Log: [[2026-11-23]] | Prompt History: [[Prompt-2026-11-23]]
> - **Pasangan Brief-Log:** [[BRIEF-2026-11-23-01-penguatan-vault-dan-catatan-belajar]]
> - **Folder Terkait:** `Catatan-Memori/Catatan-Memori-Logs/`, `Catatan-Memori/Catatan-Memori-Logs/00-Dashboard/`, `EXPERIMENT/`, `Eksperimen/`, `proposal-penelitian-andryano-123140205/`
> - **Berkas Terkait:** `Catatan-Memori/Catatan-Memori-Logs`, `Catatan-Memori/Catatan-Memori-Logs/00-Dashboard/Master-Dashboard.md`, `Eksperimen/Peta-Kode-Code-Walkthrough.md`
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# 📋 Rencana Implementasi: Audit Celah & Peningkatan Mutu Obsidian Vault Tugas Akhir

## Deskripsi Tujuan
Berdasarkan audit menyeluruh terhadap ke-12 modul di dalam Obsidian Vault (`Catatan-Memori/Catatan-Memori-Logs`), repositori catatan ini sudah tergolong **sangat matang, terstruktur dengan rapi, dan memiliki otomasi tinggi** (integrasi Dataview, kalender, prompt history, hingga panduan regulasi ITERA).

Namun, jika dievaluasi secara ketat terhadap **tuntutan riil pendaftaran Seminar Proposal (Sempro)** dan **persiapan Sidang Akhir IF ITERA**, masih terdapat **4 celah fungsional (*critical gaps*)** yang perlu dilengkapi agar vault ini benar-benar menjadi *bulletproof system* dan mengawal mahasiswa lulus dengan predikat terbaik.

---

## 🔍 Hasil Audit Celah Kritis (Gap Analysis)

```mermaid
flowchart TD
    Vault["Obsidian Vault Catatan-Memori-Logs<br/>(12 Modul Aktif)"] --> G1["🚨 Gap 1: Tracker Administrasi & Prasyarat Sempro<br/>(Presensi Hadir 2 Sempro, Bimbingan TASYS 4x, Checklist Berkas)"]
    Vault --> G2["🔬 Gap 2: Peta Kode untuk Code Walkthrough<br/>(Bobot 10% Sidang ITERA - Lampiran 4: Formula Bab 3 ke Baris Kode)"]
    Vault --> G3["📝 Gap 3: Log Uji Kemiripan Turnitin & Parafrase<br/>(Batas Maks 25%, Tracking Skor Iteratif Bab 1-3)"]
    Vault --> G4["🔄 Gap 4: Sinkronisasi Draf Markdown 06-Naskah-Draft<br/>(Draf md tertinggal jauh dibanding naskah LaTeX 55 halaman)"]

    G1 ==> Sol1["✅ Tracker Terpadu Prasyarat Sempro"]
    G2 ==> Sol2["✅ Peta Kode Walkthrough (Formula-to-Code Mapping)"]
    G3 ==> Sol3["✅ Turnitin & Paraphrase Ledger"]
    G4 ==> Sol4["✅ Sinkronisasi Naskah Markdown Siap Baca Mobile"]
```

---

## 📑 Rincian 4 Celah Utama

### 1. Celah Administrasi: Belum Ada Tracker Prasyarat Pendaftaran Sempro
* **Regulasi ITERA (Subbab 5.2):** Syarat daftar Sempro mewajibkan:
  1. Menghadiri minimal **2 seminar proposal mahasiswa lain** (dibuktikan dengan presensi resmi/tanda tangan).
  2. Kartu kendali bimbingan minimal **4 kali bimbingan** yang tercatat resmi di sistem **TASYS**.
  3. Form persetujuan Sempro yang ditandatangani pembimbing.
* **Kondisi Vault Saat Ini:** File `03-Bimbingan/Notulensi-Bimbingan.md` baru memuat kerangka umum Bimbingan #1. Belum ada lembar pencatatan kehadiran Sempro teman dan rekonsiliasi log TASYS.
* **Solusi:** Membuat `03-Bimbingan/Tracker-Prasyarat-Sempro.md` dengan tabel log kehadiran sempro teman, sinkronisasi 4 sesi TASYS, dan checklist kelengkapan administrasi.

---

### 2. Celah Teknis & Sidang: Belum Ada "Peta Kode untuk Code Walkthrough" (Bobot 10%)
* **Regulasi ITERA (Bab 7 & Lampiran 4):** Komponen penilaian sidang akhir mengalokasikan **bobot 10% khusus untuk Code Walkthrough**. Penguji berhak menguji pemahaman mahasiswa baris-per-baris: *"Tunjukkan baris kode mana yang menghitung rumus Smoothness (3.1) dan Trajectory Alignment (3.2) di Bab 3!"*.
* **Kondisi Vault Saat Ini:** Folder `05-Eksperimen` dan `EXPERIMENT/` memiliki kode lengkap (PyTorch, KNN Gaur, Librosa), namun belum ada satu dokumen cheatsheet yang memetakan rumus matematika naskah ke fungsi spesifik di file Python (`formula-to-code mapping`).
* **Solusi:** Membuat `05-Eksperimen/Peta-Kode-Code-Walkthrough.md` yang memetakan setiap persamaan matematis Bab 3 ke modul kode spesifik, argumen fungsi, dan input-output datanya.

---

### 3. Celah Integritas: Belum Ada Log Uji Kemiripan Turnitin & Parafrase
* **Regulasi ITERA (Subbab 4.1):** Ambang batas kemiripan (*similarity index*) adalah $\le \mathbf{25\%}$ (setelah eksklusi daftar pustaka) dan kutipan langsung $\le 10\%$.
* **Kondisi Vault Saat Ini:** Terdapat pengingat singkat di daily log dan prompt history, namun belum ada satu berkas tabel yang mencatat riwayat run Turnitin per iterasi naskah (misal: Tanggal Run, Bagian Naskah, Persentase Similarity, Bagian Terindikasi, Tindakan Parafrase, Status Validasi).
* **Solusi:** Membuat `06-Naskah-Draft/Turnitin-Similarity-Ledger.md` untuk mencatat riwayat skor similarity, link PDF similarity report, dan bukti parafrase kritis.

---

### 4. Celah Keterbacaan: Draf di `06-Naskah-Draft/` Tertinggal Dibanding Naskah LaTeX
* **Kondisi Vault Saat Ini:** `06-Naskah-Draft/Bab-1-Pendahuluan.md`, `Bab-2-Tinjauan-Pustaka.md`, dan `Bab-3-Metodologi.md` masih berisi catatan singkat 20–30 baris dari tanggal 16 November. Padahal, naskah LaTeX di `proposal-penelitian-andryano-123140205/chapters/` sudah mencapai 55 halaman dengan narasi ilmiah lengkap, tabel komparasi, dan rumus.
* **Dampak:** Jika pengguna ingin membaca, me-review, atau menghafal narasi naskah saat bepergian via Obsidian Mobile / tablet, isi di `06-Naskah-Draft` tidak mencerminkan isi naskah yang sebenarnya.
* **Solusi:** Melakukan sinkronisasi terstruktur narasi Bab 1, 2, dan 3 dari LaTeX ke format Markdown murni yang nyaman dibaca dan dipelajari di mana saja.

---

## User Review Required

> [!IMPORTANT]
> **Skala Prioritas Implementasi:**
> Dari 4 celah yang ditemukan di atas, kami merekomendasikan pengerjaan bertahap sesuai urgensi masa pendaftaran Sempro (Deadline Sempro: 24–25 November 2026):
> 1. **Prioritas 1 (Wajib Segera):** Pembuatan `Tracker-Prasyarat-Sempro.md` (Administrasi & Log TASYS) dan `Turnitin-Similarity-Ledger.md`.
> 2. **Prioritas 2 (Amunisi Ujian):** Pembuatan `Peta-Kode-Code-Walkthrough.md` di `05-Eksperimen/`.
> 3. **Prioritas 3 (Kenyamanan Review):** Sinkronisasi teks naskah lengkap Bab 1–3 ke `06-Naskah-Draft/`.

---

## Open Questions

> [!IMPORTANT]
> 1. Apakah Anda ingin mengeksekusi **seluruh rekomendasi di atas sekaligus (Paket Lengkap)**, atau fokus pada **Prioritas 1 & 2 (Administrasi Sempro, Turnitin, & Code Walkthrough)** terlebih dahulu?
> 2. Untuk kehadiran seminar proposal mahasiswa lain, apakah Anda sudah memiliki data (nama mahasiswa/judul yang sudah dihadiri), atau kita siapkan template pelacak kosong yang siap Anda isi?

---

## Proposed Changes

### Komponen 1: Administrasi & Log Bimbingan (`03-Bimbingan/`)

#### [NEW] `Tracker-Prasyarat-Sempro.md`
Tabel pencatatan kehadiran 2 Sempro mahasiswa lain, log 4 kali bimbingan TASYS, dan checklist berkas administrasi Sempro sesuai Pedoman TA IF ITERA.

```markdown
---
title: "Tracker Prasyarat & Kelayakan Pendaftaran Sempro"
tags:
  - sempro
  - administrasi
  - tasys
  - prasyarat
---

# 📋 Tracker Prasyarat & Kelayakan Pendaftaran Sempro

Dokumen ini memantau pemenuhan syarat administratif pendaftaran Seminar Proposal Tugas Akhir Program Studi Teknik Informatika ITERA Tahun Akademik 2025/2026.

---

## 🎯 1. Syarat Akademik & Kelayakan Mahasiswa
- [ ] Telah menempuh minimal 100 SKS
- [ ] IPK $\ge 2.00$
- [ ] Tidak ada nilai E, dan nilai D $< 10\%$
- [ ] Lulus mata kuliah Metodologi Penelitian

---

## 👥 2. Log Presensi Kehadiran Sempro Mahasiswa Lain (Wajib Min. 2 Kali)

| No | Tanggal | Nama Mahasiswa / NIM | Judul Proposal yang Dihadiri | Moderator / Dosen | Status Bukti Presensi |
| :-: | :--- | :--- | :--- | :--- | :--- |
| 1 | YYYY-MM-DD | [Nama / NIM] | [Judul Sempro Rekan] | [Nama Dosen] | `[ ] TTD Fisik / TASYS` |
| 2 | YYYY-MM-DD | [Nama / NIM] | [Judul Sempro Rekan] | [Nama Dosen] | `[ ] TTD Fisik / TASYS` |

---

## 📝 3. Rekonsiliasi Log Bimbingan TASYS (Wajib Min. 4 Pertemuan)

| Pertemuan | Tanggal | Media / Tempat | Topik Bahasan & Arahan Dosen | Status TASYS |
| :-: | :--- | :--- | :--- | :--- |
| #1 | 2026-11-20 | Google Drive / Email | Validasi Latar Belakang & Gap Riset DEAM | `[ ] Disetujui TASYS` |
| #2 | YYYY-MM-DD | Luring / Daring | Pembahasan Tinjauan Pustaka & Baseline Gaur | `[ ] Disetujui TASYS` |
| #3 | YYYY-MM-DD | Luring / Daring | Validasi Metodologi & Pipeline Trajectory | `[ ] Disetujui TASYS` |
| #4 | YYYY-MM-DD | Luring / Daring | ACC Naskah Sempro & Persetujuan Sidang | `[ ] Disetujui TASYS` |

---

## 📂 4. Berkas Kelengkapan Pendaftaran (Lampiran Checklist)
- [ ] Naskah Proposal Lengkap Bab 1–3 format UNESCO (`laporan-ta.pdf`)
- [ ] Lembar Persetujuan Sempro (ditandatangani Pembimbing)
- [ ] Lembar Deklarasi Pemanfaatan AI (Lampiran 2)
- [ ] Bukti Hasil Uji Turnitin (Similarity $\le 25\%$)
- [ ] Transkrip Akademik Terakhir
- [ ] Slide Presentasi 10 Menit (Typst / PPTX)
```

---

### Komponen 2: Integritas Akademik & Turnitin (`06-Naskah-Draft/`)

#### [NEW] `Turnitin-Similarity-Ledger.md`
Ledger untuk mencatat setiap iterasi pengecekan kemiripan Turnitin, eksklusi daftar pustaka, persentase kemiripan, dan riwayat perbaikan parafrase.

```markdown
---
title: "Turnitin Similarity Ledger & Log Parafrase"
tags:
  - turnitin
  - similarity
  - integritas-akademik
  - anti-plagiasi
---

# 🛡️ Turnitin Similarity Ledger & Log Parafrase

> **Standar ITERA:** Batas maksimum Similarity Index $\le \mathbf{25\%}$ (setelah eksklusi daftar pustaka) dan kutipan langsung $\le \mathbf{10\%}$. Dilarang fabrikasi teks dan dilarang salin-tempel mentah.

---

## 📊 Riwayat Uji Kemiripan

| Iterasi | Tanggal | Bagian Naskah | Similarity (%) | Quotes (%) | Status | Tautan Report PDF |
| :-: | :--- | :--- | :-: | :-: | :--- | :--- |
| Run 1 | YYYY-MM-DD | Bab 1 Pendahuluan | -- % | -- % | `EVALUASI` | [Report-Run1.pdf](file://...) |
| Run 2 | YYYY-MM-DD | Bab 1 + Bab 2 | -- % | -- % | `EVALUASI` | [Report-Run2.pdf](file://...) |
| Run Final | YYYY-MM-DD | Gabungan Bab 1–3 | **< 25%** | **< 10%** | `SIAP DAFTAR` | [Report-Final.pdf](file://...) |

---

## ✍️ Log Catatan Parafrase Kritis
- **Match 1 (Sumber X, Kemiripan Y%):**
  * *Teks Awal Terdeteksi:* "..."
  * *Hasil Parafrase Akademik Baru:* "..."
```

---

### Komponen 3: Kesiapan Code Walkthrough (`05-Eksperimen/`)

#### [NEW] `Peta-Kode-Code-Walkthrough.md`
Cheat-sheet teknis yang menghubungkan persamaan matematika Bab 3 dengan baris kode Python riil untuk memastikan kelulusan nilai maksimal pada sesi Walkthrough (bobot 10%).

```markdown
---
title: "Peta Kode untuk Code Walkthrough (Lampiran 4 Pedoman TA ITERA)"
tags:
  - code-walkthrough
  - eksperimen
  - sidangnya-ta
  - python
---

# 💻 Peta Kode untuk Code Walkthrough (Lampiran 4)

Dokumen ini adalah panduan cepat (*code-to-math mapping*) untuk sesi pembuktian kode di hadapan dewan penguji sidang.

---

## 🗺️ Matriks Relasi: Rumus Matematika Bab 3 $\leftrightarrow$ Implementasi Kode

| No | Komponen Teori / Rumus Bab 3 | Berkas Kode Sumber | Fungsi / Class Utama | Parameter Kunci & Catatan Teknis |
| :-: | :--- | :--- | :--- | :--- |
| 1 | **Protokol DEAM 45s & 2 Hz** | `src/data/deam_loader.py` | `load_deam_audio()` | `sr=22050, offset=15.0, duration=45.0` (eliminasi 15s warming up) |
| 2 | **Normalisasi Valence-Arousal** | `src/data/preprocessing.py` | `normalize_va_space()` | Min-Max scaling ke $[-1.0, +1.0]$ |
| 3 | **Ekstraksi Vektor Trajectory** | `src/models/trajectory.py` | `compute_song_trajectory()` | Perhitungan delta $\Delta V, \Delta A$ dan lereng linear $m$ |
| 4 | **Baseline KNN Candidate Generator** | `src/models/knn_baseline.py` | `KNNPlaylistGenerator` | $K$-Nearest Neighbors dengan metrik Euclidean jarak titik statis $(\bar{v}, \bar{a})$ |
| 5 | **Metrik Smoothness ($\mathcal{S}$)** | `src/metrics/evaluator.py` | `calculate_smoothness()` | Euclidean distance antara exit vector lagu $i$ ke entry vector lagu $i+1$ |
| 6 | **Metrik Evenness ($\mathcal{E}$)** | `src/metrics/evaluator.py` | `calculate_evenness()` | Variansi selisih jarak antar-titik waypoint playlist |
| 7 | **Boundary Jump Cost** | `src/metrics/evaluator.py` | `compute_boundary_cost()` | Penalti lonjakan emosi kasar pada sambungan lagu |

---

## 🚀 Panduan Replikasi Cepat saat Sidang (One-Command Run)
```powershell
# Smoke test eksekusi pipeline lengkap
uv run python experiments/run_benchmark.py --mode fast --subsample 0.2
```
```

---

### Komponen 4: Integrasi Dasbor

#### [MODIFY] `Catatan-Memori/Catatan-Memori-Logs/00-Dashboard/Master-Dashboard.md`
Menambahkan tautan cepat ke dokumen-dokumen baru ini di bawah bagian **Pusat Kendali & Folder Penting**:
* `Tracker-Prasyarat-Sempro`
* `Turnitin-Similarity-Ledger`
* `Peta-Kode-Code-Walkthrough`

---

## Verification Plan

### Automated Tests
* Validasi keberadaan file dan kelengkapan YAML frontmatter menggunakan skrip Python.
* Validasi keterhubungan seluruh wikilinks ke file target.

### Manual Verification
* Buka dokumen di Obsidian dan verifikasi bahwa tabel checklist dapat dicentang secara interaktif.
* Verifikasi tampilan Master Dashboard memuat link ke tracker baru dengan rapi.


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
