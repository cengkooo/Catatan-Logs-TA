---
id: a2k5hurjrpbtslla66p0igodgg
title: "[TA S2] Padat-2A - Rombak Bab I (chapter-1.tex)"
allDay: false
date: 2026-12-29
startTime: "08:30"
endTime: "11:00"
type: single
completed: true
gcal_summary: "[TA S2] Padat-2A: Rombak Bab I (chapter-1.tex)"
---

# [TA S2] Padat-2A: Rombak Bab I (`chapter-1.tex`)

- **Tanggal Jadwal:** `2026-12-29` | **Jam:** `08:30 - 11:00 WIB`
- **Tautan Sprint:** [[Sprint-2-Bab2-Baseline]] | [[Kalender-Blok-Semester-8]] | [[Roadmap-Sempro]] | [[2026-12-29]] | [[BRIEF-2026-12-30-01-padat-2b-dan-opsi-2-audit-sitasi]]
- **Google Event ID:** `a2k5hurjrpbtslla66p0igodgg`
- **Status Eksekusi:** **SELESAI & LOLOS AUDIT SUBSTANSI (30 Des 2026)** | **Berkas Target:** `proposal-penelitian-andryano-123140205/chapters/chapter-1.tex` (`92` baris, commit terakhir menyentuh Bab I: `10f3904`, repo saat ini pada `3260e3e`)

## Catatan / Deliverable

Perbaiki alur urgensi industri -> kelemahan struktural DMDD -> gap riset satu kalimat -> 3 rumusan masalah, tujuan, dan batasan. Pastikan angka DEAM (`1.802` klip, `18,76%` = `338/1.802` berpindah kuadran pada `15,0s - 44,5s`, $\Delta = 0{,}1261$) konsisten.

---

## Peta Alur Eksekusi Aktual (Fase 0 sampai Fase 5)

```mermaid
flowchart TD
    F0["Fase 0: Template Kosong<br/>(commit da329d2, 23 Nov)"] --> F1["Fase 1: Penulisan Penuh Bab I<br/>(commit a98be85, 29 Des 19:51)"]
    F1 --> F2["Fase 2: Ganti Bukti Replikasi<br/>DEAM Lama ke DMDD & MSD-224<br/>(commit b0979c0, 30 Des 00:31)"]
    F2 --> F3["Fase 3: Audit Sitasi Padat-2B<br/>Rename 2 Citekey + 2 Paper Baru<br/>(commit 1935c72, 30 Des 00:54)"]
    F3 --> F4["Fase 4: Opsi 2 Sitasi<br/>Tambah Deldjoo & Delcluze<br/>(commit 10f3904, 30 Des 01:20)"]
    F4 --> F5["Fase 5: Audit Substansi &<br/>Verifikasi Data Mentah (30 Des 18:11)"]
```

---

## Rincian Pengerjaan Fase per Fase (Berbasis Bukti Git & Data Lokal)

### Fase 0: Kerangka Template Resmi UNESCO (`da329d2`, 23 Nov 2026 12:07 WIB)
- [x] Menyusun struktur awal `chapters/chapter-1.tex` sesuai Changelog `[1.2.0]` Pedoman TA IF ITERA (masih berupa teks `\petunjuk{...}` dan `\placeholder{...}` untuk Subbab `1.1` sampai `1.6`).

