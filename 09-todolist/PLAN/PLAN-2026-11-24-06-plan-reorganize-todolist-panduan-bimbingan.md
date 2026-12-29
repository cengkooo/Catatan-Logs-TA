---
title: "Rencana Aksi: Penataan & Standarisasi Penamaan Berkas `09-todolist`, `07-panduan-ta`, dan `03-Bimbingan`"
type: plan
date: 2026-11-24
time_wib: "15:37"
status: implemented
category: manajemen-riset
topic: "Operasional Harian, User Study, Reorganisasi & Sitasi Russell"
conversation_id: c3f294d5-8a8d-4934-9438-5aa23e792970
source_artifact: "c3f294d5-8a8d-4934-9438-5aa23e792970/plan_reorganize_todolist_panduan_bimbingan.md"
daily_log: "[[2026-11-24]]"
prompt_history: "[[Prompt-2026-11-24]]"
paired_artifacts:
  - "[[BRIEF-2026-11-24-01-plan-penjelasan-git-status-clean]]"
  - "[[BRIEF-2026-11-24-02-plan-penjelasan-mekanisme-auto-backup]]"
  - "[[BRIEF-2026-11-24-03-reorganisasi-eksperimen-todolist-panduan-bimbingan]]"
  - "[[BRIEF-2026-11-24-04-plan-evaluasi-kebutuhan-skill-dan-memori]]"
related_todolist:
  - "[[11-Task-Bedah-Paper-Referensi-Riset]]"
  - "[[13-Task-Rencana-Penguatan-Fundamental-Draft-Kedua-Skenario]]"
related_folders:
  - "Eksperimen/"
  - "referensi/"
tags:
  - todolist
  - plan-artifact
  - manajemen-riset
  - status/implemented
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-11-24, 15:37 WIB
> - **Topik Sesi:** Operasional Harian, User Study, Reorganisasi & Sitasi Russell
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `c3f294d5-8a8d-4934-9438-5aa23e792970/plan_reorganize_todolist_panduan_bimbingan.md`
> - **Log Harian:** Daily Log: [[2026-11-24]] | Prompt History: [[Prompt-2026-11-24]]
> - **Pasangan Brief-Log:** [[BRIEF-2026-11-24-01-plan-penjelasan-git-status-clean]], [[BRIEF-2026-11-24-02-plan-penjelasan-mekanisme-auto-backup]], [[BRIEF-2026-11-24-03-reorganisasi-eksperimen-todolist-panduan-bimbingan]], [[BRIEF-2026-11-24-04-plan-evaluasi-kebutuhan-skill-dan-memori]]
> - **Catatan 09-todolist Terkait:** [[11-Task-Bedah-Paper-Referensi-Riset]], [[13-Task-Rencana-Penguatan-Fundamental-Draft-Kedua-Skenario]]
> - **Folder Terkait:** `Eksperimen/`, `referensi/`
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# 📋 Rencana Aksi: Penataan & Standarisasi Penamaan Berkas `09-todolist`, `07-panduan-ta`, dan `03-Bimbingan`

> [!IMPORTANT]
> **Tujuan Rencana:** Menstandarisasi penamaan berkas pada tiga folder utama vault Obsidian agar memiliki format baku (*uniform naming convention*), rapi, terurut secara kronologis/logis, dan menghilangkan inkonsistensi (seperti format *snake_case* `fix_gdrive.md`, berkas tanpa nomor urut di `03-Bimbingan`, serta berkas duplikat/tanpa awalan di `07-panduan-ta`), sekaligus menjamin tidak ada tautan internal (*wikilinks*) yang terputus di seluruh vault.

---

## 🔍 1. Audit Masalah Penamaan Saat Ini

Berdasarkan audit metadata berkas di ketiga folder:

