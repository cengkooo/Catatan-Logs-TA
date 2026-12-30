---
id: j8mi52lqrcm26m6gnoqlnfe0hc
title: "[TA S2] Padat-3A - Rombak Bab II Bagian 2.1 (Landasan Teori)"
allDay: false
date: 2026-12-30
startTime: "08:30"
endTime: "11:00"
type: single
completed: false
gcal_summary: "[TA S2] Padat-3A: Rombak Bab II Bagian 2.1 (Landasan Teori)"
---

# [TA S2] Padat-3A: Rombak Bab II Bagian 2.1 (Landasan Teori)

- **Tanggal Jadwal:** `2026-12-30` | **Jam Asli:** `08:30 - 11:00 WIB` *(slot terlewat; dikemas ulang sebagai 1 blok kerja padat ~150 menit / 2,5 jam)*
- **Tautan Sprint:** [[Sprint-2-Bab2-Baseline]] | [[Kalender-Blok-Semester-8]] | [[Roadmap-Sempro]] | [[BRIEF-2026-12-30-01-padat-2b-dan-opsi-2-audit-sitasi]] | [[Matriks-Sintesis]] | [[02-Bank-Pertanyaan-Dosen]]
- **Google Event ID:** `j8mi52lqrcm26m6gnoqlnfe0hc`
- **Status Eksekusi:** **PLANNED (belum dieksekusi)** | **Berkas Target:** `proposal-penelitian-andryano-123140205/chapters/chapter-2.tex` (`L1-L51`, Subbab `2.1.1-2.1.6`; commit acuan saat ini: `3260e3e`)

## Catatan / Deliverable
Perdalam Russell + validasi modern, inersia temporal, fitur Librosa vs MERT/HuBERT, REMAST, dan dasar psikoakustik Blind A/B dengan sitasi terbaru.

---

## 1. GOALS yang Ingin Dicapai

1. **Alur teori `2.1.1-2.1.6` menjadi satu argumen utuh menuju `2.2` dan Bab III**, bukan kumpulan ringkasan paper terpisah: *geometri emosi Russell -> dinamika temporal & risiko kebocoran -> pemilihan fitur audio -> inersia transisi -> batas metrik otomatis & kebutuhan uji dengar manusia -> definisi formal The Boundary Jump Problem*.
2. **Kedalaman seimbang antar subbab dan tanpa klaim menggantung:** setiap subbab memiliki justifikasi metodologis yang menopang keputusan desain Bab III—terutama menebalkan `2.1.3` (`170` kata) dan `2.1.4` (`155` kata, saat ini hanya `1` sitasi) serta merapikan `2.1.6` (`423` kata) agar tidak tumpang tindih dengan Tabel `2.1`.
3. **Selaras penuh dengan PDF sumber teraudit & bebas angka usang:** seluruh klaim angka mengacu ke `Matriks-Sintesis.md` / PDF `_BONGKAR` / `_ringkasan`, bukan catatan lama yang belum sinkron (`19-Sun2025`, `11-Daikoku2022`, `Spreadsheet-Studi-Literatur.md`).
4. **Rasio kebaruan pustaka terjaga aman (`Q4`):** tidak menurunkan rasio `2022-2026` di `references.bib` yang saat ini berada pada **`33/64 (51,6%)`** (buffer `+2` sumber di atas ambang `50%` Tabel 5.9).
5. **Kepatuhan naskah & etika akademik ITERA:**
   - Bahasa Indonesia baku (EYD V), bebas diksi absolut/slop (hapus kata `"selalu"` di `chapter-2.tex:33`), seluruh teks diparafrasa agar Turnitin `<= 25%` dan kutipan langsung `<= 10%`.
   - Format UNESCO (`15,5 x 23 cm`, TNR 11 pt, spasi 1,5, koma desimal `0{,}xx`, `\textit{}` istilah asing, sitasi IEEE `\cite{}`) terkompilasi bersih via `xelatex` + `bibtex` (`0` error, `0` citation undefined, cek posisi `2.1` di `thesis.pdf`).
   - Kepemilikan substansi mahasiswa terjaga: kerangka & parafrasa akhir ditinjau manual oleh mahasiswa (kebijakan AI Tingkat 2-3).
