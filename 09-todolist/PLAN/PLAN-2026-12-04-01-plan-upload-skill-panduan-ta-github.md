---
title: "Rencana unggah skill `pedoman-ta-itera` ke GitHub"
type: plan
date: 2026-12-04
time_wib: "20:24"
status: planned
category: pedoman-skill
topic: "Unggah Skill pedoman-ta-itera ke GitHub"
conversation_id: c4753327-cdce-4276-9593-e6121eab438e
source_artifact: "c4753327-cdce-4276-9593-e6121eab438e/plan_upload_skill_panduan_ta_github.md"
daily_log: "[[2026-12-04]]"
prompt_history: "[[Prompt-2026-12-04]]"
related_todolist:
  - "[[09-Task-Audit-Pedoman-TA-Changelog-1-2-0]]"
related_folders:
  - "Catatan-Memori/Catatan-Memori-Logs/"
  - "Catatan-Memori/Catatan-Memori-Logs/07-panduan-ta/"
  - "administrasi-ta/"
  - "referensi/"
related_files:
  - "Catatan-Memori/Catatan-Memori-Logs/07-panduan-ta/00-index-panduan-ta.md"
tags:
  - todolist
  - plan-artifact
  - pedoman-skill
  - status/planned
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-12-04, 20:24 WIB
> - **Topik Sesi:** Unggah Skill pedoman-ta-itera ke GitHub
> - **Status:** Rencana (planned)
> - **Sumber Artefak:** `c4753327-cdce-4276-9593-e6121eab438e/plan_upload_skill_panduan_ta_github.md`
> - **Log Harian:** Daily Log: [[2026-12-04]] | Prompt History: [[Prompt-2026-12-04]]
> - **Catatan 09-todolist Terkait:** [[09-Task-Audit-Pedoman-TA-Changelog-1-2-0]]
> - **Folder Terkait:** `Catatan-Memori/Catatan-Memori-Logs/`, `Catatan-Memori/Catatan-Memori-Logs/07-panduan-ta/`, `administrasi-ta/`, `referensi/`
> - **Berkas Terkait:** `Catatan-Memori/Catatan-Memori-Logs/07-panduan-ta/00-index-panduan-ta.md`
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Rencana unggah skill `pedoman-ta-itera` ke GitHub

## Deskripsi tujuan

Kamu ingin mengunggah skill panduan Tugas Akhir (`pedoman-ta-itera`) ke GitHub agar bisa dipakai ulang atau dipasang oleh mahasiswa Teknik Informatika ITERA lainnya (misalnya lewat `npx skills add <username>/<repo>` atau salin manual ke `.agents/skills/`).

Dari hasil pengecekan di workspace saat ini, berkas yang berkaitan dengan panduan TA tersebar di beberapa lokasi dengan kondisi versi yang berbeda:

1. **Berkas skill utama terbaru (166 baris):** `.agents/skills/pedoman-ta-itera/SKILL.md`, sudah selaras dengan Changelog 1.2.0 (aturan luaran individu Subbab 5.1.3, template resmi Subbab 8.8, dan penomoran halaman Tabel 8.4).
2. **Berkas skill versi lama (143 baris):** `C:\Users\kadarisman\.agents\skills\pedoman-ta-itera\SKILL.md`, belum memuat bagian 5 (luaran individu dan ketersediaan template) serta detail Tabel 8.4.
3. **Modul referensi terstruktur (11 berkas Markdown):** `Catatan-Memori/Catatan-Memori-Logs/07-panduan-ta/` (`00-index-panduan-ta.md` sampai `09-pedoman-ta-itera-lengkap.md`). Berisi rincian lengkap Bab 1 sampai Bab 8 beserta 9 lampiran.
4. **Skill khusus bimbingan pribadi:** `.agents/skills/mekanisme-bimbingan-ta/SKILL.md`, berisi jadwal, prosedur, dan alamat email dosen pembimbing tertentu (`hafiz.budi@if.itera.ac.id`).
5. **Aturan proyek:** `AGENTS.md` dan `GEMINI.md` di root workspace.

Supaya repositori GitHub rapi, aman dari kebocoran data pribadi, dan langsung terbaca oleh standar CLI `npx skills` maupun Antigravity, repositori harus memakai struktur `skills/<nama-skill>/SKILL.md` di repo terpisah (bukan mengunggah seluruh workspace TA).

---

## Keputusan yang perlu ditinjau pengguna

> [!IMPORTANT]
> Sebelum menyiapkan folder repositori untuk diunggah, ada tiga hal yang perlu kamu putuskan.

