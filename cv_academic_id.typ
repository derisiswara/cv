// ============================================================================
// DERI SISWARA — DAFTAR RIWAYAT HIDUP AKADEMISI & PENELITI (BAHASA INDONESIA)
// Mengikuti gaya rapi CV Peneliti/Akademisi (referensi gaya BRIN)
// Compile: typst compile cv_academic_id.typ CV_Deri_Siswara_Academic_ID.pdf
// ============================================================================

#let teal = rgb("#1F6E5C")
#let ink = rgb("#1B2420")
#let muted = rgb("#4A5650")
#let rule_col = rgb("#C6D6CE")

#set document(
  title: "Daftar Riwayat Hidup — Deri Siswara",
  author: "Deri Siswara",
)

#set page(
  paper: "a4",
  margin: (top: 2.0cm, bottom: 2.0cm, left: 1.9cm, right: 1.9cm),
  header: context {
    set text(size: 8.5pt, fill: muted)
    grid(
      columns: (1fr, auto),
      [Daftar Riwayat Hidup — Deri Siswara],
      [15 Desember 2026],
    )
    v(-4pt)
    line(length: 100%, stroke: 0.4pt + rule_col)
  },
  footer: context {
    set text(size: 8.5pt, fill: muted)
    line(length: 100%, stroke: 0.4pt + rule_col)
    v(-4pt)
    grid(
      columns: (1fr, auto),
      [Halaman #counter(page).display("1 dari 1", both: true)],
      [derisiswara.github.io],
    )
  },
)

#set text(
  font: ("Segoe UI", "Arial"),
  size: 9.5pt,
  fill: ink,
  lang: "id",
  hyphenate: false,
)

#set par(leading: 0.58em, justify: true)

#show link: set text(fill: teal)

#let sec(title) = {
  v(10pt)
  block(breakable: false)[
    #text(size: 11pt, weight: "bold", fill: teal, tracking: 0.4pt)[#upper(title)]
    #v(-5pt)
    #line(length: 100%, stroke: 0.9pt + teal)
  ]
  v(4pt)
}

#let subsec(title) = {
  v(5pt)
  block(breakable: false)[
    #text(size: 9.8pt, weight: "bold", fill: teal)[#title]
  ]
  v(2pt)
}

#let entry(date, body) = {
  block(breakable: false, below: 6.5pt)[
    #grid(
      columns: (102pt, 1fr),
      column-gutter: 12pt,
      align: (left + top, left + top),
      text(size: 8.9pt, fill: muted, weight: "medium")[#date],
      body,
    )
  ]
}

#let pub(body) = {
  block(below: 5pt)[
    #pad(left: 16pt)[
      #par(first-line-indent: -16pt)[#body]
    ]
  ]
}

// ============================================================================
// HEADER / IDENTITAS
// ============================================================================
#grid(
  columns: (1.35fr, 1fr),
  column-gutter: 16pt,
  align: (left + top, right + top),
  [
    #text(size: 19pt, weight: "bold", fill: ink)[Deri Siswara]
    #v(-4pt)
    #text(size: 10pt, weight: "semibold", fill: teal)[Dosen | Peneliti Ekonomi, Ekonometrika & Sains Data]
    #v(4pt)
    #set text(size: 8.8pt, fill: ink)
    #set par(leading: 0.5em, justify: false)
    Email: #link("mailto:derisiswarads@gmail.com")[derisiswarads\@gmail.com] · Telepon: +62 813-8454-8488 \
    Website: #link("https://derisiswara.github.io/")[derisiswara.github.io] · GitHub: #link("https://github.com/derisiswara")[github.com/derisiswara] \
    LinkedIn: #link("https://www.linkedin.com/in/derisiswara/")[linkedin.com/in/derisiswara] \
    Google Scholar: #link("https://scholar.google.co.id/citations?user=NNhhI5IAAAAJ&hl=en")[scholar.google.co.id/citations?user=NNhhI5IAAAAJ]
  ],
  [
    #set text(size: 8.6pt, fill: muted)
    #set par(leading: 0.52em, justify: false)
    *Afiliasi Saat Ini:* \
    Departemen Regional, Bank Indonesia \
    Prodi Sains Data, Perbanas Institute \
    ESPOLEA, IPB University \
    #v(3pt)
    *Domisili:* Bogor, Jawa Barat, Indonesia
  ],
)

