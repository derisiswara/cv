// ============================================================================
// DERI SISWARA — FULL ACADEMIC & POLICY RESEARCHER CV (ENGLISH)
// Styled after clean Indonesian academic researcher CV layout (BRIN style)
// Compile: typst compile cv_academic_en.typ CV_Deri_Siswara_Academic_EN.pdf
// ============================================================================

#let teal = rgb("#1F6E5C")
#let ink = rgb("#1B2420")
#let muted = rgb("#4A5650")
#let rule_col = rgb("#C6D6CE")

#set document(
  title: "Curriculum Vitae — Deri Siswara",
  author: "Deri Siswara",
)

#set page(
  paper: "a4",
  margin: (top: 2.0cm, bottom: 2.0cm, left: 1.9cm, right: 1.9cm),
  header: context {
    set text(size: 8.5pt, fill: muted)
    grid(
      columns: (1fr, auto),
      [Curriculum Vitae — Deri Siswara],
      [15 December 2026],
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
      [Page #counter(page).display("1 of 1", both: true)],
      [derisiswara.github.io],
    )
  },
)

#set text(
  font: ("Segoe UI", "Arial"),
  size: 9.5pt,
  fill: ink,
  lang: "en",
  hyphenate: false,
)

#set par(leading: 0.58em, justify: true)

#show link: set text(fill: teal)

// Section heading helper (Clean teal small-caps style)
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

// Two-column academic timeline entry (Date left, Detail right)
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

// Hanging-indent publication citation
#let pub(body) = {
  block(below: 5pt)[
    #pad(left: 16pt)[
      #par(first-line-indent: -16pt)[#body]
    ]
  ]
}

// ============================================================================
// HEADER / IDENTITY BLOCK
// ============================================================================
#grid(
  columns: (1.35fr, 1fr),
  column-gutter: 16pt,
  align: (left + top, right + top),
  [
    #text(size: 19pt, weight: "bold", fill: ink)[Deri Siswara]
    #v(-4pt)
    #text(size: 10pt, weight: "semibold", fill: teal)[Lecturer | Researcher in Economics and Data Science]
    #v(4pt)
    #set text(size: 8.8pt, fill: ink)
    #set par(leading: 0.5em, justify: false)
    Email: #link("mailto:derisiswarads@gmail.com")[derisiswarads\@gmail.com] · Phone: +62 813-8454-8488 \
    Website: #link("https://derisiswara.github.io/")[derisiswara.github.io] · GitHub: #link("https://github.com/derisiswara")[github.com/derisiswara] \
    LinkedIn: #link("https://www.linkedin.com/in/derisiswara/")[linkedin.com/in/derisiswara] \
    Google Scholar: #link("https://scholar.google.co.id/citations?user=NNhhI5IAAAAJ&hl=en")[scholar.google.co.id/citations?user=NNhhI5IAAAAJ]
  ],
  [
    #set text(size: 8.6pt, fill: muted)
    #set par(leading: 0.52em, justify: false)
    *Current Affiliations:* \
    Regional Department, Bank Indonesia \
    Data Science Program, Perbanas Institute \
    ESPOLEA, IPB University \
    #v(3pt)
    *Location:* Bogor, West Java, Indonesia
  ],
)

#v(6pt)
#text(size: 9.2pt)[
  Applied econometrician, lecturer, and quantitative researcher with 6+ years of experience delivering policy-oriented research for central banks, ministries, competition regulators, international organizations, and state-owned enterprises. Trained in time-series, panel, spatial, and causal inference econometrics alongside machine learning and deep learning, with reproducible workflows in R, Stata, Python, Quarto, and GitHub.
]

// ============================================================================
// 1. EDUCATION
// ============================================================================
#sec("Education")

#entry("Sep 2021 – Aug 2024")[
  *M.Sc. in Statistics and Data Science* \
  IPB University, Bogor, Indonesia · _Fully funded by Jabar Future Leaders Scholarship (JFLS)_ \
  _Thesis:_ Stock Market Early Warning using Deep Learning
]

