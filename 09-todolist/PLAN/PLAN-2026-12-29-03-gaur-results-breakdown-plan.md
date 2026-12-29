---
title: "Rencana Bedah Hasil Replikasi Baseline Gaur dan Donnelly (2023)"
type: plan
date: 2026-12-29
time_wib: "18:27"
status: implemented
category: riset-baseline
topic: "Setup W&B/Colab, Replikasi Murni Gaur (DMDD) & Bedah Hasil"
conversation_id: 011303c0-e00f-4a4c-aa58-bac2a932adf9
source_artifact: "011303c0-e00f-4a4c-aa58-bac2a932adf9/gaur_results_breakdown_plan.md"
daily_log: "[[2026-12-29]]"
prompt_history: "[[Prompt-2026-12-29]]"
paired_artifacts:
  - "[[BRIEF-2026-12-29-01-replikasi-murni-gaur-dmdd-msd224]]"
related_todolist:
  - "[[06-Task-Baseline-KNN-Gaur]]"
  - "[[18-PLAN-LANJUTAN-2026-12-29-MANUAL-DAN-EKSEKUSI]]"
related_folders:
  - "Catatan-Memori/Catatan-Memori-Logs/"
  - "Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/"
  - "EXPERIMENT/"
  - "Eksperimen/"
  - "Eksperimen/code/"
  - "Eksperimen/results/"
  - "Eksperimen/src/"
related_files:
  - "Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/12-Bedah-Hasil-Replikasi-Gaur-2023.md"
  - "Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/README.md"
  - "Eksperimen/CHANGELOG.md"
  - "Eksperimen/code/plot_gaur_report.py"
  - "Eksperimen/results/EXPERIMENT_LOG.md"
  - "Eksperimen/results/figures/baseline_dmdd_traversal_plot.png"
  - "Eksperimen/src/notebooks/gaur_dmdd_replication.ipynb"
tags:
  - todolist
  - plan-artifact
  - riset-baseline
  - status/implemented
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-12-29, 18:27 WIB
> - **Topik Sesi:** Setup W&B/Colab, Replikasi Murni Gaur (DMDD) & Bedah Hasil
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `011303c0-e00f-4a4c-aa58-bac2a932adf9/gaur_results_breakdown_plan.md`
> - **Log Harian:** Daily Log: [[2026-12-29]] | Prompt History: [[Prompt-2026-12-29]]
> - **Pasangan Brief-Log:** [[BRIEF-2026-12-29-01-replikasi-murni-gaur-dmdd-msd224]]
> - **Catatan 09-todolist Terkait:** [[06-Task-Baseline-KNN-Gaur]], [[18-PLAN-LANJUTAN-2026-12-29-MANUAL-DAN-EKSEKUSI]]
> - **Folder Terkait:** `Catatan-Memori/Catatan-Memori-Logs/`, `Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/`, `EXPERIMENT/`, `Eksperimen/`, `Eksperimen/code/`, `Eksperimen/results/`, `Eksperimen/src/`
> - **Berkas Terkait:** `Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/12-Bedah-Hasil-Replikasi-Gaur-2023.md`, `Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/README.md`, `Eksperimen/CHANGELOG.md`, `Eksperimen/code/plot_gaur_report.py`, `Eksperimen/results/EXPERIMENT_LOG.md`, `Eksperimen/results/figures/baseline_dmdd_traversal_plot.png`, `Eksperimen/src/notebooks/gaur_dmdd_replication.ipynb`
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Rencana Bedah Hasil Replikasi Baseline Gaur dan Donnelly (2023)

## 1. Tujuan dan Keputusan Terkunci

Rencana ini menyusun satu paket dokumentasi hasil replikasi baseline Gaur dan Donnelly (2023) berdasarkan tiga sumber bukti yang telah diverifikasi:
1. **9 run cloud Weights & Biases (W&B)** pada proyek `andryanoshevchenkolimbong-itera/TA-123140205-KNN-GAUR-DEAM` (termasuk eksekusi Colab `Tesla T4` pada commit `c51c8bb`).
2. **Output notebook Colab** `gaur_dmdd_replication.ipynb` (commit `5f271af`, 559 KB).
3. **Berkas CSV dan JSON lokal** di `Eksperimen/results/` (distribusi DMDD, 4.500 daftar putar *mood-only*, 360 *trivial baselines*, dan 1.800 daftar putar irisan DMDD dengan *Million Song Dataset* / MSD Subset 224 lagu x 78 fitur).

