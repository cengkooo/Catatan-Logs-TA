---
title: "Rencana Perbaikan Bab I (Pendahuluan) dan Sinkronisasi Lintas Bab"
type: plan
date: 2026-12-30
time_wib: "18:51"
status: implemented
category: naskah-latex
topic: "Perbaikan Bab I dan Sinkronisasi Bab II-III (Opsi A 540 Run)"
conversation_id: 4a01b266-a56d-4a5e-ae0b-8d6b3fc939f3
source_artifact: "4a01b266-a56d-4a5e-ae0b-8d6b3fc939f3/implementation_plan.md"
daily_log: "[[2026-12-30]]"
prompt_history: "[[Prompt-2026-12-30]]"
paired_artifacts:
  - "[[BRIEF-2026-12-30-03-perbaikan-bab1-dan-sinkronisasi-bab2-bab3]]"
related_folders:
  - "proposal-penelitian-andryano-123140205/"
  - "proposal-penelitian-andryano-123140205/chapters/"
  - "Eksperimen/code/"
  - "Eksperimen/results/tables/"
related_files:
  - "proposal-penelitian-andryano-123140205/chapters/chapter-1.tex"
  - "proposal-penelitian-andryano-123140205/chapters/chapter-2.tex"
  - "proposal-penelitian-andryano-123140205/chapters/chapter-3.tex"
  - "Eksperimen/code/analyze_intra_song.py"
  - "Eksperimen/results/tables/deam_intra_song_stats.json"
tags:
  - todolist
  - plan-artifact
  - naskah-latex
  - status/implemented
---

> [!success] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-12-30, 18:51 WIB
> - **Topik Sesi:** Perbaikan Bab I dan Sinkronisasi Bab II-III (Opsi A 540 Run)
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `4a01b266-a56d-4a5e-ae0b-8d6b3fc939f3/implementation_plan.md`
> - **Log Harian:** Daily Log: [[2026-12-30]] | Prompt History: [[Prompt-2026-12-30]]
> - **Pasangan Brief-Log:** [[BRIEF-2026-12-30-03-perbaikan-bab1-dan-sinkronisasi-bab2-bab3]]
> - **Folder Terkait:** `proposal-penelitian-andryano-123140205/`, `proposal-penelitian-andryano-123140205/chapters/`, `Eksperimen/code/`, `Eksperimen/results/tables/`
> - **Berkas Terkait:** `proposal-penelitian-andryano-123140205/chapters/chapter-1.tex`, `proposal-penelitian-andryano-123140205/chapters/chapter-2.tex`, `proposal-penelitian-andryano-123140205/chapters/chapter-3.tex`, `Eksperimen/code/analyze_intra_song.py`, `Eksperimen/results/tables/deam_intra_song_stats.json`
> - **Catatan Realisasi:** Selesai dijalankan pada commit proposal f344de3 dan 7c43d62 (Bab I tepat 8 halaman, Opsi A 4 rute, backend Biber 2.22). Rincian ada di [[BRIEF-2026-12-30-03-perbaikan-bab1-dan-sinkronisasi-bab2-bab3]].
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Rencana Perbaikan Bab I (Pendahuluan) dan Sinkronisasi Lintas Bab

## Tujuan

Memantapkan [chapter-1.tex](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/chapters/chapter-1.tex) dari status draf (~7,5–8/10) menjadi siap bimbingan/Sempro tanpa mengubah temuan eksperimen atau menambah referensi fiktif. Perubahan mencakup perbaikan logika metrik, sinkronisasi klaim lintas Bab I–III, keterlacakan artefak statistik DEAM, penyuntingan kalimat panjang sesuai gaya `bahasa-peneliti`, serta perapian tata letak PDF UNESCO agar tidak ada halaman 9 yatim.

```mermaid
flowchart TD
    D["Keputusan Pengguna (Rute, 540 Run, Target 7-8 Hal., Config)"] --> S1["1. Skrip & JSON EDA DEAM (analyze_intra_song.py)"]
    D --> S2["2. Revisi Substansi & Bahasa Bab I (chapter-1.tex)"]
    D --> S3["3. Sinkronisasi Bab II (chapter-2.tex)"]
    D --> S4["4. Sinkronisasi Bab III (chapter-3.tex)"]
    S1 --> V["5. Verifikasi: Stats, Sitasi, Pytest, XeLaTeX + BibTeX"]
    S2 --> V
    S3 --> V
    S4 --> V
    V --> P["6. Inspeksi Visual PDF (Bab I 7-8 Hal. Penuh, 0 Undef Ref)"]
```