6. **Exit gate `Padat-3A` tuntas & siap handoff ke `Padat-3B`:** revisi Bagian `2.1` selesai, todolist kalender `Padat-3A` siap ditandai `completed: true`, dan daftar utang teknis non-`2.1` diserahkan bersih ke `Padat-3B` / `P6-A`.

---

## 2. Brief Singkat Plan

### Diagnosis Kondisi Saat Ini (`chapter-2.tex`, commit `3260e3e`)

Pada `thesis.pdf` (`73` halaman), Bagian `2.1` berada di halaman `10-15` (`2.2` mulai hal. `16`, `2.3` mulai hal. `21`). Dari sisi kuantitas sumber, Bagian `2.1` sudah kuat: **`~1.595` kata**, **`29` token `\cite{}`**, dan **`32` sitasi unik** (`24/32 = 75,0%` terbit `2022-2026`; `19/32 = 59,4%` terbit `2024-2026`). Oleh karena itu, perombakan difokuskan pada **sintesis, keseimbangan bobot subbab, akurasi fakta terhadap PDF teraudit, dan jembatan logika ke Bab III**—bukan perburuan paper baru.

| Subbab `2.1` | Ukuran Saat Ini | Sitasi Unik | Celah Utama yang Harus Dibenahi |
| :--- | :---: | :---: | :--- |
| **`2.1.1` Russell & Revalidasi** | `273` kata | `3` | Pertegas batas domain `belaref2026datadriven` (wicara/teks LLM, belum musik polifonik); tunda pembahasan rinci MERT ke `2.1.3`; tambah jembatan ke `2.1.2`. |
| **`2.1.2` Dinamika Temporal & Lag** | `268` kata | `4` | `wen2026leakage` baru disebut di pembuka tanpa isi temuan (*full-song encoding* `0,350-0,445`, *song-disjoint split*, CCC *response gap* `2 s`); kaitkan protokol `15 s` DEAM (`aljanaki2017developing`, `soleymani20131000songs`) dan rasional *moving average* `1,5 s` vs *reaction lag* `1-3 s`. |
| **`2.1.3` Fitur Librosa vs MERT/HuBERT** | `170` kata | `6` | Terlalu pendek. Belum menyitasi primer `mcfee2015librosa` (aktif di `.bib`). Komparasi **Librosa vs MERT vs HuBERT** baru 2 kalimat—perlu diperdalam menurut *explainability*, latensi/CPU, dan batasan domain. Verifikasi ulang `sun2025feature` agar bebas angka usang. |
| **`2.1.4` Transisi Halus & Inersia** | `155` kata | `1` | Paling tipis. Memuat kata absolut `"selalu"` (`L33`). Perkuat dengan `schweiger2025impact` dan `montecchio2020skipping`; jelaskan variabel `eq:remast-fusion`, tegaskan sifatnya sebagai ilustrasi konseptual, dan bedakan MIDI generatif vs kurasi audio utuh. |
| **`2.1.5` Psikoakustik & Evaluasi** | `296` kata | `8` | Belum menautkan pembanding `lee2021crosscultural` (`r = 0,49-0,63`) di samping `daikoku2022agreement` (`r < 0,2`, Kappa `0,29`). Paragraf *Blind A/B* belum menyitasi `itur2015bs1116`, `likert1932technique`, `wilcoxon1945individual`, dan `spearman1904proof` yang sudah aktif di `.bib`. |
| **`2.1.6` Playlist Mood-Arc & Boundary Jump** | `423` kata | `10` | Menumpuk dan tumpang tindih dengan Tabel `2.1`. `cardoso2011moodetector`, `bontempelli2022flowmoods`, dan `tomasi2023automatic` belum disitasi. Perlu diurutkan: *evolusi paradigma -> akar struktural DMDD -> definisi + ilustrasi konseptual Boundary Jump (label hipotetis) -> posisi studi 2024-2026*. |

### Batas Ruang Lingkup & Pagar Pengaman

