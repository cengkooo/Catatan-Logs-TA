---
title: "Rencana Implementasi: Instalasi & Konfigurasi Typst + Touying untuk Slide Sempro"
type: plan
date: 2026-11-18
time_wib: "17:36"
status: implemented
category: slides
topic: "Setup Slide Typst & Touying"
conversation_id: f235c038-a0ad-4dee-a3d2-2bc78a3bd513
source_artifact: "f235c038-a0ad-4dee-a3d2-2bc78a3bd513/plan_install_typst_touying.md"
daily_log: "[[2026-11-18]]"
prompt_history: "[[Prompt-2026-11-18]]"
paired_artifacts:
  - "[[BRIEF-2026-11-18-02-verifikasi-typst-dan-touying]]"
  - "[[BRIEF-2026-11-18-03-evaluasi-claude-skill-typst]]"
related_todolist:
  - "[[07-Task-Setup-Slide-Typst-Touying]]"
related_folders:
  - "Catatan-Memori/Catatan-Memori-Logs/"
  - "Catatan-Memori/Catatan-Memori-Logs/09-todolist/"
related_files:
  - "Catatan-Memori/Catatan-Memori-Logs/09-todolist/00-Index-Todolist.md"
  - "Catatan-Memori/Catatan-Memori-Logs/09-todolist/Typst-Touying-Installation-and-Slide-Setup.md"
tags:
  - todolist
  - plan-artifact
  - slides
  - status/implemented
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-11-18, 17:36 WIB
> - **Topik Sesi:** Setup Slide Typst & Touying
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `f235c038-a0ad-4dee-a3d2-2bc78a3bd513/plan_install_typst_touying.md`
> - **Log Harian:** Daily Log: [[2026-11-18]] | Prompt History: [[Prompt-2026-11-18]]
> - **Pasangan Brief-Log:** [[BRIEF-2026-11-18-02-verifikasi-typst-dan-touying]], [[BRIEF-2026-11-18-03-evaluasi-claude-skill-typst]]
> - **Catatan 09-todolist Terkait:** [[07-Task-Setup-Slide-Typst-Touying]]
> - **Folder Terkait:** `Catatan-Memori/Catatan-Memori-Logs/`, `Catatan-Memori/Catatan-Memori-Logs/09-todolist/`
> - **Berkas Terkait:** `Catatan-Memori/Catatan-Memori-Logs/09-todolist/00-Index-Todolist.md`, `Catatan-Memori/Catatan-Memori-Logs/09-todolist/Typst-Touying-Installation-and-Slide-Setup.md`
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Rencana Implementasi: Instalasi & Konfigurasi Typst + Touying untuk Slide Sempro

Dokumen rencana implementasi ini merinci strategi penginstalan **Typst CLI**, pemanfaatan paket presentasi **Touying**, integrasi ekstensi/skill editor (**VS Code Tinymist**, **Obsidian Typst Renderer/Shell Commands**, serta **Antigravity Skill**), dan pembuatan berkas panduan todolist di Obsidian (`Catatan-Memori`).

---

## 🎯 Deskripsi Sasaran (*Goal Description*)

Menyiapkan lingkungan *toolchain* modern berbasis **Typst** dan framework presentasi **Touying** pada sistem Windows untuk mengotomasi pembuatan slide presentasi Seminar Proposal (Sempro IF ITERA 10 menit, 14 slide). 

Sasaran teknis:
1. Menentukan dan memvalidasi metode instalasi Typst CLI (via Chocolatey `choco` atau direct binary).
2. Memahami mekanisme paket Touying (diunduh otomatis on-demand via `@preview/touying`).
3. Memetakan ekosistem skill/plugin pendukung untuk efisiensi penulisan (Tinymist LSP di VS Code, integrasi Obsidian, dan CLI tools).
4. Menulis berkas panduan & todolist interaktif di dalam *vault* Obsidian di:
   `Catatan-Memori/Catatan-Memori-Logs/09-todolist/Typst-Touying-Installation-and-Slide-Setup.md`
   serta memperbarui `00-Index-Todolist.md`.

---

## 🔍 User Review Required

> [!IMPORTANT]
> **Metode Instalasi Typst yang Dipilih:**
> Di Windows, metode tercepat dan terbersih adalah:
> - **Opsi 1 (Rekomendasi CLI Otomatis):** `choco install typst` melalui terminal PowerShell Administrator, ATAU
> - **Opsi 2 (Tanpa Admin / Portable):** Unduh rilis binary `.zip` langsung dari [GitHub Typst Releases](https://github.com/typst/typst/releases), ekstrak `typst.exe`, dan letakkan ke folder PATH pengguna.
> - **Opsi 3 (VS Code Tinymist Extension):** Jika menggunakan VS Code, ekstensi *Tinymist Typst* sudah menyertakan compiler Typst terintegrasi di dalamnya sehingga bisa compile dan live preview tanpa install CLI global.

---

## 🛠️ Proposed Changes

### Komponen 1: Berkas Todolist Obsidian
#### [NEW] `Catatan-Memori/Catatan-Memori-Logs/09-todolist/Typst-Touying-Installation-and-Slide-Setup.md`
Membuat panduan komprehensif berisi:
- Penjelasan fungsi & arsitektur Typst vs LaTeX Beamer.
- Penjelasan fungsi framework Touying (slide animations, themes: Metropolis/Dewdrop/University, two-column layout).
- Daftar skill, plugin, dan ekstensi yang dapat diinstal (VS Code Tinymist, Typst Preview, Obsidian Typst Renderer, Obsidian Shell Commands, Typstyle).
- Checklist instalasi step-by-step.
- Template starter `slides.typ` 14 slide yang disesuaikan dengan topik Sempro (DEAM, 2D Russell, Trajectory Alignment, KNN baseline).

#### [MODIFY] `Catatan-Memori/Catatan-Memori-Logs/09-todolist/00-Index-Todolist.md`
Menambahkan link ke berkas todolist baru dalam tabel deliverable.

---

## 🧪 Verification Plan

### Automated Tests
1. Verifikasi ketersediaan perintah Typst:
   ```powershell
   typst --version
   ```
2. Verifikasi kompilasi template minimal Touying:
   ```powershell
   typst compile test_slide.typ test_slide.pdf
   ```

### Manual Verification
1. Buka berkas todolist di Obsidian dan pastikan checkbox, mermaid diagram, dan formatting terbaca sempurna.
2. Buka `test_slide.pdf` di PDF viewer untuk memastikan tata letak 16:9 dan tipografi render dengan tajam.


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