### Fase 1: Penulisan Penuh Substansi Bab I (`a98be85`, 29 Des 2026 19:51 WIB, `+72/-15` baris)
- [x] Menghapus blok `\petunjuk{...}` dan `\placeholder{...}` lalu menyusun naskah utuh Bab I (`92` baris):
  - **Subbab `1.1` Latar Belakang (`L7-L21`):** urgensi industri streaming (`IFPI 2025`: `69,0%`, US$20,4 miliar dari US$29,6 miliar) -> pergeseran ke *playlist* kontekstual (`bontempelli2022flowmoods`, `tomasi2023automatic`, `schweiger2025impact`, `montecchio2020skipping`) -> pemetaan ruang 2D sirkumpleks Russell & revalidasi modern (`cardoso2011moodetector`, `russell1980circumplex`, `belaref2024datadriven`) -> arsitektur dua tahap Gaur & Donnelly (`2023/2024`, DMDD) -> kritik akar struktural DMDD (*static-point matching*, bukan kelemahan algoritma) disertai `wang2024remast`, `pyrovolakis2022multimodal`, dan angka EDA DEAM `1.802` klip (`338` = `18,76%`, segmen `15,0s - 44,5s`, `60` *timestamp*, `0` NaN, $\Delta = 0{,}1261$, median `0,1039`, maks `0,6004`, rentang *Arousal* `0,5950`, *Valence* `0,5070`) -> *The Boundary Jump Problem* -> ketiadaan validasi manusia (`daikoku2022agreement` $r < 0{,}2$, `lee2021crosscultural` $r = 0{,}49\text{--}0{,}63$) -> **1 kalimat *gap riset* tegas (`L21`)**.
  - **Subbab `1.2` Rumusan Masalah (`L26-L30`):** 3 pertanyaan terarah (desain *pipeline*, kinerja + ablasi 4 rute resmi, penerimaan perseptual & korelasi).
  - **Subbab `1.3` Tujuan Penelitian (`L36-L40`):** 3 tujuan terukur (modul Python/PyTorch deterministik; 540 *batch run*, Wilcoxon $p < 0{,}05$, target reduksi awal `>= 15%`; *Blind A/B Test* $N \ge 30$, Likert 5 poin, Spearman, Cronbach $\alpha \ge 0{,}70$).
  - **Subbab `1.4` Batasan Penelitian (`L46-L54`):** 7 batasan operasional (DEAM `1.802` klip, buang `15s` awal, ruang $[-1{,}0, +1{,}0]$, uji dengar usia `19-25` thn / klip `30s`, kepatuhan UU 27/2022 PDP `uu272022pdp`, KNN deterministik, tanpa aplikasi *real-time*).
  - **Subbab `1.5` Manfaat & `1.6` Sistematika (`L57-L92`):** 2 kontribusi utama dan ringkasan Bab I sampai Bab V.
- **Exit Gate Fase 1:** seluruh kerangka wajib Bab I terisi tanpa placeholder, konsisten dengan format UNESCO.

### Fase 2: Koreksi Bukti Replikasi Baseline pada `L17` (`b0979c0`, 30 Des 2026 00:31 WIB, `+1/-1` baris)
- [x] Mengganti paragraf replikasi awal DEAM (`540` run, `0,9894-0,9916` vs `0,6720-0,7011`) yang sudah kedaluwarsa dengan hasil **replikasi murni pada dataset asli**:
  - DMDD *mood-only* (`4.500` playlist, 12 rute, Euclidean): diagonal `0,9979` vs rute terendah *Vertical* Q3 ke Q2 `0,8828`.
  - Irisan DMDD + MSD-224 (`1.800` playlist, 224 lagu, 78 fitur): diagonal `0,8892` vs rute terendah `0,4078-0,4481` (rerata horizontal `0,5033`).
  - Membandingkan langsung terhadap Tabel 18 tesis Gaur (`0,9534-0,9743` diagonal vs `0,7946-0,7961` horizontal I-II) serta menegaskan bahwa eksperimen komparatif penuh pada DEAM dijadwalkan di TA 2.
- **Exit Gate Fase 2:** nol angka replikasi lama yang tidak terdukung CSV; seluruh angka `L17` cocok dengan Tabel `3.1` dan `3.2`.

### Fase 3: Integrasi Audit Sitasi `Padat-2B` (`1935c72`, 30 Des 2026 00:54 WIB, `+3/-3` baris)
- [x] Menyisipkan 2 sitasi baru terverifikasi pada `L9`: `wilkins2025controllable` (transformasi *embedding* terkendali) dan `zeng2026moodaware` (pemeringkatan ulang *softmax* `energy-valence`).
- [x] Menyeragamkan 2 *citekey* di Bab I mengikuti tahun terverifikasi PDF: `belaref2024datadriven` -> **`belaref2026datadriven`** (`L11`) dan `wang2024remast` -> **`wang2025remast`** (`L15`).
- **Exit Gate Fase 3:** `0` sisa *citekey* lama di `chapter-1.tex`.

### Fase 4: Penutupan Celah Sitasi Opsi 2 (`10f3904`, 30 Des 2026 01:20 WIB, `+1/-1` baris)
- [x] Menambahkan 2 sitasi mutakhir di `L9`: `delcluze2025text2playlist` (*Text2Playlist* produksi Deezer) dan `deldjoo2024content` (survei rekomendasi musik berbasis konten).
- **Exit Gate Fase 4:** narasi urgensi industri dan perkembangan SOTA selaras dengan `64` referensi aktif di `thesis.bbl`.

