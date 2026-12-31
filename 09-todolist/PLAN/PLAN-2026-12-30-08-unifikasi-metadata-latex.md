---
title: "Rencana Satu Berkas Metadata untuk Template LaTeX TA"
type: plan
date: 2026-12-30
time_wib: "19:11"
status: implemented
category: naskah-latex
topic: "Unifikasi Placeholder Metadata LaTeX ke config/informations.tex"
conversation_id: 2eb59175-4b40-42ce-a46e-982d7dfa722c
source_artifact: "2eb59175-4b40-42ce-a46e-982d7dfa722c/plan-metadata-latex.md"
daily_log: "[[2026-12-30]]"
prompt_history: "[[Prompt-2026-12-30]]"
paired_artifacts: []
related_folders:
  - "proposal-penelitian-andryano-123140205/"
  - "proposal-penelitian-andryano-123140205/config/"
  - "proposal-penelitian-andryano-123140205/chapters/"
related_files:
  - "proposal-penelitian-andryano-123140205/config/informations.tex"
  - "proposal-penelitian-andryano-123140205/config/config.sty"
  - "proposal-penelitian-andryano-123140205/chapters/approval.tex"
  - "proposal-penelitian-andryano-123140205/chapters/ai-statement.tex"
  - "proposal-penelitian-andryano-123140205/thesis.pdf"
tags:
  - todolist
  - plan-artifact
  - naskah-latex
  - status/implemented
---

> [!success] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-12-30, 19:11 WIB
> - **Topik Sesi:** Unifikasi Placeholder Metadata LaTeX ke config/informations.tex
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `2eb59175-4b40-42ce-a46e-982d7dfa722c/plan-metadata-latex.md`
> - **Log Harian:** Daily Log: [[2026-12-30]] | Prompt History: [[Prompt-2026-12-30]]
> - **Pasangan Brief-Log:** -
> - **Folder Terkait:** `proposal-penelitian-andryano-123140205/`, `proposal-penelitian-andryano-123140205/config/`, `proposal-penelitian-andryano-123140205/chapters/`
> - **Berkas Terkait:** `proposal-penelitian-andryano-123140205/config/informations.tex`, `proposal-penelitian-andryano-123140205/config/config.sty`, `proposal-penelitian-andryano-123140205/chapters/approval.tex`, `proposal-penelitian-andryano-123140205/chapters/ai-statement.tex`, `proposal-penelitian-andryano-123140205/thesis.pdf`
> - **Catatan Realisasi:** Selesai dijalankan pada commit proposal e5ea406 dan 7c43d62: seluruh placeholder berulang disatukan ke config/informations.tex, laporan-ta.tex diarsipkan, ai-statement.tex dan approval.tex dirapikan hingga thesis.pdf tepat 72 halaman (pasfoto 2,7 x 3,6 cm sejajar).
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Rencana Satu Berkas Metadata untuk Template LaTeX TA

Repo sudah memiliki [config/informations.tex](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/config/informations.tex) yang sudah diimpor oleh [thesis.tex](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/thesis.tex) (`\input{config/informations.tex}`), namun belum ada satu pun berkas di `chapters/` atau `config/config.sty` yang memanggil makronya. Semua data mahasiswa, judul, dosen, dan tanggal masih ditulis ulang manual atau berupa `\placeholder{[...]}`.

Langkah paling ringkas dan rapi adalah memakai ulang `config/informations.tex` sebagai satu-satunya sumber metadata (tanpa membuat berkas duplikat baru), lalu menyambungkan semua berkas `chapters/` ke makro tersebut.

---

## 1. Skema Metadata di `config/informations.tex`

Pertahankan makro yang sudah ada agar kompatibel, rapikan nilai bawaan, dan tambahkan hanya bidang yang benar-benar berulang atau terpakai lintas berkas.