#entry("Sep 2016 – Aug 2020")[
  *B.Econ. in Islamic Economics* (_Cum Laude_) \
  IPB University, Bogor, Indonesia \
  _Thesis:_ Stock Market Integration using the ARDL Approach
]

// ============================================================================
// 2. RESEARCH INTERESTS
// ============================================================================
#sec("Research Interests")

Applied Econometrics · Causal Inference & Policy Evaluation · Macroeconomic & Financial Time Series · Panel & Spatial Econometrics · Inter-Regional Input-Output (IRIO) Modelling · Interpretable & Deep Machine Learning · Survey Analytics & Microsimulation.

// ============================================================================
// 3. PROFESSIONAL EXPERIENCE
// ============================================================================
#sec("Professional Experience")

#entry("Feb 2026 – Jan 2027")[
  *Data Research Analyst*, Regional Department, Bank Indonesia (Central Bank of Indonesia) \
  - Conduct regional economic analysis and policy research on subnational issues, contributing to _Laporan Nusantara_ and Regional Economic and Financial Assessment (_KEKD_) reports across five regions.
  - Assess regional economic impacts of shocks (forest and land fires, fuel price adjustments, and global shocks) using microdata, macro indicators, and Inter-Regional Input-Output (IRIO) models.
  - Strengthen quality control of the PIHPS strategic food price database by developing commodity-specific thresholds flagging stale (unchanged) price reports.
  - Develop interactive regional economic dashboards to monitor quarterly GRDP and inflation across provinces.
]

#entry("Feb 2025 – Jan 2027")[
  *Adjunct Lecturer*, Data Science Program (Faculty of Information Technology) & Faculty of Economics, Perbanas Institute, Jakarta \
  - Teach Machine Learning, Probability and Statistics, and Investment Management courses.
  - Design hands-on lab sessions and reproducible course websites using Python, R, and Quarto.
]

#entry("2026 – Present")[
  *Instructor*, ESPOLEA (Expert Group in Statistics and Data Science for Policy and Economics Analysis), IPB University \
  - Deliver applied training in econometrics, statistics, and machine learning for economic and policy analysis.
]

#entry("2020 – 2025")[
  *Researcher and Quantitative Consultant (Short-term Contracts)* \
  IPB University, BRIN, KPPU, Ministry of Trade, Ministry of Agriculture, Bank Indonesia, PT Pertamina, PT Pegadaian, APEC \
  - Executed policy-oriented econometric research covering agricultural economics, regional development, international trade, financial markets, and competition policy.
  - Provided statistical and econometric consulting to graduate researchers in economics and business on data processing, identification strategies, modelling, and interpretation.
]

#entry("Feb 2021 – Dec 2024")[
  *Assistant Lecturer*, IPB University, Bogor \
  - Assisted five undergraduate and graduate courses: General Economics, Econometrics I & II, Quantitative Methods, Empirical Finance, and Doctoral Business Management Econometrics (Panel Data TA).
  - Developed practical empirical case studies using R and Stata.
]

// ============================================================================
// 4. RESEARCH & POLICY PROJECTS (2020–2026)
// ============================================================================
#sec("Research & Policy Projects")

#entry("Sep – Dec 2026")[
  *Researcher*, Fertilizer Subsidy Reform Study: Stress Test of the Commercial Value Scheme \
  _Institution:_ Ministry of Finance (DJSEF) and GIZ \
  Built a reproducible R and Excel simulation of subsidy costs for six fertilizers under Permentan 6/2026 and stress-tested the national subsidy budget against international fertilizer price and exchange rate scenarios.
]

#entry("2026")[
  *Researcher*, Inter-Regional Input-Output (IRIO) Regional Shock & Fiscal Spillover Modelling \
  _Focus:_ 34-Province × 17/52-Sector Leontief IRIO matrices analyzing multi-regional cost-push and fiscal transfer transmission mechanisms across Indonesia.
]

#entry("2026")[
  *Researcher*, Subnational Economic Activity Assessment via Satellite Nighttime Lights \
  _Focus:_ Combining Google Earth Engine (VIIRS Nighttime Lights) remote sensing data with spatial econometric methods to proxy regional economic dynamics.
]

