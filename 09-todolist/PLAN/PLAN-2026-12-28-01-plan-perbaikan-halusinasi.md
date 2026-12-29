---
title: "Rencana Perbaikan Halusinasi Sitasi & Integritas Data Proposal TA"
type: plan
date: 2026-12-28
time_wib: "16:25"
status: implemented
category: referensi-audit
topic: "Audit Halusinasi Sitasi & Integritas Data Proposal TA"
conversation_id: afe77216-6298-4378-b2a3-f95015c91bb0
source_artifact: "afe77216-6298-4378-b2a3-f95015c91bb0/plan_perbaikan_halusinasi.md"
daily_log: "[[2026-12-28]]"
prompt_history: "[[Prompt-2026-12-28]]"
related_todolist:
  - "[[17-PLAN-FIX-REFERENCES]]"
  - "[[01-Phase-01-Bab-1-Pendahuluan]]"
related_folders:
  - "Eksperimen/"
  - "Eksperimen/code/"
  - "Eksperimen/docs/"
  - "Eksperimen/results/"
  - "Slides/"
  - "Slides/02-Progress/"
  - "proposal-penelitian-andryano-123140205/"
  - "proposal-penelitian-andryano-123140205/chapters/"
  - "proposal-penelitian-andryano-123140205/markdown/"
  - "proposal-penelitian-andryano-123140205/references.bib/"
  - "referensi/"
related_files:
  - "Eksperimen/code/analyze_intra_song.py"
  - "Eksperimen/docs/PENJELASAN_KODE_DAN_GAP.md"
  - "Eksperimen/results/tables/deam_intra_song_stats.json"
  - "Slides/02-Progress/01-Minggu-01-Baseline-DEAM/progres_m01.typ"
  - "proposal-penelitian-andryano-123140205/chapters/chapter-1.tex"
  - "proposal-penelitian-andryano-123140205/chapters/chapter-2.tex"
  - "proposal-penelitian-andryano-123140205/chapters/chapter-3.tex"
  - "proposal-penelitian-andryano-123140205/markdown/draftCHAPTER1.md"
  - "proposal-penelitian-andryano-123140205/references.bib"
tags:
  - todolist
  - plan-artifact
  - referensi-audit
  - status/implemented
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-12-28, 16:25 WIB
> - **Topik Sesi:** Audit Halusinasi Sitasi & Integritas Data Proposal TA
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `afe77216-6298-4378-b2a3-f95015c91bb0/plan_perbaikan_halusinasi.md`
> - **Log Harian:** Daily Log: [[2026-12-28]] | Prompt History: [[Prompt-2026-12-28]]
> - **Catatan 09-todolist Terkait:** [[17-PLAN-FIX-REFERENCES]], [[01-Phase-01-Bab-1-Pendahuluan]]
> - **Folder Terkait:** `Eksperimen/`, `Eksperimen/code/`, `Eksperimen/docs/`, `Eksperimen/results/`, `Slides/`, `Slides/02-Progress/`, `proposal-penelitian-andryano-123140205/`, `proposal-penelitian-andryano-123140205/chapters/`, `proposal-penelitian-andryano-123140205/markdown/`, `proposal-penelitian-andryano-123140205/references.bib/`, `referensi/`
> - **Berkas Terkait:** `Eksperimen/code/analyze_intra_song.py`, `Eksperimen/docs/PENJELASAN_KODE_DAN_GAP.md`, `Eksperimen/results/tables/deam_intra_song_stats.json`, `Slides/02-Progress/01-Minggu-01-Baseline-DEAM/progres_m01.typ`, `proposal-penelitian-andryano-123140205/chapters/chapter-1.tex`, `proposal-penelitian-andryano-123140205/chapters/chapter-2.tex`, `proposal-penelitian-andryano-123140205/chapters/chapter-3.tex`, `proposal-penelitian-andryano-123140205/markdown/draftCHAPTER1.md` (+1 lainnya di frontmatter)
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Rencana Perbaikan Halusinasi Sitasi & Integritas Data Proposal TA

