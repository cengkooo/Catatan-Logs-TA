---
title: "Q&A Bab 1: Fungsi dan Urgensi Kalimat Ruang Valence-Arousal"
tags:
  - note/tanya-jawab
  - learning-qa
  - sidang-bab-1
  - bab-1
  - valence-arousal
topik: "Audit Paragraf 3 Bab 1 (Ruang Valence-Arousal)"
status: "berkembang"
rujukan_paper:
  - "[[03-Russell1980-Circumplex-Model]]"
  - "[[13-Cardoso2011-MOODetector-Prototype]]"
  - "[[23-Belaref2024-Data-Driven-Russell-Circumplex]]"
  - "[[07-Eerola2026-Meta-Analysis-MER]]"
created: 2027-01-02
updated: 2027-01-02
---

# Q&A Bab 1: Fungsi dan Urgensi Kalimat Ruang Valence-Arousal

- **Topik:** `Audit Paragraf 3 Bab 1 (Ruang Valence-Arousal)`
- **Status Pemahaman:** `berkembang`
- **Acuan Draf:** `proposal-penelitian-andryano-123140205/chapters/chapter-1.tex` (Subbab 1.1 paragraf 3)
- **Terkait:** [[QA-Simulasi-Sidang-Bab-1]] (catatan terpisah sesuai permintaan)
- **Prinsip Sesi:** Seluruh jawaban bertumpu hanya pada isi, data, sitasi, dan logika yang tertulis di `chapter-1.tex`, tanpa menambah alasan atau sumber di luar draf.

---

## Kutipan Paragraf Sasaran

> Untuk memodelkan trajektori dinamis *mood* tersebut secara terukur, diperlukan ruang representasi afektif kontinu yang tervalidasi. Pemetaan daftar putar berbasis kurva emosi dalam ruang tersebut dirintis sejak prototipe MOODetector (`cardoso2011moodetector`) menggunakan koordinat dua dimensi *Valence-Arousal* pada model sirkumpleks Russell (`russell1980circumplex`). Fondasi dimensional ini tetap kuat secara komputasional. Belaref et al. (`belaref2026datadriven`) menyebutkan bahwa representasi laten *Transformer* mampu merekonstruksi urutan sirkular delapan emosi primer dan menempatkan 21 dari 28 istilah emosi (75%) dalam deviasi sudut $\Delta\theta < 30^\circ$ terhadap rujukan manusia, meski pengujian tersebut terbatas pada audio ucapan dan teks sintetis. Pada domain musik secara langsung, meta-analisis Eerola dan Anderson (`eerola2026metaanalysis`) atas 34 studi dan 290 model pengenalan emosi musik (2014 sampai 2024) melaporkan korelasi model terbaik mencapai $r = 0{,}669$ untuk *Valence* dan $r = 0{,}809$ untuk *Arousal*. **Temuan lintas studi ini menguatkan validitas operasional ruang *Valence-Arousal* dalam pemodelan emosi musik sekaligus menegaskan bahwa dimensi *Valence* lebih menantang diprediksi dibandingkan *Arousal*.**

---

## Pertanyaan #1: Guna, keterhubungan, *novelty*, pilihan dimensi, urgensi, dan dukungan fondasi TA

**Pertanyaan Penguji:**
1. Apa guna kalimat penutup paragraf 3 tersebut?
2. Kalimat itu terhubung ke bagian mana di Bab 1?
3. Apakah terhubung ke *novelty* penelitian?
4. Di Bab 1 apakah dijelaskan penelitian memakai *Valence* saja, *Arousal* saja, atau keduanya?
5. Apa urgensinya, dan apakah mendukung fondasi TA?

**Jawaban Berbasis Draf `chapter-1.tex`:**