1. **Folder `09-todolist`:**
   * Terdapat 5 berkas fase master (`Phase-01` s/d `Phase-05`), tetapi di sela-selanya terdapat berkas *sprint* teknis dengan penamaan tidak konsisten, seperti:
     - `fix_gdrive.md` (format *snake_case* huruf kecil, sangat tidak seragam).
     - `Typst-Touying-Installation-and-Slide-Setup.md` dan `Migrasi-dan-Refaktor-Template-TA-Bentuk1-UNESCO.md` (panjang tanpa nomor urut).
     - `Experiment-Baseline-KNN-Gaur-Todolist.md`.

2. **Folder `07-panduan-ta`:**
   * Sebagian berkas sudah memakai pola modular `00-index` s/d `06-kebijakan-open-data` (huruf kecil *kebab-case*).
   * Namun, terdapat 4 berkas warisan (*legacy*) tanpa nomor awalan yang tercecer: `dokumen-wajib.md`, `format-isi-ta.md`, `pedoman-ta-itera-lengkap.md`, dan `format-penulisan-unesco.md` (yang berpotensi tumpang tindih dengan `04-format-penulisan-unesco.md`).

3. **Folder `03-Bimbingan`:**
   * Keempat berkas bimbingan (`Bank-Pertanyaan-Dosen.md`, `Notulensi-Bimbingan.md`, `Tracker-Prasyarat-Sempro.md`, `Lembar-Diskusi-Skenario-User-Study.md`) sama sekali tidak memiliki nomor urut, sehingga urutan tampilan di file explorer Obsidian tersortir abjad acak dan belum memiliki `README.md` pengantar.

---

## 📐 2. Rancangan Pemetaan Nama Baru

```mermaid
flowchart TD
    subgraph S1["09-todolist (Master Phases 01-05 & Task Sprints 06-10)"]
        T0["00-Index-Todolist.md"]
        T1["01-Phase-01-Bab-1-Pendahuluan.md"]
        T2["02-Phase-02-Bab-2-Tinjauan-Pustaka.md"]
        T3["03-Phase-03-Bab-3-Metodologi-Desain.md"]
        T4["04-Phase-04-Coding-Eksperimen-DEAM.md"]
        T5["05-Phase-05-Finalisasi-Sempro-Administrasi.md"]
        T6["06-Task-Baseline-KNN-Gaur.md"]
        T7["07-Task-Setup-Slide-Typst-Touying.md"]
        T8["08-Task-Setup-GDrive-dan-Backup.md"]
        T9["09-Task-Audit-Pedoman-TA-Changelog-1-2-0.md"]
        T10["10-Task-Migrasi-Template-UNESCO-Bentuk1.md"]
    end

    subgraph S2["07-panduan-ta (Seragam Kebab-Case 00 s/d 09)"]
        P0["00-index-panduan-ta.md"]
        P1["01-kebijakan-ai-dan-integritas.md"]
        P2["02-alur-dan-syarat-sempro.md"]
        P3["03-sidang-akhir-dan-revisi.md"]
        P4["04-format-penulisan-unesco.md"]
        P4b["04b-cheatsheet-format-unesco.md"]
        P5["05-luaran-individu-dan-template.md"]
        P6["06-kebijakan-open-data.md"]
        P7["07-format-isi-naskah-ta.md"]
        P8["08-checklist-dokumen-wajib.md"]
        P9["09-pedoman-ta-itera-lengkap.md"]
    end

    subgraph S3["03-Bimbingan (Alur Logis & Kronologis 01 s/d 04)"]
        B0["README.md (Indeks Navigasi Bimbingan)"]
        B1["01-Notulensi-Bimbingan.md (16 Nov)"]
        B2["02-Bank-Pertanyaan-Dosen.md (16 Nov)"]
        B3["03-Tracker-Prasyarat-Sempro.md (23 Nov)"]
        B4["04-Lembar-Diskusi-Skenario-User-Study.md (24 Nov)"]
    end
```

---