#v(6pt)
#text(size: 9.2pt)[
  Dosen dan peneliti di bidang ekonomi, ekonometrika terapan, dan sains data dengan pengalaman 6+ tahun dalam riset kebijakan publik bagi bank sentral, kementerian, regulator persaingan usaha, organisasi internasional, dan BUMN. Berpengalaman mendalam pada pemodelan deret waktu, data panel, spasial, inferensi kausal, serta _machine learning_ dan _deep learning_ dengan alur kerja reprodusibel menggunakan R, Stata, Python, Quarto, dan GitHub.
]

// ============================================================================
// 1. RIWAYAT PENDIDIKAN
// ============================================================================
#sec("Riwayat Pendidikan")

#entry("Sep 2021 – Agu 2024")[
  *Magister Sains (M.Si. / M.Sc.) Statistika dan Sains Data* \
  IPB University, Bogor, Indonesia · _Beasiswa Penuh Jabar Future Leaders Scholarship (JFLS)_ \
  _Tesis:_ Stock Market Early Warning using Deep Learning
]

#entry("Sep 2016 – Agu 2020")[
  *Sarjana Ekonomi (S.E. / B.Econ.) Ilmu Ekonomi Syariah* (_Cum Laude_) \
  IPB University, Bogor, Indonesia \
  _Skripsi:_ Stock Market Integration using the ARDL Approach
]

// ============================================================================
// 2. BIDANG MINAT PENELITIAN
// ============================================================================
#sec("Bidang Minat Penelitian")

Ekonometrika Terapan · Inferensi Kausal & Evaluasi Dampak Kebijakan · Deret Waktu Makroekonomi & Keuangan · Ekonometrika Panel & Spasial · Pemodelan Inter-Regional Input-Output (IRIO) · _Interpretable & Deep Machine Learning_ · Analitik Survei & Mikrosimulasi.

// ============================================================================
// 3. RIWAYAT PEKERJAAN PROFESIONAL
// ============================================================================
#sec("Riwayat Pekerjaan Profesional")

#entry("Feb 2026 – Jan 2027")[
  *Data Research Analyst*, Departemen Regional, Bank Indonesia \
  - Melakukan analisis ekonomi regional dan riset kebijakan subnasional yang berkontribusi pada penyusunan _Laporan Nusantara_ dan Kajian Ekonomi dan Keuangan Daerah (_KEKD_) di lima wilayah.
  - Mengkaji dampak ekonomi regional dari berbagai guncangan (kebakaran hutan dan lahan, penyesuaian harga BBM, serta guncangan global) menggunakan data mikro, data makro, dan model Inter-Regional Input-Output (IRIO).
  - Memperkuat pengendalian kualitas basis data harga pangan strategis PIHPS melalui pengembangan ambang batas spesifik komoditas untuk mendeteksi laporan harga stagnan (_stale prices_).
  - Membangun dasbor ekonomi regional interaktif untuk memantau PDRB triwulanan dan inflasi antarprovinsi.
]

#entry("Feb 2025 – Jan 2027")[
  *Dosen Tidak Tetap (Adjunct Lecturer)*, Program Studi Sains Data (FTI) & Fakultas Ekonomi, Perbanas Institute, Jakarta \
  - Mengampu mata kuliah _Machine Learning_, _Probabilitas dan Statistika_, serta _Manajemen Investasi_.
  - Merancang modul praktikum dan situs kuliah interaktif berbasis Python, R, dan Quarto.
]

#entry("2026 – Sekarang")[
  *Instruktur*, ESPOLEA (_Expert Group in Statistics and Data Science for Policy and Economics Analysis_), IPB University \
  - Memberikan pelatihan terapan di bidang ekonometrika, statistika, dan _machine learning_ untuk analisis ekonomi dan kebijakan.
]

#entry("2020 – 2025")[
  *Peneliti dan Konsultan Kuantitatif (Kontrak Jangka Pendek)* \
  IPB University, BRIN, KPPU, Kementerian Perdagangan, Kementerian Pertanian, Bank Indonesia, PT Pertamina, PT Pegadaian, APEC \
  - Melaksanakan kajian berbasis ekonometrika pada bidang ekonomi pertanian, pembangunan regional, perdagangan internasional, pasar keuangan, dan kebijakan persaingan usaha.
  - Memberikan konsultasi statistika dan ekonometrika bagi peneliti pascasarjana ekonomi dan bisnis dalam pengolahan data, strategi identifikasi, pemodelan, dan interpretasi hasil.
]

