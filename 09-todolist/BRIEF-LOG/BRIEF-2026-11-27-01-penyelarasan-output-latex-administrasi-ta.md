---
title: "Walkthrough — Penyelarasan Output LaTeX ke `administrasi-ta/out/`"
type: brief-log
date: 2026-11-27
time_wib: "15:29"
status: implemented
category: administrasi
topic: "Penyelarasan Output LaTeX administrasi-ta/out"
conversation_id: 7281eede-2e2b-487c-a3b6-8235c7cd9a33
source_artifact: "7281eede-2e2b-487c-a3b6-8235c7cd9a33/walkthrough.md"
paired_artifacts:
  - "[[PLAN-2026-11-27-01-penyelarasan-output-latex-administrasi-ta]]"
related_todolist:
  - "[[15-Task-Struktur-LaTeX-Dokumen-Administrasi]]"
related_folders:
  - "administrasi-ta/"
  - "administrasi-ta/.vscode/"
  - "administrasi-ta/out/"
related_files:
  - "administrasi-ta/.vscode/settings.json"
  - "administrasi-ta/out/surat_cek_turnitin.pdf"
tags:
  - todolist
  - brief-log
  - administrasi
  - status/implemented
---

> [!success] Metadata Brief / Walkthrough & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-11-27, 15:29 WIB
> - **Topik Sesi:** Penyelarasan Output LaTeX administrasi-ta/out
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `7281eede-2e2b-487c-a3b6-8235c7cd9a33/walkthrough.md`
> - **Pasangan Plan:** [[PLAN-2026-11-27-01-penyelarasan-output-latex-administrasi-ta]]
> - **Catatan 09-todolist Terkait:** [[15-Task-Struktur-LaTeX-Dokumen-Administrasi]]
> - **Folder Terkait:** `administrasi-ta/`, `administrasi-ta/.vscode/`, `administrasi-ta/out/`
> - **Berkas Terkait:** `administrasi-ta/.vscode/settings.json`, `administrasi-ta/out/surat_cek_turnitin.pdf`
> - **Navigasi:** [[00-Index-BRIEF-LOG]] | [[00-Index-PLAN]] | [[00-Index-Todolist]]

---

# Walkthrough — Penyelarasan Output LaTeX ke `administrasi-ta/out/`

## Perubahan yang Dilakukan
1. **[administrasi-ta/.vscode/settings.json](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/administrasi-ta/.vscode/settings.json#L26)**  
   Mengubah `"latex-workshop.latex.outDir"` dari `"%DIR%"` menjadi `"%DIR%/../../out"` sehingga seluruh hasil kompilasi dari `forms/01-sempro/` maupun `forms/02-sidang-akhir/` diarahkan ke `administrasi-ta/out/`.
2. **Pembersihan `administrasi-ta/forms/02-sidang-akhir/`**  
   Menghapus berkas duplikat `surat_cek_turnitin.pdf` dan seluruh file residu (`*.aux`, `*.fdb_latexmk`, `*.fls`, `*.log`, `*.synctex.gz`, `*.xdv`).

## Verifikasi & Hasil
- **Kompilasi:** `latexmk.exe -synctex=1 -interaction=nonstopmode -file-line-error -xelatex surat_cek_turnitin.tex` selesai dengan exit code `0`, menghasilkan `administrasi-ta/out/surat_cek_turnitin.pdf` (622929 bytes).
- **Kebersihan `forms/`:** Pemeriksaan `Get-ChildItem -Recurse -Exclude *.tex,.latexmkrc` pada `administrasi-ta/forms/` hanya menampilkan direktori `01-sempro` dan `02-sidang-akhir` (tidak ada PDF maupun file residu).
- **Kebersihan `out/`:** File residu sementara pasca-kompilasi di `administrasi-ta/out/` juga telah dibersihkan.


---

Navigasi: [[00-Index-BRIEF-LOG]] | [[00-Index-PLAN]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