Tiga keputusan pelaksanaan telah dikunci (tidak ada pertanyaan terbuka):

| Aspek | Keputusan Final |
| :--- | :--- |
| Gaya penulisan laporan | Ragam resmi akademik Indonesia sesuai skill `bahasa-peneliti` dan `bahasa-inti`, diselaraskan dengan terminologi serta notasi pada `chapter-1.tex` dan `chapter-3.tex` (kalimat pasif dan subjek "penelitian ini", tanpa kata ganti orang pertama/kedua, koma desimal `0,9593`, titik ribuan `18.644`, istilah asing *miring* dengan padanan Indonesia pada kemunculan pertama, tanpa em dash, tanpa paralelisme negatif, dan hanya memakai sitasi terverifikasi). |
| Berkas grafik asli | `Eksperimen/results/figures/baseline_dmdd_traversal_plot.png` **tidak dihapus dan tidak ditimpa**. Versi perbaikan visual disimpan dengan nama baru `gaur_dmdd_traversal_plot_v2.png` bersama 4 grafik baru beresolusi minimal 300 dpi. |
| Output notebook Colab (`5f271af`) | Salinan ber-output **diarsipkan** ke `arsip/colab_outputs_20261229/gaur_dmdd_replication_executed_5f271af.ipynb`, lalu `Eksperimen/src/notebooks/gaur_dmdd_replication.ipynb` dibersihkan memakai `nbstripout`. |

---

## 2. Temuan Kunci Hasil Audit Awal

### A. Peta 9 Run W&B Cloud

| Run ID | Nama Run | Commit / Mesin | Isi dan Status Validitas |
| :--- | :--- | :--- | :--- |
| `lfbhhn5f` | `legendary-shadow-1` | Tanpa commit (19 Nov 2026) | **Tidak valid (*dummy*).** Sisa templat CIFAR-100 (`acc=0,796`, `loss=0,151`). Wajib dicatat untuk diabaikan/diarsipkan. |
| `ogwewjyr` | `rose-violet-2` | `7c3dcdd` (`Tesla T4`) | `env-check` dari `colab_runner.ipynb` (bukan eksperimen). |
| `0ispu2jl` | `comfy-puddle-3` | `7c3dcdd` (`Tesla T4`) | **Sah.** `intra-song-eda` korpus DEAM (`338/1.802 = 18,76%`, `mean_disp = 0,1261`, `max_disp = 0,6004`, Artifact `deam-intra-song-stats:v0`). |
| `vljfq95r` | `hardy-tree-4` | `6c6fd3f` (`Tesla T4`) | `env-check` sebelum perbaikan `test_baseline.py`. |
| `b8kw65za` | `stellar-microwave-5` | `c51c8bb` (`Tesla T4`) | `env-check` final `gaur_dmdd_replication.ipynb`. |
| `qe1ub2bn` | `proud-bee-6` | `c51c8bb` (`Tesla T4`) | **Sah.** `dmdd-eda`: `18.644` lagu, `2.720` titik unik, `freq_max = 1.732` (cocok hingga 6 desimal Tabel 2 dan 3 Gaur, Artifact `dmdd-distribution-stats:v0`). |
| `t74l7g2t` | `frosty-meadow-7` | `c51c8bb` (`Tesla T4`) | **Sah.** `baseline-dmdd-single` (`dmdd_mood_only`, gambar, tabel, dan Artifact). |
| `k1824nxd` | `lucky-spaceship-8` | `c51c8bb` (`Tesla T4`) | **Sah.** `baseline-dmdd-batch` (4.500 daftar putar `dmdd_mood_only`, 3 tabel, dan Artifact). |
| `2k68s0wx` | `chocolate-resonance-9` | `c51c8bb` (`Tesla T4`) | **Sah.** `trivial-baselines-dmdd` (360 daftar putar dan Artifact). |