#entry("Feb 2021 – Des 2024")[
  *Asisten Dosen*, IPB University, Bogor \
  - Membantu pengajaran dan praktikum lima mata kuliah sarjana dan pascasarjana: Ekonomi Umum, Ekonometrika I & II, Metode Kuantitatif, Keuangan Empiris, serta Asisten Ekonometrika Data Panel Program Doktor Manajemen Bisnis.
]

// ============================================================================
// 4. RIWAYAT KEGIATAN PENELITIAN & KAJIAN KEBIJAKAN
// ============================================================================
#sec("Riwayat Kegiatan Penelitian & Kajian")

#entry("Sep – Des 2026")[
  *Peneliti*, Kajian Reformasi Subsidi Pupuk: _Stress Test_ Skema Nilai Komersial \
  _Lembaga:_ Kementerian Keuangan (DJSEF) dan GIZ \
  Membangun simulasi reprodusibel berbasis R dan Excel atas biaya subsidi enam jenis pupuk berdasarkan Permentan 6/2026 serta melakukan _stress test_ anggaran terhadap skenario harga pupuk internasional dan nilai tukar.
]

#entry("2026")[
  *Peneliti*, Pemodelan Guncangan Regional & Transfer Fiskal Berbasis IRIO \
  _Fokus:_ Penyusunan matriks Leontief IRIO 34 provinsi × 17/52 sektor untuk menganalisis transmisi _cost-push_ energi/komoditas dan dampak limpahan fiskal antarwilayah di Indonesia.
]

#entry("2026")[
  *Peneliti*, Pengukuran Aktivitas Ekonomi Subnasional Berbasis Citra Satelit _Nighttime Lights_ \
  _Fokus:_ Menggabungkan data penginderaan jauh Google Earth Engine (VIIRS _Nighttime Lights_) dan ekonometrika spasial sebagai proksi dinamika ekonomi regional.
]

#entry("Agu – Des 2025")[
  *Peneliti*, Kajian Pemanfaatan Perjanjian Perdagangan terhadap Perdagangan Jasa (IA-CEPA) \
  _Lembaga:_ ITAPS, Kementerian Perdagangan \
  Melakukan analisis kausal kontrafaktual menggunakan _Synthetic Control Method_ untuk mengevaluasi dampak IA-CEPA terhadap perdagangan jasa Indonesia.
]

#entry("Agu – Nov 2025")[
  *Peneliti*, Kajian Dampak Ekonomi dan Sosial Pembangunan Kereta Api Kalimantan Timur \
  _Lembaga:_ ITAPS, Bank Indonesia Kalimantan Timur \
  Menerapkan model Working-Leser, regresi deret waktu, dan analisis SWOT untuk menilai potensi pasar perkeretaapian regional.
]

#entry("Sep – Okt 2025")[
  *Analis Data*, Pengembangan Dasbor Interaktif Data Tes Psikologi Mahasiswa \
  _Lembaga:_ Telkom University \
  Merancang dan membangun dasbor interaktif berbasis R dan Quarto untuk menganalisis hasil tes psikologi lebih dari 24.000 mahasiswa.
]

#entry("Mei – Okt 2025")[
  *Peneliti*, Survei Monitoring Bantuan Sosial Non Tunai (BSNT) Tahun 2025 \
  _Lembaga:_ Bank Indonesia dan IPB University \
  Menyusun kuesioner, pedoman teknis berbasis web (Quarto & GitHub), serta analisis data R untuk survei nasional di 34 provinsi dan 46 Kantor Perwakilan Bank Indonesia.
]

#entry("Mei – Jul 2025")[
  *Konsultan & Analis Data*, _Implementation Study of Food Safety in APEC Regions_ (`SCSC_102_2024T`) \
  _Lembaga:_ APEC dan BRIN \
  Menganalisis data survei dari delapan ekonomi APEC mengenai keamanan pangan kuliner dan pengelolaan limbah makanan, serta mempresentasikan rekomendasi kebijakan pada lokakarya pemangku kepentingan di Bali.
]

#entry("Jun 2024 – Mar 2025")[
  *Konsultan & Analis Data*, Kajian Deteksi _Outlier_ pada Data Laporan Perbankan \
  _Lembaga:_ Bank Indonesia \
  Mengkaji dan mengimplementasikan lebih dari tujuh metode statistik deteksi anomali pada data laporan perbankan (>100.000 observasi) serta sesi berbagi pengetahuan bagi 30+ pegawai Bank Indonesia.
]