> [!CAUTION]
> Pemindaian lintas repositori menemukan bahwa halusinasi tidak hanya berada di `chapter-1.tex`, melainkan **menyebar ke 5 permukaan**: Bab I, Bab II (termasuk Tabel 2.1 & diagram TikZ), Bab III, `references.bib`, dan slide progres `progres_m01.typ`. Selain itu ditemukan **3 temuan baru yang lebih serius** saat menyusun rencana ini:
> 1. **Bug `NaN` senyap di `analyze_intra_song.py`**: angka **`98,11%` (1.768/1.802)** dan **`Δ = 0,1937`** bukan angka empiris murni. Sebanyak **1.744 lagu bernilai `NaN` pada `sample_45000ms`**, sehingga `q_end` tetap `0` (`np.zeros`) dan dihitung sebagai "pindah kuadran" (`1.744 + 24 = 1.768`). Angka asli 1.802 lagu (`15,0 s` sampai `44,5 s`, 0 `NaN`) adalah **`338/1.802 (18,76%)`** pindah kuadran dan rata-rata pergeseran **`0,1261`**.
> 2. **Kesalahan penulis di `references.bib`**: `schweiger2025impact` mencantumkan **Eva Zangerle** sebagai penulis ke-4, padahal PDF asli hanya memiliki 3 penulis (Harald Schweiger, Emilia Parada-Cabaleiro, Markus Schedl).
> 3. **Indikasi arXiv ID bermasalah di `references.bib`**: `wen2025leakage` memakai `arXiv:2510.12345` (tampak seperti placeholder) dan `belaref2024datadriven` memakai `arXiv:2406.16843` (`2024`) sedangkan PDF lokal tertulis `arXiv:2606.16843v1` (`15 Jun 2026`).

---

## Peta Dampak & Urutan Eksekusi

```mermaid
flowchart TD
    F0["Fase 0: Amankan Sumber & Git Checkpoint"] --> F1["Fase 1: Perbaiki Kode EDA DEAM & Metadata BibTeX"]
    F1 --> F2["Fase 2: Audit Sisa Sitasi Bab II & III via pdfcraft"]
    F2 --> F3["Fase 3: Revisi Bedah Bab I, Bab II, dan Bab III"]
    F3 --> F4["Fase 4: Sinkronisasi Slide & Markdown Draft"]
    F4 --> F5["Fase 5: Kompilasi LaTeX & Verifikasi Akhir (Zero-Regression)"]
```

Estimasi total: 1 sesi fokus (±60 sampai 90 menit bila dilakukan berurutan; Fase 3 bisa langsung dieksekusi setelah hasil Fase 2 terkunci).

---

## Fase 0: Pengamanan & Checkpoint Git

- Buat commit checkpoint atau branch khusus `fix/audit-sitasi` sebelum mengubah file `.py`, `.bib`, `.tex`, atau `.typ`.
- Simpan folder `referensi/audit_highlighted/` sebagai arsip bukti audit (jangan dimasukkan ke rilis publik atau commit jika ukuran PDF besar; pertimbangkan tambah ke `.gitignore` bila perlu).
- **Kriteria selesai:** working tree bersih sebelum perubahan, rollback satu perintah aman.

---

## Fase 1: Perbaikan Sumber Data & Metadata Bibliografi

Perbaiki sumber kebenaran (*single source of truth*) **lebih dulu** sebelum menyentuh naskah LaTeX.

### 1.1 Perbaikan Bug `NaN` pada `Eksperimen/code/analyze_intra_song.py`
| Lokasi | Masalah Saat Ini | Tindakan |
| :--- | :--- | :--- |
| `analyze_intra_song.py:31` | `range(15000, 45500, 500)` mengambil 61 kolom termasuk `sample_45000ms` (1.744 baris `NaN`). | Ubah menjadi `range(15000, 45000, 500)` (tepat **60 kolom**: `sample_15000ms` sampai `sample_44500ms`, **0 `NaN`**). |
| `analyze_intra_song.py:53-61` | `get_quadrant()` memakai `np.zeros` tanpa pemeriksaan `NaN`, sehingga nilai `NaN` diam-diam jatuh ke kuadran `0`. | Tambahkan `assert not np.isnan(vm).any()` dan `assert not np.isnan(am).any()` (atau masker valid `~np.isnan`) serta tambahkan metrik yang lebih informatif (misal persentase lagu dengan `euclidean_displacement > 0,05` dan `> 0,10`). |
| `Eksperimen/results/tables/deam_intra_song_stats.json` | Menyimpan angka hasil bug (`98.11%`, `1768`, `0.1937`). | Regenerasi ulang dari skrip yang sudah diperbaiki. |