> [!WARNING]
> **Empat catatan transparansi yang wajib dicantumkan di laporan:**
> 1. **Selisih numerik GPU terhadap CPU:** pada metrik `cosine`, run Colab `Tesla T4` (`k1824nxd`) mencatat `PCC = 0,961119` dan `Var = 0,000836`, sedangkan CSV CPU lokal mencatat `PCC = 0,961285` dan `Var = 0,000832` (selisih presisi *floating-point* saat *tie-breaking*, sementara 4 metrik lain identik hingga 6 desimal).
> 2. **Hasil irisan DMDD dan MSD-224 belum terunggah ke W&B cloud:** cabang `millionsongsubset.zip` dilewati di Colab karena arsip belum tersedia pada Google Drive yang di-*mount*, sehingga data MSD-224 saat ini bersumber dari eksekusi CPU lokal.
> 3. **Sinkronisasi arsip Google Drive lokal:** Colab melaporkan arsip tersimpan di `/content/drive/MyDrive/Tugas Akhir/03_EKSPERIMEN_DAN_METRIK/gaur_dmdd_replication`, tetapi folder tersebut belum tampak di `G:\My Drive\` lokal.
> 4. **Sinkronisasi dokumen LaTeX (di luar lingkup eksekusi ini, dicatat sebagai tindak lanjut):** `chapter-1.tex` masih mencantumkan angka pra-perbaikan DEAM 540 *batch run* (`0,9894`, `0,9916`, `0,6720`, `0,7011`) dan `chapter-3.tex` masih mencantumkan spesifikasi `Python 3.10.x` / `RTX 3070 Ti` (sedangkan eksekusi aktual berlangsung pada Colab `Python 3.13.18` `Tesla T4` dan venv lokal `Python 3.11.15`). Naskah LaTeX **tidak diubah** pada rencana ini tanpa permintaan terpisah.

### B. Ringkasan Kecocokan terhadap Tesis Gaur (2023)

| Klaim Tesis Gaur (2023) | Bukti Data Replikasi | Status |
| :--- | :--- | :--- |
| Tabel 2 dan 3 (`18.644` lagu, `2.720` titik unik, frekuensi maks `1.732`, distribusi kuadran) | Cocok hingga 6 desimal (`dmdd_distribution_stats.json`) | Tereplikasi penuh |
| §9.1 Fig. 17: `Cosine` menurunkan keseragaman (*evenness*) dibandingkan *p-norms* | DMDD *mood-only*: `Cosine Var = 0,000832` dibandingkan `Euclidean = 0,000121` (sekitar 7 kali lebih tinggi); MSD-224: `0,012844` dibandingkan `0,006825` | Terkonfirmasi |
| §9.1 Tabel 13: metrik tahap kedua tidak mengubah *Mood PCC* secara signifikan | Uji Wilcoxon MSD-224: seluruh 10 pasangan `p > 0,22` | Terkonfirmasi |
| §9.1 Tabel 14: `Jaccard` terendah pada *Audio PCC* | MSD-224: `Jaccard = 0,3281` dibandingkan `Euclidean = 0,3533` | Terkonfirmasi |
| §9.2 Tabel 15 (`Deezer`): keruntuhan ke `1-NN` efektif | DMDD *mood-only* `Euclidean`: `K = 3, 7, 11, 15, 19` identik (`0,95933`, `Var = 0,000121`) | Terkonfirmasi |
| §9.3 Fig. 20 sampai 21: pertukaran (*trade-off*) saat `K` meningkat | MSD-224 `K = 3 -> 7 -> 11`: *Mood PCC* `0,7302 -> 0,6652 -> 0,5984`; *Audio PCC* `0,3399 -> 0,3544 -> 0,3656` | Terkonfirmasi |
| §9.4 Fig. 22: penurunan kelurusan saat `N` bertambah | DMDD `N = 5 -> 12 -> 19`: `0,9867 -> 0,9497 -> 0,9416`; MSD-224 `N = 5 -> 12`: *Mood* `0,7499 -> 0,5793` | Terkonfirmasi |
| §9.6 Tabel 18: rute diagonal paling mulus | DMDD: diagonal `0,9979` > horizontal `0,9450` > vertikal `0,9351`; MSD-224: diagonal `0,8892` > vertikal `0,6013` > horizontal `0,5033` | Terkonfirmasi |
| Nilai absolut Tabel 15 (`Deezer` `0,9336`, `Var = 0,000311`; MSD `0,8734`) | Replikasi `K=7, N=12`: DMDD `0,9497` (`Var = 0,000134`); MSD-224 `0,5752` (`random = 0,6311`, `p = 0,715`) | Berbeda karena keterbatasan sampel 224 lagu dan jumlah percobaan |
| Fitur audio Spotify (15 fitur) dan segmen audio (52 fitur, §9.5) | Akses API dibatasi (`403 Forbidden` sejak 27 November 2024) | Tidak dapat direplikasi |

### C. Cacat Visual pada Grafik Asli

Berkas `Eksperimen/results/figures/baseline_dmdd_traversal_plot.png` tetap dipertahankan sebagai artefak asli, tetapi memiliki dua cacat tata letak:
- Judul bagian atas terpotong di sisi kanan (`...Mood-On`).
- Kotak legenda pada pojok kiri bawah menimpa label `Q3: Sad / Depressed`.

---

## 3. Perubahan yang Diusulkan

### Komponen 1: Arsip dan Pembersihan Notebook Colab

1. Salin `Eksperimen/src/notebooks/gaur_dmdd_replication.ipynb` (559 KB beserta seluruh output Colab `5f271af`) ke `arsip/colab_outputs_20261229/gaur_dmdd_replication_executed_5f271af.ipynb` (di luar repositori `Eksperimen/`, tidak menghapus riwayat Git).
2. Jalankan `nbstripout` pada `Eksperimen/src/notebooks/gaur_dmdd_replication.ipynb` dan pastikan struktur JSON tetap sah serta seluruh `outputs` kosong.

### Komponen 2: Skrip Visualisasi Reproduksi 300 dpi

#### [NEW] `Eksperimen/code/plot_gaur_report.py`
Menghasilkan lima gambar PNG beresolusi 300 dpi (lebar proporsional halaman UNESCO 15,5 cm x 23 cm, teks Bahasa Indonesia baku, koma desimal bila relevan, tanpa angka *hardcode*) langsung dari CSV/JSON pada `Eksperimen/results/`:
1. `gaur_dmdd_traversal_plot_v2.png` (versi perbaikan visual dengan judul dua baris terbungkus dan legenda di luar bidang sumbu; **berkas asli `baseline_dmdd_traversal_plot.png` tidak disentuh**).
2. `gaur_dmdd_quadrant_skew.png` (perbandingan jumlah lagu terhadap jumlah titik koordinat unik per kuadran DMDD: `Q1` sampai `Q4`).
3. `gaur_evenness_cosine_vs_pnorms.png` (perbandingan variansi *Evenness* lima metrik antara DMDD *mood-only* dan MSD-224).
4. `gaur_msd224_k_tradeoff.png` (kurva dua panel *trade-off* `K = 3, 7, 11` antara *Mood PCC* dan *Audio PCC* untuk `N = 5` dan `N = 12`).
5. `gaur_12routes_heatmap.png` (peta panas *Mood PCC* pada 12 rute dua arah untuk DMDD *mood-only* dan MSD-224).

### Komponen 3: Laporan Akademik Bedah Hasil

#### [NEW] `Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/12-Bedah-Hasil-Replikasi-Gaur-2023.md`
Disusun dengan kaidah `bahasa-peneliti` dan `bahasa-inti`, selaras dengan gaya naskah `chapter-1.tex` serta `chapter-3.tex`:
- **Ragam dan ejaan:** ragam resmi, kalimat pasif atau subjek "penelitian ini", tanpa kata ganti orang pertama/kedua, koma desimal dan titik ribuan, istilah asing *miring* beserta padanan Indonesia pada kemunculan pertama, satu istilah per konsep (`daftar putar`, `titik acuan`, `ruang Valence-Arousal`, `korpus DEAM`, `dataset DMDD`, `model acuan Gaur dan Donnelly`, `Linearity Smoothness`, `Evenness Index`, `Wilcoxon Signed-Rank Test`).
- **Kejujuran sitasi:** hanya merujuk sumber primer yang telah diverifikasi pada repositori (`Gaur dan Donnelly, 2023/2024`, `Delbouys et al., 2018`, `Aljanaki et al., 2017`, `Bertin-Mahieux et al., 2011`). Klaim tanpa rujukan terverifikasi ditandai `[RUJUKAN DIPERLUKAN]`.
- **Struktur bagian:**
  1. Ringkasan Eksekutif Replikasi (temuan inti dan posisi terhadap riset utama).
  2. Audit Validitas Run W&B Cloud dan Lingkungan Eksekusi (tabel 9 run, peringatan `lfbhhn5f`, selisih GPU `Tesla T4` terhadap CPU lokal, serta catatan Drive).
  3. Metodologi Verifikasi dan Konfigurasi Replikasi.
  4. Hasil Kuantitatif dan Perbandingan terhadap Tesis Gaur (2023): distribusi DMDD, efek keruntuhan `K` (`1-NN`), perbandingan keseragaman `Cosine` terhadap *p-norms*, *trade-off* emosi terhadap audio pada MSD-224, pengaruh panjang daftar putar `N`, arah rute dua arah, serta uji Wilcoxon dan *trivial baselines* (menyematkan kelima gambar baru).
  5. Inspeksi Kualitatif Daftar Putar Tunggal (`Q3 -> Q1`, Foo Fighters hingga Taylor Swift dari `baseline_euclidean_dmdd_playlist.csv`).
  6. Pembahasan, Keterbatasan Replikasi, dan Implikasi bagi Penelitian (Spotify `403`, ukuran MSD penuh 280 GB, 893 lagu yang hilang, derau sampel kecil 224 lagu, serta alasan transisi ke korpus DEAM beranotasi dinamis 2 Hz).
  7. Paragraf Rujukan Siap Adaptasi ke Naskah Tugas Akhir (draf ringkas berstandar `chapter-1.tex` / `chapter-4.tex` + daftar ketidaksinkronan angka lama di `chapter-1.tex` dan spesifikasi `chapter-3.tex`).

#### [MODIFY] Dokumentasi Pelacak Eksperimen
- `Catatan-Memori/Catatan-Memori-Logs/05-Eksperimen/README.md`: menambahkan tautan ke `12-Bedah-Hasil-Replikasi-Gaur-2023.md` dan status audit W&B.
- `Eksperimen/CHANGELOG.md`: mencatat penambahan `plot_gaur_report.py`, pengarsipan dan pembersihan `gaur_dmdd_replication.ipynb`, serta ID run W&B cloud.
- `Eksperimen/results/EXPERIMENT_LOG.md`: mencatat run ID W&B sah (`qe1ub2bn`, `t74l7g2t`, `k1824nxd`, `2k68s0wx`, `0ispu2jl`), selisih numerik GPU terhadap CPU, dan peringatan `lfbhhn5f`.

---

## 4. Rencana Verifikasi

### Verifikasi Otomatis
```powershell
$py = "C:\dev\venvs\ta-experiment\Scripts\python.exe"
$exp = "D:\Kuliah\Semester 7\Tugas Akhir\Proposal Tugas Akhir\Eksperimen"
Set-Location $exp
& $py -m py_compile code\plot_gaur_report.py
& $py -m ruff check code\plot_gaur_report.py
& $py code\plot_gaur_report.py
```
- Pemeriksaan arsip: pastikan ukuran `arsip/colab_outputs_20261229/gaur_dmdd_replication_executed_5f271af.ipynb` utuh (559.014 byte) dan `Eksperimen/src/notebooks/gaur_dmdd_replication.ipynb` valid JSON tanpa `outputs`.
- Pemeriksaan gambar asli: pastikan `baseline_dmdd_traversal_plot.png` tidak berubah (*hash*/ukuran tetap 291.329 byte).
- Inspeksi visual: buka kelima PNG baru dengan `read_file` untuk memastikan tidak ada teks terpotong atau legenda bertumpuk.
- Audit bahasa dan data: periksa ulang seluruh angka pada `12-Bedah-Hasil-Replikasi-Gaur-2023.md` terhadap berkas CSV/JSON/W&B, serta jalankan pindai aturan `bahasa-inti` dan `bahasa-peneliti` (nol em dash, nol kata slop, nol kata ganti orang, nol paralelisme negatif, dan koma desimal konsisten).

### Verifikasi Manual Pengguna
1. Membuka folder `Tugas Akhir/03_EKSPERIMEN_DAN_METRIK/gaur_dmdd_replication/` pada Google Drive peramban untuk memastikan sinkronisasi ke `G:\My Drive\`.
2. Mengarsipkan atau menghapus run *dummy* `legendary-shadow-1` (`lfbhhn5f`, CIFAR-100) pada antarmuka W&B agar papan pantau bersih saat bimbingan.
3. Meninjau `git diff` dan melakukan *commit/push* setelah seluruh berkas selesai diverifikasi (tidak ada *commit* otomatis tanpa instruksi).


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