| Kelompok | Makro | Dipakai di | Catatan |
| :--- | :--- | :--- | :--- |
| Judul | `\thetitle`, `\thetitleEN` | `cover-hard`, `cover-soft`, `approval`, `statement`, `ai-statement`, PDF metadata | Saat ini 13 kata (15 jika kata berstrip dipecah); masih di bawah batas 16 kata. |
| Mahasiswa | `\theauthor`, `\theauthornim`, `\thetempatlahir`, `\thetanggallahir` | `cover-hard`, `cover-soft`, `approval`, `statement`, `ai-statement`, PDF metadata | Tempat dan tanggal lahir cukup satu kali di `statement`. |
| Akademik & Institusi | `\theprodi`, `\thefakultas`, `\theinstitut`, `\thelokasi`, `\theyear`, `\thekodematkul`, `\thebentuk` | `cover-hard`, `cover-soft`, `approval`, `statement`, `ai-statement` | Pada sampul, huruf kapital penuh memakai `\MakeUppercase{...}`. |
| Pembimbing | `\namadosbinga`, `\nipdosbinga`, `\namadosbingb`, `\nipdosbingb` | `cover-hard`, `cover-soft`, `approval` | Nilai NIP disimpan tanpa awalan `NIP. ` agar tidak dobel; pembimbing 2 hanya dicetak bila terisi. |
| Penguji & Kaprodi | `\namapengujia`, `\nippengujia`, `\namapengujib`, `\nippengujib`, `\namakaprodi`, `\nipkaprodi` | `approval` | Format NIP sama: angka saja atau kosong. |
| Tanggal | `\tanggalpengesahan`, `\tanggalpernyataan` (atau satu makro `\tanggalsidang`) | `approval`, `statement`, `ai-statement` | Pisahkan hanya jika tanggal tanda tangan lembar pengesahan dan surat pernyataan bisa berbeda. |
| Kata kunci | `\thekeywordsID`, `\thekeywordsEN` | `abstract-id`, `abstract-en`, PDF metadata | Memakai titik koma sebagai pemisah sesuai templat. |
| Pasfoto (opsional) | `\thepasfoto` | `approval` | Path berkas foto 3x4; bila kosong, tampilkan kotak placeholder abu-abu seperti sekarang. |
| Tautan artefak (opsional) | `\therepoURL`, `\thedatasetURL`, `\theailogURL` | `chapter-3`, `appendix` (Lampiran 3, 5, 7, 8) | Hanya ditambah bila tautan yang sama nanti disebut di beberapa lampiran. |

Makro alias lama (`\printnim`, `\printnamadosbinga`, dan sejenisnya) di bagian bawah `config/informations.tex` dapat dibiarkan sementara atau dihapus jika memang tidak ada berkas lain yang memakainya.

---

## 2. Mekanisme Auto-Fallback Placeholder

Di [cover-hard.tex](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/chapters/cover-hard.tex) dan [ai-statement.tex](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/chapters/ai-statement.tex), nama dan judul yang sudah terisi masih berwarna abu-abu karena terbungkus `\placeholder{...}`.

Tambahkan satu makro bantu di [config/config.sty](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/config/config.sty):

```latex
\newcommand{\meta}[2]{%
  \expandafter\ifblank\expandafter{#1}{\placeholder{#2}}{#1}%
}
```

Catatan teknis: `\ifblank` berasal dari paket `etoolbox` (sudah ikut dimuat oleh `biblatex`, dan aman bila ditambahkan `\usepackage{etoolbox}` secara eksplisit). Jika nilai makro di `config/informations.tex` dikosongkan (`{}`), keluaran otomatis berupa teks abu-abu placeholder seperti `[Nama dan gelar]`. Begitu diisi, teks otomatis tampil hitam normal tanpa perlu menghapus `\placeholder{...}` di tiap berkas.

Untuk NIP dan baris opsional (seperti pembimbing 2):
- Buat helper kecil `\metanip{macro}` yang mencetak `NIP. <angka>` saat terisi, atau `NIP. [………………]` abu-abu saat kosong.
- Bungkus baris pembimbing 2 dengan `\expandafter\ifblank\expandafter{\namadosbingb}{}{...}` supaya tidak memunculkan baris `2. [Nama dan gelar]` kosong pada sidang satu pembimbing.
- Untuk pasfoto di `approval.tex`, pakai `\IfFileExists` atau cek `\ifblank`: tampilkan `\includegraphics` bila path valid, atau kotak `Pas foto 3×4 berwarna` bila kosong.

---

## 3. Pemetaan Perubahan per Berkas

