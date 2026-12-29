---
title: "Rencana Penataan Subfolder Kronologis Bimbingan pada Portal Dosen"
type: plan
date: 2026-11-20
time_wib: "21:13"
status: implemented
category: gdrive-bimbingan
topic: "Finalisasi Sprint 1 & Standarisasi Google Drive"
conversation_id: f45672a8-8809-4dc9-83d6-725f53661ca1
source_artifact: "f45672a8-8809-4dc9-83d6-725f53661ca1/portal_dosen_subfolder_bimbingan_plan.md"
daily_log: "[[2026-11-20]]"
prompt_history: "[[Prompt-2026-11-20]]"
paired_artifacts:
  - "[[BRIEF-2026-11-20-03-finalisasi-sprint1-dan-gdrive]]"
related_todolist:
  - "[[08-Task-Setup-GDrive-dan-Backup]]"
  - "[[01-Phase-01-Bab-1-Pendahuluan]]"
related_folders:
  - "Catatan-Memori/Catatan-Memori-Logs/"
  - "GDrive_Sprint_1_Deliverables/"
  - "google_workspace/"
  - "google_workspace/sync_drive_structure.py/"
  - "referensi/"
  - "scripts/"
  - "scripts/backup_sync_gdrive.ps1/"
related_files:
  - "Catatan-Memori/Catatan-Memori-Logs/09-todolist/fix_gdrive.md"
  - "google_workspace/sync_drive_structure.py"
  - "scripts/backup_sync_gdrive.ps1"
tags:
  - todolist
  - plan-artifact
  - gdrive-bimbingan
  - status/implemented
---

> [!abstract] Metadata Rencana (PLAN) & Tautan Obsidian
> - **Tanggal & Waktu:** 2026-11-20, 21:13 WIB
> - **Topik Sesi:** Finalisasi Sprint 1 & Standarisasi Google Drive
> - **Status:** Selesai (implemented)
> - **Sumber Artefak:** `f45672a8-8809-4dc9-83d6-725f53661ca1/portal_dosen_subfolder_bimbingan_plan.md`
> - **Log Harian:** Daily Log: [[2026-11-20]] | Prompt History: [[Prompt-2026-11-20]]
> - **Pasangan Brief-Log:** [[BRIEF-2026-11-20-03-finalisasi-sprint1-dan-gdrive]]
> - **Catatan 09-todolist Terkait:** [[08-Task-Setup-GDrive-dan-Backup]], [[01-Phase-01-Bab-1-Pendahuluan]]
> - **Folder Terkait:** `Catatan-Memori/Catatan-Memori-Logs/`, `GDrive_Sprint_1_Deliverables/`, `google_workspace/`, `google_workspace/sync_drive_structure.py/`, `referensi/`, `scripts/`, `scripts/backup_sync_gdrive.ps1/`
> - **Berkas Terkait:** `Catatan-Memori/Catatan-Memori-Logs/09-todolist/fix_gdrive.md`, `google_workspace/sync_drive_structure.py`, `scripts/backup_sync_gdrive.ps1`
> - **Navigasi:** [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]]

---

# 🗂️ Rencana Penataan Subfolder Kronologis Bimbingan pada Portal Dosen

## Deskripsi Sasaran
Merestrukturisasi isi folder **`00_PORTAL_DOSEN_PEMBIMBING`** (ID: `1whfbLHNvW9IOjwj5CHuFqsYg13P3FhNq`) pada Google Drive agar tidak menumpuk berkas lepas di *root* portal, melainkan dikelompokkan secara teratur berdasarkan **Sesi Bimbingan Kronologis** (`01_Bimbingan_<Topik>`, `02_Bimbingan_<Topik>`, dst.).

Dengan arsitektur ini:
1. **Dosen Pembimbing (Pak Hafiz Budi Firmansyah, S.Kom., M.Sc.)** dapat dengan mudah melacak histori kemajuan mahasiswa dari Bimbingan #1 hingga Bimbingan #4 menjelang pendaftaran Seminar Proposal.
2. Setiap sesi bimbingan memiliki satu bundel mandiri berisi:
   - Draf naskah yang relevan dengan topik pertemuan tersebut.
   - Slide presentasi mingguan pekan tersebut.
   - Bukti visual/eksperimen pendukung.
   - Lembar agenda dan notulensi pertemuan.
3. Seluruh berkas lama tetap aman (**ZERO DELETE**), dipindahkan/diunggah ke dalam folder sesi bimbingan yang tepat.