- **Masuk `Padat-3A`:** hanya `chapter-2.tex` baris `1-51` (Subbab `2.1.1-2.1.6`) + verifikasi kompilasi dan sinkronisasi status todolist `Padat-3A`.
- **Di luar `Padat-3A` (serahkan ke `Padat-3B` / `P6-A`):** Tabel `2.1`, narasi `2.2.1`, diagram `fig:kerangka-pemikiran` (termasuk kata `"krusial"` di `chapter-2.tex:123`), pembersihan placeholder `thesis.equ` (`Rumus 2.1-2.4`), dan pengunduhan ulang PDF `40_UU-27-2022` (`wrong_source_pdf`).
- **Jangan menambah entri `< 2022` baru** dari PDF pendamping (`42_Logan2000`, `43_Scheirer1998`, `44_Lerch2012`); gunakan dulu sitasi yang sudah aktif di `references.bib`.

---

## 3. Peta Alur Eksekusi (~150 Menit)

```mermaid
flowchart TD
    F1["Fase 1: Audit Sumber &<br/>Kunci Fakta (25 mnt)"] --> F2["Fase 2: Blueprint Alur &<br/>Struktur Ulang 2.1 (20 mnt)"]
    F2 --> F3["Fase 3: Rewrite Batch A<br/>2.1.1 - 2.1.3 (35 mnt)"]
    F3 --> F4["Fase 4: Rewrite Batch B<br/>2.1.4 - 2.1.6 (35 mnt)"]
    F4 --> F5["Fase 5: Audit Gaya, Rasio,<br/>& Kompilasi LaTeX (20 mnt)"]
    F5 --> F6["Fase 6: Review Mandiri,<br/>Sync Vault & Handoff 3B (15 mnt)"]
```

---

## 4. Rincian Pengerjaan Fase per Fase

### Fase 1 - Audit Sumber & Penguncian Fakta Terverifikasi *(25 menit)*

- [ ] **Verifikasi silang 3 titik rawan langsung dari `referensi/highlighted/_ringkasan/` dan PDF `_BONGKAR`:**
  - `19_Sun2025` (`sun2025feature`): selaraskan konflik antara `Matriks-Sintesis.md` (*unedited Article in Press*, dataset 5 kelas statis Kaggle, `p > 0,05`) dengan catatan lama `19-Sun2025-HuBERT-Music-Mood.md` & `Spreadsheet-Studi-Literatur.md` (`r = 0,742 / 0,518` di DEAM).
  - `13_Daikoku2022` (`daikoku2022agreement`) & `31_Lee2021` (`lee2021crosscultural`): kunci pemisahan `r < 0,2` (Kappa `0,29`, Daikoku) vs `r = 0,49-0,63` (Lee); abaikan angka usang `r = 0,42-0,58` pada catatan lama `11-Daikoku2022`.
  - `22_Wang2025` (`wang2025remast`) & `08_Wen2026` (`wen2026leakage`): konfirmasi detail 3 variasi pengkondisian REMAST (*Median Emotion*, *Emotion Concat*, *Features Concat*), penurunan CEC `7,51 -> 3,71` (`50,6%` vs `TG-Muhamed`), *softness* `3,79/5,00`, serta selisih L2 relatif `0,350-0,445` dan CCC *response gap* `2 s` pada `wen2026leakage`.
- [ ] **Kunci daftar sitasi aktif `.bib` untuk disuntikkan ke `2.1` (tanpa mengubah rasio `2022-2026`):** `mcfee2015librosa`, `aljanaki2017developing`, `soleymani20131000songs`, `schweiger2025impact`, `montecchio2020skipping`, `lee2021crosscultural`, `itur2015bs1116`, `likert1932technique`, `wilcoxon1945individual`, `spearman1904proof`, `cardoso2011moodetector`, `bontempelli2022flowmoods`, `tomasi2023automatic`.
- **Deliverable:** matriks fakta terkunci `2.1.1-2.1.6`.
- **Exit Gate Fase 1:** tidak ada klaim/angka di `2.1` yang berstatus meragukan atau merujuk catatan lama yang konflik.

### Fase 2 - Perancangan Blueprint Alur & Struktur Ulang `2.1` *(20 menit)*

