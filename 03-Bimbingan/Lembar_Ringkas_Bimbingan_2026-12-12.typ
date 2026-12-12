#set page(
  paper: "a4",
  margin: (x: 1.6cm, y: 1.5cm),
  footer: context [
    #set text(size: 8pt, fill: rgb("#64748b"))
    #grid(
      columns: (1fr, 1fr),
      align(left)[Lembar Konsultasi Bimbingan TA · Andryano Shevchenko Limbong (123140205)],
      align(right)[Halaman #counter(page).display() dari #counter(page).final().first()]
    )
  ]
)
#set text(font: "Times New Roman", size: 9.5pt, fill: rgb("#0f172a"))
#set par(leading: 0.58em, justify: true)

#box(
  width: 100%,
  fill: rgb("#0f294a"),
  inset: 12pt,
  radius: 4pt,
)[
  #text(fill: white, size: 12.5pt, weight: "bold")[
    LEMBAR RINGKAS BIMBINGAN TUGAS AKHIR (12 DESEMBER 2026, 15.00 WIB)
  ]
  #v(3pt)
  #text(fill: rgb("#cbd5e1"), size: 9pt)[
    *Mahasiswa:* Andryano Shevchenko Limbong (123140205) · *Pembimbing:* Hafiz Budi Firmansyah, S.Kom., M.Sc., Ph.D.\
    *Judul:* Mood-Arc Playlist Generation Berbasis Dynamic Mood Trajectory Menggunakan K-Nearest Neighbors dan Trajectory Alignment
  ]
]

#v(6pt)

== 1. Kondisi Akademik & Progres Awal (Per 12 Desember 2026)
#grid(
  columns: (1fr, 1fr),
  gutter: 10pt,
  box(stroke: 0.6pt + rgb("#cbd5e1"), inset: 8pt, radius: 3pt)[
    *Status Akademik Semester 8:*
    - Bebas mata kuliah wajib & tugas asdos/asprak mulai pertengahan Des 2026 (fokus penuh TA 1 + TA 2, 4-5 jam/hari).
    - Syarat SKS ($>= 100$), IPK ($>= 2,00$), bebas E, dan izin TA 1 + TA 2 Semester 8 terkonfirmasi.
    - Hadir Sempro mahasiswa lain: *1/2* (tinggal 1 kali lagi). Bimbingan TASYS: *0/4*.
  ],
  box(stroke: 0.6pt + rgb("#cbd5e1"), inset: 8pt, radius: 3pt)[
    *Progres Teknis Terverifikasi:*
    - *EDA DEAM (1.802 klip, 2 Hz):* *98,11%* lagu (1.768 klip) mengalami pergeseran mood internal ($Delta = 0,1937$, rentang $0,5950$).
    - *Replikasi Gaur & Donnelly:* 540 batch run selesai.
    - *PoC `smoke_test.py` (Q3->Q1, M=12):* Mean BJC turun (`0,2469` -> `0,2431`), Smoothness naik (`0,9781` -> `0,9818`).
  ]
)

#v(6pt)

== 2. Usulan Slot Bimbingan Des 2026 - Jan 2027 & Roadmap Semester 8
*Target Keras:* Daftar Sempro maks *Sen, 25 Jan 2027* (aman Jum, 22 Jan) -> Sidang Sempro *Feb 2027* -> Riset & Bab IV-V selesai *Mei 2027* -> Daftar Semhas *Sel, 25 Mei 2027* -> Sidang Akhir *Jun 2027*.

