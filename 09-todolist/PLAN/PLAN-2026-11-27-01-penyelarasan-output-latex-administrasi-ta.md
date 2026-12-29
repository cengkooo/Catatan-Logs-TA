---
title: "Rencana Penyelarasan Output LaTeX (`administrasi-ta/out` vs `forms`)"
type: plan
date: 2026-11-27
time_wib: "08:55"
status: implemented
category: administrasi
topic: "Penyelarasan Output LaTeX administrasi-ta/out"
conversation_id: 7281eede-2e2b-487c-a3b6-8235c7cd9a33
source_artifact: "7281eede-2e2b-487c-a3b6-8235c7cd9a33/implementation_plan.md"
paired_artifacts:
  - "[[BRIEF-2026-11-27-01-penyelarasan-output-latex-administrasi-ta]]"
related_todolist:
  - "[[15-Task-Struktur-LaTeX-Dokumen-Administrasi]]"
related_folders:
  - "administrasi-ta/"
  - "administrasi-ta/.vscode/"
  - "administrasi-ta/README.md/"
  - "administrasi-ta/build.ps1/"
  - "administrasi-ta/forms/"
  - "administrasi-ta/out/"
  - "proposal-penelitian-andryano-123140205/"
related_files:
  - "administrasi-ta/.vscode/settings.json"
  - "administrasi-ta/README.md"
  - "administrasi-ta/build.ps1"
  - "administrasi-ta/forms/02-sidang-akhir/.latexmkrc"
  - "administrasi-ta/forms/02-sidang-akhir/surat_cek_turnitin"
  - "administrasi-ta/forms/02-sidang-akhir/surat_cek_turnitin.tex"
  - "administrasi-ta/out"
  - "administrasi-ta/out/surat_cek_turnitin.pdf"
tags:
  - todolist
  - plan-artifact
  - administrasi
  - status/implemented
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-11-27, 08:55 WIB
> - **Topik Sesi:** Penyelarasan Output LaTeX administrasi-ta/out
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `7281eede-2e2b-487c-a3b6-8235c7cd9a33/implementation_plan.md`
> - **Pasangan Brief-Log:** [[BRIEF-2026-11-27-01-penyelarasan-output-latex-administrasi-ta]]
> - **Catatan 09-todolist Terkait:** [[15-Task-Struktur-LaTeX-Dokumen-Administrasi]]
> - **Folder Terkait:** `administrasi-ta/`, `administrasi-ta/.vscode/`, `administrasi-ta/README.md/`, `administrasi-ta/build.ps1/`, `administrasi-ta/forms/`, `administrasi-ta/out/`, `proposal-penelitian-andryano-123140205/`
> - **Berkas Terkait:** `administrasi-ta/.vscode/settings.json`, `administrasi-ta/README.md`, `administrasi-ta/build.ps1`, `administrasi-ta/forms/02-sidang-akhir/.latexmkrc`, `administrasi-ta/forms/02-sidang-akhir/surat_cek_turnitin`, `administrasi-ta/forms/02-sidang-akhir/surat_cek_turnitin.tex`, `administrasi-ta/out`, `administrasi-ta/out/surat_cek_turnitin.pdf`
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Rencana Penyelarasan Output LaTeX (`administrasi-ta/out` vs `forms`)

## Goal Description
Menjawab pertanyaan mengenai fungsi folder `administrasi-ta/out/` serta merencanakan perbaikan konfigurasi agar hasil PDF dan file sementara tidak lagi mengotori `administrasi-ta/forms/`.

### Apa Guna `administrasi-ta/out/`?
Berdasarkan [README.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/administrasi-ta/README.md), [build.ps1](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/administrasi-ta/build.ps1), dan [.latexmkrc](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/administrasi-ta/forms/02-sidang-akhir/.latexmkrc):
1. **Folder terpusat PDF siap cetak:** Seluruh formulir dari `01-sempro/` dan `02-sidang-akhir/` dikumpulkan di satu tempat (`administrasi-ta/out/`), sehingga Anda tidak perlu mencari PDF ke dalam masing-masing subfolder.
2. **Menjaga `forms/` tetap bersih:** `forms/` dirancang hanya berisi kode sumber `.tex` dan `.latexmkrc`, tanpa duplikasi `.pdf` maupun file sementara (`.aux`, `.log`, `.fls`, `.fdb_latexmk`, `.synctex.gz`, `.xdv`).

