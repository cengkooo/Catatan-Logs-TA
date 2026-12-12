---
title: "Sprint 6 (Fase B): Sidang Seminar Hasil (Semhas), Code Walkthrough, Revisi, & Open Data"
status: "TODO"
tags:
  - sprint
  - fase-b
  - semhas
  - sidang-akhir
  - code-walkthrough
  - open-data
window: "2027-05-26 → 2027-07-15"
deadline: 2027-06-30
updated: 2026-12-11
---


# 🎓 Sprint 6 (Fase B): Sidang Seminar Hasil, Code Walkthrough, Revisi, & Open Data

> [!info] Ketentuan Resmi Sidang Akhir (Semhas - TA 2) IF ITERA
> - **Sifat & Alokasi Waktu (Total 85 Menit):** **Tertutup** (5 menit pembukaan, **15 menit Presentasi + Demo**, **50 menit Tanya Jawab + Code Walkthrough**, 10 menit deliberasi, 5 menit pengumuman hasil).
> - **Bobot Penilaian TA 2:** Kualitas Laporan/Output (**30%**), Presentasi & Pertahanan (**20%**), **Code Walkthrough (10%)**, Proses Bimbingan (**20%**), Orisinalitas & Kontribusi (**20%**).
> - **Prasyarat Masuk Sprint 6:** Pendaftaran Semhas telah terkonfirmasi pada **Selasa, 25 Mei 2027** (dari [[Sprint-5-Riset-Semhas]]).
> - **Rencana Induk:** [[Roadmap-Sempro]] · [[Master-Dashboard]]

- **Status:** `TODO`
- **Window:** Rabu, 26 Mei sampai pertengahan Juli 2027 (Sidang **Juni 2027**, diikuti revisi & Open Data pasca-sidang)
- **Target Luaran:** Lulus Sidang Akhir (Semhas), berkas perbaikan (`daftar_perbaikan.pdf`) & yudisium lengkap, naskah final cetak bolak-balik UNESCO, serta rilis repositori publik Open Data maksimal 30 hari pasca-sidang.

---

## 🎯 Checklist Eksekusi Detail Sprint 6

