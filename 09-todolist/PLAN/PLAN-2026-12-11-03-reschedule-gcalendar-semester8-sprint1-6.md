---
title: "Rencana Pembersihan & Pemblokiran Google Calendar Semester 8 (Sprint 1 sampai Sprint 6)"
type: plan
date: 2026-12-11
time_wib: "22:56"
status: implemented
category: manajemen-riset
topic: "Reschedule Semester 8 & Kalender Obsidian Real-Time"
conversation_id: c285d13d-380b-4879-b3e8-806496d2d8d4
source_artifact: "c285d13d-380b-4879-b3e8-806496d2d8d4/implementation_plan.md"
daily_log: "[[2026-12-11]]"
prompt_history: "[[Prompt-2026-12-11]]"
paired_artifacts:
  - "[[BRIEF-2026-12-12-01-kalender-obsidian-realtime-mirror-gdrive]]"
related_folders:
  - "Catatan-Memori/Catatan-Memori-Logs/"
  - "google_workspace/"
  - "google_workspace/auth_helper.py/"
  - "google_workspace/connect_workspace.py/"
  - "google_workspace/google_calendar/"
  - "google_workspace/token.json/"
  - "referensi/"
related_files:
  - "google_workspace/auth_helper.py"
  - "google_workspace/connect_workspace.py"
  - "google_workspace/google_calendar/delete_kerja_events.py"
  - "google_workspace/google_calendar/sync_semester8_calendar.py"
  - "google_workspace/google_calendar/update_calendar_colors.py"
  - "google_workspace/token.json"
tags:
  - todolist
  - plan-artifact
  - manajemen-riset
  - status/implemented
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-12-11, 22:56 WIB
> - **Topik Sesi:** Reschedule Semester 8 & Kalender Obsidian Real-Time
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `c285d13d-380b-4879-b3e8-806496d2d8d4/implementation_plan.md`
> - **Log Harian:** Daily Log: [[2026-12-11]] | Prompt History: [[Prompt-2026-12-11]]
> - **Pasangan Brief-Log:** [[BRIEF-2026-12-12-01-kalender-obsidian-realtime-mirror-gdrive]]
> - **Folder Terkait:** `Catatan-Memori/Catatan-Memori-Logs/`, `google_workspace/`, `google_workspace/auth_helper.py/`, `google_workspace/connect_workspace.py/`, `google_workspace/google_calendar/`, `google_workspace/token.json/`, `referensi/`
> - **Berkas Terkait:** `google_workspace/auth_helper.py`, `google_workspace/connect_workspace.py`, `google_workspace/google_calendar/delete_kerja_events.py`, `google_workspace/google_calendar/sync_semester8_calendar.py`, `google_workspace/google_calendar/update_calendar_colors.py`, `google_workspace/token.json`
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Rencana Pembersihan & Pemblokiran Google Calendar Semester 8 (Sprint 1 sampai Sprint 6)

## Goal Description

Membersihkan Google Calendar dari jadwal Semester 7 yang sudah tidak berlaku (seluruh mata kuliah wajib dan asisten dosen/asprak), mempertahankan hanya jadwal penting bimbingan dan komitmen non-kuliah yang diperlukan, lalu mengisi blok kalender bertanggal dan berjam spesifik untuk setiap tugas pada **Sprint 1 sampai Sprint 6 (12 Desember 2026 sampai Juli 2027)**.

