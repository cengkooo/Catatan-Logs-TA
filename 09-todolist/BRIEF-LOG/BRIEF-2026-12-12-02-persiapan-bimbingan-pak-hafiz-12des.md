---
title: "Walkthrough Persiapan Bimbingan Pak Hafiz (12 Desember 2026, 15.00 WIB)"
type: brief-log
date: 2026-12-12
time_wib: "13:13"
status: implemented
category: gdrive-bimbingan
topic: "Persiapan Bimbingan Pak Hafiz 12 Des"
conversation_id: 57687c83-2588-46de-a177-afa5f228932e
source_artifact: "57687c83-2588-46de-a177-afa5f228932e/walkthrough.md"
daily_log: "[[2026-12-12]]"
prompt_history: "[[Prompt-2026-12-12]]"
paired_artifacts:
  - "[[PLAN-2026-12-12-01-persiapan-bimbingan-pak-hafiz-12des]]"
related_todolist:
  - "[[16-Task-Checklist-Dokumen-Bimbingan-Pak-Hafiz]]"
related_folders:
  - "Catatan-Memori/Catatan-Memori-Logs/"
  - "EXPERIMENT/"
  - "EXPERIMENT/Code/"
  - "GDrive_Sprint_1_Deliverables/"
  - "google_workspace/"
  - "google_workspace/google_sheets/"
  - "proposal-penelitian-andryano-123140205/"
  - "proposal-penelitian-andryano-123140205/chapters/"
  - "proposal-penelitian-andryano-123140205/references.bib/"
  - "proposal-penelitian-andryano-123140205/thesis.pdf/"
  - "referensi/"
related_files:
  - "Catatan-Memori/Catatan-Memori-Logs/00-Dashboard/Kalender-Blok-Semester-8.md"
  - "Catatan-Memori/Catatan-Memori-Logs/03-Bimbingan/07-Lembar-Bawaan-Bimbingan-2026-12-12.md"
  - "Catatan-Memori/Catatan-Memori-Logs/03-Bimbingan/Lembar_Ringkas_Bimbingan_2026-12-12.pdf"
  - "Catatan-Memori/Catatan-Memori-Logs/03-Bimbingan/Lembar_Ringkas_Bimbingan_2026-12-12.typ"
  - "EXPERIMENT/Code/baseline_gaur/experiments/results/deam_intra_song_stats.json"
  - "EXPERIMENT/Code/proposed_trajectory/experiments/smoke_test.py"
  - "google_workspace/google_sheets/overhaul_sempro_spreadsheet.py"
  - "google_workspace/google_sheets/sync_semester8_roadmap_sheet.py"
  - "proposal-penelitian-andryano-123140205/chapters/chapter-1.tex"
  - "proposal-penelitian-andryano-123140205/references.bib"
  - "proposal-penelitian-andryano-123140205/thesis.pdf"
tags:
  - todolist
  - brief-log
  - gdrive-bimbingan
  - status/implemented
---

> [!success] Metadata Brief / Walkthrough & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-12-12, 13:13 WIB
> - **Topik Sesi:** Persiapan Bimbingan Pak Hafiz 12 Des
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `57687c83-2588-46de-a177-afa5f228932e/walkthrough.md`
> - **Log Harian:** Daily Log: [[2026-12-12]] | Prompt History: [[Prompt-2026-12-12]]
> - **Pasangan Plan:** [[PLAN-2026-12-12-01-persiapan-bimbingan-pak-hafiz-12des]]
> - **Catatan 09-todolist Terkait:** [[16-Task-Checklist-Dokumen-Bimbingan-Pak-Hafiz]]
> - **Folder Terkait:** `Catatan-Memori/Catatan-Memori-Logs/`, `EXPERIMENT/`, `EXPERIMENT/Code/`, `GDrive_Sprint_1_Deliverables/`, `google_workspace/`, `google_workspace/google_sheets/`, `proposal-penelitian-andryano-123140205/`, `proposal-penelitian-andryano-123140205/chapters/`, `proposal-penelitian-andryano-123140205/references.bib/`, `proposal-penelitian-andryano-123140205/thesis.pdf/`, `referensi/`
> - **Berkas Terkait:** `Catatan-Memori/Catatan-Memori-Logs/00-Dashboard/Kalender-Blok-Semester-8.md`, `Catatan-Memori/Catatan-Memori-Logs/03-Bimbingan/07-Lembar-Bawaan-Bimbingan-2026-12-12.md`, `Catatan-Memori/Catatan-Memori-Logs/03-Bimbingan/Lembar_Ringkas_Bimbingan_2026-12-12.pdf`, `Catatan-Memori/Catatan-Memori-Logs/03-Bimbingan/Lembar_Ringkas_Bimbingan_2026-12-12.typ`, `EXPERIMENT/Code/baseline_gaur/experiments/results/deam_intra_song_stats.json`, `EXPERIMENT/Code/proposed_trajectory/experiments/smoke_test.py`, `google_workspace/google_sheets/overhaul_sempro_spreadsheet.py`, `google_workspace/google_sheets/sync_semester8_roadmap_sheet.py` (+3 lainnya di frontmatter)
> - **Navigasi:** [[00-Index-BRIEF-LOG]] | [[00-Index-PLAN]] | [[00-Index-Todolist]]

