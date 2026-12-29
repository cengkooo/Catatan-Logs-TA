---
title: "Walkthrough: Penguatan Sistem & Pelengkapan Celah Obsidian Vault Tugas Akhir"
type: brief-log
date: 2026-11-23
time_wib: "14:19"
status: implemented
category: obsidian
topic: "Arsitektur 11-Catatan-Belajar & Audit Celah Vault"
conversation_id: fd0d3198-3357-42fe-86ff-13188d5b68de
source_artifact: "fd0d3198-3357-42fe-86ff-13188d5b68de/walkthrough.md"
daily_log: "[[2026-11-23]]"
prompt_history: "[[Prompt-2026-11-23]]"
paired_artifacts:
  - "[[PLAN-2026-11-23-02-plan-notes-architecture]]"
  - "[[PLAN-2026-11-23-03-plan-obsidian-gap-audit]]"
related_folders:
  - "Catatan-Memori/Catatan-Memori-Logs/"
  - "Catatan-Memori/Catatan-Memori-Logs/00-Dashboard/"
  - "Catatan-Memori/Catatan-Memori-Logs/03-Bimbingan/"
  - "Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/"
  - "Catatan-Memori/Catatan-Memori-Logs/06-Naskah-Draft/"
  - "EXPERIMENT/"
  - "Eksperimen/"
related_files:
  - "Catatan-Memori/Catatan-Memori-Logs"
  - "Catatan-Memori/Catatan-Memori-Logs/00-Dashboard/Master-Dashboard.md"
  - "Catatan-Memori/Catatan-Memori-Logs/03-Bimbingan/Tracker-Prasyarat-Sempro.md"
  - "Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/Peta-Kode-Code-Walkthrough.md"
  - "Catatan-Memori/Catatan-Memori-Logs/06-Naskah-Draft/Bab-1-Pendahuluan.md"
  - "Catatan-Memori/Catatan-Memori-Logs/06-Naskah-Draft/Bab-2-Tinjauan-Pustaka.md"
  - "Catatan-Memori/Catatan-Memori-Logs/06-Naskah-Draft/Bab-3-Metodologi.md"
  - "Catatan-Memori/Catatan-Memori-Logs/06-Naskah-Draft/Turnitin-Similarity-Ledger.md"
tags:
  - todolist
  - brief-log
  - obsidian
  - status/implemented
---

> [!success] Metadata Brief / Walkthrough & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-11-23, 14:19 WIB
> - **Topik Sesi:** Arsitektur 11-Catatan-Belajar & Audit Celah Vault
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `fd0d3198-3357-42fe-86ff-13188d5b68de/walkthrough.md`
> - **Log Harian:** Daily Log: [[2026-11-23]] | Prompt History: [[Prompt-2026-11-23]]
> - **Pasangan Plan:** [[PLAN-2026-11-23-02-plan-notes-architecture]], [[PLAN-2026-11-23-03-plan-obsidian-gap-audit]]
> - **Folder Terkait:** `Catatan-Memori/Catatan-Memori-Logs/`, `Catatan-Memori/Catatan-Memori-Logs/00-Dashboard/`, `Catatan-Memori/Catatan-Memori-Logs/03-Bimbingan/`, `Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/`, `Catatan-Memori/Catatan-Memori-Logs/06-Naskah-Draft/`, `EXPERIMENT/`, `Eksperimen/`
> - **Berkas Terkait:** `Catatan-Memori/Catatan-Memori-Logs`, `Catatan-Memori/Catatan-Memori-Logs/00-Dashboard/Master-Dashboard.md`, `Catatan-Memori/Catatan-Memori-Logs/03-Bimbingan/Tracker-Prasyarat-Sempro.md`, `Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/Peta-Kode-Code-Walkthrough.md`, `Catatan-Memori/Catatan-Memori-Logs/06-Naskah-Draft/Bab-1-Pendahuluan.md`, `Catatan-Memori/Catatan-Memori-Logs/06-Naskah-Draft/Bab-2-Tinjauan-Pustaka.md`, `Catatan-Memori/Catatan-Memori-Logs/06-Naskah-Draft/Bab-3-Metodologi.md`, `Catatan-Memori/Catatan-Memori-Logs/06-Naskah-Draft/Turnitin-Similarity-Ledger.md`
> - **Navigasi:** [[00-Index-BRIEF-LOG]] | [[00-Index-PLAN]] | [[00-Index-Todolist]]

---

# 🚀 Walkthrough: Penguatan Sistem & Pelengkapan Celah Obsidian Vault Tugas Akhir

Berdasarkan hasil audit menyeluruh terhadap regulasi resmi Tugas Akhir IF ITERA (Changelog 1.2.0), standar sidang Sempro/Akhir, dan kebutuhan pengerjaan harian, seluruh **4 celah kritis (*critical gaps*)** pada Obsidian Vault (`Catatan-Memori/Catatan-Memori-Logs`) telah berhasil dilengkapi dan diintegrasikan 100%.

---

## 🗺️ 1. Ringkasan Modul Baru & Dokumen yang Diperbarui

