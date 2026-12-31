---
title: "Rencana Perbaikan 9 Temuan Sedang (#11 sampai #19) Bab I Pendahuluan"
type: plan
date: 2026-12-31
time_wib: "20:13"
status: implemented
category: naskah-latex
topic: "Perbaikan 9 Temuan Sedang (#11 sampai #19) QA Simulasi Sidang Bab I dan Sinkronisasi Bab II-III"
conversation_id: edfffacd-3f1b-4317-8e64-ce8ff7185b9d
source_artifact: "edfffacd-3f1b-4317-8e64-ce8ff7185b9d/implementation_plan_sedang_bab1.md"
daily_log: "[[2026-12-31]]"
prompt_history: "[[Prompt-2026-12-31]]"
paired_artifacts:
  - "[[BRIEF-2026-12-31-01-perbaikan-sedang-bab1-qa-sidang]]"
related_folders:
  - "proposal-penelitian-andryano-123140205/chapters/"
  - "Catatan-Memori/Catatan-Memori-Logs/11-Catatan-Belajar/04-Tanya-Jawab/"
  - "Catatan-Memori/Catatan-Memori-Logs/02-Daily-Logs/"
  - "Eksperimen/src/models/proposed_trajectory/"
related_files:
  - "proposal-penelitian-andryano-123140205/chapters/chapter-1.tex"
  - "proposal-penelitian-andryano-123140205/chapters/chapter-2.tex"
  - "proposal-penelitian-andryano-123140205/chapters/chapter-3.tex"
  - "proposal-penelitian-andryano-123140205/thesis.pdf"
  - "Catatan-Memori/Catatan-Memori-Logs/11-Catatan-Belajar/04-Tanya-Jawab/QA-Simulasi-Sidang-Bab-1.md"
tags:
  - todolist
  - plan-artifact
  - naskah-latex
  - status/implemented
---

