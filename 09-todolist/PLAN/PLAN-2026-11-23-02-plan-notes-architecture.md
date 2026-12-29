---
title: "Rencana Implementasi: Arsitektur Folder Catatan Pembelajaran & Tech Stack (`11-Catatan-Belajar`)"
type: plan
date: 2026-11-23
time_wib: "14:08"
status: implemented
category: obsidian
topic: "Arsitektur 11-Catatan-Belajar & Audit Celah Vault"
conversation_id: fd0d3198-3357-42fe-86ff-13188d5b68de
source_artifact: "fd0d3198-3357-42fe-86ff-13188d5b68de/plan_notes_architecture.md"
daily_log: "[[2026-11-23]]"
prompt_history: "[[Prompt-2026-11-23]]"
paired_artifacts:
  - "[[BRIEF-2026-11-23-01-penguatan-vault-dan-catatan-belajar]]"
related_folders:
  - "Catatan-Memori/Catatan-Memori-Logs/"
  - "Catatan-Memori/Catatan-Memori-Logs/00-Dashboard/"
  - "Catatan-Memori/Catatan-Memori-Logs/11-Catatan-Belajar/"
  - "Eksperimen/"
  - "referensi/"
  - "scripts/"
related_files:
  - "Catatan-Memori/Catatan-Memori-Logs"
  - "Catatan-Memori/Catatan-Memori-Logs/00-Dashboard/Master-Dashboard.md"
  - "Catatan-Memori/Catatan-Memori-Logs/00-Dashboard/tutorial-catatan.md"
  - "Catatan-Memori/Catatan-Memori-Logs/11-Catatan-Belajar/01-Konsep-Teori"
  - "Catatan-Memori/Catatan-Memori-Logs/11-Catatan-Belajar/02-Tech-Stack"
  - "Catatan-Memori/Catatan-Memori-Logs/11-Catatan-Belajar/03-Sintesis-dan-Ide"
  - "scripts/validate_obsidian_notes.py"
tags:
  - todolist
  - plan-artifact
  - obsidian
  - status/implemented
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-11-23, 14:08 WIB
> - **Topik Sesi:** Arsitektur 11-Catatan-Belajar & Audit Celah Vault
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `fd0d3198-3357-42fe-86ff-13188d5b68de/plan_notes_architecture.md`
> - **Log Harian:** Daily Log: [[2026-11-23]] | Prompt History: [[Prompt-2026-11-23]]
> - **Pasangan Brief-Log:** [[BRIEF-2026-11-23-01-penguatan-vault-dan-catatan-belajar]]
> - **Folder Terkait:** `Catatan-Memori/Catatan-Memori-Logs/`, `Catatan-Memori/Catatan-Memori-Logs/00-Dashboard/`, `Catatan-Memori/Catatan-Memori-Logs/11-Catatan-Belajar/`, `Eksperimen/`, `referensi/`, `scripts/`
> - **Berkas Terkait:** `Catatan-Memori/Catatan-Memori-Logs`, `Catatan-Memori/Catatan-Memori-Logs/00-Dashboard/Master-Dashboard.md`, `Catatan-Memori/Catatan-Memori-Logs/00-Dashboard/tutorial-catatan.md`, `Catatan-Memori/Catatan-Memori-Logs/11-Catatan-Belajar/01-Konsep-Teori`, `Catatan-Memori/Catatan-Memori-Logs/11-Catatan-Belajar/02-Tech-Stack`, `Catatan-Memori/Catatan-Memori-Logs/11-Catatan-Belajar/03-Sintesis-dan-Ide`, `scripts/validate_obsidian_notes.py`
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# 📋 Rencana Implementasi: Arsitektur Folder Catatan Pembelajaran & Tech Stack (`11-Catatan-Belajar`)

## Deskripsi Tujuan
Pengguna membutuhkan ruang terdedikasi di dalam Obsidian Vault (`Catatan-Memori/Catatan-Memori-Logs`) untuk menampung **catatan pembelajaran pribadi** atas materi yang dikaji di `04-Literatur-Review` (teori Music Emotion Recognition, model emosi sirkumpleks Russell, trajectory alignment, metrik playlist) maupun eksplorasi **tech stack** (Python audio DSP, Librosa, Scikit-learn, PyTorch, XeLaTeX UNESCO, Typst/Touying). 