#entry("Aug – Dec 2025")[
  *Researcher*, Utilization Study of Trade Agreement Impact on Trade in Services \
  _Institution:_ ITAPS, Ministry of Trade (Kemendag) \
  Conducted counterfactual causal analysis using the Synthetic Control Method to evaluate the impact of IA-CEPA on Indonesia’s trade in services.
]

#entry("Aug – Nov 2025")[
  *Researcher*, Economic and Social Impact Analysis of East Kalimantan Railway Development \
  _Institution:_ ITAPS, Bank Indonesia East Kalimantan Regional Office \
  Applied the Working-Leser model, time-series regression, and SWOT analysis to evaluate regional railway market potential.
]

#entry("Sep – Oct 2025")[
  *Data Analyst*, Dashboard Development for Psychology Test Data \
  _Institution:_ Telkom University \
  Designed and developed interactive R and Quarto dashboards and automated pipelines analyzing psychology test results for more than 24,000 students.
]

#entry("May – Oct 2025")[
  *Researcher*, Non-Cash Social Assistance Monitoring Survey (BSNT 2025) \
  _Institution:_ Bank Indonesia and IPB University \
  Developed survey instruments and web-based technical guidelines (Quarto & GitHub) for a nationwide survey across 34 provinces and 46 Bank Indonesia regional offices, alongside R data analytics.
]

#entry("May – Jul 2025")[
  *Consultant & Data Analyst*, Implementation Study of Food Safety in APEC Regions (`SCSC_102_2024T`) \
  _Institution:_ APEC and BRIN \
  Analyzed survey data from eight APEC economies on women culinary food safety and waste management; delivered data-driven recommendations at the Bali stakeholder workshop.
]

#entry("Jun 2024 – Mar 2025")[
  *Consultant & Data Analyst*, Outlier Detection Study in Banking Report Data \
  _Institution:_ Bank Indonesia \
  Researched and implemented more than seven statistical outlier detection methods on daily and monthly banking report datasets exceeding 100,000 records, followed by knowledge-sharing with 30+ Bank Indonesia staff.
]

#entry("Feb – Aug 2024")[
  *Consultant & Data Analyst*, Socio-Economic Impact Analysis of Subsidized Fuel Restrictions \
  _Institution:_ PT Pertamina (Persero) \
  Conducted distributional impact assessments of subsidized fuel policy reforms on poverty, inflation, unemployment, and GDP growth using SUSENAS microsimulation (50M+ households).
]

#entry("Mar 2024")[
  *Data Analyst*, Indonesia Report on ASEAN Competition Business Perception Index (ACBPI) \
  _Institution:_ KPPU (Indonesia Competition Commission) \
  Conducted survey data analytics and policy visualization for Indonesia’s competition perception assessment.
]

#entry("May – Nov 2023")[
  *Researcher*, Food Price Analysis: Price Transmission Mechanism of 10 Selected Commodities \
  _Institution:_ KPPU (Indonesia Competition Commission) \
  Analyzed asymmetric upstream-to-retail price transmission across 10 strategic food commodities using monthly PIHPS series and Nonlinear ARDL (NARDL) models.
]

#entry("Feb – Aug 2022")[
  *Researcher*, APEC Project `SCSC 08 2020T`: Capacity Building of Smart City Standards in the APEC Region \
  _Institution:_ APEC & National Standardization Research \
  Conducted empirical Smart City standards assessment across four major Indonesian cities in dealing with the COVID-19 pandemic.
]

#entry("Dec 2021 – Aug 2022")[
  *Junior Data Analyst*, Customer Classification & Sectoral Credit Risk Mapping Study \
  _Institution:_ IPB University and PT Pegadaian \
  Built a logistic probability-of-default model (85% accuracy on 50K+ records), GARCH risk forecasts, and regional non-pawned sectoral mapping across Pegadaian offices.
]

#entry("2022")[
  *Researcher*, Financial Volatility Spillovers & Regional Economic Policy Studies \
  Analyzed Diebold-Yilmaz volatility spillovers between Indonesian green, conventional, and global equity indices; contributed quantitative analysis to regional development studies (Depok & South Kalimantan).
]