| Aspek yang Ditanyakan | Status di Draf `chapter-1.tex` | Penjelasan Singkat |
| :--- | :--- | :--- |
| Guna kalimat | Campuran (kuat di klausa 1, menggantung di klausa 2) | Klausa pertama (*"menguatkan validitas operasional ruang Valence-Arousal"*) memberi justifikasi ilmiah atas pemilihan ruang koordinat kontinu dua dimensi Russell. Klausa kedua (*"dimensi Valence lebih menantang diprediksi dibandingkan Arousal"*) tidak ditindaklanjuti di sisa Bab 1. |
| Keterhubungan antarbagian | Parsial | Menjembatani paragraf 2 (*energy-valence*, label *mood* diskrit, studi yang belum mengukur *Valence-Arousal*) menuju paragraf 4 sampai 6 (DMDD dengan $\bar{v}, \bar{a}$, analisis intra-klip DEAM, dan jarak Euclidean $\mathcal{BJC}$) serta Subbab 1.4 butir 3. Klausa kesulitan prediksi *Valence* tidak terhubung ke RM, Tujuan, maupun Batasan. |
| Keterhubungan ke *novelty* | Tidak langsung | *Novelty* di akhir Subbab 1.1 ialah membandingkan trajektori dinamis *mood* dalam lagu terhadap *static-point matching* dan mengukur kenyamanan dengar manusia. Ruang *Valence-Arousal* hanya prasyarat fondasi karena MOODetector (2011) dan Gaur & Donnelly sudah memakainya. |
| *Valence*, *Arousal*, atau keduanya? | Keduanya (baru eksplisit di bagian lain) | Tertulis eksplisit di Subbab 1.4 butir 3 (*"ruang koordinat afektif dibatasi pada model sirkumpleks dua dimensi ortogonal Russell (Valence dan Arousal) dalam rentang $[-1{,}0, +1{,}0]$"*), serta tersirat di paragraf 5 (ambang $\lvert V \rvert < 0{,}05$ atau $\lvert A \rvert < 0{,}05$ dan rentang dinamis intra-klip *Arousal* $0{,}5950$, *Valence* $0{,}5070$). Belum ditegaskan langsung di paragraf 3. |
| Urgensi masalah | Bukan urgensi | Paragraf 3 berfungsi sebagai justifikasi alat ukur/ruang representasi. Urgensi masalah baru muncul pada paragraf 5 sampai 8 (kelemahan *static-point matching* DMDD, 17,59% klip DEAM berpindah kuadran, *The Boundary Jump Problem*, dan absennya validasi persepsi pendengar). |
| Dukungan ke fondasi TA | Ya untuk klausa 1, lemah untuk klausa 2 | Mendukung dasar pemilihan representasi afektif kontinu. Namun klausa kesulitan prediksi belum relevan karena Bab 1 menyatakan memakai **anotasi emosi kontinu 2 Hz DEAM** (Subbab 1.1 dan Subbab 1.4 butir 1), bukan membangun model prediksi *Valence-Arousal* dari audio. |

---

## Ringkasan Kelemahan Bab 1 yang Terbongkar

> [!warning] Poin Lemah di Paragraf 3 Subbab 1.1
> 1. **Klausa menggantung:** pernyataan *"dimensi Valence lebih menantang diprediksi dibandingkan Arousal"* tidak memiliki kelanjutan di RM, Tujuan, maupun Batasan, dan terasa terputus karena Bab 1 memakai anotasi kontinu DEAM (bukan model prediksi emosi dari audio).
> 2. **Penegasan penggunaan dua dimensi terlambat:** pembaca baru mendapat pernyataan tegas bahwa penelitian memakai *Valence* sekaligus *Arousal* di Subbab 1.4 butir 3, bukan di paragraf 3 tempat ruang itu pertama kali dijustifikasi.
> 3. **Kesenjangan domain rujukan Belaref et al.:** di paragraf yang sama sudah diakui bahwa pengujian Belaref et al. terbatas pada audio ucapan dan teks sintetis, sehingga bukti untuk musik bertumpu terutama pada Eerola dan Anderson.
> 4. **Bukan argumen *novelty* maupun urgensi:** kalimat ini murni legitimasi ruang representasi. Saat sidang, jangan menjual paragraf 3 sebagai kebaruan atau urgensi utama.

---

## Opsi Perbaikan Draf (Untuk Dipertimbangkan)

- Jika klausa soal kesulitan prediksi *Valence* tidak akan dipakai untuk analisis terpisah (*Valence* vs *Arousal*) atau pembobotan metrik, hapus klausa itu atau ganti dengan kalimat yang langsung mengunci bahwa **penelitian ini menggunakan kedua dimensi (*Valence* dan *Arousal*) secara bersama** untuk membentuk koordinat dan jarak Euclidean trajektori.
- Jika klausa itu tetap ingin dipertahankan, jelaskan satu kalimat sambungan ke Bab 1 (misalnya mengapa perbedaan akurasi antar-dimensi tetap relevan sebagai konteks interpretasi batas atau rujukan evaluasi dimensi *Valence* vs *Arousal* di Bab 2 sampai 4).

---

## Catatan Terkait

- [[QA-Simulasi-Sidang-Bab-1]]
- [[Model-Emosi-Sirkumpleks-Russell-1980]]
- [[03-Russell1980-Circumplex-Model]]
- [[13-Cardoso2011-MOODetector-Prototype]]
- [[23-Belaref2024-Data-Driven-Russell-Circumplex]]
- [[07-Eerola2026-Meta-Analysis-MER]]
