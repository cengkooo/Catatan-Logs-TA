---
title: "Audit Kecukupan 48 PDF (55 Entri Aktif) untuk Bab I sampai Bab III & Baseline Gaur (DMDD)"
type: plan
date: 2026-12-30
time_wib: "01:03"
status: analysis
category: referensi-audit
topic: "Audit Kecukupan 48 PDF untuk Bab I-III & Baseline Gaur DMDD"
conversation_id: e2313357-b5d0-401a-9077-75acf065b3d0
source_artifact: "e2313357-b5d0-401a-9077-75acf065b3d0/audit-kecukupan-48-pdf.md"
daily_log: "[[2026-12-30]]"
prompt_history: "[[Prompt-2026-12-30]]"
paired_artifacts:
  - "[[BRIEF-2026-12-30-01-padat-2b-dan-opsi-2-audit-sitasi]]"
related_todolist:
  - "[[01-Phase-01-Bab-1-Pendahuluan]]"
  - "[[02-Phase-02-Bab-2-Tinjauan-Pustaka]]"
  - "[[03-Phase-03-Bab-3-Metodologi-Desain]]"
  - "[[06-Task-Baseline-KNN-Gaur]]"
related_folders:
  - "proposal-penelitian-andryano-123140205/referensi/"
  - "proposal-penelitian-andryano-123140205/chapters/"
  - "Eksperimen/results/"
related_files:
  - "proposal-penelitian-andryano-123140205/references.bib"
  - "Eksperimen/results/tables/deam_intra_song_stats.json"
  - "Eksperimen/results/tables/dmdd_distribution_stats.json"
---

> [!info] Tindak Lanjut Keputusan Pengguna (30 Desember 2026)
> Dari 3 opsi pada kajian ini, pengguna memilih **Opsi 2** (tutup celah sitasi minor Bab II & III sambil menjaga rasio `>= 50%`), sedangkan **Opsi 3** (arsip `21_SynthesizRR.pdf`, `INDEX_REFERENSI.md`, dan sinkron backup `G:\My Drive`) **ditunda**. Rencana tindak lanjutnya tercatat di [[PLAN-2026-12-30-03-opsi-2-tutup-celah-sitasi-bab2-bab3]].

---

# Audit Kecukupan 48 PDF (`55` Entri Aktif) untuk Bab I sampai Bab III & Baseline Gaur (DMDD)

## Goal Description

Menjawab secara objektif apakah koleksi **48 PDF** di [proposal-penelitian-andryano-123140205/referensi/](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/referensi) (dan **55 entri aktif** pada [references.bib](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/references.bib) commit `5383227`) sudah memadai sebagai fondasi **Bab I, Bab II, Bab III**, serta **replikasi baseline Gaur & Donnelly pada DMDD (+ MSD-224)**.

**Vonis singkat: Sudah cukup dan kuat untuk maju ke Seminar Proposal (Sempro).** Tidak perlu lagi berburu paper tambahan hanya demi jumlah. Sisa pekerjaan paling bernilai justru bukan di daftar pustaka, melainkan merapikan alur narasi **`Padat-2A`** (Bab I), memperdalam sintesis **`Padat-3A`/`Padat-3B`** (Bab II), serta menuntaskan eksperimen bersih pada korpus DEAM.

---

## Matriks Kecukupan per Bagian