### Temuan Audit Koneksi Kalender (`google_workspace/`)
Saat memeriksa [auth_helper.py](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/google_workspace/auth_helper.py) dan skrip di `google_workspace/google_calendar/`, ditemukan dua hal teknis penting:
1. **Token OAuth Kedaluwarsa:** Berkas `google_workspace/token.json` terakhir diperbarui `2026-11-28` dan saat ini menghasilkan error `RefreshError: invalid_grant (Token has been expired or revoked)`, karena aplikasi OAuth berstatus *Testing* kedaluwarsa tiap 7 hari. Anda perlu menjalankan `python google_workspace/connect_workspace.py` sekali lewat browser untuk otorisasi ulang sebelum skrip kalender dijalankan.
2. **Konvensi Kategori Event Lama:** Berdasarkan [update_calendar_colors.py](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/google_workspace/google_calendar/update_calendar_colors.py) dan [delete_kerja_events.py](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/google_workspace/google_calendar/delete_kerja_events.py), event pada kalender Anda dikelompokkan berdasarkan kata kunci & `colorId`:
   - `colorId="11"` (Tomato/Merah): **Mata Kuliah / Kelas** (`PEMBELAJARAN MESIN`, `PEMBELAJARAN MENDALAM`, `SISTEM TEKNOLOGI MULTIMEDIA`, `TEKNOLOGI GAME`, `INTELIGENSI BUATAN`, `JARKOM`, `INTERACTION DESIGN`, `PRAKTIKUM JARKOM`, `VISUAL DATA`, `KELAS PENGGANTI`, `KUIS ASD`).
   - `colorId="5"` (Banana/Kuning): **Asisten Dosen / Asprak** (`ASDOS`, `ASPRAK`, `ASSISTENSI`, `ASISTENSI`).
   - `colorId="10"` (Basil/Hijau Tua): **Bimbingan Dosen, Email Pak Hafiz, & Sempro**.
   - `colorId="8"` (Graphite/Abu-abu), `"2"` (Sage), `"3"` (Grape): `KERJA DAN TUGAS PRODUKTIF`, `NULIS DAN BACA`, `ENGLISH LEARNING`, `WEEKLY MEETING`, serta blok `[TA S0..S4]` lama dari November 2026.

---

## User Review Required

> [!IMPORTANT]
> **Tindakan Wajib dari Anda Sebelum Eksekusi ke Google Calendar:**
> Karena token OAuth (`token.json`) kedaluwarsa, saya **tidak bisa** mengakses atau mengubah Google Calendar Anda sebelum Anda melakukan otorisasi ulang. Setelah Anda menyetujui rencana ini (dan menjawab 4 pertanyaan di bawah), Anda cukup menjalankan satu kali:
> ```powershell
> python google_workspace/connect_workspace.py
> ```
> lalu login dengan akun Google Anda di browser yang terbuka.

> [!WARNING]
> **Mekanisme Penghapusan Aman (*Backup + Dry-Run*):**
> Agar histori kalender Semester 7 (Agustus sampai November 2026) tidak hilang begitu saja (kecuali Anda memang minta hapus total), skrip pembersihan akan:
> 1. Menyimpan *snapshot backup JSON* seluruh event sebelum diubah ke folder `google_workspace/google_calendar/backups/`.
> 2. Menjalankan mode `--dry-run` untuk mencetak daftar persis event kuliah, asdos, dan blok lama yang akan dihapus/dihentikan mulai `2026-12-12`.

---

## Open Questions

Mohon konfirmasi 4 preferensi berikut agar blok kalender sesuai 100% dengan rutinitas harian Anda:
1. **Jam Fokus Harian:** Apakah blok kerja default **Senin sampai Jumat, Pagi `08:30–11:00 WIB` dan Siang `13:30–15:30 WIB`** (khusus Rabu ada bimbingan `14:00–15:30 WIB` sehingga blok kerja kedua geser ke `16:00–18:00 WIB`; total ~4,5 jam/hari; akhir pekan libur kecuali Sprint 1 tanggal `12–13 Des`) sudah sesuai dengan jam produktif Anda, atau ada jam lain yang Anda inginkan?
2. **Nasib Event Berulang Lama Non-Kuliah:** Selain **mata kuliah** (`colorId="11"`) dan **asdos/asprak** (`colorId="5"`), apakah event berulang lama seperti `KERJA DAN TUGAS PRODUKTIF`, `NULIS DAN BACA`, `ENGLISH LEARNING`, dan sisa blok `[TA S0..S4]` Nov 2026 juga ikut **dihentikan mulai `2026-12-12`** agar kalender bersih hanya berisi bimbingan dan blok tugas Sprint 1–6 (sementara `WEEKLY MEETING` / acara pribadi non-TA tetap dipertahankan)?
3. **Mode Hapus Kuliah & Asdos:** Untuk seri jadwal berulang (*recurring master*) mata kuliah dan asdos, pilih salah satu:
   - **(Opsi A - Disarankan):** Hentikan pengulangan mulai `2026-12-12` (`UNTIL=20261211T235959Z`) sehingga Desember 2026 ke depan kosong bersih namun histori semester lalu tetap utuh.
   - **(Opsi B):** Hapus total seluruh *master event* kuliah & asdos (bersih dari masa lalu maupun masa depan).
