---
id: cvjkdp0rivtl024qfql8ab2fio
title: "[TA S2] Padat-3B - Sintesis Kritis Tabel 2.1 & Kerangka Pemikiran Bab II"
allDay: false
date: 2026-12-30
startTime: "13:30"
endTime: "15:30"
type: single
completed: false
gcal_summary: "[TA S2] Padat-3B: Sintesis Kritis Tabel 2.1 & Kerangka Pemikiran Bab II"
---

# [TA S2] Padat-3B: Sintesis Kritis Tabel 2.1 & Kerangka Pemikiran Bab II

- **Tanggal Jadwal:** `2026-12-30` | **Jam Asli:** `13:30 - 15:30 WIB` *(slot terlewat; dikemas ulang sebagai 1 blok kerja padat ~120 menit / 2 jam setelah `Padat-3A`)*
- **Tautan Sprint:** [[Sprint-2-Bab2-Baseline]] | [[Kalender-Blok-Semester-8]] | [[Roadmap-Sempro]] | [[2026-12-30 [TA S2] Padat-3A - Rombak Bab II Bagian 2.1 (Landasan Teori)]] | [[Matriks-Sintesis]] | [[02-Bank-Pertanyaan-Dosen]]
- **Google Event ID:** `cvjkdp0rivtl024qfql8ab2fio`
- **Status Eksekusi:** **PLANNED (belum dieksekusi)** | **Berkas Target:** `proposal-penelitian-andryano-123140205/chapters/chapter-2.tex` (`L52-L138`: Subbab `2.2`, `Tabel 2.1`, Subbab `2.2.1`, dan Subbab `2.3` / `fig:kerangka-pemikiran`; commit acuan: `3260e3e`)

## Catatan / Deliverable
Pertajam narasi komparatif per klaster masalah menuju 3 lapis gap riset (bukan mengulang tabel), lalu cek diagram TikZ `fig:kerangka-pemikiran` agar pas margin UNESCO. (Pengganti slot bimbingan libur.)

---

## 1. GOALS yang Ingin Dicapai

