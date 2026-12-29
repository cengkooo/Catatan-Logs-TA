---
title: "Rencana Implementasi: Penyelarasan Aturan Pedoman TA ITERA dengan Changelog [1.2.0] - 2026-11-02"
type: plan
date: 2026-11-21
time_wib: "18:45"
status: implemented
category: pedoman-skill
topic: "Penyelarasan Pedoman TA Changelog 1.2.0"
conversation_id: 90323012-ebfd-4cdb-af4c-38646cd52c7c
source_artifact: "90323012-ebfd-4cdb-af4c-38646cd52c7c/plan_penyelarasan_pedoman_ta_changelog_1_2_0.md"
daily_log: "[[2026-11-21]]"
prompt_history: "[[Prompt-2026-11-21]]"
paired_artifacts:
  - "[[BRIEF-2026-11-21-01-penyelarasan-pedoman-ta-changelog-1-2-0]]"
related_todolist:
  - "[[09-Task-Audit-Pedoman-TA-Changelog-1-2-0]]"
related_folders:
  - "proposal-penelitian-andryano-123140205/"
  - "referensi/"
tags:
  - todolist
  - plan-artifact
  - pedoman-skill
  - status/implemented
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-11-21, 18:45 WIB
> - **Topik Sesi:** Penyelarasan Pedoman TA Changelog 1.2.0
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `90323012-ebfd-4cdb-af4c-38646cd52c7c/plan_penyelarasan_pedoman_ta_changelog_1_2_0.md`
> - **Log Harian:** Daily Log: [[2026-11-21]] | Prompt History: [[Prompt-2026-11-21]]
> - **Pasangan Brief-Log:** [[BRIEF-2026-11-21-01-penyelarasan-pedoman-ta-changelog-1-2-0]]
> - **Catatan 09-todolist Terkait:** [[09-Task-Audit-Pedoman-TA-Changelog-1-2-0]]
> - **Folder Terkait:** `proposal-penelitian-andryano-123140205/`, `referensi/`
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# Rencana Implementasi: Penyelarasan Aturan Pedoman TA ITERA dengan Changelog [1.2.0] - 2026-11-02

## Evaluasi Status Saat Ini: YES or NO?
> [!IMPORTANT]
> **JAWABAN LANGSUNG: NO (BELUM SEPENUHNYA SESUAI)**
> 
> Skill `pedoman-ta-itera` yang telah dikonfigurasi sebelumnya baru mengadopsi spesifikasi fisik dasar UNESCO (ukuran 15,5 × 23 cm dan font 11 pt). Namun, **belum mengadopsi 4 perubahan penting** yang ditetapkan dalam **Changelog [1.2.0] - 2026-11-02** serta revisi terkait **[1.1.0]**:
> 1. **Aturan Penomoran Halaman (Tabel 8.4)**: Penempatan nomor halaman Arab di pojok luar atas (*alternating* / *mirror margins*), pengecualian nomor halaman awal bab di tengah bawah (*center-footer*), dan nomor Romawi kecil untuk front matter.
> 2. **Fleksibilitas Pencetakan Naskah (Tabel 8.2)**: Keterangan bahwa draf seminar proposal dan sidang akhir diperbolehkan dicetak satu sisi (*single-sided*), sedangkan naskah final wajib bolak-balik (*double-sided*).
> 3. **Template Resmi dan Slide Presentasi 6 Bentuk TA (Subbab 8.8)**: Ketersediaan template resmi Microsoft Word (.docx), PowerPoint (.pptx), dan LaTeX (.tex) di halaman Formulir.
> 4. **Prinsip Laporan TA sebagai Luaran Individu (Subbab 5.1.3)**: Kewajiban bahwa semua bentuk TA (termasuk Capstone kelompok) adalah laporan individu dengan **judul berbeda** yang wajib ditetapkan sejak Sempro.

---

## Ringkasan Matriks Perbedaan (Gap Analysis)

