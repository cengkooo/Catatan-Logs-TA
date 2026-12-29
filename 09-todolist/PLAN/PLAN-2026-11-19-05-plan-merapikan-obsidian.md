---
title: "Plan: Perapian dan Restrukturisasi Vault Obsidian (Catatan-Memori-Logs)"
type: plan
date: 2026-11-19
time_wib: "22:28"
status: implemented
category: obsidian
topic: "Perapian Vault Obsidian"
conversation_id: d3cd2b8d-cdb5-43ef-aaa4-950f6565df44
source_artifact: "d3cd2b8d-cdb5-43ef-aaa4-950f6565df44/plan_merapikan_obsidian.md"
daily_log: "[[2026-11-19]]"
paired_artifacts:
  - "[[BRIEF-2026-11-19-02-perapian-vault-obsidian]]"
related_folders:
  - "Catatan-Memori/Catatan-Memori-Logs/"
  - "Eksperimen/"
  - "Eksperimen/1_TRAIN_BASELINE.md/"
  - "Eksperimen/Panduan-Validasi-dan-Testing-Baseline-Gaur.md/"
related_files:
  - "Catatan-Memori/Catatan-Memori-Logs"
  - "Catatan-Memori/Catatan-Memori-Logs/00-Dashboard/Master-Dashboard.md"
  - "Catatan-Memori/Catatan-Memori-Logs/1_TRAIN_BASELINE.md"
  - "Catatan-Memori/Catatan-Memori-Logs/3_PANDUAN_TERMINOLOGI_SEMPRO.md"
  - "Catatan-Memori/Catatan-Memori-Logs/4_BLUEPRINT_ARAH_PENELITIAN_TA.md"
  - "Catatan-Memori/Catatan-Memori-Logs/EMERGENCY-SEMPRO.md"
  - "Catatan-Memori/Catatan-Memori-Logs/Welcome.md"
  - "Catatan-Memori/Catatan-Memori-Logs/obsidian-connect-google.md"
  - "Catatan-Memori/Catatan-Memori-Logs/pedoman-ta-itera-lengkap.md"
  - "Catatan-Memori/Catatan-Memori-Logs/tutorial-catatan.md"
  - "Eksperimen/1_TRAIN_BASELINE.md"
  - "Eksperimen/Panduan-Validasi-dan-Testing-Baseline-Gaur.md"
tags:
  - todolist
  - plan-artifact
  - obsidian
  - status/implemented
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-11-19, 22:28 WIB
> - **Topik Sesi:** Perapian Vault Obsidian
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `d3cd2b8d-cdb5-43ef-aaa4-950f6565df44/plan_merapikan_obsidian.md`
> - **Log Harian:** Daily Log: [[2026-11-19]]
> - **Pasangan Brief-Log:** [[BRIEF-2026-11-19-02-perapian-vault-obsidian]]
> - **Folder Terkait:** `Catatan-Memori/Catatan-Memori-Logs/`, `Eksperimen/`, `Eksperimen/1_TRAIN_BASELINE.md/`, `Eksperimen/Panduan-Validasi-dan-Testing-Baseline-Gaur.md/`
> - **Berkas Terkait:** `Catatan-Memori/Catatan-Memori-Logs`, `Catatan-Memori/Catatan-Memori-Logs/00-Dashboard/Master-Dashboard.md`, `Catatan-Memori/Catatan-Memori-Logs/1_TRAIN_BASELINE.md`, `Catatan-Memori/Catatan-Memori-Logs/3_PANDUAN_TERMINOLOGI_SEMPRO.md`, `Catatan-Memori/Catatan-Memori-Logs/4_BLUEPRINT_ARAH_PENELITIAN_TA.md`, `Catatan-Memori/Catatan-Memori-Logs/EMERGENCY-SEMPRO.md`, `Catatan-Memori/Catatan-Memori-Logs/Welcome.md`, `Catatan-Memori/Catatan-Memori-Logs/obsidian-connect-google.md` (+4 lainnya di frontmatter)
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Plan: Perapian dan Restrukturisasi Vault Obsidian (Catatan-Memori-Logs)

Dokumen ini memuat analisis mendalam terhadap struktur vault Obsidian (`Catatan-Memori/Catatan-Memori-Logs`), mengidentifikasi penyebab munculnya berkas di luar folder dan perbedaan antar-berkas duplikat, serta menyusun rencana aksi perapian yang aman tanpa merusak tautan internal (*wikilinks*) maupun *query* Dataview.

---

## 🔍 1. Hasil Audit Struktur Vault Saat Ini

Berdasarkan inspeksi langsung pada sistem file dan konfigurasi vault di `Catatan-Memori/Catatan-Memori-Logs`:

### A. Berkas di Luar Folder (Root Vault)
Terdapat **8 berkas Markdown** dan **1 folder kosong** yang berada langsung di root direktori vault:
1. `1_TRAIN_BASELINE.md`
2. `3_PANDUAN_TERMINOLOGI_SEMPRO.md`
3. `4_BLUEPRINT_ARAH_PENELITIAN_TA.md`
4. `EMERGENCY-SEMPRO.md`
5. `pedoman-ta-itera-lengkap.md`
6. `tutorial-catatan.md`
7. `obsidian-connect-google.md`
8. `Welcome.md`
9. `Untitled/` (folder kosong, ukuran 0 item)

### B. Investigasi "File Berbeda" (Konflik Duplikasi)
Ditemukan bahwa berkas nomor 1, 2, dan 3 juga ada di dalam folder `05-Eksperimen/`. Berikut hasil perbandingan checksum SHA-256 dan isi git diff:

| Nama Berkas | Hash Root | Hash di `05-Eksperimen/` | Status Perbedaan |
| :--- | :--- | :--- | :--- |
| `1_TRAIN_BASELINE.md` | `7F55A0B4...` | `7F55A0B4...` | **Identik 100%** |
| `3_PANDUAN_TERMINOLOGI_SEMPRO.md` | `E885E889...` | `E885E889...` | **Identik 100%** |
| `4_BLUEPRINT_ARAH_PENELITIAN_TA.md` | `3C4B90F7...` | `AF7473FD...` | **BERBEDA!** Terdapat teks *typo* ketikan liar `xd` di baris 186 pada berkas root. Versi di `05-Eksperimen/` adalah versi bersih dan benar. |

> [!NOTE]
> Di dalam `3_PANDUAN_TERMINOLOGI_SEMPRO.md` baris 16, tercatat tautan eksplisit: `[1_TRAIN_BASELINE.md](.../05-Eksperimen/1_TRAIN_BASELINE.md)`. Hal ini mengonfirmasi bahwa folder target resmi berkas-berkas tersebut memang dirancang berada di dalam `05-Eksperimen/`.

---

## 📋 2. Matriks Usulan Tindakan (Saran Perapian)

| Target Berkas / Folder | Masalah Saat Ini | Saran Tindakan | Folder Tujuan |
| :--- | :--- | :--- | :--- |
| `Welcome.md` | Catatan bawaan (*default*) instalasi Obsidian berisi teks tutorial default. | **Hapus (Delete)** secara aman. | *(Dihapus)* |
| `Untitled/` | Folder kosong tak bernama yang dibuat tanpa sengaja oleh Obsidian. | **Hapus (Delete)**. | *(Dihapus)* |
| `1_TRAIN_BASELINE.md` (root) | Duplikat persis dari file di `05-Eksperimen/`. Menyebabkan link ambigu di Obsidian. | **Hapus versi Root**, pertahankan versi di `05-Eksperimen/`. | `05-Eksperimen/` *(sudah ada)* |
| `3_PANDUAN_TERMINOLOGI_SEMPRO.md` (root) | Duplikat persis dari file di `05-Eksperimen/`. Menyebabkan link ambigu di Obsidian. | **Hapus versi Root**, pertahankan versi di `05-Eksperimen/`. | `05-Eksperimen/` *(sudah ada)* |
| `4_BLUEPRINT_ARAH_PENELITIAN_TA.md` (root) | Duplikat cacat (terdapat *typo* ketikan `xd` di baris 186). | **Hapus versi Root**, pertahankan versi bersih di `05-Eksperimen/`. | `05-Eksperimen/` *(sudah ada)* |
| `EMERGENCY-SEMPRO.md` | Dokumen rencana pemulihan jadwal sempro yang dirujuk oleh `Master-Dashboard`, `Roadmap-Sempro`, dan seluruh daily log. | **Pindahkan (Move)** ke folder Dashboard. | `00-Dashboard/` |
| `pedoman-ta-itera-lengkap.md` | Dokumen naskah lengkap buku panduan TA ITERA, berada di luar folder pedoman resmi. | **Pindahkan (Move)** ke folder panduan. | `07-panduan-ta/` |
| `tutorial-catatan.md` | Panduan penggunaan vault Obsidian, pemetaan folder, dan shortcut hotkeys. | **Pindahkan (Move)** ke folder Dashboard / Panduan Sistem. | `00-Dashboard/` *(Opsi A)* atau `00-Dashboard/Panduan-Sistem/` *(Opsi B)* |
| `obsidian-connect-google.md` | Panduan integrasi Obsidian dengan CLI Google Workspace. | **Pindahkan (Move)** berdampingan dengan `tutorial-catatan.md`. | `00-Dashboard/` *(Opsi A)* atau `00-Dashboard/Panduan-Sistem/` *(Opsi B)* |

---

## ❓ User Review Required & Open Questions