| Berkas | Perubahan yang Direncanakan | Di luar cakupan metadata (tetap di berkas asli) |
| :--- | :--- | :--- |
| [config/informations.tex](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/config/informations.tex) | Rapikan nilai NIP (tanpa awalan `NIP. `), tambah `\thekeywordsID`, `\thekeywordsEN`, `\thepasfoto`, dan (bila disetujui) tanggal terpisah serta URL artefak. Kosongkan bidang yang belum ada datanya menjadi `{}`. | Tidak ada narasi bab di sini. |
| [config/config.sty](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/config/config.sty) | Tambah makro `\meta`, `\metanip` (serta `\usepackage{etoolbox}` bila ingin eksplisit). Pasang `\AtBeginDocument{\hypersetup{pdftitle=\thetitle, pdfauthor=\theauthor, pdfkeywords=\thekeywordsID}}` agar metadata PDF ikut terisi otomatis. | Pengaturan layout UNESCO, font, dan biblatex tidak diubah. |
| [chapters/cover-hard.tex](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/chapters/cover-hard.tex) | Ganti teks hardcoded dan `\placeholder{...}` (baris 14, 21, 26, 29, 36, 38) dengan makro metadata via `\meta`. Hapus/sembunyikan baris hint `[Judul maksimal 16 kata]` (baris 18) agar sampul bersih. | Logo `itera_logo.png` dan tata letak. |
| [chapters/cover-soft.tex](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/chapters/cover-soft.tex) | Samakan penggantian placeholder dengan `cover-hard.tex` (baris 14, 16, 19, 24, 27, 34, 36). Berkas ini saat ini tidak di-`\input` di `thesis.tex`, namun tetap rapi jika suatu saat dipakai. | Tata letak. |
| [chapters/approval.tex](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/chapters/approval.tex) | Ganti semua placeholder di baris 4, 11, 13, 15, 18, 29 sampai 30, 37 sampai 40, dan 50 sampai 51 serta nama prodi/fakultas/institut dengan makro `\meta` dan `\metanip`. Tambah kondisional untuk pembimbing 2. | Redaksi kalimat pernyataan. |
| [chapters/statement.tex](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/chapters/statement.tex) | Ganti baris 5 sampai 10, 20, dan 25 sampai 26 (plus penyebutan institusi bila diinginkan) dengan makro metadata. | Kotak `[Materai Rp10.000]` dan isi pernyataan hukum. |
| [chapters/ai-statement.tex](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/chapters/ai-statement.tex) | Ganti baris 11 sampai 16, 50, dan 52 sampai 53 dengan makro metadata agar tidak lagi abu-abu. | Kotak centang dan tabel daftar AI (diisi langsung sesuai sesi riil). |
| [chapters/abstract-id.tex](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/chapters/abstract-id.tex) & [chapters/abstract-en.tex](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/chapters/abstract-en.tex) | Hubungkan baris kata kunci (baris 7) ke `\thekeywordsID` dan `\thekeywordsEN`. | Paragraf isi abstrak. |
| [chapters/forewords.tex](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/chapters/forewords.tex), [chapters/chapter-4.tex](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/chapters/chapter-4.tex), [chapters/chapter-5.tex](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/chapters/chapter-5.tex), [chapters/appendix.tex](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/chapters/appendix.tex) | Tidak dipaksa masuk ke metadata karena isinya prosa atau lampiran dokumen, bukan variabel berulang. Opsional: sisipkan URL repo/dataset bila nanti berulang di Lampiran 3, 5, 7, 8. | Seluruh narasi dan lampiran. |
| [laporan-ta.tex](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/laporan-ta.tex) | **Rekomendasi: biarkan utuh** sebagai berkas referensi konversi 1:1 dari DOCX asli. | Tidak diubah. |

---

## 4. Konflik Data yang Perlu Dikonfirmasi Sebelum Eksekusi

Selama pemeriksaan berkas, ditemukan tiga ketidaksesuaian:

1. **Nama mahasiswa berbeda:** [AGENTS.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/AGENTS.md) menyebut `Andryano Kadarisman`, sedangkan `config/informations.tex`, `cover-hard.tex`, dan `ai-statement.tex` menyebut `Andryano Shevchenko Limbong`. Nama resmi yang dipakai di naskah perlu dipastikan.
2. **Tahun pada sampul berbeda:** `config/informations.tex` berisi `2026`, sedangkan `cover-hard.tex` baris 38 berisi `2027`.
3. **Nama berkas dan cakupan:**
   - Tetap memakai nama bawaan template `config/informations.tex`, atau ganti nama menjadi `config/metadata.tex` (dan perbarui `\input` di `thesis.tex`)?
   - Tanggal pengesahan dan pernyataan dijadikan satu (`\tanggalsidang`) atau dipisah (`\tanggalpengesahan` dan `\tanggalpernyataan`)?
   - Apakah `laporan-ta.tex` memang dibiarkan sebagai arsip template DOCX?

*(Tambahan catatan: `config/informations.tex` baris 26 sampai 39 juga bisa langsung diisi jika kamu sudah punya NIP pembimbing, nama/NIP penguji, kaprodi, tempat/tanggal lahir, serta kata kunci.)*

---

## 5. Rencana Verifikasi Setelah Eksekusi

1. Pindai seluruh `chapters/*.tex` dengan `Select-String` untuk memastikan tidak ada lagi data mahasiswa/judul/dosen yang hardcoded maupun `\placeholder{}` pada bidang yang sudah terhubung ke metadata.
2. Kompilasi penuh `xelatex thesis.tex` (dengan cek error/warning di `thesis.log`) untuk menguji dua kondisi:
   - Nilai terisi tampil hitam normal (bukan abu-abu `\placeholder`).
   - Nilai kosong otomatis jatuh ke teks placeholder abu-abu tanpa memicu error atau teks `NIP. NIP.` ganda.
3. Periksa visual halaman Sampul, Lembar Pengesahan, Pernyataan Orisinalitas, Pernyataan AI, Abstrak, dan properti metadata PDF (judul/penulis/kata kunci) di `thesis.pdf`.

---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