4. **Hari Libur Natal & Tahun Baru (`25 Des 2026` & `1 Jan 2027`):** Setuju tanggal `25 Des` dan `1 Jan` dikosongkan sebagai hari istirahat?

---

## Rancangan Pemetaan Jadwal Spesifik Sprint 1 ke Sprint 6 (Kalender Blok)

### Skema Warna Google Calendar yang Dipakai
- **Hijau Tua (`colorId="10"` - Basil):** Bimbingan Pak Hafiz (`14:00–15:30`), Kirim Email H-1 (`13:00–13:30`), & Hari Sidang.
- **Merah (`colorId="11"` - Tomato):** *Hard Deadline* Pendaftaran (`25 Jan 2027` Sempro & `25 Mei 2027` Semhas).
- **Biru Muda / Peacock (`colorId="7"`):** Blok Tugas Harian **Fase A (Sprint 1–4: Sempro)**.
- **Biru / Blueberry (`colorId="9"`):** Blok Tugas Harian **Fase B (Sprint 5–6: Riset & Semhas)**.

---

### Fase A: Blok Kalender Sprint 1 sampai Sprint 4 (12 Des 2026 sampai 26 Feb 2027)

#### Sprint 1 (12–21 Des 2026): Finalisasi Bab I, Sinkron Bab III-Kode, & Bimbingan #1
| Tanggal & Hari | Jam (WIB) | Ringkasan Event Kalender | Color |
| :--- | :---: | :--- | :---: |
| `Sab, 12 Des 2026` | `08:30–11:00` | `[TA S1] S1-01: Audit Final Draf Bab I (chapter-1.tex)` | `7` |
| `Sab, 12 Des 2026` | `13:30–15:30` | `[TA S1] S1-02: Review Konsistensi Bab III, Rumus, & Tata Tulis UNESCO` | `7` |
| `Min, 13 Des 2026` | `09:00–11:00` | `[TA S1] S1-02b: Cek Sitasi & Kompilasi thesis.pdf` | `7` |
| `Sen, 14 Des 2026` | `08:30–11:00` | `[TA S1] S1-03: Verifikasi Pipeline PoC (smoke_test.py) & Log Output` | `7` |
| `Sen, 14 Des 2026` | `13:30–15:30` | `[TA S1] S1-03b: Kemas Draf Drive + Kartu Kendali Bimbingan #1` | `7` |
| `Sel, 15 Des 2026` | `13:00–13:30` | `[BIMBINGAN H-1] Kirim Email & Draf Bab I + III ke Pak Hafiz` | `10` |
| `Rab, 16 Des 2026` | `14:00–15:30` | `[BIMBINGAN #1] Validasi Bab I & Kesepakatan Formulasi Bab III` | `10` |
| `Kam, 17 Des 2026` | `08:30–11:00` | `[TA S1] S1-06a: Revisi Bimbingan #1 pada chapter-1.tex` | `7` |
| `Jum, 18 Des 2026` | `08:30–11:00` | `[TA S1] S1-06b: Revisi Bimbingan #1 pada chapter-3.tex` | `7` |
| `Sen, 21 Des 2026` | `08:30–11:00` | `[TA S1] S1-07: Commit Git Berkala & Pemetaan Kerangka Bab II` | `7` |

