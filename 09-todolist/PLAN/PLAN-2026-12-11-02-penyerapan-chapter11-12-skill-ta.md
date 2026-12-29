---
title: "Rencana penyerapan Chapter 11 & Chapter 12 menjadi skill pelengkap TA dan penulisan bahasa Indonesia"
type: plan
date: 2026-12-11
time_wib: "22:03"
status: rejected
category: pedoman-skill
topic: "Penyerapan Chapter 11-12 IF41029 ke Skill TA"
conversation_id: cc548548-e34a-4fd9-858b-c3651dfa45d8
source_artifact: "cc548548-e34a-4fd9-858b-c3651dfa45d8/implementation_plan.md"
daily_log: "[[2026-12-11]]"
prompt_history: "[[Prompt-2026-12-11]]"
related_todolist:
  - "[[09-Task-Audit-Pedoman-TA-Changelog-1-2-0]]"
related_folders:
  - "referensi/"
tags:
  - todolist
  - plan-artifact
  - pedoman-skill
  - status/rejected
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-12-11, 22:03 WIB
> - **Topik Sesi:** Penyerapan Chapter 11-12 IF41029 ke Skill TA
> - **Status:** Ditolak (rejected)
> - **Sumber Artefak:** `cc548548-e34a-4fd9-858b-c3651dfa45d8/implementation_plan.md`
> - **Log Harian:** Daily Log: [[2026-12-11]] | Prompt History: [[Prompt-2026-12-11]]
> - **Catatan 09-todolist Terkait:** [[09-Task-Audit-Pedoman-TA-Changelog-1-2-0]]
> - **Folder Terkait:** `referensi/`
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Rencana penyerapan Chapter 11 & Chapter 12 menjadi skill pelengkap TA dan penulisan bahasa Indonesia

## Goal Description

