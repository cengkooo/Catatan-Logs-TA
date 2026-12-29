---
title: "Rencana Perbandingan Skenario User Listening Study untuk Konsultasi Dosen Pembimbing"
type: plan
date: 2026-11-24
time_wib: "14:20"
status: implemented
category: manajemen-riset
topic: "Operasional Harian, User Study, Reorganisasi & Sitasi Russell"
conversation_id: c3f294d5-8a8d-4934-9438-5aa23e792970
source_artifact: "c3f294d5-8a8d-4934-9438-5aa23e792970/skenario_kuesioner_evaluasi_pengguna.md"
daily_log: "[[2026-11-24]]"
prompt_history: "[[Prompt-2026-11-24]]"
paired_artifacts:
  - "[[BRIEF-2026-11-24-01-plan-penjelasan-git-status-clean]]"
  - "[[BRIEF-2026-11-24-02-plan-penjelasan-mekanisme-auto-backup]]"
  - "[[BRIEF-2026-11-24-03-reorganisasi-eksperimen-todolist-panduan-bimbingan]]"
  - "[[BRIEF-2026-11-24-04-plan-evaluasi-kebutuhan-skill-dan-memori]]"
related_todolist:
  - "[[11-Task-Bedah-Paper-Referensi-Riset]]"
  - "[[13-Task-Rencana-Penguatan-Fundamental-Draft-Kedua-Skenario]]"
related_folders:
  - "Catatan-Memori/Catatan-Memori-Logs/"
  - "Catatan-Memori/Catatan-Memori-Logs/03-Bimbingan/"
  - "Catatan-Memori/Catatan-Memori-Logs/06-Naskah-Draft/"
related_files:
  - "Catatan-Memori/Catatan-Memori-Logs/03-Bimbingan/Lembar-Diskusi-Skenario-User-Study.md"
  - "Catatan-Memori/Catatan-Memori-Logs/06-Naskah-Draft/Opsi-Revisi-User-Study-Bab1-dan-Bab3.md"
tags:
  - todolist
  - plan-artifact
  - manajemen-riset
  - status/implemented
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-11-24, 14:20 WIB
> - **Topik Sesi:** Operasional Harian, User Study, Reorganisasi & Sitasi Russell
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `c3f294d5-8a8d-4934-9438-5aa23e792970/skenario_kuesioner_evaluasi_pengguna.md`
> - **Log Harian:** Daily Log: [[2026-11-24]] | Prompt History: [[Prompt-2026-11-24]]
> - **Pasangan Brief-Log:** [[BRIEF-2026-11-24-01-plan-penjelasan-git-status-clean]], [[BRIEF-2026-11-24-02-plan-penjelasan-mekanisme-auto-backup]], [[BRIEF-2026-11-24-03-reorganisasi-eksperimen-todolist-panduan-bimbingan]], [[BRIEF-2026-11-24-04-plan-evaluasi-kebutuhan-skill-dan-memori]]
> - **Catatan 09-todolist Terkait:** [[11-Task-Bedah-Paper-Referensi-Riset]], [[13-Task-Rencana-Penguatan-Fundamental-Draft-Kedua-Skenario]]
> - **Folder Terkait:** `Catatan-Memori/Catatan-Memori-Logs/`, `Catatan-Memori/Catatan-Memori-Logs/03-Bimbingan/`, `Catatan-Memori/Catatan-Memori-Logs/06-Naskah-Draft/`
> - **Berkas Terkait:** `Catatan-Memori/Catatan-Memori-Logs/03-Bimbingan/Lembar-Diskusi-Skenario-User-Study.md`, `Catatan-Memori/Catatan-Memori-Logs/06-Naskah-Draft/Opsi-Revisi-User-Study-Bab1-dan-Bab3.md`
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# 📋 Rencana Perbandingan Skenario User Listening Study untuk Konsultasi Dosen Pembimbing

## 📌 Deskripsi Tujuan (Goal Description)

Dokumen ini menyusun **tiga skenario metodologis pengujian persepsi pengguna (*User Listening Study*)** secara terpisah, komparatif, dan komprehensif. Tujuannya adalah memberikan amunisi diskusi akademis yang matang bagi mahasiswa (**Andryano**) saat berkonsultasi dengan Dosen Pembimbing (**Pak Hafiz Budi Firmansyah, S.Kom., M.Sc.**) untuk menentukan opsi mana yang paling ideal diterapkan pada Tugas Akhir.