#### Sprint 2 (22 Des 2026 – 4 Jan 2027): Pendalaman Bab II, Bimbingan #2, & Slide Sempro v1
| Tanggal & Hari | Jam (WIB) | Ringkasan Event Kalender | Color |
| :--- | :---: | :--- | :---: |
| `Sel, 22 Des 2026` | `13:00–13:30` | `[BIMBINGAN H-1] Kirim Revisi Bab I + Progres Bab II ke Pak Hafiz` | `10` |
| `Rab, 23 Des 2026` | `14:00–15:30` | `[BIMBINGAN #2] Review Revisi Bab I & Garis Besar Bab II` | `10` |
| `Kam, 24 Des 2026` | `08:30–11:00` | `[TA S2] S2-03: Audit Rasio Kebaruan Pustaka (>=15 Primer, >=70% Baru)` | `7` |
| `Sen, 28 Des 2026` | `08:30–11:00` | `[TA S2] S2-04: Pendalaman Bab 2.1 (Russell, Inersia, REMAST, Psikoakustik)` | `7` |
| `Sel, 29 Des 2026` | `08:30–11:00` | `[TA S2] S2-05: Pendalaman Sintesis Kritis Tabel 2.1 & 3 Lapis Gap` | `7` |
| `Rab, 30 Des 2026` | `08:30–11:00` | `[TA S2] S2-06: Pemolesan Bab III (Persamaan 3.1-3.12 & TikZ)` | `7` |
| `Kam, 31 Des 2026` | `08:30–10:30` | `[TA S2] S2-07: Lengkapi metadata.tex & Build 10 Form Administrasi` | `7` |
| `Sen, 4 Jan 2027` | `08:30–11:00` | `[TA S2] S2-08a: Rakit Slide Sempro v1 (Slide 1-8: Masalah, Gap, SOTA)` | `7` |
| `Sen, 4 Jan 2027` | `13:30–15:30` | `[TA S2] S2-08b: Rakit Slide Sempro v1 (Slide 9-15) & Compile PDF` | `7` |

#### Sprint 3 (5–18 Jan 2027): Bimbingan #3 & #4, Turnitin, & Hadir Sempro 2/2
| Tanggal & Hari | Jam (WIB) | Ringkasan Event Kalender | Color |
| :--- | :---: | :--- | :---: |
| `Sel, 5 Jan 2027` | `13:00–13:30` | `[BIMBINGAN H-1] Kirim Naskah Utuh Bab I-III v1 & Bukti PoC` | `10` |
| `Rab, 6 Jan 2027` | `14:00–15:30` | `[BIMBINGAN #3] Review Menyeluruh Bab II, Bab III, & PoC` | `10` |
| `Kam, 7 Jan 2027` | `08:30–11:00` | `[TA S3] S3-03a: Terapkan Revisi Bimbingan #3 pada Bab I-II` | `7` |
| `Jum, 8 Jan 2027` | `08:30–11:00` | `[TA S3] S3-03b: Terapkan Revisi Bimbingan #3 pada Bab III & Compile v2` | `7` |
| `Sen, 11 Jan 2027` | `08:30–11:00` | `[TA S3] S3-04: Uji Turnitin Awal & Parafrase Mandiri (<= 18%)` | `7` |
| `Sen, 11 Jan 2027` | `13:30–15:30` | `[TA S3] S3-05: Isi Pernyataan Penggunaan AI (ai-statement.tex)` | `7` |
| `Sel, 12 Jan 2027` | `13:00–13:30` | `[BIMBINGAN H-1] Kirim Naskah v2 Pasca-Turnitin & Slide Sempro` | `10` |
| `Rab, 13 Jan 2027` | `14:00–15:30` | `[BIMBINGAN #4] Verifikasi Final Naskah, Slide, & Pengesahan TASYS 4/4` | `10` |
| `Kam, 14 Jan 2027` | `08:30–11:00` | `[TA S3] S3-08: Hadir Sempro Mahasiswa Lain ke-2 (Penuhi 2/2)` | `7` |
| `Jum, 15 Jan 2027` | `08:30–11:00` | `[TA S3] S3-09a: Audit Tata Letak UNESCO, Tabel, Gambar, & Halaman` | `7` |
| `Sen, 18 Jan 2027` | `08:30–11:00` | `[TA S3] S3-09b: Siapkan Transkrip (>=100 SKS) & Bundel Daftar Sempro` | `7` |

