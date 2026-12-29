---
title: "Rencana Implementasi: Zero-Error Clone & Run untuk Repositori Typst Slide ITERA"
type: plan
date: 2026-11-20
time_wib: "17:06"
status: implemented
category: slides
topic: "Zero-Error Clone Repo Slide Typst ITERA"
conversation_id: 229834e6-3b63-4661-b852-1d70adc04499
source_artifact: "229834e6-3b63-4661-b852-1d70adc04499/plan_repo_clone_itera_slides.md"
daily_log: "[[2026-11-20]]"
prompt_history: "[[Prompt-2026-11-20]]"
paired_artifacts:
  - "[[BRIEF-2026-11-20-02-zero-error-clone-repo-slide-itera]]"
related_todolist:
  - "[[07-Task-Setup-Slide-Typst-Touying]]"
related_folders:
  - "EXPERIMENT/"
  - "Slides/"
  - "Slides/.gitignore/"
  - "Slides/.vscode/"
  - "Slides/01-Sempro/"
  - "Slides/02-Progress/"
  - "Slides/README.md/"
  - "Slides/main.typ/"
  - "Slides/reference/"
  - "Slides/run_watch.ps1/"
  - "Slides/run_watch.sh/"
  - "Slides/templates/"
related_files:
  - "Slides/.gitignore"
  - "Slides/.vscode/settings.json"
  - "Slides/01-Sempro/run_watch.ps1"
  - "Slides/02-Progress/00-Template-Mingguan/template_mingguan.typ"
  - "Slides/02-Progress/01-Minggu-01-Baseline-DEAM/progres_m01.typ"
  - "Slides/02-Progress/run_watch.ps1"
  - "Slides/README.md"
  - "Slides/main.typ"
  - "Slides/reference/Templat_Presentasi_TA_Bentuk1_Penelitian_Konvensional.pptx"
  - "Slides/run_watch.ps1"
  - "Slides/run_watch.sh"
  - "Slides/templates/itera_theme.typ"
tags:
  - todolist
  - plan-artifact
  - slides
  - status/implemented
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-11-20, 17:06 WIB
> - **Topik Sesi:** Zero-Error Clone Repo Slide Typst ITERA
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `229834e6-3b63-4661-b852-1d70adc04499/plan_repo_clone_itera_slides.md`
> - **Log Harian:** Daily Log: [[2026-11-20]] | Prompt History: [[Prompt-2026-11-20]]
> - **Pasangan Brief-Log:** [[BRIEF-2026-11-20-02-zero-error-clone-repo-slide-itera]]
> - **Catatan 09-todolist Terkait:** [[07-Task-Setup-Slide-Typst-Touying]]
> - **Folder Terkait:** `EXPERIMENT/`, `Slides/`, `Slides/.gitignore/`, `Slides/.vscode/`, `Slides/01-Sempro/`, `Slides/02-Progress/`, `Slides/README.md/`, `Slides/main.typ/`, `Slides/reference/`, `Slides/run_watch.ps1/`, `Slides/run_watch.sh/`, `Slides/templates/`
> - **Berkas Terkait:** `Slides/.gitignore`, `Slides/.vscode/settings.json`, `Slides/01-Sempro/run_watch.ps1`, `Slides/02-Progress/00-Template-Mingguan/template_mingguan.typ`, `Slides/02-Progress/01-Minggu-01-Baseline-DEAM/progres_m01.typ`, `Slides/02-Progress/run_watch.ps1`, `Slides/README.md`, `Slides/main.typ` (+4 lainnya di frontmatter)
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Rencana Implementasi: Zero-Error Clone & Run untuk Repositori Typst Slide ITERA

## Deskripsi Tujuan
Memastikan repositori GitHub **Typst-Slide-Sempro-Semhas-IF-ITERA** (pada direktori `Slides/`) dapat di-*clone* oleh siapa pun (mahasiswa, dosen, penguji, atau kontributor publik) dan langsung dapat dikompilasi serta dijalankan secara *live-reload* tanpa galat (*zero-error out-of-the-box*), baik di **Windows, Linux, maupun macOS**. 

