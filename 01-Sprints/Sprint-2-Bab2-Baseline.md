---
title: "Sprint S2 (Fase A): Pendalaman Bab II, Bimbingan #2, & Draf Slide Sempro"
status: "TODO"
tags:
  - sprint
  - fase-a
  - sempro
  - bab2
  - slides
window: "2026-12-22 → 2027-01-04"
deadline: 2027-01-04
updated: 2026-12-11
---

# 🔬 Sprint S2 (Fase A): Pendalaman Bab II, Bimbingan #2, & Draf Slide Sempro

> [!info] Strategi Jeda Libur Akhir Tahun (22 Des 2026 sampai 4 Jan 2027)
> Sprint ini memanfaatkan waktu kerja mandiri di penghujung Desember untuk menyelesaikan **Bab II (`chapter-2.tex`) secara tuntas**, memperhalus **Bab III (`chapter-3.tex`)**, melengkapi **`administrasi-ta/metadata.tex`**, dan merakit **draf pertama Slide Sempro 10 menit** sebelum siklus review Januari dimulai.
> - **Rencana Induk:** [[Roadmap-Sempro]] · [[Master-Dashboard]]

- **Status:** `TODO`
- **Window:** Selasa, 22 Desember 2026 sampai Senin, 4 Januari 2027
- **Kapasitas Kerja:** 4–5 jam/hari (fleksibel di hari libur Natal/Tahun Baru)
- **Target Luaran:** Naskah utuh Bab I–III v1 (`thesis.pdf`, 0 sitasi `[?]`), memenuhi syarat $\ge 15$ pustaka primer & $\ge 70\%$ referensi 3 tahun terakhir, form `administrasi-ta/out/*.pdf` siap pakai, dan `Slides/01-Sempro/sempro_slides.pdf` v1.

---

## 🎯 Checklist Eksekusi Detail Sprint S2

### Blok 1: Bimbingan #2 (Opsional Negosiasi Akhir Desember) (22–23 Des 2026)
- [ ] **S2-01** Kirim Draf H-1 & Laporan Kemajuan *(Sel, 22 Des)*
  - Unggah revisi Bab I & Bab III + progres awal Bab II ke Google Drive; kirim email asistensi ke Pak Hafiz.
- [ ] **S2-02** **Bimbingan #2** (jika disepakati dalam negosiasi jadwal Desember) *(Rab, 23 Des)*
  - Jika Pak Hafiz membuka slot sebelum libur Nataru: lakukan asistensi revisi Bab I dan garis besar Bab II, catat di [[01-Notulensi-Bimbingan]] dan ajukan TASYS.
  - Jika minggu tersebut sudah memasuki masa libur dosen: kirim ringkasan progres tertulis via email/E-Learning sebagai bukti konsistensi bimbingan dan langsung kunci jadwal **Rabu, 6 Januari 2027**.

### Blok 2: Penulisan & Pendalaman Kritis Bab II (`chapter-2.tex`) (24–29 Des 2026)
- [ ] **S2-03** Audit & hitung rasio kebaruan pustaka di `references.bib` *(Kam, 24 Des)*
  - Pastikan minimal **15 sumber pustaka primer** (jurnal/prosiding bereputasi) dan **minimal 70% terbitan 3 tahun terakhir** (2024–2027) dari total referensi yang dikutip di naskah.
  - Pastikan setiap entri yang dipakai di Bab I–III bebas typo penulis/tahun/judul dan menggunakan gaya sitasi IEEE yang valid.
- [ ] **S2-04** Perdalam Subbab `2.1 Landasan Teori` *(Jum–Sab, 25–26 Des)*
  - Tajamkan penjelasan matematis Model Sirkumpleks Russell (1980) + validasi modern Belaref (2024) & Kang (2025), sifat inersia temporal & jeda persepsi 1,5–3,0 detik (Eerola 2026, Wen 2025), representasi fitur akustik Librosa vs MERT/HuBERT, teori transisi halus REMAST (Wang 2024), serta dasar psikoakustik *Blind A/B Test* (Daikoku 2022, Schweiger 2025).
- [ ] **S2-05** Perdalam Subbab `2.2 Penelitian Terdahulu` & `2.3 Kerangka Pemikiran` *(Min–Sel, 27–29 Des)*
  - Pastikan narasi di bawah `Tabel 2.1` menyajikan **sintesis kritis komparatif** (mengelompokkan kelemahan metode per klaster masalah, bukan sekadar mengulang isi tabel baris per baris) menuju **3 Lapis Kesenjangan Riset**.
  - Periksa diagram TikZ Kerangka Pemikiran (`fig:kerangka-pemikiran`) agar tidak terpotong di margin UNESCO `15,5 x 23 cm`.