#entry("Feb – Dec 2021")[
  *Researcher*, Warehouse Receipt System (SRG) Eligibility Studies: Chili & Tobacco \
  _Institution:_ BAPPEBTI (Commodity Futures Trading Regulatory Agency), Ministry of Trade \
  Conducted financial, price-management, and socio-economic eligibility assessments for chili (Feb–Apr 2021) and tobacco (Oct–Dec 2021) under Indonesia’s Warehouse Receipt System.
]

#entry("Jul – Nov 2020")[
  *Supervisor & Research Assistant*, Baseline Survey of the YESS Programme & DID Impact Assessment \
  _Institution:_ Ministry of Agriculture (BPPSDMP) & IFAD (United Nations) \
  Supervised field data collection and processing across four West Java regencies (Cianjur, Subang, Sukabumi, Tasikmalaya) and contributed to Difference-in-Differences baseline impact assessment (East Lombok).
]

#entry("2020 – 2021")[
  *Research Assistant*, Agricultural Input Policy (Karbosulfan) & ICT-Farmer Income Studies \
  Conducted production regression modelling and survey micro-analysis assessing agricultural input policies and rural ICT adoption.
]

// ============================================================================
// 5. TEACHING, WORKSHOPS & INVITED TRAINING
// ============================================================================
#sec("Teaching, Workshops & Invited Training")

#entry("Apr 2026")[
  *Instructor*, ISEI Workshop: _Analisis Regresi dan Structural Equation Modelling (SEM) dengan RStudio_, Kantor PP ISEI.
]

#entry("Aug 2025")[
  *Guest Lecturer*, _Machine Learning untuk Mahasiswa Ekonomi_, IPB University.
]

#entry("May 2025")[
  *Trainer & Speaker*, _Workshop RStudio 2025: Peningkatan Research Quality dengan RStudio_ (Jambi) & _Pengantar Quarto_ (Komunitas BelajaR).
]

#entry("Jun 2024 & Feb 2025")[
  *Speaker*, Bank Indonesia Knowledge Sharing: _Formulating Fairness Formula for LBUT Payment Systems & Financial Services Data_ (Lombok, Jun 2024) & _Outlier Analysis in Banking Report Data_ (Feb 2025).
]

#entry("Oct 2022")[
  *Trainer*, _In-House Training (IHT): Advanced Statistics and Econometrics with RStudio & EViews (VAR/VECM & Panel Data)_, Bank Indonesia Institute (BINS, 30+ researchers).
]

#entry("2022")[
  *Instructor*, Applied R Econometrics Trainings (_ARIMA, ARCH-GARCH & Panel Data_) for Directorate General of Budget (DJA Ministry of Finance), Ministry of Trade (Kemendag), BGA Forecasting, and ISEI; Speaker across Econometrics, Spatial, Time Series, RStudio/Quarto, and Random Forest Webinar Series.
]

#entry("Oct 2021")[
  *Trainer*, _Pelatihan R Basic hingga VAR/VECM_, IPB Training.
]

// ============================================================================
// 6. PUBLICATIONS
// ============================================================================
#sec("Publications")

#subsec("Journal Articles")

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

#subsec("Conference Proceedings")

#pub([
  Herath, T., Pratiwi, N., Dinh, T., *Siswara, D.*, Nacar, A. A., & Vandergert, N. (2026). A data science framework for assessing village development and Sustainable Development Goals: A case study from West Java, Indonesia. In _Integrated Uncertainty in Knowledge Modelling and Decision Making (IUKM 2026)_.
])

#subsec("Books & Open Textbooks")

#pub([
  Firdaus, M., Irawan, T., Ahmad, F. S., Siregar, H., *Siswara, D.*, & Jakariya, R. (2024). _Aplikasi Model Ekonometrika dengan RStudio_ (2nd ed.). Bogor: IPB Press.
])

#pub([
  Firdaus, M., Afendi, F., *Siswara, D.*, & Pratiwi, N. B. I. (2024). _Metode Kuantitatif dengan RStudio_. Bogor: IPB Press.
])