#### Sprint 4 (19 Jan – 26 Feb 2027): ACC Final, Daftar Sempro (Max 25 Jan), & Sidang Sempro
| Tanggal & Hari | Jam (WIB) | Ringkasan Event Kalender | Color |
| :--- | :---: | :--- | :---: |
| `Sel, 19 Jan 2027` | `08:30–11:00` | `[TA S4] S4-01: Cek Judul Identik Semua Form & Siapkan Lembar Pengesahan` | `7` |
| `Rab, 20 Jan 2027` | `14:00–15:30` | `[BIMBINGAN #5 / ACC] Pengesahan & TTD Berkas Daftar Sempro` | `10` |
| `Kam, 21 Jan 2027` | `08:30–11:00` | `[TA S4] S4-03a: Finalisasi Upload Berkas Pendaftaran Sempro` | `7` |
| `Jum, 22 Jan 2027` | `09:00–11:00` | `[SUBMIT AMAN] Pendaftaran Sempro ke TASYS / Prodi IF` | `11` |
| `Sen, 25 Jan 2027` | `09:00–10:00` | `[HARD DEADLINE] Batas Akhir Pendaftaran & Konfirmasi Sempro` | `11` |
| `Sel–Jum, 26–29 Jan` | `08:30–11:00` | `[TA S4] S5-01..03: Finalisasi Slide Sempro & Dry-Run Timer 10 Menit` | `7` |
| `Sen–Jum, 2–6 Feb` | `08:30–10:30` | `[TA S4] S5-03b: Latihan Q&A 30 Menit (Bank Pertanyaan Dosen)` | `7` |
| `Rab, 10 Feb 2027` | `09:00–12:00` | `[TARGET SIDANG SEMPRO] Pelaksanaan Seminar Proposal (Tentatif Feb)` | `10` |
| `Kam–Jum, 11–19 Feb` | `08:30–11:00` | `[TA S4] S5-06: Eksekusi Revisi Pasca-Sempro pada Bab I-III & Kode` | `7` |
| `Rab, 24 Feb 2027` | `14:00–15:30` | `[BIMBINGAN PASCA-SEMPRO] ACC Revisi Proposal & Pembukaan TA 2` | `10` |

---

### Fase B: Blok Kalender Sprint 5 dan Sprint 6 (1 Mar sampai Juli 2027)