1. **Cakupan isi skill (Minimal vs Lengkap dengan `references/`):**
   - **Opsi A (Minimal):** Hanya mengunggah `SKILL.md` (166 baris) beserta `README.md` dan `LICENSE`. Ringan, cepat dipasang, dan langsung berfungsi.
   - **Opsi B (Modular / Progressive Disclosure, direkomendasikan):** Mengunggah `SKILL.md` plus subdirektori `references/` berisi modul `01-*.md` sampai `09-pedoman-ta-itera-lengkap.md` dari folder `07-panduan-ta/`. Sesuai standar Antigravity (`agy-customizations`), agent hanya membaca `references/` saat dibutuhkan detail per bab atau lampiran tanpa membebani konteks awal.

2. **Pengecualian berkas pribadi & dosen pembimbing:**
   - `.agents/skills/mekanisme-bimbingan-ta/SKILL.md` berisi jadwal khusus dan email dosen (`hafiz.budi@if.itera.ac.id`). Untuk repositori publik `panduan-ta`, berkas ini sebaiknya **tidak diunggah** (atau hanya dijadikan contoh yang sudah disamarkan jika memang diperlukan).
   - `Catatan-Memori/Catatan-Memori-Logs/07-panduan-ta/00-index-panduan-ta.md` memuat nama mahasiswa dan tautan Obsidian internal (`[[00-Index-Todolist]]`, `[[09-Task-Audit-Pedoman-TA-Changelog-1-2-0]]`, `[[05-Phase-05-Finalisasi-Sempro-Administrasi]]`). Berkas indeks ini perlu dibersihkan atau diganti daftar tautan Markdown relatif jika Opsi B dipilih.
   - `AGENTS.md` di root workspace memuat contoh argumen khusus topik penelitian musik (`Gaur & Donnelly 2020`, `DMDD`, `1802 klip lagu`) di baris 96 sampai 102. Jika ingin disertakan sebagai contoh aturan proyek (`examples/AGENTS.md`), bagian spesifik topik tersebut harus dihapus.

3. **Sinkronisasi salinan lokal yang lebih lama:**
   - Salinan global di `C:\Users\kadarisman\.agents\skills\pedoman-ta-itera\SKILL.md` masih versi lama (143 baris). Sebaiknya jangan mengambil sumber dari folder global tersebut saat mengunggah ke GitHub.

---

## Pemilahan berkas yang diunggah dan dikecualikan

| Berkas sumber saat ini | Status unggah | Lokasi tujuan di repo GitHub | Alasan |
| :--- | :--- | :--- | :--- |
| `.agents/skills/pedoman-ta-itera/SKILL.md` | **Wajib** | `skills/pedoman-ta-itera/SKILL.md` | Sumber utama skill versi terbaru (Changelog 1.2.0) dengan frontmatter `name` dan `description`. |
| `README.md` (baru untuk repo skill) | **Wajib** | `README.md` | Menjelaskan fungsi skill dan perintah instalasi (`npx skills add` serta instalasi manual). |
| `LICENSE` (baru, misal MIT) | **Disarankan** | `LICENSE` | Kejelasan izin penggunaan ulang bagi mahasiswa lain. |
| `.gitignore` (baru yang ringkas) | **Disarankan** | `.gitignore` | Mengabaikan berkas sistem (`.DS_Store`, `Thumbs.db`, `.vscode/`). |
| `07-panduan-ta/01-*.md` sampai `09-*.md` | **Opsional (Opsi B)** | `skills/pedoman-ta-itera/references/*.md` | Rujukan detail Bab 1 sampai Bab 8 dan Lampiran dengan pola *progressive disclosure*. |
| `GEMINI.md` & `AGENTS.md` (bersih) | **Opsional** | `examples/AGENTS.md`, `examples/GEMINI.md` | Contoh guardrails proyek untuk workspace mahasiswa (baris khusus riset musik harus dibuang). |
| `.agents/skills/mekanisme-bimbingan-ta/SKILL.md` | **Jangan diunggah** | - | Spesifik satu dosen pembimbing dan memuat email pribadi/institusi. |
| `C:\Users\kadarisman\.agents\skills\pedoman-ta-itera\SKILL.md` | **Jangan dipakai** | - | Versi lama (143 baris), tertinggal dari versi workspace. |
| `07-panduan-ta/00-index-panduan-ta.md` (mentah) | **Jangan langsung diunggah** | - | Memuat nama pribadi dan *wikilinks* Obsidian vault lokal. |
| `dokumen-template-if/` & `administrasi-ta/` | **Jangan diunggah** | - | Template biner resmi Prodi lebih tepat dirujuk lewat tautan resmi, sedangkan `administrasi-ta/` berisi `metadata.tex` pribadi. |