---

## Status Keputusan & Jawaban Notebook Gaur DMDD

> [!NOTE]
> **Notebook replikasi Gaur DMDD (`gaur_dmdd_replication.ipynb`) TIDAK perlu dijalankan ulang.** Notebook tersebut sudah mencakup seluruh **12 rute dua arah** (diagonal, vertikal, dan horizontal) pada DMDD (4.500 playlist) dan MSD-224 (1.800 playlist) untuk memverifikasi perilaku baseline terhadap Tabel 15 dan Tabel 18 tesis Gaur. Perubahan **Opsi A** dan skema **540 *batch run*** hanya berlaku untuk **eksperimen komparatif utama di korpus DEAM pada tahap TA 2 nanti**. Satu-satunya skrip lokal yang dijalankan ulang dalam rencana ini adalah `analyze_intra_song.py` (CPU, hitungan detik) guna menambahkan `median_euclidean_displacement` ke JSON EDA DEAM.

Keputusan yang sudah dikunci:
1. **Rute resmi (Opsi A):** 4 rute yang mewakili seluruh jenis lintasan: **`Q3→Q1`** (diagonal kontinu), **`Q1→Q2`** (horizontal, tepat menguji rute terlemah Tabel 18 tesis Gaur `I--II` dan horizontal terendah replikasi DMDD `0,8985`), **`Q1→Q4`** (vertikal relaksasi), dan **`Q4→Q1`** (vertikal peningkatan energi).
2. **Skema perkalian `540 batch run`:**
   - **Benchmark komparatif (3 model):** `4 rute × 3 panjang (M ∈ {5, 10, 15}) × 3 model × 15 ulangan (seed/trial) = 540` daftar putar.
   - **Uji ablasi berpasangan (ON vs OFF):** `4 rute × 3 panjang × 15 ulangan = 180` pasangan konfigurasi (`360` total eksekusi).
   - **Stimulus uji dengar (`3.6.2`):** tetap **6 pasang** pada 3 rute (`Q3→Q1`, `Q1→Q4`, `Q4→Q1`) untuk menjaga durasi sesi 15 hingga 20 menit, disertai catatan eksplisit bahwa rute horizontal `Q1→Q2` dievaluasi penuh secara komputasional (bila ingin `Q1→Q2` ikut diuji manusia, bisa dinaikkan ke 8 pasang sebelum sesi TA 2).
3. **Target halaman & `1.6 Sistematika Penulisan`:** Ubah `1.6` menjadi daftar ringkas `enumerate` dan rapikan `1.1` agar Bab I pas **7–8 halaman penuh** tanpa halaman 9 yatim.
4. **Konfigurasi `config.sty`:** Biarkan `\hyphenpenalty=10000` **tetap sesuai template** (Komponen 4 dibatalkan).

> [!IMPORTANT]
> **Rencana ini tidak mengubah hasil replikasi DMDD/MSD-224 dan tidak menyentuh `references.bib`.** Kebijakan rasio kebaruan pustaka (Bab I–III: `34,4%` 2024–2026 vs Subbab 8.7 `>=70%`; `51,6%` 2022–2026 vs Tabel 5.9 `>=50%`) tetap ditangguhkan sampai konfirmasi Q4 ke dosen pembimbing.

> [!WARNING]
> **Catatan artefak lama:** berkas `Eksperimen/results/tables/batch_quadrant_experiments_deam.csv` yang ada sekarang adalah hasil **pra-patch** (`6 rute × 3 K × 3 M × 2 metrik × 5 trial = 540`) dan memang dijadwalkan diganti oleh eksperimen komparatif baru pada tahap TA 2 (`EXPERIMENT_LOG.md`). Berkas tersebut tidak dihapus atau ditimpa dalam revisi naskah ini.

---

## Perubahan yang Diusulkan

### Komponen 1: Keterlacakan Statistik DEAM (`Eksperimen/`)

#### [MODIFY] [analyze_intra_song.py](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/code/analyze_intra_song.py)
- Tambahkan perhitungan dan pencetakan `median_euclidean_displacement` ke dict `results["metrics"]` dan ringkasan terminal agar angka `median 0,1039` di Bab I memiliki sumber artefak JSON yang dapat diaudit saat *code walkthrough*.

```diff
             "mean_euclidean_displacement": float(np.mean(euclidean_displacement)),
+            "median_euclidean_displacement": float(np.median(euclidean_displacement)),
             "max_euclidean_displacement": float(np.max(euclidean_displacement)),
```