## 📑 3. Tabel Detail Pemetaan Berkas

### A. Folder `09-todolist`
| No Urut | Berkas Saat Ini | Berkas Baru yang Diusulkan | Waktu Riil | Keterangan & Alasan |
| :---: | :--- | :--- | :---: | :--- |
| **00** | `00-Index-Todolist.md` | `00-Index-Todolist.md` | 17 Nov | Indeks utama Mission Engine. |
| **01** | `Phase-01-Bab-1-Pendahuluan.md` | `01-Phase-01-Bab-1-Pendahuluan.md` | 17 Nov | Fase 1: Latar belakang & perumusan masalah. |
| **02** | `Phase-02-Bab-2-Tinjauan-Pustaka.md` | `02-Phase-02-Bab-2-Tinjauan-Pustaka.md` | 17 Nov | Fase 2: Tinjauan pustaka & komparasi riset. |
| **03** | `Phase-03-Bab-3-Metodologi-Desain.md` | `03-Phase-03-Bab-3-Metodologi-Desain.md` | 17 Nov | Fase 3: Metodologi & formulasi trajektori. |
| **04** | `Phase-04-Coding-Eksperimen-DEAM.md` | `04-Phase-04-Coding-Eksperimen-DEAM.md` | 17 Nov | Fase 4: Ekstraksi fitur audio & evaluasi metrik. |
| **05** | `Phase-05-Finalisasi-Sempro-Administrasi.md` | `05-Phase-05-Finalisasi-Sempro-Administrasi.md` | 17 Nov | Fase 5: Kelengkapan naskah & berkas Sempro. |
| **06** | `Experiment-Baseline-KNN-Gaur-Todolist.md` | `06-Task-Baseline-KNN-Gaur.md` | 17 Nov | Task sprint replikasi baseline KNN Gaur. |
| **07** | `Typst-Touying-Installation-and-Slide-Setup.md` | `07-Task-Setup-Slide-Typst-Touying.md` | 18 Nov | Task sprint setup toolchain slide Touying. |
| **08** | `fix_gdrive.md` | `08-Task-Setup-GDrive-dan-Backup.md` | 20 Nov | Merapikan format *snake_case* non-standar. |
| **09** | `Update-Skills-dan-Translasi-Pedoman-TA-Changelog-1-2-0.md` | `09-Task-Audit-Pedoman-TA-Changelog-1-2-0.md` | 21 Nov | Task sprint audit regulasi Changelog 1.2.0. |
| **10** | `Migrasi-dan-Refaktor-Template-TA-Bentuk1-UNESCO.md` | `10-Task-Migrasi-Template-UNESCO-Bentuk1.md` | 22 Nov | Task sprint refaktor template LaTeX UNESCO. |

---

### B. Folder `07-panduan-ta`
| No Urut | Berkas Saat Ini | Berkas Baru yang Diusulkan | Keterangan & Alasan |
| :---: | :--- | :--- | :--- |
| **00** | `00-index-panduan-ta.md` | `00-index-panduan-ta.md` | Tetap (Indeks master modul panduan). |
| **01** | `01-kebijakan-ai-dan-integritas.md` | `01-kebijakan-ai-dan-integritas.md` | Tetap (Etika AI & batas Turnitin $\le 25\%$). |
| **02** | `02-alur-dan-syarat-sempro.md` | `02-alur-dan-syarat-sempro.md` | Tetap (Syarat 100 SKS, hadir 2 sempro, 4 TASYS). |
| **03** | `03-sidang-akhir-dan-revisi.md` | `03-sidang-akhir-dan-revisi.md` | Tetap (Sidang akhir & batas revisi). |
| **04** | `04-format-penulisan-unesco.md` | `04-format-penulisan-unesco.md` | Tetap (Regulasi lengkap format UNESCO Bab 8). |
| **04b**| `format-penulisan-unesco.md` | `04b-cheatsheet-format-unesco.md` | Merapikan nama agar tidak tabrakan & memperjelas peran sebagai *cheat sheet* visual. |
| **05** | `05-luaran-individu-dan-template.md` | `05-luaran-individu-dan-template.md` | Tetap (Subbab 5.1.3 Laporan Individu). |
| **06** | `06-kebijakan-open-data.md` | `06-kebijakan-open-data.md` | Tetap (Subbab 5.9 Open Data 30 hari). |
| **07** | `format-isi-ta.md` | `07-format-isi-naskah-ta.md` | Diberi nomor urut 07 sesuai urutan bab pedoman (Bab 7). |
| **08** | `dokumen-wajib.md` | `08-checklist-dokumen-wajib.md` | Diberi nomor urut 08 dan label *checklist*. |
| **09** | `pedoman-ta-itera-lengkap.md` | `09-pedoman-ta-itera-lengkap.md` | Diberi nomor urut 09 (naskah mentah utuh 155 KB). |