**Angka benar hasil verifikasi awal (15,0 s → 44,5 s, 1.802 lagu, 0 `NaN`):**
- Pindah kuadran: **`338 / 1.802` (`18,76%`)** (bukan `98,11%`).
- Pergeseran Euclidean awal ke akhir: rata-rata **`0,1261`**, median **`0,1039`**, maks **`0,6004`** (bukan `0,1937`).
- Rentang dinamis `Arousal` (maks−min): rata-rata **`0,1350`**, maks **`0,5950`** (angka `0,5950` tetap valid).
- Rentang dinamis `Valence` (maks−min): rata-rata **`0,1177`**, maks **`0,5070`**.
- Simpangan baku intra-lagu: `Valence` rata-rata `0,0319`, `Arousal` rata-rata `0,0376`.

### 1.2 Audit & Perbaikan `proposal-penelitian-andryano-123140205/references.bib`
| Citekey & Baris | Temuan Saat Ini | Tindakan |
| :--- | :--- | :--- |
| `schweiger2025impact` (`L243`) | Penulis tertulis 4 orang: `...and Markus Schedl and Eva Zangerle`. Di PDF asli hanya 3 penulis (Zangerle hanya ada di daftar pustaka #44). | Hapus `and Eva Zangerle` dan tambahkan `doi = {10.1140/epjds/s13688-025-00531-3}`. |
| `belaref2024datadriven` (`L303-308`) | `arXiv:2406.16843`, `year = {2024}`, sedangkan PDF lokal memuat footer `arXiv:2606.16843v1 [cs.CL] 15 Jun 2026`. | Cek laman resmi arXiv untuk memastikan versi/ID dan tahun yang benar. Jika memang 2026, perbarui `journal`, `year`, dan pertimbangkan apakah citekey tetap dipertahankan agar aman di semua `\cite{}` (atau diganti serentak ke `belaref2026datadriven`). |
| `wen2025leakage` (`L230`) | `arXiv:2510.12345` sangat mencurigakan sebagai ID rekaan/placeholder. | Buka PDF `08_artikel_2025_...pdf` dengan `pdfcraft` untuk memeriksa ID arXiv, penulis, judul, dan tahun asli. |
| `gaur2024smooth` (`L65`) | PDF lokal hanya ada versi skripsi 2023 (`01_artikel_2023_...pdf`). | Verifikasi DOI `10.1007/978-3-031-56992-0_11` dan klaim metrik `Smoothness`/`Evenness` agar tidak ada atribusi silang dengan versi 2023. |

---

## Fase 2: Audit Sisa Sitasi yang Belum Diverifikasi (`pdfcraft`)

Sebelum merevisi Bab II & III, lakukan satu gelombang audit singkat dengan `pdfcraft` agar **nol angka tersisa yang belum terverifikasi**:

| Prioritas | Paper / Citekey | Klaim Kuantitatif yang Wajib Dicek | Lokasi Naskah |
| :---: | :--- | :--- | :--- |
| P0 | `eerola2026metaanalysis` (`06_artikel_2025...pdf`) | `144 studi`, `Arousal r = 0,68 ± 0,08`, `Valence r = 0,42 ± 0,12`, jeda persepsi `1,5–3,0 detik` (cek juga tahun terbit 2025 vs 2026!). | `chapter-2.tex:20`, `chapter-3.tex` |
| P0 | `wen2025leakage` (`08_artikel_2025...pdf`) | Inflasi `R²` semu `28%–45%` akibat pemisahan *frame* acak, ID arXiv asli (`2510.12345`?), jumlah lagu DEAM (`1.494` vs `1.802`). | `chapter-2.tex:80`, `chapter-3.tex:72` |
| P1 | `kang2025unified` (`09_artikel_2025...pdf`) | Rumus sudut polar $\theta = \mathrm{atan2}(\Delta a, \Delta v)$. | `chapter-2.tex:15`, `chapter-3.tex` |
| P1 | `thome2022musical` (`12_artikel_2022...pdf`) | Klaim "jarak emosi dan jarak kemiripan akustik tidak berkorelasi linier". | `chapter-2.tex:43, 76` |
| P1 | `gaur2023mooddynamic` & `delbouys2018mood` (`01_`, `04_`) | Nama metrik resmi (`Linearity Smoothness` PCC vs `Evenness Index`), jumlah lagu DMDD (`18.644`). | `chapter-1.tex:13`, `chapter-2.tex:71-73` |
| P2 | `bontempelli2022flowmoods`, `tomasi2023automatic`, `bendada2023scalable`, `meyes2019ablation`, `li2024mert`, `sun2025feature`, `cardoso2011moodetector` | Verifikasi kesesuaian klaim kualitatif & ukuran dataset (`500 lagu` di `cardoso2011moodetector`). | `chapter-1.tex`, `chapter-2.tex`, `chapter-3.tex` |

**Output Fase 2:** daftar ringkas status `VALID / REVISI / HAPUS` untuk setiap klaim di atas.

---

## Fase 3: Revisi Bedah Naskah LaTeX

### 3.1 `proposal-penelitian-andryano-123140205/chapters/chapter-1.tex`
| Baris | Klaim Bermasalah | Strategi Penggantian (100% Berbasis Fakta PDF & Data) |
| :--- | :--- | :--- |
| `L9` | `schweiger2025impact`: *skip rate* 37% dan ambang $\Delta > 0{,}25$. | **Hapus total klaim *skip rate* 37% dan $\Delta > 0{,}25$.** Ganti dengan temuan asli Schweiger et al. (2025): studi empiris koherensi sekuensial pada Spotify Million Playlist Dataset (MPD) yang memformalkan koherensi transisi antartrek berurutan dan membuktikan bahwa karakteristik kurasi (panjang daftar putar, jumlah suntingan, popularitas lagu, dan kolaborasi) memengaruhi kehalusan transisi secara kausal (panjang ↑ koherensi ↑; popularitas & suntingan ↑ koherensi ↓). Catatan: karena tidak ada lagi angka *skip rate* eksternal, motivasi industri dapat menekankan keterbatasan evaluasi akurasi statis yang juga dikritik Schweiger et al. |
| `L11` | `belaref2024datadriven`: korelasi keteraturan angular $r > 0{,}82$ dan 75% $\Delta\theta < 30^\circ$. | **Hapus klaim `r > 0,82`.** Pertahankan fakta asli dengan jujur: *Task 1* (fusi audio-teks RoBERTa dan wav2vec 2.0 pada wicara) menghasilkan urutan sirkular 8 emosi primer tanpa ketidaksesuaian siklik (*zero cyclic mismatches*), sedangkan *Task 2* (RoBERTa-base teks + frasa LLM) memetakan 21 dari 28 istilah emosi (75%) dalam deviasi sudut $\Delta\theta < 30^\circ$ terhadap posisi manusia Russell. Tambahkan catatan kehati-hatian bahwa domain ujinya adalah teks dan wicara, bukan musik polifonik. |
| `L15` | (a) DEAM `98,11% (1.768/1.802)` dan `Δ = 0,1937`; (b) `pyrovolakis2022multimodal` klaim variansi hilang `15%–35%`. | **(a)** Ganti dengan hasil rerun Fase 1.1: **338 dari 1.802 klip (18,76%) berpindah kuadran emosi** dalam 30 detik segmen stabil (`15,0 s` sampai `44,5 s`), rata-rata pergeseran awal–akhir **$\Delta = 0{,}1261$** (median $0{,}1039$; maks $0{,}6004$), dan rentang dinamis intra-lagu *Arousal* mencapai **$0{,}5950$** (serta *Valence* $0{,}5070$). **(b)** **Hapus klaim `15%–35%`**. Jika tetap ingin menyebut Pyrovolakis et al. (2022), kutip fakta aslinya saja: mereka mengagregasi prediksi segmen 10 detik menggunakan *arithmetic mean* untuk menghasilkan satu label diskrit per lagu (sehingga variasi dinamika antarsegmen ikut dirata-ratakan), **atau** ganti rujukannya ke studi yang secara eksplisit membahas *dynamic vs static MER*. |
| `L17` | Replikasi *batch 540* mencampur skor *single run* `0,9950` dengan rata-rata *batch 540* `0,6628–0,7189`. | Pisahkan tegas sesuai [PENJELASAN_KODE_DAN_GAP.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/docs/PENJELASAN_KODE_DAN_GAP.md): pada **540 *batch run***, skor PCC *Linearity Smoothness* mencapai **`0,9904` (Cosine) / `0,9905` (Euclidean)** pada rute diagonal buatan (Q3 ke Q1), lalu turun ke **`0,6628` (Cosine Q1 ke Q2)** dan **`0,7189` (Cosine Q1 ke Q4)** pada rute lintas kuadran. (Jika ingin menyebut `0,9950`, nyatakan eksplisit sebagai *single run* $N=12, K=7$.) Perbaiki pula *"model Gaur"* → *"model Gaur dan Donnelly"*. |
| `L19` | `daikoku2022agreement`: keselarasan MIR vs manusia moderat (`r = 0,42–0,58`). | **Perbaiki total ke fakta asli PDF:** Daikoku et al. (2022) menemukan korelasi antara metrik kemiripan audio otomatis dan persepsi manusia justru **lemah ($r < 0{,}2$)**, meskipun kesepakatan antarmanusia (*inter-rater agreement*) berada pada tingkat wajar (rerata Kappa $= 0{,}29$, skala *moderate* $0{,}41\text{–}0{,}60$). Dapat ditambahkan catatan pembanding bahwa studi mood pop lintas budaya yang dikutip mereka (Lee et al., 2021) melaporkan $r = 0{,}49\text{–}0{,}63$, yang tetap menyisakan celah besar antara metrik otomatis dan persepsi manusia. (Justru **memperkuat** urgensi *Dual Evaluation Framework*!) |
| `L26-L38`, `L59`, `L79-L80` | *(Perapian konsistensi Bab I sekaligus)* | • `L28`: `antar lagu` → `antarlagu`.<br>• `L26`: tambahkan aspek penyaringan kemiripan akustik pada RM1 agar selaras `w_audio = 0,4`.<br>• `L27` & `L37`: selaraskan uji ablasi dan `CBJC`, serta beri alasan/ubah ambang target `15%` (misal target reduksi signifikan secara statistik $p < 0{,}05$ + *effect size*, atau jelaskan justifikasi operasionalnya).<br>• `L38`: tambahkan kriteria uji signifikansi korelasi Spearman ($p < 0{,}05$).<br>• `L59`: perhalus Manfaat #2 (hilangkan nada *overclaim* "siap diterapkan... meningkatkan retensi" menjadi "menjadi acuan awal/prototipe...").<br>• `L79-L80`: samakan entri TOC `1.6.3 Bab III Metodologi Penelitian`. |

### 3.2 `proposal-penelitian-andryano-123140205/chapters/chapter-2.tex`
| Baris | Bagian | Tindakan |
| :--- | :--- | :--- |
| `L15` | `2.1.1` (`belaref2024datadriven`) | Hapus `r > 0,82`; bedakan *Task 1* (audio+teks wicara, *zero cyclic mismatches*) vs *Task 2* (teks RoBERTa-base + frasa LLM, 75% $\Delta\theta < 30^\circ$). |
| `L20` | `2.1.2` (`eerola2026metaanalysis`) | Perbaiki sesuai hasil audit Fase 2. |
| `L38` | `2.1.4` (`wang2024remast`) | Angka `50,6%`, `7,51 → 3,71 ± 0,31`, `3,79/5,00` (`p < 0,03`) **VALID**; tambahkan keterangan *"dibandingkan metode acuan TG-Muhamed"* agar tidak disalahartikan sebagai ablasi modul fusi semata. |
| `L41` | `2.1.5` (`daikoku2022agreement`) | Ganti `r = 0,42 hingga 0,58` → korelasi lemah **`r < 0,2`** (dengan penjelasan pembanding Lee et al., 2021 bila dipakai). |
| `L43` | `2.1.5` (`schweiger2025impact`) | Hapus klaim `Δ > 0,25` dan `skip 37%`; ganti dengan temuan asli koherensi MPD. |
| `L77-L81` | **Tabel 2.1** (`Daikoku`, `Belaref`, `Wang`, `Wen`, `Schweiger`) | Perbarui 5 baris tersebut: `Daikoku` (`r < 0,2`), `Belaref` (*Task 1 & 2*, hapus `r > 0,82`, perbaiki deskripsi modalitas & keterbatasan), `Wang` (jelaskan pembanding TG-Muhamed), `Wen` (sesuai audit Fase 2), `Schweiger` (ganti *"Spotify dan Deezer"* → *"Spotify MPD"*, hapus `Δ ≤ 0,25` dan `skip rate 37%`). |
| `L90`, `L92` | `2.2.1` Sintesis Kesenjangan | Perbarui `98,11%` → **`18,76%`** pindah kuadran (plus rerata pergeseran `0,1261` dan maks rentang `Arousal` `0,5950`), dan selaraskan kalimat `daikoku2022agreement` (`r < 0,2`). |
| `L113-L114` | **Gambar 2.1** (TikZ Kerangka Pemikiran) | Node `(bukti)`: perbarui `98,11%`, `r = 0,42–0,58`, hapus `Δ > 0,25 / skip rate 37%`, perjelas `50,6% vs TG-Muhamed`. Node `(teori)`: hapus `r > 0,82` dan sesuaikan deskripsi Belaref. |

### 3.3 `proposal-penelitian-andryano-123140205/chapters/chapter-3.tex`
| Baris | Bagian | Tindakan |
| :--- | :--- | :--- |
| `L44`, `L156`, `L207` | Rute 540 *batch run* & stimulus | Sinkronkan daftar rute di Bab I, Bab III.1, Bab III.5.2, Bab III.6.2, dan `PENJELASAN_KODE_DAN_GAP.md` (pastikan kejelasan apakah memakai 4 rute atau seluruh 6 rute *batch 540*: Q3→Q1, Q2→Q4, Q2→Q3, Q3→Q4, Q1→Q4, Q1→Q2). |
| `L72` | `3.2` (`wen2025leakage`) | Perbaiki/hapus klaim `28%–45%` sesuai hasil audit Fase 2. |
| `L109` | `3.3.2` (`schweiger2025impact`) | Hapus frasa *"ambang retensi pendengar Schweiger et al."* (karena tidak ada ambang retensi $\Delta = 0{,}25$ di paper asli); rujuk Schweiger et al. sebagai dasar konseptual bahwa koherensi sekuensial antartrek berurutan penting bagi struktur daftar putar. |
| `L169-L180` | `3.5.4` **Tabel 3.1** | Rekonsiliasi angka `0,9781 / 0,9876 / 0,9762` dengan `PENJELASAN_KODE_DAN_GAP.md` (`0,9950` *single run* vs `0,9904 / 0,9905` Q3→Q1 *batch 540* vs `0,6628` Q1→Q2 & `0,7189` Q1→Q4). Tambahkan **tabel kecil breakdown per rute** dari *batch 540* di Bab III.5.4 agar setiap angka di Bab I memiliki bukti tabel eksplisit di Bab III. |

---

## Fase 4: Sinkronisasi Dokumen Turunan (Slide & Draft)

- **`Slides/02-Progress/01-Minggu-01-Baseline-DEAM/progres_m01.typ`**: perbarui 15 baris yang terdeteksi (`L156`, `L219`, `L221`, `L360`, `L392`, `L814`, `L816`, `L845`, `L847`, `L860`, `L886`, `L938`, `L966`, `L1113`, `L1117`) agar saat bimbingan dosen tidak ada kontradiksi antara slide dan naskah PDF.
- **`proposal-penelitian-andryano-123140205/markdown/draftCHAPTER1.md`**: sinkronkan dengan `chapter-1.tex` terbaru atau beri header `[ARSIP - SUDAH DIGANTIKAN chapters/chapter-1.tex]`.
- **`AGENTS.md` / `GEMINI.md`** *(opsional, rapikan saja)*: perbaiki referensi "Gaur & Donnelly 2020" → `2023/2024` agar tidak memicu salah sitasi di sesi agen berikutnya.
- **Catatan terkait rasio kebaruan 70% (terpisah dari halusinasi):** setelah perbaikan ini, jadwalkan sprint terpisah untuk menambah sitasi primer 2024–2026 atau merampingkan buku sekunder lama agar mendekati syarat ≥70% pedoman IF ITERA.

---

## Fase 5: Verifikasi Akhir & Gate Anti-Halusinasi

1. **Jalankan skrip `analyze_intra_song.py`** yang sudah diperbaiki → pastikan `deam_intra_song_stats.json` mencetak `0 NaN` dan `338 / 1802 (18.76%)`.
2. **Grep regresi nol (*zero-hit check*)** pada seluruh folder `chapters/`, `references.bib`, dan `Slides/`: pastikan string berikut menghasilkan **0 kemunculan**:
   - `skip rate` / `37%` / `0{,}25` (dalam konteks Schweiger)
   - `15%–35%` / `15\% hingga 35\%` (dalam konteks Pyrovolakis)
   - `0{,}42 hingga 0{,}58` / `0,42–0,58` (dalam konteks Daikoku)
   - `r > 0{,}82` / `r > 0,82` (dalam konteks Belaref)
   - `98,11` / `98{,}11` / `1.768` / `0,1937` / `0{,}1937`
   - `Eva Zangerle`
   - `2510.12345` (bila terbukti placeholder)
3. **Compile LaTeX** (`thesis.tex` / `build.ps1`) → cek `0` error, `0` undefined citation (`[?]`), `0` undefined reference (`??`), dan pastikan Gambar 2.1 TikZ tidak meluber keluar margin UNESCO (15,5 × 23 cm).
4. **Compile ulang slide Typst** (`progres_m01.typ`) jika ikut diperbarui.
5. **Catat di Log Sesi AI / Lampiran 2** (kewajiban pedoman AI ITERA Tingkat 2–3): dokumentasikan bahwa agen melakukan audit forensik sumber PDF via `pdfcraft` dan menemukan/memperbaiki ketidakcocokan sitasi + bug `NaN` pada skrip EDA.

---

## Keputusan yang Dibutuhkan Sebelum Eksekusi

1. **Cakupan audit Fase 2:** Mau jalankan audit `pdfcraft` untuk sisa sitasi (`eerola2026metaanalysis`, `wen2025leakage`, `kang2025unified`, `thome2022musical`, `gaur2023mooddynamic`, `delbouys2018mood`) **sebelum** mengedit naskah, atau langsung bereskan Fase 1 + 3 untuk 6 paper yang sudah diaudit dulu?
2. **Perlakuan `pyrovolakis2022multimodal`:** Mau tetap disitasi secara jujur (hanya fakta agregasi *arithmetic mean* segmen 10 s → 1 label MoodyLyrics) atau dihapus dari Bab I?
3. **Definisi rute `batch 540`:** Rute resmi yang mau dipakai di Bab I dan III: **4 rute** (Q3→Q1, Q1→Q4, Q4→Q1, Q2→Q4) atau **6 rute** penuh sesuai `PENJELASAN_KODE_DAN_GAP.md` (termasuk Q1→Q2)?
4. **Ikut perbaiki `progres_m01.typ` & `analyze_intra_song.py` dalam satu paket**, atau fokus ke folder `proposal-penelitian-andryano-123140205/` saja dulu?


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