```diff
     print(
         f"Rata-rata Pergeseran Awal->Akhir: {results['metrics']['mean_euclidean_displacement']:.4f} "
+        f"(Median: {results['metrics']['median_euclidean_displacement']:.4f}; "
         f"Maks: {results['metrics']['max_euclidean_displacement']:.4f})"
     )
```

#### [MODIFY] [deam_intra_song_stats.json](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Eksperimen/results/tables/deam_intra_song_stats.json)
- Diregenerasi otomatis lewat eksekusi ulang `analyze_intra_song.py` (karena `DEAM_ROOT` terkonfigurasi dan `valence.csv` terverifikasi ada secara lokal). Kita akan memastikan nilai `median_euclidean_displacement` yang dihasilkan benar cocok dengan `0,1039` (jika berbeda, nilai di naskah mengikuti output terbaru skrip).

---

### Komponen 2: Revisi Substansi, Bahasa, dan Tata Letak Bab I

#### [MODIFY] [chapter-1.tex](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/chapters/chapter-1.tex)

Rincian perubahan per subbagian:

1. **Baris 2 (`\enlargethispage{25pt}`):** Hapus hack pemaksaan halaman 1 jika Bab I sudah pas tanpa perlu meluap.
2. **Subbab `1.1 Latar Belakang` (pemadatan + pemecahan kalimat > 35 kata):**
   - **Baris 7 (P1):** Pecah kalimat pertama (48 kata) menjadi 2 kalimat. Pastikan penggunaan istilah `"layanan streaming musik"` atau `"platform penyiaran musik digital"` konsisten di seluruh Bab I (disarankan konsisten dengan istilah yang dipakai di `chapter-2.tex` dan `chapter-3.tex`, sambil mencantumkan padanan Inggris pada kemunculan pertama).
   - **Baris 9 (P2):** Pecah kalimat panjang (38–41 kata), hilangkan pengulangan `turut` (2× berdekatan), dan tambahkan **1 kalimat penutup pembeda** bahwa studi *playlist/mood* terkini (*Flow Moods*, *Text2Playlist*, Tomasi et al., Wilkins et al., Zeng & Umrawal) belum memodelkan trajektori internal 2 Hz maupun kontinuitas batas *outro-intro*.
   - **Baris 11 (P3):** Pecah kalimat Belaref *Task 1* (42 kata) dan *Task 2* (36 kata) menjadi kalimat lebih ringkas; buang pengulangan `tersebut`.
   - **Baris 13 (P4):** Perbaiki atribusi penulis agar presisi: `Gaur~\cite{gaur2023mooddynamic} serta Gaur dan Donnelly~\cite{gaur2024smooth}` (karena tesis 2023 ditulis tunggal oleh Gaur).
   - **Baris 15 (P5):** Pecah kalimat 72 kata tentang analisis empiris DEAM menjadi 2–3 kalimat terpisah (cakupan data & jendela stabil 15,0–44,5 s → hasil pindah kuadran & jarak Euclidean → rentang dinamis *Arousal* dan *Valence*). Pecah pula kalimat Pyrovolakis (46 kata).
   - **Baris 17 (P6):**
     - Pertegas bahwa pada klip DEAM 45 detik, istilah *intro* dan *outro* merujuk pada **batas awal dan akhir segmen stabil sebagai proksi sambungan antarlagu** (bukan *intro/outro* struktural lagu penuh).
     - Ringkas detail angka replikasi DMDD & MSD-224 agar fokus pada temuan inti (dominasi diagonal vs anjloknya non-diagonal) lalu rujuk rincian lengkapnya ke `Subbab~3.5.4` (mengurangi beban baca 61 kata dan mencegah tumpang tindih dengan Tabel 3.1/3.2).
     - Seragamkan penamaan kuadran (gunakan `Q1--Q2` atau beri keterangan `kuadran I--II (Q1--Q2)` saat merujuk Tabel 18 tesis Gaur).
     - Kurangi pengulangan `tersebut` (3× → maks. 1× per paragraf).
   - **Baris 19 (P7):** Pecah kalimat Daikoku (56 kata) dan Lee (51 kata). Ubah urutan *"Penurunan matematis ... dengan demikian belum cukup"* menjadi *"Dengan demikian, penurunan matematis ... belum cukup"*. Pertahankan label `cukup/\textit{fair}` (`Kappa = 0,29`) yang benar.
   - **Baris 21 (P8):** Pertahankan kalimat *research gap* eksplisit sesuai aturan `AGENTS.md`, pecah kalimat kedua bila >30 kata.