---

### C. Folder `03-Bimbingan`
| No Urut | Berkas Saat Ini | Berkas Baru yang Diusulkan | Waktu Riil | Keterangan & Alasan |
| :---: | :--- | :--- | :---: | :--- |
| **—** | *(Baru)* | `README.md` | 24 Nov | Indeks navigasi modul bimbingan & SOP konsultasi. |
| **01** | `Notulensi-Bimbingan.md` | `01-Notulensi-Bimbingan.md` | 16 Nov | Log utama catatan konsultasi dosen pembimbing. |
| **02** | `Bank-Pertanyaan-Dosen.md` | `02-Bank-Pertanyaan-Dosen.md` | 16 Nov | Bank soal sanggahan & amunisi argumen sidang. |
| **03** | `Tracker-Prasyarat-Sempro.md` | `03-Tracker-Prasyarat-Sempro.md` | 23 Nov | Pelacakan prasyarat 4 TASYS & 2 kehadiran Sempro. |
| **04** | `Lembar-Diskusi-Skenario-User-Study.md` | `04-Lembar-Diskusi-Skenario-User-Study.md` | 24 Nov | Instrumen 1 halaman diskusi skenario dengan dosen. |

---

## 🔗 4. Strategi Pengamanan Tautan & Frontmatter

1. **Frontmatter `aliases`:** Seluruh berkas yang diubah namanya akan disematkan `aliases:` nama lama di YAML frontmatter, menjamin pencarian cepat (`Ctrl + O`) dan Dataview query tetap berjalan normal.
2. **Refactoring Wikilinks Otomatis:** Memindai seluruh berkas `.md` di dalam vault untuk mengganti semua referensi tautan usang ke nama baru dengan *display alias* yang rapi.
3. **Pembaruan Indeks Master:** Memperbarui bagan di `00-Index-Todolist.md`, `00-index-panduan-ta.md`, `Master-Dashboard.md`, dan `Catatan-Memori-Logs/README.md`.
4. **Git Tracking & Push:** Menjalankan pemindahan dengan `git mv` dan melakukan auto-sync ke GitHub.

---

## 🚀 5. Rencana Pengujian & Verifikasi

1. **Verifikasi Integritas Tautan:** Memastikan tidak ada *dangling links* di Dataview atau Graph View Obsidian.
2. **Verifikasi Git Status:** Memastikan status *clean* di branch `main`.
3. **Verifikasi GitHub Remote:** Memastikan commit otomatis tersinkronisasi sempurna ke `https://github.com/cengkooo/Catatan-Logs-TA`.

---

## 💬 Pertanyaan untuk Anda:
Apakah susunan penamaan baru untuk **`09-todolist`**, **`07-panduan-ta`**, dan **`03-Bimbingan`** di atas sudah sesuai dengan yang Anda inginkan? Silakan klik tombol **Proceed** atau beri tahu jika ada penyesuaian khusus.


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