### Blok 3: Pemolesan Bab III & Persiapan Administrasi + Slide Sempro (30 Des 2026 – 4 Jan 2027)
- [ ] **S2-06** Pemolesan menyeluruh `chapter-3.tex` *(Rab–Kam, 30–31 Des)*
  - Periksa ulang seluruh diagram TikZ `fig:alur-penelitian`, kejelasan definisi variabel setiap persamaan `(3.1)` sampai `(3.12)`, deskripsi parameter $K=20$, skenario 540 *batch run*, protokol Uji Ablasi, dan subbab *Blind A/B Test* (3.6) serta *Threats to Validity* (3.7).
- [ ] **S2-07** Pengisian metadata administrasi & build form Sempro *(Jum, 1 Jan atau Sab, 2 Jan)*
  - Lengkapi `administrasi-ta/metadata.tex` dan jalankan `administrasi-ta/build.ps1` untuk mengecek seluruh PDF formulir `01-sempro/` di `administrasi-ta/out/`.
- [ ] **S2-08** Penyusunan Draf v1 Slide Sempro (`Slides/01-Sempro/sempro_slides.typ`) *(Min–Sen, 3–4 Jan)*
  - Isi 14 sampai 15 slide sesuai templat Bentuk 1 ITERA (1. Cover, 2. Urgensi & Industri, 3. Kelemahan Gaur / *Boundary Jump*, 4. Bukti DEAM 98,11%, 5. Research Gap, 6. Rumusan Masalah & Tujuan, 7. Batasan & 16 Pilar, 8. State of the Art, 9. Arsitektur 2-Tahap Usulan, 10. Formulasi Trajectory & BJC, 11. Skenario Uji & Ablasi, 12. Desain Blind A/B, 13. Hasil PoC Awal, 14. Rencana Jadwal TA 2, 15. Penutup).
  - Kompilasi `sempro_slides.typ` menjadi `sempro_slides.pdf` dan pastikan tidak ada teks meluap (*overflow*).

---

## 🗓️ Blok Kalender Spesifik Sprint 2 (Sinkron Google Calendar)

| Tanggal | Jam (WIB) | Tugas Spesifik |
| :--- | :---: | :--- |
| **Sel 22 Des** | `13:00–13:30` | `[BIMBINGAN H-1]` Kirim revisi Bab I & kerangka Bab II ke Pak Hafiz |
| **Rab 23 Des** | `14:00–15:30` | **`[BIMBINGAN #2]` Review revisi Bab I & garis besar Bab II** |
| **Sen 28 Des** | `08:30–11:00` | `[TA S2] S2-03:` Audit kebaruan pustaka ($\ge 15$ primer, $\ge 70\%$ 2024–2027) |
| **Sen 28 Des** | `13:30–15:30` | `[TA S2] S2-04:` Pendalaman Bab 2.1 (Russell, Inersia, REMAST, Psikoakustik) |
| **Sel 29 Des** | `08:30–11:00` | `[TA S2] S2-05:` Sintesis kritis Tabel 2.1 & 3 Lapis Gap Riset |
| **Rab 30 Des** | `08:30–11:00` | `[TA S2] S2-06:` Pemolesan Bab III & penomoran gambar/tabel |
| **Rab 30 Des** | `13:30–15:30` | `[TA S2] S2-07:` Lengkapi `metadata.tex` & build 10 form administrasi |
| **Sen 4 Jan** | `08:30–11:00` | `[TA S2] S2-08a:` Rakit Slide Sempro v1 (Slide 1–8) |
| **Sen 4 Jan** | `13:30–15:30` | `[TA S2] S2-08b:` Rakit Slide Sempro v1 (Slide 9–15) & compile PDF |

---

## 🏁 Definition of Done (DoD) Sprint S2
1. `proposal-penelitian-andryano-123140205/thesis.pdf` v1 (Bab I–III utuh) terkompilasi bersih dengan 0 error, 0 sitasi `[?]`, dan proporsi referensi 3 tahun terakhir $\ge 70\%$.
2. Seluruh PDF administrasi di `administrasi-ta/out/` terisi identitas asli dan siap cetak.
3. `Slides/01-Sempro/sempro_slides.pdf` v1 selesai tersusun untuk presentasi 10 menit.