| Bagian | Sitasi Aktif | Status | Penilaian Berbasis Bukti | Celah / Catatan Kecil |
| :--- | :---: | :---: | :--- | :--- |
| **Bab I (Pendahuluan)** | 21 unik (28 token) | **9 / 10 (Sangat Kuat)** | Urgensi industri (`ifpi2025global`, `bontempelli2022flowmoods`, `schweiger2025impact`, `montecchio2020skipping`), riset mutakhir (`tomasi2023automatic`, `wilkins2025controllable`, `zeng2026moodaware`), validasi ruang Russell (`russell1980circumplex`, `belaref2026datadriven`), baseline & kelemahan DMDD (`gaur2023mooddynamic`, `gaur2024smooth`, `delbouys2018mood`, `bertinmahieux2011msd`), kritik statis (`wang2025remast`, `pyrovolakis2022multimodal`), kesenjangan metrik vs manusia (`daikoku2022agreement`, `lee2021crosscultural`), regulasi (`uu272022pdp`), statistik (`wilcoxon1945individual`). | Angka `18,76%` (`338/1.802`) adalah hasil EDA lokal sendiri (sudah benar dilabeli empiris mandiri). Fokus perbaikan Bab I ada pada alur paragraf (`Padat-2A`), bukan kekurangan referensi. |
| **Bab II (Tinjauan Pustaka)** | 33 unik (52 token), **18 baris** Tabel 2.1 | **9 / 10 (Sangat Kuat)** | Seluruh subbab `2.1.1` sampai `2.1.6` terpayungi sumber primer: sirkumpleks + revalidasi modern, *reaction lag* `mariooryad2015correcting`, fitur akustik + SSL (`muller2021fundamentals`, `knees2016music`, `panda2023audio`, `li2024mert`, `sun2025feature`, `liyanarachchi2025survey`), generalisasi lintas korpus (`dai2026predicting`), inersia transisi (`wang2025remast`), subjektivitas & PDMER (`yang2007music`, `zhang2025personalized`), serta arah rekomendasi sadar-mood terkini (`wilkins2025controllable`, `zeng2026moodaware`). | Belum ada **survei khusus *Automatic Playlist Generation* (APG) >= 2022** (survei yang ada saat ini berfokus pada MER: `panda2023audio`, `liyanarachchi2025survey`, `eerola2026metaanalysis`). Opsional saja untuk Sempro. |
| **Bab III (Metodologi)** | 31 unik (48 token) | **8 / 10 (Cukup Kuat)** | Dataset & anti-kebocoran kuat (`aljanaki2017developing`, `soleymani20131000songs`, `defferrard2017fma`, `mariooryad2015correcting`, `wen2026leakage`), PCA (`jolliffe2016principal`), ablasi (`meyes2019ablation`, `bendada2023scalable`), uji dengar & etika (`itur2015bs1116`, `likert1932technique`, `cronbach1951coefficient`, `wilcoxon1945individual`, `spearman1904proof`, `uu272022pdp`), serta 6 paper *library* Python (`librosa`, `scipy`, `scikit-learn`, `numpy`, `pandas`, `pytorch`). | Beberapa teknik disebut tanpa sitasi primer asal: **Yeo-Johnson** (`chapter-3.tex:69`), **IQR/Tukey** (`chapter-3.tex:69`), **asal algoritma KNN** (Cover & Hart 1967, saat ini merujuk `gaur2023mooddynamic`), **Teorema Limit Pusat (`N >= 30`)** dan batas **65 sampai 70 dB SPL** (`chapter-3.tex:240`). Semua tergolong minor kecuali penguji sangat ketat pada sitasi statistik. |
| **Baseline Gaur + DMDD (+ MSD-224)** | 5 sumber inti + 13 artefak hasil lokal | **9 / 10 (Sangat Kuat)** | Sumber lengkap: `gaur2023mooddynamic` (tesis OSU 2023, rujukan Tabel 2/3/15/18), `gaur2024smooth` (EvoMUSART 2024 LNCS 14633), `delbouys2018mood` (DMDD 18.644 lagu), `bertinmahieux2011msd` (MSD), dan `spotify2024webapi` (alasan sah kenapa 15 fitur Spotify + 52 fitur segmen tidak bisa diambil ulang sejak 27 Nov 2024). Artefak lokal mencakup `dmdd_distribution_stats.json`, CSV 4.500 run DMDD, CSV 1.800 run MSD-224, dua file Wilcoxon, *trivial baselines*, dan 5 plot. | **Risiko keselarasan bukan di PDF:** replikasi DMDD/MSD-224 adalah *sanity check* replikasi awal, **bukan** eksperimen komparatif utama di DEAM. Pastikan narasi tidak mencampur angka DMDD/MSD-224 dengan hasil DEAM (`deam_intra_song_stats.json` lokal sudah terbarui ke `18,76%`, `338/1.802`, `Δ = 0,1261`). |

---

## Rekonsiliasi Angka: 48 PDF vs 55 Entri `references.bib`

- **42 PDF aktif** di `referensi/` yang disitasi langsung di `references.bib`.
- **6 PDF arsip/belum disitasi** di `referensi/`:
  1. `21_artikel_2023_Synthesizrr...pdf` (sudah **dihapus** dari `references.bib` karena di luar domain MER/playlist).
  2. `28_artikel_2019_The Music Streaming Sessions Dataset.pdf` (Brost et al., 2019, tidak dipakai karena dataset utama penelitian ini DMDD + DEAM, bukan MSSD).
  3. `30_standar_2015_Recommendation ITU-R BS.1534-3.pdf` (MUSHRA, tidak dipakai karena protokol Bab III memakai BS.1116-3 / *blind A/B*).
  4. `42_artikel_2000_Mel Frequency Cepstral Coefficients...pdf` (Logan, 2000, dasar klasik MFCC, opsional).
  5. `43_artikel_1998_Tempo and Beat Analysis...pdf` (Scheirer, 1998, dasar klasik tempo/beat, opsional).
  6. `44_buku_2012_An Introduction to Audio Content Analysis...pdf` (Lerch, 2012, buku referensi audio, opsional).
- **13 entri non-PDF** di `references.bib` (`42 + 13 = 55`):
  - 4 klasik statistik (`spearman1904proof`, `likert1932technique`, `wilcoxon1945individual`, `cronbach1951coefficient`),
  - 4 buku/handbook berhak cipta (`yang2011music`, `knees2016music`, `muller2021fundamentals`, `ricci2022recommender`),
  - 3 paper/dataset tanpa salinan PDF lokal (`gaur2024smooth` karena tesis aslinya `01_` sudah ada, `panda2023audio`, `bertinmahieux2011msd`),
  - 2 sumber web resmi (`ifpi2025global`, `spotify2024webapi`).

> [!warning] Efek Margin Tipis Rasio Tabel 5.9 (`50,9%`)
> Pada titik `55` entri, **`2022-2026 = 28 / 55 (50,9%)`** hanya **+1 sumber** di atas ambang `50,0%`. Penambahan 2 rujukan klasik `< 2022` tanpa penyeimbang langsung menurunkan rasio ke `49,1%`.

---

## Ringkasan 3 Opsi yang Ditawarkan

1. **Opsi 1 (Freeze di 55 Entri):** kunci `references.bib` dan langsung lanjut `Padat-2A`/`3A`/`3B`.
2. **Opsi 2 (Tutup Celah Minor Bab II & III, Dipilih Pengguna):** tambah survei APG/`content-driven` + sitasi `Yeo-Johnson`/`Tukey`/`KNN` + penyeimbang `2024-2025` (plus CLT & `WHO-ITU H.870` pada rencana final [[PLAN-2026-12-30-03-opsi-2-tutup-celah-sitasi-bab2-bab3]]).
3. **Opsi 3 (Higiene Folder `referensi/` & Backup Drive, Ditunda):** arsipkan `21_SynthesizRR.pdf`, buat `INDEX_REFERENSI.md`, dan sinkronkan PDF `26_` sampai `48_` ke `G:\My Drive\Tugas Akhir\05_LITERATUR_DAN_REFERENSI`.
