---
title: "Rencana Final Opsi 2: Tutup Celah Sitasi Bab II & Bab III (55 -> 64 Entri)"
type: plan
date: 2026-12-30
time_wib: "01:11"
status: implemented
category: referensi-audit
topic: "Penutupan Celah Sitasi Bab II & Bab III (Opsi 2: 55 -> 64 Entri)"
conversation_id: e2313357-b5d0-401a-9077-75acf065b3d0
source_artifact: "e2313357-b5d0-401a-9077-75acf065b3d0/opsi-2-plan.md"
daily_log: "[[2026-12-30]]"
prompt_history: "[[Prompt-2026-12-30]]"
paired_artifacts:
  - "[[BRIEF-2026-12-30-01-padat-2b-dan-opsi-2-audit-sitasi]]"
related_todolist:
  - "[[PLAN-2026-12-30-02-audit-kecukupan-48-pdf-bab1-bab3-gaur-dmdd]]"
  - "[[02-Phase-02-Bab-2-Tinjauan-Pustaka]]"
  - "[[03-Phase-03-Bab-3-Metodologi-Desain]]"
related_folders:
  - "proposal-penelitian-andryano-123140205/"
  - "proposal-penelitian-andryano-123140205/chapters/"
  - "proposal-penelitian-andryano-123140205/referensi/"
  - "referensi/"
  - "Catatan-Memori/Catatan-Memori-Logs/04-Literatur-Review/"
  - "Catatan-Memori/Catatan-Memori-Logs/03-Bimbingan/"
related_files:
  - "proposal-penelitian-andryano-123140205/references.bib"
  - "proposal-penelitian-andryano-123140205/chapters/chapter-1.tex"
  - "proposal-penelitian-andryano-123140205/chapters/chapter-2.tex"
  - "proposal-penelitian-andryano-123140205/chapters/chapter-3.tex"
  - "proposal-penelitian-andryano-123140205/thesis.pdf"
---

> [!success] Status Realisasi (30 Desember 2026)
> Rencana ini sudah **dieksekusi penuh (`implemented`)** pada commit repo proposal **`10f3904`** (`55 -> 64` aktif, `2022-2026 = 33/64 = 51,6%`, PDF `49_` sampai `51_` di kedua folder `referensi/`) dan commit vault Obsidian **`1a7547f`**. **Opsi 3 dilewati** sesuai arahan pengguna. Rangkuman hasil ada di [[BRIEF-2026-12-30-01-padat-2b-dan-opsi-2-audit-sitasi]].

---

# Rencana Final Opsi 2: Tutup Celah Sitasi Bab II & Bab III (`55 -> 64` Entri)

## Goal Description

Menutup seluruh celah sitasi minor Bab II dan Bab III sekaligus memperkuat argumen statistik **Teorema Limit Pusat (`N >= 30`)** dan **level dengar headphone (`65-70 dB SPL`)** dengan sumber yang terverifikasi, tanpa menurunkan rasio kebaruan Tabel 5.9 (`2022-2026 >= 50%`).

### Dampak Metrik Eksak

| Metrik | Baseline (`1935c72` / `5383227`) | Proyeksi & Hasil Akhir Opsi 2 | Perubahan |
| :--- | :---: | :---: | :--- |
| Entri aktif (`thesis.bbl`) | 55 | **64** (`+4` `< 2022`, `+5` `2022-2026`) | `0` *orphan*, `0` *missing* |
| PDF di `referensi/` (root & proposal) | 48 | **51** (`45` aktif + `6` belum disitasi) | Tersalin di 2 folder |
| Kelengkapan DOI | 44 / 55 (80,0%) | **51 / 64 (79,7%)** | `+7` entri ber-DOI |
| **2022 sampai 2026** (Tabel 5.9 >= 50%) | 28 / 55 (50,9%) | **33 / 64 (51,6%)** | **Lulus (buffer +2)** |
| **2024 sampai 2026** | 18 / 55 (32,7%) | **22 / 64 (34,4%)** | Naik `+1,7%` |
| **2025 sampai 2026** | 13 / 55 (23,6%) | **16 / 64 (25,0%)** | Naik `+1,4%` |

---

## Temuan Verifikasi Sitasi (`CLT N >= 30` & `65-70 dB SPL`)