Rencana ini mengevaluasi usulan dasar penambahan `11-NOTES` dan memberikan rancangan arsitektur yang terstruktur, rapi, efektif, dan efisien dengan mengadopsi prinsip *Atomic Notes / Second Brain* yang terhubung erat (*bidirectional linking*) dengan paper dan eksperimen kode tanpa membebani kognitif pengguna di tengah masa persiapan Sempro.

---

## Evaluasi Opsi Solusi

```mermaid
flowchart TD
    UserReq["Kebutuhan: Catatan Pribadi (Teori & Tech Stack)"] --> OptA["Opsi A: Flat 11-NOTES<br/>(Semua catatan dalam 1 folder)"]
    UserReq --> OptB["Opsi B (Rekomendasi): Modular 11-Catatan-Belajar<br/>(3 Sub-pilar + Dataview Index + 2 Template Baku)"]
    UserReq --> OptC["Opsi C: Desentralisasi (In-Place)<br/>(Subfolder di dalam 04-Literatur & 05-Eksperimen)"]

    OptA -.-> WarnA["⚠️ Risiko: Junk Drawer Syndrome<br/>(Teori, syntax kode, & ide acak bercampur)"]
    OptB ==> RecB["✅ Rapi, modular, scalable, otomatis via Dataview<br/>& siap pakai untuk persiapan ujian Sempro"]
    OptC -.-> WarnC["⚠️ Kurang efisien: Mengaburkan batas review paper formal<br/>dengan catatan pembelajaran pribadi"]
```

### Komparasi Opsi

| Parameter | Opsi A: `11-NOTES` (Flat Folder) | Opsi B: `11-Catatan-Belajar` (Modular & Terindeks) | Opsi C: In-Place (`04` & `05`) |
| :--- | :--- | :--- | :--- |
| **Kerapian Struktur** | Rendah (berpotensi jadi *digital junk drawer*) | **Sangat Tinggi** (terbagi: Konsep, Tech-Stack, Sintesis) | Sedang (tersebar di dua folder berbeda) |
| **Kemudahan Navigasi** | Mengandalkan pencarian manual / search | **Otomatis via Dataview Index** & folder hierarkis | Harus bolak-balik folder `04` dan `05` |
| **Keterhubungan (*Links*)** | Wikilinks manual | **Wikilinks terstruktur** ke paper `04` & kode `05` | Parsial |
| **Standardisasi Format** | Bebas tanpa template | **2 Template Baku** (Konsep Teori vs Tech Stack) | Menggunakan template paper yang kaku |
| **Kesiapan Ujian Sempro** | Catatan tercecer saat ingin belajar cepat | **Menjadi "Cheat Sheet" siap kunyah** saat pendalaman | Sulit dipilah dari teks jurnal mentah |

> [!TIP]
> **Rekomendasi Utama (Opsi B):** Menggunakan nama folder **`11-Catatan-Belajar`** (atau **`11-Knowledge-Base`**) dengan 3 sub-area terarah, 2 templat spesifik, dan 1 berkas dashboard otomatis `00-Index-Catatan.md` berbasis Dataview.

---

## User Review Required

> [!IMPORTANT]
> **Pilihan Penamaan Folder Utama:**
> Pengguna mengajukan nama `11-NOTES`. Untuk konsistensi bahasa dengan folder lain di vault (`01-Sprints`, `02-Daily-Logs`, `03-Bimbingan`, `04-Literatur-Review`, `05-Eksperimen`, `06-Naskah-Draft`), kami merekomendasikan:
> 1. **`11-Catatan-Belajar`** (Sangat deskriptif dan selaras dengan `02-Daily-Logs` & `03-Bimbingan`).
> 2. **`11-Knowledge-Base`** (Nuansa profesional / repositori pengetahuan).
> 3. **`11-NOTES`** (Pilihan awal pengguna).

> [!NOTE]
> Pemilihan nama tidak memengaruhi fungsionalitas plugin Dataview atau template yang akan dipasang.

---

## Open Questions