#### Sprint 5 (1 Mar – 25 Mei 2027): Riset Penuh, Blind A/B, Bab IV–V, & Daftar Semhas
*(Tiap hari kerja `Sen–Jum` diblok pagi `08:30–11:00` + siang `13:30–15:30`, kecuali Rabu bimbingan; berikut tugas spesifik per minggu/hari kunci)*
| Rentang / Tanggal | Jam (WIB) | Ringkasan Event Kalender Spesifik | Color |
| :--- | :---: | :--- | :---: |
| `1–5 Mar 2027` (Sen–Jum) | `08:30–11:00`, `13:30–15:30` | `[TA S5] T1-01: Integrasi Holdout Split 80/20 & Tuning Bobot Validasi` | `9` |
| `8–12 Mar 2027` (Sen–Jum) | `08:30–11:00`, `13:30–15:30` | `[TA S5] T1-02: Eksekusi Benchmark 540 Batch Run (4 Rute x M=5,10,15)` | `9` |
| `Rab, 10 Mar 2027` | `14:00–15:30` | `[BIMBINGAN TA 2 #1] Review Holdout Split & Hasil Awal 540 Run` | `10` |
| `15–19 Mar 2027` (Sen–Jum) | `08:30–11:00`, `13:30–15:30` | `[TA S5] T1-03: Uji Ablasi (ON/OFF), Threshold, Wilcoxon & Plot 300 dpi` | `9` |
| `22–26 Mar 2027` (Sen–Jum) | `08:30–11:00`, `13:30–15:30` | `[TA S5] T1-04: Pembuatan Unit Test (pytest) & Peta Code Walkthrough` | `9` |
| `Rab, 31 Mar 2027` | `14:00–15:30` | `[BIMBINGAN TA 2 #2] Review Hasil Ablasi, Wilcoxon & Persiapan Blind A/B` | `10` |
| `29 Mar–2 Apr 2027` | `08:30–11:00`, `13:30–15:30` | `[TA S5] T2-01: Rakit 6 Pasang Stimulus Audio Terisolasi 30 Detik` | `9` |
| `5–9 Apr 2027` | `08:30–11:00`, `13:30–15:30` | `[TA S5] T2-02: Informed Consent (UU PDP), Kuesioner Likert & Pilot Test` | `9` |
| `12–16 Apr 2027` | `08:30–11:00`, `13:30–15:30` | `[TA S5] T2-03: Pelaksanaan Pengumpulan Data Blind A/B (N >= 30)` | `9` |
| `19–23 Apr 2027` | `08:30–11:00`, `13:30–15:30` | `[TA S5] T2-04: Analisis Cronbach Alpha, Wilcoxon MOS & Korelasi Spearman` | `9` |
| `Rab, 28 Apr 2027` | `14:00–15:30` | `[BIMBINGAN TA 2 #3] Review Statistik Blind A/B & Kerangka Bab IV` | `10` |
| `26 Apr–5 Mei 2027` | `08:30–11:00`, `13:30–15:30` | `[TA S5] T3-01: Penulisan Bab IV Hasil & Pembahasan (chapter-4.tex)` | `9` |
| `6–12 Mei 2027` | `08:30–11:00`, `13:30–15:30` | `[TA S5] T3-02: Penulisan Bab V (chapter-5.tex), Abstrak & Lampiran` | `9` |
| `Rab, 12 Mei 2027` | `14:00–15:30` | `[BIMBINGAN TA 2 #4] Review Draf Lengkap Bab IV-V` | `10` |
| `13–18 Mei 2027` | `08:30–11:00`, `13:30–15:30` | `[TA S5] T4-01..02: Uji Turnitin Final <=25%, Parafrase, & ai-statement` | `9` |
| `Rab, 19 Mei 2027` | `14:00–15:30` | `[BIMBINGAN TA 2 #5 / ACC] Final ACC Sidang Akhir (Semhas)` | `10` |
| `20–24 Mei 2027` | `08:30–11:00` | `[TA S5] T4-04: Lengkapi Form 02-sidang-akhir & Transkrip >=140 SKS` | `9` |
| `Sel, 25 Mei 2027` | `09:00–11:00` | `[HARD DEADLINE] Submit Pendaftaran Semhas (TA 2)` | `11` |

#### Sprint 6 (26 Mei – Juli 2027): Sidang Seminar Hasil, Code Walkthrough, Revisi, & Open Data
| Rentang / Tanggal | Jam (WIB) | Ringkasan Event Kalender Spesifik | Color |
| :--- | :---: | :--- | :---: |
| `26–29 Mei 2027` | `08:30–11:00` | `[TA S6] S6-01: Penyusunan Dek Slide Sidang Akhir (18 Slide)` | `9` |
| `31 Mei–2 Jun 2027` | `08:30–11:00` | `[TA S6] S6-02: Siapkan Paket Demo Live & Klip Audio Pembanding 30s` | `9` |
| `3–8 Jun 2027` | `08:30–11:00`, `13:30–15:30` | `[TA S6] S6-03..04: Dry-Run 15 Menit & Latihan Code Walkthrough (10%)` | `9` |
| `9–15 Jun 2027` | `08:30–11:00` | `[TA S6] S6-05: Simulasi Q&A 50 Menit & Pengingat Penguji H-3/H-1` | `9` |
| `Rab, 16 Jun 2027` | `09:00–12:00` | `[TARGET SIDANG SEMHAS] Sidang Akhir Tertutup (85 Menit)` | `10` |
| `17–30 Jun 2027` | `08:30–11:00`, `13:30–15:30` | `[TA S6] S6-07..08: Revisi Pasca-Sidang, Cetak Bolak-Balik UNESCO & Yudisium` | `9` |
| `1–15 Jul 2027` | `08:30–10:30` | `[TA S6] S6-09: Rilis Publik Open Data GitHub/Zenodo (<=30 Hari)` | `9` |