- [ ] Susun *outline* kalimat inti per paragraf `2.1.1-2.1.6` dengan kalimat transisi antar subbab yang eksplisit.
- [ ] Pisahkan fungsi `2.1` (*teori, konsep, mekanisme, komparasi pendekatan*) dari `2.2` (*matriks kronologis Tabel `2.1` dan angka hasil per studi*) untuk menghindari pengulangan dengan Tabel `2.1`.
- [ ] Putuskan penambahan:
  - 1 tabel perbandingan ringkas di `2.1.3` (**Librosa vs MERT vs HuBERT**: sifat representasi, kebutuhan komputasi, keterjelasan, kesesuaian tugas *playlist*).
  - 1 ilustrasi konseptual *The Boundary Jump Problem* di `2.1.6` (diberi label jelas sebagai ilustrasi hipotetis agar tidak tercampur dengan hasil EDA DEAM `18,76%`).
- **Deliverable:** *blueprint* paragraf per subbab (target panjang ~7-8 halaman UNESCO agar seimbang terhadap `2.2` dan `2.3`).
- **Exit Gate Fase 2:** *blueprint* disetujui singkat oleh mahasiswa sebelum pengeditan `chapter-2.tex`.

### Fase 3 - Penulisan Ulang Terarah Batch A (`2.1.1-2.1.3`) *(35 menit)*

**Target berkas:** `proposal-penelitian-andryano-123140205/chapters/chapter-2.tex`

- [ ] **`2.1.1` (Russell & Revalidasi Modern):** pertajam keunggulan geometris kontinu $\mathbf{p} = (v, a)$, pertegas batas domain `belaref2026datadriven` (wicara/teks LLM), tunda pembahasan detail MERT hingga `2.1.3`, lalu jembatan ke sifat temporal musik.
- [ ] **`2.1.2` (Dinamika Temporal, Kebocoran & *Reaction Lag*):** tambahkan substansi audit `wen2026leakage` (*full-song encoding* `0,350-0,445`, *song-disjoint split*) sebagai landasan langsung Bab `3.2`; jelaskan protokol `15 s` awal DEAM (`aljanaki2017developing`, `soleymani20131000songs`); perjelas rasional *moving average* `3 timestamp` (`1,5 s`) vs *reaction lag* `1-3 s` (`mariooryad2015correcting`).
- [ ] **`2.1.3` (Fitur Librosa vs MERT vs HuBERT):** tambahkan sitasi `mcfee2015librosa`; bangun perbandingan terstruktur (*explainability*, kebutuhan CPU vs GPU, domain pelatihan, relevansi perankingan transisi); pakai hanya fakta terverifikasi Fase 1 untuk `sun2025feature`.
- **Exit Gate Fase 3:** `2.1.1-2.1.3` tersambung mulus, sitasi primer lengkap, dan tanpa istilah absolut.

### Fase 4 - Penulisan Ulang Terarah Batch B (`2.1.4-2.1.6`) *(35 menit)*

**Target berkas:** `proposal-penelitian-andryano-123140205/chapters/chapter-2.tex`

- [ ] **`2.1.4` (Teori Transisi Halus & Inersia Afektif):** hapus kata `"selalu"` (`L33`); tambahkan dukungan `schweiger2025impact` (koherensi urutan MPD) dan `montecchio2020skipping` (struktur segmen & *skip*); definisikan seluruh variabel Persamaan `\eqref{eq:remast-fusion}` secara eksplisit, tegaskan sifatnya sebagai ilustrasi konseptual, dan bedakan MIDI generatif vs kurasi rekaman audio utuh.
- [ ] **`2.1.5` (Psikoakustik & Evaluasi Pengguna):** satukan bukti `daikoku2022agreement` (`r < 0,2`, Kappa `0,29`) dan pembanding `lee2021crosscultural` (`r = 0,49-0,63`); tautkan sitasi metodologi *Blind A/B Test* yang sudah aktif di `.bib` (`itur2015bs1116`, `likert1932technique`, `wilcoxon1945individual`, `spearman1904proof`, serta catatan pengingat `uu272022pdp` bahwa PDF lokal `40_` masih berstatus `wrong_source_pdf`).
- [ ] **`2.1.6` (*Mood-Arc Playlist* & *The Boundary Jump Problem*):** restrukturisasi kronologis-tematik:
  1. Evolusi pendekatan (`cardoso2011moodetector` -> `bontempelli2022flowmoods` -> `tomasi2023automatic` -> `gaur2023mooddynamic`/`gaur2024smooth`).
  2. Akar struktural keterbatasan DMDD (`delbouys2018mood`).
  3. Definisi tegas *The Boundary Jump Problem* + ilustrasi hipotetis + tautan angka EDA DEAM (`18,76%`, `338/1.802`, $\Delta = 0{,}1261$, rentang *Arousal* maks. `0,5950`).
  4. Pemetaan kolektif studi `2024-2026` (`deldjoo2024content`, `wilkins2025controllable`, `zeng2026moodaware`, `tran2025beyond`, `delcluze2025text2playlist`, `liu2024leveraging`, `abdalla2024emotion`) dengan fokus pada apa yang belum diselesaikan, bukan mengulang metrik Tabel `2.1`.
