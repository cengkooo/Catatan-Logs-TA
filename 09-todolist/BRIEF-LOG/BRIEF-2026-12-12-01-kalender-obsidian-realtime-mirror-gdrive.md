---
title: "Walkthrough: Kalender Obsidian Real-Time & Mirror Google Drive (Sprint 1–6)"
type: brief-log
date: 2026-12-12
time_wib: "12:04"
status: implemented
category: manajemen-riset
topic: "Reschedule Semester 8 & Kalender Obsidian Real-Time"
conversation_id: c285d13d-380b-4879-b3e8-806496d2d8d4
source_artifact: "c285d13d-380b-4879-b3e8-806496d2d8d4/walkthrough.md"
daily_log: "[[2026-12-12]]"
prompt_history: "[[Prompt-2026-12-12]]"
paired_artifacts:
  - "[[PLAN-2026-12-11-03-reschedule-gcalendar-semester8-sprint1-6]]"
related_folders:
  - "Catatan-Memori/Catatan-Memori-Logs/"
  - "scripts/"
  - "scripts/sync_obsidian_calendar.py/"
  - "scripts/watch_calendar_realtime.ps1/"
related_files:
  - "Catatan-Memori/Catatan-Memori-Logs/.obsidian/plugins/obsidian-full-calendar/data.json"
  - "Catatan-Memori/Catatan-Memori-Logs/.obsidian/plugins/obsidian-shellcommands/data.json"
  - "Catatan-Memori/Catatan-Memori-Logs/00-Dashboard/obsidian-connect-google.md"
  - "scripts/sync_obsidian_calendar.py"
  - "scripts/watch_calendar_realtime.ps1"
tags:
  - todolist
  - brief-log
  - manajemen-riset
  - status/implemented
---

> [!success] Metadata Brief / Walkthrough & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-12-12, 12:04 WIB
> - **Topik Sesi:** Reschedule Semester 8 & Kalender Obsidian Real-Time
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `c285d13d-380b-4879-b3e8-806496d2d8d4/walkthrough.md`
> - **Log Harian:** Daily Log: [[2026-12-12]] | Prompt History: [[Prompt-2026-12-12]]
> - **Pasangan Plan:** [[PLAN-2026-12-11-03-reschedule-gcalendar-semester8-sprint1-6]]
> - **Folder Terkait:** `Catatan-Memori/Catatan-Memori-Logs/`, `scripts/`, `scripts/sync_obsidian_calendar.py/`, `scripts/watch_calendar_realtime.ps1/`
> - **Berkas Terkait:** `Catatan-Memori/Catatan-Memori-Logs/.obsidian/plugins/obsidian-full-calendar/data.json`, `Catatan-Memori/Catatan-Memori-Logs/.obsidian/plugins/obsidian-shellcommands/data.json`, `Catatan-Memori/Catatan-Memori-Logs/00-Dashboard/obsidian-connect-google.md`, `scripts/sync_obsidian_calendar.py`, `scripts/watch_calendar_realtime.ps1`
> - **Navigasi:** [[00-Index-BRIEF-LOG]] | [[00-Index-PLAN]] | [[00-Index-Todolist]]

---

# Walkthrough: Kalender Obsidian Real-Time & Mirror Google Drive (Sprint 1–6)