Ketiga skenario ini membandingkan tingkat ketelitian ilmiah, beban teknis, risiko kelelahan pendengar (*listener fatigue*), dan dampaknya terhadap struktur penulisan **Bab 1 (Pendahuluan)** dan **Bab 3 (Metodologi)**.

---

## 🧭 Matriks Perbandingan 3 Skenario Konsultasi

```mermaid
graph TD
    A["Keinginan Pembimbing:<br/>Ada Uji Kuesioner Pengguna"] --> B["Skenario 1:<br/>Murni Metrik Objektif<br/>(Baseline Standar Awal)"]
    A --> C["Skenario 2 (REKOMENDASI):<br/>Uji Klip Transisi Batas 30s<br/>(Boundary Transition Blind Test)"]
    A --> D["Skenario 3:<br/>Uji Playlist Utuh 15 Menit<br/>(Full Playlist Experience)"]

    B -. Evaluasi .-> B1["Objektif 100%, 0 Responden, Cepat, Fokus Algoritma"]
    C -. Evaluasi .-> C1["Fokus The Boundary Jump, N=30, Uji Wilcoxon, 7 Menit/Responden"]
    D -. Evaluasi .-> D1["End-to-End Mood Arc, N=30, Risiko Fatigue, 20 Menit/Responden"]
```

| Parameter Analisis | Skenario 1: Murni Komputasional Objektif (Baseline Awal) | Skenario 2: Uji Klip Transisi Batas (Boundary Jump Test) — ⭐ *Rekomendasi* | Skenario 3: Uji Playlist Utuh (Full Mood-Arc Experience) |
| :--- | :--- | :--- | :--- |
| **Fokus Utama yang Diuji** | Penurunan matematis Smoothness Index ($\mathcal{S}$) dan Evenness ($\mathcal{E}$) di GPU. | Kehalusan sambungan detik akhir lagu $A$ ke detik awal lagu $B$ (*The Boundary Jump Problem*). | Keseluruhan perjalanan emosi dari lagu 1 sampai lagu 5 di sepanjang rute mood-arc. |
| **Bentuk Stimulus Audio** | Tidak ada audio yang diputar ke manusia (murni komputasi tensor PyTorch). | Potongan audio sambungan 30–45 detik (15 detik akhir lagu $A$ disambung 15 detik awal lagu $B$). | 2 versi playlist utuh (masing-masing 5 trek $\times$ 45 detik = 3,75 menit per playlist). |
| **Metode Pengujian** | Simulasi batch 540 query playlist di Python. | **Blind A/B Listening Test** (Responden mendengar Versi X vs Versi Y secara acak tanpa tahu algoritmanya). | **Blind A/B Listening Test** mendengarkan playlist penuh secara berurutan. |
| **Jumlah Responden Target** | 0 responden (tanpa kuesioner). | $N = 30$ responden (memenuhi *Central Limit Theorem* untuk uji statistik). | $N = 30$ responden pendengar aktif musik digital. |
| **Durasi per Responden** | 0 menit. | **Singkat & Efisien (± 5–7 menit)** untuk menilai 4 pasang transisi. | **Lama (± 15–20 menit)**, rentan kelelahan mendengar (*listener fatigue*). |
| **Risiko Ilmiah / Bias** | Rendah, namun dosen penguji bisa mendebat: *"Apakah metrik komputer dirasakan telinga manusia?"* | **Sangat Rendah.** Responden fokus 100% pada sambungan transisi tanpa terganggu selera genre lagu. | **Tinggi.** Penilaian transisi emosi rentan bias oleh selera genre, kesukaan artis, atau vokal lagu. |
| **Analisis Statistik** | Rata-rata, standar deviasi, dan uji t metrik $\mathcal{S}$ & $\mathcal{E}$. | **Wilcoxon Signed-Rank Test** ($p < 0.05$) + Korelasi Spearman metrik $\mathcal{S}$ vs Skor Manusia. | **Wilcoxon Signed-Rank Test** + ANOVA untuk pengaruh genre. |
| **Alokasi Waktu Pengerjaan** | TA 1 (Sempro) selesai. | **Desain protokol di TA 1 (Sempro)**; eksekusi pengumpulan data 30 orang di **TA 2**. | **Desain protokol di TA 1 (Sempro)**; eksekusi pengumpulan data di **TA 2**. |