3. **Subbab `1.2 Rumusan Masalah`:**
   - Tambahkan penulisan singkat `(\textit{Cumulative Boundary Jump Cost} / $\mathcal{CBJC}$)` pada RM2 agar notasi sudah dikenalkan sebelum dipakai di `1.3`.
   - Selaraskan frasa *"empat rute resmi"* (atau enam rute, sesuai keputusan pengguna).
4. **Subbab `1.3 Tujuan Penelitian` (butir 2 & 3):**
   - **Bug arah metrik:** Ganti *"tanpa menurunkan \textit{Evenness Index}"* menjadi **"tanpa menaikkan variansi \textit{Evenness Index} (keseragaman distribusi langkah)"** agar selaras dengan Persamaan (3.2) di `chapter-3.tex` (semakin kecil semakin baik).
   - **Redundansi $\mathcal{CBJC}$ vs $\mathcal{S}$:** Perjelas bahwa pada panjang daftar putar $M$ tetap, $\mathcal{CBJC} = (M-1)\mathcal{S}$ merupakan akumulasi linier dari jarak lompatan batas rata-rata ($\mathcal{S}$), sehingga uji signifikansi dilakukan pada $\mathcal{S}$ (dan $\mathcal{CBJC}$ dilaporkan sebagai beban lonjakan total lintas panjang daftar putar $M$).
   - **Perkalian `540 batch run` & daftar rute:** Tulis eksplisit `4 rute × 3 panjang (M ∈ {5, 10, 15}) × 3 model × 15 ulangan = 540` pada empat rute resmi (`Q3 ke Q1`, `Q1 ke Q2`, `Q1 ke Q4`, dan `Q4 ke Q1`), serta uji ablasi berpasangan `180 pasangan konfigurasi` (`360` total eksekusi).
   - **Butir 3 (`User Listening Study`):** Sebutkan secara jelas cakupan 3 rute stimulus (`Q3 ke Q1`, `Q1 ke Q4`, dan `Q4 ke Q1`) agar sinkron dengan `3.6.2`.
5. **Subbab `1.4 Batasan Penelitian`:**
   - Pertegas pada butir 2 bahwa segmen detik 15,0–44,5 (60 *timestamp*) digunakan sebagai **proksi batas *intro-outro*** karena korpus DEAM tidak menyediakan rekaman lagu utuh.
   - Cek konsistensi butir 4 (`minimal 30 responden ... 19 hingga 25 tahun`) dengan `3.6.3`.