Perubahan ini **100% mempertahankan bentuk visual, struktur 15 slide, palet warna resmi, tipografi, dan elemen desain** dari template PowerPoint institusional resmi Program Studi Teknik Informatika ITERA: [`Templat_Presentasi_TA_Bentuk1_Penelitian_Konvensional.pptx`](file:///dokumen-template-if/Templat_Presentasi_TA_Bentuk1_Penelitian_Konvensional.pptx).

---

## User Review Required

> [!IMPORTANT]
> **1. Git Tracking Direktori `02-Progress/`**  
> Direktori `02-Progress/` (berisi template bimbingan mingguan dan laporan Minggu 01) saat ini berstatus *untracked* di Git lokal. Sementara itu, `README.md` dan skrip `run_watch.ps1` sudah merujuk direktori ini. Kami mengusulkan untuk menambahkan dan meng-*commit* `02-Progress/` ke Git agar siapa pun yang meng-*clone* repositori langsung memiliki struktur lengkap tanpa error berkas hilang.

> [!WARNING]
> **2. Pembersihan `.git` Tak Sengaja pada Root Drive `D:\`**  
> Pada saat pemeriksaan sistem, ditemukan direktori tersembunyi `D:\.git` (tanpa *commit*, dibuat hari ini 20 Nov 2026 pukul 16:45). Hal ini menyebabkan perintah Git di luar folder repositori mendeteksi seluruh drive D:. Kami menyarankan Anda menghapus folder `D:\.git` tersebut secara manual agar tidak mengganggu operasional Git di drive D:.

> [!NOTE]
> **3. Salinan File Referensi PPTX ke dalam Repositori**  
> File master [`Templat_Presentasi_TA_Bentuk1_Penelitian_Konvensional.pptx`](file:///dokumen-template-if/Templat_Presentasi_TA_Bentuk1_Penelitian_Konvensional.pptx) saat ini berada di folder parent (`dokumen-template-if/`). Kami mengusulkan untuk menyertakan salinan berkas ini di dalam folder `reference/` pada repositori `Slides/` agar pengguna yang meng-*clone* dapat langsung membandingkan kesesuaian visual 1:1 antara PPTX asli dan output Typst.

---

## Pertanyaan Terbuka (Open Questions)

1. **Apakah berkas PPTX asli ingin disertakan langsung di repositori `Slides/reference/`?**
   - *Opsi A (Direkomendasikan):* Ya, masukkan file `Templat_Presentasi_TA_Bentuk1_Penelitian_Konvensional.pptx` ke folder `reference/` agar repositori *self-contained*.
   - *Opsi B:* Tidak perlu menyertakan file binary PPTX, cukup cantumkan tautan atau catatan di `README.md`.
2. **Apakah berkas `00-Drafts/` ingin dimasukkan ke `.gitignore` atau tetap disimpan di repositori?**
   - *Opsi A (Direkomendasikan):* Masukkan `00-Drafts/` ke `.gitignore` agar repositori publik tetap bersih dan profesional.
   - *Opsi B:* Tetap lacak `00-Drafts/` sebagai arsip riwayat pembuatan template.

---

## Analisis Masalah Saat Ini (*Current Pain Points*)

Berdasarkan audit teknis, jika seseorang melakukan `git clone` terhadap repositori saat ini, mereka akan mengalami kendala berikut:

```mermaid
flowchart TD
    A["git clone https://github.com/cengkooo/Typst-Slide-Sempro-Semhas-IF-ITERA.git"] --> B["Pengguna baru menjalankan perintah"]
    B --> C1["typst compile 01-Sempro/sempro_slides.typ"]
    B --> C2[".\\run_watch.ps1 -Target sempro"]
    B --> C3["typst compile 02-Progress/..."]
    B --> C4["Pengguna Linux / macOS"]

    C1 -->|ERROR| E1["error: file not found (/templates/itera_theme.typ)<br>Typst sandbox default root adalah folder file"]
    C2 -->|GAGAL| E2["Hardcoded path D:\\Typst\\... tidak ada di PC pengguna"]
    C3 -->|ERROR| E3["error: unexpected argument: author<br>missing status-badge function di theme"]
    C4 -->|BINGUNG| E4["Tidak ada skrip bash (.sh) atau Makefile"]

    E1 --> SOL["Solusi: Entrypoint main.typ di root + dokumentasi --root ."]
    E2 --> SOL
    E3 --> SOL
    E4 --> SOL
```

1. **Galat Resolusi Root Typst (`error: file not found`)**:  
   Di dalam `01-Sempro/sempro_slides.typ`, import tema menggunakan `#import "/templates/itera_theme.typ": *`. Typst secara *default* menetapkan *sandbox root* ke folder berkas yang dikompilasi (`01-Sempro/`). Jika pengguna menjalankan `typst compile 01-Sempro/sempro_slides.typ` tanpa argumen `--root .`, kompilasi gagal seketika.
2. **Hardcoded Path Spesifik Komputer Lokal**:  
   Skrip `run_watch.ps1` mendefinisikan:
   ```powershell
   $typstPath = "D:\Typst\typst-x86_64-pc-windows-msvc\typst.exe"
   ```
   Pengguna di mesin lain yang memasang Typst via PATH, Winget, Scoop, atau Cargo akan mengalami *warning* atau kegagalan jika *fallback* tidak bekerja sempurna.
3. **Bug Argumen & Fungsi Hilang pada Modul Progres**:  
   Kompilasi `02-Progress/` gagal dengan galat `unexpected argument: author` (karena tema mengharapkan `author-nim`) dan memanggil fungsi `#status-badge()` yang belum didefinisikan di `itera_theme.typ`.
4. **Ketiadaan Dukungan Lintas Platform (Linux/macOS)**:  
   Hanya tersedia skrip PowerShell (`.ps1`). Pengguna Linux/macOS memerlukan skrip shell (`.sh`) atau perintah standar CLI Typst. Selain itu, font `Georgia` perlu memiliki *fallback* aman (`Nimbus Roman`, `Liberation Serif`) agar tidak terjadi *font warning* di Ubuntu/Debian.
5. **Urutan Alur Kerja README yang Membingungkan**:  
   README saat ini menempatkan `powershell -File "scripts\sync_experiment_assets.ps1"` sebagai Langkah 1. Pengguna hasil *clone* tidak memiliki direktori lab eksperimen lokal (`..\..\EXPERIMENT\Code\...`), sehingga langkah ini akan memunculkan pesan *warning* dan membingungkan pengguna baru.

---

## Rencana Perubahan (Proposed Changes)

### 1. Komponen Tema & Layout (`Slides/templates/itera_theme.typ`)

#### [MODIFY] `Slides/templates/itera_theme.typ`
- **Fleksibilitas Parameter Cover**: Menyesuaikan `cover-slide` agar menerima parameter fleksibel: baik `author-nim` (format PPTX) maupun `author` + `nim` (format progres), serta `created-date` dan `meeting-date`.
- **Implementasi Fungsi `status-badge`**: Menambahkan komponen visual status lencana bimbingan (`DONE`, `IN_PROGRESS`, `BLOCKED`, `SELESAI`, `PROGRES`, `KENDALA`) menggunakan palet institusional ITERA.
- **Font Stack Fallback**: Mengubah `font: "Georgia"` menjadi `font: ("Georgia", "Nimbus Roman", "Liberation Serif", "Times New Roman", "serif")` agar kompatibel 100% di semua sistem operasi tanpa mengubah tampilan di Windows/Mac.
- **Integritas PPTX**: Memastikan 15 slide layout tetap sama persis dengan `Templat_Presentasi_TA_Bentuk1_Penelitian_Konvensional.pptx`.

```typst
// Cuplikan Perbaikan cover-slide & status-badge
#let status-badge(status) = {
  let s = upper(str(status))
  let (bg, fg, label) = if s in ("DONE", "SELESAI") {
    (rgb("dcfce7"), clr-success, "SELESAI")
  } else if s in ("IN_PROGRESS", "PROGRES") {
    (rgb("fef3c7"), clr-warning, "PROGRES")
  } else {
    (rgb("fee2e2"), clr-danger, "KENDALA")
  }
  box(
    fill: bg,
    radius: 4pt,
    inset: (x: 7pt, y: 3pt),
    outset: 0pt,
    baseline: 1pt,
    text(size: 10pt, weight: "bold", fill: fg, font: ("Georgia", "serif"))[#label]
  )
}
```

---

### 2. Komponen Entrypoint & Otomasi Cross-Platform

#### [NEW] `Slides/main.typ`
Entrypoint di root repositori yang secara otomatis menyertakan `01-Sempro/sempro_slides.typ`. Dengan adanya file ini di root, siapa pun bisa langsung mengetik perintah Typst paling natural tanpa repot mengatur root:
```bash
typst compile main.typ
typst watch main.typ
```

#### [MODIFY] `Slides/run_watch.ps1`, `Slides/01-Sempro/run_watch.ps1`, `Slides/02-Progress/run_watch.ps1`
- Menghapus hardcode `D:\Typst\...`.
- Mendeteksi `typst` di `PATH` sistem (`Get-Command typst`).
- Bila tidak ada di PATH, mengecek lokasi standar Windows (`$env:LOCALAPPDATA\Programs\Typst`, `$env:ProgramFiles\Typst`, Scoop, Cargo).
- Jika Typst belum terpasang, menampilkan instruksi instalasi 1 baris yang sangat ramah (`winget install --id Typst.Typst`).

#### [NEW] `Slides/run_watch.sh`
Skrip Bash lintas platform untuk pengguna Linux, macOS, dan WSL:
```bash
#!/usr/bin/env bash
# Live Watcher untuk Slide Presentasi ITERA (Linux / macOS / WSL)
TARGET="${1:-sempro}"
if ! command -v typst &> /dev/null; then
  echo "Error: typst tidak ditemukan. Pasang via 'brew install typst' atau 'cargo install --locked typst-cli'"
  exit 1
fi
...
```

#### [NEW] `Slides/.vscode/settings.json`
Konfigurasi VS Code untuk ekstensi **Tinymist Typst** (ekstensi resmi terpopuler) sehingga saat pengguna membuka folder di VS Code, slide langsung terdeteksi dengan root yang tepat dan dapat di-*preview* dengan 1 klik.

---

### 3. Modul Progres & Perbaikan Berkas

#### [MODIFY] `Slides/02-Progress/00-Template-Mingguan/template_mingguan.typ`
- Menyesuaikan pemanggilan `cover-slide` agar sinkron dengan tema.

#### [MODIFY] `Slides/02-Progress/01-Minggu-01-Baseline-DEAM/progres_m01.typ`
- Menyesuaikan pemanggilan `cover-slide` agar sinkron dengan tema.

#### [NEW] `Slides/reference/Templat_Presentasi_TA_Bentuk1_Penelitian_Konvensional.pptx`
- Menyertakan berkas template PowerPoint resmi agar pengguna dapat memverifikasi kesesuaian format secara langsung.

---

### 4. Pembaruan Komprehensif `Slides/README.md`

#### [MODIFY] `Slides/README.md`
README akan direstrukturisasi dengan standar repositori open-source profesional:
1. **Header & Badges**: Nama repositori, Typst 0.15+, format PPTX Bentuk 1 ITERA.
2. **Tampilan Visual Slide**: Mempertahankan screenshot slide beresolusi tinggi yang sudah ada.
3. **Instalasi Typst (1 Menit)**:
   - Windows: `winget install Typst.Typst` atau `scoop install typst`
   - macOS: `brew install typst`
   - Linux: `cargo install --locked typst-cli` atau via package manager distro
   - VS Code: Rekomendasi ekstensi "Tinymist Typst"
4. **Cara Menjalankan (Quick Start - 3 Alternatif)**:
   - **Opsi 1 (Paling Sederhana - CLI Murni):**
     ```bash
     typst compile --root . 01-Sempro/sempro_slides.typ
     typst watch --root . 01-Sempro/sempro_slides.typ
     ```
   - **Opsi 2 (PowerShell di Windows):**
     ```powershell
     .\run_watch.ps1 -Target sempro
     .\run_watch.ps1 -Target 01
     ```
   - **Opsi 3 (Bash di Linux/macOS):**
     ```bash
     chmod +x run_watch.sh
     ./run_watch.sh sempro
     ./run_watch.sh 01
     ```
5. **Struktur 15 Slide Template PPTX**:
   Tabel pemetaan 15 slide template resmi (Cover, Pengantar, Seminar Proposal Wajib/Pilihan, Sidang Akhir Wajib/Pilihan, Penutup) sehingga pengguna paham fungsi tiap bagian.
6. **Panduan Kustomisasi**: Cara mengganti judul, nama mahasiswa/NIM, dosen pembimbing, dan mengisi data tabel/grafik.
7. **Pembersihan Alur Sinkronisasi**: Bagian `sync_experiment_assets.ps1` dipindahkan ke subbab teknis lanjutan khusus pengembang utama yang terhubung dengan lab komputasi.

---

### 5. Konfigurasi Git & Pelacakan File

#### [MODIFY] `Slides/.gitignore`
- Mengabaikan folder draft sementara `00-Drafts/`.
- Memastikan file `.vscode/settings.json` tetap ter-track.
- Memastikan aset `reference/*.pptx` ter-track.
- Menjaga PDF resmi (`01-Sempro/sempro_slides.pdf`) tetap ter-track sebagai artefak *preview* instan di GitHub.

---

## Rencana Verifikasi (Verification Plan)

### Automated Tests
1. **Kompilasi Seluruh Slide Typst**:
   ```powershell
   cd Slides
   typst compile --root . 01-Sempro/sempro_slides.typ 01-Sempro/sempro_slides.pdf
   typst compile --root . 02-Progress/00-Template-Mingguan/template_mingguan.typ 02-Progress/00-Template-Mingguan/template_mingguan.pdf
   typst compile --root . 02-Progress/01-Minggu-01-Baseline-DEAM/progres_m01.typ 02-Progress/01-Minggu-01-Baseline-DEAM/progres_m01.pdf
   typst compile main.typ main.pdf
   ```
   *Kriteria lolos:* Kode keluar `0` (exit code 0), nol error, nol peringatan unhandled.

2. **Pengujian Skrip Watcher (Deteksi PATH & Fallback)**:
   - Menjalankan `run_watch.ps1 -Target sempro` (uji inisialisasi tanpa crash).
   - Menjalankan `run_watch.ps1 -Target 01` (uji bimbingan mingguan).
   - Memvalidasi sintaks `run_watch.sh` di bash/WSL/PowerShell.

3. **Simulasi Fresh Clone di Direktori Sementara**:
   ```powershell
   # Mensimulasikan pengguna luar yang melakukan clone
   git clone . "$env:TEMP\test_clone_itera_slides"
   cd "$env:TEMP\test_clone_itera_slides"
   typst compile --root . 01-Sempro/sempro_slides.typ
   ```
   *Kriteria lolos:* Berhasil menghasilkan PDF tanpa galat file hilang.

### Manual Verification
1. Buka file PDF luaran (`01-Sempro/sempro_slides.pdf`) dan bandingkan dengan slide master di [`Templat_Presentasi_TA_Bentuk1_Penelitian_Konvensional.pptx`](file:///dokumen-template-if/Templat_Presentasi_TA_Bentuk1_Penelitian_Konvensional.pptx):
   - Periksa kesesuaian Slide 1 s/d Slide 15.
   - Periksa logo ITERA, ornamen segitiga biru, logo Diktisaintek, teks header, dan footer.
   - Periksa palet warna `#4660a3`, `#344369`, `#1f2a4a`, `#dce5fb`, `#a3befc`.
2. Verifikasi keterbacaan instruksi di `Slides/README.md` dari sudut pandang mahasiswa/pengguna baru yang baru pertama kali menggunakan Typst.


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