- **Exit Gate Fase 4:** `2.1.4` tidak lagi berdiri di `1` sitasi, `2.1.5` sinkron dengan Bab `3.6`, dan `2.1.6` bebas duplikasi Tabel `2.1`.

### Fase 5 - Audit Gaya, Konsistensi Lintas-Bab & Kompilasi LaTeX *(20 menit)*

- [ ] **Audit diksi & parafrasa:** cek ulang kata terlarang/slop menurut `PANDUAN-GAYA-BAHASA-PENELITI.md` (`selalu`, `pasti`, `mutlak`, `menjamin`, `krusial`, `lanskap`, `menyoroti`, `menyelami`, `resiko`, `praktek`, `sekedar`, `merubah`, `analisa`, `metoda`, `hipotesa`).
- [ ] **Audit konsistensi ke Bab I & III:** seragamkan istilah (`Boundary Smoothness`, `Boundary Jump Cost`, `moving average` 3 *timestamp*, segmen stabil `15,0s-44,5s`, `DMDD` vs `DEAM`).
- [ ] **Audit rasio kebaruan:** jalankan skrip cek `.bib`/`.bbl` (`0` *orphan*, `0` *missing*, `2022-2026` tetap `>= 50%`).
- [ ] **Kompilasi & inspeksi `thesis.pdf`:** jalankan `xelatex -> bibtex -> xelatex -> xelatex`; cek `thesis.log` (pastikan tidak ada error baru, catat sumber `LaTeX Warning: There were undefined references.`, pantau `Overfull/Underfull` di `2.1`); inspeksi visual halaman `2.1` (margin UNESCO `15,5 x 23 cm`, persamaan, dan tabel baru bila ada).
- **Exit Gate Fase 5:** `thesis.pdf` terkompilasi tanpa error dan seluruh sitasi di `2.1` terpetakan nomor IEEE dengan benar.

### Fase 6 - Review Mandiri Mahasiswa, Sinkronisasi Vault & Handoff `Padat-3B` *(15 menit)*

- [ ] **Checkpoint mahasiswa:** baca ulang cepat `2.1` untuk memastikan seluruh argumen dikuasai untuk tanya jawab Sempro dan sesuai gaya penulisan sendiri.
- [ ] **Sinkronisasi catatan/todolist:**
  - Ubah `completed: true` pada berkas kalender ini (`Padat-3A`) dan centang `P3-A` di [[Sprint-2-Bab2-Baseline]].
  - Catat *technical debt* di luar `2.1` ke handoff **`Padat-3B`**: bersihkan kata `"krusial"` di `fig:kerangka-pemikiran` (`chapter-2.tex:123`), cek sinkronisasi Tabel `2.1` terhadap revisi `2.1.6`, bersihkan placeholder `thesis.equ`, koreksi catatan lama (`19-Sun2025`, `11-Daikoku2022`, `Spreadsheet-Studi-Literatur.md`), serta unduh ulang `40_UU-27-2022` dari JDIH.
- [ ] **Git checkpoint:** periksa `git status` dan commit bersih perubahan `chapter-2.tex` (+ `thesis.pdf` bila sudah final).
- **Exit Gate Fase 6:** `Padat-3A` tuntas bersih dan siap masuk ke [[2026-12-30 [TA S2] Padat-3B - Sintesis Kritis Tabel 2.1 & Kerangka Pemikiran Bab II]].