> [!IMPORTANT]
> 1. **Preferensi Nama Folder:** Apakah Anda lebih menyukai nama **`11-Catatan-Belajar`**, **`11-Knowledge-Base`**, atau tetap **`11-NOTES`**?
> 2. **Contoh Catatan Perdana (*Seeding Notes*):** Apakah Anda ingin dibuatkan 2 contoh catatan nyata langsung agar bisa langsung dilihat cara kerjanya?
>    * Contoh Konsep: `Model-Emosi-Sirkumpleks-Russell-1980.md` (menjelaskan valence-arousal kontinu, kenapa dipakai di DEAM, dan hubungannya dengan trajectory mood-arc).
>    * Contoh Tech-Stack: `Librosa-Audio-Feature-Extraction.md` (menjelaskan chroma, MFCC, sample rate 22050 Hz, dan trik optimasi ekstraksi).

---

## Proposed Changes

### Komponen: Struktur Folder Vault (`Catatan-Memori-Logs`)

Penyusunan folder baru mengikuti konvensi penomoran 2 digit:

```text
Catatan-Memori-Logs/
└── 11-Catatan-Belajar/                <-- [NEW FOLDER]
    ├── 00-Index-Catatan.md             <-- [NEW FILE] Dashboard ringkasan otomatis Dataview
    ├── 01-Konsep-Teori/                <-- [NEW FOLDER] Teori domain, model matematika, MIR
    ├── 02-Tech-Stack/                  <-- [NEW FOLDER] Tooling: Python, Librosa, LaTeX, Typst
    └── 03-Sintesis-dan-Ide/            <-- [NEW FOLDER] Mental models, ide koding, persiapan Sempro
```

---

### Komponen: Templat Baru di `99-Templates/`

#### [NEW] `Template-Catatan-Konsep.md`
Templat untuk merekam pemahaman teori (metode Feynman: jelaskan dengan bahasa sendiri, analogi, dan penerapannya di TA).

```markdown
---
title: "{{title}}"
tags:
  - note/konsep
  - teori
  - domain-mir
topik: "Nama Topik Besar"
status: "draft | solid"
rujukan_paper:
  - "[[NamaPaper]]"
created: {{date}}
updated: {{date}}
---

# 🧠 {{title}}

- **Kategori Topik:** `{{topik}}`
- **Tingkat Pemahaman:** `{{status}}`
- **Rujukan Paper Utama:** [[{{rujukan_paper}}]]

---

## 🎯 Inti Konsep (Elevator Pitch)
> Tuliskan ringkasan konsep ini dalam 2–3 kalimat sederhana menggunakan kata-kata sendiri seolah Anda menjelaskannya kepada rekan sesama mahasiswa.

---

## 🔍 Cara Kerja & Penjelasan Mendalam
- **Bagaimana mekanismenya?**
- **Formulasi / Representasi Matematika (jika ada):**
  $$ ... $$
- **Analogi Dunia Nyata:**

---

## 🛠️ Relevansi & Penerapan pada Tugas Akhir Kita
- **Di mana konsep ini dipakai dalam proposal/sistem?** (misal: Bab 2 Landasan Teori, atau modul normalisasi di Bab 3)
- **Bagaimana konsep ini menyelesaikan gap di baseline?**

---

## 🔗 Catatan Terkait
- Terkait ke: [[Matriks-Sintesis]] | [[05-Eksperimen]] | [[Bab-2-Tinjauan-Pustaka]]
```

---

#### [NEW] `Template-Catatan-Techstack.md`
Templat untuk merekam pustaka pemrograman, konfigurasi alat bantu, atau trik sintaksis (*cheat sheet*).

```markdown
---
title: "{{title}}"
tags:
  - note/techstack
  - engineering
  - cheat-sheet
stack: "Python | Librosa | LaTeX | Typst | PyTorch"
versi: "x.y.z"
created: {{date}}
updated: {{date}}
---

# ⚙️ {{title}}

- **Ekosistem / Tool:** `{{stack}}`
- **Versi Rujukan:** `{{versi}}`
- **Tujuan Penggunaan di TA:** 

---

## 💡 Ringkasan & Kapan Menggunakannya
> Kapan alat/fitur ini digunakan? Apa fungsi utamanya dalam pipeline eksperimen kita?

---

## 💻 Kode Snippet / Sintaks Kunci
```python
# Contoh implementasi minimal yang dapat langsung dieksekusi (copy-paste ready)
```

---

## ⚠️ Common Pitfalls & Troubleshooting
- **Masalah yang sering muncul:**
- **Solusi / Trik penanganan:**

---

## 🔗 Referensi & Dokumentasi Resmi
- URL Dokumen: 
- Catatan terkait: [[05-Eksperimen]] | [[00-Index-Todolist]]
```