1. **`Tabel 2.1` akurat, konsisten lintas bab, dan jujur urutan serta statusnya:** urutan baris benar-benar selaras dengan kalimat pengantar `L55` (dikelompokkan per klaster masalah atau kronologis rapi), label istilah & angka sinkron dengan `chapter-1.tex`, `chapter-3.tex`, dan PDF `_ringkasan` teraudit, serta baris `Penelitian Ini (2026)` jelas berstatus *target operasional awal* (bukan hasil yang sudah tercapai).
2. **Subbab `2.2.1 Sintesis Kesenjangan Riset` menjadi argumen sintesis per klaster, bukan pengulangan tabel atau ringkasan 5 paper:** seluruh `20` studi di `Tabel 2.1` terpetakan ke **3 klaster masalah**, mengerucut rapi ke **3 lapis *gap riset***, memisahkan tegas angka **EDA lokal DEAM** (`18,76%`) dari temuan Aljanaki et al. (2017), dan memuat satu kalimat *research gap* eksplisit selaras Bab I.
3. **Diagram TikZ `fig:kerangka-pemikiran` (`2.3`) rapi pada margin UNESCO (`15,5 x 23 cm`) dan bebas diksi slop/overclaim:** kata `"krusial"` di `L123` diganti, batas domain `belaref2026datadriven` diperjelas, tautan evaluasi ganda sinkron dengan `chapter-3.tex`, serta pembagian halaman `21-22` seimbang dan lolos inspeksi visual PDF.
4. **Bebas salah atribusi istilah metrik & kategori statistik:** membedakan **`Linearity Smoothness`** ($|\rho|$ milik Gaur) vs **`Boundary Smoothness`** ($\mathcal{S}$ penelitian ini), menyelaraskan kategori **`Cohen's Kappa = 0,29`** menjadi **cukup/*fair*** (`0,21-0,40`, bukan moderat), dan menghindari pencampuran istilah **`MOS`** `thome2022musical` (`7,8/10`) dengan MOS Likert `1-5` studi pengguna.
5. **Kepatuhan format UNESCO, sitasi & etika akademik ITERA:**
   - Lebar `Tabel 2.1` dan `fig:kerangka-pemikiran` muat aman di `\textwidth = 11,00 cm` (`inner=2,5 cm`, `outer=2,0 cm`) dan `\textheight = 19,00 cm` (`top=2,0 cm`, `bottom=2,0 cm`), tanpa `Overfull \hbox` baru.
   - Bahasa Indonesia baku (EYD V), parafrasa kritis (Turnitin `<= 25%`, kutipan langsung `<= 10%`), bebas diksi absolut/slop (`krusial`, `belum pernah`, dll.), dan rasio kebaruan `references.bib` tetap aman (`64` entri aktif; `2022-2026`: `33/64 = 51,6%`, `2024-2026`: `22/64 = 34,4%`).
   - Mahasiswa meninjau substansi 3 klaster dan diagram untuk kesiapan tanya jawab Sempro (AI Tingkat 2-3).
6. **Exit gate `Padat-3B` tuntas & siap handoff ke `Padat-4` (Bab III):** `chapter-2.tex` utuh (`2.1-2.3`), `thesis.pdf` terkompilasi bersih, status `Padat-3B` (`P3-B`) siap ditandai selesai, dan sisa *technical debt* non-Bab II diserahkan jelas ke `P4` / `P6-A`.

---

## 2. Brief Singkat Plan

### Diagnosis Kondisi Saat Ini (`chapter-2.tex` `L52-L138`, commit `3260e3e`)

Pada `thesis.pdf` (`73` halaman), Bagian `2.2` mulai di hal. `16`, `Tabel 2.1` menempati hal. `17-20` (`21` baris data: `20` studi + `Penelitian Ini (2026)`), `2.2.1` mulai di hal. `21`, dan `2.3` terbelah antara pengantar di hal. `21` dan `Gambar 2.1` seorang diri di hal. `22`.

| Komponen (`chapter-2.tex`) | Ukuran & Sitasi Saat Ini | Temuan Audit Teknis & Substansi |
| :--- | :---: | :--- |
| **Pengantar `2.2` (`L55`)** | 1 paragraf | Mengklaim urutan *"kronologis dan tematik"*, tetapi urutan aktual melompat (`2011 -> 2017 -> 2018 -> 2023 -> 2024 -> 2022 -> 2023 -> 2022 -> 2026 -> 2025 -> 2026 -> 2025 -> 2026 -> 2024 -> 2025`). Belum menjelaskan kriteria pemilihan `20` studi dari `64` referensi. |
| **`Tabel 2.1` (`L57-L96`)** | `20` studi (`17/20 = 85,0%` `2022-2026`; `12/20 = 60,0%` `2024-2026`) | Lebar aktual `~10,957 cm` vs `\textwidth = 11,00 cm` (**sisa ruang `~0,043 cm`**, sangat tipis). **4 studi** belum ada di `2.1` saat ini (`aljanaki2017developing`, `bontempelli2022flowmoods`, `cardoso2011moodetector`, `tomasi2023automatic` — dijadwalkan masuk saat `Padat-3A`). **6 ketidakkonsistenan sel** (rincian di bawah). |
| **`2.2.1 Sintesis Gap` (`L99-L104`)** | `~143` kata, `5` sitasi | Terlalu tipis. **15 dari 20 studi `Tabel 2.1` belum disintesis**. Belum ada pengelompokan klaster. Angka **EDA lokal DEAM (`18,76%`)** rawan terbaca milik `aljanaki2017developing`. Memuat frasa absolut `"belum pernah diadaptasi"` (`L102`). Kalimat *gap* satu kalimat resmi belum tampil utuh. |
| **`2.3` & `fig:kerangka-pemikiran` (`L106-L138`)** | `~254` kata, `0` sitasi | Lebar kotak TikZ `~10,432 cm` vs `11,00 cm` (aman, headroom `~0,568 cm`). **Kata slop `"krusial"`** di `L123`. Batas domain `belaref2026datadriven` (teks/wicara, non-musik) belum tertulis di `L124`. Diksi `"mengonfirmasi"` (`L109`) terlalu final untuk proposal. Kotak `eval` (`L126`) belum memuat `Cronbach's Alpha` dan `Spearman` (Bab `3.6.5`). Gambar terlempar sendiri ke hal. `22`. |

### 6 Ketidakkonsistenan Spesifik pada `Tabel 2.1` yang Wajib Dibereskan

| Baris | Citekey / Label | Kondisi Saat Ini | Perbaikan Terarah |
| :---: | :--- | :--- | :--- |
| `L78` | `gaur2024smooth` | Hanya menulis `Smoothness Index` (`S`) dan menyebut *"artefak rute buatan"*. | Tegaskan metrik Gaur adalah **`Linearity Smoothness` (`|\rho|`)** (berbeda dari **`Boundary Smoothness` $\mathcal{S}$** pada Bab III) dan ubah frasa ke bahasa terukur (*dominasi rute diagonal / keterbatasan rute buatan*). |
| `L81` | `thome2022musical` | Menulis `"skor MOS 7,8/10"`. | Ubah ke `"skor kemiripan perseptual rata-rata 7,8/10"` (selaras `Ringkasan_12_Thome2022.pdf` dan `2.1.5`) agar tidak rancu dengan MOS Likert `1-5` studi pengguna. |
| `L82` | `daikoku2022agreement` | Menulis `"moderat/wajar (rerata Kappa = 0,29)"`. | Hapus `"moderat/"`; selaraskan dengan diff `chapter-1.tex:19` (**cukup/*fair***, rentang `0,21-0,40`; moderat dimulai `0,41-0,60`). |
| `L87-L88` | `zhang2025personalized`, `wilkins2025controllable` | Singkatan **`PDMER`** & **`Inst. J@1`** tanpa kepanjangan; ejaan `mood arc` vs `mood-arc` tidak seragam. | Beri kepanjangan ringkas atau jelaskan singkat (`PDMER` / `Instrument J@1` setelah cek `Ringkasan_45_Wilkins2025.pdf`), seragamkan tanda hubung `\textit{mood-arc}`. |
| `L94` | `Penelitian Ini (2026)` | Kolom Hasil Utama berbunyi *"reduksi $\mathcal{S} \ge 15\%$ dan validasi persepsi manusia ($p < 0{,}05$)"* tanpa penanda rencana. | Tambahkan penanda **`(target operasional awal)`** agar tegas sebagai hipotesis yang diuji pada TA 2, bukan hasil eksperimen final. |
| `L74` | `cardoso2011moodetector` *(opsional)* | Belum memuat metrik regresi historis. | Pertimbangkan ringkas $R^2$ *Arousal* `63%`, *Valence* `35,6%`, *mood tracking* `56,3%` (`Ringkasan_16_Cardoso2011.pdf`) tanpa memperpanjang tinggi baris berlebih. |

### Prasyarat, Batas Ruang Lingkup & Handoff dari `Padat-3A`

- **Prasyarat eksekusi:** selesaikan dulu **`Padat-3A`** (`chapter-2.tex` `L1-L51`, status saat ini masih *PLANNED*) atau pastikan sinkronisasi silang selesai sebelum menandai `Padat-3B` tuntas—khususnya agar `4` sitasi `Tabel 2.1` yang belum ada di `2.1` sudah masuk ke `2.1`. Periksa pula *uncommitted diff* `chapters/chapter-1.tex` (`+3/-3` baris).
- **Masuk `Padat-3B` (terima handoff `Padat-3A`):** `chapter-2.tex` `L52-L138` (`2.2`, `Tabel 2.1`, `2.2.1`, `2.3`, dan kata `"krusial"` di `L123`), verifikasi sinkronisasi `Tabel 2.1` terhadap revisi `2.1.6`, verifikasi kompilasi + inspeksi visual hal. `16-22` `thesis.pdf`, serta sinkronisasi status `Padat-3B` / `P3-B`.
- **Di luar `Padat-3B` (tunda / pisahkan):**
  - Perombakan `chapter-2.tex` `L1-L51` (`Padat-3A`).
  - Penambahan baris baru massal ke `Tabel 2.1` dari `16` sitasi `2.1` lainnya (cukup dokumentasikan kriteria inklusi `20` studi di `L55` agar tabel tidak melebar melampaui 4 halaman).
  - Pembersihan berkas sisa template `thesis.equ` (`Rumus 2.1-2.4`; tidak di-`\input` di `thesis.tex`) $\rightarrow$ `P6-A`.
  - Koreksi catatan lama vault (`19-Sun2025-HuBERT-Music-Mood.md`, `11-Daikoku2022-Human-Automated-Similarity.md`, `Spreadsheet-Studi-Literatur.md`) $\rightarrow$ sesi sinkronisasi vault terpisah.
  - Unduh ulang PDF `40_UU-27-2022` (`wrong_source_pdf`, berisi Perka Bakamla tentang cuti personel) dari JDIH $\rightarrow$ tindakan manual mahasiswa sebelum `P6-A` / H-1 Bimbingan #2.

---

## 3. Peta Alur Eksekusi (~120 Menit)

```mermaid
flowchart TD
    F1["Fase 1: Audit Prasyarat &<br/>Kunci Klaster 20 Studi (15 mnt)"] --> F2["Fase 2: Rapikan Urutan &<br/>Perbaikan Tabel 2.1 (25 mnt)"]
    F2 --> F3["Fase 3: Tulis Ulang 2.2.1<br/>Sintesis 3 Klaster -> 3 Lapis Gap (30 mnt)"]
    F3 --> F4["Fase 4: Poles 2.3 & Diagram<br/>TikZ fig:kerangka-pemikiran (20 mnt)"]
    F4 --> F5["Fase 5: Audit Diksi, Lebar UNESCO,<br/>Kompilasi & Visual Check (20 mnt)"]
    F5 --> F6["Fase 6: Review Mandiri, Sync Vault<br/>& Handoff Padat-4 (10 mnt)"]
```

---

## 4. Rincian Pengerjaan Fase per Fase

### Fase 1 - Audit Prasyarat, Sinkronisasi `Padat-3A` & Penguncian 3 Klaster *(15 menit)*

- [ ] **Cek status `Padat-3A` & `chapter-1.tex`:** pastikan apakah perubahan `L1-L51` (`Padat-3A`) sudah di-apply dan `M chapters/chapter-1.tex` sudah sesuai keputusan akhir `Padat-2A` (khususnya `Kappa = 0,29` *fair* dan target `15%`).
- [ ] **Verifikasi cepat detail singkatan & angka `Tabel 2.1` terhadap `_ringkasan/`:** cek `Ringkasan_45_Wilkins2025.pdf` (`Inst. J@1`), `Ringkasan_47_Zhang2025.pdf` (`PDMER`, PCC/CCC DEAM), `Ringkasan_48_Dai2026.pdf` ($R^2$ MER60), `Ringkasan_51_Delcluze2025.pdf` (`45%` vs `27%`), dan `Ringkasan_16_Cardoso2011.pdf` (`R^2`).
- [ ] **Kunci pemetaan seluruh `20` studi `Tabel 2.1` ke 3 klaster masalah:**
  - **Klaster A — Playlist, Rekomendasi & Pendekatan Statis/Non-Trajektori (`11` studi):** `cardoso2011moodetector`, `delbouys2018mood`, `bontempelli2022flowmoods`, `tomasi2023automatic`, `gaur2023mooddynamic`, `gaur2024smooth`, `wilkins2025controllable`, `zeng2026moodaware`, `tran2025beyond`, `delcluze2025text2playlist`, `deldjoo2024content`.
  - **Klaster B — Pemodelan & Audit Afektif Kontinu/Temporal (`5` studi):** `aljanaki2017developing`, `belaref2026datadriven`, `wen2026leakage`, `zhang2025personalized`, `dai2026predicting`.
  - **Klaster C — Transisi Halus, Koherensi Urutan & Kesenjangan Evaluasi Perseptual (`4` studi):** `wang2025remast`, `schweiger2025impact`, `thome2022musical`, `daikoku2022agreement` *(dengan catatan pembanding lintas budaya `lee2021crosscultural` dari `2.1.5`)*.
- **Deliverable:** daftar klaster terkunci (`11 + 5 + 4 = 20` studi) dan cek fakta singkatan `Tabel 2.1`.
- **Exit Gate Fase 1:** nol studi di `Tabel 2.1` yang tertinggal di luar klaster dan nol konflik angka dengan `_ringkasan/`.

### Fase 2 - Perbaikan Pengantar `2.2` & `Tabel 2.1` (`L52-L96`) *(25 menit)*

**Target berkas:** `proposal-penelitian-andryano-123140205/chapters/chapter-2.tex`

- [ ] **Perjelas pengantar `2.2` (`L55`):** tulis kriteria inklusi `20` penelitian pembanding (mencakup baseline/korpus klasik, studi industri, serta perkembangan `2022-2026`) dan nyatakan pola pengelompokan **secara tematik per 3 klaster masalah (kronologis di dalam tiap klaster)**.
- [ ] **Urutkan ulang baris `L74-L93` sesuai Klaster A → B → C (kronologis di dalam klaster)**, tetap tutup dengan `Penelitian Ini (2026)` di baris akhir (`L94`). *(Opsi ringan: gunakan sub-baris header klaster berlatar halus `\multicolumn{4}{|l|}{...}` jika tinggi tabel tetap muat 4 halaman tanpa memecah baris janggal.)*
- [ ] **Terapkan 6 perbaikan sel `Tabel 2.1`:**
  - `gaur2024smooth`: bedakan `Linearity Smoothness` (`|\rho|`) vs `Boundary Smoothness` ($\mathcal{S}$); haluskan *"artefak rute buatan"*.
  - `thome2022musical`: ganti `MOS` $\rightarrow$ `skor kemiripan perseptual rata-rata 7,8/10`.
  - `daikoku2022agreement`: ubah `moderat/wajar` $\rightarrow$ `cukup (fair, 0,21--0,40)`.
  - `zhang2025personalized` & `wilkins2025controllable`: lengkapi/perjelas `PDMER` dan `Inst. J@1`; seragamkan `\textit{mood-arc}` di seluruh sel.
  - `Penelitian Ini (2026)`: tandai `(target operasional awal)` pada reduksi $\mathcal{S} \ge 15\%$ dan $p < 0{,}05$.
  - `cardoso2011moodetector` *(opsional bila lebar/tinggi masih longgar)*: sisipkan angka $R^2$ ringkas.
- [ ] **Pertahankan geometri aman `Tabel 2.1`:** jangan menambah lebar `p{1.9cm}..p{2.5cm}` maupun `\tabcolsep` (total saat ini `~10,957 cm` dari `11,00 cm`!).
- **Exit Gate Fase 2:** urutan baris sesuai narasi `L55`, semua 6 koreksi diterapkan, dan tidak ada `Overfull \hbox` baru.

### Fase 3 - Penulisan Ulang `2.2.1 Sintesis Kesenjangan Riset` (`L99-L104`) *(30 menit)*

**Target berkas:** `proposal-penelitian-andryano-123140205/chapters/chapter-2.tex`

- [ ] **Tulis ulang `2.2.1` menjadi sintesis komparatif 4-5 paragraf padat (`~400-550` kata; naik dari `143` kata) — tanpa mengulang angka baris per baris dari tabel:**
  1. **Paragraf Klaster A (Pendekatan Statis, Tag, & Sekuens Non-Trajektori):** bandingkan keterbatasan struktural DMDD/`gaur2023mooddynamic`/`gaur2024smooth` terhadap evolusi `cardoso2011moodetector`, `bontempelli2022flowmoods`, `tomasi2023automatic`, hingga generasi `2024-2026` (`deldjoo2024content`, `wilkins2025controllable`, `zeng2026moodaware`, `tran2025beyond`, `delcluze2025text2playlist`). Soroti kesamaan akar masalah: belum memanfaatkan kurva kontinu `2 Hz` internal dan belum mengendalikan batas *outro-intro*.
  2. **Paragraf Klaster B (Kemajuan Pemodelan & Audit Temporal):** sintesiskan `aljanaki2017developing`, `belaref2026datadriven` (dengan batas domain teks/wicara), `wen2026leakage` (audit *full-song encoding* & *song-disjoint split*), `zhang2025personalized`, dan `dai2026predicting`. Tekankan bahwa sinyal kontinu & protokol anti-kebocoran sudah tersedia, tetapi berhenti di tahap prediksi/audit.
  3. **Paragraf Klaster C (Transisi Halus & Validasi Perseptual):** hubungkan `wang2025remast` (terbatas MIDI generatif), `schweiger2025impact` (analitis retrospektif MPD tanpa *skip rate*), `thome2022musical`, dan `daikoku2022agreement` (dengan rujukan singkat pembanding `lee2021crosscultural` dari `2.1.5`). Perbaiki `"belum pernah diadaptasi"` $\rightarrow$ `"belum diuji/diadaptasi pada kurasi rekaman audio utuh"`.
  4. **Paragraf 3 Lapis Gap Riset & Kalimat Gap Eksplisit:** tarik ketiga klaster ke **Lapis 1 (teoretis & desain baseline)** — pisahkan jelas angka **EDA lokal mandiri pada korpus DEAM** (`18,76%` = `338/1.802` klip berpindah kuadran, $\Delta = 0{,}1261$, rentang *Arousal* maks. `0,5950`) dari sitasi `aljanaki2017developing` — **Lapis 2 (metodologis & evaluasi)**, dan **Lapis 3 (posisi kebaruan)**. Akhiri dengan satu kalimat *gap riset* tegas yang selaras dengan `chapter-1.tex:21`.
- [ ] **Opsional (cek kepadatan halaman):** pertimbangkan 1 tabel/matriks *gap* mini `3 × 4` (tanda `✓`/`✗` lintas dimensi: *Dinamis 2 Hz*, *Kontrol Outro-Intro*, *Audio Utuh*, *Validasi Manusia*) hanya jika muat rapi tanpa merusak halaman `21-22`.
- **Exit Gate Fase 3:** seluruh `20` sitasi `Tabel 2.1` terintegrasi dalam sintesis `2.2.1`, nol pengulangan isi mentah tabel, angka EDA lokal terlabeli jelas, dan kalimat *gap* satu kalimat hadir utuh.

### Fase 4 - Poles `2.3 Kerangka Pemikiran` & Diagram TikZ `fig:kerangka-pemikiran` (`L106-L138`) *(20 menit)*

**Target berkas:** `proposal-penelitian-andryano-123140205/chapters/chapter-2.tex`

- [ ] **Perhalus paragraf pengantar `2.3` (`L109`):** ganti `"mengonfirmasi"` $\rightarrow$ `"mengevaluasi"` / `"menguji"` (selaras status proposal sebelum eksperimen penuh TA 2).
- [ ] **Bersihkan & selaraskan isi ke-6 kotak TikZ (`L122-L127`):**
  - `masalah` (`L122`): tegas sebut *keterbatasan dataset DMDD statis* sebagai akar *The Boundary Jump Problem*.
  - `bukti` (`L123`): **hapus kata slop `"krusial"`** (handoff `Padat-3A`); ganti dengan rumusan presisi temuan `schweiger2025impact` (*"koherensi urutan dipengaruhi karakteristik daftar putar pada MPD Spotify"*); beri label **`EDA lokal DEAM:`** di depan `18,76%`; perjelas `r < 0,2` adalah korelasi otomatis vs manusia.
  - `teori` (`L124`): tambahkan keterangan batas domain **`(domain teks/wicara)`** pada klaim `belaref2026datadriven` (`75%`, $\Delta\theta < 30^\circ$, *Task 2*), agar tidak dikritik penguji.
  - `solusi` (`L125`): selaraskan penamaan tahap dengan Bab `3.3` (`Tahap 1: KNN Waypoint Retrieval`; `Tahap 2: Dynamic Trajectory Alignment Reranker` + penalti `Boundary Jump Cost`).
  - `eval` (`L126`): lengkapi `Cronbach's Alpha` ($\alpha \ge 0{,}70$) dan korelasi peringkat `Spearman` agar sinkron penuh dengan Bab `1.3` (Tujuan #3) dan Bab `3.6.5`.
  - `luaran` (`L127`): jaga kalimat tetap lugas dan realistis sebagai *target luaran*.
- [ ] **Uji estetika & tata letak UNESCO (`15,5 x 23 cm`):**
  - Gunakan label awal tebal (`\textbf{...}:`) pada setiap kotak agar bisa dipindai penguji dalam beberapa detik.
  - Pastikan lebar kotak tetap aman di bawah `11,00 cm` (`text width=10.2cm`, total `~10,432 cm`, headroom `~0,568 cm`).
  - Atur `node distance` dan teks agar **pengantar `2.3` + `Gambar 2.1` sebisa mungkin menyatu pada halaman `22`** (hindari `2.3` terpotong di bawah hal. `21` dan halaman `22` hanya berisi diagram tanpa konteks) — atau sesuaikan `\clearpage` bila `2.2.1` pas mengisi penuh hal. `21`.
- **Exit Gate Fase 4:** nol kata slop di `fig:kerangka-pemikiran`, seluruh klaim lintas bab konsisten, dan tata letak hal. `21-22` proporsional.

### Fase 5 - Audit Diksi, Rasio Pustaka, Kompilasi & Inspeksi Visual PDF *(20 menit)*

- [ ] **Audit diksi anti-slop (`PANDUAN-GAYA-BAHASA-PENELITI.md`):** jalankan pencarian kata terlarang (`selalu`, `pasti`, `mutlak`, `menjamin`, `krusial`, `lanskap`, `menyoroti`, `menyelami`, `belum pernah`, `resiko`, `praktek`, `sekedar`, `merubah`, `analisa`, `metoda`, `hipotesa`) di seluruh `chapter-2.tex`.
- [ ] **Audit konsistensi `Tabel 2.1` vs `2.1` & `Bab I/III`:** jalankan skrip Python untuk memastikan:
  - Semua `20` sitasi `Tabel 2.1` tampil di `2.2.1` dan sudah terpetakan ke `2.1` (pasca `Padat-3A`).
  - `thesis.bbl` tetap `64` entri aktif (`0` *orphan*, `0` *missing*), rasio `2022-2026` tetap `>= 50%` (`33/64 = 51,6%`).
  - Istilah `Linearity Smoothness` vs `Boundary Smoothness`, `mood-arc`, `outro-intro`, dan koma desimal `0{,}xx` konsisten di Bab I-III.
- [ ] **Kompilasi penuh LaTeX:** jalankan `xelatex -> bibtex -> xelatex -> xelatex` di `proposal-penelitian-andryano-123140205/`.
- [ ] **Cek `thesis.log` & `thesis.pdf` hal. `16-22`:**
  - Pastikan `0` error LaTeX, `0` `Overfull \hbox` di `chapter-2.tex`, serta seluruh label `tab:2.1`, `fig:kerangka-pemikiran`, dan `eq:remast-fusion` terdefinisi benar (telusuri pula sumber `LaTeX Warning: There were undefined references.` di `thesis.log` — catat untuk `P6-A` jika berasal dari luar Bab II).
  - Render halaman `17-22` `thesis.pdf` ke PNG / tinjau visual langsung: pastikan header lanjutan `Tabel 2.1`, border vertikal, `Sumber:` di hal. `20`, teks `2.2.1` di hal. `21`, dan `Gambar 2.1` di hal. `22` rapi dan tidak memotong margin UNESCO `15,5 x 23 cm`.
- **Exit Gate Fase 5:** `thesis.pdf` terkompilasi bersih, inspeksi visual hal. `16-22` lulus, dan metrik sitasi aman.

### Fase 6 - Review Mandiri Mahasiswa, Sinkronisasi Vault & Handoff `Padat-4` *(10 menit)*

- [ ] **Checkpoint mahasiswa:** baca cepat `2.2.1` dan `Gambar 2.1` sambil melatih jawaban atas 3 pertanyaan penguji khas: *(1) Mengapa `20` studi ini dipilih? (2) Apa bedanya pendekatan kita dari `REMAST` & `Zeng 2026`? (3) Mengapa `Linearity Smoothness` Gaur tidak dipakai sebagai metrik utama?*
- [ ] **Sinkronisasi catatan/todolist:**
  - Ubah `completed: true` pada berkas kalender ini (`Padat-3B`) dan centang **`P3-B`** di [[Sprint-2-Bab2-Baseline]].
  - Serahkan daftar non-Bab II ke tugas berikutnya:
    - **`Padat-4` (`2026-12-31`):** poles `chapter-3.tex` dan pastikan konsistensi nama metrik (`Boundary Smoothness` vs `Linearity Smoothness`, `target operasional awal 15%`, dan `Cronbach/Spearman`).
    - **`P6-A` (`2027-01-02`):** bersihkan `thesis.equ` sisa template, audit penyebab `undefined references` di luar Bab II bila masih muncul, dan unduh ulang `40_UU-27-2022` dari JDIH.
    - **Batch sinkronisasi vault:** perbarui catatan lama `19-Sun2025-HuBERT-Music-Mood.md`, `11-Daikoku2022-Human-Automated-Similarity.md`, dan `Spreadsheet-Studi-Literatur.md`.
- [ ] **Git checkpoint:** periksa `git status` dan commit bersih perubahan `chapter-2.tex` (+ `thesis.pdf` final) di `proposal-penelitian-andryano-123140205/`.
- **Exit Gate Final:** `Padat-3B` tuntas, Bab II (`2.1-2.3`) utuh dan tervalidasi, serta siap lanjut ke [[2026-12-31 [TA S2] Padat-4 (Ringan) - Rombak & Poles Bab III (chapter-3.tex)]].