6. **Subbab `1.6 Sistematika Penulisan`:**
   - Perbaiki judul `1.6.3` dari **`Bab III Metodologi Penelitian`** menjadi **`Bab III Metodologi`** (selaras dengan `\babbaru{BAB III METODOLOGI}{}` di [chapter-3.tex](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/chapters/chapter-3.tex#L1)).
   - Ubah format 5 `\subsubsection*` menjadi daftar `enumerate` ringkas untuk menghilangkan halaman 9 yang hanya terisi 6 baris.

---

### Komponen 3: Sinkronisasi Lintas Bab

#### [MODIFY] [chapter-2.tex](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/chapters/chapter-2.tex)
- **Baris 82 (Tabel 2.1, baris Daikoku et al. 2022):** Perbaiki label `moderat/wajar` menjadi `cukup/\textit{fair}` agar konsisten dengan [chapter-1.tex](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/chapters/chapter-1.tex#L19) dan skala Landis-Koch (0,21–0,40 = *fair*; 0,41–0,60 = *moderate*).
  ```diff
  - ...; kesepakatan antarmanusia moderat/wajar (rerata Kappa $= 0{,}29$).
  + ...; kesepakatan antarmanusia cukup/\textit{fair} (rerata Kappa $= 0{,}29$).
  ```
- **Baris 126 (Gambar 2.1 Kerangka Pemikiran):** Jika konfigurasi rute atau jumlah run ablasi diubah pada Keputusan #1/#2, selaraskan teks kotak evaluasi.

#### [MODIFY] [chapter-3.tex](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/chapters/chapter-3.tex)
- **Baris 23, 44, 161 (`3.1` & `3.5.2`):** Ganti daftar rute menjadi `Q3 ke Q1` (diagonal kontinu), `Q1 ke Q2` (horizontal lintas kuadran, menargetkan rute terlemah Tabel 18 tesis Gaur dan horizontal terendah replikasi DMDD), `Q1 ke Q4` (vertikal relaksasi), dan `Q4 ke Q1` (vertikal peningkatan energi). Tuliskan perkalian eksplisit: `4 rute × 3 panjang (M ∈ {5, 10, 15}) × 3 model × 15 ulangan = 540` daftar putar.
- **Baris 154 (`3.5.1`):** Tambahkan 1 kalimat pendek catatan hubungan matematis $\mathcal{CBJC} = (M-1)\mathcal{S}$ agar pembaca melihat mengapa uji Wilcoxon difokuskan pada $\mathcal{S}$ dan $\mathcal{CBJC}$ dipakai untuk perbandingan beban total lintas $M$.
- **Baris 220 (`3.5.5` Uji Ablasi):** Perbaiki kalimat *"pada seluruh 540 batch run"* menjadi **`180` pasangan konfigurasi (`360` total eksekusi: `4 rute × 3 panjang × 15 ulangan × 2 konfigurasi`)**.
- **Baris 234–235 (`3.6.2` Desain Stimulus):** Pertahankan 6 pasang stimulus pada 3 rute (`Q3 ke Q1`, `Q1 ke Q4`, `Q4 ke Q1`) dan tambahkan satu kalimat catatan bahwa rute horizontal `Q1 ke Q2` difokuskan pada evaluasi komputasional untuk menjaga durasi sesi 15 hingga 20 menit.

---

### Komponen 4: Konfigurasi Typografi (Tidak Diubah)

- [config.sty](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/config/config.sty) **dibiarkan tetap sesuai template** (`\hyphenpenalty=10000`). Perapian kerenggangan baris dilakukan lewat pemecahan kalimat panjang di `chapter-1.tex`.

---

## Rencana Verifikasi

### Pengujian Otomatis
1. **Regenerasi dan audit artefak EDA DEAM:**
   ```powershell
   python Eksperimen\code\analyze_intra_song.py
   Get-Content Eksperimen\results\tables\deam_intra_song_stats.json
   ```
   Pastikan `median_euclidean_displacement` tersedia dan cocok dengan nilai di `chapter-1.tex` (4 desimal).

2. **Unit test repositori eksperimen:**
   ```powershell
   python -m pytest Eksperimen\src\tests\test_baseline.py -q
   ```

3. **Audit otomatis Bab I (sitasi, panjang kalimat, diksi slop, konsistensi lintas bab):**
   Skrip Python satu baris untuk memverifikasi:
   - `0` missing citekeys di `chapter-1.tex`–`chapter-3.tex` terhadap `references.bib`;
   - Tidak ada kalimat >35 kata yang tersisa tanpa alasan daftar/rumus di `1.1`;
   - Tidak ada frasa terlarang `bahasa-inti` / em dash (`—`) di `chapter-1.tex`;
   - Tidak ada lagi `"tanpa menurunkan \textit{Evenness Index}"`, `"Metodologi Penelitian"` di `1.6.3`, maupun `"moderat/wajar"` pada baris Daikoku di `chapter-2.tex`.

4. **Kompilasi penuh LaTeX + BibTeX:**
   ```powershell
   Push-Location proposal-penelitian-andryano-123140205
   xelatex -interaction=nonstopmode thesis.tex
   bibtex thesis
   xelatex -interaction=nonstopmode thesis.tex
   xelatex -interaction=nonstopmode thesis.tex
   Pop-Location
   ```
   Cek `thesis.log` dan `thesis.toc`:
   - `0` error LaTeX, `0` undefined references, `0` BibTeX rerun warnings;
   - Jumlah peringatan `Underfull \hbox` di `chapter-1.tex` turun dibanding kondisi awal (`73`);
   - BAB I berakhir tepat pada halaman 7 atau 8 (tidak meluap beberapa baris ke halaman berikutnya).

### Verifikasi Manual & Visual
1. Baca visual seluruh halaman Bab I (dan halaman Tabel 2.1 Bab II + `3.5.1–3.5.5`/`3.6.2` Bab III) pada [thesis.pdf](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/proposal-penelitian-andryano-123140205/thesis.pdf) untuk memastikan:
   - Halaman terakhir Bab I terisi proporsional (tidak nyaris kosong);
   - Penomoran halaman UNESCO Tabel 8.4 tetap benar (awal bab *center-footer*, genap kiri atas, ganjil kanan atas);
   - Tidak ada spasi antar kata yang terlalu renggang secara mencolok.
2. Setelah eksekusi selesai, buat ringkasan hasil & bukti pengujian pada `walkthrough.md`.

---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