---

## 🔍 Rincian Teknis Masing-Masing Skenario

### 🅰️ Skenario 1: Murni Evaluasi Komputasional Objektif (Status Quo)
* **Konsep:** Mempertahankan rancangan awal draf proposal di mana evaluasi murni berbasis metrik kuantitatif $\mathcal{S}, \mathcal{E}, \mathcal{B}$.
* **Argumen untuk Dosen:**
  > *"Pak, di paper acuan Shaurya Gaur dan Donnelly (2020 / Springer 2024), evaluasi model KNN mereka juga murni menggunakan metrik komputasional Smoothness dan Evenness tanpa user study. Dengan metrik objektif, hasil pengujian 100% bebas dari bias selera musik manusia dan dapat direplikasi secara instan (*reproducible*)."*
* **Dampak pada Naskah:**
  - Bab 1: RM 3 butir, TP 3 butir, Batasan 4 tetap mengecualikan user study.
  - Bab 3: Pengujian berhenti pada Subbab 3.5 (Metrik Matematis).

---

### 🅱️ Skenario 2: Uji Klip Transisi Batas (Boundary Jump Test) — ⭐ *Pilihan Paling Kuat & Realistis*
* **Konsep:** Responden hanya disajikan potongan sambungan transisi: **15 detik terakhir Lagu A + 15 detik awal Lagu B** (total 30 detik per klip).
* **Mengapa Skenario Ini Paling Unggul?**
  1. **Mengisolasi Inti Masalah:** Hipotesis utama Tugas Akhir Anda adalah memecahkan *The Boundary Jump Problem*. Menilai 30 detik sambungan adalah cara paling jujur menguji apakah telinga manusia merasa "kaget/tersentak" atau merasa transisinya "mengalir mulus".
  2. **Bebas Listener Fatigue:** Responden hanya butuh waktu 6 menit untuk mendengarkan 4 pasang transisi lintas kuadran (misal: Calm $\rightarrow$ Happy, Sad $\rightarrow$ Energetic). Responden tidak bosan sehingga data kuesioner jauh lebih valid dan reliabel.
  3. **Analisis Statistik Sangat Tajam:** Memungkinkan Anda menghitung korelasi kualitatif-kuantitatif: *"Apakah ketika Smoothness Index $\mathcal{S}$ turun 20%, skor kehalusan persepsi manusia juga naik secara signifikan ($p < 0.05$)?"*
* **Tiga Butir Pertanyaan Kuesioner (Skala Likert 1–5):**
  1. *Perceived Smoothness:* "Seberapa mulus pergantian antarlagu yang Anda dengarkan pada titik transisi?" (1 = Sangat kasar/menyentak, 5 = Sangat mulus/alami).
  2. *Acoustic Continuity:* "Seberapa nyaman kesinambungan energi dan tempo saat lagu berganti?" (1 = Sangat terputus, 5 = Sangat berkesinambungan).
  3. *Preference Choice:* "Di antara Versi X dan Versi Y, sambungan mana yang lebih Anda sukai untuk sebuah playlist perjalanan suasana hati?" (Pilihan biner: Versi X / Versi Y).
* **Dampak pada Naskah:**
  - Bab 1: Tambah RM 4, TP 4, dan revisi Batasan 4 menjadi pengujian laboratorium klip transisi $N \ge 30$.
  - Bab 3: Tambah Subbab 3.6 (Protokol Uji Klip Transisi, Skala Likert, dan Uji Wilcoxon).

---

### 🆎 Skenario 3: Uji Playlist Utuh (Full Mood-Arc Experience)
* **Konsep:** Responden mendengarkan keseluruhan lagu dalam playlist (misalnya 5 trek $\times$ 45 detik = hampir 4 menit per playlist), membandingkan Playlist Gaur vs Playlist Usulan secara *end-to-end*.
* **Tantangan Berat yang Perlu Disampaikan ke Dosen:**
  1. **Durasi Terlalu Panjang:** Untuk menguji 2 skenario rute mood secara A/B testing, satu responden harus mendengarkan $4 \text{ playlist} \times 4 \text{ menit} = 16 \text{ menit}$ audio non-stop! Sangat sulit mencari 30 mahasiswa yang mau fokus mendengarkan 16 menit tanpa melompat-lompat (*skip*).
  2. **Bias Subjektivitas Musik Tinggi:** Responden bisa memberi nilai jelek bukan karena transisinya kasar, melainkan karena mereka tidak suka instrumen biola di lagu ke-3 atau vokal di lagu ke-4. Ini mengaburkan validitas ilmiah algoritma Anda.