Integrasi kalender dua arah secara real-time antara **Google Calendar**, **Obsidian Full Calendar (`13-Calendar/`)**, dan **Google Drive (`G:\My Drive\Tugas Akhir\08_CALENDAR_SYNC\`)** telah selesai dibuat, dikonfigurasi, dan diverifikasi.

---

## 1. Visualisasi Alur Sprint 1 ke Sprint 6 (Sidang Seminar Hasil)

![Alur Master Sprint 1 ke Sprint 6 Sidang Seminar Hasil](C:/Users/kadarisman/.gemini/antigravity-cli/brain/c285d13d-380b-4879-b3e8-806496d2d8d4/alur-sprint-1-ke-6-semhas.png)

---

## 2. Arsitektur Kalender Obsidian Real-Time & Google Drive

Sebelumnya, `.obsidian/plugins/obsidian-full-calendar/data.json` hanya mengambil feed `.ics` publik/privat Google Calendar (bersifat *read-only*, cache 5 menit di plugin ditambah jeda cache Google, serta tidak sinkron ke Google Drive lokal). Kini sistem menggunakan arsitektur lokal + sinkronisasi dua arah:

1. **Kalender Lokal Obsidian (`Catatan-Memori/Catatan-Memori-Logs/13-Calendar/`):**
   Seluruh `217` event aktif dari Google Calendar (214 blok Sprint 1–6 + bimbingan + deadline + sidang, ditambah 3 agenda rutin berulang) dirender menjadi berkas Markdown native `FullNoteCalendar` yang terbagi ke 5 kalender berwarna di [data.json](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/.obsidian/plugins/obsidian-full-calendar/data.json):
   - `13-Calendar/01-Bimbingan-dan-Sidang` (`29` file, warna `#16a34a` Hijau)
   - `13-Calendar/02-Deadline-Keras` (`3` file, warna `#dc2626` Merah)
   - `13-Calendar/03-Sprint-Fase-A-Sempro` (`38` file, warna `#0284c7` Biru Muda, disetel sebagai *default calendar*)
   - `13-Calendar/04-Sprint-Fase-B-Semhas` (`144` file, warna `#4f46e5` Indigo)
   - `13-Calendar/05-Agenda-Rutin` (`3` file `type: recurring` untuk *Nulis dan Baca*, *English Learning*, *Weekly Meeting Techno*, warna `#64748b`)
   - Ditambah kalender *read-only* **Hari Libur Nasional Indonesia** (`id.indonesian#holiday`, `#059669`).
   - Pengaturan tampilan: format 24 jam (`timeFormat24h: true`), awal minggu Senin (`firstDay: 1`), serta seluruh event `[TA S1..S6]` memiliki `completed: false` sehingga dapat dicentang atau digeser (*drag-and-drop*) langsung di grid Full Calendar Obsidian.

2. **Mesin Sinkronisasi Dua Arah & Mirror Google Drive:**
   - [sync_obsidian_calendar.py](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/scripts/sync_obsidian_calendar.py):
     - **Google Calendar -> Obsidian:** Menarik perubahan terbaru lewat `gws` CLI dan memperbarui `13-Calendar/`.
     - **Obsidian -> Google Calendar:** Mendeteksi event baru, perubahan jam/tanggal/judul, status centang `completed`, maupun penghapusan lokal lalu mendorongnya ke Google Calendar (`insert`/`patch`/`delete`).
     - **Google Drive Mirror (`G:\My Drive\Tugas Akhir\08_CALENDAR_SYNC\`):** Mengekspor `semester8_calendar.ics` (`217` `VEVENT`), `calendar_sync_state.json`, dan melakukan mirror inkremental folder `Calendar-Events-Mirror/` agar Google Drive Desktop otomatis menyinkronkannya ke awan.
   - [watch_calendar_realtime.ps1](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/scripts/watch_calendar_realtime.ps1): Watcher kontinu yang memantau perubahan lokal tiap `2` detik dan Google Calendar tiap `15` detik.
   - [data.json](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/.obsidian/plugins/obsidian-shellcommands/data.json): Ditambahkan perintah `Calendar: Sync Real-Time (Google <-> Obsidian <-> GDrive)` untuk pemicu manual instan lewat Command Palette (`Ctrl + P`), serta panduan diperbarui di [obsidian-connect-google.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/00-Dashboard/obsidian-connect-google.md).

---

## 3. Hasil Verifikasi Teramati

| Pengujian | Hasil | Bukti Teramati |
| :--- | :---: | :--- |
| Sinkronisasi `sync_obsidian_calendar.py --sync-once` | **LULUS** | `active_events: 217`, `written_local: 0` pada run kedua (idempoten), durasi penuh setelah optimasi mirror inkremental `13,87 detik`. |
| Jumlah File per Folder Obsidian `13-Calendar/` | **LULUS** | `01-Bimbingan-dan-Sidang` (`29`), `02-Deadline-Keras` (`3`), `03-Sprint-Fase-A-Sempro` (`38`), `04-Sprint-Fase-B-Semhas` (`144`), `05-Agenda-Rutin` (`3`), total `217` berkas `.md`. |
| Mirror Google Drive `G:\My Drive\Tugas Akhir\08_CALENDAR_SYNC\` | **LULUS** | `Calendar-Events-Mirror/` berisi `217` berkas `.md`, `semester8_calendar.ics` (`70.844` byte) memuat `217` blok `VEVENT`, dan `calendar_sync_state.json` (`90.287` byte) tersimpan. |
| Validasi JSON Konfigurasi Obsidian | **LULUS** | `obsidian-full-calendar/data.json` dan `obsidian-shellcommands/data.json` valid JSON tanpa error sintaks. |

---

## 4. Cara Mengaktifkan Mode Watcher Real-Time

Saat bekerja di Obsidian maupun mengedit jadwal dari HP, jalankan skrip berikut di satu jendela PowerShell agar sinkronisasi dua arah berjalan real-time terus-menerus:
```powershell
powershell -ExecutionPolicy Bypass -File scripts\watch_calendar_realtime.ps1
```
Atau di dalam Obsidian, tekan `Ctrl + R` sekali untuk memuat ulang plugin Full Calendar, lalu tekan `Alt + K` untuk melihat kalender baru dan gunakan `Ctrl + P` $\rightarrow$ `Execute: Calendar: Sync Real-Time` kapan pun ingin memicu sinkronisasi seketika.


---

Navigasi: [[00-Index-BRIEF-LOG]] | [[00-Index-PLAN]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
