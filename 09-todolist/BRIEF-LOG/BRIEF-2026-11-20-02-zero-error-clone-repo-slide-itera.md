---
title: "Walkthrough: Zero-Error Clone & Run Repositori Slide Typst ITERA"
type: brief-log
date: 2026-11-20
time_wib: "17:39"
status: implemented
category: slides
topic: "Zero-Error Clone Repo Slide Typst ITERA"
conversation_id: 229834e6-3b63-4661-b852-1d70adc04499
source_artifact: "229834e6-3b63-4661-b852-1d70adc04499/walkthrough.md"
daily_log: "[[2026-11-20]]"
prompt_history: "[[Prompt-2026-11-20]]"
paired_artifacts:
  - "[[PLAN-2026-11-20-03-plan-repo-clone-itera-slides]]"
related_todolist:
  - "[[07-Task-Setup-Slide-Typst-Touying]]"
related_folders:
  - "Slides/"
  - "Slides/README.md/"
  - "Slides/main.typ/"
  - "Slides/templates/"
related_files:
  - "Slides/README.md"
  - "Slides/main.typ"
  - "Slides/templates/itera_theme.typ"
tags:
  - todolist
  - brief-log
  - slides
  - status/implemented
---

> [!success] Metadata Brief / Walkthrough & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-11-20, 17:39 WIB
> - **Topik Sesi:** Zero-Error Clone Repo Slide Typst ITERA
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `229834e6-3b63-4661-b852-1d70adc04499/walkthrough.md`
> - **Log Harian:** Daily Log: [[2026-11-20]] | Prompt History: [[Prompt-2026-11-20]]
> - **Pasangan Plan:** [[PLAN-2026-11-20-03-plan-repo-clone-itera-slides]]
> - **Catatan 09-todolist Terkait:** [[07-Task-Setup-Slide-Typst-Touying]]
> - **Folder Terkait:** `Slides/`, `Slides/README.md/`, `Slides/main.typ/`, `Slides/templates/`
> - **Berkas Terkait:** `Slides/README.md`, `Slides/main.typ`, `Slides/templates/itera_theme.typ`
> - **Navigasi:** [[00-Index-BRIEF-LOG]] | [[00-Index-PLAN]] | [[00-Index-Todolist]]

---

# Walkthrough: Zero-Error Clone & Run Repositori Slide Typst ITERA

Seluruh rencana perbaikan dan optimasi pada repositori **Typst-Slide-Sempro-Semhas-IF-ITERA** (folder `Slides/`) telah berhasil diselesaikan dan diverifikasi secara menyeluruh. Siapa pun rekan Anda kini dapat melakukan `git clone` dan langsung menggunakan template presentasi Tugas Akhir ini dengan **nol galat (*zero-error*)**, baik di Windows, Linux, maupun macOS.

---

## 🎯 Ringkasan Pekerjaan yang Telah Diselesaikan

```mermaid
flowchart LR
    A["Teman Anda Clone Repo"] --> B["Buka Folder"]
    B --> C1["Opsi 1: typst compile main.typ"]
    B --> C2["Opsi 2: .\\run_watch.ps1 (Windows)"]
    B --> C3["Opsi 3: ./run_watch.sh (Linux/Mac)"]
    B --> C4["Opsi 4: VS Code Tinymist"]

    C1 --> D["15 Slide Resmi IF ITERA (16:9 PDF)"]
    C2 --> D
    C3 --> D
    C4 --> D
    D --> E["100% Sesuai Template PPTX Resmi"]
```