---

# Walkthrough Persiapan Bimbingan Pak Hafiz (12 Desember 2026, 15.00 WIB)

## Ringkasan Pekerjaan yang Diselesaikan

1. **Audit Bab I, Sitasi/Label LaTeX, dan Verifikasi PoC `smoke_test.py`**
   * Memeriksa seluruh kunci sitasi dan label referensi di [chapter-1.tex](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/chapters/chapter-1.tex), `chapter-2.tex`, dan `chapter-3.tex` terhadap [references.bib](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/references.bib): seluruh sitasi (`17` di Bab I, `37` di Bab II, `20` di Bab III) dan seluruh `\label` (`Missing labels: []`) valid.
   * Memeriksa kesesuaian angka EDA DEAM di Bab I terhadap [deam_intra_song_stats.json](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/EXPERIMENT/Code/baseline_gaur/experiments/results/deam_intra_song_stats.json) (`1802` lagu, `1768` atau `98,11%` bergeser internal, `mean_euclidean_displacement = 0.1937`, `max_intra_song_a_range = 0.595`), serta mengompilasi ulang [thesis.pdf](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/thesis.pdf) (`58` halaman, `12/12/2026 12:25:43 PM`).
   * Menjalankan [smoke_test.py](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/EXPERIMENT/Code/proposed_trajectory/experiments/smoke_test.py) untuk rute `Q3 -> Q1` (`M = 12`):
     * `Baseline Gaur (K=7)`: Smoothness `0.9781`, Evenness VA Var `0.000349`, CBJC `2.7155`, Mean BJC `0.2469`.
     * `Proposed Ablation OFF (K=20)`: Smoothness `0.9611`, Evenness VA Var `0.000481`, CBJC `2.9301`, Mean BJC `0.2664`.
     * `Proposed Trajectory ON (K=20)`: Smoothness `0.9818`, Evenness VA Var `0.000968`, CBJC `2.6740`, Mean BJC `0.2431`.

2. **Pembaruan Google Sheets (`Master Dashboard Sempro`, ID `1Iu5A5hGb0ZI4K9G48n8dv2W-SpkjMajS5go47I5D1cI`)**
   * Membuat skrip [sync_semester8_roadmap_sheet.py](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/google_workspace/google_sheets/sync_semester8_roadmap_sheet.py) dan menjalankannya (`--dry-run` lalu `--apply`).
   * Menambah tab **`🗓️ Roadmap Sem8 (Des-Jun)`** (`sheetId=1742591785`, `39` baris) berisi Target Keras, Sprint 1 sampai 6, dan jadwal bimbingan Des 2026 sampai Jun 2027.
   * Memperbarui tab **`🗓️ Jadwal Mingguan (Google Calendar)`** (`sheetId=888777`, `15` baris) agar bebas jadwal kuliah wajib/asdos dan selaras dengan [Kalender-Blok-Semester-8.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/00-Dashboard/Kalender-Blok-Semester-8.md).

3. **Pembuatan Lembar Ringkas Konsultasi PDF**
   * Menyusun [07-Lembar-Bawaan-Bimbingan-2026-12-12.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/03-Bimbingan/07-Lembar-Bawaan-Bimbingan-2026-12-12.md) dan [Lembar_Ringkas_Bimbingan_2026-12-12.typ](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/03-Bimbingan/Lembar_Ringkas_Bimbingan_2026-12-12.typ), lalu mengompilasi [Lembar_Ringkas_Bimbingan_2026-12-12.pdf](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/03-Bimbingan/Lembar_Ringkas_Bimbingan_2026-12-12.pdf) (`147.258` byte) via `typst compile`.

4. **Sinkronisasi Folder Portal Dosen Pembimbing**
   * Memperbarui berkas di [GDrive_Sprint_1_Deliverables/00_PORTAL_DOSEN_PEMBIMBING](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/GDrive_Sprint_1_Deliverables/00_PORTAL_DOSEN_PEMBIMBING): `Draf_Proposal_Terbaru.pdf` (dari `thesis.pdf` terbaru), `Slide_Progres_Terbaru.pdf` (dari `progres_m01.pdf`), `Kartu_Kendali_Bimbingan.pdf` (dari `kartu_kendali_bimbingan.pdf`), `Lembar_Ringkas_Bimbingan_2026-12-12.pdf`, serta [README_PANDUAN_PEMBIMBING.txt](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/GDrive_Sprint_1_Deliverables/00_PORTAL_DOSEN_PEMBIMBING/README_PANDUAN_PEMBIMBING.txt).

---

## Hasil Verifikasi Akhir