* **Dampak pada Naskah:**
  - Bab 1: Sama seperti Skenario 2, tetapi ruang lingkup pengujian mencakup perjalanan emosi sekuensial penuh.
  - Bab 3: Membutuhkan protokol pencegahan bias genre dan kuesioner yang lebih kompleks.

---

## ⚠️ Konfirmasi & Tinjauan Pengguna (User Review Required)

> [!IMPORTANT]
> **Strategi Komunikasi dengan Pembimbing (Pak Hafiz):**
> Saat mendiskusikan hal ini dengan Pak Hafiz, disarankan membawa lembar perbandingan ini dan menawarkan **Skenario 2** sebagai solusi jalan tengah terbaik:
> *"Pak, saya sudah menyusun 3 alternatif pengujian. Jika kita menguji playlist utuh (Skenario 3), durasinya mencapai 20 menit per orang dan rentan bias selera musik. Namun jika kita menguji segmen transisi 30 detik (Skenario 2), pengujian menjadi sangat tajam mengukur 'The Boundary Jump Problem', responden hanya butuh 6 menit, dan kita bisa menghitung uji signifikansi Wilcoxon serta korelasi metrik $\mathcal{S}$ terhadap persepsi manusia secara presisi di TA 2."*

---

## ❓ Pertanyaan Terbuka untuk Diskusi Pembimbing

1. **Format Mana yang Disetujui Pembimbing?**  
   Apakah Pak Hafiz lebih condong ke Skenario 2 (Klip Transisi 30s) atau Skenario 3 (Playlist Utuh)?
2. **Kapan Eksekusi Kuesioner Dimulai?**  
   Apakah pembimbing sepakat bahwa kuesioner cukup dirancang metodologinya di proposal (TA 1), lalu pengambilan data 30 orang dilaksanakan saat TA 2?
3. **Karakteristik Responden:**  
   Apakah cukup mahasiswa prodi Informatika ITERA (teknik purposive sampling) atau perlu kriteria khusus?

---

## 📋 Rincian Rencana Perubahan Berkas (Proposed Changes)

Untuk menjaga naskah proposal tetap fleksibel dan tidak mengubah teks utama sebelum ada keputusan dari Pak Hafiz, kita akan membuat berkas instrumen diskusi mandiri:

### Komponen 1: Pembuatan Dokumen Lembar Diskusi Pembimbing

#### [NEW] `Catatan-Memori/Catatan-Memori-Logs/03-Bimbingan/Lembar-Diskusi-Skenario-User-Study.md`
- Berkas ringkas 1 halaman siap cetak / siap buka di HP saat bimbingan dengan Pak Hafiz yang merangkum tabel perbandingan Skenario 1, 2, dan 3 beserta contoh butir pertanyaan kuesioner.

### Komponen 2: Draf Opsi Tambahan untuk Bab 1 & Bab 3 (Disimpan sebagai Opsi Cadangan)

#### [NEW] `Catatan-Memori/Catatan-Memori-Logs/06-Naskah-Draft/Opsi-Revisi-User-Study-Bab1-dan-Bab3.md`
- Menyiapkan teks *copy-paste* siap pakai jika Pak Hafiz menyetujui Skenario 2:
  - Formulasi Rumusan Masalah 4 & Tujuan Penelitian 4.
  - Redaksi revisi Batasan Masalah butir 4.
  - Draf Subbab 3.6 (Metodologi Evaluasi Subjektif).
  *(File utama `Bab-1-Pendahuluan.md` tetap stabil untuk pendaftaran Sempro sampai Anda mendapat lampu hijau resmi).*

---

## 🔍 Rencana Verifikasi (Verification Plan)

### Verifikasi Manual
1. Pastikan berkas [Lembar-Diskusi-Skenario-User-Study.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/03-Bimbingan/Lembar-Diskusi-Skenario-User-Study.md) mudah dibaca dalam waktu kurang dari 3 menit oleh pembimbing.
2. Pastikan naskah proposal utama di `06-Naskah-Draft/Bab-1-Pendahuluan.md` tetap konsisten dan tidak rusak menjelang submit berkas pendaftaran Sempro hari ini.


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