#pub([
  Firdaus, M., Irawan, T., Ahmad, F. S., Siregar, H., *Siswara, D.*, & Jakariya, R. (2020). _Aplikasi Model Ekonometrika dengan RStudio (Model Time-Series, Panel, Spatial)_. Bogor: IPB Press.
])

#pub([
  *Siswara, D.* (2026). _Applied Econometrics: Bilingual Interactive Quarto Textbook (ID/EN)_. Open Online Edition: #link("https://derisiswara.github.io/econometrics/")[https://derisiswara.github.io/econometrics/]
])

// ============================================================================
// 7. SOFTWARE & OPEN-SOURCE
// ============================================================================
#sec("Software & Open-Source")

#entry("R Package")[
  *`grangertdyigraph`* — Toda-Yamamoto Granger Causality tests (`toda_yamamoto()`) with automated directed network graph visualization (`plot_ty_network()`). \
  GitHub: #link("https://github.com/derisiswara/grangertdyigraph")[github.com/derisiswara/grangertdyigraph]
]

#entry("Companion Sites")[
  *`econometricsbook` & `multivariatebook`* — Open reproducible RStudio & Quarto code companions for IPB Press econometrics and quantitative methods textbooks. \
  Web: #link("https://derisiswara.github.io/econometricsbook/")[derisiswara.github.io/econometricsbook] · #link("https://derisiswara.github.io/multivariatebook/")[derisiswara.github.io/multivariatebook]
]

#entry("Shiny ML Apps")[
  *`coronary-disease-shiny-r` & `coronary-disease-shiny-python`* — Interactive clinical diagnostic ML dashboards illustrating end-to-end deployment in R Shiny and Python Shiny.
]

// ============================================================================
// 8. HONORS, AWARDS & SCHOLARSHIPS
// ============================================================================
#sec("Honors, Awards & Scholarships")

#entry("2021 – 2024")[
  *Jabar Future Leaders Scholarship (JFLS)* — Fully funded graduate study scholarship, Provincial Government of West Java.
]

#entry("14–20 Jun 2020")[
  *Oral Presenter*, _12th International Conference on Islamic Economics and Finance (ICIEF)_, Istanbul Sabahattin Zaim University (IZU, Istanbul, Turkey), jointly organized with IRTI–Islamic Development Bank (IsDB) & IAIE.
]

#entry("2019")[
  *Best Paper Award*, _International Islamic Economics Conference_, International Islamic University Malaysia (IIUM), Malaysia.
]

#entry("2018 – 2019")[
  *8× 1st Place National Academic Competitions & Ministry Grants* — Paper Competitions (UMY, UIN Raden Intan Lampung, SPACE UP Pertamina Univ., Semesta Djuanda Univ.), Business Plan (Unpad, EYBI-C IPB), Essay (IPB Book Fair), SEO IPB, plus KBMI (2019) & PKM (2018) Ministry Grant Awardee.
]

// ============================================================================
// 9. PROFESSIONAL & TECHNICAL SKILLS
// ============================================================================
#sec("Professional & Technical Skills")

#entry("Econometrics & Stat.")[
  Time Series (ARDL, NARDL, VAR/VECM, Toda-Yamamoto, GARCH), Panel & Spatial Econometrics (SAR/SEM/SDM, GWR), Causal Inference (DiD, Synthetic Control, IV), Microsimulation (SUSENAS), Inter-Regional Input-Output (IRIO), Outlier Detection, Survey Design, SEM.
]

#entry("Machine Learning")[
  Random Forest, XGBoost, Interpretable ML (SHAP), Deep Learning (RNN, LSTM, GRU), Causal Machine Learning (EconML).
]

#entry("Software & Tools")[
  *Advanced:* R, Stata, Quarto, Markdown, GitHub, Microsoft Excel \
  *Proficient:* Python, SQL, R/Python Shiny, EViews, SPSS, Typst, LaTeX, Google Earth Engine
]

#entry("Languages")[
  Indonesian (Native) · English (Professional Working Proficiency)
]