### Mengapa PDF & File Residu Muncul di `forms/02-sidang-akhir/`?
Pada perbaikan sebelumnya, `"latex-workshop.latex.outDir"` disetel ke `"%DIR%"` di `.vscode/settings.json`. Nilai `"%DIR%"` membuat LaTeX Workshop mengirim argumen `-output-directory` ke direktori tempat file `.tex` berada (`forms/02-sidang-akhir/`), yang **menimpa** aturan `$out_dir = '../../out'` di `.latexmkrc`.

---

## User Review Required
> [!IMPORTANT]
> **Pengaturan Global VS Code (User Settings):**
> Sebelumnya error `$workspaceFolder/out` muncul karena *User Settings* global VS Code Anda memiliki `"latex-workshop.latex.outDir": "$workspaceFolder/out"`.
> - Jika Anda membuka **root workspace** (`Proposal Tugas Akhir/`), satu nilai `latex-workshop.latex.outDir` berlaku untuk seluruh folder (baik `proposal-penelitian-andryano-123140205/` maupun `administrasi-ta/forms/*/`).
> - Jika Anda membuka folder **`administrasi-ta/`** secara langsung di VS Code, pengaturan `%DIR%/../../out` di `administrasi-ta/.vscode/settings.json` akan mengarahkan semua hasil build langsung ke `administrasi-ta/out/`.

---

## Proposed Changes

### Konfigurasi LaTeX Workshop (`administrasi-ta`)
#### [MODIFY] [settings.json](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/administrasi-ta/.vscode/settings.json)
Mengubah `latex-workshop.latex.outDir` dari `"%DIR%"` menjadi `"%DIR%/../../out"` (placeholder `%DIR%` valid di LaTeX Workshop, dan seluruh file `.tex` berada 2 level di bawah `administrasi-ta/`, sehingga selalu mengarah ke `administrasi-ta/out/`).
```json
"latex-workshop.latex.outDir": "%DIR%/../../out",
```

---

### Pembersihan Berkas Duplikat & Residu di `forms/`
#### [DELETE] `administrasi-ta/forms/02-sidang-akhir/surat_cek_turnitin.{aux,fdb_latexmk,fls,log,pdf,synctex.gz,xdv}`
Menghapus PDF duplikat dan seluruh file residu di `administrasi-ta/forms/02-sidang-akhir/` agar folder `forms/` kembali bersih hanya berisi `.tex` dan `.latexmkrc`.

---

## Verification Plan

### Automated Tests
1. Hapus berkas residu & PDF di `administrasi-ta/forms/02-sidang-akhir/`.
2. Jalankan `latexmk` pada `administrasi-ta/forms/02-sidang-akhir/surat_cek_turnitin.tex` untuk memastikan `.latexmkrc` mengarahkan PDF ke `administrasi-ta/out/surat_cek_turnitin.pdf` dan tidak ada file residu/PDF di `forms/`.
3. Periksa isi `administrasi-ta/forms/` menggunakan `Get-ChildItem -Recurse -Exclude *.tex,.latexmkrc` untuk memastikan hanya direktori `01-sempro` dan `02-sidang-akhir` yang ada.

### Manual Verification
1. Buka folder `administrasi-ta/` di VS Code, buka `forms/02-sidang-akhir/surat_cek_turnitin.tex`, lalu tekan `Ctrl + S`.
2. Pastikan PDF ter-update di `administrasi-ta/out/surat_cek_turnitin.pdf` dan tidak muncul file baru di `forms/02-sidang-akhir/`.


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
