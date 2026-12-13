<div align="center">

# Anatomy of a Decline

### What happened to Stack Overflow's Q&A ecosystem between 2015 and April 2024? A SQL-first analysis of 66.5M rows in PostgreSQL

![PostgreSQL](https://img.shields.io/badge/PostgreSQL-17.10-336791?logo=postgresql&logoColor=white)
![DuckDB](https://img.shields.io/badge/DuckDB-1.5.6-FFF000?logo=duckdb&logoColor=black)
![SQL](https://img.shields.io/badge/Language-SQL-blue)
![Rows](https://img.shields.io/badge/Rows%20Processed-66.5M-success)

**37.5M posts · 22.5M users · 6.55M post links · 8 SQL modules (M0–M7)**

</div>

---

## Key Findings

*All figures are from the full dataset. 2024 covers January 1 to April 1 only and is never mixed into full-year comparisons.*

| # | Finding | Evidence |
|---|---------|----------|
| 1 | Annual question volume fell about 56.5% from 2016 to 2023 | 2,197,266 → 954,742 questions |
| 2 | The unanswered share nearly tripled | 12.81% (2015) → 36.77% (2023) |
| 3 | Median time to first answer more than tripled | 0.58 h (2015) → 2.02 h (2023) |
| 4 | Average answer score fell | 2.88 (2015) → 0.78 (2023) |
| 5 | Answering is highly concentrated | Top 10% of named contributors wrote 74.48% of named-contributor answers |
| 6 | Python overtook JavaScript in question volume | 2019 |
| 7 | Indexing helped selective lookups, not every query | Parent lookup 5,214.998 ms → 0.364 ms; large join about 2.36% slower |

| Annual question volume | Unanswered question share |
|:---:|:---:|
| ![Questions by year](charts/questions_by_year.png) | ![Unanswered share](charts/unanswered_share.png) |

| Average answer score | Median first-answer time (hours) |
|:---:|:---:|
| ![Average answer score](charts/average_answer_score.png) | ![Median first-answer hours](charts/median_first_answer_hours.png) |

📄 **[Executive report (PDF)](Anatomy_of_a_Decline_Executive_Report.pdf)** · 📊 **[Annual metrics (CSV)](annual_key_metrics.csv)** · ⏱️ **[Benchmark results (CSV)](m6_benchmark_comparison.csv)**

> **Scope note.** This project reports observed patterns and associations. It does **not** claim that ChatGPT or any other single cause produced the decline. Volume was already falling before late 2022 (see [Limitations](#limitations)).

---

## Contents

1. [Project Summary](#project-summary)
2. [Research Questions](#research-questions)
3. [Recommendations](#recommendations)
4. [Technology Stack](#technology-stack)
5. [Dataset and Scale](#dataset-and-scale)
6. [Architecture and Pipeline](#architecture-and-pipeline)
7. [SQL Modules M0–M7](#sql-modules-m0m7)
8. [Detailed Results](#detailed-results)
9. [SQL Performance Optimization](#sql-performance-optimization)
10. [Data Validation](#data-validation)
11. [Limitations](#limitations)
12. [Next Steps](#next-steps)
13. [How to Run](#how-to-run)
14. [Skills Demonstrated](#skills-demonstrated)

---

## Project Summary

The project is framed as an assignment from Stack Overflow's management to a data analyst:

> *"Investigate what happened to our Q&A ecosystem, identify changes in user activity, understand which technologies are declining, and investigate whether contributors are leaving the platform."*

DuckDB extracts selected columns from public Parquet files, and **PostgreSQL 17.10** is the analytical database, holding **66,548,797 rows** across Posts, Users and PostLinks. Eight SQL modules cover data auditing, time-series activity, technology trends, contributor concentration, answer quality and latency, duplicate links, performance optimization, and validation.

| Item | Detail |
|------|--------|
| Primary database | PostgreSQL 17.10 (`anatomy_of_a_decline`) |
| Extraction engine | DuckDB 1.5.6 (Parquet to CSV) |
| Data window | January 1, 2015 to April 1, 2024 (2024 is partial) |
| Entities | Posts, Users, PostLinks |
| Modules | M0–M7, executed on the full dataset |
| Deliverables | SQL scripts, result files, charts, annual metrics CSV, benchmark CSV, executive report |

---

## Research Questions

| Focus area | Question | Module |
|------------|----------|--------|
| Data trustworthiness | Is the dataset complete, consistent and well-typed enough to analyze? | M0 |
| Platform activity | How did question volume, unanswered rates and answers per question change? | M1 |
| Technology trends | Which technologies gained or lost question share? | M2 |
| Contributors | How many contributors are active, and how concentrated is answering? | M3 |
| Quality and latency | Did answer scores and time to first answer change? | M4 |
| Duplicates | How are duplicate and related-post links recorded? | M5 |
| Performance | Which indexes measurably improve queries, and which do not? | M6 |
| Correctness | Are the data and results structurally valid and reproducible? | M7 |

---

## Recommendations

These follow from the observed patterns. They are suggestions for further action, not proven causal conclusions.

1. **Investigate the 2023 jump in unanswered questions (21.35% → 36.77%).** The change is much larger than in any prior year, so check whether it reflects a real shift or a measurement artifact before acting on it.
2. **Treat answerer concentration as a retention risk.** With 74.48% of named-contributor answers coming from the top 10%, losing a small group of experts would affect answer coverage disproportionately.
3. **Monitor median first-answer time as a health metric.** It rose from 0.58 h to 2.02 h, and the median is the right measure because the mean (452.67 h) is skewed by extreme delays.
4. **Track technology share, not only volume.** Python's share peaked at 16.69% in 2022 and fell to 13.62% in 2023, which suggests share-based monitoring would reveal shifts that raw counts hide while total volume declines.

---

## Technology Stack

| Technology | Role |
|------------|------|
| **PostgreSQL 17.10** | Staging, cleaning, analysis, indexing, validation |
| **DuckDB 1.5.6** | Reads source Parquet files and exports selected columns to CSV |
| **SQL** | Data preparation, analysis, performance testing, validation |
| **Git / GitHub** | Version control and publication |
| **Windows CMD** | Command-line execution |

---

## Dataset and Scale

**Source:** the public [ClickHouse Stack Overflow dataset](https://clickhouse.com/docs/fr/get-started/sample-datasets/stackoverflow), hosted as [Parquet files](https://datasets-documentation.s3.eu-west-3.amazonaws.com/stackoverflow/parquet/).

**Used:** Posts, Users, PostLinks. **Excluded:** post Body text, Votes, Comments, PostHistory and Badges, because the research questions did not need them.

| Table | Rows | Exported CSV size |
|-------|-----:|------------------:|
| Posts | 37,541,972 | 5,230,334,229 bytes |
| Users | 22,484,235 | 1,909,710,536 bytes |
| PostLinks | 6,552,590 | 390,964,037 bytes |
| **Total** | **66,548,797** | **7,531,008,802 bytes (~7.53 GB)** |

| Post type | Count |
|-----------|------:|
| Questions | 16,055,694 |
| Answers | 21,437,911 |
| Other types (total − questions − answers) | 48,367 |

A roughly 5% development sample (1,876,170 posts; 893,997 users; 328,525 post links) was used for query design and debugging. **All findings come from the full dataset.**

---

## Architecture and Pipeline

```mermaid
flowchart LR
    A[Parquet files<br/>ClickHouse S3] --> B[DuckDB 1.5.6<br/>column selection]
    B --> C[CSV exports<br/>7.53 GB]
    C --> D[(PostgreSQL 17.10<br/>full_staging)]
    D --> E[(full_core<br/>typed tables, PKs, ANALYZE)]
    E --> F[M0–M7 SQL modules]
    F --> G[Results, charts,<br/>executive report]
```

| Schema | Purpose |
|--------|---------|
| `staging` / `core` / `analytics` | Development sample: raw imports, typed tables, analytical objects |
| `full_staging` | Full dataset raw imports |
| `full_core` | Full dataset typed tables with primary keys |

**Design decisions**
- **Staging and core are separate.** Raw imports stay untouched, and typed tables are built from them.
- **Primary keys and `ANALYZE`** were applied on the core tables to enforce uniqueness and refresh planner statistics.
- **The PostgreSQL data directory** was moved to `D:\PostgreSQL\data` to resolve storage limits on the original drive.
- **Row-count parity** between staging and core was verified:

| Entity | `full_staging` | `full_core` | Match |
|--------|---------------:|------------:|:-----:|
| Posts | 37,541,972 | 37,541,972 | ✅ |
| Users | 22,484,235 | 22,484,235 | ✅ |
| PostLinks | 6,552,590 | 6,552,590 | ✅ |

**Earlier DuckDB investigation.** Before the PostgreSQL build, an original DuckDB-based investigation was documented in 127 steps. 125 SQL statements were recovered and organized, and 108 approved result files were exported. These counts are different, and the project does not claim every step has a recovered SQL file.

---

## SQL Modules M0–M7

All modules ran on the full dataset. Scripts and results are in `outputs/full_data/`.

| Module | Theme | What it does |
|--------|-------|--------------|
| **M0** | Data quality and audit | Confirms scale, date coverage, post-type composition, missing values |
| **M1** | Time series | Yearly questions, unanswered share, answers per question |
| **M2** | Technology and tags | Parses pipe-delimited tags with `REGEXP_SPLIT_TO_TABLE`; per-year technology shares |
| **M3** | Contributors | Active contributors, reputation groups, top-10% concentration (user ID 0 excluded) |
| **M4** | Quality and latency | Score distribution; median first-answer time (the mean is skewed) |
| **M5** | Duplicate links | Link types, questions marked as duplicates, self-links, missing IDs |
| **M6** | Performance | Three indexes plus a reused partial index; before/after benchmarks and execution plans |
| **M7** | Testing and validation | Primary keys, invalid types, nulls, date window, row-count parity, referential checks |

Two corrections made along the way:
- **Tag parsing (M2):** the original approach was fixed so tags split properly, because bad parsing would distort tag counts.
- **Concentration (M3):** the calculation was corrected and user ID 0 was excluded because it does not represent an identifiable individual.

---

## Detailed Results

### Annual metrics (complete years; 2024 partial, marked \*)

| Year | Questions | Unanswered share | Avg. answer score | Median first answer (h) |
|------|----------:|-----------------:|------------------:|------------------------:|
| 2015 | 2,190,962 | 12.81% | 2.88 | 0.58 |
| 2016 | 2,197,266 | 14.53% | 2.76 | 0.65 |
| 2017 | 2,112,254 | 15.98% | 2.56 | 0.69 |
| 2018 | 1,884,953 | 17.06% | 2.39 | 0.79 |
| 2019 | 1,762,223 | 17.25% | 2.05 | 0.87 |
| 2020 | 1,864,300 | 18.11% | 1.70 | 0.91 |
| 2021 | 1,544,929 | 19.57% | 1.46 | 1.03 |
| 2022 | 1,351,280 | 21.35% | 1.08 | 1.22 |
| 2023 | **954,742** | **36.77%** | **0.78** | **2.02** |
| 2024\* | 192,785 | 47.49% | 0.51 | 2.34 |

Answers per question fell from 1.432 (2015) to 1.095 (2023).

### Technology trends
- Python overtook JavaScript in question volume in **2019** and led through 2023.
- Python's question share: **6.23% (2015) → 16.69% (2022) → 13.62% (2023)**.
- React activity peaked in **2020**.

### Contributor concentration (user ID 0 excluded)

| Metric | Result |
|--------|-------:|
| Named contributors | 2,498,336 |
| Answers by named contributors | 21,209,787 |
| Top 10% contributor count | 249,834 |
| Answers by top 10% | 15,798,032 |
| **Share of named-contributor answers** | **74.48%** |

Active contributors rose through 2020 and then declined. Higher-reputation groups generally had higher average answer scores.

### Answer quality

| Metric | Result |
|--------|-------:|
| Total answers | 21,437,911 |
| Average score | 2.13 |
| Median score | 1 |
| Positive / zero / negative | 11,827,613 / 9,064,237 / 546,061 |

Accepted answers had higher average scores than non-accepted answers.

### Response latency

| Metric | Result |
|--------|-------:|
| Questions with answers | 13,119,639 |
| Average first-answer time | 452.67 h (skewed by extreme delays) |
| **Median first-answer time** | **0.83 h** |

### Duplicate relationships

| Metric | Result |
|--------|-------:|
| Link type 1 | 5,794,532 |
| Link type 3 | 758,058 |
| Questions marked as duplicates | 671,414 |
| Distinct linked original questions | 323,810 |

These are *recorded link relationships*, not a complete census of duplicates.

---

## SQL Performance Optimization

Indexes added: `full_posts_creation_date_idx`, `full_posts_owner_user_idx`, `full_posts_parent_id_idx`, plus the partial index from M4 (answers by parent and date).

| Query | Baseline (ms) | Optimized (ms) | Change |
|-------|--------------:|---------------:|--------|
| Date range | 4,638.023 | 411.392 | 91.1% faster |
| Post-type count | 5,458.954 | 4,679.760 | 14.3% faster |
| Owner lookup | 4,956.134 | 11.563 | ≈99.77% faster |
| Parent lookup | 5,214.998 | 0.364 | ≈99.99% faster |
| Large join | 21,534.266 | 22,041.888 | ≈2.36% slower |

**Execution-plan observations**
- Several optimized queries used **index-only scans**.
- The post-type count stayed on a **parallel sequential scan**, which explains its modest gain.
- The join stayed a **parallel hash join** with heavy temporary-file activity and did not benefit from the indexes.

**Interpretation.** Indexing delivered large gains for selective lookups and a substantial gain for the date-range filter. It did not speed up every query. The result is workload-specific optimization, not a universal speedup. Differences of a few percent (14.3% faster, 2.36% slower) are small and may fall within normal run-to-run variation, so only the large gains should be read as clear effects.

Partitioning, BRIN comparisons and materialized views were considered in planning but are **not** reported as completed, and no results are claimed for them.

---

## Data Validation

**Checks performed (M7):** duplicate primary keys, invalid post types, null scores, negative answer counts, answers with missing parent IDs, records outside the date window, staging/core row-count parity, accepted-answer relationships.

**Issue investigated and resolved.** An initially flagged post type 7 turned out to be a legitimate Stack Exchange Moderator Nomination. The valid-type list was corrected to include types 7 and 8, and final validation reported **zero invalid post types**.

### Known gaps (unresolved)

| Gap | Count |
|-----|------:|
| Accepted-answer references with no matching answer record | 8,797,979 |
| Answers whose parent question record is absent | 1,460,874 |

The accepted-answer gap is larger than half the 16.06M questions, which is too large to be explained by the date window alone. One untested possibility is that the source data encodes "no accepted answer" with a placeholder value rather than NULL, which would inflate the count. The parent-question gap may partly reflect questions that predate January 2015. **Neither explanation has been verified, and neither gap is presented as confirmed corruption.** See [Next Steps](#next-steps).

---

## Limitations

| Limitation | Implication |
|------------|-------------|
| **Partial-year 2024** | Data ends April 1, 2024; 2024 values are not comparable to full years. |
| **Pre-existing decline** | Volume was already falling before late 2022 (2,197,266 in 2016 → 1,351,280 in 2022), so the later decline cannot be attributed to one event. |
| **No causal claims** | Results are observed patterns; they do not prove why the decline happened. |
| **Answer-score age effect** | Newer answers have had less time to collect votes, so part of the 2.88 → 0.78 decline may reflect answer age rather than quality. A fixed-window score (for example, score within 30 days) would control for this and has not been computed. |
| **2023 unanswered jump** | The rise from 21.35% to 36.77% in one year is much larger than earlier changes and has not been decomposed or checked for measurement artifacts. |
| **Survivorship bias** | Deleted posts are absent from public dumps. |
| **Referential gaps** | See [Data Validation](#data-validation); causes are not established. |
| **Duplicate-link counts** | They reflect recorded relationships, not all duplicates. |
| **Latency measure** | The mean (452.67 h) is skewed; the median (0.83 h overall) is the primary measure. |
| **Benchmarks** | Timings come from one hardware/software environment and apply only to the tested queries. Small differences may be noise. |
| **Scope** | Analysis is yearly; weekly series, counterfactual modeling and recursive duplicate-chain traversal were planned but are not claimed. |

---

## Next Steps

- [ ] Re-run the accepted-answer gap check excluding placeholder values (for example `0`) and report the revised count.
- [ ] Check whether missing parent IDs all fall below the smallest question ID in the dataset.
- [ ] Recompute answer scores at a fixed age to remove the answer-age confound.
- [ ] Break down the 2023 unanswered jump by month and by tag.
- [ ] Repeat each benchmark several times and report the median with the cache state.
- [ ] Add an ER diagram of the core tables.

---

## How to Run

**Prerequisites:** PostgreSQL 17.x, DuckDB CLI, Git, Windows command line, and about 8 GB or more of free disk space for the exported CSVs (database footprint not recorded; measure it).

```bash
git clone https://github.com/Mohammed-Haji-Mudabbir/Anatomy-of-a-Decline.git
cd Anatomy-of-a-Decline
```

1. **Get the data** (not included): download the yearly Posts files (e.g. `posts/2020.parquet`), `users.parquet` and `postlinks.parquet` from the [ClickHouse dataset directory](https://datasets-documentation.s3.eu-west-3.amazonaws.com/stackoverflow/parquet/).
2. **Create the database and schemas:**
   ```sql
   CREATE DATABASE anatomy_of_a_decline;
   -- inside anatomy_of_a_decline
   CREATE SCHEMA staging;
   CREATE SCHEMA core;
   CREATE SCHEMA analytics;
   CREATE SCHEMA full_staging;
   CREATE SCHEMA full_core;
   ```
3. **Extract with DuckDB** using the scripts in [`scripts/`](scripts/) (post Body excluded).
4. **Import and build tables:** import CSVs into `full_staging`, then build typed `full_core` tables with primary keys and run `ANALYZE`.
5. **Run the modules** from [`outputs/full_data/`](outputs/full_data/) and [`sql/`](sql/).
6. **Verify against reference values:**

| Check | Expected |
|-------|---------:|
| Posts rows | 37,541,972 |
| Users rows | 22,484,235 |
| PostLinks rows | 6,552,590 |
| Questions / Answers | 16,055,694 / 21,437,911 |
| Post date range | 2015-01-01 to 2024-04-01 |
| Top-10% answer share | 74.48% |
| Median first-answer time (all years) | 0.83 hours |

If your numbers differ, investigate the extraction or import step before interpreting results. Benchmark timings vary by hardware, so expect the relative pattern (large gains for selective lookups, little or none for the large join), not identical milliseconds.

**Repository layout**
```text
Anatomy-of-a-Decline/
├── sql/                 # Development SQL scripts
├── scripts/             # Extraction and execution scripts
├── docs/                # Methodology and performance documentation
├── charts/              # PNG charts (2015–2023)
├── outputs/full_data/   # Full-data SQL scripts and results (M0–M7)
├── annual_key_metrics.csv
├── m6_benchmark_comparison.csv
├── Anatomy_of_a_Decline_Executive_Report.pdf
└── README.md
```
The raw dataset is not stored in the repository.

---

## Skills Demonstrated

| Area | Evidence |
|------|----------|
| **PostgreSQL setup and configuration** | Native Windows deployment, data-directory relocation, multi-schema design |
| **Large-scale data migration** | Parquet → DuckDB → CSV → PostgreSQL for 66.5M rows with row-count reconciliation |
| **Schema design** | Staging/core separation, typed tables, primary keys, `ANALYZE` |
| **Analytical SQL** | Time-series aggregation, share calculations, contributor concentration |
| **Text parsing in SQL** | Tag extraction with `REGEXP_SPLIT_TO_TABLE`, including bug correction |
| **Robust statistics** | Median versus skewed mean for latency |
| **Query optimization** | Index design, partial index, execution-plan reading, before/after benchmarking with regressions reported |
| **Data validation** | Integrity checks, resolving a false positive (post type 7), documenting unresolved gaps |
| **Analytical rigor** | Partial-year handling, sample vs. full separation, no unsupported causal claims |
| **Communication** | Charts, executive report, documented methodology and limitations |

---

**Author:** Mohammed Haji Mudabbir · [GitHub](https://github.com/Mohammed-Haji-Mudabbir) · [LinkedIn](https://linkedin.com/in/mohammedhajimudabbir)