---

## Proposed Changes

### Modul Sinkronisasi Google Calendar (`google_workspace/google_calendar/`)
#### [NEW] `sync_semester8_calendar.py`
Skrip Python terpadu dengan 3 mode aman (`--audit`, `--clean`, `--schedule`, masing-masing mendukung `--dry-run` vs `--apply`):
1. **`--audit`**: Membuat backup JSON ke `google_workspace/google_calendar/backups/` dan mengklasifikasikan event aktif sejak `2026-12-12`.
2. **`--clean`**: Menghapus / memutus perulangan event mata kuliah (`colorId="11"` / kata kunci MK), asdos/asprak (`colorId="5"` / `ASDOS`/`ASPRAK`/`ASISTENSI`), serta (bila dikonfirmasi) blok lama `KERJA DAN TUGAS PRODUKTIF`, `NULIS DAN BACA`, `ENGLISH`, dan `[TA S0..S4]` Nov 2026 mulai `2026-12-12`.
3. **`--schedule`**: Memasukkan blok tugas spesifik Sprint 1 sampai Sprint 6 (beserta tanggal, jam, deskripsi deliverable, dan `colorId`) secara idempoten (mengecek kesamaan `summary` + tanggal-jam agar tidak terjadi duplikasi bila dijalankan ulang).

### Sinkronisasi Dokumentasi Sprint (`Catatan-Memori/Catatan-Memori-Logs/01-Sprints/`)
#### [MODIFY] `Sprint-1-Bab1-EDA.md` sampai `Sprint-6-Sidang-Semhas.md`
Menambahkan jam pengerjaan spesifik (`08:30–11:00` / `13:30–15:30` / `14:00–15:30`) pada tiap tugas agar selaras 100% dengan blok Google Calendar.

---

## Verification Plan

### Automated Tests (Setelah OAuth Diotorisasi & Skrip Dijalankan)
1. **Audit & Dry-Run:** Jalankan `python google_workspace/google_calendar/sync_semester8_calendar.py --audit --clean --schedule --dry-run` untuk memverifikasi daftar persis event yang dihapus, dipertahankan (bimbingan), dan ditambahkan tanpa menyentuh kalender asli.
2. **Apply & Verifikasi Lintas Tanggal:** Setelah `--apply`, jalankan pemeriksaan baca-ulang melalui `calendar_client.get_events` untuk rentang `2026-12-12` sampai `2027-07-15` dan pastikan:
   - `0` event mata kuliah wajib dan `0` event asdos/asprak tersisa mulai `2026-12-12`.
   - Seluruh slot Bimbingan Pak Hafiz (`16 Des`, `23 Des`, `6 Jan`, `13 Jan`, `20 Jan`, `24 Feb`, `10 Mar`, `31 Mar`, `28 Apr`, `12 Mei`, `19 Mei`) serta hard deadline (`25 Jan`, `25 Mei`) hadir lengkap.
   - Tidak ada bentrok jam (*overlap*) antar-event di jam yang sama.

### Manual Verification
1. Buka Google Calendar (`andryano.produktivitas@gmail.com`) atau panel *Full Calendar* di Obsidian untuk mengecek tampilan mingguan Desember 2026 sampai Juli 2027 secara visual.


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