---

## Rancangan perubahan struktur repositori

Struktur di bawah mengikuti pola standar repositori skill (`skills/<nama-skill>/SKILL.md`) yang dipakai ekosistem `skills.sh` / `npx skills add` (seperti tercatat pada `.skill-lock.json` lokal) serta panduan resmi Antigravity (`agy-customizations`).

```text
pedoman-ta-itera-skill/
├── .gitignore
├── LICENSE
├── README.md
└── skills/
    └── pedoman-ta-itera/
        ├── SKILL.md
        └── references/                  # Opsional (Opsi B)
            ├── 01-kebijakan-ai-dan-integritas.md
            ├── 02-alur-dan-syarat-sempro.md
            ├── 03-sidang-akhir-dan-revisi.md
            ├── 04-format-penulisan-unesco.md
            ├── 04b-cheatsheet-format-unesco.md
            ├── 05-luaran-individu-dan-template.md
            ├── 06-kebijakan-open-data.md
            ├── 07-format-isi-naskah-ta.md
            ├── 08-checklist-dokumen-wajib.md
            └── 09-pedoman-ta-itera-lengkap.md
```

### Rincian berkas baru dan penyesuaian

#### [NEW] `README.md`
Dokumentasi singkat berisi:
- Ringkasan cakupan pedoman (Changelog 1.2.0 Prodi Teknik Informatika ITERA).
- Cara pasang cepat melalui CLI:
  ```bash
  npx skills add <username>/<nama-repo>
  ```
- Cara pasang manual dengan menyalin folder `skills/pedoman-ta-itera/` ke `.agents/skills/pedoman-ta-itera/` di proyek atau `~/.agents/skills/pedoman-ta-itera/` secara global.
- Tautan rujukan resmi ke situs pedoman IF ITERA.

#### [MODIFY] `skills/pedoman-ta-itera/SKILL.md` (jika memilih Opsi B)
Menambahkan tabel referensi di bagian paling bawah `SKILL.md` menggunakan tautan Markdown relatif ke `references/...` agar agent tahu kapan harus membuka berkas detail (misal: buka `references/04-format-penulisan-unesco.md` saat mengatur margin/penomoran halaman LaTeX, atau `references/08-checklist-dokumen-wajib.md` saat mengecek berkas Sempro/Sidang).

#### [MODIFY] `skills/pedoman-ta-itera/references/*.md` (jika memilih Opsi B)
- Menghapus properti frontmatter khusus Obsidian yang tidak diperlukan (`aliases`, atau menjaga agar tetap bersih).
- Memastikan tidak ada `[[wikilink]]` Obsidian mati dan tidak ada nama atau NIM mahasiswa di dalam berkas referensi.

---

## Rencana verifikasi

Setelah struktur folder repositori disiapkan (sebelum atau sesudah `git push`), verifikasi dilakukan melalui langkah berikut:

### Pemeriksaan otomatis
1. Validasi frontmatter YAML `SKILL.md` memiliki kunci wajib `name: pedoman-ta-itera` dan `description`.
2. Pemindaian teks di seluruh folder repositori target untuk memastikan tidak ada data pribadi (`Andryano`, `123140205`, `hafiz.budi`, atau `[[` sisa Obsidian wikilink):
   ```powershell
   Select-String -Path ".\skills\**\*.md",".\README.md" -Pattern "Andryano|123140205|hafiz\.budi|\[\["
   ```
3. Pengujian integritas tautan relatif dari `SKILL.md` ke seluruh berkas di `references/` (jika Opsi B dipilih).

### Verifikasi manual
1. Uji pemasangan dari lokal atau GitHub memakai `npx skills add <path-atau-repo>` atau salin folder ke proyek uji untuk memastikan agent mendeteksi skill `pedoman-ta-itera`.
2. Cek tampilan `README.md` dan `SKILL.md` di halaman repositori GitHub setelah unggah.

---

## Pertanyaan terbuka sebelum eksekusi

1. Apakah kamu ingin memakai **Opsi A (hanya `SKILL.md` utama)** atau **Opsi B (disertai folder `references/` dari modul `07-panduan-ta`)**?
2. Apakah kamu ingin menyiapkan folder repositori baru di luar folder proyek TA ini (misalnya folder terpisah untuk `git init` dan push ke GitHub baru), dan apa nama repositori GitHub yang kamu rencanakan?
3. Apakah salinan global `C:\Users\kadarisman\.agents\skills\pedoman-ta-itera\SKILL.md` perlu ikut diperbarui agar sama dengan versi workspace (166 baris)?


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