#entry("Feb – Agu 2024")[
  *Konsultan & Analis Data*, Kajian Dampak Sosial-Ekonomi Pembatasan BBM Bersubsidi \
  _Lembaga:_ PT Pertamina (Persero) \
  Melakukan evaluasi dampak kebijakan pembatasan BBM bersubsidi terhadap kemiskinan, inflasi, pengangguran, dan pertumbuhan ekonomi menggunakan mikrosimulasi data SUSENAS (50+ juta rumah tangga).
]

#entry("Mar 2024")[
  *Analis Data*, _Indonesia Report on ASEAN Competition Business Perception Index (ACBPI)_ \
  _Lembaga:_ Komisi Pengawas Persaingan Usaha (KPPU) \
  Melakukan analisis dan visualisasi data survei indeks persepsi persaingan usaha tingkat ASEAN.
]

#entry("Mei – Nov 2023")[
  *Peneliti*, Kajian Harga Pangan: Mekanisme Transmisi Harga 10 Komoditas Strategis \
  _Lembaga:_ Komisi Pengawas Persaingan Usaha (KPPU) \
  Menganalisis asimetri transmisi harga pada 10 komoditas pangan strategis menggunakan data bulanan PIHPS dan model _Nonlinear ARDL_ (NARDL).
]

#entry("Feb – Agu 2022")[
  *Peneliti*, _APEC Project `SCSC 08 2020T`: Capacity Building of Smart City Standards in the APEC Region_ \
  _Lembaga:_ APEC & Kajian Standardisasi Nasional \
  Melakukan asesmen empiris standar _Smart City_ pada empat kota besar di Indonesia dalam merespons pandemi COVID-19.
]

#entry("Des 2021 – Agu 2022")[
  *Junior Data Analyst*, Kajian Klasifikasi Nasabah & Pemetaan Sektor Risiko Kredit \
  _Lembaga:_ IPB University dan PT Pegadaian \
  Mengembangkan model prediksi gagal bayar berbasis regresi logistik (akurasi 85% pada 50.000+ data), peramalan risiko GARCH, dan pemetaan sektor non-gadai antar kantor wilayah.
]

#entry("2022")[
  *Peneliti*, Kajian _Spillover_ Volatilitas Pasar Keuangan & Ekonomi Regional \
  Menganalisis _spillover_ volatilitas Diebold-Yilmaz antara indeks saham hijau, konvensional, dan global; berkontribusi pada kajian pembangunan ekonomi daerah (Kota Depok dan Kalimantan Selatan).
]

#entry("Feb – Des 2021")[
  *Peneliti*, Kajian Kelayakan Sistem Resi Gudang (SRG) Komoditas Cabai dan Tembakau \
  _Lembaga:_ BAPPEBTI, Kementerian Perdagangan \
  Melakukan kajian finansial, manajemen harga, dan kelayakan sosial-ekonomi komoditas cabai (Feb–Apr 2021) dan tembakau (Okt–Des 2021) untuk Sistem Resi Gudang nasional.
]

#entry("Jul – Nov 2020")[
  *Supervisor & Asisten Peneliti*, Survei _Baseline_ Program YESS & Evaluasi Dampak DID \
  _Lembaga:_ Kementerian Pertanian (BPPSDMP) & IFAD (PBB) \
  Mensupervisi survei di empat kabupaten Jawa Barat (Cianjur, Subang, Sukabumi, Tasikmalaya) serta berkontribusi pada analisis _Difference-in-Differences_ petani di Lombok Timur.
]

#entry("2020 – 2021")[
  *Asisten Peneliti*, Kajian Kebijakan Input Pertanian (Karbosulfan) & Adopsi TIK Petani \
  Melakukan pemodelan regresi produksi pertanian dan analisis survei mikro terkait dampak literasi TIK terhadap pendapatan rumah tangga tani.
]

// ============================================================================
// 5. PENGALAMAN MENGAJAR & NARASUMBER PELATIHAN
// ============================================================================
#sec("Pengalaman Mengajar & Narasumber Pelatihan")

#entry("Apr 2026")[
  *Narasumber*, _ISEI Workshop: Analisis Regresi dan Structural Equation Modelling (SEM) dengan RStudio_, Kantor PP ISEI.
]