---

### Komponen: Berkas Dashboard & Integrasi Navigasi

#### [NEW] `11-Catatan-Belajar/00-Index-Catatan.md`
Berkas dasbor otomatis yang memanfaatkan plugin Dataview untuk mengelompokkan catatan secara instan tanpa perlu memelihara daftar manual.

```markdown
---
title: "Index Catatan Pembelajaran & Tech Stack"
tags:
  - index
  - knowledge-base
  - overview
---

# 📚 Index Catatan Pembelajaran & Tech Stack

Pusat dokumentasi pemahaman mandiri, elaborasi teori literatur, dan panduan teknis implementasi sistem Tugas Akhir.

---

## 🧠 Konsep & Teori Musik / MIR (`01-Konsep-Teori`)

```dataview
TABLE topik AS "Topik Utama", rujukan_paper AS "Rujukan Paper", status AS "Status Pemahaman", file.mtime AS "Terakhir Diupdate"
FROM "Catatan-Memori/Catatan-Memori-Logs/11-Catatan-Belajar/01-Konsep-Teori"
SORT file.mtime DESC
```

---

## ⚙️ Tech Stack & Engineering Guides (`02-Tech-Stack`)

```dataview
TABLE stack AS "Teknologi", versi AS "Versi", file.mtime AS "Terakhir Diupdate"
FROM "Catatan-Memori/Catatan-Memori-Logs/11-Catatan-Belajar/02-Tech-Stack"
SORT file.name ASC
```

---

## 💡 Sintesis & Ide Kreatif (`03-Sintesis-dan-Ide`)

```dataview
TABLE file.folder AS "Folder", file.mtime AS "Terakhir Diupdate"
FROM "Catatan-Memori/Catatan-Memori-Logs/11-Catatan-Belajar/03-Sintesis-dan-Ide"
SORT file.mtime DESC
```
```

---

#### [MODIFY] `Catatan-Memori/Catatan-Memori-Logs/00-Dashboard/Master-Dashboard.md`
Menambahkan tautan cepat ke folder catatan belajar pada bagian **Pusat Kendali & Folder Penting**:
```markdown
- 💡 **Catatan Belajar & Tech Stack:** [[00-Index-Catatan|11-Catatan-Belajar (Konsep, Tools, & Sintesis)]]
```

#### [MODIFY] `Catatan-Memori/Catatan-Memori-Logs/00-Dashboard/tutorial-catatan.md`
Memperbarui tabel struktur folder pada Bab 1 untuk mendokumentasikan peran folder `11-Catatan-Belajar`.

---

## Verification Plan

### Automated Tests
1. **Verifikasi Integritas Dataview & YAML Frontmatter:**
   * Menjalankan skrip validasi Python untuk memastikan seluruh template dan berkas contoh memiliki sintaks YAML yang valid dan tidak menghasilkan error parsing di Obsidian.
   ```powershell
   python scripts/validate_obsidian_notes.py
   ```
2. **Verifikasi Keterhubungan Wikilinks:**
   * Memastikan tautan silang dari `00-Index-Catatan.md` dan `Master-Dashboard.md` valid dan tidak ada *broken links*.

### Manual Verification
1. Buka Obsidian dan periksa apakah folder `11-Catatan-Belajar` (atau nama pilihan) muncul dengan hierarki yang rapi di File Explorer.
2. Buka `00-Index-Catatan.md` dan verifikasi bahwa query Dataview menampilkan tabel secara dinamis.
3. Coba buat catatan baru menggunakan `Template-Catatan-Konsep.md` dan pastikan catatan tersebut otomatis muncul di tabel Dataview.


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