| Pengecekan | Perintah / Target | Hasil Teramati |
| :--- | :--- | :--- |
| Demo PoC | `python EXPERIMENT\Code\proposed_trajectory\experiments\smoke_test.py` | Exit `0`, `1802` trek & trajektori termuat, tabel 3 model tercetak. |
| Kompilasi LaTeX | `xelatex -> bibtex -> xelatex -> xelatex thesis.tex` | `thesis.pdf` (`58` halaman) terbit; `0` sitasi dan label hilang di Bab I–III. |
| Google Sheets | `sync_semester8_roadmap_sheet.py --apply` + API readback | Tab `🗓️ Roadmap Sem8 (Des-Jun)` (`39` baris) & `🗓️ Jadwal Mingguan (Google Calendar)` (`15` baris) terverifikasi. |
| Typst PDF Ringkas | `typst compile ...Lembar_Ringkas_Bimbingan_2026-12-12.typ` | Exit `0`, PDF `147.258` byte tersimpan dan tersalin ke Portal Dosen. |

> [!NOTE]
> Jika Pak Hafiz meminta tautan Google Drive langsung, unggah/sinkronkan isi folder lokal `GDrive_Sprint_1_Deliverables/00_PORTAL_DOSEN_PEMBIMBING/` ke Google Drive sebelum sesi berikutnya.

---

## Pembaruan Lanjutan: Perombakan Total Spreadsheet Command Center (`TA SEMESTER 8`)

Melalui skrip [overhaul_sempro_spreadsheet.py](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/google_workspace/google_sheets/overhaul_sempro_spreadsheet.py), seluruh spreadsheet `1Iu5A5hGb0ZI4K9G48n8dv2W-SpkjMajS5go47I5D1cI` telah dirombak total dari jadwal November 2026 menjadi **TA SEMESTER 8 (SEMPRO & SEMHAS) | 123140205** (`11` tab aktif):

* **Tab yang dihapus:** `🚨 EMERGENCY 16-25 NOV` (`sheetId=2029220097`).
* **Tab baru & hasil rombak total:**
  * `[0]` `🎯 Master Dashboard & Roadmap` (`id=0`, `53` baris): KPI otomatis (`29` total task, `5` selesai, `17.2%` progres, `44 Hari Menuju Batas Daftar (25 Jan 2027)`), kartu navigasi Sprint 1 sampai 6, tabel timeline Des 2026 sampai Jul 2027, dan protokol risiko/eksekusi.
  * `[1]` `🗓️ Roadmap Sem8 (Des-Jun)` (`id=1742591785`, `39` baris): Target Keras, Peta Sprint 1 sampai 6, dan jadwal bimbingan Des 2026 sampai Jun 2027.
  * `[2]` `📊 Interactive Gantt Chart` (`id=999123`, `32` baris): Timeline mingguan `31` minggu (`12 Des 2026` sampai `Jul 2027`) dengan `SPARKLINE` dan simbol otomatis.
  * `[3..8]` `⚡ Sprint 1` (`1926257518`), `🔬 Sprint 2` (`364506431`), `🛠️ Sprint 3` (`114850645`), `🎓 Sprint 4` (`1479577961`), `🚀 Sprint 5` (`1912043008`), dan `🏆 Sprint 6` (`839079223`): Papan Kanban + tabel operasional sinkron dengan `Sprint-1..6.md`.
  * `[9]` `🗓️ Jadwal Mingguan (Google Calendar)` (`id=888777`, `15` baris): Blok fokus penuh Semester 8 tanpa jadwal kuliah wajib/asdos.
  * `[10]` `📌 Log Re-Baseline & Prasyarat` (`id=1344376414`, `28` baris): Log re-baseline Des 2026, checklist syarat Sempro, dan log bimbingan TASYS.
* **Verifikasi `--verify`:** Seluruh `12` tab lolos pemeriksaan dengan `errors=[]` (nol error rumus `#REF!`, `#ERROR!`, `#VALUE!`, `#NAME?`, `#N/A`, `#DIV/0!`).
* **Perbaikan Tombol, Warna, & Halaman Tutorial Lanjutan:**
  * Memperbaiki helper `repeat_cell()` pada [overhaul_sempro_spreadsheet.py](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/google_workspace/google_sheets/overhaul_sempro_spreadsheet.py) agar tidak menimpa warna latar belakang saat mengatur alignment/format angka, serta menerapkan format tanggal `yyyy-mm-dd` di seluruh kolom target tanggal.
  * Mengisi penuh `14` tombol Launchpad (`B8..O8`), mengganti tautan `mailto:` dengan URL Gmail Web Compose agar bisa langsung diklik di browser, memberi warna khas per kategori/Sprint (`Teal`, `Cyan`, `Amber`, `Purple`, `Emerald`, `Bronze`), mewarnai kolom status & timeline `Des 2026 - Jul 2027`, dan menambahkan tombol `🏠 KEMBALI KE DASHBOARD` di setiap sub-tab.
  * Menambahkan tab baru **`[1] 📘 Panduan & Tutorial`** (`id=893062455`, `39` baris) berisi peta hyperlink ke seluruh tab, tutorial penggunaan harian/mingguan, legenda warna status, dan ringkasan SOP bimbingan Pak Hafiz serta Pedoman TA ITERA.



---

Navigasi: [[00-Index-BRIEF-LOG]] | [[00-Index-PLAN]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