#entry("Agu 2025")[
  *Dosen Tamu*, _Machine Learning untuk Mahasiswa Ekonomi_, IPB University.
]

#entry("Mei 2025")[
  *Narasumber*, _Workshop RStudio 2025: Peningkatan Research Quality dengan RStudio_ (Jambi) & _Pengantar Quarto_ (Komunitas BelajaR).
]

#entry("Jun 2024 & Feb 2025")[
  *Pemateri*, Bank Indonesia Knowledge Sharing: _Formulasi Kewajaran Data LBUT Sistem Pembayaran & Jasa Keuangan_ (Lombok, Jun 2024) & _Studi Anomali dan Analisis Outlier Data Perbankan_ (Feb 2025).
]

#entry("Okt 2022")[
  *Pengajar*, _In-House Training (IHT): Advanced Statistics and Econometrics with RStudio & EViews (VAR/VECM & Data Panel)_, Bank Indonesia Institute (BINS, 30+ peneliti).
]

#entry("2022")[
  *Pengajar & Pemateri*, Pelatihan R Terapan (_ARIMA, ARCH-GARCH & Data Panel_) bagi Direktorat Jenderal Anggaran (DJA Kemenkeu), Kementerian Perdagangan, BGA Forecasting, dan ISEI; Pemateri Seri Webinar Ekonometrika, Spasial, Deret Waktu, RStudio/Quarto, dan Random Forest.
]

#entry("Okt 2021")[
  *Pengajar*, _Pelatihan R Dasar hingga VAR/VECM_, IPB Training.
]

// ============================================================================
// 6. PUBLIKASI
// ============================================================================
#sec("Publikasi")

#subsec("Artikel Jurnal")

#pub([
  *Siswara, D.*, & Pratiwi, N. B. I. (2026). Determinants of household cigarette and alcohol consumption in Indonesia: An Islamic economics perspective using Had Kifayah framework with interpretable machine learning and econometric approaches. _Halal Studies and Society_, 3(1), 14–17. #link("https://doi.org/10.29244/hass.3.1.14-17")[https://doi.org/10.29244/hass.3.1.14-17]
])

#pub([
  *Siswara, D.*, Soleh, A. M., & Wigena, A. H. (2024). Classification modeling with RNN-based, Random Forest, and XGBoost for imbalanced data: A case of early crash detection in ASEAN-5 stock markets. _Scientific Journal of Informatics_, 11(3), 569–582. #link("https://doi.org/10.15294/sji.v11i3.4067")[https://doi.org/10.15294/sji.v11i3.4067]
])

#pub([
  *Siswara, D.*, Siahaan, D. R. N., Fitrianto, A., Sartono, B., & Oktarina, S. D. (2022). Regional tourism development in Nusa Tenggara Barat: Maximizing local economic development. _EcceS (Economics, Social, and Development Studies)_, 9(2), 107–127. #link("https://doi.org/10.24252/ecc.v9i2.32194")[https://doi.org/10.24252/ecc.v9i2.32194]
])

#pub([
  *Siswara, D.*, Effendi, J., & Muthoharroh, M. (2021). The integration of Islamic stock markets of OIC countries in China stock market crisis and US-China trade war. _Al-Iqtishad: Jurnal Ilmu Ekonomi Syariah_, 13(1), 1–16. #link("https://doi.org/10.15408/aiq.v13i1.20820")[https://doi.org/10.15408/aiq.v13i1.20820]
])

#subsec("Prosiding Konferensi")

#pub([
  Herath, T., Pratiwi, N., Dinh, T., *Siswara, D.*, Nacar, A. A., & Vandergert, N. (2026). A data science framework for assessing village development and Sustainable Development Goals: A case study from West Java, Indonesia. Dalam _Integrated Uncertainty in Knowledge Modelling and Decision Making (IUKM 2026)_.
])

#subsec("Buku & Buku Ajar Terbuka")

#pub([
  Firdaus, M., Irawan, T., Ahmad, F. S., Siregar, H., *Siswara, D.*, & Jakariya, R. (2024). _Aplikasi Model Ekonometrika dengan RStudio_ (Edisi Kedua). Bogor: IPB Press.
])

#pub([
  Firdaus, M., Afendi, F., *Siswara, D.*, & Pratiwi, N. B. I. (2024). _Metode Kuantitatif dengan RStudio_. Bogor: IPB Press.
])