```mermaid
flowchart TD
    subgraph RootPortal ["📁 00_PORTAL_DOSEN_PEMBIMBING/"]
        RDM["📄 README_PANDUAN_PEMBIMBING.txt<br/><i>(Index & Kontak Mahasiswa)</i>"]
        
        subgraph S1 ["📁 01_Bimbingan_Bab1_dan_Replikasi_Baseline_DEAM/ ⭐ [AKTIF PEKAN INI]"]
            P1["📄 Draf_Bab1_Pendahuluan_123140205.pdf"]
            S1_SLD["📊 Slide_Progres_M01_Baseline_DEAM_123140205.pdf"]
            S1_PLT["🖼️ Plot_Traversal_DEAM_Terbaru.png"]
            S1_NOT["📝 Agenda_dan_Catatan_Bimbingan_01.txt"]
        end

        subgraph S2 ["📁 02_Bimbingan_Bab2_dan_Sintesis_Literatur/ [NEXT]"]
            P2["📄 Placeholder Agenda & Matriks 21 Paper"]
        end

        subgraph S3 ["📁 03_Bimbingan_Bab3_Desain_Pipeline_Trajectory/ [NEXT]"]
            P3["📄 Placeholder Metodologi & Formulasi Alignment"]
        end

        subgraph S4 ["📁 04_Bimbingan_Finalisasi_dan_ACC_Sempro/ [NEXT]"]
            P4["📄 Placeholder Form Persetujuan Sempro & Naskah Utuh"]
        end
    end

    RDM -.-> S1
    RDM -.-> S2
    RDM -.-> S3
    RDM -.-> S4
```

---

## User Review Required
> [!IMPORTANT]
> **1. Strategi Pemindahan Berkas di Google Drive:**
> Di dalam folder `00_PORTAL_DOSEN_PEMBIMBING` saat ini terdapat 4 berkas (`Draf_Proposal_Terbaru.pdf`, `Slide_Progres_Terbaru.pdf`, `Plot_Traversal_DEAM_Terbaru.png`, dan `README_PANDUAN_PEMBIMBING.txt`).
> - Berkas-berkas sesi 1 ini akan dimasukkan ke dalam subfolder baru: **`01_Bimbingan_Bab1_dan_Replikasi_Baseline_DEAM/`**.
> - Di tingkat luar `00_PORTAL_DOSEN_PEMBIMBING`, kita pertahankan berkas `README_PANDUAN_PEMBIMBING.txt` sebagai peta petunjuk agar saat dosen membuka tautan Google Drive, beliau langsung diarahkan membuka folder `01_Bimbingan_Bab1_dan_Replikasi_Baseline_DEAM/`.
> - **Prinsip Zero Delete:** Tidak ada berkas atau folder yang dihapus.

---

## Open Questions
> [!NOTE]
> - Apakah penamaan folder `01_Bimbingan_Bab1_dan_Replikasi_Baseline_DEAM` sudah sesuai dengan preferensi Anda, atau ingin disingkat menjadi `01_Bimbingan_Bab1_EDA`?  
> *(Rekomendasi: `01_Bimbingan_Bab1_dan_Replikasi_Baseline_DEAM` lebih baik karena secara eksplisit memperlihatkan deliverable ganda naskah + kode).*

---

## Proposed Changes

### Komponen 1: Pemutakhiran Staging Folder Lokal & Skrip Backup
Memperbarui [scripts/backup_sync_gdrive.ps1](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/scripts/backup_sync_gdrive.ps1) agar menyusun subfolder bimbingan di lokal sebelum disinkronkan.

#### [MODIFY] `scripts/backup_sync_gdrive.ps1`
- Menambahkan subfolder di bawah `$portalDir`:
  - `$bimbingan1Dir = Join-Path $portalDir "01_Bimbingan_Bab1_dan_Replikasi_Baseline_DEAM"`
  - `$bimbingan2Dir = Join-Path $portalDir "02_Bimbingan_Bab2_dan_Sintesis_Literatur"`
  - `$bimbingan3Dir = Join-Path $portalDir "03_Bimbingan_Bab3_Desain_Pipeline_Trajectory"`
  - `$bimbingan4Dir = Join-Path $portalDir "04_Bimbingan_Finalisasi_dan_ACC_Sempro"`
- Menyalin slide PDF, naskah Bab 1 PDF, plot traversal, dan catatan agenda ke dalam `$bimbingan1Dir`.

---

### Komponen 2: Pembaruan Skrip Google Drive Cloud Sync
Memperbarui [google_workspace/sync_drive_structure.py](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/google_workspace/sync_drive_structure.py) untuk mengeksekusi pembuatan subfolder bimbingan di Google Drive.

