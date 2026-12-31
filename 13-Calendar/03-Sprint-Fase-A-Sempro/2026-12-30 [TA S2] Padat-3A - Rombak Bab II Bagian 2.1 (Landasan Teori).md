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

- **Tanggal Jadwal:** `2026-12-30` *(tertunggak; direvisi ulang 2027-01-01 WIB mengikuti log 30–31 Des 2026)* | **Jam Asli:** `08:30 - 11:00 WIB` *(dikemas ulang sebagai 1 blok kerja padat ~160 menit / ±2,7 jam)*
- **Tautan Sprint:** [[Sprint-2-Bab2-Baseline]] | [[Kalender-Blok-Semester-8]] | [[Roadmap-Sempro]] | [[QA-Simulasi-Sidang-Bab-1]] | [[BRIEF-2026-12-30-03-perbaikan-bab1-dan-sinkronisasi-bab2-bab3]] | [[PLAN-2026-12-31-01-sinkronisasi-referensi-dan-sps]] | [[PLAN-2026-12-31-02-perbaikan-sedang-bab1-qa-sidang]] | [[BRIEF-2026-12-31-01-perbaikan-sedang-bab1-qa-sidang]] | [[Matriks-Sintesis]] | [[02-Bank-Pertanyaan-Dosen]]
- **Google Event ID:** `j8mi52lqrcm26m6gnoqlnfe0hc`
- **Status Eksekusi:** **PLANNED — SIAP EKSEKUSI PASCA PUSH/PULL LAPTOP** | **Berkas Target:** `proposal-penelitian-andryano-123140205/chapters/chapter-2.tex` (Subbab `2.1.1-2.1.6`; commit acuan terbaru menurut log: **`42475a8`** setelah *checkpoint* `0272a0f`; *remote* `origin/TA-123140205-Latex` per `2027-01-01 03:05 WIB` masih di **`871f0d1`**)

## Catatan / Deliverable
Perdalam Russell + revalidasi modern (dengan batas domain jelas), dinamika temporal + audit kebocoran, fitur Librosa vs MERT/HuBERT (termasuk `panda2023audio`), inersia transisi REMAST, dasar psikoakustik & protokol *Blind A/B* (pakai rujukan `batch_10` terbaru, selaras Bab III `3.6.3-3.6.5`), serta alur *mood-arc* + alasan/batas KNN (`halder2024enhancing`) + definisi *Boundary Jump*. Seluruhnya wajib mengikuti **glosarium 8 istilah baku** dan **5 aturan audit `-nya`** dari [[QA-Simulasi-Sidang-Bab-1]].

---

## 1. GOALS yang Ingin Dicapai