```text
Catatan-Memori-Logs/
├── 00-Dashboard/
│   └── Master-Dashboard.md             # [MODIFIED] Menautkan seluruh tracker & peta kode baru
├── 03-Bimbingan/
│   └── Tracker-Prasyarat-Sempro.md     # [NEW] Log presensi 2 sempro, 4 bimbingan TASYS, & berkas
├── 05-Eksperimen/
│   └── Peta-Kode-Code-Walkthrough.md   # [NEW] Lampiran 4: Formula Bab 3 <-> baris kode Python
└── 06-Naskah-Draft/
    ├── Turnitin-Similarity-Ledger.md   # [NEW] Pemantau similarity <= 25% & log parafrase kritis
    ├── Bab-1-Pendahuluan.md            # [UPDATED] Sinkronisasi narasi ilmiah lengkap Bab 1 (8.7 KB)
    ├── Bab-2-Tinjauan-Pustaka.md       # [UPDATED] Sinkronisasi Bab 2 + Tabel 2.1 4 kolom (9.1 KB)
    └── Bab-3-Metodologi.md             # [UPDATED] Sinkronisasi Bab 3 + formula matematika (7.9 KB)
```

---

## 📋 2. Rincian Deliverable yang Selesai Dikerjakan

### 1. Tracker Prasyarat Sempro & TASYS
* **Berkas:** [Tracker-Prasyarat-Sempro.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/03-Bimbingan/Tracker-Prasyarat-Sempro.md)
* **Fungsi:** 
  * Memantau kelayakan akademik mahasiswa ($\ge 100$ SKS, IPK $\ge 2.00$, bebas nilai E).
  * **Tabel Log Presensi Kehadiran Sempro Teman (Wajib Min. 2 Kali):** Kolom tanggal, nama/NIM rekan, judul proposal, dosen penguji, dan status tanda tangan form presensi.
  * **Rekonsiliasi Log Bimbingan TASYS (Wajib Min. 4 Kali):** Memetakan 4 sesi bimbingan dengan tanggal, topik, dan status persetujuan pembimbing di portal TASYS.
  * **Checklist Dokumen Pendaftaran:** Menjamin kelengkapan berkas fisik/digital sebelum diserahkan ke koordinator TA.

### 2. Turnitin Similarity Ledger & Log Parafrase
* **Berkas:** [Turnitin-Similarity-Ledger.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/06-Naskah-Draft/Turnitin-Similarity-Ledger.md)
* **Fungsi:**
  * Memantau kepatuhan ambang batas Turnitin ITERA ($\le 25\%$ similarity index, $\le 10\%$ direct quotes).
  * Tabel riwayat pengecekan berulang (Run 1, Run 2, Run Final) per bab naskah.
  * **Log Parafrase Kritis:** Dokumentasi 3 studi kasus perbaikan teks terdeteksi (Model Emosi Russell, Kelemahan Baseline Gaur, dan Formulasi Metrik Smoothness) agar bebas dari klaim plagiasi.

### 3. Peta Kode untuk Code Walkthrough (Lampiran 4 ITERA)
* **Berkas:** [Peta-Kode-Code-Walkthrough.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/Peta-Kode-Code-Walkthrough.md)
* **Fungsi:**
  * Mengamankan nilai komponen **Code Walkthrough (Bobot 10% di Sidang Akhir)**.
  * **Matriks Relasi Formula $\leftrightarrow$ Kode:** Memetakan 9 persamaan matematis Bab 3 (protokol DEAM 45s, normalisasi, vektor trajektori, baseline KNN, trajectory alignment score, smoothness, evenness, dan boundary jump penalty) ke nama berkas dan baris fungsi Python di `EXPERIMENT/Code/baseline_gaur/`.
  * **Panduan Demo Terminal:** Perintah satu baris (*one-command run*) untuk menjalankan smoke test dan visualisasi plot di hadapan penguji.

### 4. Sinkronisasi Naskah Draf Bab 1, 2, dan 3 (Siap Baca Mobile)
* **Berkas:** 
  * [Bab-1-Pendahuluan.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/06-Naskah-Draft/Bab-1-Pendahuluan.md) (8.725 bytes)
  * [Bab-2-Tinjauan-Pustaka.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/06-Naskah-Draft/Bab-2-Tinjauan-Pustaka.md) (9.169 bytes)
  * [Bab-3-Metodologi.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/06-Naskah-Draft/Bab-3-Metodologi.md) (7.962 bytes)
* **Fungsi:** 
  * Menggantikan draf kerangka usang (20 baris) dengan narasi ilmiah utuh yang diselaraskan dari naskah proposal.
  * Menyertakan data empiris DEAM 98,11%, dekonstruksi *boundary jump problem*, **Tabel 2.1 State-of-the-Art (4 kolom)**, diagram alir sistem, formulasi matematis bernomor, dan spesifikasi hardware reproduksibel.
  * Sangat nyaman dibaca, dihafal, dan di-review kapan pun melalui Obsidian Mobile / tablet.

### 5. Integrasi Navigasi Master Dashboard
* **Berkas:** [Master-Dashboard.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/00-Dashboard/Master-Dashboard.md)
* **Fungsi:** Menautkan `Tracker-Prasyarat-Sempro`, `Turnitin-Similarity-Ledger`, dan `Peta-Kode-Code-Walkthrough` langsung di bawah bagian *Pusat Kendali & Folder Penting*.

---

## ✅ 3. Hasil Pengujian & Verifikasi

Seluruh berkas telah diverifikasi menggunakan skrip pengujian integritas:
* **Keberadaan Berkas:** 100% berkas berada di lokasi yang tepat.
* **Sintaks Frontmatter:** Seluruh file memiliki YAML frontmatter yang valid (`OK, Frontmatter: YES`).
* **Keterhubungan Wikilinks:** Tautan antar-dokumen (`[[...]]`) dapat dinavigasikan secara dua arah (*bidirectional*) di dalam Obsidian.


---

Navigasi: [[00-Index-BRIEF-LOG]] | [[00-Index-PLAN]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