1. **Klarifikasi `ITU-R BS.1116-3` (`29_standar_2015_...pdf`, §8.4):**
   - §8.4.1.1 menetapkan level referensi **loudspeaker** **`L_ref = 78 ± 0,25 dBA`**, sedangkan §8.4.2 hanya meminta level **headphone** disesuaikan agar setara *loudness* dengan medan suara referensi.
   - Standar ini **tidak** menyebut angka `65-70 dB SPL` secara langsung. Karena itu, parameter **`65-70 dB SPL`** tepat disandingkan dengan **WHO-ITU H.870 (2022)** (`<= 80 dBA` untuk 40 jam/minggu pada dewasa; mode konservatif `<= 75 dBA`) sebagai batas aman paparan audio headphone.
2. **Sitasi *Central Limit Theorem* (`N >= 30`) yang sekaligus memperkuat pilihan uji Wilcoxon:**
   - **`kwak2017central`** (Kwak & Kim, *Korean J. Anesthesiol.* 2017, `doi:10.4097/kjae.2017.70.2.144`): rujukan populer heuristik `n >= 30` pada statistik terapan.
   - **`aziz2025sample`** (Aziz, Nayem, & Kibria, *JOSMA* 7(2), Des 2025, `doi:10.22452/josma.vol7no2.2`): studi simulasi mutakhir yang mengkritik `n >= 30` untuk distribusi miring (*skewed*), sehingga memperkuat alasan Bab III tetap memakai uji non-parametrik Wilcoxon Signed-Rank Test.

---

## Temuan Terverifikasi dari PDF `49_`, `50_`, `51_`

| File PDF | Citekey | Fakta Terverifikasi dari PDF |
| :--- | :--- | :--- |
| `49_artikel_2024_Content-driven...pdf` (`29` hal.) | `deldjoo2024content` | **Deldjoo, Schedl, & Knees (2024)**, *Computer Science Review* vol. 51, art. `100618` (`arXiv:2107.11803v2`, `doi:10.1016/j.cosrev.2024.100618`). Meninjau **55 artikel**, *onion model* 5 lapis konten musik, dan 6 tantangan termasuk *sequence recommendation* dan *context-awareness*. |
| `50_artikel_2025_Beyond the past...pdf` (`6` hal.) | `tran2025beyond` | **Tran, Sguerra, Meseguer-Brocal, Briand, & Moussallam (2025)**, **ACM RecSys '25** (`arXiv:2507.17356v2`, `doi:10.1145/3705328.3748018`). Model **REACTA** pada katalog **50.000 trek** (2023), meraih `NDCG_Exp = 3,30%` (`REACTA-P`). |
| `51_artikel_2025_Text2Playlist...pdf` (`7` hal.) | `delcluze2025text2playlist` | **Delcluze, Khoury, Vast, Arnaudo, Briand, Bendada, & Bouabça (2025)**, `arXiv:2501.05894v1` (fitur produksi **Deezer**, Jul 2024 ke `5%` lalu `20%` Okt 2024; `45%` playlist hasil sistem kembali didengarkan dibanding `27%` playlist manual). |

---

## Ringkasan Perubahan yang Diterapkan

1. **`references.bib`:** tambah 3 klasik Bab III (`yeo2000new`, `tukey1977exploratory`, `cover1967nearest`), 3 pendukung CLT/dB SPL (`kwak2017central`, `aziz2025sample`, `whoitu2022h870`), dan 3 PDF baru `2024-2025` (`deldjoo2024content`, `tran2025beyond`, `delcluze2025text2playlist`).
2. **`chapter-1.tex` & `chapter-2.tex`:** integrasi `deldjoo2024content`, `tran2025beyond`, dan `delcluze2025text2playlist` pada Subbab `1.1`, Subbab `2.1.6`, dan 3 baris baru Tabel `2.1`.
3. **`chapter-3.tex`:** TikZ `s1` (`55 -> 64 referensi akademik`), baris `69` (`IQR`/`Yeo-Johnson`/`PCA`), baris `84` (`KNN`), dan baris `240` (`CLT` + `WHO-ITU H.870` + `ITU-R BS.1116-3` §8.4).
4. **Obsidian:** `Spreadsheet-Studi-Literatur.md` (`[P-32]` s.d. `[P-35]`), `02-Bank-Pertanyaan-Dosen.md` (**Q4** -> `64` entri), dan `Padat-2B.md`.
5. **Verifikasi:** kompilasi penuh 4x (`xelatex -> bibtex -> xelatex x2`), `0` warning/missing BibTeX, `0` undefined citation/reference, `0` `??`, dan `Active=64` (`Orphans=[]`, `Missing=[]`).