1. **Alur teori `2.1.1-2.1.6` menjadi satu argumen utuh menuju `2.2` dan Bab III**, bukan ringkasan paper terpisah: *geometri emosi Russell (dan pembeda emosi/mood/afektif) -> dinamika temporal, proksi klip DEAM & risiko kebocoran -> pemilihan fitur audio & komparasi CPU vs model fondasi -> inersia transisi -> batas metrik otomatis & protokol uji persepsi pendengar -> evolusi playlist mood-arc, alasan KNN & definisi formal The Boundary Jump Problem*.
2. **Selaras penuh dengan `chapter-1.tex` terbaru (`0272a0f` + `42475a8`, QA Bab I 23/23 selesai):** angka EDA DEAM + catatan *near-axis*, nama resmi **model ke-3** (untuk `540` run), status rute **`Q1->Q2`** pada *Blind A/B*, label *target operasional awal* `15%`, dan **zero salah klaim `PyTorch`/`GPU`** (modul `proposed_trajectory/` murni NumPy/SciPy/Pandas di CPU).
3. **Selaras penuh dengan modernisasi pustaka 31 Des 2026 (`batch_10` + 2 buku penuh + `Biber 2.22`):** **zero** sisa 6 *citekey* klasik lama maupun *citekey* *stub* buku lama (`muller2021fundamentals`, `ricci2022recommender`); patuhi **batas atribusi** `ji2026assumption` (khusus audit data hilang, **bukan** sumber ambang `0,70`) dan `halder2024enhancing` (selektif: taksonomi & kompleksitas *brute-force* $O(nd)$).
4. **Akurat terhadap PDF sumber teraudit & bebas angka usang:** klaim angka mengacu ke [[Matriks-Sintesis]] / PDF `_BONGKAR` / `_ringkasan`, bukan catatan lama yang belum sinkron ([[19-Sun2025-HuBERT-Music-Mood]] dan [[11-Daikoku2022-Human-Automated-Similarity]]). Catatan: [[Spreadsheet-Studi-Literatur]] dan `40_UU-27-2022` **sudah disinkronkan/diperbaiki (`pass`)** pada 30–31 Des 2026.
5. **Rasio kebaruan pustaka terjaga aman (`Q4`):** tidak menurunkan rasio ganda di `references.bib` (`64` entri aktif; **Tabel 5.9 (`2022-2026`, min. 50%): `38/64 (59,4%, LULUS)`**; **Subbab 8.7 (`2024-2026`, min. 70%): `28/64 (43,8%, Q4)`**; **DOI: `55/64 (85,9%)`**).
6. **Kepatuhan kebahasaan, glosarium 8 istilah baku, & audit `-nya`:**
   - Satu konsep = satu istilah baku lintas Bab I–V (lihat tabel glosarium di [[QA-Simulasi-Sidang-Bab-1]]).
   - Lulus **5 aturan audit `-nya`** (`sifatnya`, `Sejalan dengannya`, `aslinya`, populasi angka eksplisit) dan hapus `di mana`, kata slop/absolut (`selalu`, `pasti`, `mutlak`, `menjamin`, `krusial`, `lanskap`, `menyoroti`, `menyelami`, `belum pernah`), serta ejaan non-baku.
   - Format UNESCO (`15,5 x 23 cm`, TNR 11 pt, spasi 1,5, koma desimal `0{,}xx`, `\textit{}` istilah asing, sitasi IEEE `\cite{}`), terkompilasi bersih via **`xelatex -> biber -> xelatex -> xelatex` (`Biber 2.22`)** (`0` error, `0` citation/reference undefined, `0` WARN/ERROR di `thesis.blg`).
7. **Exit gate `Padat-3A` tuntas & siap handoff ke `Padat-3B`:** revisi Bagian `2.1` selesai (termasuk **tabel Librosa vs MERT vs HuBERT** di `2.1.3` dan **ilustrasi hipotetis *Boundary Jump*** di `2.1.6`), todolist `Padat-3A` siap ditandai `completed: true`, dan handoff non-`2.1` diserahkan bersih ke `Padat-3B`.

---

## 2. Brief Singkat Plan

### Diagnosis Kondisi Saat Ini (Lokal `871f0d1` vs Log Terbaru `42475a8`)

Pada log terbaru [[BRIEF-2026-12-31-01-perbaikan-sedang-bab1-qa-sidang]], `thesis.pdf` kini **`78` halaman** (naik dari `73` halaman pada `3260e3e`) dan Bab I–III sudah melewati `f344de3`, `7c43d62`, `871f0d1`, `0272a0f`, serta **`42475a8`**. **Peringatan sinkronisasi:** pada pemeriksaan `2027-01-01 03:05 WIB`, branch remote `origin/TA-123140205-Latex` masih berhenti di **`871f0d1`** (commit 31 Des masih berada lokal di laptop). Nomor baris dan halaman `2.1` **wajib diverifikasi ulang** setelah repo lokal ter-sync ke `42475a8`.