#### [MODIFY] `google_workspace/sync_drive_structure.py`
- Mencari atau membuat folder `01_Bimbingan_Bab1_dan_Replikasi_Baseline_DEAM` di dalam `00_PORTAL_DOSEN_PEMBIMBING`.
- Memindahkan/mengunggah berkas-berkas bimbingan 1 ke subfolder tersebut.
- Membuat folder placeholder untuk bimbingan berikutnya (`02_Bimbingan_...`, `03_Bimbingan_...`, `04_Bimbingan_...`) dengan file `README_AGENDA.txt` di dalamnya.

```python
# Potongan logika pembuatan subfolder bimbingan di portal dosen:
portal_id = folder_map['00_PORTAL_DOSEN_PEMBIMBING']['id']

sessions = [
    ("01_Bimbingan_Bab1_dan_Replikasi_Baseline_DEAM", "Sesi #01: Validasi Bab 1, Gap Riset, dan Replikasi Baseline DEAM (20-21 Nov 2026)"),
    ("02_Bimbingan_Bab2_dan_Sintesis_Literatur", "Sesi #02: Validasi Bab 2 Tinjauan Pustaka & Matriks 21 Paper (Target 22-23 Nov 2026)"),
    ("03_Bimbingan_Bab3_Desain_Pipeline_Trajectory", "Sesi #03: Validasi Bab 3 Metodologi & Formulasi Trajectory Alignment (Target 23-24 Nov 2026)"),
    ("04_Bimbingan_Finalisasi_dan_ACC_Sempro", "Sesi #04: Finalisasi Naskah Utuh & Persetujuan Pendaftaran Sempro (Target 24-25 Nov 2026)")
]

for folder_name, desc in sessions:
    sub_folder = find_or_create_subfolder(service, folder_name, portal_id)
    # Upload berkas bimbingan sesi terkait...
```

---

### Komponen 3: Pemutakhiran Dokumentasi & Index
Memperbarui [Catatan-Memori/Catatan-Memori-Logs/09-todolist/fix_gdrive.md](file:///D:/Kuliah/Semester%207/Tugas%20Akhir/Proposal%20Tugas%20Akhir/Catatan-Memori/Catatan-Memori-Logs/09-todolist/fix_gdrive.md) agar struktur pohon direktori di dokumentasi mencerminkan subfolder sesi bimbingan ini.

#### [MODIFY] `Catatan-Memori/Catatan-Memori-Logs/09-todolist/fix_gdrive.md`
- Perbarui struktur tree folder pada seksi `00_PORTAL_DOSEN_PEMBIMBING`.

---

## Verification Plan

### Automated Tests
1. **Verifikasi Staging Folder Lokal:**
   ```powershell
   powershell -File "scripts\backup_sync_gdrive.ps1"
   Test-Path "GDrive_Sprint_1_Deliverables\00_PORTAL_DOSEN_PEMBIMBING\01_Bimbingan_Bab1_dan_Replikasi_Baseline_DEAM\Slide_Progres_M01_Baseline_DEAM_123140205.pdf"
   ```
   *Expected:* Berhasil keluar dengan exit code 0 dan mengembalikan `True`.
2. **Verifikasi Sinkronisasi Google Drive:**
   ```powershell
   python google_workspace/sync_drive_structure.py
   python -m google_workspace.cli drive list --query "'1whfbLHNvW9IOjwj5CHuFqsYg13P3FhNq' in parents and trashed=false"
   ```
   *Expected:* Menampilkan folder `01_Bimbingan_Bab1_dan_Replikasi_Baseline_DEAM` dan folder bimbingan lainnya di dalam portal dosen.

### Manual Verification
1. Buka tautan Google Drive portal dosen di browser:  
   `https://drive.google.com/drive/folders/1whfbLHNvW9IOjwj5CHuFqsYg13P3FhNq`
2. Pastikan di dalamnya terlihat folder tersusun rapi:
   - `01_Bimbingan_Bab1_dan_Replikasi_Baseline_DEAM`
   - `02_Bimbingan_Bab2_dan_Sintesis_Literatur`
   - `03_Bimbingan_Bab3_Desain_Pipeline_Trajectory`
   - `04_Bimbingan_Finalisasi_dan_ACC_Sempro`
3. Masuk ke folder `01_Bimbingan_...` dan pastikan file PDF naskah, slide, dan plot traversal dapat dibuka dan dibaca dengan lancar.


---

Navigasi: [[00-Index-PLAN]] | [[00-Index-BRIEF-LOG]] | [[00-Index-Todolist]] | [[Master-Dashboard]]