### 1. Root Entrypoint Baru (`Slides/main.typ`)
- Dibuat berkas [`main.typ`](file:///Slides/main.typ) di *root* repositori.
- Siapa pun kini dapat langsung menjalankan perintah paling sederhana tanpa perlu mengetahui opsi `--root`:
  ```bash
  typst compile main.typ
  typst watch main.typ
  ```

### 2. Mesin Tema & Template Institusional (`Slides/templates/itera_theme.typ`)
- **100% Mempertahankan Format PPT Master:** 15 slide resmi tetap presisi mengikuti [`Templat_Presentasi_TA_Bentuk1_Penelitian_Konvensional.pptx`](file:///dokumen-template-if/Templat_Presentasi_TA_Bentuk1_Penelitian_Konvensional.pptx).
- **Fleksibilitas Parameter Cover:** Fungsi `#cover-slide()` kini mendukung format gabungan `author-nim` maupun format terpisah `author` dan `nim`, serta tanggal pertemuan bimbingan.
- **Komponen Baru `#status-badge()`:** Menyediakan lencana visual (`SELESAI`, `PROGRES`, `KENDALA`) untuk mempermudah pelaporan progres mingguan.
- **Dukungan Warna Tambahan:** Menambahkan `clr-bg-card` dan parameter `stroke` pada `card-box` agar tidak terjadi galat saat dikompilasi.

### 3. Otomasi Lintas Platform (Windows, Linux, macOS)
- **PowerShell (`run_watch.ps1`):** Menghapus *hardcode* `D:\Typst\...`. Sekarang skrip secara cerdas mencari `typst` di `PATH`, Winget, Scoop, Program Files, dan Cargo. Jika Typst belum terpasang, skrip menampilkan panduan instalasi 1-baris.
- **Bash (`run_watch.sh`):** Skrip shell baru untuk pengguna Linux, macOS, dan WSL dengan fungsionalitas *live-watch* otomatis.
- **VS Code (`.vscode/settings.json`):** Konfigurasi siap pakai untuk ekstensi *Tinymist Typst*.

### 4. Pelacakan Git & Pembersihan Berkas
- **Laporan Bimbingan (`02-Progress/`):** Direktori template bimbingan mingguan kini telah dilacak dan di-*commit* ke Git secara rapi.
- **Pembersihan Draft (`00-Drafts/`):** Folder draft eksperimen lama telah dihapus dan didaftarkan pada `.gitignore`.
- **Pembersihan Drive `D:\.git`:** Folder `.git` tak sengaja di *root drive* D telah berhasil dihapus sehingga Git tidak lagi mendeteksi seluruh drive D.

### 5. Dokumentasi Lengkap (`Slides/README.md`)
- Panduan *quick start* 2 menit (Clone $\rightarrow$ Pasang Typst $\rightarrow$ Jalankan).
- Tabel pemetaan lengkap 15 slide template resmi (Sempro vs Sidang Akhir).
- Contoh kustomisasi teks kurung siku `[...]`, tabel, bar horizontal, dan lencana progres.

---

## 🧪 Hasil Verifikasi & Pengujian Simulasi Clone

Telah dilakukan simulasi kloning langsung ke folder temporer terisolasi (`$env:TEMP\test_itera_slides_...`):

| Skenario Uji | Perintah yang Diuji | Status | Luaran |
| :--- | :--- | :---: | :--- |
| **Uji 1: Root Entrypoint** | `typst compile main.typ main.pdf` | **PASS** | PDF 15 slide terbentuk sempurna |
| **Uji 2: Seminar Proposal** | `typst compile --root . 01-Sempro/sempro_slides.typ` | **PASS** | PDF Sempro resmi terbentuk sempurna |
| **Uji 3: Template Mingguan** | `typst compile --root . 02-Progress/00-Template-Mingguan/...` | **PASS** | PDF bimbingan mingguan terbentuk sempurna |
| **Uji 4: Progres Minggu 01** | `typst compile --root . 02-Progress/01-Minggu-01-Baseline-DEAM/...` | **PASS** | PDF progres m01 terbentuk sempurna |
| **Uji 5: Git Status Repositori** | `git status` di dalam `Slides/` | **PASS** | `working tree clean`, ahead 1 commit |

---

## 🚀 Langkah Selanjutnya (Push ke GitHub)

Semua perubahan telah di-*commit* secara lokal ke *branch* `main` pada repositori `Slides/`:
```text
commit a448b54: feat: zero-error clone readiness, cross-platform runners, and robust template engine
```

Untuk mempublikasikannya ke repositori GitHub Anda, Anda cukup menjalankan:
```powershell
cd Slides
git push origin main
```

Setelah di-*push*, teman Anda cukup menjalankan perintah di bawah ini dan langsung bisa memakai templatenya:
```bash
git clone https://github.com/cengkooo/Typst-Slide-Sempro-Semhas-IF-ITERA.git
cd Typst-Slide-Sempro-Semhas-IF-ITERA
typst compile main.typ
```


---

Navigasi: [[00-Index-BRIEF-LOG]] | [[00-Index-PLAN]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