#pub([
  Firdaus, M., Irawan, T., Ahmad, F. S., Siregar, H., *Siswara, D.*, & Jakariya, R. (2020). _Aplikasi Model Ekonometrika dengan RStudio (Model Time-Series, Panel, Spatial)_. Bogor: IPB Press.
])

#pub([
  *Siswara, D.* (2026). _Applied Econometrics: Buku Ajar Interaktif Dwibahasa (ID/EN)_. Edisi Daring Terbuka: #link("https://derisiswara.github.io/econometrics/")[https://derisiswara.github.io/econometrics/]
])

// ============================================================================
// 7. PERANGKAT LUNAK & SUMBER TERBUKA
// ============================================================================
#sec("Perangkat Lunak & Sumber Terbuka")

#entry("Paket R")[
  *`grangertdyigraph`* — Paket R untuk pengujian Kausalitas Granger Toda-Yamamoto (`toda_yamamoto()`) dengan visualisasi jejaring kausalitas berarah (`plot_ty_network()`). \
  GitHub: #link("https://github.com/derisiswara/grangertdyigraph")[github.com/derisiswara/grangertdyigraph]
]

#entry("Situs Kode Buku")[
  *`econometricsbook` & `multivariatebook`* — Pendamping kode RStudio & Quarto reprodusibel untuk buku ekonometrika dan metode kuantitatif terbitan IPB Press. \
  Web: #link("https://derisiswara.github.io/econometricsbook/")[derisiswara.github.io/econometricsbook] · #link("https://derisiswara.github.io/multivariatebook/")[derisiswara.github.io/multivariatebook]
]

#entry("Aplikasi Shiny ML")[
  *`coronary-disease-shiny-r` & `coronary-disease-shiny-python`* — Dasbor interaktif prediksi risiko klinis sebagai contoh implementasi _end-to-end machine learning_ berbasis R Shiny dan Python Shiny.
]

// ============================================================================
// 8. PENGHARGAAN & BEASISWA
// ============================================================================
#sec("Penghargaan & Beasiswa")

#entry("2021 – 2024")[
  *Jabar Future Leaders Scholarship (JFLS)* — Beasiswa Penuh Pascasarjana Pemerintah Provinsi Jawa Barat.
]

#entry("14–20 Jun 2020")[
  *Oral Presenter*, _12th International Conference on Islamic Economics and Finance (ICIEF)_, Istanbul Sabahattin Zaim University (IZU, Istanbul, Turki), kerja sama IRTI–Islamic Development Bank (IsDB) & IAIE.
]

#entry("2019")[
  *Best Paper Award*, _International Islamic Economics Conference_, International Islamic University Malaysia (IIUM), Malaysia.
]

#entry("2018 – 2019")[
  *8× Juara 1 Kompetisi Akademik Nasional & Penerima Hibah Kementerian* — Lomba Karya Tulis/Paper (UMY, UIN Raden Intan Lampung, SPACE UP Univ. Pertamina, Semesta Univ. Djuanda), Business Plan (Unpad, EYBI-C IPB), Esai (IPB Book Fair), SEO IPB, serta penerima hibah KBMI (2019) & PKM (2018).
]

// ============================================================================
// 9. KETERAMPILAN PROFESIONAL & TEKNIS
// ============================================================================
#sec("Keterampilan Profesional & Teknis")

#entry("Ekonometrika & Stat.")[
  Deret Waktu (ARDL, NARDL, VAR/VECM, Toda-Yamamoto, GARCH), Ekonometrika Panel & Spasial (SAR/SEM/SDM, GWR), Inferensi Kausal (DiD, Synthetic Control, IV), Mikrosimulasi (SUSENAS), Inter-Regional Input-Output (IRIO), Deteksi _Outlier_, Desain Survei, SEM.
]

#entry("Machine Learning")[
  Random Forest, XGBoost, _Interpretable ML_ (SHAP), _Deep Learning_ (RNN, LSTM, GRU), _Causal Machine Learning_ (EconML).
]

#entry("Perangkat Lunak")[
  *Mahir:* R, Stata, Quarto, Markdown, GitHub, Microsoft Excel \
  *Menengah–Lanjut:* Python, SQL, R/Python Shiny, EViews, SPSS, Typst, LaTeX, Google Earth Engine
]

#entry("Bahasa")[
  Bahasa Indonesia (Bahasa Ibu) · Bahasa Inggris (Profesional)
]