| Aspek Aturan | Ketentuan Resmi Web (Changelog 1.2.0 / 1.1.0) | Status di Skill & Aturan Saat Ini | Aksi Perbaikan |
| :--- | :--- | :--- | :--- |
| **Penomoran Halaman (Tabel 8.4)** | • Front Matter: Romawi kecil di tengah bawah (*center-footer*)<br>• Bagian Isi: Pojok atas sisi luar (kanan atas ganjil, kiri atas genap)<br>• **Awal Bab**: Angka Arab di tengah bawah (*center-footer*) | ❌ Belum tercantum sama sekali di `SKILL.md`, `AGENTS.md`, dan `GEMINI.md`. | Tambahkan Tabel 8.4 secara eksplisit pada pedoman penulisan. |
| **Pencetakan Draf vs Final (Tabel 8.2)** | • Versi final: Wajib bolak-balik (*mirror margins*)<br>• Draf Sempro & Sidang: **Boleh dicetak satu sisi (*single-sided*)** | ⚠️ Hanya menyebut cetak bolak-balik, tanpa pengecualian draf. | Perbarui klausul pencetakan naskah pada Bab 4. |
| **Template 6 Bentuk TA (Subbab 8.8)** | Template .docx, .pptx, dan .tex tersedia untuk 6 bentuk TA di halaman Formulir, sudah terpasang peta kewajiban dan format Bab 8. | ❌ Belum disebutkan referensi template resmi dan format slide. | Tambahkan Subbab 8.8 ke dalam repositori pengetahuan skill. |
| **Luaran Individu (Subbab 5.1.3)** | Laporan TA adalah luaran individu untuk SEMUA bentuk TA. Judul laporan individu wajib ditetapkan saat Sempro. | ❌ Belum ditegaskan di `SKILL.md` (masih ada potensi salah asumsi capstone 1 laporan tim). | Tambahkan ketentuan tegas Subbab 5.1.3 ke SKILL dan guardrails. |

---

## User Review Required

> [!IMPORTANT]
> Harap konfirmasi persetujuan rencana pembaruan pada 3 berkas acuan berikut:
> 1. [SKILL.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/.agents/skills/pedoman-ta-itera/SKILL.md) — Pengetahuan inti agen terkait pedoman TA.
> 2. [AGENTS.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/AGENTS.md) — Guardrails hard constraints di root repository.
> 3. [GEMINI.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/GEMINI.md) — Guardrails model Gemini di root repository.

---

## Proposed Changes

### Komponen 1: Pembaruan Skill Pedoman TA ITERA
#### [MODIFY] [SKILL.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/.agents/skills/pedoman-ta-itera/SKILL.md)
* **Bab 4 (Format Penulisan UNESCO)**:
  * Menambahkan subbab **4.3 Aturan Penomoran Halaman (Tabel 8.4)** dengan perincian:
    * Front Matter: Romawi kecil di tengah bawah (*center-footer*). Sampul tidak bernomor tapi dihitung i.
    * Bagian Isi & Akhir: Angka Arab di pojok atas sisi luar (kanan atas ganjil, kiri atas genap).
    * Halaman Awal Bab: Angka Arab di tengah bawah (*center-footer*).
  * Memperbarui klausul pencetakan (Tabel 8.2): versi final wajib bolak-balik; draf sempro dan sidang boleh dicetak 1 sisi.
* **Bab 5 (Ketentuan Luaran & Template - Subbab 5.1.3 & 8.8)**:
  * Menambahkan aturan baku **Laporan TA sebagai Luaran Individu (Subbab 5.1.3)**:
    * Semua bentuk TA (1 s.d. 6) menghasilkan laporan individu dengan judul berbeda yang ditetapkan sejak Sempro.
    * Irisan tim hanya boleh pada latar belakang umum / arsitektur; metodologi, implementasi, dan hasil wajib berbeda.
  * Menambahkan panduan **Template dan Slide Presentasi (Subbab 8.8)**: Word (.docx), PowerPoint (.pptx), dan LaTeX (.tex) di halaman Formulir.

---

### Komponen 2: Sinkronisasi Guardrails Repositori
#### [MODIFY] [AGENTS.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/AGENTS.md)
* Menambahkan aturan penomoran halaman (Tabel 8.4) pada Bagian 2 (Format Penulisan Naskah UNESCO).
* Menambahkan klausul fleksibilitas draf 1 sisi vs final bolak-balik.
* Menambahkan klausul luaran individu (Subbab 5.1.3) pada Bagian 3 & 4.

#### [MODIFY] [GEMINI.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/GEMINI.md)
* Menyelaraskan ringkasan format naskah UNESCO dengan aturan penomoran halaman (Tabel 8.4) dan draf cetak 1 sisi.

---

## Verification Plan

### Automated Verification
* Validasi keberadaan berkas dan sintaks markdown yang valid.
* Verifikasi konsistensi parameter penulisan UNESCO dan Tabel 8.4 di ketiga berkas dengan skrip pencocokan otomatis:
  ```powershell
  python -c "
  for path in ['.agents/skills/pedoman-ta-itera/SKILL.md', 'AGENTS.md', 'GEMINI.md']:
      text = open(path, encoding='utf-8').read()
      assert 'Tabel 8.4' in text or 'kanan atas' in text, f'{path} missing page numbering rule'
      assert '15,5' in text, f'{path} missing UNESCO dimension'
      print(f'Verified: {path}')
  "
  ```

### Manual Verification
* Meninjau apakah aturan penomoran halaman pada naskah LaTeX `thesis.tex` dan `config.sty` di folder `proposal-penelitian-andryano-123140205` telah siap mencerminkan konfigurasi ini (kanan atas ganjil, kiri atas genap, tengah bawah untuk halaman pertama bab).


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