> [!IMPORTANT]
> **Keputusan Penempatan `tutorial-catatan.md` & `obsidian-connect-google.md`:**
> Mohon pilih opsi yang paling nyaman untuk alur kerja Anda:
> - **Opsi A (Rekomendasi - Minimalis):** Letakkan langsung di dalam `00-Dashboard/` sehingga sejajar dengan `Master-Dashboard.md`, `Roadmap-Sempro.md`, dan `EMERGENCY-SEMPRO.md`.
> - **Opsi B (Terpisah Subfolder):** Buat subfolder baru `00-Dashboard/Panduan-Sistem/` untuk memisahkan antara *dashboard tugas akhir* dengan *panduan sistem/tooling*.

> [!WARNING]
> **Penghapusan Duplikat Root:**
> Apakah Anda setuju menghapus ketiga file duplikat di root (`1_TRAIN_BASELINE.md`, `3_PANDUAN_TERMINOLOGI_SEMPRO.md`, `4_BLUEPRINT_ARAH_PENELITIAN_TA.md`) karena master aslinya telah tersimpan aman dan terverifikasi di dalam `05-Eksperimen/`?

---

## 🛠️ 3. Rencana Perubahan Rinci (Proposed Changes)

Setelah persetujuan Anda diperoleh, langkah-langkah berikut akan dieksekusi secara otomatis:

### Komponen A: Pembersihan File Sampah & Duplikat
1. `[DELETE] Catatan-Memori/Catatan-Memori-Logs/Welcome.md`
2. `[DELETE] Catatan-Memori/Catatan-Memori-Logs/Untitled/`
3. `[DELETE] Catatan-Memori/Catatan-Memori-Logs/1_TRAIN_BASELINE.md` *(versi root)*
4. `[DELETE] Catatan-Memori/Catatan-Memori-Logs/3_PANDUAN_TERMINOLOGI_SEMPRO.md` *(versi root)*
5. `[DELETE] Catatan-Memori/Catatan-Memori-Logs/4_BLUEPRINT_ARAH_PENELITIAN_TA.md` *(versi root yang ada typo `xd`)*

### Komponen B: Relokasi Berkas ke Folder yang Tepat
1. `[MOVE] Catatan-Memori/Catatan-Memori-Logs/EMERGENCY-SEMPRO.md` $\rightarrow$ `00-Dashboard/EMERGENCY-SEMPRO.md`
2. `[MOVE] Catatan-Memori/Catatan-Memori-Logs/pedoman-ta-itera-lengkap.md` $\rightarrow$ `07-panduan-ta/pedoman-ta-itera-lengkap.md`
3. `[MOVE] Catatan-Memori/Catatan-Memori-Logs/tutorial-catatan.md` $\rightarrow$ `00-Dashboard/tutorial-catatan.md` *(atau sesuai Opsi A/B)*
4. `[MOVE] Catatan-Memori/Catatan-Memori-Logs/obsidian-connect-google.md` $\rightarrow$ `00-Dashboard/obsidian-connect-google.md` *(atau sesuai Opsi A/B)*

### Komponen C: Pembaruan Indeks Master Dashboard
Memperbarui [Master-Dashboard.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/00-Dashboard/Master-Dashboard.md) pada bagian "Pusat Kendali & Folder Penting" agar menyertakan tautan langsung ke panduan sistem yang baru dirapikan:
```markdown
- 📖 **Panduan Sistem & Tooling:** [[tutorial-catatan|Panduan Vault & Hotkeys]] | [[obsidian-connect-google|Integrasi Google Workspace]]
- 📜 **Pedoman Resmi IF ITERA:** [[pedoman-ta-itera-lengkap|Buku Pedoman Lengkap]] | [[format-isi-ta]] | [[format-penulisan-unesco]] | [[dokumen-wajib]]
```

---

## 🧪 4. Rencana Verifikasi (Verification Plan)

Setelah eksekusi dilakukan, sistem akan menjalankan verifikasi otomatis:

1. **Uji Kebersihan Root Vault:**
   - Memastikan tidak ada lagi file `.md` atau folder asing yang tercecer langsung di root `Catatan-Memori-Logs/` selain folder terindeks (`00` s/d `99`).
2. **Uji Integritas File Master Eksperimen:**
   - Memverifikasi keberadaan dan keutuhan isi `1_TRAIN_BASELINE.md`, `3_PANDUAN_TERMINOLOGI_SEMPRO.md`, dan `4_BLUEPRINT_ARAH_PENELITIAN_TA.md` di dalam `05-Eksperimen/`.
3. **Uji Resolusi Wikilinks Obsidian:**
   - Memverifikasi bahwa link `[[EMERGENCY-SEMPRO]]` di `Master-Dashboard.md`, `Roadmap-Sempro.md`, dan Daily Logs tetap tersambung tanpa tautan rusak (*broken link*).
   - Memverifikasi link `[[pedoman-ta-itera-lengkap]]` di `05-Eksperimen/Panduan-Validasi-dan-Testing-Baseline-Gaur.md` tetap valid.


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