[Chapter11.pdf](file:///D:/Master-Vault/30-Resources/New%20folder/Chapter11.pdf) (50 slide, *Penulisan Laporan*) dan [Chapter12.pdf](file:///D:/Master-Vault/30-Resources/New%20folder/Chapter12.pdf) (62 slide, *Penulisan Laporan - 2*) dari mata kuliah Metodologi Penelitian (IF41029) Prodi Teknik Informatika ITERA memuat standar praktis penulisan laporan penelitian dan visualisasi data ilmiah. Saat ini, kedua materi tersebut belum terakomodasi penuh oleh skill yang sudah ada:

- [pedoman-ta-itera/SKILL.md](file:///C:/Users/kadarisman/.agents/skills/pedoman-ta-itera/SKILL.md) berfokus pada aturan administratif (SKS, jadwal Sempro dan Sidang Akhir, bobot nilai, Turnitin, Git, Open Data), Level AI 2 sampai 4, dan tipografi UNESCO. Skill tersebut belum memuat panduan substansi isi Bab 1 sampai Bab 5 berbasis IMRaD untuk Informatika, cara merunut *State of the Art* (SotA), aturan penulisan abstrak laporan akhir, protokol visualisasi grafik, maupun format praktik sitasi IEEE per jenis sumber.
- [bahasa-peneliti/SKILL.md](file:///C:/Users/kadarisman/.gemini/config/plugins/bahasa-skills/skills/bahasa-peneliti/SKILL.md) (yang menumpuk di atas [bahasa-inti/SKILL.md](file:///C:/Users/kadarisman/.gemini/config/plugins/bahasa-skills/skills/bahasa-inti/SKILL.md)) bersumber dari praktik karya ilmiah umum berbahasa Indonesia: gaya sitasi bawaannya masih **APA edisi terbaru**, struktur babnya belum mencakup komponen khas riset perangkat lunak dan *machine learning*, dan belum memiliki panduan visualisasi data ilmiah maupun aturan 3-Check Rule untuk pemakaian AI sehari-hari.

Rencana ini mengusulkan penyerapan inti kedua PDF menjadi **dua skill pelengkap baru** di `C:\Users\kadarisman\.agents\skills\` (`penulisan-laporan-informatika` dan `visualisasi-data-ilmiah`), penyelarasan lintas skill di `pedoman-ta-itera`, serta opsi pembuatan catatan ringkas (*Distill*) di `D:\Master-Vault\30-Resources\` sesuai [AGENTS.md](file:///D:/Master-Vault/AGENTS.md).

---

## User Review Required

> [!IMPORTANT]
> **1. Tidak memodifikasi langsung repo plugin `bahasa-skills` (disarankan)**
> Direktori `C:\Users\kadarisman\.gemini\config\plugins\bahasa-skills\` adalah klon git dari `alvinindra/bahasa-skills.git` (`v1.3.0`). Mengubah langsung berkas di dalamnya berisiko menimbulkan konflik ketika Anda menarik pembaruan (`git pull`). Oleh karena itu, rencana ini **membuat skill pelengkap baru di `C:\Users\kadarisman\.agents\skills\`** yang menumpuk di atas `bahasa-inti` dan `bahasa-peneliti` serta melakukan *override* kontekstual (misalnya mengganti bawaan APA menjadi IEEE untuk naskah Informatika).

> [!IMPORTANT]
> **2. Resolusi benturan aturan antar-sumber**
> Hasil audit menemukan empat perbedaan antara slide IF41029, `pedoman-ta-itera`, dan `bahasa-skills` yang perlu diselesaikan secara eksplisit dalam skill baru:
> 1. **Gaya sitasi bawaan**: `bahasa-peneliti` memakai APA; dokumen IF ITERA wajib **IEEE numeric style** (`[1]`, `[2]-[4]`, `LeCun et al. [5]`). Skill baru menetapkan IEEE sebagai bawaan untuk dokumen Informatika dan TA ITERA.
> 2. **Format caption & kapitalisasi judul**: `bahasa-inti` melarang Title Case untuk heading umum, sedangkan `pedoman-ta-itera` (Bab 4 UNESCO) mewajibkan Title Case untuk caption tabel/gambar (`Gambar 2.1 Diagram Alur Sistem`, tanpa titik setelah nomor) serta UPPERCASE untuk judul bab. Slide Chapter 12 mencontohkan `Gambar 4.1. ...` (pakai titik). Skill baru memisahkan dengan tegas: prosa tetap ikut `bahasa-inti`, sementara format penomoran dan tipografi naskah TA wajib tunduk pada `pedoman-ta-itera`.
> 3. **Kalimat pasif dan nominalisasi**: `bahasa-peneliti` menyebut bawaan pasif + subjek `"penelitian ini"`; `bahasa-inti` mengutamakan kalimat aktif; Chapter 12 melarang pasif berbelit (`"Dilakukan pengujian..."`) dan nominalisasi (`"melakukan analisis"`). Penyelarasan: gunakan subjek impersonal aktif (`"Penelitian ini menguji..."`) atau pasif ringkas yang natural, dan prioritaskan verba tunggal (`menganalisis`, `menguji`, `mengimplementasikan`).
> 4. **Typo dan format pada slide sumber**: Slide Chapter 12 (hal. 32, 33, 38) menulis `SCISPAGE` (seharusnya `SciSpace`), dan contoh sitasi Dataset pada hal. 60 mencampur gaya tahun di depan (`J. Deng et al. (2009)...`). Pada skill baru, nama alat dikoreksi menjadi `SciSpace` dan format daftar pustaka IEEE diselaraskan agar konsisten dengan keluaran Zotero / Better BibTeX.

---

## Open Questions

Mohon konfirmasi Anda atas empat keputusan desain berikut sebelum tahap eksekusi dimulai:

1. **Pemisahan menjadi 2 skill vs 1 skill gabungan**: Rencana ini mengusulkan **2 skill terpisah** (`penulisan-laporan-informatika` dan `visualisasi-data-ilmiah`) agar grafik/plot di proyek maupun mata kuliah non-TA bisa memakai panduan visualisasi tanpa memuat aturan IMRaD TA. Apakah Anda setuju dipecah dua, atau ingin digabung menjadi satu skill saja?
2. **Pembaruan pada `pedoman-ta-itera/SKILL.md`**: Apakah [pedoman-ta-itera/SKILL.md](file:///C:/Users/kadarisman/.agents/skills/pedoman-ta-itera/SKILL.md) boleh ditambahkan satu seksi ringkas (`## 6. Peta Integrasi Lintas Skill`) yang menunjuk ke skill baru dan `bahasa-skills`, atau lebih baik dibiarkan murni tidak tersentuh?
3. **Penyerapan ke `Master-Vault` (`30-Resources`)**: Selain membuat skill, apakah Anda ingin saya sekaligus membuatkan catatan *Distill* berformat [Resource-Distill-Template.md](file:///D:/Master-Vault/99-Templates/Resource-Distill-Template.md) di `D:\Master-Vault\30-Resources\Tech-Notes\` (tanpa menyentuh Vault TA) dan memindahkan `Chapter11.pdf` serta `Chapter12.pdf` dari `30-Resources/New folder/` ke folder yang lebih deskriptif (misalnya `30-Resources/Kuliah-IF41029/`)?
4. **Lokasi instalasi skill**: Rencana ini menaruh skill baru di `C:\Users\kadarisman\.agents\skills\` agar sejajar dengan `pedoman-ta-itera` dan aktif global di semua workspace (termasuk workspace TA dan `Master-Vault`). Apakah lokasi ini sudah sesuai, atau Anda lebih suka menaruhnya di `C:\Users\kadarisman\.gemini\config\skills\`?

---

## Proposed Changes

Arsitektur pelapisan (*skill stacking*) dan cakupan tiap komponen dirancang sebagai berikut:

```mermaid
flowchart TD
    B1["bahasa-inti (EYD V, anti-slop L1-L10, kata baku)"] --> BP["bahasa-peneliti (kalimat efektif akademik, anti-halusinasi sitasi)"]
    BP --> PL["penulisan-laporan-informatika (IMRaD IF ITERA, SotA 4-Langkah, Abstrak, IEEE, 3-Check Rule, Peer Review)"]
    PT["pedoman-ta-itera (Aturan TA 2025/2026, UNESCO, Level AI 2-4, Lampiran 2, Turnitin)"] --> PL
    PT --> VD["visualisasi-data-ilmiah (Data-Ink Ratio, ACCENT, Jenis Grafik, Ramah Buta Warna)"]
    PW["project-workflow (Laporan Kuliah & Proyek Master-Vault)"] --> VD
    BP --> VD
```

Berikut rincian perubahan yang akan dibuat per komponen sesuai panduan pembuatan skill di [docs/skills.md](file:///C:/Users/kadarisman/.gemini/antigravity-cli/builtin/skills/agy-customizations/docs/skills.md) (menerapkan *progressive disclosure* agar `SKILL.md` tetap ringkas dan rujukan detail berada di `references/`).

---

### Skill Pelengkap Penulisan Laporan Informatika

Lokasi: `C:\Users\kadarisman\.agents\skills\penulisan-laporan-informatika\`

Skill ini menyerap seluruh isi [Chapter11.pdf](file:///D:/Master-Vault/30-Resources/New%20folder/Chapter11.pdf) serta bagian teknik penulisan, AI, abstrak, dan sitasi IEEE dari [Chapter12.pdf](file:///D:/Master-Vault/30-Resources/New%20folder/Chapter12.pdf).

#### [NEW] `SKILL.md` (`C:\Users\kadarisman\.agents\skills\penulisan-laporan-informatika\SKILL.md`)
- **Frontmatter (`name` & `description`)**: Memicu otomatis saat pengguna menyusun, menyunting, atau mengevaluasi laporan penelitian Informatika, proposal, tugas akhir/skripsi IF ITERA, tinjauan pustaka (*State of the Art*), metodologi perangkat lunak atau ML, bab hasil dan pembahasan, abstrak, atau daftar pustaka IEEE.
- **Protokol Tumpukan Aturan**:
  1. Selalu muat dan patuhi `bahasa-inti` (anti AI-slop L1 sampai L10, kata baku, EYD V) serta `bahasa-peneliti` (anti-halusinasi sitasi, penanda `[RUJUKAN DIPERLUKAN]`, kalimat efektif).
  2. Jika dokumen adalah Proposal/TA Prodi IF ITERA, patuhi `pedoman-ta-itera` (UNESCO 15,5 x 23 cm, minimal 15 sumber primer, 70% dari 3 tahun terakhir, Level AI 2 dan 3, Lampiran 2, Log Sesi AI, Turnitin <= 25%).
  3. **Aturan Override**: Gunakan gaya sitasi **IEEE** (menggantikan bawaan APA pada `bahasa-peneliti`), utamakan subjek impersonal aktif (`"Penelitian ini menguji..."`) atau pasif ringkas tanpa nominalisasi berlebih, serta patuhi format caption UNESCO milik `pedoman-ta-itera` saat menulis TA.
- **Ringkasan Eksekusi Inti (4 Pilar + 6 Tahap + 3-Check Rule)**:
  - **Proses 6 Tahap**: *Brainstorming -> Outlining -> Drafting -> Revising -> Editing -> Proofreading* dengan larangan menyunting saat menulis draf pertama.
  - **The Golden Rules (4C)**: *Clarity* (satu kalimat satu ide, <= 25 kata, SPO jelas), *Conciseness* (buang kata kosong dan verba semu `melakukan + nomina`), *Coherence* (kalimat topik di awal paragraf, maksimal 10 kalimat per paragraf, transisi logis), *Consistency* (satu istilah per konsep, keseragaman format dan kala).
  - **The 3-Check Rule (AI Guardrail Harian)**: *Understanding Check*, *Originality Check* (> 50% AI wajib tulis ulang), *Ethics Check* (transparan ke pembimbing).
- **Tabel Pemetaan `references/`**: Mengarahkan agen membaca berkas referensi hanya saat dibutuhkan:

| Berkas | Isi | Baca ketika |
| :--- | :--- | :--- |
| `references/anatomi-imrad-if.md` | Pemetaan IMRaD ke struktur fleksibel IF ITERA, detail Bab 1 sampai 5, SotA 4-Langkah, protokol Abstrak | Menyusun kerangka, menulis bab isi, menyusun SotA, atau menulis abstrak |
| `references/sitasi-ieee-etika.md` | Format sitasi dalam teks dan daftar pustaka IEEE per jenis sumber, batas wajib sitasi, etika sitasi | Memasang rujukan, menyusun daftar pustaka, atau mengecek sitasi Web dan Dataset |
| `references/ai-workflow-3check.md` | 4 pola pakai AI yang sah, contoh prompt, 3 larangan keras, The 3-Check Rule, daftar 13 AI tools | Menggunakan AI saat curah gagasan, parafrase, memahami konsep, atau menerjemahkan |
| `references/rubrik-evaluasi-laporan.md` | Checklist audit 6 dimensi laporan dan panduan umpan balik konstruktif | Melakukan swa-audit draf atau *peer review* laporan sebelum bimbingan/sidang |

#### [NEW] `references/anatomi-imrad-if.md`
Mengkodifikasi materi Chapter 11 (hal. 13 sampai 42) dan Chapter 12 (hal. 50 sampai 56):
- Prinsip struktur Prodi IF ITERA: tidak baku dan tidak wajib meniru persis kakak tingkat, asalkan 4 unsur IMRaD (*Introduction, Methods, Results, Discussion*) terpenuhi. Daftar variasi yang boleh vs terlarang.
- Blueprint isi per bab khusus Informatika:
  - **Bab 1 Pendahuluan**: Latar belakang alur corong (masalah umum -> spesifik -> solusi), sinkronisasi 1:1 antara Rumusan Masalah dan Tujuan Penelitian, Batasan Masalah eksplisit (apa yang tidak diteliti), Manfaat Penelitian.
  - **Bab 2 Tinjauan Pustaka**: Teori dasar, Teknologi/Metode (algoritma, *framework*, cara kerja), Penelitian Terkait (kelebihan, kekurangan, pembeda), dan **State of the Art (SotA) Kronologis 4 Langkah** (Identifikasi *Milestone/Foundational Work* -> Perkembangan Utama -> Tren Terkini -> Posisi Penelitian dan *Research Gap*) beserta kesalahan umum SotA.
  - **Bab 3 Metodologi Penelitian**: Prinsip replikasi ("seperti resep") dalam 6 subbab khas IF (Desain Penelitian, Pengumpulan Data, Perancangan Sistem [diagram arsitektur, *flowchart*, *use case*, ERD], Implementasi [bahasa, pustaka, perangkat keras, lingkungan], Pengujian [*blackbox/whitebox*, skenario, metrik], Analisis Data).
  - **Bab 4 Hasil dan Pembahasan**: Pemisahan tegas **Bagian Hasil** (hanya fakta objektif, angka, metrik, tabel/grafik tanpa tafsir) vs **Bagian Pembahasan** (makna angka, perbandingan dengan studi sebelumnya, alasan teknis perbedaan, keterbatasan kasus tepi, arah perbaikan).
  - **Bab 5 Kesimpulan dan Saran**: Kesimpulan ringkas (1 sampai 2 halaman) yang menjawab setiap butir Rumusan Masalah Bab 1; Saran terpisah untuk 3 audiens (peneliti lanjutan, praktisi, institusi).
- **Protokol Abstrak 5 Unsur** (150 sampai 250 kata, 1 paragraf): Latar Belakang (1 sampai 2 kalimat) -> Tujuan/Celah (1 kalimat) -> Metode (1 sampai 2 kalimat) -> Hasil dengan angka konkret (2 sampai 3 kalimat) -> Simpulan/Implikasi (1 kalimat). Wajib ditulis terakhir; dilarang mengutip `[1]`, dilarang memakai kata `"akan"` pada laporan akhir, hindari singkatan tak umum. Dilengkapi contoh kontras buruk vs baik.

#### [NEW] `references/sitasi-ieee-etika.md`
Mengkodifikasi materi Chapter 12 (hal. 57 sampai 61) dan menyelaraskannya dengan `bahasa-peneliti`:
- Matriks **Wajib Sitasi** (ide/teori, data/statistik luar, kutipan langsung, gambar/tabel/diagram dengan `"Sumber: [X]"`) vs **Tidak Perlu Sitasi** (*common knowledge* seperti definisi Python/CNN umum, data eksperimen sendiri, perhitungan sendiri), dengan kaidah *"jika ragu, sitasi"*.
- Contoh penulisan dalam teks gaya IEEE: tunggal `[1]`, beruntun `[2]-[4]`, dengan nama penulis `LeCun et al. [5]`.
- Contoh format daftar pustaka IEEE per jenis sumber (Artikel Jurnal, Paper Konferensi, Buku, Website/Sumber Online dengan tanggal akses wajib, Dataset dengan `[Data set]` dan DOI), plus pengingat tetap menggunakan Zotero/Better BibTeX agar format dan penomoran konsisten.
- Kesalahan umum (gaya campur, urutan acak, sitasi yatim piatu antara teks dan daftar pustaka, tautan web tanpa tanggal akses) dan 3 pelanggaran etika (*Self-Plagiarism*, *Citation Padding*, *Cite What You Read* dengan penanda sumber sekunder *cited in* bila darurat).

#### [NEW] `references/ai-workflow-3check.md`
Mengkodifikasi materi Chapter 12 (hal. 21 sampai 38) bersama pagar kepatuhan `pedoman-ta-itera`:
- 4 skenario pemakaian AI yang sah (*Brainstorming & Outlining*, *Paraphrasing & Bahasa*, *Penjelasan Konsep Kompleks*, *Translation Support* ID-EN termasuk konsistensi istilah dan review pembimbing), beserta contoh *prompt* efektif dan langkah verifikasi wajib setelah menerima keluaran AI.
- 3 larangan keras (menulis seluruh bab, membuat data/grafik/simulasi atau referensi palsu, salin-tempel langsung).
- **The 3-Check Rule**: (1) *Understanding Check*, (2) *Originality Check* (< 50% AI), (3) *Ethics Check*.
- Ringkasan taksonomi 13 AI tools akademik (Litmaps, Consensus, SciSpace, scite_, Petal, Scholarcy, SciSummary, Jenni, Writefull, QuillBot, InstaText, Grammarly, Avidnote) disertai pemetaan ke kewajiban Lampiran 2 dan arsip Log Sesi AI pada `pedoman-ta-itera`.

#### [NEW] `references/rubrik-evaluasi-laporan.md`
Mengkodifikasi materi Chapter 11 (hal. 43 sampai 49) dan Chapter 12 (hal. 16 sampai 18):
- Checklist audit laporan 6 dimensi: (1) Kelengkapan unsur IMRaD, (2) Kejelasan dan sinkronisasi Rumusan Masalah, Tujuan, dan Kesimpulan, (3) Kualitas Tinjauan Pustaka (parafrase, sintesis, SotA 4 langkah, *gap*), (4) Replikabilitas Metodologi, (5) Pemisahan Fakta *Results* vs Tafsir *Discussion*, (6) Konsistensi istilah, struktur kalimat (<= 25 kata), struktur paragraf (<= 10 kalimat + kalimat topik), dan koherensi antarparagraf.
- Protokol pemberian umpan balik konstruktif saat *peer review* atau perbaikan mandiri (jelaskan alasan, tunjukkan contoh konkret, beri solusi perbaikan, rujuk prinsip yang dilanggar).

---

### Skill Pelengkap Visualisasi Data Ilmiah

Lokasi: `C:\Users\kadarisman\.agents\skills\visualisasi-data-ilmiah\`

Skill ini menyerap materi Penyajian Data Grafik pada [Chapter12.pdf](file:///D:/Master-Vault/30-Resources/New%20folder/Chapter12.pdf) (hal. 39 sampai 49) agar bisa dipakai lintas konteks (skripsi/TA, paper, laporan praktikum, maupun laporan dan presentasi proyek di `Master-Vault`).

#### [NEW] `SKILL.md` (`C:\Users\kadarisman\.agents\skills\visualisasi-data-ilmiah\SKILL.md`)
- **Frontmatter (`name` & `description`)**: Memicu saat pengguna merancang, menghasilkan (misalnya via Python `matplotlib`/`seaborn`, R, `pgfplots` LaTeX, Typst, atau FigCraft), memilih, atau mengaudit grafik dan diagram data untuk laporan penelitian, tugas akhir, artikel ilmiah, atau laporan teknis.
- **Aturan Inti Visualisasi**:
  1. **Data-Ink Ratio (Edward Tufte)**: Maksimalkan elemen pembawa informasi data; buang dekorasi, efek 3D, gradasi mencolok, dan elemen pengalih perhatian.
  2. **Prinsip ACCENT**: *Accurate* (sesuai data asli), *Clear* (pesan terlihat langsung), *Consistent* (skema warna, simbol, dan format seragam dalam satu dokumen), *Efficient* (informasi maksimal, elemen minimal), *Necessary* (setiap grafik punya alasan jelas), *Truthful* (tidak memanipulasi skala atau proporsi sumbu).
  3. **Larangan Keras**: Tidak memakai *pie chart* untuk > 5 kategori (ganti *horizontal bar chart*), tidak memakai grafik 3D dekoratif, dan hindari *dual Y-axis* tanpa alasan metodologis kuat (lebih baik pecah menjadi 2 grafik).
  4. **5 Elemen Wajib**: (1) Caption deskriptif di bawah gambar (mengikuti format [pedoman-ta-itera](file:///C:/Users/kadarisman/.agents/skills/pedoman-ta-itera/SKILL.md) bila dokumen adalah TA ITERA, serta resolusi minimal 300 dpi), (2) Label sumbu X dan Y beserta satuan, (3) Legend deskriptif (bukan `"Seri 1"`), (4) Font >= 10 pt yang tidak tumpang tindih atau terotasi berlebihan, (5) Warna solid ramah buta warna (rujuk `colorbrewer2.org`) ditambah pembeda *pattern*, gaya garis, atau *marker* serta label nilai langsung bila membantu.
- **Rujukan**: Merujuk ke `references/panduan-grafik-accent.md` saat membutuhkan matriks jenis grafik, contoh perbaikan grafik buruk ke baik, atau checklist evaluasi 8 butir.

#### [NEW] `references/panduan-grafik-accent.md`
- Matriks pemetaan **Tujuan Komunikasi -> Jenis Grafik -> Contoh Informatika**: Perbandingan (*Bar chart*), Tren waktu (*Line chart*), Komposisi <= 5 kategori (*Pie chart*), Distribusi (*Histogram*), Hubungan (*Scatter plot*), Peringkat (*Horizontal bar*).
- Spesifikasi kontras **Grafik Buruk vs Grafik Baik** (mengadaptasi kasus `Gambar 4.1` perbandingan akurasi CNN, SVM, Random Forest pada Chapter 12 hal. 47 sampai 48) termasuk aturan *grid lines* tipis, warna solid, label angka di atas batang, dan caption mandiri tanpa perlu membaca teks utama.
- **Checklist Evaluasi Grafik 8 Pertanyaan** sebelum grafik dimasukkan ke dokumen final.

---

### Sinkronisasi dengan `pedoman-ta-itera` (Opsional, menunggu konfirmasi)

#### [MODIFY] [SKILL.md](file:///C:/Users/kadarisman/.agents/skills/pedoman-ta-itera/SKILL.md)
Menambahkan satu bagian ringkas di akhir berkas (setelah Bagian 5 Kewajiban Open Data) tanpa mengubah aturan resmi yang sudah ada:

```markdown
---

## 🔗 6. Peta Integrasi Lintas Skill (Penulisan & Visualisasi)

Gunakan skill pelengkap berikut bersama pedoman administratif di atas saat menyusun naskah Proposal, Laporan TA, atau mengaudit draf:

* **Gaya & Kaidah Bahasa Indonesia:** Muat `bahasa-inti` dan `bahasa-peneliti` untuk ejaan EYD V, pencegahan AI slop, kalimat efektif, serta aturan anti-halusinasi sitasi.
* **Struktur IMRaD, Bab 1–5 IF, Abstrak, Sitasi IEEE & 3-Check Rule AI:** Muat `penulisan-laporan-informatika` (menggantikan bawaan APA pada `bahasa-peneliti` menjadi IEEE Style sesuai Bab 4.4 di atas).
* **Desain & Audit Grafik Ilmiah:** Muat `visualisasi-data-ilmiah` untuk prinsip ACCENT, *Data-Ink Ratio*, warna ramah buta warna, dan kelengkapan elemen grafik sebelum ekspor 300 dpi.
```

*(Catatan: bagian 6 di atas menggunakan rentang angka `Bab 1–5` atau dapat ditulis `Bab 1 sampai 5` agar tetap selaras penuh dengan aturan `bahasa-inti`.)*

---

### Penyerapan ke `Master-Vault` (Opsional, menunggu konfirmasi)

Sesuai [AGENTS.md](file:///D:/Master-Vault/AGENTS.md) dan `project-workflow`:
1. #### [NEW] `D:\Master-Vault\30-Resources\Tech-Notes\IF41029-Penulisan-Laporan-Ilmiah.md`
   Memakai templat [Resource-Distill-Template.md](file:///D:/Master-Vault/99-Templates/Resource-Distill-Template.md) (`para: resource`, `code_stage: distill`, `distill_layer: 3`, `area: "[[Kuliah-Akademik]]"`, `packet_type: intermediate-packet`) berisi ringkasan *Progressive Summarization* (Layer 2 tebal, Layer 3 sorotan, Layer 4 ringkasan eksekutif) serta tautan ke dua skill baru dan ke berkas PDF asli.
2. #### [MODIFY] `D:\Master-Vault\02-Daily\2026-12-11.md`
   Mencatat luaran sesi (skill baru dan catatan Distill) sesuai aturan Bagian 4.4 di `D:\Master-Vault\AGENTS.md`.
3. *(Opsional)* Merapikan lokasi `D:\Master-Vault\30-Resources\New folder\` menjadi `D:\Master-Vault\30-Resources\Kuliah-IF41029\` bila disetujui pada Open Questions.

---

## Verification Plan

Karena perubahan berupa berkas pengetahuan (*skills*) dan catatan Markdown, verifikasi dilakukan secara struktural, keterpenuhan aturan bahasa, serta pemeriksaan konflik lintas skill setelah eksekusi nanti.

### Automated Verification

1. **Verifikasi struktur direktori & validitas YAML frontmatter**:
   Menjalankan skrip PowerShell untuk memastikan seluruh berkas `SKILL.md` baru memiliki frontmatter `name` dan `description` valid, nama direktori cocok dengan `name`, dan semua tautan relatif ke `references/*.md` ada di disk:
   ```powershell
   $skills = @(
     'C:\Users\kadarisman\.agents\skills\penulisan-laporan-informatika',
     'C:\Users\kadarisman\.agents\skills\visualisasi-data-ilmiah',
     'C:\Users\kadarisman\.agents\skills\pedoman-ta-itera'
   )
   foreach ($s in $skills) {
     $skillFile = Join-Path $s 'SKILL.md'
     Test-Path $skillFile
     Select-String -Path $skillFile -Pattern '^name:|^description:'
     Select-String -Path $skillFile -Pattern 'references/[a-zA-Z0-9_.-]+\.md' -AllMatches |
       ForEach-Object { $_.Matches } |
       ForEach-Object {
         $refPath = Join-Path $s $_.Value
         [PSCustomObject]@{ Ref = $refPath; Exists = (Test-Path $refPath) }
       }
   }
   ```
2. **Pemindaian anti-slop `bahasa-inti` pada seluruh berkas Markdown yang dibuat/diubah**:
   Mengecek tidak ada karakter em dash gaya (`—`), frasa terlarang (`hiruk pikuk`, `lanskap`, `ranah`, `krusial`, `menyelami`, `menggarisbawahi`, `memanfaatkan`, `bukan hanya`, `bukan sekadar`), serta ejaan salah yang sering lolos (`analisa`, `praktek`, `resiko`, `sekedar`, `silahkan`, `merubah`, `handal`, `pondasi`, `konkrit`, `detil`, `sub-bab`):
   ```powershell
   $targets = @(
     'C:\Users\kadarisman\.agents\skills\penulisan-laporan-informatika',
     'C:\Users\kadarisman\.agents\skills\visualisasi-data-ilmiah'
   )
   Get-ChildItem -Path $targets -Recurse -Filter '*.md' |
     Select-String -Pattern '—|hiruk pikuk|lanskap|ranah|krusial|menyelami|menggarisbawahi|memanfaatkan|bukan hanya|bukan sekadar|\b(analisa|praktek|resiko|sekedar|silahkan|merubah|handal|pondasi|konkrit|detil|sub-bab)\b'
   ```
3. **Verifikasi kebersihan repo git `bahasa-skills`**:
   Memastikan repo `bahasa-skills` tetap bersih (tidak ada modifikasi tak sengaja) lewat `git -C 'C:\Users\kadarisman\.gemini\config\plugins\bahasa-skills' status -s`.

### Manual Verification

1. **Uji penemuan skill (*skill discovery*) di sesi baru**: Mulai sesi atau prompt uji baru untuk memastikan Antigravity memunculkan `penulisan-laporan-informatika` dan `visualisasi-data-ilmiah` di daftar `Available skills`.
2. **Uji skenario komposisi lintas skill (dry-run review)**:
   - Prompt 1 (Penulisan Bab 2 & Abstrak TA): *"Bantu audit draf State of the Art Bab 2 dan abstrak TA IF ITERA saya"* -> verifikasi bahwa agen memuat `penulisan-laporan-informatika`, `pedoman-ta-itera`, `bahasa-inti`, dan `bahasa-peneliti`, serta memakai IEEE Style (bukan APA) dan aturan abstrak tanpa kata `"akan"`.
   - Prompt 2 (Grafik Bab 4): *"Buatkan kode matplotlib perbandingan akurasi 4 model ML untuk Bab 4 TA"* -> verifikasi bahwa agen memuat `visualisasi-data-ilmiah` dan menghasilkan plot 2D polos, palet ramah buta warna, label sumbu + satuan, font >= 10 pt, nilai langsung, dan format caption UNESCO yang konsisten dengan `pedoman-ta-itera`.


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
