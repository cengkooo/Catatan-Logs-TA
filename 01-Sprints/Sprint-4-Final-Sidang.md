---
title: "Sprint S4 & S5 (Fase A): ACC, Pendaftaran Max 25 Jan, & Sidang Sempro Februari 2027"
status: "TODO"
tags:
  - sprint
  - fase-a
  - sempro
  - pendaftaran
  - sidang
window: "2027-01-19 → 2027-02-28"
deadline: 2027-01-25
updated: 2026-12-27
---

# 🎓 Sprint S4 & S5 (Fase A): ACC, Daftar Sempro (Max 25 Jan), & Sidang Februari 2027

> [!important] Tenggat Kritis Pendaftaran & Kelulusan TA 1
> - **Hard Deadline Pendaftaran Sempro:** Senin, 25 Januari 2027 (target submit aman: **Jumat, 22 Januari 2027**).
> - **Target Jadwal Sidang Sempro:** **Februari 2027** (standar lulus minimal Grade **B**, $\ge 65$).
> - **Rencana Induk:** [[Roadmap-Sempro]] · [[Master-Dashboard]]

- **Status:** `TODO`
- **Window:** Selasa, 19 Januari sampai Minggu, 28 Februari 2027
- **Target Luaran:** Bukti terdaftar Sempro $\le$ 25 Jan 2027, presentasi 10 menit teruji, lulus Sempro Februari 2027, dan revisi proposal tuntas sebelum 1 Maret 2027.

---

## 🎯 Sprint S4 (19–25 Januari 2027): ACC Final & Submit Pendaftaran

- [ ] **S4-01** Verifikasi akhir bundel PDF administrasi (`administrasi-ta/out/*.pdf`) & transkrip *(Sel, 19 Jan)*
  - Pastikan judul di seluruh form pendaftaran 100% identik dengan `config/informations.tex` dan `thesis.pdf`.
- [ ] **S4-02** **Bimbingan #4 (Syarat 4/4 & Final ACC / TTD)** bersama Pak Hafiz *(Rab, 20 Jan, 14.00–15.30 WIB)*
  - Pengambilan tanda tangan Surat Persetujuan Sempro dan pengesahan bimbingan ke-4 (`4/4`) di TASYS / Kartu Kendali.
- [ ] **S4-03** **SUBMIT Berkas Pendaftaran Sempro** ke TASYS / Prodi IF *(Kam–Jum, 21–22 Jan — target aman H-3)*
  - Unggah seluruh dokumen wajib: `thesis.pdf` (Bab I–III UNESCO), Surat Persetujuan Sempro, Kartu Kendali ($\ge 4$ bimbingan), Bukti Hadir 2x Sempro, Laporan Turnitin ($\le 25\%$), Pernyataan AI, dan Transkrip Akademik.
- [ ] **S4-04** Checkpoint konfirmasi status **"Terdaftar / Siap Dijadwalkan"** *(Sen, 25 Jan — HARD DEADLINE)*
  - Pastikan tidak ada berkas ditolak atau kurang di sistem Prodi sebelum batas 25 Januari tutup.

---

## 🎯 Sprint S5 (26 Januari sampai 28 Februari 2027): Persiapan, Sidang Sempro, & Revisi

### Blok 1: Latihan Presentasi 10 Menit & Simulasi Tanya Jawab 30 Menit (26 Jan – H-1 Sempro)
- [ ] **S5-01** Finalisasi visual & alur `Slides/01-Sempro/sempro_slides.typ` -> `sempro_slides.pdf` *(26–29 Jan)*
  - Pastikan setiap grafik (plot traversal DEAM, kerangka pemikiran, alur 2-tahap, hasil PoC) terbaca tajam di layar proyektor.
- [ ] **S5-02** Latihan Timer Presentasi Mandiri *(Min 3 kali run penuh dengan stopwatch)*
  - Alokasi waktu resmi Sempro IF ITERA (total 60 menit): **Presentasi tepat 10 menit** (target latihan: **9 menit 20 detik sampai 9 menit 45 detik** agar aman tidak dipotong moderator) dan **Tanya Jawab 30 menit**.