| Subbab `2.1` | Fokus Pembenahan (Terintegrasi QA Bab I + `batch_10`) |
| :--- | :--- |
| **`2.1.1` Russell & Revalidasi** | Tetapkan **pembeda *emosi* vs *mood* vs *afektif*** sejak awal; jelaskan konteks **`Task 1` & `Task 2`**, 8 emosi primer, indikator *zero cyclic mismatches*, dan **batas domain non-musik** `belaref2026datadriven` (wicara/teks LLM); perbaiki `sifatnya` (`L13` versi `871f0d1`); tunda detail MERT ke `2.1.3`; jembatan ke `2.1.2`. |
| **`2.1.2` Dinamika Temporal, Proksi DEAM & Kebocoran** | Tegaskan **klip 45 detik DEAM (`15,0-44,5 s`) sebagai proksi lagu** (`15,0-17,5 s` dan `42,0-44,5 s` proksi *intro/outro*); tambahkan substansi audit `wen2026leakage` (*full-song encoding* `0,350-0,445`, *song-disjoint split*, CCC *response gap* `2 s`), protokol `15 s` awal DEAM (`aljanaki2017developing`, `soleymani20131000songs`), dan rasional *moving average* `1,5 s` vs *reaction lag* `1-3 s` (`mariooryad2015correcting`). |
| **`2.1.3` Fitur Librosa vs MERT/HuBERT & Survei Panda** | Ganti `muller2021fundamentals` -> **`muller2015fundamentals`** (`64_`); tambah primer `mcfee2015librosa` dan **`panda2023audio`** (`53_`: 85 deskriptor, ketimpangan *tone color* `29,4%` vs *texture* `3,5%` / *form* `4,7%` / *expressivity* `7,1%`, stagnasi MIREX `69,8%`, sulitnya Q3 vs Q4; catat status lokal *Early Access* 2020 & eksklusi *deep learning*/*librosa*); **pertahankan tabel komparasi Librosa vs MERT vs HuBERT** (jelaskan *explainability*, latensi/CPU `NumPy/SciPy/Pandas` vs beban model fondasi, domain latih); pakai fakta terverifikasi `sun2025feature`. |
| **`2.1.4` Transisi Halus & Inersia Afektif** | Hapus `"selalu"` (`L33` versi `871f0d1`) & audit `aslinya`; perkuat dengan `schweiger2025impact` dan `montecchio2020skipping` (**tarik angka riil dari `_ringkasan/`/`_BONGKAR`**, hindari klaim tanpa angka atau *skip rate* fiktif); definisikan semua variabel `eq:remast-fusion`, tegaskan sifat ilustratif konseptual, dan bedakan MIDI generatif vs kurasi rekaman audio utuh. |
| **`2.1.5` Psikoakustik & Protokol Evaluasi Pengguna** | Ganti `ricci2022recommender` -> **`ricci2011recommender`** (`63_`); **hapus `di mana` (`L41`) dan `Sejalan dengannya` (`L43`)**; satukan `daikoku2022agreement` (`r < 0,2`, Kappa `0,29` *cukup/fair*) dengan pembanding `lee2021crosscultural` (`r = 0,49-0,63`); selaraskan dengan Bab `3.6.3-3.6.5` memakai sitasi `batch_10`: `itur2015bs1116`, **`ferrando2025likert`**, **`kwak2017central` + `aziz2025sample`**, **`peres2026effect`**, **`elmawazini2026spearman`**, dan **`ji2026assumption` (khusus audit data hilang, bukan ambang `0,70`)**; selaraskan *pilot* `N = 30` + MDES, **status rute `Q1->Q2`**, dan **analisis 2 tingkat Likert**. |
| **`2.1.6` Playlist *Mood-Arc*, Alasan KNN & *Boundary Jump*** | Urutkan evolusi `cardoso2011moodetector` -> `bontempelli2022flowmoods` -> `tomasi2023automatic` -> `gaur2023mooddynamic`/`gaur2024smooth`; tambahkan **landasan kelebihan/batas KNN** (`halder2024enhancing` selektif + `pedregosa2011scikit`, kompleksitas $O(nd)$, alasan dikunci *apple-to-apple*) dan **nama resmi model ke-3** sesuai Bab I; jelaskan akurat **`deldjoo2024content`** (55 studi hibrida CF+CB, cakupan utama `<=2020-2022`, **jangan implisikan memetakan `Text2Playlist` 2025**) dan **`wilkins2025controllable`** (*audio-only seed-to-target*, vektor statis); cantumkan angka EDA DEAM **persis sesuai `chapter-1.tex` commit `42475a8`** (+ populasi, *near-axis caveat*, dan proksi klip 45 detik); **pertahankan ilustrasi hipotetis *The Boundary Jump Problem*** (berlabel jelas hipotetis); seragamkan `\textit{mood-arc}`. |

### Peta Sitasi `batch_10` & Penggantian Klasik (Wajib Dipakai, Jangan Pakai Key Lama)

| Citekey Lama (Dihapus / Usang) | Citekey Baru (Aktif) | Peran Tepat di Bab II |
| :--- | :--- | :--- |
| `wilcoxon1945individual` | **`peres2026effect`** (`67_`) | Ukuran efek non-parametrik pendamping *Wilcoxon Signed-Rank* (`r`, `rc`, `PSdep`) di `2.1.5` |
| `likert1932technique` | **`ferrando2025likert`** (`68_`) | Panduan skala Likert `5-7` kategori berlabel verbal penuh & konstruk bipolar *mood* di `2.1.5` |
| `spearman1904proof` | **`elmawazini2026spearman`** (`69_`) | Korelasi peringkat Spearman + *bootstrap* 95% CI + cek *ties*/monotonisitas di `2.1.5` |
| `cronbach1951coefficient` | **`ji2026assumption`** (`71_`) | **Khusus audit data hilang / kelengkapan kuesioner**, **BUKAN** sumber ambang konvensi `0,70`! |
| `cover1967nearest` | **`halder2024enhancing`** (`70_`) | Taksonomi KNN, kompleksitas *brute-force* $O(nd)$, & sensitivitas `k` di `2.1.6` *(selektif + `pedregosa2011scikit`)* |
| `tukey1977exploratory` | **`lin2025tukey`** (`66_`) | Dipakai di Bab III (`3.2` *outlier clipping*), pastikan tidak muncul key lama di Bab II |
| `muller2021fundamentals` | **`muller2015fundamentals`** (`64_`) | Buku teks MIR edisi penuh di `2.1.3` |
| `ricci2022recommender` | **`ricci2011recommender`** (`63_`) | *Recommender Systems Handbook* edisi penuh di `2.1.5` |
| *(belum dipakai di `2.1.3`)* | **`panda2023audio`** (`53_`) | Survei 85 deskriptor audio MER di `2.1.3` *(catat PDF lokal Early Access 2020)* |
| *(pendamping CLT)* | **`kwak2017central`** (`54_`) + **`aziz2025sample`** (`52_`) | Batas aturan praktis `N >= 30` pada data ordinal miring di `2.1.5` |

### Batas Ruang Lingkup & Pagar Pengaman
- **Masuk `Padat-3A`:** `Fase 0` sinkronisasi Git/kontrak Bab I + `chapter-2.tex` Subbab `2.1.1-2.1.6` (termasuk tabel *Librosa vs MERT vs HuBERT* dan ilustrasi hipotetis *Boundary Jump*) + verifikasi `Biber 2.22` & sinkronisasi status todolist `Padat-3A`.
- **Di luar `Padat-3A` (serahkan ke `Padat-3B` / `P6-A` / batch vault):** `2.2`, `Tabel 2.1`, `2.2.1`, `2.3` / `fig:kerangka-pemikiran` (termasuk kata `"krusial"` dan label mentah `Task 2`), pembersihan `thesis.equ` sisa template, perbaikan catatan lama [[19-Sun2025-HuBERT-Music-Mood]] & [[11-Daikoku2022-Human-Automated-Similarity]], serta mirror opsional PDF `52_-71_` dan perapian nama `40_` di `proposal-.../referensi/`.
- **Jangan menambah entri `< 2022` baru** dan jangan mencantumkan klaim `GPU`/`PyTorch` untuk `proposed_trajectory/`.

---

## 3. Peta Alur Eksekusi (~160 Menit)

```mermaid
flowchart TD
    F0["Fase 0: Push/Pull Laptop<br/>& Kunci Kontrak Bab I (10 mnt)"] --> F1["Fase 1: Audit Sumber &<br/>Kunci Fakta batch_10 (25 mnt)"]
    F1 --> F2["Fase 2: Blueprint 2.1 + Tabel<br/>& Ilustrasi Hipotetis (20 mnt)"]
    F2 --> F3["Fase 3: Rewrite Batch A<br/>2.1.1 - 2.1.3 (35 mnt)"]
    F3 --> F4["Fase 4: Rewrite Batch B<br/>2.1.4 - 2.1.6 (35 mnt)"]
    F4 --> F5["Fase 5: Audit Istilah, -nya,<br/>& Compile Biber 2.22 (20 mnt)"]
    F5 --> F6["Fase 6: Review Mandiri,<br/>Sync Vault & Handoff 3B (15 mnt)"]
```

---

## 4. Rincian Pengerjaan Fase per Fase

### Fase 0 - Sinkronisasi Git & Penguncian Kontrak Bab I *(10 menit — WAJIB)*
- [ ] **Push commit 31 Des dari laptop** (`0272a0f`, `42475a8`, plus pembaruan `references.bib` `batch_10` & `muller2015`/`ricci2011`), lalu jalankan `git pull` di perangkat kerja ini dan pastikan `git log -n 5 --oneline` memuat **`42475a8`**.
- [ ] **Catat 4 nilai terkunci langsung dari `chapter-1.tex` & `chapter-3.tex` (`42475a8`):**
  1. Pilihan angka EDA DEAM final: `338/1.802 (18,76%) / Δ = 0,1261` (Opsi B + *near-axis* `62 klip / 3,44%`) **atau** `317/1.802 (17,59%) / Δ = 0,1155` (Opsi A `trajectory_extractor.py`).
  2. **Nama resmi model ke-3** yang masuk hitungan `540` run benchmark (`4 x 3 x 3 x 15`).
  3. **Status rute `Q1->Q2`** di *Blind A/B Listening Test* (dikecualikan pada 6 pasang demi durasi 15–20 mnt **atau** masuk 8 pasang).
  4. **Glosarium 8 istilah baku** yang terkunci di Bab I (`uji persepsi pendengar`, `trajektori dinamis mood`, pemisahan `emosi/mood/afektif`, `Boundary Jump Cost`/`CBJC`, `penelusuran kandidat KNN`, `klip 45 s sebagai proksi lagu`, `metrik komputasional objektif`, dan `model acuan (static-point matching)`).
- [ ] **Cek rentang baris & halaman aktual `2.1` pada `thesis.pdf` (`78` hal.)** sebelum menyunting.
- **Exit Gate Fase 0:** repo lokal sudah berada di `>= 42475a8`, tidak ada sisa *citekey* klasik lama di `references.bib`, dan 4 nilai kontrak Bab I tercatat rapi.

### Fase 1 - Audit Sumber & Penguncian Fakta Terverifikasi *(25 menit)*
- [ ] **Verifikasi silang titik rawan langsung dari `referensi/highlighted/_ringkasan/` dan PDF `_BONGKAR`:**
  - `19_Sun2025` (`sun2025feature`): selaraskan konflik [[Matriks-Sintesis]] (*unedited Article in Press*, dataset 5 kelas Kaggle, `p > 0,05`) vs catatan lama [[19-Sun2025-HuBERT-Music-Mood]] (`r = 0,742/0,518`).
  - `13_Daikoku2022` (`daikoku2022agreement`) & `31_Lee2021` (`lee2021crosscultural`): kunci `r < 0,2` (Kappa `0,29` *fair*) vs `r = 0,49-0,63`; abaikan angka usang `r = 0,42-0,58` di [[11-Daikoku2022-Human-Automated-Similarity]].
  - `22_Wang2025` (`wang2025remast`) & `08_Wen2026` (`wen2026leakage`): konfirmasi 3 pengkondisian REMAST, CEC `7,51 -> 3,71` (`50,6%` vs `TG-Muhamed`), *softness* `3,79/5,00`, serta L2 relatif `0,350-0,445` dan CCC *response gap* `2 s`.
  - **`34_Montecchio2020` (`montecchio2020skipping`):** cek angka empiris yang benar-benar ada di PDF untuk mendukung klaim hubungan struktur temporal dan *skipping behavior* (atau turunkan nada klaim sesuai QA #8).
  - **`53_Panda2023`, `67_Peres2026`, `68_Ferrando2025`, `69_Elmawazini2026`, `70_Halder2024`, `71_Ji2026`:** pastikan seluruh kutipan mengikuti catatan audit [[53-Panda2023-Audio-Features-MER-Survey]], [[67-Peres2026-Effect-Sizes-Nonparametric]], [[68-Ferrando2025-Likert-Scales-Guide]], [[69-Elmawazini2026-Spearman-Correlation-Guide]], [[70-Halder2024-Enhancing-KNN-Survey]], dan [[71-Ji2026-Cronbach-Alpha-Bounds]] (waspadai *red flags* masing-masing!).
- [ ] **Kunci daftar sitasi aktif `.bib` untuk disuntikkan ke `2.1` (tanpa menambah entri `< 2022`):** `mcfee2015librosa`, `panda2023audio`, `muller2015fundamentals`, `ricci2011recommender`, `aljanaki2017developing`, `soleymani20131000songs`, `schweiger2025impact`, `montecchio2020skipping`, `lee2021crosscultural`, `itur2015bs1116`, `ferrando2025likert`, `peres2026effect`, `elmawazini2026spearman`, `ji2026assumption` *(audit data hilang)*, `kwak2017central`, `aziz2025sample`, `halder2024enhancing` *(selektif)*, `pedregosa2011scikit`, `cardoso2011moodetector`, `bontempelli2022flowmoods`, `tomasi2023automatic`.
- **Exit Gate Fase 1:** nol klaim/angka di `2.1` yang berstatus meragukan atau melanggar catatan audit Forensik.

### Fase 2 - Perancangan Blueprint Alur & Struktur Ulang `2.1` *(20 menit)*
- [ ] Susun *outline* kalimat inti + kalimat jembatan antar subbab `2.1.1-2.1.6`.
- [ ] Pisahkan fungsi `2.1` (*teori, konsep, mekanisme, batas metode*) dari `2.2` (*matriks kronologis/klaster `Tabel 2.1` dan hasil tiap studi*).
- [ ] **Rancang 2 elemen visual yang dipertahankan:**
  1. **Tabel komparasi ringkas di `2.1.3` (`Librosa vs MERT vs HuBERT`):** sifat representasi, kebutuhan komputasi (CPU vs GPU/memori), keterjelasan (*explainability*), domain pelatihan, dan kesesuaian untuk perankingan transisi daftar putar (muat rapi di `\textwidth = 11,00 cm`).
  2. **Ilustrasi konseptual *The Boundary Jump Problem* di `2.1.6`:** kurva V-A hipotetis dua klip yang rata-rata statisnya berdekatan tetapi ujung *outro* lagu $i$ melompat jauh ke *intro* lagu $i+1$; **beri label tegas "ilustrasi konseptual (data hipotetis)"** agar tidak tercampur dengan hasil EDA DEAM.
- **Exit Gate Fase 2:** *blueprint* paragraf + sketsa 2 elemen visual disetujui singkat sebelum pengeditan `chapter-2.tex`.

### Fase 3 - Penulisan Ulang Terarah Batch A (`2.1.1-2.1.3`) *(35 menit)*
- [ ] **`2.1.1` (Russell, Pembeda Konsep & Revalidasi Modern):** tetapkan definisi **`emosi`**, **`mood`**, dan **`afektif`** sesuai glosarium Bab I; jelaskan jelas konteks **`Task 1`** (fusi audio-teks wicara, 8 emosi primer, *zero cyclic mismatches*) dan **`Task 2`** (RoBERTa-base + frasa sintetis LLM, `21/28 = 75%`, $\Delta\theta < 30^\circ$) serta **batas domain non-musik** `belaref2026datadriven`; perbaiki `sifatnya` sesuai aturan `-nya`; tunda detail MERT ke `2.1.3`; tambahkan kalimat jembatan ke `2.1.2`.
- [ ] **`2.1.2` (Dinamika Temporal, Proksi DEAM, Kebocoran & *Reaction Lag*):** tegaskan bahwa **klip DEAM 45 s (`15,0-44,5 s`) dipakai sebagai proksi lagu** (`15,0-17,5 s` awal, `42,0-44,5 s` akhir); masukkan substansi audit `wen2026leakage` (`0,350-0,445`, *song-disjoint*, CCC *response gap* `2 s`); jelaskan protokol `15 s` DEAM (`aljanaki2017developing`, `soleymani20131000songs`) dan rasional *moving average* `3 timestamp` (`1,5 s`) vs *reaction lag* `1-3 s` (`mariooryad2015correcting`).
- [ ] **`2.1.3` (Fitur Librosa vs MERT/HuBERT + `panda2023audio`):** pakai **`muller2015fundamentals`**, tambah `mcfee2015librosa` dan **`panda2023audio`** (85 deskriptor, *tone color* `29,4%` vs *texture* `3,5%` / *form* `4,7%` / *expressivity* `7,1%`, MIREX `69,8%`, Q3 vs Q4; catat status *Early Access* 2020 & eksklusi *deep learning*/*librosa*); **sisipkan tabel perbandingan Librosa vs MERT vs HuBERT** (eksplisit sebut implementasi *pipeline* usulan berbasis CPU `NumPy/SciPy/Pandas`); pakai fakta terverifikasi `sun2025feature`.
- **Exit Gate Fase 3:** `2.1.1-2.1.3` tersambung mulus, sitasi terbaru lengkap, tabel `2.1.3` pas margin UNESCO `11,00 cm`, dan bebas `sifatnya`/slop.

### Fase 4 - Penulisan Ulang Terarah Batch B (`2.1.4-2.1.6`) *(35 menit)*
- [ ] **`2.1.4` (Teori Transisi Halus & Inersia Afektif):** hapus `"selalu"` dan periksa `aslinya`; tambahkan dukungan `schweiger2025impact` dan `montecchio2020skipping` (hanya angka terverifikasi Fase 1); definisikan seluruh variabel Persamaan `\eqref{eq:remast-fusion}`, tegaskan sifat ilustratif konseptual, dan bedakan MIDI generatif vs kurasi rekaman audio utuh.
- [ ] **`2.1.5` (Psikoakustik & Protokol Evaluasi Pengguna):** pakai **`ricci2011recommender`**; **hapus `di mana` dan `Sejalan dengannya`**; sandarkan `daikoku2022agreement` (`r < 0,2`, Kappa `0,29` *cukup/fair*) dengan `lee2021crosscultural` (`r = 0,49-0,63`); ganti sebutan `"MOS"` untuk `thome2022musical` menjadi *skor kemiripan perseptual rata-rata `7,8/10`*; tautkan metodologi *Blind A/B* selaras Bab `3.6.3-3.6.5`: `itur2015bs1116`, **`ferrando2025likert`** (`5-7` label verbal penuh, konstruk bipolar), **`kwak2017central` + `aziz2025sample`** (batas `N >= 30` pada data miring), **`peres2026effect`** (Wilcoxon median $\mathrm{Med}$ + ukuran efek), **`elmawazini2026spearman`** (arah + kategori kekuatan + *bootstrap* 95% CI), **`ji2026assumption`** (**khusus audit kelengkapan/data hilang**, tegaskan `0,70` sebagai ambang operasional eksploratif!), status *pilot* `N = 30` + MDES, **status rute `Q1->Q2`**, dan **analisis 2 tingkat Likert**.
- [ ] **`2.1.6` (*Mood-Arc Playlist*, Alasan KNN & *The Boundary Jump Problem*):**
  1. Evolusi paradigma (`cardoso2011moodetector` -> `bontempelli2022flowmoods` -> `tomasi2023automatic` -> `gaur2023mooddynamic`/`gaur2024smooth`).
  2. **Landasan KNN** (`halder2024enhancing` selektif + `pedregosa2011scikit`): kelebihan (*deterministik, interpretabel, $O(nd)$ ringan di `1.802` klip*), kelemahan (*peka skala/kepadatan/`k`, tidak memodelkan urutan*), alasan dikunci *apple-to-apple* vs model acuan (*static-point matching*), serta **nama resmi model ke-3**.
  3. Akar struktural DMDD (`delbouys2018mood`) + definisi tegas *The Boundary Jump Problem* + **pembeda dari *Boundary Jump Cost*/$\mathcal{CBJC}$** + **ilustrasi konseptual hipotetis (TikZ)** + angka EDA DEAM **persis sesuai `chapter-1.tex` (`42475a8`)** lengkap dengan penyebut populasi (`seluruh 1.802 klip`), *near-axis caveat*, dan atribusi *analisis eksploratori mandiri* (bukan `aljanaki2017developing`).
  4. Pemetaan kolektif `2024-2026` dengan cakupan akurat: **`deldjoo2024content`** (55 studi hibrida CF+CB, utama `<=2020-2022`, **jangan implisikan memetakan `Text2Playlist` 2025**), **`wilkins2025controllable`** (*audio-only seed-to-target*, vektor statis tunggal, bukan *mood-arc*), `zeng2026moodaware`, `tran2025beyond`, `delcluze2025text2playlist`, `liu2024leveraging`, `abdalla2024emotion`. Seragamkan `\textit{mood-arc}`.
- **Exit Gate Fase 4:** `2.1.4` tidak lagi berdiri di `1` sitasi, `2.1.5` sinkron 100% dengan Bab `3.6.3-3.6.5`, `2.1.6` memuat ilustrasi hipotetis + alasan KNN + cakupan Deldjoo/Wilkins akurat tanpa duplikasi `Tabel 2.1`.

### Fase 5 - Audit Glosarium, `-nya`, Rasio & Kompilasi `Biber 2.22` *(20 menit)*
- [ ] **Pindaian otomatis `chapter-2.tex` (`2.1`):**
  - `0` sisa *citekey* klasik/lama: `wilcoxon1945individual`, `likert1932technique`, `spearman1904proof`, `cronbach1951coefficient`, `tukey1977exploratory`, `cover1967nearest`, `muller2021fundamentals`, `ricci2022recommender`.
  - `0` salah klaim `GPU`/`PyTorch` untuk `proposed_trajectory/`; `0` salah atribusi `ji2026assumption` sebagai sumber `0,70`.
  - `0` kata terlarang/slop (`selalu`, `pasti`, `mutlak`, `menjamin`, `krusial`, `lanskap`, `menyoroti`, `menyelami`, `belum pernah`, `di mana`, `Sejalan dengannya`, `—`).
  - Lulus **5 aturan audit `-nya`** & **8 istilah baku** selaras `chapter-1.tex`.
- [ ] **Cek rasio kebaruan `.bib`/`.bbl`:** `0` *orphan*, `0` *missing*, `Tabel 5.9 (2022-2026)` tetap `>= 50%` (`38/64 = 59,4%`).
- [ ] **Kompilasi penuh LaTeX + Biber:** jalankan **`xelatex -> biber -> xelatex -> xelatex`**; cek `thesis.blg` (`0` WARN/ERROR), `thesis.log` (`0` error, `0` undefined reference/citation, pantau `Overfull/Underfull`), dan inspeksi visual halaman `2.1` (termasuk **tabel `2.1.3`** dan **gambar hipotetis `2.1.6`**) dalam margin UNESCO `15,5 x 23 cm`.
- **Exit Gate Fase 5:** `thesis.pdf` terkompilasi bersih (`0` error/warning Biber) dan visualisasi `2.1` rapi.

### Fase 6 - Review Mandiri, Sinkronisasi Vault & Handoff `Padat-3B` *(15 menit)*
- [ ] **Checkpoint mahasiswa:** baca ulang cepat `2.1` untuk memastikan seluruh argumen (termasuk pembeda *emosi/mood*, alasan KNN, dan batas `ji2026`/`halder2024`/`panda2023`) siap dipertahankan saat Sempro.
- [ ] **Sinkronisasi catatan/todolist:** ubah `completed: true` pada berkas kalender ini (`Padat-3A`) dan centang **`P3-A`** di [[Sprint-2-Bab2-Baseline]].
- [ ] **Handoff bersih ke `Padat-3B`:** catat hasil penyesuaian `2.1.6` (angka EDA DEAM, nama model ke-3, dan cakupan `deldjoo`/`wilkins`) serta utang teknis di luar `2.1` (`2.2`, `Tabel 2.1`, `2.2.1`, `2.3`/`Gambar 2.1`, `"krusial"`, `menurunkannya`, `Task 2` mentah, `thesis.equ`, koreksi [[19-Sun2025-HuBERT-Music-Mood]] & [[11-Daikoku2022-Human-Automated-Similarity]], serta mirror opsional `52_-71_` & rename `40_` di `proposal-.../referensi/`). *Catatan: `40_UU-27-2022` sumber utama & [[Spreadsheet-Studi-Literatur]] sudah beres.*
- [ ] **Git checkpoint:** periksa `git status` dan commit bersih perubahan `chapter-2.tex` (+ `thesis.pdf` bila sudah final).
- **Exit Gate Final:** `Padat-3A` tuntas bersih dan siap lanjut ke [[2026-12-30 [TA S2] Padat-3B - Sintesis Kritis Tabel 2.1 & Kerangka Pemikiran Bab II]].