### Fase 5: Audit Substansi, Verifikasi Data Mentah & Review Penguji (30 Des 2026 18:11 WIB)
- [x] **Verifikasi silang angka DEAM langsung dari CSV mentah** (`Eksperimen/src/data/raw/DEAM/DEAM_Annotations/.../dynamic (per second annotations)/valence.csv` & `arousal.csv`, `60` kolom `sample_15000ms` sampai `sample_44500ms`):
  - `mean = 0,126060` (`0,1261`), **`median = 0,103880` (`0,1039`)**, `max = 0,600427` (`0,6004`).
  - Cocok dengan `deam_intra_song_stats.json` (`1.802` lagu, `338` crossing = `18,76%`, rentang maks *Arousal* `0,5950`, *Valence* `0,5070`, `0` NaN).
- [x] Memastikan tidak ada sisa klaim `98,11%`, `KBinsDiscretizer`, atau `Gaur 2020`.
- [x] Menandai `completed: true` pada catatan kalender ini dan `P2-A` di [[Sprint-2-Bab2-Baseline]].

---

## Ringkasan Audit Kritis Bab I (Kesiapan Bimbingan #2 & Sempro)

> [!warning] Sudah Layak Bimbingan #2, Tetapi Belum "Final Terkunci"
> Secara substansi, alur argumentasi, ketajaman gap satu kalimat, dan keterukuran tujuan sudah kuat. Namun, **5 catatan poles minor** berikut sebaiknya dibereskan saat revisi pasca Bimbingan #2 atau `Padat-4`:

| No | Temuan Audit | Lokasi | Dampak / Tindak Lanjut |
| :-: | :--- | :---: | :--- |
| 1 | **3 paragraf terlalu panjang** untuk lebar teks UNESCO (`15,5 x 23 cm`): `L9` (`213` kata), `L15` (`204` kata), `L17` (`208` kata). | `chapter-1.tex:9,15,17` | Pecah masing-masing menjadi 2 paragraf agar mudah dipindai penguji (tidak makan > 0,5 halaman per paragraf). |
| 2 | **Nilai `median 0,1039` terverifikasi benar dari CSV mentah**, tetapi belum disimpan ke `deam_intra_song_stats.json`. | `Eksperimen/results/tables/deam_intra_song_stats.json` | Tambahkan key `median_euclidean_displacement` di skrip & JSON agar audit *code walkthrough* 1-klik. |
| 3 | **Sumber primer `uu272022pdp` (`40_`) bermasalah:** PDF lokal `referensi/40_regulasi_2022_...pdf` sebelumnya berisi Peraturan Kepala Bakamla RI. | `chapter-1.tex:52` & `referensi/40_*` | **Selesai (30 Des 2026):** diganti naskah resmi UU 27/2022 (`50` hal., LN 2022 No. 196) & di-highlight ulang (`24` anotasi, `status: pass`). |
| 4 | **Justifikasi angka pragmatis:** target reduksi awal `>= 15%` dan rentang usia `19-25` tahun belum disertai 1 klausa alasan. | `chapter-1.tex:39,51` | **Selesai (30 Des 2026):** ditambah klausa alasan pragmatis/homogenitas paparan musik digital (tetap uji Wilcoxon & *purposive sampling*). |
| 5 | **Kejelasan redaksi ringan:** pada `L19`, anak kalimat `"yang turut dirujuk dalam publikasi tersebut"` dan `"rerata Cohen's Kappa = 0,29; rentang 0,41 hingga 0,60 tergolong kesepakatan moderat"` rawan dibaca keliru seolah `0,29` berstatus moderat. | `chapter-1.tex:19` | **Selesai (30 Des 2026):** dipertegas `0,29` kategori cukup/*fair* (`0,21-0,40`), moderat dimulai `0,41-0,60`, dan rujukan `lee2021crosscultural` ditulis langsung sesuai PDF `31_`. |

---

## Tindak Lanjut Non-Blocking Pasca `Padat-2A`
- [ ] Pecah 3 paragraf panjang (`L9`, `L15`, `L17`) setelah atau saat `Padat-4` (`31 Des`).
- [ ] Tambahkan `median_euclidean_displacement` ke `analyze_intra_song.py` + `deam_intra_song_stats.json`.
- [x] Ganti berkas PDF `40_` (UU 27/2022 PDP) di `referensi/` SSOT & highlight ulang (`pass`, 30 Des 2026). *(Catatan: rapikan salinan Bakamla `40_...pdf` dan duplikat `40_..._BONGKAR.pdf` di `proposal-penelitian-andryano-123140205/referensi/`.)*
- [x] Perbaiki temuan redaksi #4 & #5 di `chapter-1.tex` (`L19`, `L39`, `L51`; kompilasi ulang `thesis.pdf` 30 Des 2026).
- [ ] Lanjut ke **`Padat-3A`** & **`Padat-3B`** (Bab II, jadwal `2026-12-30`).