- [ ] **S5-03** Penguatan Bank Q&A di [[02-Bank-Pertanyaan-Dosen]]
  - Siapkan jawaban berbasis data & rumus untuk pertanyaan krusial penguji: alasan pakai DEAM vs DMDD, justifikasi moving average 1,5 detik, pembuktian mengapa `composite_rerank_score` menjaga fitur akustik Gaur, desain Uji Ablasi ON vs OFF, serta kesiapan *Blind A/B Test* 30 detik.
- [ ] **S5-04** Pengingat sopan ke Pembimbing & 2 Dosen Penguji pada **H-3** dan **H-1** jadwal sidang resmi.

### Blok 2: Pelaksanaan Sidang & Revisi Pasca-Sempro (Februari 2027)
- [ ] **S5-05** **Pelaksanaan Seminar Proposal (Februari 2027)**
  - Catat seluruh kritik, pertanyaan, dan saran revisi dari 2 Penguji & Pembimbing langsung setelah sidang ke [[01-Notulensi-Bimbingan]].
- [ ] **S5-06** Eksekusi Revisi Pasca-Sempro & Pengesahan *(Maksimal s.d. 28 Feb 2027)*
  - Perbarui `chapter-1.tex`, `chapter-2.tex`, `chapter-3.tex` (dan penyesuaian kode bila ada) sesuai berita acara Sempro, lalu mintakan persetujuan revisi agar pintu eksperimen Maret (Fase B) terbuka bersih.

---

## 🗓️ Blok Kalender Spesifik Sprint 4 (Sinkron Google Calendar)

| Tanggal | Jam (WIB) | Tugas Spesifik |
| :--- | :---: | :--- |
| **Sel 19 Jan** | `08:30–11:00` | `[TA S4] S4-01:` Verifikasi judul identik semua form & cetak persetujuan |
| **Sel 19 Jan** | `13:00–13:30` | `[BIMBINGAN H-1]` Kirim berkas final & form persetujuan ke Pak Hafiz |
| **Rab 20 Jan** | `14:00–15:30` | **`[BIMBINGAN #4 / ACC]` Pengesahan TASYS 4/4 & TTD Pendaftaran Sempro** |
| **Kam 21 Jan** | `08:30–11:00` | `[TA S4] S4-03a:` Finalisasi scan & unggah berkas daftar Sempro |
| **Jum 22 Jan** | `09:00–11:00` | 🚨 **`[SUBMIT AMAN]` Pendaftaran Sempro ke TASYS / Prodi IF** |
| **Sen 25 Jan** | `09:00–10:00` | 🚨 **`[HARD DEADLINE]` Batas Akhir Pendaftaran Sempro Semester 8** |
| **26–29 Jan** | `08:30–11:00` | `[TA S4] S5-01..03:` Finalisasi visual slide, dry-run 10 menit, & Bank Q&A |
| **2–4 Feb** | `08:30–10:30` | `[TA S4] S5-03b:` Simulasi tanya jawab 30 menit & pengingat penguji H-3/H-1 |
| **Rab 10 Feb** | `09:00–12:00` | 🎓 **`[TARGET SIDANG SEMPRO]` Pelaksanaan Seminar Proposal (Tentatif Feb)** |
| **11–19 Feb** | `08:30–11:00` | `[TA S4] S5-06:` Eksekusi revisi pasca-Sempro pada Bab I–III & kode |
| **Sel 23 Feb** | `13:00–13:30` | `[BIMBINGAN H-1]` Kirim proposal revisi pasca-Sempro ke Pak Hafiz |
| **Rab 24 Feb** | `14:00–15:30` | **`[BIMBINGAN PASCA-SEMPRO]` ACC revisi proposal & pembukaan TA 2** |

---

## 🏁 Definition of Done (DoD) Sprint S4 & S5
1. Bukti pendaftaran Sempro tersimpan paling lambat **25 Januari 2027**.
2. Lulus Sempro di **Februari 2027** dengan nilai minimal Grade **B** ($\ge 65$).
3. Revisi proposal tuntas sebelum **1 Maret 2027** sehingga seluruh bulan Maret–Mei fokus penuh pada penelitian dan penulisan Bab IV–V.