### Blok 1: Penyusunan Slide Sidang Akhir & Skenario Demo Sistem (26 Mei – 2 Jun 2027)
- [ ] **S6-01** Penyusunan Dek Presentasi Sidang Akhir *(26–30 Mei)*
  - Bangun slide Sidang Akhir di `Slides/` mengikuti templat resmi Bentuk 1 IF ITERA (maksimal ~18 slide padat untuk jatah presentasi + demo 15 menit).
  - Fokus isi: ringkasan singkat latar belakang & gap, arsitektur 2-tahap + penyelarasan trajektori, hasil benchmark **540 *batch run*** (4 rute), hasil **Uji Ablasi** (`OFF` vs `ON` + Wilcoxon), hasil ***Blind A/B Listening Test*** ($N \ge 30$, Cronbach's Alpha, Spearman), serta kesimpulan menjawab 3 Rumusan Masalah.
- [ ] **S6-02** Penyiapan Paket Demo Live & Aset Audio *(31 Mei – 2 Jun)*
  - Siapkan skenario demo langsung (`smoke_test` / skrip komparasi rute lintas kuadran) yang berjalan cepat dan deterministik di laptop presentasi.
  - Siapkan 1 sampai 2 pasang klip sambungan 30 detik (Baseline Gaur vs Model Usulan) siap putar bila penguji ingin mendengar langsung efek *Boundary Jump* vs transisi halus.

### Blok 2: Latihan Presentasi 15 Menit & *Code Walkthrough* 10% (3 Jun – H-1 Sidang)
- [ ] **S6-03** Latihan Timer Presentasi + Demo *(Min. 3 kali dry-run)*
  - Target waktu: **13 menit 30 detik sampai 14 menit** (jangan pernah melampaui batas keras **15 menit**).
- [ ] **S6-04** Latihan **Code Walkthrough (Bobot 10%)** & Skenario *"What-If"*
  - Pastikan penguasaan penuh baris demi baris modul berikut (berdasarkan [[09-Peta-Kode-Code-Walkthrough]]):
    1. `EXPERIMENT/Code/baseline_gaur/src/deam_loader.py` (normalisasi `[1, 9]` -> `[-1, +1]`)
    2. `EXPERIMENT/Code/proposed_trajectory/src/trajectory_extractor.py` (60 timestamp stabil, *moving average* 3-timestamp, vektor `intro_va` & `outro_va`, `traj_vec`)
    3. `EXPERIMENT/Code/baseline_gaur/src/stage1_knn.py` (`calculate_target_waypoint`, `query_stage1_knn`, KD-Tree, filter duplikat)
    4. `EXPERIMENT/Code/proposed_trajectory/src/trajectory_alignment.py` (`composite_rerank_score`, $\mathrm{Sim}_{\mathrm{traj}}$, $\mathcal{BJC}$)
    5. `EXPERIMENT/Code/proposed_trajectory/src/proposed_generator.py` (alur 2-tahap, flag `trajectory_filter` ablasi)
    6. `EXPERIMENT/Code/proposed_trajectory/src/trajectory_metrics.py` ($\mathcal{S}$, $\mathcal{E}$, $\mathcal{CBJC}$) + `tests/` (`pytest`)
  - Latih jawaban untuk pertanyaan *"what-if"*: dampak perubahan $K$, bobot $w_{\mathrm{audio}}/w_{\mathrm{traj}}/w_{\mathrm{bjc}}$, ukuran jendela *moving average*, dan apa yang terjadi jika tidak memakai *song-level holdout split*.
- [ ] **S6-05** Pengingat Jadwal Sopan ke Dosen Pembimbing & 2 Penguji pada **H-3** dan **H-1** sebelum Hari H Sidang.

### Blok 3: Pelaksanaan Sidang Semhas, Revisi, Cetak Bolak-Balik, & Yudisium (Juni – Juli 2027)
- [ ] **S6-06** **Pelaksanaan Sidang Akhir / Semhas (Juni 2027)**
  - Catat seluruh arahan, temuan, dan daftar perbaikan dari 2 Penguji & Pembimbing segera setelah sidang ke [[01-Notulensi-Bimbingan]] dan `administrasi-ta/forms/02-sidang-akhir/daftar_perbaikan.tex`.
- [ ] **S6-07** Penyelesaian Revisi Pasca-Sidang Sesuai Klasifikasi Resmi ITERA:
  - **Revisi Minor:** Maksimal **14 hari kerja** (tata tulis, format, perbaikan referensi, tanpa mengubah Bab IV).
  - **Revisi Sedang:** Maksimal **30 hari kalender** (tambah analisis terbatas, perbaikan metodologi ringan).
  - **Revisi Mayor:** Maksimal **60 hari kalender** dengan izin Koordinator TA (pengulangan eksperimen atau perombakan Bab IV substansial).
  - *Peringatan keras:* Melewati tenggat revisi berakibat penahanan nilai hingga wajib mengulang sidang.
- [ ] **S6-08** ACC Revisi, Cetak Final Bolak-Balik UNESCO, & Berkas Yudisium
  - Pastikan `daftar_perbaikan.pdf` ditandatangani Pembimbing dan Penguji.
  - Cetak naskah final **wajib bolak-balik (*double-sided / mirror margins*)** pada kertas HVS 75 gsm ukuran UNESCO (`15,5 x 23 cm`) sesuai Pedoman TA Bab 8.
  - Lengkapi `pernyataan_sidang_yudisium.pdf`, `surat_cek_turnitin.pdf` (syarat bebas perpustakaan), dan seluruh unggahan repositori institusi/yudisium FTI ITERA.

### Blok 4: Kewajiban *Open Data* Pasca-Sidang (BAB 5.9 Pedoman TA ITERA)
- [ ] **S6-09** Publikasi Terbuka Artefak Riset *(Maksimal **30 hari kalender** setelah lulus sidang akhir)*
  - Rilis ke repositori publik (GitHub `Baseline-KNN-Gaur` / `proposed_trajectory` + Zenodo / Repositori ITERA):
    1. Seluruh kode sumber final beserta `pyproject.toml` / `requirements.txt` dan unit test (`pytest`).
    2. Manifest *song-level holdout split* (`deam_train_manifest.csv`, `deam_val_manifest.csv`, `deam_test_manifest.csv`).
    3. Hasil CSV/JSON agregat 540 *batch run*, hasil uji ablasi, plot 300 dpi, dan data kuesioner teranonimkan (`R01`–`R30`) sesuai UU PDP No. 27/2022 dan lisensi DEAM.
    4. Cantumkan tautan DOI/URL publik pada dokumentasi repositori dan laporan final bila diminta.

---

## 🗓️ Blok Kalender Spesifik Sprint 6 (Sinkron Google Calendar)

| Tanggal / Rentang | Jam (WIB) | Agenda Spesifik |
| :--- | :---: | :--- |
| **26–31 Mei** *(Sen–Jum)* | `08:30–11:00` | `[TA S6] S6-01:` Susun dek slide Sidang Akhir (18 slide) |
| **2–4 Jun** *(kec. 1 Jun libur)* | `08:30–11:00` | `[TA S6] S6-02:` Siapkan paket demo live & klip audio 30 detik |
| **7–11 Jun** *(Sen–Jum)* | `08:30–11:00`, `13:30–15:30` | `[TA S6] S6-03..04:` Dry-run 15 menit & latihan Code Walkthrough (10%) |
| **Rab, 9 Jun** | `14:00–15:30` | **`[BIMBINGAN TA 2 #8]` Dry-run slide + demo 15m & Code Walkthrough** |
| **14–15 Jun** *(Sen–Sel)* | `08:30–11:00` | `[TA S6] S6-05:` Simulasi Q&A 50 menit & pengingat penguji H-3/H-1 |
| **Rab, 16 Jun** | `09:00–12:00` | 🎓 **`[TARGET SIDANG SEMHAS]` Sidang Akhir Tertutup (85 Menit)** |
| **17–30 Jun** *(Sen–Jum)* | `08:30–11:00`, `13:30–15:30` | `[TA S6] S6-07..08:` Revisi pasca-sidang, cetak bolak-balik UNESCO & yudisium |
| **Rab, 30 Jun** | `14:00–15:30` | **`[BIMBINGAN ACC REVISI SEMHAS]` Pengesahan `daftar_perbaikan.pdf` & yudisium** |
| **1–15 Jul** *(Sen–Jum)* | `08:30–10:30` | `[TA S6] S6-09:` Publikasi Open Data GitHub/Zenodo ($\le 30$ hari pasca-sidang) |

---

## 🏁 Definition of Done (DoD) Sprint 6
1. Lulus Sidang Akhir (Semhas) di **Juni 2027**.
2. Seluruh revisi di `daftar_perbaikan.pdf` tuntas dan disahkan sebelum batas waktu klasifikasi revisi (14 hari kerja / 30 hari kalender / 60 hari kalender).
3. Naskah final tercetak bolak-balik UNESCO dan berkas yudisium (`pernyataan_sidang_yudisium.pdf`, `surat_cek_turnitin.pdf`) lengkap.
4. Seluruh kode, manifest split, dan data evaluasi terpublikasi secara terbuka (*Open Data*) maksimal **30 hari pasca-sidang**.