#table(
  columns: (auto, auto, 1.5fr, 1.2fr),
  inset: 5pt,
  stroke: 0.5pt + rgb("#94a3b8"),
  fill: (x, y) => if y == 0 { rgb("#1e293b") } else if calc.odd(y) { rgb("#f8fafc") } else { white },
  table.header(
    text(fill: white, weight: "bold")[Sesi],
    text(fill: white, weight: "bold")[Tanggal Usulan],
    text(fill: white, weight: "bold")[Pokok Bahasan],
    text(fill: white, weight: "bold")[Luaran / Status]
  ),
  [*#1*], [Rab, 16 Des 2026], [Validasi Bab I & kesepakatan formulasi Tahap 2 Bab III], [Bab I terkunci + TASYS 1/4],
  [*#2*], [Rab, 23 Des 2026], [Review revisi Bab I & kerangka Bab II (atau via email bila libur)], [Draf Bab II + TASYS 2/4],
  [*#3*], [Rab, 6 Jan 2027], [Review naskah utuh Bab I-III v1 & bukti PoC `smoke_test.py`], [Koreksi Bab II-III + TASYS 3/4],
  [*#4*], [Rab, 13 Jan 2027], [Verifikasi final Bab I-III, Turnitin $<= 25\%$, & Slide Sempro], [*TASYS 4/4 terpenuhi*],
  [*#5*], [Rab, 20 Jan 2027], [Buffer & ACC Final: TTD Formulir Pendaftaran Sempro], [Siap submit 22-25 Jan 2027],
)

*Pertanyaan Kunci Hari Ini:*
1. Apakah slot Rabu 14.00-15.30 WIB pada 16 Des, 23 Des (atau email/daring bila libur), 6 Jan, dan 13 Jan berkenan untuk sesi bimbingan saya, Pak?
2. Untuk target daftar Sempro maks 25 Januari dan sidang Februari, bagian mana di Bab I-III atau PoC yang perlu saya prioritaskan minggu ini?
3. Apakah pencatatan TASYS/Kartu Kendali bisa diajukan setiap selesai asistensi selama Desember-Januari?

#pagebreak()

== 3. Ringkasan 16 Pilar Fundamental TA (Acuan Diskusi Substansi)
#table(
  columns: (auto, 0.9fr, 2.5fr),
  inset: 4.5pt,
  stroke: 0.45pt + rgb("#cbd5e1"),
  fill: (x, y) => if y == 0 { rgb("#0f294a") } else if calc.odd(y) { rgb("#f8fafc") } else { white },
  table.header(
    text(fill: white, weight: "bold")[No],
    text(fill: white, weight: "bold")[Pilar],
    text(fill: white, weight: "bold")[Ketetapan Terkunci]
  ),
  [1], [*Area Riset*], [Music Information Retrieval (MIR) & Sequential Music Recommendation (Mood-Arc Playlist Generation).],
  [2], [*Judul TA*], [Mood-Arc Playlist Generation Berbasis Dynamic Mood Trajectory Menggunakan K-Nearest Neighbors dan Trajectory Alignment.],
  [3], [*Urgensi*], [Pendekatan static-point gagal menangkap pergerakan mood internal lagu; lompatan emosi kasar ($Delta > 0,25$) menaikkan skip rate hingga 37%.],
  [4], [*Research Gap*], [Belum ada studi yang menguji apakah trajectory dinamis mood internal menghasilkan transisi mood-arc lebih koheren dibanding static-point matching sekaligus mengujinya ke pendengar.],
  [5], [*Rumusan Masalah*], [(1) Arsitektur pipeline 2-tahap + trajectory alignment; (2) Kinerja Smoothness ($cal(S)$), Evenness ($cal(E)$), CBJC vs baseline; (3) Penerimaan perseptual (Blind A/B) & korelasinya.],
  [6], [*Tujuan & Manfaat*], [3 Tujuan terukur (turun $cal(S) >= 15\%$, Wilcoxon $p < 0,05$, Blind A/B $N >= 30$); manfaat teoretis (MIR) dan praktis (cetak biru sistem streaming).],
  [7], [*Batasan*], [2D Russell $[-1,0, +1,0]$; DEAM 1.802 klip (buang 15s awal -> 30s stabil / 60 timestamp 2 Hz); KNN deterministik; non-real-time; $M in {5, 10, 15}$; klip uji 30s.],
  [8], [*Landasan Teori*], [Russell (1980) + Belaref (2024), MER dinamis & lag persepsi 1,5-3s (Eerola 2026), inersia transisi REMAST (Wang 2024), Sequential Playlist Generation.],
  [9], [*Dataset (DEAM)*], [Dipilih dari telaah 47 dataset MER: 1.802 klip MP3 dengan anotasi 2 Hz + Song-Level Holdout Split 80/20 (1.442 indeks / 360 uji) anti data leakage.],
  [10], [*Metode Inti*], [Prapemrosesan (normalisasi + moving average 3-timestamp) -> Tahap 1 KNN Candidate Retrieval -> Tahap 2 Dynamic Trajectory Alignment + penalti BJC.],
  [11], [*Baseline*], [(1) Replikasi Gaur & Donnelly (2023/2024) (static-point matching) dan (2) Naive Random Retrieval.],
  [12], [*Evaluasi & Ablasi*], [Metrik $cal(S)$, $cal(E)$, CBJC lintas 4 rute; Uji Ablasi (Trajectory Filter ON vs OFF); Wilcoxon ($alpha=0,05$); Blind A/B ($N>=30$, Cronbach $alpha>=0,70$, Spearman).],
  [13], [*Hipotesis*], [Model trajectory menurunkan $cal(S)$ signifikan tanpa merusak $cal(E)$ dan lebih disukai pendengar karena menyelaraskan vektor outro-intro.],
  [14], [*Tools*], [Python, PyTorch, Librosa, NumPy/SciPy/scikit-learn, fixed seed, serta dokumentasi modular siap Code Walkthrough (10% bobot sidang).],
  [15], [*Risiko & Fallback*], [Bila filter trajectory tidak unggul merata di semua rute, fokus analisis diagnostik per kuadran & pembuktian artefak PCC statis pada rute lintas kuadran.],
  [16], [*Etika & Validitas*], [Lisensi akademik DEAM, informed consent & UU PDP No. 27/2022 untuk responden, serta Threats to Validity internal/eksternal.],
)

#v(6pt)

== 4. Opsi User Listening Study (Untuk Diskusi Jika Ditanyakan)
Usulan utama adalah *Skenario 2 (Uji Klip Sambungan Transisi 30 Detik)*:
- *Stimulus:* 6 pasang klip sambungan (15s outro lagu $i$ + 15s intro lagu $i+1$), membandingkan versi Baseline vs Trajectory secara acak buta (*Blind A/B*).
- *Efisiensi:* +- 5-7 menit per responden ($N >= 30$), bebas kelelahan dengar dan bias preferensi genre, fokus mengukur *Perceived Smoothness*, *Acoustic Continuity*, dan *Emotional Naturalness* (Likert 1-5).
- *Pembagian Tahap:* Desain metodologi dan instrumen dikunci di Bab III Sempro (TA 1), sedangkan pengumpulan data 30 responden dilakukan pada tahap riset TA 2 (April 2027).