> [!success] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-12-31, 20:13 WIB
> - **Topik Sesi:** Perbaikan 9 Temuan Sedang (#11 sampai #19) QA Simulasi Sidang Bab I dan Sinkronisasi Bab II-III
> - **Status:** Selesai (`implemented`)
> - **Sumber Artefak:** `edfffacd-3f1b-4317-8e64-ce8ff7185b9d/implementation_plan_sedang_bab1.md`
> - **Log Harian:** Daily Log: [[2026-12-31]] | Prompt History: [[Prompt-2026-12-31]]
> - **Pasangan Brief-Log:** [[BRIEF-2026-12-31-01-perbaikan-sedang-bab1-qa-sidang]]
> - **Folder Terkait:** `proposal-penelitian-andryano-123140205/chapters/`, `Catatan-Memori/Catatan-Memori-Logs/11-Catatan-Belajar/04-Tanya-Jawab/`, `Catatan-Memori/Catatan-Memori-Logs/02-Daily-Logs/`, `Eksperimen/src/models/proposed_trajectory/`
> - **Berkas Terkait:** `chapter-1.tex`, `chapter-2.tex`, `chapter-3.tex`, `thesis.pdf`, `QA-Simulasi-Sidang-Bab-1.md`
> - **Catatan Realisasi:** Q1 sampai Q6 (termasuk Q3 lewat `PROCEED` pada 20:31 WIB) disetujui dan seluruh Fase 0 sampai Fase 6 tuntas pada commit `0272a0f` (*checkpoint*) dan `42475a8` (`thesis.pdf` 78 halaman, `ExitCodes: x1=0 b=0 x2=0 x3=0`, tabel [[QA-Simulasi-Sidang-Bab-1]] 23/23 selesai).
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Rencana Perbaikan Komprehensif Temuan Sedang (`#11` sampai `#19`) Bab I Pendahuluan

## 1. Deskripsi Tujuan dan Kondisi Awal

Dokumen ini merancang rencana kerja bertahap (**Fase 0 sampai Fase 6**) untuk menuntaskan seluruh **9 temuan tingkat Sedang (`#11` sampai `#19`)** yang tersisa pada tabel peta prioritas di [[QA-Simulasi-Sidang-Bab-1]].

Rekapitulasi status awal sebelum eksekusi terhadap **23 temuan total** pada tabel tersebut:

- **Kritis (`#1` sampai `#10`):** 10 dari 10 **Selesai** (100%).
- **Minor (`#20` sampai `#23`):** 4 dari 4 **Selesai** (100%; `#23` selesai di Bab I).
- **Sedang (`#11` sampai `#19`):** **0 dari 9 Selesai** (0%). Inilah satu-satunya kelompok temuan yang masih terbuka sebelum naskah Bab I siap masuk Bimbingan #2 (6 Januari 2027) dan Seminar Proposal.
- **Total progres saat penyusunan rencana:** **14/23 selesai (60,9%)**, tersisa **9/23 (39,1%)**.

> [!NOTE]
> Pemeriksaan kondisi berkas kerja terkini (belum di-*commit*, pada `proposal-penelitian-andryano-123140205`) menemukan bahwa sebagian kecil isi temuan Sedang sudah bergeser baris atau sebagian teratasi saat penutupan temuan Kritis/Minor sebelumnya. Contohnya: kata `GPU` sudah hilang dari `chapter-1.tex` L20 tetapi masih tersisa di `chapter-2.tex` L104 dan `chapter-3.tex` L43; nomor baris Batasan #4 bergeser dari L49 ke L50; serta Subbab 1.5 bergeser dari L55 sampai L61 ke L56 sampai L63.

---

## 2. Grafik Penyelesaian dan Ketergantungan Antar-Fase

### 2.1 Progres Kumulatif Penyelesaian (23 Temuan Total)

```mermaid
xychart-beta
    title "Progres Kumulatif Penyelesaian Tabel QA Bab I (0 sampai 23 Temuan)"
    x-axis ["Awal", "Saat Ini", "Fase 0", "Fase 1", "Fase 2", "Fase 3", "Fase 4", "Fase 5", "Fase 6"]
    y-axis "Jumlah Temuan Selesai" 0 --> 23
    bar [0, 14, 14, 17, 19, 22, 23, 23, 23]
    line [0, 14, 14, 17, 19, 22, 23, 23, 23]
```

### 2.2 Kurva *Burndown* Sisa Temuan Sedang (`#11` sampai `#19`)

```mermaid
xychart-beta
    title "Penurunan Sisa Temuan Sedang per Fase (9 menuju 0)"
    x-axis ["Saat Ini", "Fase 0", "Fase 1", "Fase 2", "Fase 3", "Fase 4", "Fase 5", "Fase 6"]
    y-axis "Sisa Temuan Sedang" 0 --> 9
    bar [9, 9, 6, 4, 1, 0, 0, 0]
    line [9, 9, 6, 4, 1, 0, 0, 0]
```

### 2.3 Peta Ketergantungan Antar-Fase

```mermaid
flowchart TD
    F0["Fase 0: Audit Git, Bukti Sumber, dan Keputusan Desain"]
    F1["Fase 1: Subbab 1.1 (#11, #12, #17) - Selesai 17/23"]
    F2["Fase 2: Subbab 1.2 dan 1.3 (#13, #19) - Selesai 19/23"]
    F3["Fase 3: Subbab 1.4 dan 1.5 (#14, #16, #18) - Selesai 22/23"]
    F4["Fase 4: Lintas Bab II/III dan GPU/PyTorch (#15) - Selesai 23/23"]
    F5["Fase 5: Kompilasi LaTeX, Audit Bahasa, dan Cek Istilah"]
    F6["Fase 6: Pembaruan Tabel QA, Daily Log, dan Git Commit"]

    F0 --> F1
    F0 --> F2
    F0 --> F3
    F0 --> F4
    F1 --> F2
    F2 --> F3
    F3 --> F4
    F4 --> F5
    F5 --> F6
```

### 2.4 Gerbang Mutu per Temuan

```mermaid
stateDiagram-v2
    [*] --> Terbuka
    Terbuka --> Didesain: "Keputusan Fase 0 terkunci"
    Didesain --> Diedit: "Ubah file LaTeX sasaran"
    Diedit --> Dikompilasi: "xelatex + biber tanpa galat"
    Dikompilasi --> Diaudit: "Cek glosarium, sitasi, dan -nya"
    Diaudit --> Diedit: "Ditemukan galat atau inkonsistensi"
    Diaudit --> Selesai: "Lolos seluruh kriteria DoD"
    Selesai --> [*]
```

---

## 3. Matriks Induk 9 Temuan Sedang (`#11` sampai `#19`)

| No | Status Aktual Draf (31 Des 2026) | Lokasi Terkini | Fase | Berkas Disentuh | Risiko Utama Jika Dibiarkan | Kriteria Selesai (*Definition of Done*) |
| :--- | :--- | :--- | :---: | :--- | :--- | :--- |
| **#11** | Belum diperbaiki | `chapter-1.tex` L6 (P1 kalimat 2) | **Fase 1** | `chapter-1.tex` | Subjek kalimat rancu (seolah laporan IFPI yang menggeser konsumsi) dan klaim pergeseran tidak didukung tren historis | Dipecah jadi dua kalimat terpisah; klaim tanpa tren historis diubah ke pernyataan fakta saat ini berujukan `[bontempelli2022flowmoods, schweiger2025impact]` |
| **#12** | Belum diperbaiki | `chapter-1.tex` L6 (P1 kalimat 3 sampai 4) | **Fase 1** | `chapter-1.tex` | Frasa "pendekatan terpisah" bermakna ganda dan klaim MIR konvensional tidak bersitasi | Frasa diganti rumusan lugas satu makna serta diberi rujukan primer yang sesuai dari `references.bib` (`deldjoo2024content`, `ricci2011recommender`, `knees2016music`) |
| **#17** | Belum diperbaiki | `chapter-1.tex` L8 sampai L10 (transisi P2 ke P3) | **Fase 1** | `chapter-1.tex` | Alur melompat mundur dari celah trajektori ke sejarah MOODetector tanpa jembatan | Tersedia kalimat jembatan logis (Opsi A) sehingga alur progresif lurus |
| **#13** | Sebagian (di Bab III Subbab 3.5.3 hanya ada $H_0/H_1$ $\mathcal{S}$; tidak ada di Bab I maupun di uji manusia/Spearman) | `chapter-1.tex` L22 sampai L40, `chapter-3.tex` L165 sampai L166 dan L256 sampai L266 | **Fase 2** (+ sinkron Fase 4) | `chapter-1.tex`, `chapter-3.tex` | Penguji mempertanyakan dasar target 15%, alasan $M \in \{5,10,15\}$ dan 15 ulangan, absennya hipotesis kerja, kriteria ablasi, dan bias bila hasil negatif | Penunjuk hipotesis formal tertulis di Bab I dan dirinci lengkap ($H_0/H_1$ median Wilcoxon + Spearman) di Bab III; dasar 15% diberi label target operasional awal; parameter desain, kriteria ablasi, dan pelaporan hasil negatif tertulis tegas |
| **#19** | Belum diperbaiki | `chapter-1.tex` L25 sampai L40 | **Fase 2** | `chapter-1.tex` | Tidak jelas mengapa jumlah RM tepat tiga, klausa ganda di RM #2 dan #3, dan bentuk luaran kode/instrumen tidak dirinci | Ada kalimat pengantar pemetaan 3 tahap RM; klausa ganda di RM #2 dan #3 diperjelas agar mudah diuji satu per satu; luaran Tujuan #1 sampai #3 dirinci selaras kewajiban *Open Data* ITERA |
| **#14** | Sebagian (Bab III Subbab 3.6.3 sudah punya CLT + Aziz; tetapi belum ada *power analysis* dan rujukan `0,70` keliru memakai `ji2026assumption`) | `chapter-1.tex` L39 dan L50, `chapter-3.tex` L246 dan L257 sampai L266 | **Fase 3** (+ sinkron Fase 4) | `chapter-1.tex`, `chapter-3.tex` | Klaim validasi manusia dianggap lemah secara kekuatan statistik dan ambang reliabilitas tidak berdasar rujukan yang tepat | *Power analysis* sensitivitas untuk $N = 30$ (MDES) dicantumkan; status studi laboratorium awal (*pilot*) dan fungsi 6 pasang stimulus (durasi 15 sampai 20 menit) dijelaskan; ambang `0,70` diselaraskan sumbernya |
| **#16** | Sebagian (proksi 15,0 sampai 17,5 s & 42,0 sampai 44,5 s sudah muncul di Subbab 1.1; namun etika UU 27/2022, detail prosedur, dan 5 batasan penting masih salah tempat atau hilang) | `chapter-1.tex` L42 sampai L54 | **Fase 3** | `chapter-1.tex` | Batasan tidak melindungi peneliti saat sidang (terutama fitur akustik, model pembanding lain, non-lintas-dataset, dan sampel budaya lokal) | Etika UU 27/2022 dan detail prosedur dipindah/dirujuk ke Bab III; ditambahkan batasan fitur Librosa/PCA 12D, vektor trajektori linier, evaluasi utama khusus DEAM, pembanding tunggal + kontrol acak, cakupan $M$ dan rute, serta sampel lokal |
| **#18** | Belum diperbaiki | `chapter-1.tex` L56 sampai L63 | **Fase 3** | `chapter-1.tex` | Klaim prematur ("tervalidasi") sebelum eksperimen dijalankan dan salah objek ("pemodelan audio" alih-alih anotasi V-A) | Label *Manfaat Teoretis* dan *Manfaat Praktis* beserta penerimanya eksplisit; istilah diperbaiki; manfaat uji ablasi dan modul deterministik ditambahkan; nada klaim selaras kondisi proposal |
| **#15** | Sebagian (`GPU` sudah dihapus dari Bab I L20, tetapi `PyTorch` masih di Bab I L37; `GPU` masih ada di Bab II L104/L126 dan Bab III L43/L132/L135 padahal modul `proposed_trajectory/` murni NumPy/SciPy) | `chapter-1.tex` L37, `chapter-2.tex` L104 dan L126, `chapter-3.tex` L43 | **Fase 4** | `chapter-1.tex`, `chapter-2.tex`, `chapter-3.tex` | Gagal di *code walkthrough* (bobot 10% sidang akhir) bila penguji membuka `proposed_trajectory/` dan tidak menemukan satu pun `import torch` | `PyTorch`/`GPU` dihapus dari klaim inti Bab I/II dan dijelaskan akurat di Bab III sebagai akselerasi opsional CUDA pada *baseline* `stage2_selector.py` (sedangkan `proposed_trajectory/` memakai NumPy/SciPy/Pandas) |

---

## 4. Temuan Tambahan Lintas Berkas yang Disertakan

Audit menyeluruh menemukan **5 ketidaksesuaian lintas berkas** yang langsung memicu kelemahan pada `#13`, `#14`, dan `#15`:

> [!WARNING]
> 1. **Rujukan menggantung Bab I ke Subbab 3.6.5:** `chapter-1.tex` L39 menulis *"dengan kategori kekuatan merujuk Subbab~3.6.5"*, tetapi `chapter-3.tex` L256 sampai L266 belum memuat rentang kategori kekuatan korelasi Spearman.
> 2. **Ketidaksinkronan rujukan `Cronbach's Alpha ≥ 0,70`:** `chapter-3.tex` L257 dan `chapter-2.tex` L43 menyitasi `ji2026assumption` untuk ambang `0,70`. Berdasarkan [[71-Ji2026-Cronbach-Alpha-Bounds]], Ji et al. (2026) adalah pracetak batas identifikasi parsial saat ada data hilang (yang memakai tolok ukur `0,80` pada simulasinya), bukan rujukan konvensi ambang `0,70`.
> 3. **Klaim hasil prematur di Tabel 2.1:** `chapter-2.tex` L94 (baris `Penelitian Ini (2026)`) menulis *"reduksi $\mathcal{S} \ge 15\%$ dan validasi persepsi manusia ($p < 0{,}05$)"* pada kolom **Hasil Utama**, padahal eksperimen belum dijalankan.
> 4. **Simbol bobot tidak konsisten di Bab III:** `chapter-3.tex` L276 menulis `bobot penalti \lambda`, sedangkan Persamaan `(3.9)` memakai $(w_{\mathrm{audio}}, w_{\mathrm{traj}}, w_{\mathrm{bjc}})$.
> 5. **Notasi parameter Wilcoxon di Subbab 3.5.3:** `chapter-3.tex` L166 menulis hipotesis Wilcoxon dengan simbol rata-rata ($\mu_{\mathcal{S}}$), padahal uji peringkat bertanda Wilcoxon menguji median atau pergeseran lokasi selisih berpasangan ($\mathrm{Med}$).

---

## 5. Keputusan Desain (Terkunci Q1 sampai Q6)

1. **Q1 (`#11`, IFPI):** Opsi A. Hapus kata *"menggeser"* dan nyatakan sebagai fakta konsumsi saat ini berujukan `bontempelli2022flowmoods` dan `schweiger2025impact`.
2. **Q2 (`#17`, transisi P2 ke P3):** Opsi A. Pertahankan urutan paragraf saat ini dan sisipkan satu kalimat jembatan konseptual di awal P3.
3. **Q3 (`#13`, hipotesis & ambang 15%):** Disetujui via `PROCEED` (20:31 WIB). Tidak menaruh $H_0/H_1$ formal di Subbab 1.1; sisipkan hipotesis kerja ringkas di Subbab 1.3 yang menunjuk ke $H_0/H_1$ formal di Subbab 3.5.3 dan 3.6.5; beri label tegas **target operasional awal** (*provisional*) pada angka `15%`, $M \in \{5,10,15\}$, dan `15 ulangan` disertai rencana cadangan Subbab 3.7.
4. **Q4 (`#14`, `Cronbach's Alpha ≥ 0,70` & `N = 30`):** Opsi A. Pertahankan `N = 30` sebagai studi laboratorium awal (*pilot*) dengan MDES transparan, dan tulis `0,70` sebagai ambang operasional eksploratif dengan audit data hilang `ji2026assumption` tanpa menambah rujukan baru ke `references.bib`.
5. **Q5 (`#15`, `PyTorch`/`GPU`):** Disetujui. Hapus `berbasis PyTorch` dari Bab I Tujuan #1 dan `GPU` dari Bab II (`L104`, `L126`); jelaskan di Bab III bahwa `proposed_trajectory/` murni NumPy/SciPy/Pandas di CPU dan `torch` CUDA hanya akselerasi opsional `stage2_selector.py` dan replikasi Colab.
6. **Q6 (sinkronisasi lintas bab):** Disetujui. Seluruh 5 temuan tambahan Bagian 4 dibereskan di Fase 4.

---

## 6. Rincian Eksekusi per Fase

- **Fase 0:** Simpan *checkpoint commit* `0272a0f` untuk revisi Kritis/Minor sebelumnya; kunci hasil *power analysis* sensitivitas ($N = 30$, $\alpha = 0{,}05$, *power* $0{,}80$, $\mathrm{ARE} = 3/\pi \approx 0{,}955$: Wilcoxon $d_z \approx 0{,}465$ satu arah / $0{,}523$ dua arah; Spearman $|r_s| \approx 0{,}445$ / $0{,}492$); kunci 8 istilah glosarium baku dari [[QA-Simulasi-Sidang-Bab-1]].
- **Fase 1 (`#11`, `#12`, `#17`):** Pecah kalimat IFPI 2025, perjelas frasa *"pendekatan terpisah"* beserta sitasi `ricci2011recommender`, `knees2016music`, `deldjoo2024content`, dan sisipkan kalimat jembatan P2 ke P3 di `chapter-1.tex`.
- **Fase 2 (`#13`, `#19`):** Tambah pengantar 3 tahap RM, pecah subklausa `(a)/(b)` RM #2 dan #3, serta selaraskan Tujuan #1 sampai #3 (hipotesis kerja ringkas, justifikasi $M$ dan ulangan, label target awal 15%, kriteria ablasi, hasil negatif, dan luaran *Open Data* serta uji unit).
- **Fase 3 (`#14`, `#16`, `#18`):** Jelaskan durasi 6 pasang stimulus dan sensitivitas `N = 30`, restrukturisasi Subbab 1.4 menjadi 8 butir ruang lingkup murni, serta perbaiki label, objek, dan nada klaim di Subbab 1.5.
- **Fase 4 (`#15` + Q6):** Hapus klaim `PyTorch`/`GPU` di Bab I dan II, selaraskan `chapter-3.tex` Subbab 3.1, 3.4, 3.5.2, 3.5.3, 3.6.3, 3.6.5 (termasuk kategori kekuatan Spearman dan $H_0/H_1$), dan 3.7 (`\lambda` ke bobot komposit), serta perbaiki baris `Penelitian Ini (2026)` di Tabel 2.1.
- **Fase 5:** Kompilasi `xelatex -> biber -> xelatex -> xelatex`, pindai anti-slop/istilah/sintaks, dan verifikasi visual halaman kunci `thesis.pdf`.
- **Fase 6:** Perbarui status tabel [[QA-Simulasi-Sidang-Bab-1]] menjadi **23/23 selesai**, perbarui [[2026-12-31]], dan buat *commit* Git `42475a8`.

---

## 7. Rencana Verifikasi

1. Kompilasi penuh `xelatex -> biber -> xelatex -> xelatex` dan audit `thesis.log` serta `thesis.blg` (target 0 error, 0 undefined citation/reference).
2. Pindaian `Select-String` atas `chapter-1.tex` sampai `chapter-3.tex` untuk em dash (`—`), kata terlarang anti-slop, `PyTorch`, `GPU`, `\lambda`, dan frasa lama.
3. Inspeksi visual `thesis.pdf` pada halaman Bab I, Tabel 2.1, Gambar 2.1, Subbab 3.5.2 sampai 3.5.3, dan Subbab 3.6.2 sampai 3.7.
4. Verifikasi jumlah baris `🟡 **Sedang** = 0` dan `✅ **Selesai** = 23` di [[QA-Simulasi-Sidang-Bab-1]].

---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
